"""Recompute static and native cut comparisons without mixing their observation contexts."""

from collections import Counter
import argparse
from dataclasses import replace
import csv
import hashlib
from itertools import combinations
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from check_observations import Binding, Claim, Point, compare, export_sarif, sarif_full_key


def load_csv(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def read_matrix(root):
    sources = load_csv(root / "scalar/named-sites.csv")
    initialization = {
        (x["md5"], x["line"], x["label"].casefold()): x
        for x in sources if x["kind"] == "assign_rhs"
    }
    native = {
        x["site_id"]: (x["source_value"], x["source_type"])
        for x in load_csv(root / "typed-ir/comparison.csv")
        if x["host"].startswith("native") and x["method"] == "ast" and x["policy"] == "explicit-type"
    }
    result = []
    unavailable = []
    for row in load_csv(root / "flow/sites.csv"):
        if row["rhs_class"] != "literal":
            unavailable.append(row["site_id"])
            continue
        label = row["label"].casefold()
        scalar = initialization[row["md5"], row["line"], label]
        if not int(row["start"]) <= int(scalar["start"]) < int(scalar["end"]) <= int(row["end"]):
            raise ValueError("right-hand side is not inside the recorded statement region")
        value, subtype = native[scalar["site_id"]]
        result.append({
            "file": scalar["sha256"], "bulletin": scalar["report_id"], "statement_site": row["site_id"],
            "statement_sha256": row["span_sha256"], "rhs_site": scalar["site_id"], "rhs_sha256": scalar["span_sha256"],
            "statement_start": int(row["start"]), "statement_end": int(row["end"]),
            "rhs_start": int(scalar["start"]), "rhs_end": int(scalar["end"]),
            "label": label, "value": value, "subtype": subtype,
        })
    return result, unavailable


def static_pairs(records):
    counts = Counter()
    for a, b in combinations(records, 2):
        counts["pairs"] += 1
        counts["equal_numbers"] += (a["value"] == b["value"])
        counts["equal_typed_numbers"] += (a["value"], a["subtype"]) == (b["value"], b["subtype"])
        counts["equal_named_typed_values"] += (a["label"], a["value"], a["subtype"]) == (b["label"], b["value"], b["subtype"])
        counts["different_files_equal_named_typed_values"] += a["file"] != b["file"] and (
            (a["label"], a["value"], a["subtype"]) == (b["label"], b["value"], b["subtype"])
        )
        counts["identical_rhs_regions"] += (a["file"], a["rhs_start"], a["rhs_end"]) == (
            b["file"], b["rhs_start"], b["rhs_end"]
        )
    return dict(counts)


def read_capture(path):
    claims = {}
    for line in path.read_text(encoding="ascii").splitlines():
        tag, *fields = line.split("\t")
        if tag in claims or len(fields) not in (3, 6):
            raise ValueError("invalid independent native state capture")
        claims[tag] = {fields[i].casefold(): tuple(fields[i+1:i+3]) for i in range(0, len(fields), 3)}
    if set(claims) != {"C0", "S1.pre", "S1.post"}:
        raise ValueError("incomplete independent native state capture")
    return claims


def independent_comparisons(full, partial):
    rows = []
    for cut in full:
        same_cut_partial = partial[cut]
        common = full[cut].keys() & same_cut_partial.keys()
        if not common:
            raise ValueError("missing measured overlap")
        contact = all(full[cut][name] == same_cut_partial[name] for name in common)
        rows.append({"left": cut, "right": cut, "common": sorted(common),
                     "value_and_type_equal_on_overlap": contact, "same_cut": True,
                     "same_instruction_region": True, "admissible_union": contact})
    name = "maxwait"
    rows.append({"left":"S1.pre","right":"S1.post","common":[name],
                "value_and_type_equal_on_overlap":full["S1.pre"][name] == full["S1.post"][name],
                "same_cut":False,"same_instruction_region":True, "admissible_union":False,
                "record_kind":"projection of the observed full state"})
    return rows


def captured_claims(root, full, partial, digests):
    representative = json.loads((root / "timer/sources.json").read_text())[0]
    source = representative["sha256"]
    bulletin = representative["report"]
    spans = representative["points"]
    typenames = {"2": "Integer", "3": "Long", "5": "Double"}

    def bindings(state):
        return tuple(Binding(name, typenames[subtype], value) for name, (value, subtype) in sorted(state.items()))

    def point(cut):
        if cut == "C0":
            return Point(bulletin, source, spans["init_maxWait"]["start"], spans["init_waited"]["end"], 0, "after")
        span = spans["step_waited"]
        side = "before" if cut == "S1.pre" else "after"
        return Point(bulletin, source, span["start"], span["end"], 1, side)

    entry = bindings(full["C0"])
    claims = []
    pairs = []
    for cut in full:
        position = point(cut)
        premises = ("original initializers in isolation",) if cut == "C0" else (
            "original initializers in isolation", "one local update assumed to be reached"
        )
        left = Claim(f"{cut}/full", position, "native VBScript 5.8.16384", "isolated observation",
                     premises, entry, bindings(full[cut]), "full native probe", digests[0])
        right = replace(left, key=f"{cut}/overlap", values=bindings(partial[cut]),
                        producer="independent projected native probe", log_sha256=digests[1])
        claims.extend((left, right))
        pairs.append((left, right, True))

    variants = []
    for cut in ("S1.pre", "S1.post"):
        item = next(c for c in claims if c.key == f"{cut}/full")
        projection = {"maxwait": full[cut]["maxwait"]}
        cut_claim = replace(item, key=f"{cut}/maxwait", values=bindings(projection),
                            producer="projection of the observed full state")
        claims.append(cut_claim)
        variants.append(cut_claim)
    pairs.append((variants[0], variants[1], False))
    return claims, pairs


def sarif_order_experiment(root, full, partial, digests):
    claims, pairs = captured_claims(root, full, partial, digests)
    historical = export_sarif(claims, legacy_order=True)
    corrected = export_sarif(claims)
    results = corrected["runs"][0]["results"]
    old = {r["properties"]["entry"]:r for r in historical["runs"][0]["results"]}
    new = {r["properties"]["entry"]:r for r in corrected["runs"][0]["results"]}
    observations = []
    for left, right, same_cut in pairs:
        keys = left.key, right.key
        result = compare(left, right)[1]
        observations.append({"left":keys[0], "right":keys[1], "expected_from_capture":same_cut,
                             "native_fields_original_order":sarif_full_key(old, *keys),
                             "native_fields_corrected_order":sarif_full_key(new, *keys),
                             "validated_claims":result == "compatible"})
    return historical, corrected, observations


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    p.add_argument("--full-capture", type=Path, required=True)
    p.add_argument("--overlap-capture", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    args = p.parse_args()
    original = read_capture(args.full_capture)
    projection = read_capture(args.overlap_capture)
    records, unavailable = read_matrix(args.root)
    distinct = {x["statement_sha256"]: x for x in reversed(records)}
    digests = [hashlib.sha256(p.read_bytes()).hexdigest() for p in (args.full_capture,args.overlap_capture)]
    historical, corrected, order_results = sarif_order_experiment(args.root, original, projection, digests)
    outcome = {
        "static_observations":records, "conditional_positions_outside_static_denominator":unavailable,
        "static_file_positions":static_pairs(records),"static_distinct_statement_bytes":static_pairs(list(distinct.values())),
        "static_files":len({x["file"] for x in records}),"static_bulletins":len({x["bulletin"] for x in records}),
        "distinct_statement_bytes":len(distinct),"independent_captures":independent_comparisons(original,projection),
        "capture_sha256":digests, "sarif_execution_order_comparison":order_results,
    }
    args.out.write_text(json.dumps(outcome,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    for name,doc in (("historical-order.sarif",historical),("verified-order.sarif",corrected)):
        args.out.with_name(name).write_text(json.dumps(doc,indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
