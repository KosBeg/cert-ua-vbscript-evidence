"""Shared helpers: read-only access to the public cert.gov.ua article API.

Only the public article API (byId / all) is contacted. Images are taken from the
data: URIs embedded in the official article text (no other host is contacted).
"""
import base64, hashlib, html, json, os, re, struct, time, urllib.request, email.utils, datetime

API = "https://cert.gov.ua/api/articles"
UA = "Mozilla/5.0 (research-readonly)"
PRIOR_NINE = [6278521, 6318634, 38155, 6282902, 37626, 6276584, 6285731, 6281632, 4818341]


def sha256(b):
    return hashlib.sha256(b).hexdigest()


def http_get(url, timeout=90):
    req = urllib.request.Request(url, headers={
        "Accept": "application/json", "Referer": "https://cert.gov.ua/",
        "User-Agent": UA, "Cache-Control": "no-cache", "Pragma": "no-cache"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read(), r.status, dict(r.headers)


def fetch_article_raw(aid, cache_dir, retries=6, sleep=2.0):
    """Return (raw_bytes, meta). Response is accepted only if its id == aid.
    Cached raw bytes are re-validated for id before reuse."""
    p = os.path.join(cache_dir, "raw", f"a_{aid}.json")
    mp = p + ".meta.json"
    if os.path.exists(p) and os.path.exists(mp):
        raw = open(p, "rb").read()
        try:
            if int(json.loads(raw)["id"]) == aid:
                return raw, json.load(open(mp))
        except Exception:
            pass
    last = None
    for k in range(retries):
        url = f"{API}/byId?id={aid}&lang=uk&_={int(time.time()*1000)}{k}"
        try:
            raw, status, hdr = http_get(url)
            got = int(json.loads(raw)["id"])
        except Exception as e:
            last = repr(e); time.sleep(sleep); continue
        if got == aid:
            meta = {"requested_id": aid, "returned_id": got, "http_status": status,
                    "http_date_header": hdr.get("Date"), "attempts": k + 1,
                    "retrieved_utc": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
                    "api_url": f"{API}/byId?id={aid}&lang=uk", "raw_bytes": len(raw), "raw_sha256": sha256(raw)}
            open(p, "wb").write(raw)
            json.dump(meta, open(mp, "w"))
            return raw, meta
        last = f"returned id {got}"
        time.sleep(sleep)
    raise RuntimeError(f"article {aid}: no matching response ({last})")


def strip_html(t):
    t = re.sub(r"<img[^>]*>", " [IMG] ", t or "")
    t = re.sub(r"<br\s*/?>|</p>|</div>|</tr>|</li>|</pre>|</h\d>", "\n", t)
    t = re.sub(r"<[^>]+>", "", t)
    return html.unescape(t)


HEX32 = re.compile(r"(?<![0-9a-fA-F])[0-9a-fA-F]{32}(?![0-9a-fA-F])")
HEX64 = re.compile(r"(?<![0-9a-fA-F])[0-9a-fA-F]{64}(?![0-9a-fA-F])")


def file_section(text_html):
    """Return (header, [(row_1based, line_text_with_nbsp_preserved)]) of the first
    'Файли:' block (the <pre> that follows it, or the plain lines that follow)."""
    t = text_html
    m = re.search(r"Файли\s*:", t)
    if m is None:
        m = re.search(r"Файли(?=\s*</(?:em|strong|b|p|span)>\s*(?:</p>\s*)?<pre\b)", t, re.I)
    if not m:
        return None, []
    rest = t[m.end():]
    pm = re.search(r"<pre[^>]*>(.*?)</pre>", rest, re.S)
    if pm and pm.start() < 400:
        block = pm.group(1)
        block = re.sub(r"<[^>]+>", "", block)
    else:
        # fallback: paragraphs until the next <strong>/<h> header
        stop = re.search(r"<(h\d|strong)", rest)
        block = rest[: stop.start()] if stop else rest[:20000]
        block = re.sub(r"<br\s*/?>|</p>", "\n", block)
        block = re.sub(r"<[^>]+>", "", block)
    block = html.unescape(block)
    lines = [l for l in block.split("\n") if l.strip()]
    return "Файли:", [(i + 1, l) for i, l in enumerate(lines)]


def extract_images(text_html):
    """Yield (index_1based, mime, bytes) for embedded data: URIs, in document order."""
    out = []
    for i, m in enumerate(re.finditer(r'<img[^>]+src="data:(image/[a-z0-9.+-]+);base64,([^"]+)"', text_html or ""), 1):
        out.append((i, m.group(1), base64.b64decode(m.group(2))))
    return out


def png_size(b):
    if b[:8] == b"\x89PNG\r\n\x1a\n":
        return struct.unpack(">II", b[16:24])
    return None


def pub_iso(date_dmy):
    d, m, y = date_dmy.split(".")
    return f"{y}-{m}-{d}"
