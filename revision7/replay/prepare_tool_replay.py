"""Prepare same-position WSH/Wine observations for literal output of two vbSparkle releases."""
import argparse
from collections import Counter, defaultdict
from decimal import Decimal
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

VERSIONS = ("1.0.0", "1.2.1.1")
MODES = ("assignment", "visitor")
SOURCE_ID = re.compile(r"obs[0-9]{4}\Z")
LITERAL = re.compile(r"-?[0-9]{1,10}(?:\.[0-9]{1,16})?\Z")
SHORT_HEX = re.compile(r"[0-9]{1,5} *- *\( *&[Hh][0-9A-Fa-f]{2,3} *\)\Z")


def read_output(root, source):
    from vbs_differential import extract_rhs
    seen = {}
    for version in VERSIONS:
        for file in sorted((root / "raw").glob(f"{version}-*.out.json")):
            for record in json.loads(file.read_text())["results"]:
                case, mode = record["key"].split("/")
                if mode not in MODES or case not in source:
                    raise ValueError("unexpected adapter result")
                s = source[case]
                adapter_mode = "public" if mode == "assignment" else "visitor"
                text = ("x = " if mode == "assignment" else "") + s["actual"]
                if (record["mode"], record["text_sent"]) != (adapter_mode, text):
                    raise ValueError("adapter input cannot be bound to authenticated case")
                rhs, refusal = extract_rhs(adapter_mode, record)
                coordinate = case, version, mode
                if coordinate in seen:
                    raise ValueError("duplicated adapter result")
                if refusal or not rhs or not LITERAL.fullmatch(rhs):
                    raise ValueError("published tool output outside the measured closed-literal policy")
                if Decimal(rhs) != Decimal(s["expected"]):
                    raise ValueError("previously recorded integer comparison did not reproduce")
                seen[coordinate] = rhs
    if set(seen) != {(case, ver, mode) for case in source for ver in VERSIONS for mode in MODES}:
        raise ValueError("missing measured implemented configurations")
    return seen


def build_program(probes):
    from allowlist import check_expression
    from vbs_differential import vbs_for
    bindings, consumers = [], []
    seen = set()
    for row in probes:
        k, source, candidate = row["id"], row["source"], row["candidate"]
        if not re.fullmatch(r"t[0-9]{4}", k) or k in seen:
            raise ValueError("invalid observer identifier")
        seen.add(k)
        if not SHORT_HEX.fullmatch(source):
            check_expression(source)
        if not LITERAL.fullmatch(candidate):
            raise ValueError("output fails the closed numeric literal check")
        check_expression(candidate)
        bindings.append((k, source, candidate))
        if row["chr_checked"]:
            consumers.append((k, source, candidate))
    code = [vbs_for(bindings), "Dim chLeft, chRight, chErr1, chErr2"]
    for k, source, candidate in consumers:
        code.extend([
            "Err.Clear", f"chLeft = Chr({source})", "chErr1 = Err.Number",
            "Err.Clear", f"chRight = Chr({candidate})", "chErr2 = Err.Number",
            f'WScript.Echo "C" & vbTab & "{k}" & vbTab & chErr1 & vbTab & chErr2 & vbTab & CStr(chLeft = chRight)',
        ])
    return ("\r\n".join(code) + "\r\n").encode("ascii")


def prepare(base, original, adapter, out):
    sys.path.insert(0, str(base / "code"))
    positions = json.loads(original.read_text())
    source = {s["id"]: s for s in positions}
    if len(source) != len(positions) or any(not SOURCE_ID.fullmatch(k) for k in source):
        raise ValueError("bad original scalar positions")
    emitted = read_output(adapter, source)
    batches, lookup = [], defaultdict(dict)
    for case, s in sorted(source.items()):
        spellings = {}
        for version in VERSIONS:
            for mode in MODES:
                rhs = emitted[case, version, mode]
                if rhs not in spellings:
                    key = f"t{len(batches)+1:04d}"
                    batches.append({
                        "id": key, "source": s["actual"], "candidate": rhs,
                        "chr_checked": s["chr_checked"],
                    })
                    spellings[rhs] = key
                lookup[case][f"{version}/{mode}"] = spellings[rhs]
    program = build_program(batches)
    out.mkdir(mode=0o700)
    (out / "typed-ltool.vbs").write_bytes(program)
    (out / "private-probe.json").write_text(json.dumps(batches, indent=2) + "\n")
    (out / "private-map.json").write_text(json.dumps(lookup, indent=2) + "\n")
    return {"positions": len(source), "external_configurations": len(emitted), "distinct_position_output_pairs": len(batches),
            "chr_pairs": sum(b["chr_checked"] for b in batches), "observer_sha256": sha256(program).hexdigest()}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for name in ("base", "original", "adapter", "out"):
        p.add_argument("--" + name, type=Path, required=True)
    args = p.parse_args()
    print(json.dumps(prepare(args.base, args.original, args.adapter, args.out), indent=2))


if __name__ == "__main__":
    main()
