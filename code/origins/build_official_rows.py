"""Crosswalk: for each local perevirka-samples.csv row, find the exact official
'Файли:' line carrying that MD5 in the freshly fetched (id-verified) API response.
usage: python3 -I build_official_rows.py <cache_dir> <perevirka-samples.csv> <out_dir>"""
import csv, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from certua_common import *

cache, local_csv, out = sys.argv[1:4]
rows = list(csv.DictReader(open(local_csv, encoding="utf-8")))
out_rows = []
for r in rows:
    aid = int(r["cert_ua_article_id"])
    raw, meta = fetch_article_raw(aid, cache)
    d = json.loads(raw)
    assert int(d["id"]) == aid
    hdr, lines = file_section(d["text"])
    md5 = r["md5"].lower()
    hits = [(n, l) for n, l in lines if md5 in l.lower()]
    rec = {
        "local_order": r["order"], "article_id_requested": aid, "article_id_returned": int(d["id"]),
        "official_url": f"https://cert.gov.ua/article/{aid}", "api_url": meta["api_url"],
        "title": d["title"], "date_dd_mm_yyyy": d["date"], "publication_date_utc": pub_iso(d["date"]),
        "publication_time_note": "API gives calendar date only (no time of day)",
        "http_date_header_utc": meta["http_date_header"], "retrieved_utc": meta["retrieved_utc"],
        "official_response_sha256": meta["raw_sha256"], "official_response_bytes": meta["raw_bytes"],
        "section": hdr, "local_md5": md5, "local_sha256": r["sha256"].lower(), "local_row_hint": r["file_indicator_row"],
        "n_lines_in_section": len(lines), "n_lines_with_md5": len(hits),
    }
    if len(hits) >= 1:
        n, l = hits[0]
        m5 = HEX32.findall(l); s256 = HEX64.findall(l)
        fname = l
        for h in m5 + s256: fname = fname.replace(h, "")
        rec.update({
            "official_row_in_files_section": n, "row_matches_local_hint": str(n) == r["file_indicator_row"],
            "official_line_text": l, "official_line_text_json": json.dumps(l, ensure_ascii=False),
            "official_md5": m5[0].lower() if m5 else "", "official_sha256": s256[0].lower() if s256 else "",
            "official_filename_field": " ".join(fname.replace(" ", " ").split()),
            "sha256_agrees_with_local": bool(s256) and s256[0].lower() == r["sha256"].lower(),
            "official_line_sha256": sha256(l.encode("utf-8")),
            "status": "OFFICIAL_LINE_FOUND" if len(hits) == 1 else "MULTIPLE_LINES",
        })
    else:
        rec.update({"status": "MD5_NOT_IN_OFFICIAL_SECTION"})
    out_rows.append(rec)
cols = ["local_order", "article_id_requested", "article_id_returned", "official_url", "api_url", "title", "date_dd_mm_yyyy",
        "publication_date_utc", "publication_time_note", "http_date_header_utc", "retrieved_utc", "official_response_sha256",
        "official_response_bytes", "section", "official_row_in_files_section", "local_row_hint", "row_matches_local_hint",
        "official_line_text_json", "official_line_sha256", "official_md5", "official_sha256", "official_filename_field",
        "local_md5", "local_sha256", "sha256_agrees_with_local", "n_lines_in_section", "n_lines_with_md5", "status"]
os.makedirs(out, exist_ok=True)
with open(os.path.join(out, "official_rows.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, cols, extrasaction="ignore"); w.writeheader(); w.writerows(out_rows)
ok = sum(r["status"] == "OFFICIAL_LINE_FOUND" and r.get("sha256_agrees_with_local") for r in out_rows)
print(f"{len(out_rows)} local rows; {ok} with exact official line and agreeing SHA-256")
for r in out_rows: print(r["local_order"], r["article_id_requested"], r["status"], r.get("official_row_in_files_section"), r.get("row_matches_local_hint"), r.get("sha256_agrees_with_local"))
