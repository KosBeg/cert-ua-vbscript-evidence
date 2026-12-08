#!/usr/bin/env python3
"""phase.py - conditional-observation experiment for report 6318634 (Paper B revision).

Subcommands
  prepare  --sites sites.csv --inventory INV --samples DIR --out OUT
           Pins exactly three SHA-verified variant files of report 6318634, verifies the three
           original assignment statements by byte slice, and writes
             OUT/probe.vbs                 neutral Wine/WSH probe (statements only + Echo recorder)
             OUT/locators.json             index of per-file source/point locators
             OUT/locator_<sha12>.json      one locator file per variant
  audit    --input WINE_STDOUT --out DIR [--locators OUT/locators.json] [--init-projections]
           [--samples DIR]
           Ingests the real stdout of `wine cscript //nologo probe.vbs` and the locators.
           Writes DIR/audit.json and DIR/phase.sarif.  No value is ever predicted or synthesised:
           every value comes from the Wine stdout.

Nothing here executes a sample.  The only thing that is ever run (by the coordinator) is probe.vbs,
which contains three fixed statements and WScript.Echo.  The shared 177-byte guard block is never
read into the probe, never printed and never written out (a hash prefix is the most that is kept).
"""
import argparse
import csv
import hashlib
import io
import json
import os
import re
import sys
import urllib.parse
from itertools import combinations
from pathlib import Path

VERSION = "1.0.0"
PROBE_SCHEMA = "phase-probe/1"
LOCATOR_SCHEMA = "phase-locators/1"
SEMANTICS = "phase-sem/1"
MODE = "wine-wsh-vbscript-typed-baseline"

REPORT_ID = "6318634"
EXPECTED_FILES = 3
GUARD_BLOCK_LEN = 177
ROW_SLACK = 64  # allowed extra bytes (indent / EOL) around a statement in a sites row

# Trusted static corpus: the three original numeric assignments (byte exact, after .strip()).
CORPUS = {
    "init_maxWait": b"maxWait = 30",
    "init_waited": b"waited = 0",
    "step_waited": b"waited = waited + 0.5",
}
ROLES = ("init_maxWait", "init_waited", "step_waited")
NAMES = ("maxWait", "waited")
TAGS = ("C0", "S1.in", "S1.out", "S2.in", "S2.out")
EXEC = {"C0": 1, "S1": 2, "S2": 3}  # executionOrder along the probe

GUARD_ASSUMPTION = "external guard admits this iteration (assumed; not reproduced, not verified)"
INIT_ASSUMPTION = "initializer evaluated in isolation (original assignment statements)"

SHA_KEYS = ("sha256", "sha-256", "sha_256")
MD5_KEYS = ("md5",)
PATH_KEYS = ("local_filename", "path", "relpath", "rel_path", "sample_path", "file", "filename",
             "file_name", "name", "sample")
HEX64 = re.compile(r"^[0-9a-f]{64}$")


# ----------------------------------------------------------------------------- helpers
def die(msg):
    sys.stderr.write("phase.py: %s\n" % msg)
    raise SystemExit(2)


def sha256_hex(b):
    return hashlib.sha256(b).hexdigest()


def md5_new():
    try:
        return hashlib.md5(usedforsecurity=False)
    except TypeError:  # python < 3.9
        return hashlib.md5()


def hash_file(path):
    h, m, n = hashlib.sha256(), md5_new(), 0
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
            m.update(chunk)
            n += len(chunk)
    return h.hexdigest(), m.hexdigest(), n


def read_slice(path, start, end):
    with open(path, "rb") as fh:
        fh.seek(start)
        return fh.read(end - start)


def to_int(value, what):
    try:
        return int(str(value).strip())
    except ValueError:
        die("non-integer %s in a sites row" % what)


def write_json(path, obj):
    with open(path, "w", encoding="utf-8", newline="\n") as fh:
        json.dump(obj, fh, indent=2, ensure_ascii=True)
        fh.write("\n")


# ----------------------------------------------------------------------------- sites / inventory
def load_site_rows(sites_path):
    """Stream sites.csv; keep ONLY rows of REPORT_ID, every other row is dropped unseen."""
    try:
        csv.field_size_limit(min(sys.maxsize, 2 ** 31 - 1))
    except OverflowError:
        pass
    rows = []
    with open(sites_path, newline="", encoding="utf-8-sig") as fh:
        rd = csv.DictReader(fh)
        need = {"site_id", "report_id", "sha256", "start", "end", "span_sha256"}
        missing = need - set(rd.fieldnames or [])
        if missing:
            die("sites file lacks columns: %s" % ", ".join(sorted(missing)))
        for row in rd:
            if (row.get("report_id") or "").strip() != REPORT_ID:
                continue
            rows.append({k: (v or "") for k, v in row.items() if k is not None})
    return rows


def _norm(rec):
    return {str(k).strip().lower(): v for k, v in rec.items()}


def _first(rec, keys):
    for k in keys:
        v = rec.get(k)
        if v not in (None, ""):
            return v
    return None


def _flatten(obj):
    if isinstance(obj, list):
        out = []
        for x in obj:
            if isinstance(x, dict):
                out.append(x)
            elif isinstance(x, list):
                out.extend(_flatten(x))
        return out
    if isinstance(obj, dict):
        if _first(_norm(obj), SHA_KEYS):
            return [obj]
        out = []
        for k, v in obj.items():
            if isinstance(v, list):
                out.extend(_flatten(v))
            elif isinstance(v, dict):
                r = dict(v)
                r.setdefault("sha256", k)
                out.append(r)
        return out
    return []


def load_inventory(path):
    """Tolerant inventory reader: csv / tsv / json / jsonl.  Returns (by_sha, by_md5)."""
    raw = Path(path).read_bytes().decode("utf-8-sig")
    text = raw.lstrip()
    if text[:1] in ("[", "{"):
        try:
            obj = json.loads(raw)
        except json.JSONDecodeError:
            obj = [json.loads(ln) for ln in raw.splitlines() if ln.strip()]
        recs = _flatten(obj)
    else:
        delim = "\t" if str(path).lower().endswith((".tsv", ".tab")) else ","
        recs = list(csv.DictReader(io.StringIO(raw), delimiter=delim))
    by_sha, by_md5 = {}, {}
    for r in recs:
        r = _norm(r)
        s = _first(r, SHA_KEYS)
        m = _first(r, MD5_KEYS)
        if s and HEX64.match(str(s).strip().lower()):
            by_sha.setdefault(str(s).strip().lower(), []).append(r)
        if m:
            by_md5.setdefault(str(m).strip().lower(), []).append(r)
    if not by_sha and not by_md5:
        die("inventory yielded no sha256/md5 records (supported: csv, tsv, json, jsonl)")
    return by_sha, by_md5


def resolve_sample(samples_root, recs, sha, md5):
    """Find the file on disk whose real sha256 equals the pin.  Returns dict or None."""
    root = Path(samples_root).resolve()
    cands = []
    for r in recs:
        for key in PATH_KEYS:
            v = r.get(key)
            if v in (None, ""):
                continue
            p = Path(str(v))
            if not p.is_absolute():
                cands.append(root / p)
            cands.append(root / p.name)
    cands += [root / sha, root / sha.upper()]
    if md5:
        cands += [root / md5, root / md5.upper()]
    seen = set()

    def try_one(c):
        try:
            rp = c.resolve()
        except OSError:
            return None
        if rp in seen or not rp.is_file() or root not in rp.parents:
            return None
        seen.add(rp)
        s, m, n = hash_file(rp)
        if s == sha:
            return {"path": rp, "md5": m, "size": n,
                    "rel_path": rp.relative_to(root).as_posix()}
        return None

    for c in cands:
        hit = try_one(c)
        if hit:
            return hit
    wanted = {sha}
    if md5:
        wanted.add(md5)
    for dp, _dn, fns in os.walk(root):
        for fn in sorted(fns):
            if fn.lower().split(".")[0] in wanted:
                hit = try_one(Path(dp) / fn)
                if hit:
                    return hit
    return None


# ----------------------------------------------------------------------------- probe
def build_probe():
    st = {r: CORPUS[r].decode("ascii") for r in ROLES}
    items = [
        (None, "' phase probe (%s): neutral recorder around three original statements" % PROBE_SCHEMA),
        (None, "' probe_id=@@PROBE_ID@@"),
        (None, "Dim maxWait, waited"),
        (None, "Sub Snap(tag)"),
        (None, '    WScript.Echo "OBS" & vbTab & tag & vbTab & "maxWait" & vbTab & CStr(VarType(maxWait)) & vbTab & TypeName(maxWait) & vbTab & CStr(maxWait)'),
        (None, '    WScript.Echo "OBS" & vbTab & tag & vbTab & "waited" & vbTab & CStr(VarType(waited)) & vbTab & TypeName(waited) & vbTab & CStr(waited)'),
        (None, "End Sub"),
        (None, 'WScript.Echo "PROBE" & vbTab & "@@PROBE_ID@@"'),
        (None, 'WScript.Echo "ENV" & vbTab & "engine" & vbTab & ScriptEngine & " " & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion'),
        (None, 'WScript.Echo "ENV" & vbTab & "host" & vbTab & WScript.Name & " " & WScript.Version'),
        ("init_maxWait", st["init_maxWait"]),
        ("init_waited", st["init_waited"]),
        ("snap_C0", 'Snap "C0"'),
        ("snap_S1.in", 'Snap "S1.in"'),
        ("step_1", st["step_waited"]),
        ("snap_S1.out", 'Snap "S1.out"'),
        ("snap_S2.in", 'Snap "S2.in"'),
        ("step_2", st["step_waited"]),
        ("snap_S2.out", 'Snap "S2.out"'),
        (None, 'WScript.Echo "DONE"'),
    ]
    template = "\r\n".join(t for _k, t in items) + "\r\n"
    pid = sha256_hex(template.encode("ascii"))[:16]
    body = template.replace("@@PROBE_ID@@", pid).encode("ascii")
    lines = {k: i + 1 for i, (k, _t) in enumerate(items) if k}
    return body, pid, lines


# ----------------------------------------------------------------------------- prepare
def cmd_prepare(a):
    rows = load_site_rows(a.sites)
    if not rows:
        die("no sites rows for report %s" % REPORT_ID)
    by_sha_inv, by_md5_inv = load_inventory(a.inventory)

    rows_by_sha = {}
    for r in rows:
        rows_by_sha.setdefault(r["sha256"].strip().lower(), []).append(r)

    lens = [len(v) for v in CORPUS.values()]
    lo, hi = min(lens), max(lens) + ROW_SLACK
    stats = {"report_rows": len(rows), "files_with_candidate_rows": 0, "files_resolved": 0,
             "files_qualified": 0, "rows_not_statement": 0, "rows_span_hash_mismatch": 0,
             "files_unresolved": 0}
    qualified = []

    for sha in sorted(rows_by_sha):
        cand = []
        for r in rows_by_sha[sha]:
            s0, e0 = to_int(r["start"], "start"), to_int(r["end"], "end")
            if lo <= e0 - s0 <= hi:
                cand.append((r, s0, e0))
        if not cand:
            continue
        stats["files_with_candidate_rows"] += 1
        md5_row = next((r["md5"].strip().lower() for r, _s, _e in cand if r.get("md5", "").strip()), "")
        recs = by_sha_inv.get(sha) or by_md5_inv.get(md5_row) or []
        if not recs:
            stats["files_unresolved"] += 1
            continue
        info = resolve_sample(a.samples, recs, sha, md5_row)
        if info is None:
            stats["files_unresolved"] += 1
            continue
        stats["files_resolved"] += 1
        if md5_row and md5_row != info["md5"]:
            die("md5 column disagrees with real file bytes for a pinned sha256 (%s...)" % sha[:12])
        found = {}  # role -> {(s0,e0): entry}
        for r, s0, e0 in cand:
            if s0 < 0 or e0 > info["size"]:
                continue
            data = read_slice(info["path"], s0, e0)
            core = data.strip()
            role = next((k for k, v in CORPUS.items() if core == v), None)
            if role is None:
                stats["rows_not_statement"] += 1
                continue
            span = r["span_sha256"].strip().lower()
            if sha256_hex(data) == span:
                basis = "raw"
            elif sha256_hex(core) == span:
                basis = "stripped"
            else:
                stats["rows_span_hash_mismatch"] += 1
                continue
            lead = len(data) - len(data.lstrip())
            slot = found.setdefault(role, {})
            ent = slot.setdefault((s0, e0), {
                "role": role, "site_ids": [], "line": r.get("line", ""),
                "row_start": s0, "row_end": e0,
                "byte_offset": s0 + lead, "byte_length": len(core),
                "indent_stripped_bytes": lead,
                "trailing_stripped_bytes": len(data) - lead - len(core),
                "statement": CORPUS[role].decode("ascii"),
                "slice_sha256": sha256_hex(core), "span_sha256": span, "span_hash_basis": basis,
                "expr_column_matches": r.get("expr", "").strip().encode("utf-8", "replace") == core,
            })
            ent["site_ids"].append(r["site_id"])
        if not all(found.get(role) for role in ROLES):
            continue
        sites = {}
        for role in ROLES:
            ordered = [found[role][k] for k in sorted(found[role])]
            if not 0 <= a.occurrence < len(ordered):
                die("--occurrence %d out of range for a role (%d candidates)" % (a.occurrence, len(ordered)))
            ent = dict(ordered[a.occurrence])
            ent["n_candidates"] = len(ordered)
            ent["occurrence_used"] = a.occurrence
            ent["inventory_pinned"] = False
            for rec in recs:
                try:
                    if (int(str(rec.get("start")).strip()) == ent["row_start"]
                            and int(str(rec.get("end")).strip()) == ent["row_end"]):
                        ent["inventory_pinned"] = True
                except ValueError:
                    pass
            sites[role] = ent
        qualified.append({"sha256": sha, "md5": info["md5"], "size": info["size"],
                          "rel_path": info["rel_path"], "path": info["path"], "sites": sites,
                          "order_in_file": sorted(ROLES, key=lambda r: sites[r]["byte_offset"])})
    stats["files_qualified"] = len(qualified)
    if len(qualified) != EXPECTED_FILES:
        die("expected exactly %d qualifying variant files, found %d; stats=%s"
            % (EXPECTED_FILES, len(qualified), json.dumps(stats, sort_keys=True)))

    # Hash-only witness of the shared 177-byte block (never read into the probe, never printed).
    shas = [q["sha256"] for q in qualified]
    groups = {}
    for q in qualified:
        for r in rows_by_sha[q["sha256"]]:
            s0, e0 = to_int(r["start"], "start"), to_int(r["end"], "end")
            if e0 - s0 == GUARD_BLOCK_LEN and r["span_sha256"].strip():
                groups.setdefault(r["span_sha256"].strip().lower(), {}).setdefault(
                    q["sha256"], []).append((s0, e0))
    shared = sorted(h for h, m in groups.items() if len(m) == len(shas))
    verified = []
    for h in shared:
        ok = all(any(sha256_hex(read_slice(q["path"], s0, e0)) == h for s0, e0 in groups[h][q["sha256"]])
                 for q in qualified)
        if ok:
            verified.append(h)
    witness = {"length": GUARD_BLOCK_LEN, "groups_shared_by_all_files": len(shared),
               "groups_verified_by_bytes": len(verified),
               "sha256_prefix12": [h[:12] for h in verified],
               "note": "hash-only witness; block bytes are not used, stored or printed"}

    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    body, pid, lines = build_probe()
    (out / "probe.vbs").write_bytes(body)
    stmt_class = sha256_hex(b"\n".join(CORPUS[r] for r in ROLES))
    files = []
    for i, q in enumerate(qualified):
        files.append({
            "file_id": "variant-%d" % (i + 1), "sha256": q["sha256"], "md5": q["md5"],
            "size": q["size"], "rel_path": q["rel_path"], "sites": q["sites"],
            "order_in_file": q["order_in_file"],
            "text_equivalence_class": stmt_class,
            "probe_points": {"init_maxWait": lines["init_maxWait"], "init_waited": lines["init_waited"],
                             "step_waited": [lines["step_1"], lines["step_2"]]},
        })
    loc = {
        "schema": LOCATOR_SCHEMA, "tool_version": VERSION, "report_id": REPORT_ID,
        "probe": {"file": "probe.vbs", "schema": PROBE_SCHEMA, "probe_id": pid,
                  "sha256": sha256_hex(body), "lines": lines, "exec_order": EXEC},
        "statement_text_class": stmt_class,
        "guard_block_witness": witness,
        "stats": stats,
        "files": files,
    }
    write_json(out / "locators.json", loc)
    for f in files:
        write_json(out / ("locator_%s.json" % f["sha256"][:12]),
                   {"schema": LOCATOR_SCHEMA, "report_id": REPORT_ID, "probe": loc["probe"], "file": f})
    print("prepare: %d variant files pinned; probe_id=%s; text class %s...; guard witness verified=%d"
          % (len(files), pid, stmt_class[:12], len(verified)))
    print("run (coordinator): wine cscript //nologo %s > wine_stdout.txt" % (out / "probe.vbs"))
    return 0


# ----------------------------------------------------------------------------- audit: parsing
def parse_stdout(raw):
    if raw[:2] in (b"\xff\xfe", b"\xfe\xff"):
        text = raw.decode("utf-16")
    else:
        text = raw.decode("utf-8-sig", errors="replace")
    probe_id, env, obs, done, ignored = None, {}, {}, 0, 0
    for line in text.splitlines():
        if line.startswith("OBS\t"):
            p = line.split("\t", 5)
            if len(p) != 6:
                die("malformed OBS line in stdout")
            _o, tag, name, vt, tn, val = p
            try:
                vt = int(vt)
            except ValueError:
                die("non-integer VarType in stdout")
            if (tag, name) in obs:
                die("duplicate observation %s/%s: stdout must hold exactly one probe run" % (tag, name))
            obs[(tag, name)] = {"vartype": vt, "typename": tn, "value": val}
        elif line.startswith("PROBE\t"):
            if probe_id is not None:
                die("more than one PROBE line: stdout must hold exactly one probe run")
            probe_id = line.split("\t", 1)[1].strip()
        elif line.startswith("ENV\t"):
            p = line.split("\t", 2)
            if len(p) != 3:
                die("malformed ENV line in stdout")
            env[p[1]] = p[2].strip()
        elif line.strip() == "DONE":
            done += 1
        else:
            ignored += 1
    if probe_id is None or done != 1:
        die("stdout is not one complete probe run (PROBE/DONE missing); nothing was fabricated")
    for tag in TAGS:
        for name in NAMES:
            if (tag, name) not in obs:
                die("stdout lacks observation %s/%s; nothing was fabricated" % (tag, name))
    for k in ("engine", "host"):
        if k not in env:
            die("stdout lacks ENV %s" % k)
    return {"probe_id": probe_id, "env": env, "obs": obs, "ignored_lines": ignored}


def snap(obs, tag):
    return {n: dict(obs[(tag, n)]) for n in NAMES}


def native_state(state):
    return {n: "%s(%d)=%s" % (v["typename"], v["vartype"], v["value"]) for n, v in sorted(state.items())}


def lift_status(stmt):
    """Syntactic lift only: integer literals. No value is predicted; IR is never claimed proved."""
    m = re.fullmatch(r"(\w+)\s*=\s*(?:(\w+)\s*\+\s*)?([0-9.]+)", stmt)
    if not m:
        status, reason = "unlifted", "unsupported-shape"
    elif re.fullmatch(r"[0-9]+", m.group(3)):
        status, reason = "lifted-syntactic", "integer-literal"
    else:
        status, reason = "unlifted", "non-integer-literal"
    return {"status": status, "reason": reason, "ir_proved": False,
            "observation_basis": "wine_typed_baseline"}


# ----------------------------------------------------------------------------- audit: comparison
def loc_key(o):
    return (o["sha256"], o["byte_offset"], o["byte_length"])


def overlap_agree(a, b):
    for k in ("input_state", "output_state"):
        common = set(a[k]) & set(b[k])
        if any(a[k][n] != b[k][n] for n in common):
            return False
    return True


def decide_step(a, b):
    r1 = loc_key(a) == loc_key(b)
    r2 = (r1 and native_state(a["input_state"]) == native_state(b["input_state"])
          and a["executionOrder"] == b["executionOrder"])
    why = []
    if (not r1 or a["file_id"] != b["file_id"] or a["site"] != b["site"]
            or a["source_span_sha256"] != b["source_span_sha256"]):
        why.append("source_point")
    if a["executionOrder"] != b["executionOrder"]:
        why.append("phase")
    if a["assumptions"] != b["assumptions"]:
        why.append("input_assumptions")
    if a["semantic_version"] != b["semantic_version"]:
        why.append("semantic_version")
    if a["mode"] != b["mode"]:
        why.append("mode")
    if not overlap_agree(a, b):
        why.append("values_overlap")
    return r1, r2, not why, why


def decide_join(pa, pb):
    r1 = loc_key(pa) == loc_key(pb)
    r2 = (r1 and pa["native_state"] == pb["native_state"]
          and pa["executionOrder"] == pb["executionOrder"])
    why = []
    if not r1 or pa["file_id"] != pb["file_id"]:
        why.append("origin_file")
    if pa["cut"] != pb["cut"] or pa["executionOrder"] != pb["executionOrder"]:
        why.append("state_cut")
    if pa["native_state"] != pb["native_state"]:
        why.append("state")
    if pa["name"].casefold() == pb["name"].casefold() and pa["projected"] != pb["projected"]:
        why.append("inconsistent_projection")
    if pa["assumptions"] != pb["assumptions"]:
        why.append("input_assumptions")
    if pa["semantic_version"] != pb["semantic_version"]:
        why.append("semantic_version")
    if pa["mode"] != pb["mode"]:
        why.append("mode")
    for p in (pa, pb):
        if p["state"].get(p["name"]) != p["projected"]:
            why.append("projection_not_in_state")
    return r1, r2, not why, why


# ----------------------------------------------------------------------------- audit: SARIF
def physical(f, idx, site):
    return {"artifactLocation": {"uri": urllib.parse.quote(f["rel_path"], safe="/"),
                                 "uriBaseId": "SAMPLES", "index": idx},
            "region": {"byteOffset": site["byte_offset"], "byteLength": site["byte_length"]}}


def tfl(f, idx, site, text, state, order, props):
    return {"location": {"physicalLocation": physical(f, idx, site), "message": {"text": text}},
            "state": {n: {"text": t} for n, t in state.items()},
            "executionOrder": order, "properties": props}


def build_sarif(loc, steps, projections, include_init, summary):
    files = {f["file_id"]: (i, f) for i, f in enumerate(loc["files"])}
    artifacts = [{"location": {"uri": urllib.parse.quote(f["rel_path"], safe="/"), "uriBaseId": "SAMPLES"},
                  "length": f["size"], "hashes": {"sha-256": f["sha256"], "md5": f["md5"]}}
                 for f in loc["files"]]
    results = []
    for fid in sorted(files):
        idx, f = files[fid]
        site = f["sites"]["step_waited"]
        pair = sorted((o for o in steps if o["file_id"] == fid), key=lambda o: o["phase"])
        flow = [tfl(f, idx, site,
                    "phase %d: input state before the conditionally evaluated RHS" % o["phase"],
                    native_state(o["input_state"]), o["executionOrder"],
                    {"phase": o["phase"], "output_state": native_state(o["output_state"]),
                     "input_origin": o["input_origin"], "mode": o["mode"]})
                for o in pair]
        results.append({
            "ruleId": "PHASE001", "ruleIndex": 0, "kind": "informational",
            "message": {"text": "Two consecutive conditionally evaluated isolated RHS of one original "
                                "assignment (Wine typed baseline). Not a recorded execution trace."},
            "locations": [{"physicalLocation": physical(f, idx, site)}],
            "codeFlows": [{"threadFlows": [{"id": fid + ":step", "locations": flow}]}],
            "properties": {"stratum": "step", "file_id": fid},
        })
    if include_init:
        for p in projections:
            idx, f = files[p["file_id"]]
            site = f["sites"][p["observation_site"]]
            definition = f["sites"][p["site"]]
            results.append({
                "ruleId": "PHASE002", "ruleIndex": 1, "kind": "informational",
                "message": {"text": "Initial-state projection of '%s' at cut C0 (state shared with the "
                                    "sibling projection)." % p["name"]},
                "locations": [{"physicalLocation": physical(f, idx, site)}],
                "relatedLocations": [{"id": 1, "physicalLocation": physical(f, idx, definition),
                                      "message": {"text": "Statement defining the projected name"}}],
                "codeFlows": [{"threadFlows": [{"id": p["file_id"] + ":C0:" + p["name"], "locations": [
                    tfl(f, idx, site, "cut C0 after both original initializers", p["native_state"],
                        p["executionOrder"], {"projection": p["name"], "cut": p["cut"]})]}]}],
                "properties": {"stratum": "join", "file_id": p["file_id"], "projection": p["name"]},
            })
    return {
        "$schema": "https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json",
        "version": "2.1.0",
        "runs": [{
            "tool": {"driver": {"name": "phase.py", "version": VERSION,
                                "informationUri": "https://github.com/KosBeg/cert-ua-vbscript-evidence", "rules": [
                {"id": "PHASE001", "name": "ConditionalStepObservation",
                 "shortDescription": {"text": "Step observation of an original waited update"}},
                {"id": "PHASE002", "name": "InitialProjection",
                 "shortDescription": {"text": "Name projection at the initializer cut"}}]}},
            "originalUriBaseIds": {"SAMPLES": {"description": {"text": "samples directory given to prepare"}}},
            "artifacts": artifacts,
            "results": results,
            "properties": {"phase_summary": summary},
        }],
    }


def check_sarif_shape(doc):
    """Cheap structural self-check (not a substitute for the official JSON schema)."""
    run = doc["runs"][0]
    n = len(run["artifacts"])
    for res in run["results"]:
        assert res["message"]["text"]
        for loc in res.get("locations", []):
            assert 0 <= loc["physicalLocation"]["artifactLocation"]["index"] < n
        for cf in res.get("codeFlows", []):
            for tf in cf["threadFlows"]:
                assert tf["locations"]
                for t in tf["locations"]:
                    assert isinstance(t["executionOrder"], int) and t["executionOrder"] >= -1
                    assert all("text" in v for v in t["state"].values())


# ----------------------------------------------------------------------------- audit
def reverify(loc, samples):
    root = Path(samples).resolve()
    for f in loc["files"]:
        p = (root / f["rel_path"]).resolve()
        if root not in p.parents or not p.is_file():
            die("reverify: file for %s not found under --samples" % f["file_id"])
        s, _m, _n = hash_file(p)
        if s != f["sha256"]:
            die("reverify: sha256 mismatch for %s" % f["file_id"])
        for role, site in f["sites"].items():
            core = read_slice(p, site["byte_offset"], site["byte_offset"] + site["byte_length"])
            if core != CORPUS[role] or sha256_hex(core) != site["slice_sha256"]:
                die("reverify: slice mismatch for %s/%s" % (f["file_id"], role))


def cmd_audit(a):
    loc_path = Path(a.locators) if a.locators else Path(a.out) / "locators.json"
    loc = json.loads(loc_path.read_text(encoding="utf-8"))
    if loc.get("schema") != LOCATOR_SCHEMA or loc.get("report_id") != REPORT_ID or not loc.get("files"):
        die("locators file is not a %s record for report %s" % (LOCATOR_SCHEMA, REPORT_ID))
    for f in loc["files"]:
        for role in ROLES:
            if f["sites"][role]["statement"].encode("ascii") != CORPUS[role]:
                die("locator statement differs from the trusted corpus")
    if a.samples:
        reverify(loc, a.samples)

    raw = sys.stdin.buffer.read() if a.input == "-" else Path(a.input).read_bytes()
    run = parse_stdout(raw)
    if run["probe_id"] != loc["probe"]["probe_id"]:
        die("stdout probe_id does not match the prepared probe")
    sem = "%s|engine=%s|host=%s" % (SEMANTICS, run["env"]["engine"], run["env"]["host"])
    snaps = {t: snap(run["obs"], t) for t in TAGS}
    chain = {"C0_equals_S1.in": native_state(snaps["C0"]) == native_state(snaps["S1.in"]),
             "S1.out_equals_S2.in": native_state(snaps["S1.out"]) == native_state(snaps["S2.in"])}

    steps, projections = [], []
    for f in loc["files"]:
        site = f["sites"]["step_waited"]
        for k in (1, 2):
            origin = ("cut C0 (genuine original initializers)" if k == 1
                      else "output of evaluation S1 (no re-initialisation)")
            steps.append({
                "obs_id": "%s:step:%d" % (f["file_id"], k), "file_id": f["file_id"],
                "sha256": f["sha256"], "site": "step_waited", "phase": k,
                "executionOrder": EXEC["S%d" % k],
                "byte_offset": site["byte_offset"], "byte_length": site["byte_length"],
                "source_span_sha256": site["slice_sha256"], "statement": site["statement"],
                "input_state": snaps["S%d.in" % k], "output_state": snaps["S%d.out" % k],
                "input_origin": origin, "assumptions": sorted([GUARD_ASSUMPTION, "input origin: " + origin]),
                "mode": MODE, "semantic_version": sem, "lift": lift_status(site["statement"]),
            })
        for name, role in (("maxWait", "init_maxWait"), ("waited", "init_waited")):
            s = f["sites"][role]
            cut_site = f["sites"]["init_waited"]
            projections.append({
                "file_id": f["file_id"], "sha256": f["sha256"], "name": name, "site": role,
                "observation_site": "init_waited",
                "byte_offset": cut_site["byte_offset"], "byte_length": cut_site["byte_length"],
                "source_span_sha256": cut_site["slice_sha256"], "cut": "C0", "executionOrder": EXEC["C0"],
                "definition_byte_offset": s["byte_offset"], "definition_byte_length": s["byte_length"],
                "definition_sha256": s["slice_sha256"],
                "state": snaps["C0"], "native_state": native_state(snaps["C0"]),
                "projected": snaps["C0"][name], "assumptions": [INIT_ASSUMPTION],
                "mode": MODE, "semantic_version": sem, "lift": lift_status(s["statement"]),
            })

    site_pairs = []
    for f in loc["files"]:
        o1, o2 = [o for o in steps if o["file_id"] == f["file_id"]]
        i1, i2 = native_state(o1["input_state"]), native_state(o2["input_state"])
        r1, r2 = native_state(o1["output_state"]), native_state(o2["output_state"])
        site_pairs.append({
            "file_id": f["file_id"], "same_file_offset": loc_key(o1) == loc_key(o2),
            "input_differs": i1 != i2, "input_differing_names": [n for n in i1 if i1[n] != i2[n]],
            "result_differs": r1 != r2, "result_differing_names": [n for n in r1 if r1[n] != r2[n]],
            "note": "observations are conditional on the external guard admitting iteration; "
                    "no claim that a real loop ran"})

    decisions = []
    for a_, b_ in combinations(steps, 2):
        r1, r2, r3, why = decide_step(a_, b_)
        decisions.append({"a": a_["obs_id"], "b": b_["obs_id"], "same_file": a_["file_id"] == b_["file_id"],
                          "locator_only": r1, "state_rich_native": r2, "semantic": r3, "semantic_rejected_by": why})
    jdec = []
    for fid in sorted({p["file_id"] for p in projections}):
        pa, pb = [p for p in projections if p["file_id"] == fid]
        r1, r2, r3, why = decide_join(pa, pb)
        jdec.append({"file_id": fid, "a": pa["name"], "b": pb["name"], "locator_only": r1,
                     "state_rich_native": r2, "semantic": r3, "semantic_rejected_by": why})

    def tally(ds):
        return {"pairs": len(ds), "locator_only": sum(d["locator_only"] for d in ds),
                "state_rich_native": sum(d["state_rich_native"] for d in ds),
                "semantic": sum(d["semantic"] for d in ds)}

    step_counts = tally(decisions)
    step_counts["semantic_same_file"] = sum(d["semantic"] and d["same_file"] for d in decisions)
    step_counts["semantic_cross_file"] = sum(d["semantic"] and not d["same_file"] for d in decisions)
    summary = {"step_stratum": dict(observations=len(steps), **step_counts),
               "join_stratum": dict(projections=len(projections), **tally(jdec))}

    audit = {
        "schema": "phase-audit/1", "tool_version": VERSION, "report_id": REPORT_ID,
        "probe_id": run["probe_id"], "env": run["env"], "semantic_version": sem, "mode": MODE,
        "ignored_stdout_lines": run["ignored_lines"], "chain_consistency": chain,
        "evidence_sharing": "one stdout run; the %d variants carry byte-identical statement text "
                            "(class %s...), observations are retained per origin file"
                            % (len(loc["files"]), loc["statement_text_class"][:12]),
        "wording": "conditionally evaluated isolated RHS; not recorded execution traces; "
                   "no claim that the guarded loop ran; IR never labelled proved",
        "rules": {
            "locator_only": "same artifact + byteOffset + byteLength (native physicalLocation)",
            "state_rich_native": "locator_only AND equal threadFlowLocation.state AND equal executionOrder",
            "semantic": "same original file, byte span, site role and phase, equal input assumptions, semantic version, mode, "
                        "and equal values on every overlapping state name (input and output)",
            "join_semantic": "same origin file, same physical observation point, phase and state cut, equal assumptions/"
                             "version/mode, each projection agrees with the shared typed state and common names agree"},
        "summary": summary, "site_pairs": site_pairs,
        "step_observations": steps, "step_pair_decisions": decisions,
        "join_projections": projections, "join_decisions": jdec,
    }
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    write_json(out / "audit.json", audit)
    sarif = build_sarif(loc, steps, projections, a.init_projections, summary)
    check_sarif_shape(sarif)
    write_json(out / "phase.sarif", sarif)

    s, j = summary["step_stratum"], summary["join_stratum"]
    print("engine: %s | host: %s" % (run["env"]["engine"], run["env"]["host"]))
    print("chain consistent: %s" % json.dumps(chain, sort_keys=True))
    print("step stratum  (%d obs, %d pairs): locator-only=%d state-rich-native=%d semantic=%d "
          "(same-file %d, cross-file %d)" % (s["observations"], s["pairs"], s["locator_only"],
                                              s["state_rich_native"], s["semantic"],
                                              s["semantic_same_file"], s["semantic_cross_file"]))
    print("join stratum  (%d projections, %d within-file pairs): locator-only=%d state-rich-native=%d semantic=%d"
          % (j["projections"], j["pairs"], j["locator_only"], j["state_rich_native"], j["semantic"]))
    for sp in site_pairs:
        print("  %s same site: input_differs=%s result_differs=%s" % (sp["file_id"], sp["input_differs"],
                                                                      sp["result_differs"]))
    return 0


# ----------------------------------------------------------------------------- CLI
def main(argv=None):
    ap = argparse.ArgumentParser(prog="phase.py", description=__doc__.split("\n\n")[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("prepare", help="pin 3 variant files, write probe.vbs and locators")
    p.add_argument("--sites", required=True, help="sites.csv (only report 6318634 rows are kept)")
    p.add_argument("--inventory", required=True, help="inventory (csv/tsv/json/jsonl) with sha256/md5/path")
    p.add_argument("--samples", required=True, help="directory holding the real sample files")
    p.add_argument("--out", required=True, help="output directory")
    p.add_argument("--occurrence", type=int, default=0,
                   help="if a statement occurs more than once in a file, which one (by offset)")
    p.set_defaults(fn=cmd_prepare)
    q = sub.add_parser("audit", help="ingest real Wine stdout, compare, export SARIF")
    q.add_argument("--input", required=True, help="stdout of `wine cscript //nologo probe.vbs` ('-' = stdin)")
    q.add_argument("--out", required=True, help="output directory (audit.json, phase.sarif)")
    q.add_argument("--locators", help="locators.json from prepare (default: <out>/locators.json)")
    q.add_argument("--init-projections", action="store_true", help="also export C0 name projections to SARIF")
    q.add_argument("--samples", help="optional: re-verify sample hashes and slices before auditing")
    q.set_defaults(fn=cmd_audit)
    args = ap.parse_args(argv)
    return args.fn(args)


if __name__ == "__main__":
    sys.exit(main())
