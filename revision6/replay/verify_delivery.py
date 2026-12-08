"""Validate research copies against two hash columns on a single official CERT-UA row."""
import argparse
from collections import Counter, defaultdict
import csv
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

def read_csv(path, delimiter=","):
    with path.open(encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle, delimiter=delimiter))


def verify(package, cache, request, files):
    sys.path[:0] = [str(package / "code"), str(package / "code/origins")]
    from coordinate_audit import SCANNER_PATH, scanner_from
    from certua_common import HEX32, HEX64, file_section, strip_html
    scanner = scanner_from(package / SCANNER_PATH)
    requested = read_csv(request, "\t")
    observed_articles = {r["article_id"]: r["response_sha256"]
                         for r in read_csv(package / "origins/articles-inspected.csv")}
    report_text = {}
    old = scanner.load_inventory(package / "origins/inventory.csv")
    rejects, files_verified = [], []
    by_report = defaultdict(Counter)
    for row in requested:
        md5, sha, rid = row["MD5"], row["SHA-256"], row["ID CERT-UA"]
        if not re.fullmatch("[0-9a-f]{32}", md5) or not re.fullmatch("[0-9a-f]{64}", sha):
            raise ValueError("malformed published hash")
        if rid not in report_text:
            src = cache / f"a_{rid}.json"
            content = src.read_bytes()
            digest = sha256(content).hexdigest()
            meta = json.loads(src.with_suffix(".json.meta.json").read_text())
            article = json.loads(content)
            if digest != observed_articles[rid] or digest != meta["raw_sha256"] or (
                str(article["id"]) != rid or str(meta["returned_id"]) != rid
            ):
                raise ValueError(f"archived official response for {rid} failed verification")
            _, section = file_section(article["text"])
            # Some bulletins use multiple source tables. The secondary traversal
            # still requires both unique hashes and the published name on one line.
            all_lines = list(enumerate(strip_html(article["text"]).splitlines(), 1))
            report_text[rid] = (article["date"], article["title"], digest, section, all_lines)
        date, title, response_hash, section, all_lines = report_text[rid]
        published = " ".join(row["Опубліковане імʼя"].split())
        def matching(lines):
            return [
                idx for idx, line in lines
                if [m.lower() for m in HEX32.findall(line)] == [md5]
                and [m.lower() for m in HEX64.findall(line)] == [sha]
                and published.casefold() in " ".join(line.split()).casefold()
            ]
        primary = matching(section)
        fallback = matching(all_lines) if not primary else []
        origin = "files-section" if primary else "official-text"
        evidence = primary or fallback
        if not evidence:
            rejects.append({"md5": md5, "report": rid, "reason": "official-row-unverified"})
            continue
        loc = files / md5
        try:
            size = loc.lstat().st_size
        except FileNotFoundError:
            size = -1
        original, reason = scanner.safe_read(files, {"name": md5, "size": size, "md5": md5, "sha": sha})
        if reason:
            rejects.append({"md5": md5, "report": rid, "reason": reason})
            continue
        assert len(original) == size
        scripts = re.findall(r"\.(vbs|vbe|hta|html?|xhtml)(?=$|[^a-z0-9.])", published, re.I)
        name_class = scripts[-1].lower() if scripts else "other"
        record = {
            "cert_ua_article_id": rid,
            "cert_ua_url": f"https://cert.gov.ua/article/{rid}",
            "report_date": date,
            "report_title": title,
            "filename_in_report": published,
            "official_response_sha256": response_hash,
            "official_table_scope": origin,
            "official_row": "|".join(map(str, evidence)),
            "file_class": name_class,
            "first_request": row["Перший запит"] == "Так",
            "local_filename": md5,
            "bytes": size,
            "md5": md5,
            "sha256": sha,
        }
        by_report[rid][name_class] += 1
        files_verified.append(record)
    observed_old = {r["sha"] for r in old if not scanner.safe_read(files, r)[1]}
    all_authentic = observed_old | {r["sha256"] for r in files_verified}
    tracked = {r["name"] for r in old} | {r["MD5"] for r in requested}
    summary = {
        "requested_rows": len(requested), "verified_new": len(files_verified),
        "old_verified": len(observed_old), "unique_verified_files": len(all_authentic),
        "verified_reports_new": len(by_report),
        "verified_reports_total": len(set(by_report) | {r["rid"] for r in old}),
        "verified_bytes_new": sum(r["bytes"] for r in files_verified),
        "requested_priority_verified": sum(r["first_request"] for r in files_verified),
        "file_classes_new": dict(Counter(r["file_class"] for r in files_verified)),
        "other_local_regular_files": sum(p.name not in tracked and p.is_file() for p in files.iterdir()),
        "official_row_scopes": dict(Counter(r["official_table_scope"] for r in files_verified)),
        "new_by_report": {rid: dict(counts) for rid, counts in sorted(by_report.items())},
        "reasons_for_exclusion": dict(Counter(r["reason"] for r in rejects)),
    }
    return summary, files_verified, rejects


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for opt in ("package", "cache", "request", "samples", "out"):
        p.add_argument("--" + opt, type=Path, required=True)
    args = p.parse_args()
    summary, rows, rejects = verify(args.package, args.cache, args.request, args.samples)
    args.out.mkdir(exist_ok=False)
    with (args.out / "inventory.csv").open("w", encoding="utf-8", newline="") as handle:
        fieldnames = list(rows[0])
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)
    for name, obj in (("summary", summary), ("excluded", rejects)):
        (args.out / f"{name}.json").write_text(json.dumps(obj, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
