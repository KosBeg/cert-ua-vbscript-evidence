"""Reconcile source regions under two declared SARIF newline conventions."""

import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parent))
from coordinate_audit import code_units, collect, sarif
from sdk_region_audit import read_json, sarif_regions


BASE_ENCODINGS = ("utf-8", "cp1251", "cp1252", "latin-1")
ENCODINGS = BASE_ENCODINGS + ("cp866", "koi8-u")
NEWLINES = {"default": re.compile(r"\r\n|\n"), "nel": re.compile(r"\r\n|\n|\u0085")}
FIELDS = ("startLine", "startColumn", "endLine", "endColumn")
SDK_HASH = "30575bb72af54b22dc72d9964a3954648fd11ba0bce268c7f512d47bedfbe025"
EXPORTER_VERSION = "2026.12.08.5"


def offsets(prefix, delimiters):
    lines = delimiters.split(prefix)
    return len(lines), code_units(lines[-1]) + 1


def available_encodings(raw):
    variants = []
    for encoding in ENCODINGS:
        try:
            text = raw.decode(encoding)
        except UnicodeDecodeError:
            continue
        if text.encode(encoding) == raw:
            variants.append(encoding)
    return variants


def analyze(root, samples):
    _, originals, _ = collect(root, samples)
    archive = root / "coordinate-audit"
    positions = read_json(archive / "encoding-sensitivity.json")["observations"]
    historical = {(row["sha256"], *row["published_byte_span"])
                  for row in read_json(archive / "historical-geometry.json")}
    source_digests = {row["source"] for row in positions}
    candidates, latin_1_line_starts = {}, {}
    for digest in sorted(source_digests):
        raw, _, decoder = originals[digest]
        if decoder.codec is not None or b"\0" in raw:
            raise ValueError("expected BOM-less sources without NUL characters")
        if re.search(rb"\r(?!\n)", raw):
            raise ValueError("an isolated carriage return would affect the fixed SDK convention")
        candidates[digest] = available_encodings(raw)
        text = raw.decode("latin-1")
        latin_1_line_starts[digest] = {group: [0, *(m.end() for m in pattern.finditer(text))]
                                      for group, pattern in NEWLINES.items()}

    histogram, changed, steps = Counter(), Counter(), Counter()
    agreed, stable = 0, 0
    affected, impacted_history = set(), set()
    requests = []
    for position in positions:
        digest = position["source"]
        start, end = position["byte_span"]
        raw, inventory, _ = originals[digest]
        if not 0 <= start < end <= len(raw) or sha256(raw[start:end]).hexdigest() != position["span_sha256"]:
            raise ValueError("source range does not match the archived position")
        if raw[start - 1:start + 1] == b"\r\n" or raw[end - 1:end + 1] == b"\r\n":
            raise ValueError("the selected position divides a CRLF separator")

        coordinates, absolute = set(), set()
        base_codecs = set(candidates[digest]).intersection(BASE_ENCODINGS)
        if base_codecs != set(position["alternatives"]):
            raise ValueError("available original encodings differ from the archive")
        for encoding in candidates[digest]:
            before, through = raw[:start].decode(encoding), raw[:end].decode(encoding)
            default = (*offsets(before, NEWLINES["default"]), *offsets(through, NEWLINES["default"]))
            with_nel = (*offsets(before, NEWLINES["nel"]), *offsets(through, NEWLINES["nel"]))
            coordinates.add(default)
            absolute.add((code_units(before), code_units(through)))
            if encoding in base_codecs:
                prior = position["alternatives"][encoding]
                if default != (*prior["text_begin"], *prior["text_end"]):
                    raise ValueError("default coordinates differ from the archive")
            if default != with_nel:
                changed[encoding] += 1
                affected.add(digest)
                steps[with_nel[0] - default[0]] += 1
                if (digest, start, end) in historical:
                    impacted_history.add((digest, start, end))
            if encoding == "latin-1":
                for group, bounds in (("default", default), ("nel", with_nel)):
                    starts = latin_1_line_starts[digest][group]
                    resolved = (starts[bounds[0] - 1] + bounds[1] - 1, starts[bounds[2] - 1] + bounds[3] - 1)
                    if resolved != (start, end):
                        raise ValueError("declared newline convention did not round-trip the position")
                    region = {"byteOffset": start, "byteLength": end - start, **dict(zip(FIELDS, bounds))}
                    # The SDK line index permits an extra empty line at the end of the file.
                    sdk_starts = [*latin_1_line_starts[digest]["default"], len(raw)]
                    first_line, first_column, last_line, last_column = bounds
                    expected_bounds = None
                    if last_line <= len(sdk_starts):
                        expected_bounds = [sdk_starts[first_line - 1] + first_column - 1,
                                           sdk_starts[last_line - 1] + last_column - 1]
                    requests.append({"id": len(requests), "group": group, "name": inventory["name"],
                                     "sourceSha256": digest, "spanSha256": position["span_sha256"],
                                     "codec": encoding, "preambleBytes": 0, "region": region,
                                     "expectedTextByteSpanUnderDefault": expected_bounds})
        histogram[len(candidates[digest])] += 1
        agreed += len(coordinates) == 1
        stable += len(absolute) == 1

    report = {"sites": len(positions), "sources": len(source_digests), "encodings_tested": list(ENCODINGS),
              "candidates_per_site": dict(histogram), "default_relative_agreement": agreed,
              "default_absolute_agreement": stable, "nel_changes_by_encoding": dict(changed),
              "affected_files": len(affected), "affected_historical_regions": len(impacted_history),
              "begin_line_shift": dict(steps), "files_with_isolated_carriage_return": 0, "sdk_requests": len(requests)}
    return report, requests


def documents(root, requests):
    sites = read_json(root / "coordinate-audit/encoding-sensitivity.json")["observations"]
    bulletins = {site["source"]: site["bulletin"] for site in sites}
    for group in NEWLINES:
        rows = [{"file_sha256": r["sourceSha256"], "span_sha256": r["spanSha256"], "encoding": None,
                 "region": r["region"], "bulletin": bulletins[r["sourceSha256"]], "role": "Region in the ISO-8859-1 comparison"}
                for r in requests if r["group"] == group]
        output = sarif(rows)
        run, = output["runs"]
        run["tool"]["driver"]["name"] = "VBScript newline-policy comparison"
        run["tool"]["driver"]["version"] = EXPORTER_VERSION
        run["properties"] = {"comparisonOnly": True, "encodingEvidence": "ISO-8859-1 is an alternative interpretation"}
        run["newlineSequences"] = ["\r\n", "\n"] + (["\u0085"] if group == "nel" else [])
        for artifact in run["artifacts"]:
            artifact["encoding"] = "ISO-8859-1"
        yield group, output


def group_sdk_results(report, requests, results):
    if results["sdkSha256"] != SDK_HASH:
        raise ValueError("the SDK binary does not match the tested release")
    groups = {group: Counter() for group in NEWLINES}
    for request, case in zip(requests, results["cases"], strict=True):
        if (request["id"], request["group"]) != (case["id"], case["group"]):
            raise ValueError("unexpected position in SDK results")
        if case.get("diagnostic") == "line_out_of_range":
            if case["group"] != "nel" or request.get("expectedTextByteSpanUnderDefault") is not None:
                raise ValueError("unexpected out-of-range line under the SDK newline convention")
            groups[case["group"]][case["diagnostic"]] += 1
            continue
        if not case["byteDigestMatches"]:
            raise ValueError("unexpected position or source digest in SDK results")
        region = request["region"]
        sdk_span = [case["textByteStart"], case["textByteEnd"]]
        if "expectedTextByteSpanUnderDefault" in request and sdk_span != request["expectedTextByteSpanUnderDefault"]:
            raise ValueError("the SDK output did not reproduce the default-convention prediction")
        agree = sdk_span == [region["byteOffset"], region["byteOffset"] + region["byteLength"]]
        if agree != case["textAndByteAgree"]:
            raise ValueError("SDK agreement flag differed from the byte range")
        groups[case["group"]]["same_bytes" if agree else "different_bytes"] += 1
    return {**report, "sdk_version": results["sdkVersion"], "sdk_sha256": results["sdkSha256"],
            "sdk_comparison": {key: dict(value) for key, value in groups.items()}}


def verify_archive(root):
    archive = root / "coordinate-audit" / "newline-policy"
    expected = read_json(archive / "summary.json")
    source_sites = read_json(root / "coordinate-audit" / "encoding-sensitivity.json")["observations"]
    baseline = list(sarif_regions(archive / "default.sarif"))
    alternative = list(sarif_regions(archive / "nel.sarif"))
    for group in NEWLINES:
        document = read_json(archive / f"{group}.sarif")
        run, = document["runs"]
        delimiters = ["\r\n", "\n"] + (["\u0085"] if group == "nel" else [])
        if run["newlineSequences"] != delimiters or any(x["encoding"] != "ISO-8859-1" for x in run["artifacts"]):
            raise ValueError("archived encoding or newline declaration changed")
    requests, mismatches = [], 0
    for site, default, nel in zip(source_sites, baseline, alternative, strict=True):
        archive_keys = site["source"], site["byte_span"][0], site["byte_span"][1] - site["byte_span"][0]
        for group, (source, region) in (("default", default), ("nel", nel)):
            if (source, region["byteOffset"], region["byteLength"]) != archive_keys:
                raise ValueError("archived SARIF location differs from the authenticated metadata")
            requests.append({"id": len(requests), "group": group, "region": region})
        mismatches += default[1] != nel[1]
    recomputed = group_sdk_results({}, requests, read_json(archive / "sdk.json"))
    if any(expected[key] != value for key, value in recomputed.items()) or mismatches != expected["nel_changes_by_encoding"]["latin-1"]:
        raise ValueError("the newline-policy results do not reproduce from archived observations")


def replay_sdk(dotnet, adapter, samples, requests):
    """Isolate each call because the unmodified adapter terminates on an invalid line."""
    if sys.platform != "win32":
        import resource

        resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    adapter_hash = sha256(adapter.read_bytes()).hexdigest()
    sdk_hash = sha256(adapter.with_name("Sarif.dll").read_bytes()).hexdigest()
    if sdk_hash != SDK_HASH:
        raise ValueError("the adapter directory does not contain the pinned SARIF SDK")
    version, digest, cases = None, None, []
    with TemporaryDirectory(prefix="sarif-newline-") as temporary:
        work = Path(temporary)
        input_file, result_file = work / "request.json", work / "result.json"
        for request in requests:
            adapter_input = {key: value for key, value in request.items() if key != "expectedTextByteSpanUnderDefault"}
            input_file.write_text(json.dumps([adapter_input]), encoding="utf-8")
            result_file.unlink(missing_ok=True)
            proc = subprocess.run([str(dotnet), str(adapter), str(input_file), str(samples), str(result_file)],
                                  capture_output=True, text=True, timeout=30)
            if proc.returncode:
                if ("ArgumentOutOfRangeException" not in proc.stderr or "Parameter 'lineNumber'" not in proc.stderr
                        or "Microsoft.CodeAnalysis.Sarif.NewLineIndex" not in proc.stderr):
                    raise ValueError(f"SDK call {request['id']} failed with an unexpected diagnostic")
                cases.append({"id": request["id"], "group": request["group"], "diagnostic": "line_out_of_range"})
                continue

            result = read_json(result_file)
            current = result["sdkVersion"], result["sdkSha256"]
            if current[1] != sdk_hash or (digest is not None and current != (version, digest)):
                raise ValueError("SDK version changed during the replay")
            version, digest = current
            case, = result["cases"]
            cases.append(case)
    return {"sdkVersion": version, "sdkSha256": digest, "adapterSha256": adapter_hash, "cases": cases}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--verify-archive", action="store_true")
    parser.add_argument("--samples", type=Path)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--sdk-results", type=Path)
    parser.add_argument("--dotnet", type=Path)
    parser.add_argument("--sdk-adapter", type=Path)
    args = parser.parse_args()
    if args.verify_archive:
        verify_archive(args.root)
        return
    if args.samples is None or args.out is None:
        parser.error("provide --samples and --out to generate fresh coordinates")
    if bool(args.dotnet) != bool(args.sdk_adapter) or (args.dotnet and args.sdk_results):
        parser.error("use --dotnet with --sdk-adapter, or provide --sdk-results")
    summary, requests = analyze(args.root, args.samples)
    args.out.mkdir(parents=True, exist_ok=True)
    if args.dotnet is not None:
        results = replay_sdk(args.dotnet, args.sdk_adapter, args.samples, requests)
        (args.out / "sdk.json").write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
        summary = group_sdk_results(summary, requests, results)
    if args.sdk_results is not None:
        summary = group_sdk_results(summary, requests, read_json(args.sdk_results))
    for name, document in documents(args.root, requests):
        (args.out / f"{name}.sarif").write_text(json.dumps(document, indent=2) + "\n", encoding="utf-8")
    (args.out / "requests.json").write_text(json.dumps(requests, indent=2) + "\n", encoding="utf-8")
    (args.out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
