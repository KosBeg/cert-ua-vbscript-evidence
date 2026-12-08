"""Cross-check published aggregates, document integrity, and archived edition identity."""
import csv
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parents[1]
ROOT = HERE.parent


def load(path):
    return json.loads((HERE / path).read_text())


def require(condition, label):
    if not condition:
        raise ValueError(label)


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def coordinates_without(region):
    positions = {"startLine", "startColumn", "endLine", "endColumn", "charOffset",
                 "charLength", "byteOffset", "byteLength"}
    return {key: value for key, value in region.items() if key not in positions}


def without_region_coordinates(report):
    for run in report["runs"]:
        for record in run["results"]:
            direct = record.get("locations", []) + record.get("relatedLocations", [])
            for flow in record.get("codeFlows", []):
                for thread in flow["threadFlows"]:
                    direct.extend(step["location"] for step in thread["locations"])
            for loc in direct:
                pl = loc.get("physicalLocation")
                if pl is not None and "region" in pl:
                    pl["region"] = coordinates_without(pl["region"])
    return report


def main():
    entries = (HERE / "SHA256SUMS").read_text().splitlines()
    for entry in entries:
        expected, path = entry.split("  ", 1)
        require(digest(HERE / path) == expected, f"release artifact hash differs: {path}")
    with (HERE / "corpus/inventory.csv").open(encoding="utf-8") as handle:
        inventory = list(csv.DictReader(handle))
    require(len(inventory) == len({r["sha256"] for r in inventory}) == 97, "delivery inventory")
    require(len({r["cert_ua_article_id"] for r in inventory}) == 20, "delivery bulletin count")
    require(set(r["official_table_scope"] for r in inventory) == {"files-section"}, "official row scope")
    screen = load("corpus/scalar-screen.json")
    stats = screen["series"]
    require([(stats[s]["positions"], stats[s]["files"], stats[s]["reports"])
             for s in ("baseline", "additional", "hex-discovery")] ==
            [(44, 5, 3), (6, 6, 3), (95099, 29, 1)], "screening strata")
    require(len(screen["files"]) == 97, "file level coverage")
    design = load("scalar/design.json")
    require(sum(x["count"] for x in design["static_strata"]) == 95099, "static stratum total")
    require(design["other_control_positions"] + design["file_width_result_strata"]
            == design["runtime_positions"] == 166, "runtime experiment denominator")
    for path in ("scalar/native-summary.json", "scalar/wine-summary.json"):
        host, repeat = load(path)
        require(host == repeat, "host repeat differs")
        results = host["by_series"]
        require(sum(counts["sites"] for counts in results.values()) == 166, "site count")
        require(sum(counts["chr_equal"] for counts in results.values() if "chr_equal" in counts)
                == 154, "character observation count")
        for counts in results.values():
            require(counts["sites"] == counts["equal_number"] == counts["equal_subtype"] ==
                    counts["matches_ast_ir"], "scalar value and type count")
    comparison = load("scalar/vbsparkle-summary.json")["by_version_profile_and_mode"]
    for tool in comparison.values():
        require(sum(x.get("matches-oracle", 0) for x in tool.values()) == 332,
                "2 modes by 166 positions for each released tool")
    old = json.loads((ROOT / "coordinate-audit/historical-byte-regions-verified.sarif").read_text())
    complete = load("coordinates/complete-repair.sarif")
    require(without_region_coordinates(old) == without_region_coordinates(complete),
            "repair changed data outside coordinates")
    checks = load("coordinates/summary.json")
    require(checks["complete_repair"]["results"] == {"bounds-match": 2, "byte-only": 22},
            "full repair coordinate result")
    require(checks["corrected"]["by_container"]["codeFlows"] ==
            {"bounds-mismatch": 1, "conditional-mismatch": 11}, "remaining partial-repair spans")
    require(len(load("coordinates/repair-edits.json")) == 16, "edit trace count")
    holdout = load("coordinates/holdout-summary.json")
    require((holdout["anchors"], holdout["anchor_files"], holdout["anchor_bulletins"]) == (50, 30, 8),
            "authentic keyword coordinates")
    require((holdout["nel_test_positions"], holdout["nel_control_files"], holdout["nel_affected_positions"]) ==
            (5, 4, 3), "newline holdout")
    mock = load("coordinates/viewer-results.json")
    real = load("coordinates/extension-host-results.json")
    require(mock["summary"] == real["summary"] and mock["cases"] == real["cases"] == 181,
            "independent and Code - OSS host results")
    print(f"Verified {len(entries)} revision 6 artifacts and both studies' aggregate invariants.")


if __name__ == "__main__":
    main()
