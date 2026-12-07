#!/usr/bin/env python3
"""flow.py - neutral def-use / control experiment over hash-pinned, reviewed local samples (paper B).

STATIC AND READ-ONLY.  Sample bytes are only hashed, decoded as text data and tokenised with the audited
helper (extract_sites.classify / blocks / statements).  Nothing from a sample is executed, evaluated,
fetched, deobfuscated or sent anywhere.  The only analysis engine is the repository's own
`prototype.analyze` ("vbs" dialect), fed the EXACT source statements (token-verified, whitespace-only gaps).

Exported (CSV/JSON) and printed: only statements that pass a closed grammar -- identifiers (<= 32 chars,
no reserved words / functions / objects), decimal numbers, + - * / \\ ^ Mod, comparisons, And Or Xor Not,
parentheses, and the keywords If/Then/Else/End If.  No string literal, call, member access, path, command or
network name can pass.  Console output uses alpha-renamed "shapes" (v1, v2, ...) plus hashes and offsets.

    python3 -I flow.py --inventory perevirka-samples.csv --samples DIR --out DIR [--root /home/user/phd]

Exit: 0 ok | 2 verification refusal (nothing analysed) | 3 documented known statement not reproduced.

Evidence produced
  (a) dependent right-hand sides / updates          x = y, x = x + 0.5, x = y + 1 ...
  (b) one variable defined several times per file   different literal / dependent RHS (location-less merge misleads)
  (c) neutral guards                                balanced If / Else / End If whose every line is safe
Units analysed by the prototype (exact text, per-report dedup, per-site denominators kept):
  assign = one statement alone | guard = balanced If region | group = >=2 contiguous top-level items
Outcome classes per mode (raw / local / full): closed (no external input), assumed (declared inputs, conditional
bv32 assumption = read-before-defined identifiers, plus the prior value of conditionally defined outputs),
refused (prototype says unsupported / unknown), disproved / error / timeout (kept separate, never merged).
The prototype is NOT modified: generic symbol arithmetic and floats are refused honestly; x = y copy is accepted.
"""
import argparse, csv, hashlib, importlib.util, json, os, re, signal, sys
from collections import Counter, defaultdict
from types import SimpleNamespace as NS

sys.dont_write_bytecode = True
HELPER_REL = "experiments/cert_ua/rozshyrennia/src/extract_sites.py"
MAX_ID, MAX_STMT, MAX_GROUP, MAX_REGION = 32, 240, 24, 60
MODES = ("raw", "local", "full")
# proven authentic complete statements (source hashes / byte ranges are in the inventory CSV, column
# target_fragments_...): (report id, exact statement, role)
KNOWN = (("6318634", "waited = waited + 0.5", "dependent increment"),
         ("6282902", "maxFileSize = 1073741824", "literal assignment"))
ARITH, CMPCH, WORDOPS = set("+-*/\\^"), "<>=", {"mod", "and", "or", "xor", "not"}
SAFE_TXT = re.compile(r"[A-Za-z0-9_ \t.+\-*/\\^()=<>]+")
EXTRA_DENY = set("if else elseif end set dim const let call do loop while wend select case exit next sub function "
                 "class private public default redim on option byval byref then to step each in with".split())


class Timeout(Exception):
    pass


def _alarm(signum, frame):
    raise Timeout()


# ------------------------------------------------------------------------------------------------ modules
def find_root(inventory, given):
    if given:
        return os.path.realpath(given)
    d = os.path.dirname(os.path.realpath(inventory))
    while d != os.path.dirname(d):
        if os.path.isfile(os.path.join(d, "prototype", "__init__.py")) and os.path.isfile(os.path.join(d, HELPER_REL)):
            return d
        d = os.path.dirname(d)
    return "/home/user/phd"


def load_modules(root):
    hp = os.path.join(root, HELPER_REL)
    if not os.path.isfile(hp) or not os.path.isfile(os.path.join(root, "prototype", "__init__.py")):
        sys.exit("refused: --root must contain %s and prototype/" % HELPER_REL)
    spec = importlib.util.spec_from_file_location("extract_sites_helper", hp)
    H = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(H)
    sys.path.insert(0, root)
    import prototype as P
    from prototype.frontends import RESERVED
    if not os.path.realpath(P.__file__).startswith(root + os.sep):
        sys.exit("refused: prototype imported from outside --root")
    return H, P, set(RESERVED) | EXTRA_DENY


# ------------------------------------------------------------------------------------------------ grammar
def norm_tokens(T, deny):
    out, i = [], 0
    while i < len(T):
        k, t, ix = T[i][0], T[i][1], T[i][2]
        if k == "op":
            if t in CMPCH and i + 1 < len(T) and T[i + 1][0] == "op" and T[i + 1][2] == ix + 1 \
                    and t + T[i + 1][1] in ("<>", "<=", ">=", "=<", "=>"):
                out.append(("cmp", t + T[i + 1][1]))
                i += 2
                continue
            if t in CMPCH: out.append(("cmp", t))
            elif t in ARITH: out.append(("op", t))
            elif t in "()": out.append(("par", t))
            else: return None
        elif k == "num": out.append(("num", t))
        elif k == "id":
            lo = t.lower()
            if lo in WORDOPS: out.append(("word", lo))
            elif lo in deny or len(t) > MAX_ID: return None
            elif i + 1 < len(T) and T[i + 1][0] == "op" and T[i + 1][1] == "(": return None   # call / array index
            else: out.append(("id", lo))
        else: return None                                                                       # str, amb, cont ...
        i += 1
    return out


def parse_expr(T, deny):
    """Closed grammar check of an expression token list -> info dict or None."""
    n = norm_tokens(T, deny)
    if not n: return None
    info = dict(reads=[], cmp=0, logic=0, flt=0, arith=0, nid=0, nnum=0, ops=0)
    need, depth = True, 0
    for k, v in n:
        if need:
            if k == "num":
                info["nnum"] += 1; info["flt"] += "." in v; need = False
            elif k == "id":
                info["nid"] += 1; need = False
                if v not in info["reads"]: info["reads"].append(v)
            elif k == "par" and v == "(":
                depth += 1
                if depth > 40: return None
            elif k == "op" and v in "+-": pass
            elif k == "word" and v == "not": info["logic"] += 1
            else: return None
        elif k in ("op", "cmp", "word") and not (k == "word" and v == "not"):
            need = True; info["ops"] += 1
            info["cmp" if k == "cmp" else ("logic" if k == "word" and v != "mod" else "arith")] += 1
        elif k == "par" and v == ")":
            depth -= 1
            if depth < 0: return None
        else: return None
    return None if need or depth else info


def rhs_class(i):
    if i["cmp"]: return "comparison"
    if i["nid"] == 0: return "literal" if i["ops"] == 0 else "closed_expr"
    if i["nnum"] == 0 and i["ops"] == 0: return "copy"
    return "dependent_expr"


def shape(text, deny):
    names = {}
    def sub(m):
        w = m.group(0)
        if w.lower() in WORDOPS or w.lower() in ("if", "then", "else", "end"): return w
        return names.setdefault(w.lower(), "v%d" % (len(names) + 1))
    return re.sub(r"[A-Za-z_]\w*", sub, re.sub(r"\d{5,}", "N", text))


def classify_stmt(s, deny):
    """Fill s.kind in {assign, if_head, else, end_if, inline_if, None}, s.lhs, s.info, s.other (nonnumeric def)."""
    T = s.T
    s.kind = s.lhs = s.info = s.other = None
    if any(t[0] in ("amb", "cont", "str") for t in T) or len(s.text) > MAX_STMT or not SAFE_TXT.fullmatch(s.text):
        ok = False
    else:
        ok = True
    lo0 = T[0][1].lower() if T[0][0] == "id" else ""
    if lo0 == "set" and len(T) > 1 and T[1][0] == "id": s.other = T[1][1].lower()
    elif lo0 == "for" and len(T) > 2 and T[1][1].lower() == "each" and T[2][0] == "id": s.other = T[2][1].lower()
    elif T[0][0] == "id" and len(T) > 1 and T[1][0] == "op" and T[1][1] == "=": s.other = lo0     # tentatively
    if not ok or not lo0:
        return
    if lo0 == "if" and len(T) >= 3:
        last = T[-1][1].lower()
        if last == "then" and T[-1][0] == "id":
            i = parse_expr(T[1:-1], deny)
            if i: s.kind, s.info = "if_head", i
            return
        for k in range(2, len(T) - 1):
            if T[k][0] == "id" and T[k][1].lower() == "then":
                i = parse_expr(T[1:k], deny)
                if i and T[k + 1][0] == "id" and k + 3 < len(T) + 0 and T[k + 2][1] == "=" and parse_expr(T[k + 3:], deny):
                    s.kind, s.info = "inline_if", i
                return
        return
    if lo0 == "else" and len(T) == 1: s.kind = "else"; return
    if lo0 == "end" and len(T) == 2 and T[1][1].lower() == "if": s.kind = "end_if"; return
    if len(T) > 2 and T[1][0] == "op" and T[1][1] == "=" and lo0 not in deny and len(T[0][1]) <= MAX_ID:
        i = parse_expr(T[2:], deny)
        if i:
            s.kind, s.info, s.lhs, s.other = "assign", i, lo0, None


# ------------------------------------------------------------------------------------------------ file scan
def scan_file(H, data, r, deny):
    enc, cls, base, w, view = H.classify(data, r["name"])
    info = dict(encoding=enc, **{"class": cls}, blocks=0, statements=0)
    ref, stmts = Counter(), []
    codec = "latin-1" if w == 1 else ("utf-16-le" if "le" in enc else "utf-16-be")
    if view is None: return info, stmts, ref
    proc_n = 0
    for bi, (bs, be, line) in enumerate(H.blocks(view, cls, ref)):
        info["blocks"] += 1
        loop = ifd = proc = 0
        for T, cond in H.statements(view, bs, be, line):
            info["statements"] += 1
            i, j = T[0][2], T[-1][2] + len(T[-1][1])
            s = NS(T=T, cond=cond, bi=bi, line=T[0][3], text=view[i:j], start=base + w * i, end=base + w * j,
                   ctx=None, flags=set(), md5=r["md5"], rid=r["rid"], sid=None)
            if data[s.start:s.end].decode(codec) != s.text:
                sys.exit("INVARIANT FAILED: offset/text mismatch in %s at %d" % (r["name"], s.start))
            classify_stmt(s, deny)
            lo0 = T[0][1].lower() if T[0][0] == "id" else ""
            if lo0 in ("function", "sub", "property") and not (len(T) > 1 and T[1][1].lower() in ("get", "let", "set") and False):
                proc_n += 1; proc = proc_n
            elif lo0 == "end" and len(T) > 1 and T[1][1].lower() in ("function", "sub", "property"): proc = 0
            elif lo0 in ("for", "do", "while"): loop += 1
            elif lo0 in ("next", "loop", "wend"): loop = max(0, loop - 1)
            if s.kind == "if_head": ifd += 1
            elif s.kind == "end_if": ifd = max(0, ifd - 1)
            elif lo0 == "if" and s.kind is None and T[-1][1].lower() == "then" and T[-1][0] == "id": ifd += 1
            s.ctx = (loop, ifd, proc)
            stmts.append(s)
    return info, stmts, ref


# ------------------------------------------------------------------------------------------------ units
def match_end(run, i):
    stack = []
    for k in range(i, len(run)):
        kd = run[k].kind
        if kd == "if_head": stack.append(False)
        elif kd == "else":
            if not stack or stack[-1]: return None
            stack[-1] = True
        elif kd == "end_if":
            if not stack: return None
            stack.pop()
            if not stack: return k
    return None


def split_run(run):
    """Safe contiguous statements -> segments of top-level items (assign = [s], balanced If region = [s...])."""
    segs, cur, i, lost = [], [], 0, False
    while i < len(run):
        s = run[i]
        if lost: s.flags.add("guard_context_lost")
        if s.kind == "assign": cur.append([s]); i += 1
        elif s.kind == "if_head":
            j = match_end(run, i)
            if j is None:
                s.flags.add("unclosed_if"); segs.append(cur); cur, lost = [], True; i += 1
            else:
                cur.append(run[i:j + 1]); i = j + 1
        else:
            segs.append(cur); cur, lost = [], True; i += 1
    segs.append(cur)
    return [c for c in segs if c]


def inputs_of(stmts):
    """Identifiers read before being definitely defined + prior value of conditionally defined outputs."""
    defined, inputs, frames, outs = set(), [], [], []
    def read(names):
        for n in names:
            if n not in defined and n not in inputs: inputs.append(n)
    for s in stmts:
        if s.kind == "if_head": read(s.info["reads"]); frames.append([set(defined), None])
        elif s.kind == "else": frames[-1][1] = set(defined); defined = set(frames[-1][0])
        elif s.kind == "end_if":
            before, then = frames.pop()
            defined = before if then is None else (then & defined)
        elif s.kind == "assign":
            read(s.info["reads"]); defined.add(s.lhs)
            if s.lhs not in outs: outs.append(s.lhs)
    for o in outs:
        if o not in defined and o not in inputs: inputs.append(o)
    return outs, inputs


def make_unit(utype, stmts, r):
    outs, ins = inputs_of(stmts)
    text = "\n".join(s.text for s in stmts)
    a = [s for s in stmts if s.kind == "assign"]
    return NS(type=utype, stmts=stmts, text=text, rid=r["rid"], md5=r["md5"], outputs=outs, inputs=ins,
              key=(r["rid"], utype, text), start=stmts[0].start, end=stmts[-1].end, line=stmts[0].line,
              n_assign=len(a), n_guard=sum(s.kind == "if_head" for s in stmts),
              dependent=any(s.info["reads"] for s in a), has_cmp=any(s.info["cmp"] for s in a),
              has_float=any(s.info["flt"] for s in stmts if s.info), has_cmp_guard=any(
                  s.info["cmp"] for s in stmts if s.kind == "if_head"))


def build_units(stmts, r, ref):
    """-> (assign_sites, units). Every safe assignment is a site and an 'assign' unit; plus guard and group units."""
    sites, units, run = [], [], []
    def flush():
        if not run: return
        for seg in split_run(run):
            items = [x for it in seg for x in [it]]
            for it in items:
                if it[0].kind == "if_head":
                    if len(it) <= MAX_REGION: units.append(make_unit("guard", it, r))
                    else: ref["region_too_large"] += 1
            chunk, n = [], 0
            for it in items + [None]:
                if it is None or (chunk and n + len(it) > MAX_GROUP):
                    if len(chunk) >= 2: units.append(make_unit("group", [s for it2 in chunk for s in it2], r))
                    chunk, n = [], 0
                if it is not None: chunk.append(it); n += len(it)
        run.clear()
    for s in stmts:
        if s.kind in ("assign", "if_head", "else", "end_if") and not s.cond: run.append(s)
        else:
            flush()
            if s.kind == "inline_if": ref["inline_if_refused_by_design"] += 1; units.append(make_unit_inline(s, r))
            elif s.cond and s.kind in ("assign", "if_head"): ref["conditional_single_line_if"] += 1
            elif s.kind is None and s.T[0][0] == "id" and len(s.T) > 2 and s.T[1][1] == "=": ref["non_safe_rhs"] += 1
    flush()
    for s in stmts:
        if s.kind == "assign" and not s.cond:
            sites.append(s)
            units.append(make_unit("assign", [s], r))
    return sites, units


def make_unit_inline(s, r):
    s2 = NS(**s.__dict__)
    outs, ins = [s.T[[k for k, t in enumerate(s.T) if t[1].lower() == "then"][0] + 1][1].lower()], []
    u = make_unit("assign", [s2], r) if False else None
    k = [k for k, t in enumerate(s.T) if t[0] == "id" and t[1].lower() == "then"][0]
    reads = list(s.info["reads"]) + [n for n in (parse_expr(s.T[k + 3:], set()) or {"reads": []})["reads"]
                                    if n not in s.info["reads"]]
    return NS(type="inline_if", stmts=[s], text=s.text, rid=r["rid"], md5=r["md5"], outputs=outs, inputs=reads + outs,
              key=(r["rid"], "inline_if", s.text), start=s.start, end=s.end, line=s.line, n_assign=1, n_guard=1,
              dependent=bool(reads), has_cmp=False, has_float=False, has_cmp_guard=bool(s.info["cmp"]))


# ------------------------------------------------------------------------------------------------ prototype
def bucket(reason):
    r = re.sub(r"^line \d+: ", "", reason or "")
    r = re.sub(r"near .*$", "near <tok>", r)
    r = re.sub(r"(variable|label|input|name|register or flag|instruction): .*$", r"\1: <x>", r)
    return re.sub(r"\d+", "N", r)[:90]


def answer(res, name):
    """(outcome class, signature of `name` or reason bucket)"""
    if not res: return ("not_analysed", "")
    c = res["cls"]
    if c in ("closed", "assumed"):
        d = (res.get("direct_outputs") or {}).get(name, {})
        return (c, d.get("kind", "?") + (":%s" % d["value"] if "value" in d else ""))
    return (c, res.get("reason", ""))


def run_proto(P, u, mode, node_limit, secs):
    signal.setitimer(signal.ITIMER_REAL, secs)
    try:
        res = P.analyze("vbs", u.text, tuple(u.outputs), inputs=tuple(u.inputs), mode=mode, node_limit=node_limit)
        st = res.get("status")
        cls = ("closed" if not u.inputs else "assumed") if st == "ok" else \
              ("refused" if st in ("unsupported", "unknown") else st if st == "disproved" else "error")
        out = dict(cls=cls, status=st, nodes=res.get("nodes", 0), reason=bucket(res.get("reason", "")))
        if st == "ok": out.update(metrics=res.get("metrics"), direct_outputs=res.get("direct_outputs"))
        return out
    except Timeout:
        return dict(cls="timeout", status="timeout", nodes=0, reason="timeout")
    except Exception as e:                                       # a prototype defect must be reported, not hidden
        return dict(cls="error", status="error", nodes=0, reason="exception:" + type(e).__name__)
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)


def select_keys(groups, cap):
    """Deterministic balanced subset: tier 0 (documented known) first, then tier 1 (a/b/c features), then rest,
    round-robin over (report, unit type) strata ordered by SHA-256 of the key."""
    chosen, tiers = [], defaultdict(lambda: defaultdict(list))
    for key, g in groups.items():
        tiers[g["tier"]][(key[0], key[1])].append((hashlib.sha256(repr(key).encode()).hexdigest(), key))
    for t in sorted(tiers):
        strata = [sorted(v) for _, v in sorted(tiers[t].items())]
        depth = 0
        while any(len(x) > depth for x in strata):
            for x in strata:
                if depth < len(x) and (t == 0 or len(chosen) < cap): chosen.append(x[depth][1])
            depth += 1
            if t != 0 and len(chosen) >= cap: break
    return set(chosen)


# ------------------------------------------------------------------------------------------------ output
def write_csv(path, cols, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        wr = csv.DictWriter(f, cols, lineterminator="\n", extrasaction="ignore")
        wr.writeheader(); wr.writerows(rows)


def pct(a, b): return "%.1f%%" % (100.0 * a / b) if b else "n/a"


def main(argv=None):
    ap = argparse.ArgumentParser(description="Neutral def-use/control experiment over hash-verified VBScript samples.")
    for o in ("--inventory", "--samples", "--out"): ap.add_argument(o, required=True)
    ap.add_argument("--root", help="project root holding prototype/ and experiments/ (default: auto, else /home/user/phd)")
    ap.add_argument("--max-analyses", type=int, default=1500, help="cap on unique units analysed (balanced subset)")
    ap.add_argument("--node-limit", type=int, default=200000)
    ap.add_argument("--seconds", type=int, default=20, help="wall-clock limit per prototype call")
    a = ap.parse_args(argv)
    sys.stdout.reconfigure(errors="backslashreplace")
    root = find_root(a.inventory, a.root)
    H, P, deny = load_modules(root)
    rows = H.load_inventory(a.inventory)
    if os.path.islink(a.samples) or not os.path.isdir(a.samples): sys.exit("refused: --samples must be a real directory")
    rs, ro = os.path.realpath(a.samples), os.path.realpath(a.out)
    if os.path.islink(a.out) or ro == rs or ro.startswith(rs + os.sep): sys.exit("refused: --out must be a real directory outside --samples")
    os.makedirs(a.out, exist_ok=True)
    signal.signal(signal.SIGALRM, _alarm)

    # ---- phase 1: verify EVERY input (length, MD5, SHA-256) before analysing anything
    for r in rows: r["data"], r["refusal"] = H.safe_read(a.samples, r)
    FC = ["order", "report_id", "local_filename", "declared_bytes", "md5", "sha256", "verified", "refusal", "encoding",
          "class", "blocks", "statements", "assign_sites", "unique_assign_text", "guard_units", "group_units",
          "known_documented", "known_confirmed", "refused_candidates"]
    ledger = [dict(order=n, report_id=r["rid"], local_filename=r["name"], declared_bytes=r["size"], md5=r["md5"],
                   sha256=r["sha"], verified="no" if r["refusal"] else "yes", refusal=r["refusal"],
                   **{"class": "not_analysed"}) for n, r in enumerate(rows, 1)]
    bad = Counter(r["refusal"] for r in rows if r["refusal"])
    if bad:
        write_csv(os.path.join(a.out, "files.csv"), FC, ledger)
        print("REFUSED, nothing analysed. refusal counts: " + H.fmt(bad))
        return 2

    # ---- phase 2: scan -> classify statements -> file-level non-numeric-definition taint -> units
    sites, units, spans, missed = [], [], {}, []
    ref_all, per_file = Counter(), {}
    for row, r in zip(ledger, rows):
        data = r.pop("data")
        info, stmts, ref = scan_file(H, data, r, deny)
        other = {s.other for s in stmts if s.other}                       # vars with any non-safe-numeric definition
        for s in stmts:
            if s.kind == "assign": s.flags |= {"reads_nonnumeric_var"} if (set(s.info["reads"]) & other) else set()
        fsites, funits = build_units(stmts, r, ref)
        for s in fsites:                                                   # numeric-only genuineness filter
            if "reads_nonnumeric_var" in s.flags: ref["reads_nonnumeric_var"] += 1
        fsites = [s for s in fsites if "reads_nonnumeric_var" not in s.flags]
        bad_ids = {id(s) for s in stmts if "reads_nonnumeric_var" in s.flags}
        funits = [u for u in funits if not any(id(s) in bad_ids for s in u.stmts)]
        defs = defaultdict(lambda: defaultdict(list))                      # var -> normalised RHS -> sites
        for s in fsites:
            s.rhs = rhs_class(s.info)
            s.lhs_mixed = s.lhs in other
            defs[s.lhs][re.sub(r"\s+", "", s.text.split("=", 1)[1].lower())].append(s)
        for s in fsites:
            s.n_defs = sum(len(v) for v in defs[s.lhs].values())
            s.n_rhs = len(defs[s.lhs])
            s.multi_def = s.n_rhs >= 2
            s.sid = "%s:%d-%d" % (r["md5"][:12], s.start, s.end)
            s.known = any(s.rid == k[0] and re.sub(r"\s+", " ", s.text) == k[1] for k in KNOWN)
            s.span_sha = hashlib.sha256(data[s.start:s.end]).hexdigest()
        for u in funits: u.span_sha = hashlib.sha256(data[u.start:u.end]).hexdigest()
        # documented known fragments (inventory) must be reproduced exactly
        frags = [(t.strip(), int(l), int(s_), int(e)) for t, l, s_, e in H.FRAG.findall(r["known"])]
        doc = [f for f in frags if any(f[0] == k[1] and r["rid"] == k[0] for k in KNOWN)]
        hit = [f for f in doc if any(s.line == f[1] and s.start == f[2] and s.end == f[3] for s in fsites)]
        missed += [(r["name"], f) for f in doc if f not in hit]
        row.update(info, assign_sites=len(fsites), unique_assign_text=len({s.text for s in fsites}),
                   guard_units=sum(u.type == "guard" for u in funits), group_units=sum(u.type == "group" for u in funits),
                   known_documented=len(doc), known_confirmed=len(hit), refused_candidates=H.fmt(ref))
        sites += fsites; units += funits; ref_all.update(ref)
        per_file[r["md5"]] = (r, fsites)

    # ---- phase 3: dedup exact source per report; deterministic balanced selection; prototype in raw/local/full
    groups = {}
    for u in units:
        g = groups.setdefault(u.key, dict(rep=u, inst=[], tier=2))
        g["inst"].append(u)
        if any(getattr(s, "known", False) or False for s in u.stmts): g["tier"] = 0
    for s in sites: s.known = getattr(s, "known", False)
    for key, g in groups.items():
        u = g["rep"]
        known = any(s.known for s in u.stmts)
        multi = any(getattr(s, "multi_def", False) for s in u.stmts if s.kind == "assign")
        g["tier"] = 0 if known else (1 if (u.dependent or multi or u.n_guard) else 2)
    chosen = select_keys(groups, a.max_analyses)
    res = {}
    for key in sorted(chosen, key=lambda k: hashlib.sha256(repr(k).encode()).hexdigest()):
        u = groups[key]["rep"]
        res[key] = {m: run_proto(P, u, m, a.node_limit, a.seconds) for m in MODES}

    # ---- phase 4: def-use / control evidence
    def ans(key, name, mode="full"):
        return answer((res.get(key) or {}).get(mode), name)
    ctx_of = {}                                                             # site -> largest containing unit (instance)
    for u in units:
        if u.type in ("group", "guard"):
            for s in u.stmts:
                if s.kind == "assign" and (id(s) not in ctx_of or len(ctx_of[id(s)].stmts) < len(u.stmts)):
                    ctx_of[id(s)] = u
    site_rows, classes = [], defaultdict(list)
    for s in sites:
        sk = (s.rid, "assign", s.text)
        cu = ctx_of.get(id(s))
        sa, ca = ans(sk, s.lhs), (ans(cu.key, s.lhs) if cu else None)
        s.sa, s.ca, s.cu = sa, ca, cu
        classes[(s.rid, s.text)].append(s)
        site_rows.append(dict(
            site_id=s.sid, report_id=s.rid, md5=s.md5, line=s.line, start=s.start, end=s.end, span_sha256=s.span_sha,
            label=s.lhs, rhs_class=s.rhs, dependent=int(bool(s.info["reads"])), multi_def=int(s.multi_def),
            n_defs_in_file=s.n_defs, n_distinct_rhs_in_file=s.n_rhs, lhs_also_nonnumeric=int(s.lhs_mixed),
            float_literal=int(bool(s.info["flt"])), loop_depth=s.ctx[0], if_depth=s.ctx[1], proc=s.ctx[2],
            guard_context_lost=int("guard_context_lost" in s.flags), known=int(s.known), shape=shape(s.text, deny),
            standalone_full=sa[0], standalone_sig=sa[1], context_type=cu.type if cu else "", context_stmts=len(cu.stmts) if cu else 0,
            context_full=ca[0] if ca else "", context_sig=ca[1] if ca else "", text=s.text))
    merge_rows, e1, e2 = [], [], Counter()
    for (rid, text), ss in sorted(classes.items(), key=lambda kv: (kv[0][0], kv[0][1])):
        if len(ss) < 2 and not any(x.ca for x in ss): continue
        ctxs = {}
        for x in ss:
            if x.cu and x.ca and x.ca[0] in ("closed", "assumed", "refused"): ctxs.setdefault(x.cu.key[2], []).append(x)
        answers = {k: v[0].ca for k, v in ctxs.items()}
        distinct = {v for v in answers.values()}
        for x in ss:
            if x.ca and x.sa[0] != "not_analysed" and x.ca != x.sa: e2[(x.sa[0], x.ca[0])] += 1
        if len(ctxs) >= 2 and len(distinct) >= 2:
            e1.append((rid, text, ss, ctxs, answers))
        merge_rows.append(dict(report_id=rid, shape=shape(text, deny), n_sites=len(ss), n_files=len({x.md5 for x in ss}),
                               n_context_units=len(ctxs), n_distinct_context_answers=len(distinct),
                               standalone=ss[0].sa[0] + ":" + ss[0].sa[1],
                               context_answers=" | ".join(sorted("%s:%s" % v for v in distinct)),
                               merge_changes_answer=int(len(distinct) >= 2), sites=" ".join(x.sid for x in ss[:12]), text=text))
    guard_rows, guard_change = [], Counter()
    for key, g in sorted(groups.items(), key=lambda kv: kv[0]):
        u = g["rep"]
        if u.type != "guard" or key not in res: continue
        for o in u.outputs:
            inner = {ans((u.rid, "assign", s.text), o) for s in u.stmts if s.kind == "assign" and s.lhs == o}
            gs = ans(key, o)
            guard_change[("changed" if gs not in inner and gs[0] in ("closed", "assumed") else "same_or_refused")] += 1
            guard_rows.append(dict(report_id=u.rid, shape=shape(u.text.replace("\n", " ; "), deny), var_shape=o,
                                   guard_full=gs[0] + ":" + gs[1], standalone_set=" | ".join(sorted(x[0] + ":" + x[1] for x in inner)),
                                   n_sites=len(g["inst"]), guard_has_comparison=int(u.has_cmp_guard), text=u.text.replace("\n", " ; ")))

    # ---- outputs
    UC = ["report_id", "type", "n_sites", "n_files", "selected", "outputs", "inputs", "n_assign", "n_guard", "dependent",
          "has_float", "first_site", "first_start", "first_end", "first_span_sha256", "text_sha256"]
    for m in MODES: UC += ["%s_class" % m, "%s_status" % m, "%s_nodes" % m, "%s_reason" % m, "%s_metrics" % m, "%s_outputs" % m]
    UC += ["text"]
    urows = []
    for key, g in sorted(groups.items(), key=lambda kv: kv[0]):
        u = g["rep"]
        row = dict(report_id=u.rid, type=u.type, n_sites=len(g["inst"]), n_files=len({x.md5 for x in g["inst"]}),
                   selected=int(key in res), outputs=" ".join(u.outputs), inputs=" ".join(u.inputs), n_assign=u.n_assign,
                   n_guard=u.n_guard, dependent=int(u.dependent), has_float=int(u.has_float),
                   first_site="%s:%d-%d" % (u.md5[:12], u.start, u.end), first_start=u.start, first_end=u.end,
                   first_span_sha256=u.span_sha, text_sha256=hashlib.sha256(u.text.encode()).hexdigest(), text=u.text.replace("\n", " ; "))
        for m in MODES:
            x = (res.get(key) or {}).get(m)
            if x: row.update({"%s_class" % m: x["cls"], "%s_status" % m: x["status"], "%s_nodes" % m: x["nodes"],
                              "%s_reason" % m: x["reason"], "%s_metrics" % m: json.dumps(x.get("metrics"), sort_keys=True),
                              "%s_outputs" % m: json.dumps(x.get("direct_outputs"), sort_keys=True)})
        urows.append(row)
    SC = ["site_id", "report_id", "md5", "line", "start", "end", "span_sha256", "label", "rhs_class", "dependent", "multi_def",
          "n_defs_in_file", "n_distinct_rhs_in_file", "lhs_also_nonnumeric", "float_literal", "loop_depth", "if_depth", "proc",
          "guard_context_lost", "known", "shape", "standalone_full", "standalone_sig", "context_type", "context_stmts",
          "context_full", "context_sig", "text"]
    write_csv(os.path.join(a.out, "files.csv"), FC, ledger)
    write_csv(os.path.join(a.out, "sites.csv"), SC, site_rows)
    write_csv(os.path.join(a.out, "units.csv"), UC, urows)
    write_csv(os.path.join(a.out, "merge.csv"), list(merge_rows[0].keys()) if merge_rows else ["report_id"], merge_rows)
    write_csv(os.path.join(a.out, "guards.csv"), list(guard_rows[0].keys()) if guard_rows else ["report_id"], guard_rows)

    # ---- summary
    S = {"files": len(rows), "verified": len(rows), "assign_sites": len(sites),
         "unique_assign_text_per_report": len({(s.rid, s.text) for s in sites}),
         "units_instances": len(units), "unique_units": len(groups), "analysed_units": len(res),
         "refused_candidates": dict(ref_all)}
    by_rep = Counter(s.rid for s in sites); by_file = Counter(s.md5 for s in sites)
    S["sites_by_report"] = dict(by_rep)
    S["files_with_sites"] = len(by_file); S["reports_with_sites"] = len(by_rep)
    S["top_file_share"] = round(max(by_file.values()) / len(sites), 3) if sites else None
    S["rhs_class_sites"] = dict(Counter(s.rhs for s in sites))
    S["rhs_class_reports"] = {k: len({s.rid for s in sites if s.rhs == k}) for k in S["rhs_class_sites"]}
    S["flags_sites"] = dict(dependent=sum(bool(s.info["reads"]) for s in sites), multi_def=sum(s.multi_def for s in sites),
                            float_literal=sum(bool(s.info["flt"]) for s in sites), in_guard=sum(s.ctx[1] > 0 for s in sites),
                            in_loop=sum(s.ctx[0] > 0 for s in sites), known=sum(s.known for s in sites))
    S["unit_types"] = {t: dict(instances=sum(u.type == t for u in units), unique=sum(k[1] == t for k in groups))
                       for t in ("assign", "guard", "group", "inline_if")}
    out = {}
    for m in MODES:
        tab = defaultdict(Counter)
        for key, g in groups.items():
            x = (res.get(key) or {}).get(m)
            if x:
                tab[key[1]]["unique_" + x["cls"]] += 1
                tab[key[1]]["instances_" + x["cls"]] += len(g["inst"])
        out[m] = {k: dict(v) for k, v in tab.items()}
    S["outcomes"] = out
    rc = defaultdict(Counter)
    for key, g in groups.items():
        x = (res.get(key) or {}).get("full")
        if x and key[1] == "assign": rc[g["rep"].stmts[0].rhs][x["cls"] + (":" + x["reason"] if x["cls"] != "closed" and x["cls"] != "assumed" else "")] += len(g["inst"])
    S["assign_full_by_rhs_class"] = {k: dict(v) for k, v in rc.items()}
    S["merge"] = dict(
        classes_multi_site=sum(1 for v in classes.values() if len(v) > 1),
        classes_changed_by_merge=len(e1),
        sites_context_vs_standalone=sum(e2.values()),
        context_vs_standalone={"%s->%s" % k: v for k, v in e2.items()},
        variables_with_multiple_rhs=len({(s.md5, s.lhs) for s in sites if s.multi_def}),
        sites_of_such_variables=sum(s.multi_def for s in sites))
    S["control"] = dict(guard_outputs=dict(guard_change))
    S["known"] = [dict(report=k[0], statement=k[1], role=k[2],
                       sites=[s.sid for s in sites if s.rid == k[0] and re.sub(r"\s+", " ", s.text) == k[1]],
                       standalone_full=sorted({"%s:%s" % ans((k[0], "assign", k[1]), k[1].split()[0].lower()) for _ in (0,)}),
                       modes={m: ((res.get((k[0], "assign", k[1])) or {}).get(m) or {}).get("cls") for m in MODES},
                       reason=((res.get((k[0], "assign", k[1])) or {}).get("full") or {}).get("reason"))
                 for k in KNOWN]
    S["examples_merge_changes_answer"] = [dict(report=rid, shape=shape(text, deny), sites=[x.sid for x in ss[:6]],
                                               contexts=[dict(shape=shape(k.replace("\n", " ; "), deny), answer="%s:%s" % answers[k])
                                                         for k in list(ctxs)[:4]])
                                          for rid, text, ss, ctxs, answers in e1[:10]]
    with open(os.path.join(a.out, "results.json"), "w", encoding="utf-8") as f:
        json.dump(S, f, indent=1, sort_keys=True, ensure_ascii=True)

    print("files=%d verified=%d assign_sites=%d (files with sites=%d, reports=%d, top-file share=%s)" % (
        len(rows), len(rows), len(sites), S["files_with_sites"], S["reports_with_sites"], S["top_file_share"]))
    for row in ledger:
        print("  %-3s %-8s %-8s %-10s stmts=%-6s sites=%-4s uniq=%-4s guards=%-3s groups=%-3s known=%s/%s" % (
            row["order"], row["report_id"], row["class"], row["encoding"], row.get("statements", "-"), row.get("assign_sites", "-"),
            row.get("unique_assign_text", "-"), row.get("guard_units", "-"), row.get("group_units", "-"),
            row.get("known_confirmed", "-"), row.get("known_documented", "-")))
    print("unit types:", json.dumps(S["unit_types"], sort_keys=True))
    print("rhs classes (sites):", json.dumps(S["rhs_class_sites"], sort_keys=True), " reports:", json.dumps(S["rhs_class_reports"], sort_keys=True))
    print("flags (sites):", json.dumps(S["flags_sites"], sort_keys=True))
    print("analysed %d of %d unique units (cap %d)" % (len(res), len(groups), a.max_analyses))
    for m in MODES: print("  outcomes[%s]:" % m, json.dumps(out[m], sort_keys=True))
    print("assign (full) by rhs class [instances]:", json.dumps(S["assign_full_by_rhs_class"], sort_keys=True))
    print("merge:", json.dumps(S["merge"], sort_keys=True))
    print("control (guard output vs stand-alone assigns):", json.dumps(S["control"], sort_keys=True))
    for k in S["known"]: print("known:", json.dumps(k, sort_keys=True))
    for e in S["examples_merge_changes_answer"]: print("merge-example:", json.dumps(e, sort_keys=True))
    print("refused candidates (no analysis):", json.dumps(S["refused_candidates"], sort_keys=True))
    for name, f in missed:
        print("INVARIANT UNMATCHED documented statement L%d [%d,%d) in %s" % (f[1], f[2], f[3], name), file=sys.stderr)
    return 3 if missed else 0


if __name__ == "__main__":
    sys.exit(main())
