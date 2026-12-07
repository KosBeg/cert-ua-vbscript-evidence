#!/usr/bin/env python3
"""extract_sites.py - census of closed numeric VBScript expressions in hash-pinned, reviewed samples.

Static and read-only. Sample bytes are hashed, decoded as text and tokenised; nothing is executed,
evaluated, fetched or deobfuscated. Exported: closed numeric expressions (digits, + - * / \\ ^ Mod,
parentheses, CInt/CLng, and "&H.." only as the argument of CInt/CLng), their byte span and line.
Never exported: strings, other identifiers, surrounding statements. Run as:
    python3 -I extract_sites.py --inventory existing.csv --samples DIR --output DIR
Exit codes: 0 ok, 2 verification refusal (nothing analysed), 3 documented fragment not reproduced.
"""
import argparse, csv, hashlib, os, re, stat, struct, sys
from collections import Counter, defaultdict

MAX_BYTES = 64 << 20
INCR_CASE = ("6318634", "waited", "0.5")        # only dependent increment allowed: waited = waited + 0.5
CONVS, BINOPS = ("cint", "clng"), ("+", "-", "*", "/", "\\", "^")
HEX_STR = re.compile(r'"&[Hh][0-9A-Fa-f]+"')
NL = re.compile(r"\r\n|\r|\n")
SCRIPT = re.compile(r"<script\b([^>]*)>", re.I)
SCRIPT_END = re.compile(r"</script", re.I)
VBS_ATTR = re.compile(r"""(?:language|type)\s*=\s*["']?\s*(?:text/)?vbscript(?![\w.])""", re.I)
MARKUP = re.compile(r"<(?:!doctype|html|head|body|script|hta:|!--)", re.I)
CTRL = bytes(b for b in range(32) if b not in (9, 10, 12, 13))
FRAG = re.compile(r"(?:^| / )([ -~]+?) \| L(\d+) \[(\d+),(\d+)\)")   # ASCII "text | Ln [s,e)" in inventory
TOK = re.compile(r"""
   (?P<nl>\r\n|\r|\n)
  |(?P<cont>[ \t]+_[ \t]*(?:\r\n|\r|\n))
  |(?P<ws>[ \t]+)
  |(?P<cmt>'[^\r\n]*)
  |(?P<amb>(?:[‘-”\x91-\x94]|\xe2\x80[\x98-\x9d])[^\r\n]*)
  |(?P<str>"(?:[^"\r\n]+|"")*"?)
  |(?P<num>\d+(?:\.\d+)?|\.\d+)
  |(?P<id>[A-Za-z_][A-Za-z0-9_]*)
  |(?P<colon>:)
  |(?P<op>.)""", re.X)
SITE_COLS = ["site_id", "report_id", "md5", "sha256", "line", "start", "end", "kind", "expr",
             "span_sha256", "label", "shape", "expr_occurrence", "case_meta"]
FILE_COLS = ["order", "report_id", "local_filename", "declared_bytes", "md5", "sha256", "verified", "refusal",
             "encoding", "class", "blocks", "statements", "sites", "unique_expr", "dup_spans",
             "refused_candidates", "known_matched", "known_total"]


# ---------------------------------------------------------------- inventory and verified reading
def load_inventory(path):
    need = ["cert_ua_article_id", "md5", "sha256", "local_filename", "bytes"]
    with open(path, newline="", encoding="utf-8-sig") as f:
        rd = csv.DictReader(f)
        if any(c not in (rd.fieldnames or []) for c in need):
            sys.exit("inventory lacks required columns: " + ", ".join(need))
        rows = []
        for r in rd:
            row = dict(rid=r["cert_ua_article_id"].strip(), name=r["local_filename"], md5=r["md5"].strip().lower(),
                       sha=r["sha256"].strip().lower(), known=r.get("target_fragments_line_1based_bytes_0based_end_exclusive", ""))
            if not (re.fullmatch("[0-9a-f]{32}", row["md5"]) and re.fullmatch("[0-9a-f]{64}", row["sha"])
                    and r["bytes"].strip().isdigit() and row["rid"]):
                sys.exit("inventory row %d malformed" % (len(rows) + 1))
            row["size"] = int(r["bytes"])
            rows.append(row)
    if len({r["name"] for r in rows}) != len(rows):
        sys.exit("inventory has duplicate local_filename")
    return rows


def safe_read(samples, r):
    """Return (bytes, '') only for a plain regular file in `samples` whose length, MD5 and SHA-256 all match."""
    name = r["name"]
    if not name or name in (".", "..") or os.path.basename(name) != name or any(c in name for c in "/\\\0"):
        return None, "path_escape"
    p = os.path.join(samples, name)
    try:
        st = os.lstat(p)
    except OSError:
        return None, "missing"
    if stat.S_ISLNK(st.st_mode): return None, "symlink"
    if not stat.S_ISREG(st.st_mode): return None, "not_regular_file"
    if st.st_size != r["size"] or r["size"] > MAX_BYTES: return None, "size_mismatch"
    try:
        fd = os.open(p, os.O_RDONLY | os.O_NOFOLLOW | getattr(os, "O_NONBLOCK", 0))
        with os.fdopen(fd, "rb") as f:
            st2 = os.fstat(f.fileno())
            if (st2.st_dev, st2.st_ino) != (st.st_dev, st.st_ino): return None, "changed_during_read"
            data = f.read(r["size"] + 1)
    except OSError:
        return None, "unreadable"
    if len(data) != r["size"]: return None, "size_mismatch"
    if hashlib.md5(data, usedforsecurity=False).hexdigest() != r["md5"]: return None, "md5_mismatch"
    if hashlib.sha256(data).hexdigest() != r["sha"]: return None, "sha256_mismatch"
    return data, ""


# ---------------------------------------------------------------- encoding / format discrimination
def classify(data, name):
    """-> (encoding, class, base_offset, bytes_per_char, text_view or None). View index i <-> byte base + w*i."""
    n = len(data)
    if data[:4] in (b"\xff\xfe\x00\x00", b"\x00\x00\xfe\xff"):
        return "utf-32", "unsupported", 0, 1, None
    enc, base = None, 0
    if data[:2] == b"\xff\xfe": enc, base = "utf-16le-bom", 2
    elif data[:2] == b"\xfe\xff": enc, base = "utf-16be-bom", 2
    elif data[:3] == b"\xef\xbb\xbf": enc, base = "utf-8-bom", 3
    elif n >= 8:
        even, odd, half = data[0::2].count(0), data[1::2].count(0), n // 2
        if odd > .3 * half and even < .05 * half: enc = "utf-16le"
        elif even > .3 * half and odd < .05 * half: enc = "utf-16be"
    if enc and enc.startswith("utf-16"):
        m = (n - base) // 2                          # a dangling odd byte is ignored
        units = struct.unpack(("<" if "le" in enc else ">") + "%dH" % m, data[base:base + 2 * m])
        view, w = "".join(map(chr, units)), 2
    else:
        enc = enc or "8bit"                          # ASCII-compatible: only ASCII tokens matter, latin-1 keeps 1:1 offsets
        if 0 in data or len(data.translate(None, CTRL)) < n * 0.9:
            return enc, "binary", base, 1, None
        view, w = data[base:].decode("latin-1"), 1
    head = view[:2048].lstrip("﻿ \t\r\n")
    if head[:5].lower() == "<?xml": return enc, "xml", base, w, None
    if MARKUP.match(head) or name.lower().endswith((".htm", ".html", ".hta")): return enc, "html", base, w, view
    if head.startswith("<"): return enc, "xml", base, w, None
    return enc, "code", base, w, view


def blocks(view, cls, ref):
    """(start, end, first_line) ranges of VBScript: whole file for code, <script ...vbscript> bodies for html."""
    if cls == "code": return [(0, len(view), 1)]
    out, last = [], 0
    for m in SCRIPT.finditer(view):
        if m.start() < last or not VBS_ATTR.search(m.group(1)): continue
        end = SCRIPT_END.search(view, m.end())
        if not end:
            ref["unterminated_script_block"] += 1
            break
        last = end.start()
        out.append((m.end(), end.start(), 1 + len(NL.findall(view, 0, m.end()))))
    return out


# ---------------------------------------------------------------- quote/comment-aware statement scanner
def statements(view, bs, be, line):
    """Yield (tokens, conditional) per statement; token = (kind, text, view_index, line), ws/comments dropped.
    Statements end at newline, ':' or block end. 'Rem' comments only at statement start. Smart quotes and
    unterminated strings become 'amb' tokens that swallow the rest of the line. After ':' following a
    single-line If, the remaining statements on that line are flagged conditional."""
    T, cond, rem = [], False, False
    for m in TOK.finditer(view, bs, be):
        kind, text = m.lastgroup, m.group()
        if kind == "str" and text[1:].count('"') % 2 == 0: kind = "amb"
        if kind == "nl" or (kind == "cont" and rem):
            if T: yield T, cond
            T, cond, rem = [], False, False
            line += 1
        elif kind == "cont":
            T.append((kind, text, m.start(), line))
            line += 1
        elif rem or kind in ("ws", "cmt"):
            continue
        elif kind == "colon":
            if T:
                yield T, cond
                cond = cond or T[0][1].lower() == "if"
            T = []
        elif kind == "id" and not T and text.lower() == "rem": rem = True
        else: T.append((kind, text, m.start(), line))
    if T: yield T, cond


def numeric(T, k, depth=0):
    """Index just past a closed numeric expression starting at T[k], else None (no identifiers, no calls but CInt/CLng)."""
    if depth > 40: return None
    while True:
        while k < len(T) and T[k][0] == "op" and T[k][1] in ("+", "-"): k += 1
        if k >= len(T): return None
        kind, text = T[k][0], T[k][1]
        if kind == "num": k += 1
        elif kind == "op" and text == "(":
            k = numeric(T, k + 1, depth + 1)
            if k is None or k >= len(T) or T[k][1] != ")": return None
            k += 1
        elif kind == "id" and text.lower() in CONVS and k + 1 < len(T) and T[k + 1][1] == "(":
            k += 2
            k = k + 1 if k < len(T) and T[k][0] == "str" and HEX_STR.fullmatch(T[k][1]) else numeric(T, k, depth + 1)
            if k is None or k >= len(T) or T[k][1] != ")": return None
            k += 1
        else: return None
        if k < len(T) and ((T[k][0] == "op" and T[k][1] in BINOPS) or (T[k][0] == "id" and T[k][1].lower() == "mod")): k += 1
        else: return k


def harvest(T, cond, rid, ref):
    """Closed numeric spans of one statement -> [(first_tok, end_tok, kind, label, case_meta)]; counts refusals in `ref`."""
    low = [t[1].lower() for t in T]
    found = []
    closed = lambda a, b: a < b and numeric(T, a) == b
    if any(t[0] == "amb" for t in T): ref["ambiguous_quote_or_unterminated"] += 1
    if len(T) > 2 and T[0][0] == "id" and T[1][0] == "op" and low[1] == "=":      # whole assignment: ID = <rhs>
        if cond: ref["conditional_single_line_if"] += 1
        elif (rid == INCR_CASE[0] and len(T) == 5 and low[0] == INCR_CASE[1] and low[2] == low[0]
              and low[3] == "+" and T[4][1] == INCR_CASE[2]):
            found.append((2, 5, "increment_known", T[0][1], "known_case=%s:%s+%s" % INCR_CASE))
        elif closed(2, len(T)): found.append((2, len(T), "assign_rhs", T[0][1], ""))
        else: ref["non_numeric_rhs"] += 1
    elif low[0] == "for" and len(T) > 3 and T[1][0] == "id" and low[2] == "=":      # For v = lo To hi [Step s]
        depth, to, step = 0, None, None
        for n in range(3, len(T)):
            if T[n][0] == "op" and low[n] == "(": depth += 1
            elif T[n][0] == "op" and low[n] == ")": depth -= 1
            elif depth == 0 and T[n][0] == "id":
                if low[n] == "to" and to is None: to = n
                elif low[n] == "step" and to is not None and step is None: step = n
        if to is None: ref["for_non_numeric"] += 1
        else:
            for a, b, kind in ((3, to, "for_lower"), (to + 1, step or len(T), "for_upper")):
                if closed(a, b): found.append((a, b, kind, "", ""))
                else: ref["for_non_numeric"] += 1
    for n, t in enumerate(T):                                                     # Chr(<expr>) / ChrW(<expr>) anywhere
        if t[0] == "id" and low[n] in ("chr", "chrw") and n + 1 < len(T) and low[n + 1] == "(" and not (n and low[n - 1] == "."):
            e = numeric(T, n + 2)
            if e is not None and e < len(T) and low[e] == ")": found.append((n + 2, e, low[n] + "_arg", "", ""))
            else: ref["chr_non_numeric"] += 1
    return found


def export_safe(expr):
    """Last-line filter: only digits/operators/parens, CInt/CLng/Mod/waited and quoted &H literals may leave."""
    rest = HEX_STR.sub("", expr)
    return bool(re.fullmatch(r"[0-9A-Za-z_ \t.+\-*/\\^()]*", rest)) and all(
        w.lower() in ("cint", "clng", "mod", "waited") for w in re.findall(r"[A-Za-z_]\w*", rest))


def analyse(data, r):
    enc, cls, base, w, view = classify(data, r["name"])
    ref, sites, seen, occ = Counter(), [], set(), Counter()
    info = dict(encoding=enc, **{"class": cls}, blocks=0, statements=0, dup_spans=0)
    codec = "latin-1" if w == 1 else ("utf-16-le" if "le" in enc else "utf-16-be")
    for bs, be, line in (blocks(view, cls, ref) if view is not None else []):
        info["blocks"] += 1
        for T, cond in statements(view, bs, be, line):
            info["statements"] += 1
            for a, b, kind, label, case in harvest(T, cond, r["rid"], ref):
                i, j = T[a][2], T[b - 1][2] + len(T[b - 1][1])
                start, end, expr = base + w * i, base + w * j, view[i:j]
                if not export_safe(expr):
                    ref["export_filter"] += 1
                    continue
                if data[start:end].decode(codec) != expr:                        # byte-accuracy invariant
                    sys.exit("INVARIANT FAILED: offset/text mismatch in %s at %d" % (r["name"], start))
                if (start, end) in seen:                                          # dedup only identical spans
                    info["dup_spans"] += 1
                    continue
                seen.add((start, end))
                occ[expr] += 1
                sites.append(dict(
                    site_id="%s:%d-%d" % (r["md5"][:12], start, end), report_id=r["rid"], md5=r["md5"], sha256=r["sha"],
                    line=T[a][3], start=start, end=end, kind=kind, expr=expr,
                    span_sha256=hashlib.sha256(data[start:end]).hexdigest(), label=label,
                    shape="simple" if b - a == 1 and T[a][0] == "num" else "compound",
                    expr_occurrence=occ[expr], case_meta=case))
    return info, sites, ref


def known_check(r, sites):
    """Inventory-documented ASCII fragments 'text | Ln [s,e)': each must contain at least one captured site."""
    frags = [(int(l), int(s), int(e)) for t, l, s, e in FRAG.findall(r["known"]) if re.search(r"\d", t)]
    hit = [f for f in frags if any(s["line"] == f[0] and f[1] <= s["start"] and s["end"] <= f[2] for s in sites)]
    return len(hit), len(frags), [f for f in frags if f not in hit]


# ---------------------------------------------------------------- output
def write_csv(path, cols, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        wr = csv.DictWriter(f, cols, lineterminator="\n")
        wr.writeheader()
        wr.writerows(rows)


def fmt(counter):
    return ";".join("%s=%d" % kv for kv in sorted(counter.items()))


def main(argv=None):
    ap = argparse.ArgumentParser(description="Numeric-expression census over hash-verified VBScript samples.")
    for opt in ("--inventory", "--samples", "--output"): ap.add_argument(opt, required=True)
    a = ap.parse_args(argv)
    sys.stdout.reconfigure(errors="backslashreplace")
    rows = load_inventory(a.inventory)
    if os.path.islink(a.samples) or not os.path.isdir(a.samples): sys.exit("refused: --samples must be a real directory")
    rs, ro = os.path.realpath(a.samples), os.path.realpath(a.output)
    if os.path.islink(a.output) or ro == rs or ro.startswith(rs + os.sep): sys.exit("refused: --output must be a real directory outside --samples")
    os.makedirs(a.output, exist_ok=True)

    for r in rows: r["data"], r["refusal"] = safe_read(a.samples, r)           # phase 1: verify EVERY input first
    ledger = [dict(order=n, report_id=r["rid"], local_filename=r["name"], declared_bytes=r["size"], md5=r["md5"],
                   sha256=r["sha"], verified="no" if r["refusal"] else "yes", refusal=r["refusal"],
                   **{"class": "not_analysed"}) for n, r in enumerate(rows, 1)]
    bad = Counter(r["refusal"] for r in rows if r["refusal"])
    if bad:
        write_csv(os.path.join(a.output, "files.csv"), FILE_COLS, ledger)
        print("REFUSED, nothing analysed. refusal counts: " + fmt(bad))
        return 2

    all_sites, total_ref, missed = [], Counter(), []                             # phase 2: analysis
    for row, r in zip(ledger, rows):
        info, sites, ref = analyse(r.pop("data"), r)
        got, want, lost = known_check(r, sites)
        row.update(info, sites=len(sites), unique_expr=len({s["expr"] for s in sites}), refused_candidates=fmt(ref),
                   known_matched=got, known_total=want)
        missed += [(r["name"], f) for f in lost]
        all_sites += sites
        total_ref.update(ref)
    write_csv(os.path.join(a.output, "files.csv"), FILE_COLS, ledger)
    write_csv(os.path.join(a.output, "sites.csv"), SITE_COLS, all_sites)

    census = defaultdict(lambda: [0, set(), set()])                              # occurrences vs unique expressions
    for s in all_sites:
        for scope in (s["report_id"], "ALL"):
            c = census[(scope, s["kind"])]
            c[0] += 1; c[1].add(s["expr"]); c[2].add(s["md5"])
    write_csv(os.path.join(a.output, "census.csv"), ["report_id", "kind", "occurrences", "unique_expr", "files"],
              [dict(report_id=k[0], kind=k[1], occurrences=v[0], unique_expr=len(v[1]), files=len(v[2]))
               for k, v in sorted(census.items())])

    print("files=%d verified=%d sites=%d" % (len(rows), len(rows), len(all_sites)))
    for row in ledger:
        print("  %-3s %-8s %-12s %-10s sites=%-3d unique=%-3d refused[%s] known=%s/%s  %s" % (
            row["order"], row["report_id"], row["class"], row["encoding"], row["sites"], row["unique_expr"],
            row["refused_candidates"], row["known_matched"], row["known_total"], row["local_filename"][:40]))
    print("refusal counts (all files): " + (fmt(total_ref) or "none"))
    for (scope, kind), v in sorted(census.items()):
        if scope == "ALL": print("  census %-16s occurrences=%d unique_expr=%d files=%d" % (kind, v[0], len(v[1]), len(v[2])))
    for name, f in missed:
        print("INVARIANT UNMATCHED documented fragment L%d [%d,%d) in %s" % (f + (name,)), file=sys.stderr)
    return 3 if missed else 0


if __name__ == "__main__":
    sys.exit(main())
