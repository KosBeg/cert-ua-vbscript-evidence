"""Reproduce the loop-index observations and compare the two reported flows."""

import argparse
import csv
from hashlib import md5, sha256
from itertools import combinations
import json
from pathlib import Path


EXPORTER_VERSION = "2026.12.08.4"


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def source_evidence(root, evidence, samples):
    source = read_json(evidence / "source.json")
    with (root / "origins/inventory.csv").open(encoding="utf-8", newline="") as stream:
        inventory = {row["sha256"]: row for row in csv.DictReader(stream)}
    copies = source["sources"]
    source_ids = [row["source_sha256"] for row in copies]
    if len(copies) != 2 or source_ids != sorted(set(source_ids)):
        raise ValueError("expected the two separately authenticated file variants")
    for row in copies:
        registry = inventory[row["source_sha256"]]
        if (registry["md5"] != row["source_md5"] or row["report"] != "6282902"
                or registry["cert_ua_article_id"] != row["report"]):
            raise ValueError("loop site is not linked to its official source")
        if (row["header"]["text"], row["tail"]["text"]) != ("For i = 1 To 5", "Next"):
            raise ValueError("the loop probe must preserve the exact control statements")
        if samples is not None:
            raw = (samples / registry["local_filename"]).read_bytes()
            if (sha256(raw).hexdigest(), md5(raw).hexdigest()) != (row["source_sha256"], row["source_md5"]):
                raise ValueError("a loop original does not match its recorded hashes")
            for point in (row["header"], row["tail"]):
                fragment = raw[point["start"]:point["end"]]
                if fragment.decode("ascii") != point["text"] or sha256(fragment).hexdigest() != point["sha256"]:
                    raise ValueError("the source control statement changed")
    return source


def render_probes(source):
    row = source["sources"][0]
    targets = source["target_visits"]
    if targets != [2, 4, 5]:
        raise ValueError("the ordinal selection must match the recorded study")
    prefix = [
        "Option Explicit", "Dim i, auditVisit", "auditVisit = 0", "Call SetLocale(1033)",
        'WScript.Echo "ENV" & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion & vbTab & GetLocale()',
        row["header"]["text"], "    auditVisit = auditVisit + 1",
    ]
    observation = "WScript.Echo auditVisit & vbTab & i & vbTab & VarType(i)"
    selector = ", ".join(map(str, targets))
    probe_bodies = {
        "full": ["    " + observation],
        "sparse": ["    Select Case auditVisit", "        Case " + selector,
                   "            " + observation, "    End Select"],
    }
    return {label: ("\r\n".join([*prefix, *body, row["tail"]["text"]]) + "\r\n").encode("ascii")
            for label, body in probe_bodies.items()}


def read_flow(path):
    head, *body = path.read_text(encoding="ascii").splitlines()
    tag, engine, version, lcid = head.split("\t")
    if (tag, engine, lcid) != ("ENV", "VBScript", "1033"):
        raise ValueError("unconfirmed VBScript engine or locale")
    return version, [tuple(map(int, line.split("\t"))) for line in body]


def compare(full, sparse):
    full_values = [row[1:] for row in full]
    sparse_values = [row[1:] for row in sparse]
    truth = {(i, j) for i, left in enumerate(full) for j, right in enumerate(sparse) if left[0] == right[0]}
    aligned = []
    candidates = 0
    for indices in combinations(range(len(full_values)), len(sparse_values)):
        candidates += 1
        if [full_values[i] for i in indices] == sparse_values:
            aligned.append(set(zip(indices, range(len(sparse_values)), strict=True)))
    if len(aligned) != 1 or aligned[0] != truth:
        raise ValueError("the measured index did not identify the archived correspondence")
    local = set(zip(range(len(sparse_values)), range(len(sparse_values)), strict=True))
    filtered = {(i, j) for i, j in local if full_values[i] == sparse_values[j]}

    def score(predicted):
        return {"correct": len(truth & predicted), "incorrect": len(predicted - truth),
                "missed": len(truth - predicted)}

    return {"cross_flow_pairs": len(full) * len(sparse), "ordered_mappings": candidates,
            "ordered_mappings_with_observed_type_and_value": len(aligned),
            "local_order_counts": score(local), "local_order_and_value_counts": score(filtered),
            "verified_full_ordinals": [full[i][0] for i, _ in sorted(aligned[0])]}


def exported_flow(root, source, captures):
    row = source["sources"][0]
    reference = row["source_sha256"]
    header = row["header"]
    location = {"physicalLocation": {"artifactLocation": {"index": 0},
                "region": {"byteOffset": header["start"], "byteLength": header["end"] - header["start"]}}}
    results = []
    for label, states in captures.items():
        points = [{"location": location, "executionOrder": i,
                   "state": {"i": {"text": f"Integer {value}"}}} for i, (_, value, _) in enumerate(states, 1)]
        results.append({"ruleId": "loop-index", "ruleIndex": 0, "level": "note", "kind": "informational",
                        "message": {"text": f"{label.capitalize()} observation of the local loop index"},
                        "locations": [location], "codeFlows": [{"threadFlows": [{"id": label, "locations": points}]}]})
    return {"version": "2.1.0", "$schema": "https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json",
            "runs": [{"tool": {"driver": {"name": "Loop index observation", "version": EXPORTER_VERSION,
                      "informationUri": "https://github.com/KosBeg/cert-ua-vbscript-evidence",
                      "rules": [{"id": "loop-index", "shortDescription": {"text": "Observed local loop index"}}]}},
                      "artifacts": [{"location": {"uri": "urn:sha256:" + reference}, "hashes": {"sha-256": reference}}],
                      "results": results}]}


def verify(root, samples=None):
    directory = root / "cut-audit/loop-observations"
    source = source_evidence(root, directory, samples)
    for label, expected in render_probes(source).items():
        if expected != (directory / "probes" / f"loop-{label}.vbs").read_bytes():
            raise ValueError("the archived probe does not match its verified source statements")
    fields = ("full", "sparse")
    engines = {}
    baseline = None
    for host, engine in (("native", "5.8.16384"), ("wine", "5.8.16978")):
        previous = None
        for i in (1, 2):
            run = directory / f"{host}-{i}"
            captured = {}
            for label in fields:
                version, states = read_flow(run / f"loop-{label}.txt")
                ordinals = list(range(1, 6)) if label == "full" else source["target_visits"]
                if version != engine or [p for p, _, _ in states] != ordinals or any(vt != 2 for _, _, vt in states):
                    raise ValueError("the observed phases or subtypes differ from the reported series")
                captured[label] = states
            if previous is not None and captured != previous:
                raise ValueError("the two repeats differ")
            previous = captured
        if baseline is not None and baseline != captured:
            raise ValueError("the two script engines do not agree on the recorded loop state")
        baseline = captured
        engines[host] = engine
    report = {"source_sha256": source["sources"][0]["source_sha256"], "hypothesis_scope": "isolated loop control",
              "engine_versions": engines, "observed_full": captured["full"], "observed_sparse": captured["sparse"],
              "comparison": compare(captured["full"], captured["sparse"])}
    return report, exported_flow(root, source, captured)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, required=True)
    parser.add_argument("--samples", type=Path)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    report, sarif = verify(args.root, args.samples)
    for name, data in (("summary.json", report), ("loop-flows.sarif", sarif)):
        (args.out / name).write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
