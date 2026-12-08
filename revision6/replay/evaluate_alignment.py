"""Evaluate order-preserving joins on archived native observation pairs."""

import argparse
from collections import Counter
from dataclasses import replace
from itertools import combinations
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from observation_alignment import Observation, align


def read(path):
    return json.loads(path.read_text(encoding="utf-8"))


def observations(run, result):
    flow, = result["codeFlows"]
    thread, = flow["threadFlows"]
    frames = thread["locations"]
    order = [frame["executionOrder"] for frame in frames]
    if order != sorted(set(order)):
        raise ValueError("local order must be strictly increasing within its own flow")
    records = []
    for frame in frames:
        physical = frame["location"]["physicalLocation"]
        artifact = run["artifacts"][physical["artifactLocation"]["index"]]
        span = physical["region"]
        start = span["byteOffset"]
        state = {name: tuple(value["text"].split(" ", maxsplit=1))
                 for name, value in frame["state"].items()}
        if any(len(value) != 2 for value in state.values()):
            raise ValueError("unexpected typed state encoding")
        records.append(Observation(artifact["hashes"]["sha-256"], start, start + span["byteLength"], state))
    return records


def exhaustive(dense, sparse):
    """Independent calculation over these short archived sequences."""
    def identity(record):
        return record.artifact_sha256, record.byte_start, record.byte_end

    answers = []
    for rows in combinations(range(len(dense)), len(sparse)):
        matched = True
        for i, observed in zip(rows, sparse, strict=True):
            candidate = dense[i]
            if identity(candidate) != identity(observed) or not observed.state.items() <= candidate.state.items():
                matched = False
                break
        if matched:
            answers.append(rows)
    return answers


def score(dense, sparse, truth):
    outcome = align(dense, sparse)
    independently = exhaustive(dense, sparse)
    if outcome.count != len(independently) or truth not in independently:
        raise ValueError("verified trace does not reproduce or count differs")
    if outcome.count == 1 and outcome.indices != truth:
        raise ValueError("unique mapping contradicts the calibrated observation")
    local = set(zip(range(len(sparse)), range(len(sparse))))
    actual = set(zip(truth, range(len(truth)), strict=True))
    return {"embeddings": outcome.count, "unique_mapping": outcome.indices,
            "local_order_correct": len(actual & local), "local_order_false": len(local - actual),
            "local_order_missed": len(actual - local)}


def all_projections(dense, field_sets):
    summary = {}
    for label, fields in field_sets.items():
        counts = Counter()
        for size in range(1, len(dense) + 1):
            for chosen in combinations(range(len(dense)), size):
                sparse = [replace(dense[j], state={key: dense[j].state[key] for key in fields})
                          for j in chosen]
                verdict = score(dense, sparse, chosen)
                counts["unique" if verdict["embeddings"] == 1 else "ambiguous"] += 1
        summary[label] = dict(counts)
    return summary


def evaluate(root, samples):
    sys.path.insert(0, str(root / "code"))
    from cut_scope_audit import derive
    from loop_observations import verify
    from coordinate_audit import SCANNER_PATH, scanner_from

    scanner = scanner_from(root / SCANNER_PATH)
    inventory = {source["sha"]: source for source in scanner.load_inventory(root / "origins/inventory.csv")}
    documents, timer_ref = derive(root)
    timer = read(root / "cut-audit/scope/local-order.sarif")
    loop = read(root / "cut-audit/loop-observations/loop-flows.sarif")
    loop_ref, verified_loop = verify(root, samples)
    if timer != documents["local"] or loop != verified_loop:
        raise ValueError("current reports differ from independent archived capture replay")

    verified = {}
    for name, document, reference, first, fields in (
        ("timer", timer, tuple(timer_ref["full_visit_ids"].index(p) for p in timer_ref["projected_visit_ids"]), 1,
         {"location_only": (), "maxwait": ("maxwait",), "waited": ("waited",), "all_observed": ("maxwait", "waited")}),
        ("loop", loop, tuple(row[0] - 1 for row in loop_ref["observed_sparse"]), 0,
         {"location_only": (), "loop_index": ("i",)}),
    ):
        run, = document["runs"]
        full_result, sparse_result = run["results"]
        full = observations(run, full_result)[first:]
        partial = observations(run, sparse_result)[first:]
        for row in (*full, *partial):
            if row.artifact_sha256 not in verified:
                raw, problem = scanner.safe_read(samples, inventory[row.artifact_sha256])
                if problem:
                    raise ValueError("could not verify exact source: " + problem)
                verified[row.artifact_sha256] = len(raw)
            if not 0 <= row.byte_start < row.byte_end <= verified[row.artifact_sha256]:
                raise ValueError("trace frame lies outside its original source")
        yield name, {"dense_records": len(full), "observed_sparse_records": len(partial),
                     "archived_observation_pair": score(full, partial, reference),
                     "subsets_of_recorded_observations": all_projections(full, fields)}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for option in ("base", "samples", "out"):
        p.add_argument(f"--{option}", required=True, type=Path)
    args = p.parse_args()
    result = dict(evaluate(args.base.resolve(), args.samples.resolve()))
    data = json.dumps(result, indent=2) + "\n"
    args.out.write_text(data, encoding="utf-8")
    print(data, end="")


if __name__ == "__main__":
    main()
