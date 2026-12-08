"""Reconcile byte positions and SARIF text regions on verified local artifacts."""

import argparse
from bisect import bisect_right
from collections import Counter
from copy import deepcopy
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from allowlist import check_expression
from scan_conditions import comparisons


LINE_BREAK = re.compile(r"\r\n|\r|\n")
SARIF_NEWLINES = ["\r\n", "\r", "\n"]
SARIF_ENCODINGS = {"ascii": "US-ASCII", "utf-8": "UTF-8", "utf-16-le": "UTF-16", "utf-16-be": "UTF-16"}
CONTROL_KEYWORDS = {"dim", "if", "for", "do", "while", "sub", "function"}
SCANNER_PATH = "experiments/cert_ua/rozshyrennia/src/extract_sites.py"


def scanner_from(path):
    spec = importlib.util.spec_from_file_location("frozen_scanner", path)
    scanner = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(scanner)
    return scanner


def code_units(text):
    return len(text.encode("utf-16-le")) // 2


class SourceText:
    """Maintain source bytes and independently resolve UTF-16 text coordinates."""

    def __init__(self, raw):
        self.codec = None
        variants = ((b"\xef\xbb\xbf", "utf-8"), (b"\xff\xfe", "utf-16-le"), (b"\xfe\xff", "utf-16-be"))
        if raw.startswith((b"\xff\xfe\x00\x00", b"\x00\x00\xfe\xff")):
            return
        self.base, self.codec = next(((len(bom), codec) for bom, codec in variants if raw.startswith(bom)), (0, None))
        if self.codec is None and raw.isascii() and b"\0" not in raw:
            self.codec = "ascii"
        if self.codec is None:
            return
        self.raw = raw
        try:
            self.text = raw[self.base :].decode(self.codec)
        except UnicodeError:
            self.codec = None
            return
        self.lines = [0] + [m.end() for m in LINE_BREAK.finditer(self.text)]

    def _endpoint(self, pos):
        prefix = self.raw[self.base : pos].decode(self.codec)
        line = bisect_right(self.lines, len(prefix))
        on_line = prefix[self.lines[line - 1] :]
        column = code_units(on_line) + 1
        return line, column, code_units(prefix)

    def _byte_at(self, line, column):
        start = self.lines[line - 1]
        units = 1
        for i in range(start, len(self.text) + 1):
            if units == column:
                return self.base + len(self.text[:i].encode(self.codec))
            if i == len(self.text) or self.text[i] in "\r\n" or units > column:
                break
            units += 2 if ord(self.text[i]) > 0xFFFF else 1
        raise ValueError("UTF-16 column does not specify a character boundary")

    def resolve(self, start, end):
        region = {"byteOffset": start, "byteLength": end - start}
        if self.codec is None:
            return region
        if not self.base <= start < end <= len(self.raw):
            raise ValueError("byte region is outside decoded content")
        line, column, offset = self._endpoint(start)
        end_line, end_column, end_offset = self._endpoint(end)
        if (self._byte_at(line,column),self._byte_at(end_line,end_column)) != (start,end):
            raise ValueError("text locator does not round-trip to its independent byte region")
        region.update(startLine=line, startColumn=column, endLine=end_line, endColumn=end_column,
                      charOffset=offset, charLength=end_offset-offset)
        return region


def inspection(scanner, raw, source):
    _, positions, _ = scanner.analyse(raw, source)
    for row in positions:
        public_coordinate = row["kind"] not in {"chr_arg", "chrw_arg"}
        yield row["start"], row["end"], row["line"], "scalar", row["span_sha256"], public_coordinate
    enc, fmt, base, width, view = scanner.classify(raw, source["name"])
    if view is None:
        return
    first_keyword = None
    for block in scanner.blocks(view, fmt, Counter()):
        for tokens, _ in scanner.statements(view, *block):
            if first_keyword is None and tokens[0][0] == "id" and tokens[0][1].lower() in CONTROL_KEYWORDS:
                text, offset, line = tokens[0][1:]
                start, end = base+width*offset, base+width*(offset+len(text))
                first_keyword = start, end, line, "coordinate-control", "", True
            for _,_,_,_,_,_,fragment,_ in comparisons(tokens):
                start = base + width * fragment[0][2]
                end = base + width * (fragment[-1][2] + len(fragment[-1][1]))
                yield start, end, fragment[0][3], "comparison", "", True
    if first_keyword is not None:
        yield first_keyword


def sarif(records):
    artifacts = []
    indices = {}
    results = []
    for row in records:
        sha = row["file_sha256"]
        if sha not in indices:
            indices[sha] = len(artifacts)
            item = {"location": {"uri": "urn:sha256:" + sha}, "hashes": {"sha-256": sha}}
            if row["encoding"] is not None:
                item["encoding"] = SARIF_ENCODINGS[row["encoding"]]
            artifacts.append(item)
        physical = {"artifactLocation": {"index": indices[sha]}, "region": row["region"]}
        results.append({"ruleId": "source-region", "level": "note", "message": {"text": row["role"]},
                        "locations": [{"physicalLocation": physical}],
                        "properties": {"spanSha256": row["span_sha256"], "bulletin": row["bulletin"]}})
    version = (Path(__file__).resolve().parents[1] / "SARIF_EXPORTER_VERSION").read_text().strip()
    tool = {"driver":{"name":"VBScript source-region audit","version":version,
            "informationUri":"https://github.com/KosBeg/cert-ua-vbscript-evidence",
            "rules":[{"id":"source-region","shortDescription":{"text":"Verified source region"}}]}}
    return {"$schema":"https://docs.oasis-open.org/sarif/sarif/v2.1.0/os/schemas/sarif-schema-2.1.0.json",
            "version":"2.1.0", "runs":[{"tool":tool,"columnKind":"utf16CodeUnits","newlineSequences":SARIF_NEWLINES,
                                         "artifacts":artifacts,"results":results}]}


def historical_geometry(scanner, document, originals):
    """Compare existing SARIF line-only locations with their independent byte intervals."""
    corrected = deepcopy(document)
    results = []
    for run in corrected["runs"]:
        run["columnKind"] = "utf16CodeUnits"
        run["newlineSequences"] = SARIF_NEWLINES
        for result in run["results"]:
            for location in result["locations"]:
                physical = location["physicalLocation"]
                region = physical["region"]
                if set(region) != {"startLine", "byteOffset", "byteLength"}:
                    raise ValueError("unexpected historical locator fields")
                artifact = run["artifacts"][physical["artifactLocation"]["index"]]
                sha = artifact["hashes"]["sha-256"]
                raw, source, decoder = originals[sha]
                if decoder.codec is not None:
                    artifact["encoding"] = SARIF_ENCODINGS[decoder.codec]
                encoding, _, base, width, view = scanner.classify(raw, source["name"])
                if view is None:
                    raise ValueError("historical location in undecodable source")
                breaks = list(LINE_BREAK.finditer(view))
                line = region["startLine"]
                if not 1 <= line <= len(breaks) + 1:
                    raise ValueError("historical line is outside the source")
                first = 0 if line == 1 else breaks[line-2].end()
                last = len(view) if line > len(breaks) else breaks[line-1].start()
                implied = (base+width*first, base+width*last)
                actual = region["byteOffset"], region["byteOffset"]+region["byteLength"]
                if not implied[0] <= actual[0] < actual[1] <= implied[1]:
                    raise ValueError("historical span is outside even the recorded line")
                fixed = decoder.resolve(*actual)
                physical["region"] = fixed
                codec = ("utf-16-le" if "le" in encoding else "utf-16-be") if width == 2 else "latin-1"
                expression = raw[actual[0]:actual[1]].decode(codec)
                profile = "conditional" if "waited" in expression.lower() else "numeric"

                def admitted_by_scalar_gate(bounds):
                    piece = raw[bounds[0]:bounds[1]].decode(codec)
                    try:
                        check_expression(piece, profile)
                    except ValueError:
                        return False
                    return True

                results.append({"sha256":sha, "bulletin":source["rid"], "line":line,
                                "published_byte_span":actual,"line_defaults_imply_byte_span":implied,
                                "consistent":actual == implied,
                                "byte_span_admitted_by_scalar_gate":admitted_by_scalar_gate(actual),
                                "line_span_admitted_by_scalar_gate":admitted_by_scalar_gate(implied),
                                "semantic_region":fixed,
                                "span_sha256":hashlib.sha256(raw[actual[0]:actual[1]]).hexdigest()})
    return results, corrected


def collect(root, samples):
    scanner = scanner_from(root / SCANNER_PATH)
    inputs = scanner.load_inventory(root / "origins/inventory.csv")
    records = []
    originals = {}
    for source in inputs:
        raw, refusal = scanner.safe_read(samples, source)
        if refusal:
            raise ValueError("source inventory verification failed: " + refusal)
        decoder = SourceText(raw)
        originals[source["sha"]] = (raw, source, decoder)
        for start,end,line,role,expected_hash,public_coordinate in inspection(scanner,raw,source):
            sha = hashlib.sha256(raw[start:end]).hexdigest()
            if expected_hash and sha != expected_hash:
                raise ValueError("scalar span hash mismatch")
            region = decoder.resolve(start, end)
            if "startLine" in region and region["startLine"] != line:
                raise ValueError("text and frozen source line do not agree")
            records.append({"bulletin":source["rid"],"file_sha256":source["sha"],"role":role,
                            "encoding":decoder.codec,"frozen_line":line,"region":region,"span_sha256":sha,
                            "public_coordinate":public_coordinate})
    return scanner, originals, records


def run(root, samples, out):
    scanner, originals, records = collect(root, samples)
    tallies = Counter((v["role"], v["encoding"] or "byte-only",
                       "different-unit" if "charOffset" in v["region"] and
                       (v["region"]["charOffset"] != v["region"]["byteOffset"] or
                        v["region"]["charLength"] != v["region"]["byteLength"])
                       else "same-unit" if "charOffset" in v["region"] else "unavailable") for v in records)
    public = [{k:v for k,v in row.items() if k!="public_coordinate"} for row in records if row["public_coordinate"]]
    summary = {"files_checked":len(originals),"files_with_positions":len({r["file_sha256"] for r in records}),
               "positions":len(records),"published_region_count":len(public),
               "aggregate_only_region_count":len(records)-len(public), "by_role_encoding_and_coordinate": [
               {"role":r,"encoding":e,"mapping":m,"positions":v} for (r,e,m),v in sorted(tallies.items())]}
    historical = json.loads((root / "coordinate-audit/baseline/observations.sarif").read_text())
    audit, corrected = historical_geometry(scanner, historical, originals)
    summary["historical_locator_comparison"] = {"regions":len(audit),
        "inconsistent_locations":sum(not r["consistent"] for r in audit),
        "byte_span_scalar_admissions":sum(r["byte_span_admitted_by_scalar_gate"] for r in audit),
        "line_span_scalar_admissions":sum(r["line_span_admitted_by_scalar_gate"] for r in audit),
        "verified_combined_locations":sum("charOffset" in r["semantic_region"] for r in audit),
        "verified_byte_only_locations":sum("charOffset" not in r["semantic_region"] for r in audit)}
    out.mkdir(parents=True,exist_ok=True)
    files = (("regions.json",public),("regions.sarif",sarif(public)),("summary.json",summary),
             ("historical-geometry.json",audit),("historical-byte-regions-verified.sarif",corrected))
    for name,data in files:
        (out/name).write_text(json.dumps(data,ensure_ascii=True,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(summary))


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    p.add_argument("--samples", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    args = p.parse_args()
    run(args.root,args.samples,args.out)


if __name__ == "__main__":
    main()
