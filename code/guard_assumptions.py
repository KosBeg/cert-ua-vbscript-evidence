"""Check over abstract gate prefixes which local exit comparisons follow."""

import argparse
from itertools import product
import json
from pathlib import Path


def measured_limits(path):
    failures = {}
    for line in path.read_text(encoding="ascii").splitlines()[1:]:
        case, step, value, subtype, holds = line.split("\t")
        if holds == "False":
            failures.setdefault(int(case), int(step))
        elif holds != "True":
            raise ValueError("invalid numeric guard result")
    return failures[0], failures[1]


def first_exit(limit, prefix):
    for idx, state in enumerate(prefix[:limit]):
        if not state:
            return idx
    return min(limit, len(prefix))


def verify(root):
    limits = [measured_limits(root/"native"/f"run-{i}"/"timer.txt") for i in (1,2)]
    longer, shorter = limits[0]
    if limits[0] != limits[1] or not 0<shorter<longer or shorter>12:
        raise ValueError("unexpected measured numerical limits")
    shared_prefixes = tuple(product((False,True),repeat=shorter+1))
    candidate_prefixes = tuple(product((False,True),repeat=shorter))
    shared_diff = 0
    robust_diff = 0
    for original in shared_prefixes:
        # A result above 'shorter' stands for any continuation beyond that cut.
        old_cut = first_exit(longer,original)
        same_gate_cut = first_exit(shorter,original)
        different = old_cut != same_gate_cut
        if different != all(original):
            raise ValueError("shared-gate formula does not hold")
        shared_diff += different
        always_earlier = all(first_exit(shorter,candidate)<old_cut for candidate in candidate_prefixes)
        if always_earlier != all(original):
            raise ValueError("formula over independent prefixes does not hold")
        robust_diff += always_earlier
    return {"native_numeric_cut":{"original":longer,"transformed":shorter},
            "domain":"Boolean gate valuations in local model, with deterministic normal arithmetic updates",
            "original_prefix_length":shorter+1,"independent_transformed_prefix_length":shorter,
            "logical_prefixes":len(shared_prefixes),"shared_gate_prefixes_with_distinct_cut":shared_diff,
            "logical_original_prefixes_forcing_transformed_earlier_under_any_gates":robust_diff,
            "proof_condition":"every original external gate through the shorter numeric cut is true",
            "external_event_and_error_behavior":"outside local measurement"}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    a.out.write_text(json.dumps(verify(a.root),indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
