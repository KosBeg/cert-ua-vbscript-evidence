"""Scan every cached (id-verified) official article for 'Файли' indicator lines naming a .vbs file.
Hash IoC metadata only; no file is fetched. usage: scan_vbs_iocs.py <cache_dir> <local_csv> <out_dir>"""
import csv, collections, glob, html, json, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from certua_common import *
cache, local_csv, out = sys.argv[1:4]
local = list(csv.DictReader(open(local_csv, encoding="utf-8")))
local_md5 = {r["md5"].lower() for r in local}
local_sha = {r["sha256"].lower() for r in local}
HDR = re.compile(r"^\s*(Файли|Мережеві|Хостові|Network|Files|Host)[^\n]{0,60}$", re.I)
rows, arts_scanned, arts_with_files, parse_notes = [], 0, 0, []
for p in sorted(glob.glob(os.path.join(cache, "raw", "a_*.json"))):
    if p.endswith(".meta.json"): continue
    raw = open(p, "rb").read(); d = json.loads(raw); aid = int(d["id"])
    meta = json.load(open(p + ".meta.json"))
    assert meta["returned_id"] == aid and meta["raw_sha256"] == sha256(raw)
    arts_scanned += 1
    # keep the exact <pre> / paragraph line structure: split html on block ends
    t = re.sub(r"<br\s*/?>|</p>|</div>|</li>|</pre>|</h\d>|\n", "\n", d["text"])
    t = html.unescape(re.sub(r"<[^>]+>", "", t))
    sect, n, any_files = None, 0, False
    for line in t.split("\n"):
        if not line.strip(): continue
        if HDR.match(line) and not HEX32.search(line) and not HEX64.search(line):
            sect = line.strip(); n = 0; any_files |= sect.lower().startswith(("файли", "files")); continue
        if sect and sect.lower().startswith(("файли", "files")):
            n += 1
            if re.search(r"\.vbs\b", line, re.I) and (HEX32.search(line) or HEX64.search(line)):
                m5, s2 = HEX32.findall(line), HEX64.findall(line)
                f = line
                for h in m5 + s2: f = f.replace(h, "")
                rows.append({"article_id": aid, "title": d["title"], "publication_date_utc": pub_iso(d["date"]),
                             "official_url": f"https://cert.gov.ua/article/{aid}", "official_response_sha256": meta["raw_sha256"],
                             "section": sect, "row_in_section": n, "line_text_json": json.dumps(line, ensure_ascii=False),
                             "md5": (m5[0].lower() if m5 else ""), "sha256": (s2[0].lower() if s2 else ""),
                             "filename_field": " ".join(f.replace(" ", " ").split()),
                             "in_local_17": (m5 and m5[0].lower() in local_md5) or (s2 and s2[0].lower() in local_sha) or False})
    arts_with_files += any_files
    if not any_files: parse_notes.append(aid)
for r in rows: r["in_local_17"] = bool(r["in_local_17"])
cols = list(rows[0].keys())
os.makedirs(out, exist_ok=True)
with open(os.path.join(out, "vbs_ioc_scan.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, cols); w.writeheader(); w.writerows(rows)


def stats(rs):
    keys_md5 = [r["md5"] for r in rs if r["md5"]]; keys_sha = [r["sha256"] for r in rs if r["sha256"]]
    pairs = [(r["md5"], r["sha256"]) for r in rs]
    return {"rows": len(rs), "articles": len({r["article_id"] for r in rs}),
            "rows_with_md5": len(keys_md5), "unique_md5": len(set(keys_md5)),
            "rows_with_sha256": len(keys_sha), "unique_sha256": len(set(keys_sha)),
            "unique_md5_sha256_pairs": len(set(pairs)), "duplicate_rows_by_pair": len(pairs) - len(set(pairs))}


loc = [r for r in rows if r["in_local_17"]]
add = [r for r in rows if not r["in_local_17"]]
loc_pairs = {(r["md5"], r["sha256"]) for r in loc}
st = {"articles_scanned": arts_scanned, "articles_with_a_Files_section": arts_with_files,
      "articles_without_parsed_Files_section": len(parse_notes),
      "all_vbs_rows": stats(rows), "rows_matching_local_17": stats(loc), "additional_rows_beyond_local_17": stats(add),
      "local_rows_expected": len(local), "local_unique_md5": len(local_md5), "local_unique_sha256": len(local_sha),
      "additional_unique_md5_not_in_local": len({r["md5"] for r in add if r["md5"]} - local_md5),
      "additional_unique_sha256_not_in_local": len({r["sha256"] for r in add if r["sha256"]} - local_sha),
      "additional_by_article": dict(collections.Counter(r["article_id"] for r in add)),
      "note": "Counts are hash-IoC entries named *.vbs in 'Файли' sections of the id-verified official API responses. They are not samples or files; duplicates are counted separately from unique hashes."}
json.dump(st, open(os.path.join(out, "vbs_scan_stats.json"), "w"), ensure_ascii=False, indent=1)
print(json.dumps(st, ensure_ascii=False, indent=1))
