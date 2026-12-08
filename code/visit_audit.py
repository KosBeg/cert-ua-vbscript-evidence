"""Audit visit and side on an isolated prefix of an authenticated timer update."""

import argparse
from dataclasses import replace
from decimal import Decimal
import hashlib
from itertools import product
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from check_observations import Binding, Claim, Point, compare


CUTS = ("C0", "S1.pre", "S1.post", "S2.pre", "S2.post")
SUBTYPES = {"2": "Integer", "3": "Long", "5": "Double"}
INITIALIZERS = {"init_maxWait": "maxWait = 30", "init_waited": "waited = 0"}
STEP = "waited = waited + 0.5"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def origin(root):
    sources = json.loads((root / "timer/sources.json").read_text(encoding="utf-8"))
    row = sources[0]
    if row["report"] != "6318634":
        raise ValueError("unexpected origin bulletin for this audit")
    for key, text in {**INITIALIZERS, "step_waited": STEP}.items():
        region = row["points"][key]
        if region["text"] != text or region["sha256"] != digest(text.encode("ascii")) or region["end"] - region["start"] != len(text):
            raise ValueError("timer source slice did not match the authentic manifest")
    return row


def prepare(root, out, overlap_name="maxWait"):
    row = origin(root)
    out.mkdir(parents=True, exist_ok=True)
    for label, names in (("full", ("maxWait", "waited")), ("overlap", (overlap_name,))):
        fields = [f'"{name}" & vbTab & CStr({name}) & vbTab & CStr(VarType({name}))' for name in names]
        suffix = " & vbTab & " + " & vbTab & ".join(fields)
        wsh = 'WScript.Echo "ENV" & vbTab & WScript.Version & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion'
        lines = ["Option Explicit", "Dim maxWait, waited", "Call SetLocale(1033)", wsh]
        lines.extend(row["points"][key]["text"] for key in INITIALIZERS)
        lines.append(f'WScript.Echo "C0"{suffix}')
        for visit in (1, 2):
            lines.extend((f'WScript.Echo "S{visit}.pre"{suffix}', row["points"]["step_waited"]["text"],
                          f'WScript.Echo "S{visit}.post"{suffix}'))
        (out / f"visit-{label}.vbs").write_bytes(("\r\n".join(lines) + "\r\n").encode("ascii"))


def capture(path, names):
    raw = path.read_bytes()
    header, *lines = raw.decode("ascii").splitlines()
    tag, host, engine, version = header.split("\t")
    if tag != "ENV" or engine != "VBScript":
        raise ValueError("unexpected script host declaration")
    observed = {}
    for line in lines:
        cut, *fields = line.split("\t")
        if cut in observed or len(fields) != len(names) * 3 or tuple(fields[::3]) != names:
            raise ValueError("archive contains an invalid cut or binding")
        observed[cut] = tuple(Binding(fields[i].lower(), SUBTYPES[fields[i+2]], fields[i+1])
                              for i in range(0, len(fields), 3))
    if tuple(observed) != CUTS:
        raise ValueError("native audit is missing cuts or returned a different order")
    return host, version, observed, digest(raw)


def at(source, cut):
    points = source["points"]
    if cut == "C0":
        return Point(source["report"], source["sha256"], points["init_maxWait"]["start"],
                     points["init_waited"]["end"], 0, "after")
    step = points["step_waited"]
    return Point(source["report"], source["sha256"], step["start"], step["end"], int(cut[1]),
                 "before" if cut.endswith(".pre") else "after")


def report(root, full_path, overlap_path, overlap_name="maxWait"):
    source = origin(root)
    host, version, full, full_digest = capture(full_path, ("maxWait", "waited"))
    part_host, part_version, overlap, overlap_digest = capture(overlap_path, (overlap_name,))
    if (host, version) != (part_host, part_version):
        raise ValueError("independent captures used different host versions")
    for cut in CUTS:
        shared = tuple(binding for binding in full[cut] if binding.name == overlap_name.lower())
        if shared != overlap[cut]:
            raise ValueError("independent probes did not agree on the observed variable")
    if tuple(Decimal(full[c][1].value) for c in CUTS) != (Decimal(0), Decimal(0), Decimal("0.5"), Decimal("0.5"), Decimal(1)):
        raise ValueError("native observations differ from the direct two-step recurrence")
    assumptions = ("authentic initializers reached", "first two local updates reached in isolation")

    def select(cut, values, sha, label):
        return Claim(cut + "/" + label, at(source, cut), f"VBScript {version}", "two-update scalar isolation", assumptions,
                     full["C0"], values[cut], label, sha)

    pairs = [(select(x, full, full_digest, "full"), select(y, overlap, overlap_digest, "overlap"), x, y)
             for x, y in product(CUTS[1:], repeat=2)]
    results = {}
    for label, fields in (("visit_and_side", {}), ("visit_only", {"side": "after"}),
                          ("side_only", {"visit": 1}), ("neither", {"side": "after", "visit": 1})):
        right_pairs, wrong_pairs, disagree = [], [], []
        for a, b, x, y in pairs:
            a = replace(a, point=replace(a.point, **fields))
            b = replace(b, point=replace(b.point, **fields))
            if compare(a, b)[1] != "compatible":
                continue
            if x == y:
                right_pairs.append([x, y])
                continue
            wrong_pairs.append([x, y])
            if full[x] != full[y]:
                disagree.append([x, y])
        results[label] = {"same_point_unions": right_pairs, "different_point_unions": wrong_pairs,
                          "different_point_and_full_state": disagree}
    return {"source_sha256": source["sha256"], "host": host, "engine_version": version,
            "full_sha256": full_digest, "overlap_sha256": overlap_digest, "ordered_pairs": len(pairs),
            "observations": {cut: {b.name: [b.value, b.subtype] for b in values} for cut, values in full.items()},
            "policies": results}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    sub = parser.add_subparsers(dest="command", required=True)
    build = sub.add_parser("prepare")
    build.add_argument("--out", type=Path, required=True)
    build.add_argument("--overlap-name", choices=("maxWait", "waited"), default="maxWait")
    run = sub.add_parser("audit")
    run.add_argument("--full", type=Path, required=True)
    run.add_argument("--overlap", type=Path, required=True)
    run.add_argument("--out", type=Path, required=True)
    run.add_argument("--overlap-name", choices=("maxWait", "waited"), default="maxWait")
    args = parser.parse_args()
    if args.command == "prepare":
        prepare(args.root, args.out, args.overlap_name)
    else:
        result = report(args.root, args.full, args.overlap, args.overlap_name)
        args.out.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
