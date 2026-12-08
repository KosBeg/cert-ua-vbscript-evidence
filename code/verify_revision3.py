"""Recalculate the new culture, arithmetic, coverage and state-cut comparisons."""

import argparse
from collections import Counter
import csv
from decimal import Decimal
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parent))
from conditional_geometry import diagnostic as summarize_relative_regions, from_authentic_bytes, output_document
from consumer_roundtrip import selected as select_consumer_pairs, probes as consumer_probes, replay as audit_consumers
from culture_intervention import summarize as audit_separator_interventions
from cut_scope_audit import derive as audit_order_scope
from dependency_audit import verify as audit_loaded_dependencies, verify_intervention as audit_arithmetic_control
from encoding_prefix_audit import prepare as prepare_prefix_control, summarize as audit_prefix_control
from sdk_region_audit import summarize as summarize_sdk_regions
from tool_culture import summarize as summarize_tool_cultures
from visit_audit import prepare as prepare_visit, report as audit_visits
from vbs_differential import parse_wine
from windows_culture_audit import compare as audit_windows_cultures


def csv_rows(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def load_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def host_record(paths, lcid):
    records = {}
    signature = None
    for path in paths:
        raw = path.read_bytes()
        locale, *_ = raw.splitlines()
        if locale.split(b"\t")[:2] != [b"LC", str(lcid).encode("ascii")]:
            raise ValueError("observer did not confirm the requested locale")
        engine, rows = parse_wine(raw)
        if engine is None or (signature is not None and engine != signature) or records.keys() & rows.keys():
            raise ValueError("bad engine identity or duplicate observation")
        signature = engine
        records.update(rows)
    return signature, records


def numeric_view(entry):
    if entry["src_err"] != "0" or entry["rhs_err"] != "0":
        raise ValueError("unexpected host error in scalar observation")

    def value(observed):
        return Decimal(observed["cdbl"].replace(",", ".")), observed["typename"], observed["vartype"]

    return value(entry["src"]), value(entry["rhs"]), entry["eq"], entry["vartype_eq"]


def compare_culture(root):
    runs = root / "native-locale"
    query_ids = {r["query"] for r in csv_rows(root / "typed-ir/paired-queries.csv")}
    baseline = None
    cases = []
    for prefix in ("native", "wine"):
        for lcid in (1033, 1058):
            logs = []
            for repeat in (1, 2):
                path = runs / f"{prefix}-{repeat}"
                files = sorted(path.glob(f"typed-l{lcid}-*.txt")) if prefix == "native" else [path / f"{lcid}.txt"]
                engine, rows = host_record(files, lcid)
                if set(rows) != query_ids:
                    raise ValueError("culture series does not cover all authentic queries")
                logs.append((engine, rows))
            if logs[0] != logs[1]:
                raise ValueError("repeat did not match all recorded culture observations")
            engine, data = logs[0]
            decoded = {key: numeric_view(row) for key, row in data.items()}
            if baseline is None:
                baseline = decoded
            if any(val not in ("0", "-1") for row in decoded.values() for val in row[2:]):
                raise ValueError("the comparison did not report ASCII numeric Booleans")
            cases.append({"host":prefix,"lcid":lcid,"engine":engine,
                          "queries":len(decoded),"number_equal":sum(row[2]=="-1" for row in decoded.values()),
                          "subtype_equal":sum(row[3]=="-1" for row in decoded.values()),
                          "difference_from_native_1033":sum(decoded[k]!=baseline[k] for k in decoded)})
    return cases


def double_bits(value):
    return struct.pack(">d", value).hex()


def compare_division(root, version, directory):
    source = {r["site"]:r for r in csv_rows(directory/"authentic-divisions.csv")}
    published = {r["source"]:r for r in csv_rows(directory/"bits.csv")}
    lookup = load_json(root/"native-locale/division-query-map.json")
    raw = [(root/"native-locale"/f"native-{i}"/"typed-ldivision.txt").read_bytes() for i in (1,2)]
    if raw[0] != raw[1]:
        raise ValueError("native operand values are not repeatable")
    _, observed = parse_wine(raw[0])
    if observed.keys() != lookup.keys() or set(published) != set(source):
        raise ValueError("division observations and authentic inputs differ")
    native = {r["site_id"]:r["native"] for r in load_json(root/"native/comparison.json")
              if r["version"]==version and r["mode"]=="assign"}
    results = Counter()
    for key,right_left in lookup.items():
        sid = right_left["site_id"]
        row = source[sid]
        assert_entry = observed[key]
        pair = assert_entry["src"], assert_entry["rhs"]
        if assert_entry["src_err"] != "0" or assert_entry["rhs_err"] != "0" or any(
            p["typename"] not in ("Integer","Long") for p in pair
        ):
            raise ValueError("division operand did not yield a supported native integer")
        a,b = (int(p["cstr"]) for p in pair)
        if (a,b) != (int(row["numerator"]),int(row["denominator"])) or not b:
            raise ValueError("native operands do not match the audited operands")
        tag = published[sid]
        direct = double_bits(a/b)
        reciprocal = double_bits(a*(1.0/b))
        printed = double_bits(float(row["observed_tool_number"]))
        if (direct,reciprocal,printed)!=(tag["division_bits"],tag["reciprocal_product_bits"],tag["published_number_bits"]):
            raise ValueError("independent bit-level arithmetic check disagrees")
        difference = direct != printed
        if difference != (native[sid]=="VALUE_DIFFERS") or difference != (row["host_numeric_equal"]=="0"):
            raise ValueError("bit-level difference does not match both script-host judgments")
        results["original_divisions"] += 1
        results["reciprocal_matches_published"] += reciprocal == printed
        results["mathnet_matches_published"] += tag["mathnet_bits"] == printed
        results["direct_differs_from_published"] += difference
        results["one_adjacent_binary64_value"] += abs(int(direct,16)-int(printed,16))==1
    return dict(results)


def compare_extra_literals(root):
    base = root / "native-locale"
    probes = load_json(base / "control-query-map.json")
    for source in load_json(root/"figure/3192088/source.json"):
        reported = root / "figure/3192088" / source["file"]
        if hashlib.sha256(reported.read_bytes()).hexdigest()!=source["cropped_image_sha256"]:
            raise ValueError("official image crop digest mismatch")
    _, obs = parse_wine((base/"native-2/typed-lfigure-controls.txt").read_bytes())
    if set(obs)!={p["query"] for p in probes}:
        raise ValueError("literal probes do not match authenticated source notes")
    for p in probes:
        item = obs[p["query"]]
        if item["src_err"]!="0" or item["src"]["cstr"]!=p["expression"] or item["src"]["typename"]!="Integer":
            raise ValueError("unexpected literal reading")
    return dict(Counter(p["source_kind"] for p in probes))


def coverage(root):
    p = root / "coverage-audit"
    vbs = csv_rows(p / "availability.csv")
    containers = csv_rows(p / "container-availability.csv")
    files = load_json(p / "files.json")
    html = load_json(p / "container-files.json")
    shapes = load_json(p / "operand-shapes.json")
    if any(x["status"]!="verified" for x in files+html+shapes):
        raise ValueError("holdout contains a file without authenticated evidence")
    if {r["sha256"] for r in files} != {r["sha256"] for r in vbs if r["mb_status"]=="matched-pair"}:
        raise ValueError("VBScript coverage and metadata differ")
    if {r["sha256"] for r in html} != {r["sha256"] for r in shapes}:
        raise ValueError("container structure and manifest differ")
    if {r["sha256"] for r in html} != {
        r["sha256"] for r in containers if r["mb_status"]=="matched-pair" and r["report_id"]=="6276988"
    }:
        raise ValueError("container byte evidence differs from the declared holdout")
    return {"vbs_indicators":len(vbs),"vbs_authenticated_files":len(files),
            "vbs_sites_in_frozen_profile":sum(r["positions"] for r in files),
            "container_indicators":len(containers),"container_metadata_matches":sum(r["mb_status"]=="matched-pair" for r in containers),
            "container_authenticated_files":len(html),"container_sites_in_frozen_profile":sum(r["counts"].get("scalar_sites_frozen",0) for r in html),
            "container_arithmetic_shape_sites":sum(sum(x["shapes"].values()) for x in shapes)}


def validate_cut_results(root, temporary):
    for run_no in (1,2):
        base = root / "native-locale" / f"native-{run_no}"
        output = temporary / "cut-comparison.json"
        subprocess.run([sys.executable,"-IB",str(root/"code/cut_comparison.py"),
                        "--full-capture",str(base/"typed-lstate-full.txt"),
                        "--overlap-capture",str(base/"typed-lstate-overlap.txt"),"--out",str(output)],check=True)
        for filename in (output.name,"historical-order.sarif","verified-order.sarif"):
            if load_json(temporary/filename)!=load_json(root/"cut-audit"/filename):
                raise ValueError("state-cut check did not reproduce the archived result")


def replay_json(root, script, temporary, expected, *arguments):
    output = temporary / expected.name
    command = [sys.executable,"-IB",str(root/"code"/script),*map(str,arguments),"--out",str(output)]
    subprocess.run(command,check=True,capture_output=True)
    if load_json(output)!=load_json(expected):
        raise ValueError("independent replay changed the archived result: " + expected.name)
    return load_json(output)


def verify_new_experiments(root, temporary):
    provenance = root / "coverage-audit" / "hex-picks.json"
    numeral = root / "native-locale" / "short-hex"
    logs = [arg for kind in ("native", "wine") for n in (1,2) for arg in ("--log", numeral/f"{kind}-{n}.txt")]
    numeric = replay_json(root,"short_hex_probe.py",temporary,numeral/"summary.json","--origin",provenance,*logs)
    substitution = root / "serialization-audit" / "substitution"
    hosts = {}
    for n in (1,2):
        files = sorted((substitution/f"native-{n}").glob("typed-lrewrite-*.txt"))
        flags = [arg for file in files for arg in ("--log",file)]
        native = replay_json(root,"source_substitution.py",temporary,substitution/"summary-native.json",*flags)
        wine = replay_json(root,"source_substitution.py",temporary,substitution/"summary-wine.json","--log",substitution/f"wine-{n}.txt")
        if native["measurements"]["groups"]!=wine["measurements"]["groups"]:
            raise ValueError("native and Wine substitution categories differ")
        hosts = native["measurements"]["groups"]
    return {"verified_short_hex_operands":len(numeric["observations"]), "substitution":hosts}


def validate_visits(root, temporary):
    visits = root / "cut-audit/visits"
    expected = visits / "summary.json"
    for number in (1, 2):
        run = visits / f"native-{number}"
        measured = replay_json(root, "visit_audit.py", temporary, expected, "audit",
                               "--full", run / "visit-full.txt", "--overlap", run / "visit-overlap.txt")
    probe_dir = temporary / "visit-probes"
    subprocess.run([sys.executable, "-IB", str(root / "code/visit_audit.py"),
                    "prepare", "--out", str(probe_dir)], check=True, capture_output=True)
    for filename in ("visit-full.vbs", "visit-overlap.vbs"):
        if (probe_dir / filename).read_bytes() != (visits / "probes" / filename).read_bytes():
            raise ValueError("prepared visit probes differ from the archived instruments")
    return {"ordered_pairs": measured["ordered_pairs"],
            "policies": {label: {column: len(pairs) for column, pairs in rows.items()}
                         for label, rows in measured["policies"].items()}}


def validate_coordinate_export(root):
    coords = root / "coordinate-audit"
    summary = load_json(coords / "summary.json")
    released = load_json(coords / "regions.json")
    protected = {(r["sha256"], r["span_sha256"]) for r in csv_rows(root / "scalar/positions.csv")
                 if r["kind"] in {"chr_arg", "chrw_arg"}}
    identifiers = {(r["file_sha256"], r["span_sha256"]) for r in released}
    encoding = load_json(coords / "encoding-sensitivity.json")["observations"]
    identifiers.update((r["source"], r["span_sha256"]) for r in encoding)
    relative = load_json(coords / "relative-repair/sites.json")
    identifiers.update((r["file"], r["span_sha256"]) for r in relative)
    prefix = load_json(coords / "prefix-audit/sites.json")
    identifiers.update((r["source"], r["span_sha256"]) for r in prefix["controls"])
    if identifiers & protected:
        raise ValueError("a public region can be joined to a consumer operand")
    if len(released) != summary["published_region_count"] or (
        len(released) + summary["aggregate_only_region_count"] != summary["positions"]
    ):
        raise ValueError("public and aggregate-only region denominators disagree")


def require_same_json(measurement, reference):
    if json.dumps(measurement, sort_keys=True) != json.dumps(load_json(reference), sort_keys=True):
        raise ValueError("recomputed result differs from " + str(reference))


def validate_order_and_relative_regions(root, samples):
    path = root / "cut-audit/scope"
    documents, scope = audit_order_scope(root)
    for label, doc in documents.items():
        require_same_json(doc, path / f"{label}-order.sarif")
    require_same_json(scope, path / "summary.json")

    relative_path = root / "coordinate-audit/relative-repair"
    sites = load_json(relative_path / "sites.json")
    requests = load_json(relative_path / "requests.json")
    if samples is not None:
        rebuilt_sites, rebuilt_requests = from_authentic_bytes(root, samples)
        require_same_json(rebuilt_sites, relative_path / "sites.json")
        require_same_json(rebuilt_requests, relative_path / "requests.json")
    require_same_json(output_document(root, sites), relative_path / "conditional.sarif")
    relative = summarize_relative_regions(sites, requests, load_json(relative_path / "sdk.json"))
    require_same_json(relative, relative_path / "summary.json")
    prefix_path = root / "coordinate-audit/prefix-audit"
    prefix_sites = load_json(prefix_path / "sites.json")
    prefix_requests = load_json(prefix_path / "requests.json")
    if samples is not None:
        measured_sites, measured_requests = prepare_prefix_control(root, samples)
        require_same_json(measured_sites, prefix_path / "sites.json")
        require_same_json(measured_requests, prefix_path / "requests.json")
    prefix = audit_prefix_control(root, prefix_sites, prefix_requests, load_json(prefix_path / "sdk.json"))
    require_same_json(prefix, prefix_path / "summary.json")
    return {"order_scope": scope["comparisons"],
            "order_alignment": scope["order_and_value_alignment"]["candidate_counts"],
            "relative_regions": relative, "encoding_prefix_control": prefix}


def validate_consumer_roundtrip(root, temporary):
    path = root / "serialization-audit/consumer-roundtrip"
    pairs = select_consumer_pairs(root)
    instrument = temporary / "consumer-probes"
    consumer_probes(pairs, instrument)
    created = {p.name: p.read_bytes() for p in instrument.glob("*.vbs")}
    archived = {p.name: p.read_bytes() for p in (path / "probes").glob("*.vbs")}
    if created != archived:
        raise ValueError("recomputed consumer probes differ from the archived instruments")
    reported = {}
    for host in ("native", "wine"):
        for i in (1, 2):
            checked = audit_consumers((path / f"{host}-{i}").glob("chr-audit-*.txt"), pairs)
            require_same_json(checked, path / f"summary-{host}.json")
        reported[host] = checked
    if reported["native"]["counts"] != reported["wine"]["counts"]:
        raise ValueError("the script engines disagreed in the consumer control")
    return reported


def validate_waited_projection(root, temporary):
    path = root / "cut-audit/visits"
    extra = path / "waited"
    instrument = temporary / "waited-probe"
    prepare_visit(root, instrument, "waited")
    if (instrument / "visit-overlap.vbs").read_bytes() != (extra / "visit-waited.vbs").read_bytes():
        raise ValueError("recomputed waited projection differs from the archived instrument")
    for i in (1, 2):
        run = f"native-{i}"
        result = audit_visits(root, path / run / "visit-full.txt", extra / run / "visit-waited.txt", "waited")
        require_same_json(result, extra / "summary.json")
    return {"ordered_pairs": result["ordered_pairs"],
            "policies": {name: {column: len(pairs) for column, pairs in rows.items()}
                         for name, rows in result["policies"].items()}}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--samples",type=Path,help="additional check of original file bytes if available")
    p.add_argument("--out",type=Path)
    args = p.parse_args()
    root = Path(__file__).resolve().parents[1]
    validate_coordinate_export(root)
    math = root / "serialization-audit"
    cultures = load_json(math / "tool-locale.json")
    sdk = load_json(root / "coordinate-audit/sdk/results.json")
    tool_culture_summary = summarize_tool_cultures(root, cultures)
    sdk_region_summary = summarize_sdk_regions(root, sdk)
    if tool_culture_summary != cultures["summary"] or sdk_region_summary != sdk["summary"]:
        raise ValueError("archived culture or SDK report summary differs from its observations")
    summary = {"coverage":coverage(root),"culture":compare_culture(root),
               "tool_culture":tool_culture_summary,"sdk_regions":sdk_region_summary,
               "division": {"1.2.1.1":compare_division(root,"1.2.1.1",math),
                             "1.0.0":compare_division(root,"1.0.0",math/"legacy-division")},
               "control_literals":compare_extra_literals(root)}
    summary.update(validate_order_and_relative_regions(root, args.samples))
    dependencies = math / "dependency-audit"
    loaded = audit_loaded_dependencies(root, dependencies)
    require_same_json(loaded, dependencies / "summary.json")
    summary["loaded_division_dependencies"] = loaded
    arithmetic = math / "arithmetic-control"
    control = audit_arithmetic_control(root, arithmetic / "runs")
    require_same_json(control, arithmetic / "summary.json")
    summary["arithmetic_operator_control"] = control
    path = math / "windows-culture"
    windows = audit_windows_cultures(root, path)
    require_same_json(windows, path / "summary.json")
    summary["windows_nls_comparison"] = windows
    interventions = math / "culture-intervention"
    separators = audit_separator_interventions(root, load_json(interventions / "observations.json"))
    require_same_json(separators, interventions / "summary.json")
    summary["number_separator_interventions"] = separators
    with TemporaryDirectory(prefix="revision-evidence-") as draft:
        temporary = Path(draft)
        validate_cut_results(root,temporary)
        summary["visits"] = validate_visits(root, temporary)
        summary["visits_waited_projection"] = validate_waited_projection(root, temporary)
        summary["chr_consumer_roundtrips"] = validate_consumer_roundtrip(root, temporary)
        summary.update(verify_new_experiments(root,temporary))
        replay_json(root,"source_observation_audit.py",temporary,math/"source-observations.json")
        replay_json(root,"guard_assumptions.py",temporary,root/"cut-audit/guard-assumptions.json")
        if args.samples:
            output = temporary/"regions"
            subprocess.run([sys.executable,"-IB",str(root/"code/coordinate_audit.py"),
                            "--samples",str(args.samples),"--out",str(output)],check=True,capture_output=True)
            coordinates = root / "coordinate-audit"
            replay_json(root,"encoding_sensitivity.py",output,coordinates/"encoding-sensitivity.json","--samples",args.samples)
            replay_json(root,"predicate_context_audit.py",temporary,root/"cut-audit/predicate-context.json","--samples",args.samples)
            for reference in coordinates.iterdir():
                if not reference.is_file():
                    continue
                if load_json(output/reference.name)!=load_json(reference):
                    raise ValueError("coordinate audit did not reproduce the byte evidence")
    data = json.dumps(summary,ensure_ascii=False,indent=2)+"\n"
    if args.out:
        args.out.write_text(data,encoding="utf-8")
    else:
        print(data,end="")


if __name__ == "__main__":
    main()
