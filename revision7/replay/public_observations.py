"""Release position-level numerical observations without source values or snippets."""
import argparse
from collections import Counter, defaultdict
import csv
from hashlib import sha256
import json
from pathlib import Path
from random import SystemRandom
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from prepare_tool_replay import MODES, VERSIONS

CONFIGS = ("typed", *(f"{v}/{m}" for v in VERSIONS for m in MODES))
FIELDS = ("case", "series", "host", "repeat", "configuration", "number", "subtype", "chr", "repeat_agrees")
HOSTS = ("WSH", "Wine")
REPEATS = ("1", "2")
SERIES = ("baseline", "additional", "hex-discovery")


def parse_observations(path, cases):
    from vbs_differential import parse_wine
    raw = path.read_bytes()
    host, rows = parse_wine(raw)
    required_chr = {q for q, applicable in cases.items() if applicable}
    actual = set()
    consumer = {}
    for i, line in enumerate(raw.decode("ascii").splitlines(), 1):
        if line.startswith("E\t"):
            continue
        f = line.split("\t")
        if len(f) == 14 and f[0] == "R":
            if f[1] not in cases or f[1] in actual:
                raise ValueError(f"invalid scalar row {i}")
            actual.add(f[1])
        elif len(f) == 5 and f[0] == "C":
            _, case, left, right, flag = f
            if case not in required_chr or case in consumer or flag not in ("True", "False"):
                raise ValueError(f"invalid direct-call row {i}")
            consumer[case] = "error" if (left, right) != ("0", "0") else (
                "same" if flag == "True" else "different"
            )
        else:
            raise ValueError(f"unknown observation line {i}")
    if (not host or set(rows) != set(cases) or actual != set(cases)
            or set(consumer) != required_chr):
        raise ValueError("incomplete ordered source and consumer observations")
    return host, rows, consumer, sha256(raw).hexdigest()


def verdict(data, key, consumer):
    row = data[key]
    if row["eq"] not in ("False", "True") or row["vartype_eq"] not in ("False", "True"):
        raise ValueError("unexpected scalar equality response")
    if (row["src_err"], row["rhs_err"]) != ("0", "0"):
        return "error", "error", consumer.get(key, "not-observed")
    return ("same" if row["eq"] == "True" else "different",
            "same" if row["vartype_eq"] == "True" else "different",
            consumer.get(key, "not-observed"))


def summarize(rows):
    summary = defaultdict(Counter)
    seen = {}
    for row in rows:
        if set(row) != set(FIELDS):
            raise ValueError("unexpected field in public observations")
        key = tuple(row[k] for k in ("case", "host", "repeat", "configuration"))
        if key in seen or not re.fullmatch(r"c[0-9]{3}", row["case"]):
            raise ValueError("duplicate or invalid public case")
        if row["host"] not in HOSTS or row["repeat"] not in REPEATS or row["configuration"] not in CONFIGS:
            raise ValueError("unexpected experimental setting")
        if row["series"] not in SERIES or row["repeat_agrees"] not in ("yes", "no"):
            raise ValueError("unknown series or repeat agreement")
        for field in ("number", "subtype", "chr"):
            allowed = {"same", "different", "error"} | ({"not-observed"} if field == "chr" else set())
            if row[field] not in allowed:
                raise ValueError("unexpected scalar comparison")
        seen[key] = row
        bucket = summary[tuple(row[p] for p in ("host", "repeat", "configuration"))]
        bucket["positions"] += 1
        for field in ("number", "subtype", "chr"):
            bucket[field + "_" + row[field]] += 1
    numbers = {case for case, _, _, _ in seen}
    if set(seen) != {(case, host, repeat, cfg) for case in numbers for host in HOSTS
                     for repeat in REPEATS for cfg in CONFIGS}:
        raise ValueError("missing public observations")
    for (case, host, repeat, cfg), row in seen.items():
        other = seen[case, host, "2" if repeat == "1" else "1", cfg]
        actual = all(other[k] == row[k] for k in ("number", "subtype", "chr"))
        if row["repeat_agrees"] != ("yes" if actual else "no") or row["series"] != other["series"]:
            raise ValueError("repeat flag or series differs from observations")
    return {"anonymous_positions": len(numbers), "rows": len(rows),
            "by_host_repeat_configuration": {"/".join(key): dict(counts) for key, counts in sorted(summary.items())}}


def export(base, source_path, trial, runs, out):
    sys.path.insert(0, str(base / "code"))
    source = {q["id"]: q for q in json.loads(source_path.read_text())}
    probe = {q["id"]: q for q in json.loads((trial / "private-probe.json").read_text())}
    correspondence = json.loads((trial / "private-map.json").read_text())
    if set(correspondence) != set(source) or any(set(m) != set(CONFIGS) - {"typed"} for m in correspondence.values()):
        raise ValueError("version/entrypoint correspondence changed")
    if any(q not in probe or probe[q]["source"] != source[s]["actual"] for s, m in correspondence.items() for q in m.values()):
        raise ValueError("observer no longer refers to the same source")
    order = sorted(source)
    SystemRandom().shuffle(order)
    if {(host, number) for host, number, _, _ in runs} != {(h, n) for h in HOSTS for n in REPEATS}:
        raise ValueError("four different host repeat settings are required")
    saved = defaultdict(dict)
    source_types, external_types, printed_form = {}, {}, Counter()
    logs = {}
    for cfg in CONFIGS[1:]:
        for s in order:
            text = probe[correspondence[s][cfg]]["candidate"]
            printed_form[cfg, "decimal-with-point" if "." in text else "whole-number-literal"] += 1
    for host, repeat, original_log, external_log in runs:
        env, own, own_chr, own_digest = parse_observations(original_log,
                                                          {k: q["chr_checked"] for k, q in source.items()})
        env_tool, ext, ext_chr, ext_digest = parse_observations(external_log,
                                                              {k: q["chr_checked"] for k, q in probe.items()})
        if env_tool != env:
            raise ValueError("baseline and comparison are not from the same host configuration")
        logs[host + "/" + repeat] = {"engine": env["engine"], "typed_sha256": own_digest, "external_sha256": ext_digest}
        counts = Counter(row["src"]["typename"] for row in own.values())
        source_types[host + "/" + repeat] = dict(sorted(counts.items()))
        external = defaultdict(Counter)
        for i, s in enumerate(order, 1):
            public_id = f"c{i:03d}"
            a = own[s]
            if a["src"]["typename"] != source[s]["type"]:
                raise ValueError("the prior source record has the wrong measured subtype")
            saved[public_id, source[s]["site"]["series"], host, "typed"][repeat] = verdict(own, s, own_chr)
            for config, t in correspondence[s].items():
                observed = ext[t]
                if a["src"] != observed["src"] or a["src_err"] != observed["src_err"]:
                    raise ValueError("source observation changed between scalar series")
                saved[public_id, source[s]["site"]["series"], host, config][repeat] = verdict(ext, t, ext_chr)
                external[config][observed["rhs"]["typename"]] += 1
        external_types[host + "/" + repeat] = {key: dict(c) for key, c in sorted(external.items())}
    records = []
    for (case, block, host, config), repeats in sorted(saved.items()):
        if set(repeats) != set(REPEATS):
            raise ValueError("missing repeat in source journals")
        for repeat, (num, variant, chr_call) in sorted(repeats.items()):
            records.append(dict(zip(FIELDS, (
                case, block, host, repeat, config, num, variant, chr_call,
                "yes" if repeats["1"] == repeats["2"] else "no"
            ), strict=True)))
    summary = summarize(records)
    out.mkdir()
    with (out / "observations.csv").open("w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, FIELDS, lineterminator="\n")
        writer.writeheader()
        writer.writerows(records)
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    metadata = {
        "source_subtypes": source_types, "vbSparkle_subtypes_after_reparse": external_types,
        "vbSparkle_printed_forms": {f"{c}/{f}": n for (c, f), n in sorted(printed_form.items())},
        "raw_log_digests": logs,
    }
    (out / "host-metadata.json").write_text(json.dumps(metadata, indent=2) + "\n")
    return summary, metadata


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--base", type=Path)
    p.add_argument("--source", type=Path)
    p.add_argument("--trial", type=Path)
    p.add_argument("--run", action="append", nargs=4, metavar=("HOST", "N", "TYPED", "EXTERNAL"))
    p.add_argument("--out", type=Path)
    p.add_argument("--check", type=Path, help="recompute the aggregate from the public directory")
    args = p.parse_args()
    if args.check:
        with (args.check / "observations.csv").open(encoding="utf-8", newline="") as handle:
            actual = summarize(list(csv.DictReader(handle)))
        if actual != json.loads((args.check / "summary.json").read_text()):
            raise ValueError("public observations do not reproduce archived summary")
        print(f"Reproduced all aggregates from {actual['rows']} anonymous observations.")
    else:
        run = [(h, n, Path(a), Path(b)) for h, n, a, b in args.run]
        summary, metadata = export(args.base, args.source, args.trial, run, args.out)
        print(summary["rows"], "observations")
        print(json.dumps(metadata, indent=2))


if __name__ == "__main__":
    main()
