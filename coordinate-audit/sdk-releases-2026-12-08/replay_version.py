"""Replay the published fixed set of SARIF region calls with a second SDK release."""

import argparse
from collections import Counter
from hashlib import sha256
from pathlib import Path
from xml.etree import ElementTree
from zipfile import ZipFile
import json
import sys
from tempfile import TemporaryDirectory


def compare_archived_regions(baseline, samples, dotnet, adapter, expected_dll):
    from coordinate_audit import collect
    from sdk_region_audit import make_requests, read_json
    from vbs_differential import Sandbox

    _, originals, expanded = collect(baseline, samples)
    requests = make_requests(baseline, expanded)
    frozen = read_json(baseline / "coordinate-audit" / "sdk" / "results.json")
    for request in requests:
        raw, _, _ = originals[request["sourceSha256"]]
        region = request["region"]
        start = region["byteOffset"]
        end = start + region["byteLength"]
        if not 0 <= start < end <= len(raw) or sha256(raw[start:end]).hexdigest() != request["spanSha256"]:
            raise RuntimeError("requested location differs from the authentic byte range")
    sandbox = Sandbox(allow_unsandboxed=False)
    env = {"PATH": f"{dotnet.parent}:/usr/bin:/bin", "DOTNET_ROOT": str(dotnet.parent),
           "DOTNET_EnableDiagnostics": "0"}
    with TemporaryDirectory(prefix="sarif-version-") as temporary:
        work = Path(temporary)
        (work / "requests.json").write_text(json.dumps(requests), encoding="utf-8")
        command = [str(dotnet), str(adapter), "/io/requests.json", "/samples", "/io/out.json"]
        observed = sandbox.run(command, env, ro=[dotnet.parent, adapter.parent],
                               maps=[(samples, "/samples", "ro"), (work, "/io", "rw")], timeout=30)
        if observed.returncode:
            raise RuntimeError("SARIF SDK failed while reading archived regions")
        report = read_json(work / "out.json")
    if report["sdkSha256"] != expected_dll:
        raise RuntimeError("SDK assembly differs from the verified NuGet package")

    counts = {group: Counter() for group in ("historical", "corrected", "expanded")}
    mismatches = []
    for old, new, request in zip(frozen["cases"], report["cases"], requests, strict=True):
        identity = request["id"], request["group"]
        if (old["id"], old["group"]) != identity or (new["id"], new["group"]) != identity:
            raise RuntimeError("SDK result identity differs from the archived region")
        if not new["byteDigestMatches"]:
            raise RuntimeError("SDK result does not match the archived region")
        region = request["region"]
        if new["textAndByteAgree"] is None:
            outcome = "no_text"
        else:
            byte_range = [region["byteOffset"], region["byteOffset"] + region["byteLength"]]
            agree = [new["textByteStart"], new["textByteEnd"]] == byte_range
            if agree != new["textAndByteAgree"]:
                raise RuntimeError("reported agreement does not match the returned range")
            outcome = "same_bytes" if agree else "different_bytes"
        counts[new["group"]][outcome] += 1
        counts[new["group"]]["sdk_returned_input"] += new["sdkReturnedInput"]
        if new["group"] == "expanded":
            if {"textByteStart", "textByteEnd"}.intersection(old):
                raise RuntimeError("the frozen expanded row has unexpected public coordinates")
            del new["textByteStart"], new["textByteEnd"]
        if old != new:
            mismatches.append(new["id"])
    report["counts"] = counts
    report["changedFrom5_8_0"] = mismatches
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("baseline", type=Path)
    parser.add_argument("samples", type=Path)
    parser.add_argument("dotnet", type=Path)
    parser.add_argument("sdk_adapter", type=Path)
    parser.add_argument("package", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--archived-regions", action="store_true")
    args = parser.parse_args()

    sys.path.insert(0, str(args.baseline / "code"))
    import newline_audit

    dll_name = "Sarif.dll"
    with ZipFile(args.package) as archive:
        nuspec, = (name for name in archive.namelist() if name.lower().endswith(".nuspec"))
        package_meta = ElementTree.fromstring(archive.read(nuspec)).find("{*}metadata")
        package_id, package_version = package_meta.findtext("{*}id"), package_meta.findtext("{*}version")
        if package_id != "Sarif.Sdk" or package_version not in {"5.8.0", "5.9.0", "5.10.0"}:
            raise RuntimeError("unrecognized SARIF package")
        package_dll = archive.read(f"lib/netstandard2.0/{dll_name}")
    package_hash = sha256(args.package.read_bytes()).hexdigest()
    expected_dll = sha256(package_dll).hexdigest()
    baseline_path = args.baseline / "coordinate-audit" / "newline-policy"
    baseline_sdk = json.loads((baseline_path / "sdk.json").read_text())
    summary, requests = newline_audit.analyze(args.baseline, args.samples)
    newline_audit.verify_archive(args.baseline)
    if any(request["codec"] != "latin-1" or request["preambleBytes"] != 0 for request in requests):
        raise RuntimeError("unexpected decoder for the line-separator comparison")
    newline_audit.SDK_HASH = expected_dll
    result = newline_audit.replay_sdk(args.dotnet, args.sdk_adapter, args.samples, requests)
    if result["sdkVersion"].split("+", 1)[0] != package_version:
        raise RuntimeError("loaded assembly version differs from package metadata")

    # Record observations before evaluating whether they match the published prediction.
    args.output.mkdir()
    (args.output / "sdk.json").write_text(json.dumps(result, indent=2) + "\n")
    counts = {group: Counter() for group in ("default", "nel")}
    changed = []
    prediction_mismatches = []
    for request, old, new in zip(requests, baseline_sdk["cases"], result["cases"], strict=True):
        identity = request["id"], request["group"]
        if (old["id"], old["group"]) != identity or (new["id"], new["group"]) != identity:
            raise RuntimeError("case differs from authenticated replay")
        expected = request["expectedTextByteSpanUnderDefault"]
        if new.get("diagnostic"):
            outcome = new["diagnostic"]
            if expected is not None or outcome != "line_out_of_range":
                prediction_mismatches.append(new["id"])
        else:
            if not new["byteDigestMatches"]:
                raise RuntimeError("source range failed archive validation")
            returned = [new["textByteStart"], new["textByteEnd"]]
            if returned != expected:
                prediction_mismatches.append(new["id"])
            region = request["region"]
            byte_start = region["byteOffset"]
            actual_span = [byte_start, byte_start + region["byteLength"]]
            agree = returned == actual_span
            if new["textAndByteAgree"] != agree:
                raise RuntimeError("byte span does not match label")
            outcome = "same_bytes" if agree else "different_bytes"
        counts[new["group"]][outcome] += 1
        if old != new:
            changed.append(new["id"])
    summary = {"packageId": package_id, "packageVersion": package_version,
               "sdkVersion": result["sdkVersion"], "sdkSha256": result["sdkSha256"],
               "packageSha256": package_hash, "adapterSha256": result["adapterSha256"],
               "decoder": "ISO-8859-1", "newlineSequences": {"default": ["\r\n", "\n"], "nel": ["\r\n", "\n", "\u0085"]},
               "authenticSites": summary["sites"], "sources": summary["sources"],
               "calls": len(requests), "counts": counts, "changedFrom5_8_0": changed,
               "mismatchesWithFixedIndexPrediction": prediction_mismatches}
    if args.archived_regions:
        report = compare_archived_regions(args.baseline, args.samples.resolve(), args.dotnet.resolve(),
                                          args.sdk_adapter.resolve(), expected_dll)
        (args.output / "archived-regions.json").write_text(json.dumps(report, indent=2) + "\n")
        summary["archivedRegions"] = {"calls": len(report["cases"]), "counts": report["counts"],
                                       "changedFrom5_8_0": report["changedFrom5_8_0"]}
    (args.output / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary))


if __name__ == "__main__":
    main()
