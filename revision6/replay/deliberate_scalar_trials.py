"""Reproducible, bounded observation of authentic standalone scalars.

Build the input in a private directory. The release summary has only aggregated
equality counts, with no extracted string, continuous sequence or query text.
"""
from collections import Counter, defaultdict
from hashlib import sha256
import argparse
import csv
import json
from pathlib import Path
import re
import sys

SHAPE = r"([0-9]{1,5}) *- *\( *(&[Hh]([0-9A-Fa-f]{2,3})) *\)"
ASCII_SOURCE = re.compile(SHAPE + r"\Z", re.ASCII)
SALT = b"CERT-UA numeric operand holdout 2026.12.08.6/"
REGIONS = ("0", "1-31", "32-126", "127", "128-255")


def group(n):
    if not 0 <= n <= 255:
        raise ValueError("source falls outside the prespecified byte-value control")
    return REGIONS[(n > 0) + (n >= 32) + (n >= 127) + (n >= 128)]


def load_sources(inventory):
    with inventory.open(encoding="utf-8", newline="") as handle:
        return {r["sha256"]: r for r in csv.DictReader(handle)}


def observer(queries):
    """Construct a fixed observer after validating the closed input and output expressions."""
    from allowlist import check_expression
    from vbs_differential import vbs_for

    paired, checked_calls, seen = [], {}, set()
    for trial in queries:
        key, source, candidate = trial["id"], trial["actual"], trial["candidate"]
        if not re.fullmatch("obs[0-9]{4}", key) or key in seen:
            raise ValueError("unexpected observation identifier")
        seen.add(key)
        if not ASCII_SOURCE.fullmatch(source):
            check_expression(source)
        check_expression(candidate)
        paired.append((key, source, candidate))
        if trial["chr_checked"]:
            checked_calls[key] = source, candidate
    probe = [vbs_for(paired)]
    if checked_calls:
        probe += ["Dim cLeft, cRight, cErrA, cErrB"]
        for key, (a, b) in checked_calls.items():
            probe += ["Err.Clear", f"cLeft = Chr({a})", "cErrA = Err.Number",
                      "Err.Clear", f"cRight = Chr({b})", "cErrB = Err.Number",
                      f'WScript.Echo "C" & vbTab & "{key}" & vbTab & cErrA & vbTab & cErrB & vbTab & CStr(cLeft = cRight)']
    return ("\r\n".join(probe) + "\r\n").encode("ascii")


def prepare(base, active_records, inventory, samples, out):
    sys.path.insert(0, str(base / "code"))
    from allowlist import check_expression
    from benchmark import reference_eval
    from coordinate_audit import SCANNER_PATH, scanner_from
    from guarded_ir import analyze, render_candidate

    scanner = scanner_from(base / SCANNER_PATH)
    verified, population, files = {}, Counter(), set()
    chosen, simple = {}, []
    for s in active_records:
        src = inventory[s["source_sha256"]]
        sha = src["sha256"]
        if sha not in verified:
            raw, error = scanner.safe_read(samples, {
                "name": src["local_filename"], "sha": sha, "md5": src["md5"], "size": int(src["bytes"])
            })
            if error:
                raise ValueError("cannot verify source: " + error)
            verified[sha] = raw
        fragment = verified[sha][s["start"]:s["end"]]
        if fragment.decode(s["codec"]) != s["expression"] or sha256(fragment).hexdigest() != s["span_sha256"]:
            raise ValueError("extractor coordinate does not match the original bytes")
        actual = s["expression"]
        if s["series"] != "hex-discovery":
            check_expression(actual, "numeric")
            simple.append(s)
            continue
        # Distinct check: bounded ASCII grammar, actual closed builtin and independently matched bytes.
        if s["kind"] != "chr_arg" or s["codec"] != "latin-1" or s["report"] != "6276988":
            raise ValueError("source outside the intended holdout scope")
        match = ASCII_SOURCE.fullmatch(actual)
        if not match or not re.search(rb"\bChr\s*\(\s*$", verified[sha][max(0, s["start"]-24):s["start"]], re.I):
            raise ValueError("the exact native profiled Chr operand could not be verified")
        if not re.match(rb"\s*\)", verified[sha][s["end"]:s["end"]+24]):
            raise ValueError("could not verify immediate enclosing call")
        expected = int(match[1]) - int(match[3], 16)
        if not 0 <= expected <= 255 or int(match[1]) > 32767:
            raise ValueError("raw arithmetical result outside the prespecified profile")
        value, graph = analyze(actual, {})
        ref = reference_eval({"expr": actual, "kind": "closed", "report_id": s["report"]})
        if (value.v, value.tag) != (expected, "Integer") or ref[:3] != ("ok", str(expected), "Integer"):
            raise ValueError("direct arithmetic, typed AST and typed IR disagree on an admitted operand")
        if sum(ins.operator == "literal.hex" for ins in graph) != 1:
            raise ValueError("unexpected instruction trace")
        cut = (sha, len(match[3]), group(expected))
        selection = sha256(SALT + "|".join((sha, str(s["start"]), s["span_sha256"])).encode()).hexdigest()
        population[len(match[3]), group(expected)] += 1
        files.add(sha)
        if cut not in chosen or chosen[cut][0] > selection:
            chosen[cut] = (selection, s)
    trial = []
    for _, s in sorted(chosen.values(), key=lambda x: x[0]) + [("", s) for s in simple]:
        actual = s["expression"]
        model, _ = analyze(actual, {})
        rendered = render_candidate(model, "explicit-type")
        check_expression(rendered, "numeric")
        trial.append({"site": s, "actual": actual, "candidate": rendered, "expected": str(model.v),
                      "type": model.tag, "chr_checked": s["kind"] == "chr_arg"})
    if len({x["source_sha256"] for x in active_records}) <= len(files):
        raise ValueError("separate authenticated literal controls were lost")

    # Shuffle by full source identity. Output only equality bits and error codes
    # for the true Chr consumer. No integer or character value from that call.
    trial.sort(key=lambda x: sha256(SALT + x["site"]["source_sha256"].encode() +
                                    str(x["site"]["start"]).encode()).digest())
    for i, q in enumerate(trial, 1):
        q["id"] = f"obs{i:04d}"
        if q["chr_checked"]:
            s = q["site"]
            raw = verified[s["source_sha256"]]
            left = raw[max(0, s["start"]-32):s["start"]].decode(s["codec"], "ignore")
            right = raw[s["end"]:s["end"]+32].decode(s["codec"], "ignore")
            if not re.search(r"\bChr *\( *\Z", left, re.I) or not re.match(r" *\)", right):
                raise ValueError("planned sample does not have an exact enclosing Chr call")
    out.mkdir()
    (out / "typed-lphase.vbs").write_bytes(observer(trial))
    (out / "private-queries.json").write_text(json.dumps(trial, indent=2) + "\n")
    design = {
        "new_hex_files": len(files), "hex_static_positions": sum(population.values()),
        "hex_distinct_observed_spelling_count": len({s["expression"] for s in active_records if s["series"]=="hex-discovery"}),
        "static_strata": [{"hex_width": w, "numeric_value_band": band, "count": ct}
                          for (w, band), ct in sorted(population.items())],
        "file_width_result_strata": len(chosen), "other_control_positions": len(simple),
        "grouped_exact_spellings_in_replay": len({q["actual"] for q in trial}),
        "runtime_positions": len(trial), "chr_pairs": sum(q["chr_checked"] for q in trial),
    }
    (out / "design.json").write_text(json.dumps(design, indent=2) + "\n")
    return design


def check_log(base, out, stdout):
    sys.path.insert(0, str(base / "code"))
    from vbs_differential import parse_wine
    queries = json.loads((out / "private-queries.json").read_text())
    data = stdout.read_bytes()
    engine, rows = parse_wine(data)
    chr_observations = {}
    for line in data.decode("ascii").splitlines():
        if line.startswith("C\t"):
            _, key, a, b, same = line.split("\t")
            if key in chr_observations:
                raise ValueError("duplicate consumer observation")
            chr_observations[key] = (a, b, same)
    if not engine or set(rows) != {q["id"] for q in queries}:
        raise ValueError("missing or extra scalar rows in host output")
    counts = defaultdict(Counter)
    for q in queries:
        previous = rows[q["id"]]
        group_counts = counts[q["site"]["series"]]
        group_counts["sites"] += 1
        if previous["src_err"] != "0" or previous["rhs_err"] != "0":
            group_counts["error"] += 1
        else:
            group_counts["equal_number"] += previous["eq"] == "True"
            group_counts["equal_subtype"] += previous["vartype_eq"] == "True"
            group_counts["matches_ast_ir"] += (previous["src"]["cstr"], previous["src"]["typename"]) == (q["expected"], q["type"])
        if q["chr_checked"]:
            observed = chr_observations.pop(q["id"])
            group_counts["chr_pairs"] += 1
            group_counts["chr_equal"] += observed == ("0", "0", "True")
    if chr_observations:
        raise ValueError("unplanned consumer results")
    return {"engine": engine, "by_series": {k: dict(v) for k, v in sorted(counts.items())}}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--base", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--positions", type=Path)
    p.add_argument("--inventory", type=Path)
    p.add_argument("--samples", type=Path)
    p.add_argument("--log", type=Path, action="append")
    args = p.parse_args()
    if args.log:
        results = [check_log(args.base, args.out, log) for log in args.log]
        print(json.dumps(results, indent=2))
    else:
        rows = json.loads(args.positions.read_text())
        result = prepare(args.base, rows, load_sources(args.inventory), args.samples, args.out)
        print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
