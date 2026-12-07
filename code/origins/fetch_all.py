"""Fetch the public article listing and every article (verified by id).
usage: python3 -I fetch_all.py <cache_dir> [--delay 0.6] [--ids 1,2,3]"""
import json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from certua_common import *

cache = sys.argv[1]
os.makedirs(os.path.join(cache, "raw"), exist_ok=True)
delay = 0.6
only = None
if "--delay" in sys.argv: delay = float(sys.argv[sys.argv.index("--delay") + 1])
if "--ids" in sys.argv: only = [int(x) for x in sys.argv[sys.argv.index("--ids") + 1].split(",")]

lp = os.path.join(cache, "listing.json")
if only is None:
    items, page, seen = [], 1, set()
    while True:
        raw, st, _ = http_get(f"{API}/all?page={page}&lang=uk")
        d = json.loads(raw)
        if not d.get("items"): break
        new = [a for a in d["items"] if a["id"] not in seen]
        if not new: break
        for a in new: seen.add(a["id"]); items.append({k: a.get(k) for k in ("id", "title", "date")})
        total = d.get("count")
        page += 1
        time.sleep(delay)
        if total and len(items) >= total: break
    json.dump({"count_reported": total, "items": items}, open(lp, "w"), ensure_ascii=False, indent=0)
    ids = [a["id"] for a in items]
    print("listing:", len(ids), "of", total)
else:
    ids = only
for n, aid in enumerate(sorted(set(ids) | set(PRIOR_NINE if only is None else []), reverse=True), 1):
    try:
        raw, meta = fetch_article_raw(aid, cache)
        print(n, aid, meta["raw_bytes"], meta["raw_sha256"][:12], flush=True)
    except Exception as e:
        print(n, aid, "FAIL", e, flush=True)
    time.sleep(delay)
