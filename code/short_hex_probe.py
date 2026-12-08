"""Verify two local hexadecimal operand forms from one authenticated bulletin."""

import argparse
from dataclasses import asdict
from pathlib import Path
import hashlib
import json
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from allowlist import check_expression
from benchmark import reference_eval
from guarded_ir import analyze, render_candidate
from vbs_differential import parse_wine, vbs_for


SOURCE = re.compile(r"([0-9]{1,10})[ \t]*-[ \t]*\([ \t]*(&[Hh]([0-9A-Fa-f]{2,3}))[ \t]*\)\Z")


def prepare(path):
    records = json.loads(path.read_text())
    if len(records) != 2 or {r["width"] for r in records} != {2, 3} or {r["report"] for r in records} != {"6276988"}:
        raise ValueError("unexpected group of authenticated source locations")
    queries = []
    details = []
    for i, row in enumerate(records, 1):
        expression = row["expression"]
        match = SOURCE.fullmatch(expression)
        if not match or match[2] != row["hex_literal"] or len(match[3]) != row["width"]:
            raise ValueError("source outside the measured arithmetic profile")
        if row["encoding"] != "8bit" or hashlib.sha256(expression.encode("ascii")).hexdigest() != row["span_sha256"]:
            raise ValueError("selected source fragment digest mismatch")
        value, trace = analyze(expression, {})
        status, ref_value, ref_type, _ = reference_eval({"expr":expression,"kind":"closed","report_id":row["report"]})
        if status != "ok" or (str(value.v), value.tag) != (ref_value, ref_type):
            raise ValueError("typed AST and instruction observations disagree")
        replacement = render_candidate(value, "explicit-type")
        check_expression(replacement, "numeric")
        original_query = f"v{i:03d}"
        literal_query = f"l{i:03d}"
        queries.append((original_query,expression,replacement))
        queries.append((literal_query,match[2],None))
        literal = next(ir for ir in trace if ir.operator == "literal.hex")
        details.append({"original_query":original_query,"literal_query":literal_query,"source":row,
                        "candidate":replacement,"value":value.v,"subtype":value.tag,
                        "operand_value":literal.value,"operand_subtype":literal.sort,
                        "instructions":[asdict(ins) for ins in trace]})
    return vbs_for(queries).encode("ascii"), details


def verify(path, assertions):
    host, results = parse_wine(path.read_bytes())
    if not host or len(results) != len(assertions)*2:
        raise ValueError("hexadecimal experiment has incomplete observer output")
    for row in assertions:
        scalar = results[row["original_query"]]
        literal = results[row["literal_query"]]
        if scalar["src_err"] != "0" or scalar["rhs_err"] != "0" or scalar["eq"] != "True" or scalar["vartype_eq"] != "True":
            raise ValueError("candidate does not preserve the measured number and subtype")
        if (scalar["src"]["cstr"],scalar["src"]["typename"]) != (str(row["value"]),row["subtype"]) or literal["src_err"] != "0":
            raise ValueError("source expression and modeled scalar differ")
        if (literal["src"]["cstr"],literal["src"]["typename"]) != (str(row["operand_value"]),row["operand_subtype"]):
            raise ValueError("isolated hexadecimal literal and modeled scalar differ")
    return host


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--origin",type=Path,required=True)
    parser.add_argument("--probe",type=Path)
    parser.add_argument("--log",type=Path,action="append",default=[])
    parser.add_argument("--out",type=Path,required=True)
    args = parser.parse_args()
    program, assertions = prepare(args.origin)
    if args.probe:
        args.probe.write_bytes(program)
    observations = [verify(log,assertions) for log in args.log]
    result = {"observations":assertions,"hosts":observations,"probe_sha256":hashlib.sha256(program).hexdigest()}
    args.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
