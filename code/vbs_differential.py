#!/usr/bin/env python3
"""Controlled differential: authentic scalar expression vs. what vbSparkle printed for it.

For every site in --sites (site_id,kind,expr):
  1. the expression is checked against the reviewed numeric allowlist (allowlist.py); anything
     else is recorded `refused` and never reaches the tool or Wine;
  2. vbSparkle (each --versions NuGet release) is asked through (a) the public assignment API
     VbPartialEvaluator.PrettifyEncoded("x = <expr>") and (b) the isolated valueStmt visitor
     (0 envelope bytes); for the one conditional also the same API with `waited = 0` bound.
     What the tool PRINTED is captured verbatim; this script never computes a replacement;
  3. each printed right-hand side is classified: unchanged / constant_output / rewritten_expression
     / refused (reason). Only constant literals (or allowlisted expressions) are executed;
  4. the original expression and each printed RHS are evaluated side by side under Wine's
     VBScript (bwrap, no network, no sample directory mapped) and probed for value, VarType,
     TypeName and VBScript `=` / VarType equality.

"Numeric equality" = the two values are equal (VBScript `=`; and Decimal equality of
CStr(CDbl(v)) at --precision significant digits). "Subtype preservation" = VarType(original)
== VarType(tool RHS). They are reported separately: VALUE_EQUAL_SUBTYPE_CHANGED is the
interesting outcome. Wine's vbscript.dll is a reimplementation, not Microsoft's engine.

Python >= 3.8, standard library only. Optional external tools: bwrap, a Wine tree, a dotnet SDK.
"""
import argparse, csv, datetime, decimal, hashlib, json, logging, os, platform, re, shutil
import subprocess, sys, tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from allowlist import (Refused, check_expression, is_allowed, is_constant_literal, normalize)  # noqa: E402

LOG = logging.getLogger("vbsdiff")
SITE_ID = re.compile(r'\A[A-Za-z0-9_.:-]{1,64}\Z')
ENVELOPE = "x = "
BOUND_ENVELOPE = "waited = 0\r\nx = "
MODES = {  # logical mode -> (adapter mode, text builder, description)
    "assign": ("public", lambda e: ENVELOPE + e, 'PrettifyEncoded("x = "+expr)  [+4 bytes]'),
    "visitor": ("visitor", lambda e: e, "isolated valueStmt visitor  [+0 bytes]"),
    "assign_bound": ("public", lambda e: BOUND_ENVELOPE + e,
                     'PrettifyEncoded("waited = 0\\r\\nx = "+expr)  [conditional only; waited bound to 0]'),
}
FIELDS = ("cstr", "cdbl", "vartype", "typename")


# ----------------------------------------------------------------------------- utilities
def sha256_file(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def sha256_bytes(b):
    return hashlib.sha256(b).hexdigest()


def sig(x, n):
    """Round Decimal x to n significant digits (declared precision) and normalise."""
    if x == 0:
        return decimal.Decimal(0)
    return decimal.Decimal(format(x, ".%de" % (n - 1))).normalize()


# ----------------------------------------------------------------------------- sandbox
class Sandbox:
    """bubblewrap: all namespaces unshared (no network), clean env, only whitelisted paths mapped."""

    def __init__(self, allow_unsandboxed):
        self.bwrap = shutil.which("bwrap")
        self.allow_unsandboxed = allow_unsandboxed
        if not self.bwrap and not allow_unsandboxed:
            raise SystemExit("bwrap not found: refusing to run tools without network isolation "
                             "(pass --allow-unsandboxed to override; documented in the results)")
        self.sandboxed = bool(self.bwrap)

    def version(self):
        return subprocess.run([self.bwrap, "--version"], capture_output=True, text=True).stdout.strip() if self.bwrap else None

    def run(self, argv, env, ro=(), rw=(), maps=(), chdir="/tmp", timeout=120):
        """ro/rw: paths mapped at the same location; maps: (src, dst, 'ro'|'rw')."""
        if not self.sandboxed:
            return subprocess.run(argv, env=env, capture_output=True, timeout=timeout)
        cmd = [self.bwrap, "--unshare-all", "--die-with-parent", "--new-session", "--clearenv",
               "--ro-bind", "/usr", "/usr", "--ro-bind", "/etc", "/etc",
               "--symlink", "usr/lib", "/lib", "--symlink", "usr/lib", "/lib64", "--symlink", "usr/bin", "/bin",
               "--proc", "/proc", "--dev", "/dev", "--tmpfs", "/tmp"]
        for p in ro:
            cmd += ["--ro-bind", str(p), str(p)]
        for p in rw:
            cmd += ["--bind", str(p), str(p)]
        for src, dst, how in maps:
            cmd += ["--ro-bind" if how == "ro" else "--bind", str(src), str(dst)]
        for k, v in env.items():
            cmd += ["--setenv", k, v]
        cmd += ["--chdir", chdir] + list(argv)
        return subprocess.run(cmd, capture_output=True, timeout=timeout)


# ----------------------------------------------------------------------------- sites
def load_sites(path, max_sites):
    raw = Path(path).read_bytes()
    if len(raw) > 4 << 20:
        raise SystemExit("sites file larger than 4 MiB: refused")
    text = raw.decode("ascii", "strict")
    rdr = csv.reader(text.splitlines())
    head = next(rdr, None)
    if head != ["site_id", "kind", "expr"]:
        raise SystemExit("sites.csv header must be exactly: site_id,kind,expr")
    sites, seen = [], set()
    for n, row in enumerate(rdr, 2):
        if not row:
            continue
        if len(sites) >= max_sites:
            raise SystemExit("more than --max-sites (%d) rows" % max_sites)
        s = {"line": n, "site_id": row[0] if row else "", "kind": row[1] if len(row) > 1 else "",
             "expr": row[2] if len(row) > 2 else "", "accepted": False, "refusal": None}
        try:
            if len(row) != 3:
                raise Refused("bad_column_count")
            if not SITE_ID.match(s["site_id"]) or s["site_id"] in seen:
                raise Refused("bad_or_duplicate_site_id")
            seen.add(s["site_id"])
            check_expression(s["expr"], s["kind"])
            s["accepted"] = True
        except Refused as e:
            s["refusal"] = str(e)
            LOG.warning("REFUSED_INPUT line %d id=%r reason=%s", n, s["site_id"][:40], e)
        sites.append(s)
    return sites, sha256_bytes(raw)


# ----------------------------------------------------------------------------- vbSparkle phase
CSPROJ = """<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>{tfm}</TargetFramework>
    <RollForward>LatestMajor</RollForward>
    <ImplicitUsings>disable</ImplicitUsings>
    <Nullable>disable</Nullable>
    <AssemblyName>adapter</AssemblyName>
    <EnableDefaultCompileItems>false</EnableDefaultCompileItems>
  </PropertyGroup>
  <ItemGroup>
    <Compile Include="Program.cs" />
    <PackageReference Include="vbSparkle" Version="[{ver}]" />
  </ItemGroup>
</Project>
"""
NUGET_CONFIG = '<?xml version="1.0" encoding="utf-8"?>\n<configuration>\n  <packageSources>\n    <clear />\n{src}  </packageSources>\n</configuration>\n'


class Tool:
    def __init__(self, a, out, work, sandbox):
        self.a, self.out, self.work, self.sb = a, out, work, sandbox
        self.dotnet = Path(a.dotnet).resolve()
        self.root = self.dotnet.parent
        self.cs = Path(a.adapter_src).resolve()
        self.nuget_pkgs = Path(a.nuget_packages).resolve() if a.nuget_packages else work / "nuget_pkgs"

    def host_env(self):
        h = self.work / "home"
        h.mkdir(parents=True, exist_ok=True)
        return {"PATH": "%s:/usr/bin:/bin" % self.root, "HOME": str(h), "DOTNET_ROOT": str(self.root),
                "DOTNET_CLI_HOME": str(h), "TMPDIR": str(self.work / "tmp"), "NUGET_PACKAGES": str(self.nuget_pkgs),
                "DOTNET_CLI_TELEMETRY_OPTOUT": "1", "DOTNET_NOLOGO": "1"}

    def build(self, ver):
        d = self.work / ("adapter_" + ver.replace(".", "_"))
        d.mkdir(parents=True, exist_ok=True)
        (self.work / "tmp").mkdir(exist_ok=True)
        prog, proj = d / "Program.cs", d / "adapter.csproj"
        shutil.copy(self.cs, prog)
        proj.write_text(CSPROJ.format(tfm=self.a.tfm, ver=ver))
        srcs = "".join('    <add key="s%d" value="%s" />\n' % (i, s) for i, s in enumerate(self.a.nuget_source or ["https://api.nuget.org/v3/index.json"]))
        (d / "NuGet.Config").write_text(NUGET_CONFIG.format(src=srcs))
        env = self.host_env()
        for step in (["restore", str(proj), "--configfile", str(d / "NuGet.Config"), "--verbosity", "minimal"],
                     ["build", str(proj), "--no-restore", "--disable-build-servers", "-c", "Release", "-o", str(d / "bin"),
                      "--verbosity", "minimal"]):
            r = subprocess.run([str(self.dotnet)] + step, env=env, capture_output=True, text=True, timeout=self.a.build_timeout)
            (self.out / "raw" / ("build_%s_%s.log" % (ver, step[0]))).write_text(r.stdout + r.stderr)
            if r.returncode != 0:
                raise SystemExit("adapter %s: dotnet %s failed (see raw/build_*.log)" % (ver, step[0]))
        return d / "bin" / "adapter.dll", d

    def run_batch(self, adapter_dll, items, tag):
        io = Path(tempfile.mkdtemp(prefix="vbsd-io-", dir=self.work))
        (io / "work.json").write_text(json.dumps(items))
        env = {"PATH": "%s:/usr/bin:/bin" % self.root, "HOME": "/tmp", "DOTNET_ROOT": str(self.root),
               "DOTNET_CLI_TELEMETRY_OPTOUT": "1", "DOTNET_NOLOGO": "1", "DOTNET_EnableDiagnostics": "0",
               "DOTNET_SYSTEM_GLOBALIZATION_INVARIANT": "1", "LC_ALL": "C"}
        try:
            r = self.sb.run([str(self.dotnet), str(adapter_dll), "/io/work.json", "/io/out.json"], env, ro=[self.root, adapter_dll.parent],
                            maps=[(io, "/io", "rw")], timeout=self.a.tool_timeout)
            rc, so, se = r.returncode, r.stdout, r.stderr
        except subprocess.TimeoutExpired as e:
            rc, so, se = "timeout", e.stdout or b"", e.stderr or b""
        raw = self.out / "raw"
        (raw / (tag + ".work.json")).write_text(json.dumps(items, indent=1))
        (raw / (tag + ".stdout")).write_bytes(so)
        (raw / (tag + ".stderr")).write_bytes(se)
        res = None
        if (io / "out.json").exists():
            shutil.copy(io / "out.json", raw / (tag + ".out.json"))
            res = json.loads((io / "out.json").read_text())
        shutil.rmtree(io, ignore_errors=True)
        LOG.info("tool batch %s rc=%s items=%d result=%s", tag, rc, len(items), "ok" if res else "NONE")
        return rc, res


def extract_rhs(adapter_mode, rec):
    """Return (rhs, refusal_reason). rhs is exactly what the tool printed after the assignment."""
    if rec.get("exception_type"):
        return None, "tool_exception:" + str(rec["exception_type"])
    out = rec.get("output")
    if out is None or not out.strip():
        return None, "tool_empty_output"
    errs, err_txt = rec.get("syntax_errors"), (rec.get("stderr") or "").strip()
    if (errs or 0) > 0 or err_txt:
        return None, "tool_syntax_error"
    if adapter_mode == "visitor":
        if rec.get("reached_eof") is False:
            return None, "tool_did_not_consume_input"
        return out.strip(), None
    lines = [ln for ln in re.split(r"\r\n|\r|\n", out) if ln.strip()]
    m = re.match(r"\Ax\s*=\s*(.*?)\s*\Z", lines[-1], re.I) if lines else None
    return (m.group(1), None) if m else (None, "output_not_an_x_assignment")


def classify(site, rhs, reason):
    if reason:
        return "refused", reason
    if normalize(rhs) == normalize(site["expr"]):
        return "unchanged", None
    if is_constant_literal(rhs):
        return "constant_output", None
    if is_allowed(rhs, site["kind"]):
        return "rewritten_expression", None
    return "refused", "output_not_allowlisted"


def tool_phase(a, out, work, sb, sites, versions):
    tool = Tool(a, out, work, sb)
    recs, meta = [], {}
    acc = [s for s in sites if s["accepted"]]
    for ver in versions:
        dll, bdir = tool.build(ver)
        items, index, n = [], {}, 0
        for s in acc:
            for mode, (am, build, _d) in MODES.items():
                if mode == "assign_bound" and s["kind"] != "conditional":
                    continue
                n += 1
                key = "k%05d" % n
                text = build(s["expr"])
                items.append({"key": key, "mode": am, "text": text})
                index[key] = (s, mode, am)
        results = {}
        bs = a.batch_size
        for i in range(0, len(items), bs):
            chunk = items[i:i + bs]
            tag = "tool_%s_batch%03d" % (ver, i // bs + 1)
            rc, res = tool.run_batch(dll, chunk, tag)
            if res is None:  # batch failed/timed out: isolate item by item
                LOG.warning("tool batch %s failed (rc=%s); retrying items individually", tag, rc)
                for j, it in enumerate(chunk):
                    rc1, r1 = tool.run_batch(dll, [it], "%s_item%03d" % (tag, j + 1))
                    if r1:
                        meta.setdefault(ver, r1)
                        results[it["key"]] = r1["results"][0]
                    else:
                        results[it["key"]] = {"key": it["key"], "tool_failure": "timeout" if rc1 == "timeout" else "rc=%s" % rc1}
            else:
                meta.setdefault(ver, res)
                for r in res["results"]:
                    results[r["key"]] = r
        for key, (s, mode, am) in index.items():
            r = results.get(key, {"tool_failure": "missing"})
            if "tool_failure" in r:
                rhs, reason = None, "tool_" + r["tool_failure"]
            else:
                rhs, reason = extract_rhs(am, r)
            status, why = classify(s, rhs, reason)
            rec = {"site_id": s["site_id"], "kind": s["kind"], "expr": s["expr"], "version": ver, "mode": mode,
                   "text_sent": r.get("text_sent"), "text_sent_sha256": r.get("text_sent_sha256"),
                   "bytes_added": (len(r["text_sent"].encode()) - len(s["expr"].encode())) if r.get("text_sent") else None,
                   "tool_output_verbatim": r.get("output"), "tool_stderr": r.get("stderr"),
                   "tool_syntax_errors": r.get("syntax_errors"), "tool_exception": r.get("exception_type"),
                   "tool_rhs": rhs, "status": status, "reason": why}
            recs.append(rec)
            LOG.info("TOOL site=%s ver=%s mode=%s status=%s%s rhs=%r", s["site_id"], ver, mode, status,
                     "(%s)" % why if why else "", rhs)
        meta[ver] = {k: v for k, v in meta.get(ver, {}).items() if k != "results"}
        meta[ver]["adapter_dll_sha256"] = sha256_file(dll)
        meta[ver]["adapter_csproj_sha256"] = sha256_file(bdir / "adapter.csproj")
        nupkg = tool.nuget_pkgs / "vbsparkle" / ver / ("vbsparkle.%s.nupkg" % ver)
        meta[ver]["nupkg_sha256"] = sha256_file(nupkg) if nupkg.exists() else None
    # sites refused at input never reach the tool; record them once with version=None
    for s in sites:
        if not s["accepted"]:
            recs.append({"site_id": s["site_id"], "kind": s["kind"], "expr": s["expr"], "version": None, "mode": None,
                         "status": "refused", "reason": "input_denied:" + s["refusal"], "tool_rhs": None})
    return recs, meta


# ----------------------------------------------------------------------------- Wine phase
VBS_HEAD = r'''Option Explicit
Dim waited, m_a, m_b, m_ea, m_eb
waited = 0

Function Fld(v)
    Dim c, d
    On Error Resume Next
    c = CStr(v)
    If Err.Number <> 0 Then
        c = "!"
        Err.Clear
    End If
    d = CStr(CDbl(v))
    If Err.Number <> 0 Then
        d = "!"
        Err.Clear
    End If
    Fld = c & vbTab & d & vbTab & VarType(v) & vbTab & TypeName(v)
End Function

Function Cmp(a, b)
    Dim r1, r2
    On Error Resume Next
    r1 = CStr((a = b))
    If Err.Number <> 0 Then
        r1 = "!"
        Err.Clear
    End If
    r2 = CStr((VarType(a) = VarType(b)))
    Cmp = r1 & vbTab & r2
End Function

WScript.Echo "E" & vbTab & ScriptEngine & " " & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion & vbTab & WScript.FullName & " " & WScript.Version
On Error Resume Next
'''


def vbs_for(items):
    """items: [(key, src_expr, rhs_or_None)] -- every string here already passed the allowlist."""
    parts = [VBS_HEAD]
    for key, src, rhs in items:
        parts.append("Err.Clear\nm_a = Empty\nm_b = Empty\nm_a = %s\nm_ea = Err.Number\nErr.Clear" % src)
        if rhs is not None:
            parts.append("m_b = %s\nm_eb = Err.Number\nErr.Clear" % rhs)
        else:
            parts.append("m_eb = 0")
        parts.append('WScript.Echo "R" & vbTab & "%s" & vbTab & m_ea & vbTab & Fld(m_a) & vbTab & m_eb & vbTab & Fld(m_b) & vbTab & Cmp(m_a, m_b)' % key)
    return "\r\n".join(parts) + "\r\n"


def parse_wine(stdout):
    engine, recs = None, {}
    for ln in stdout.decode("ascii", "replace").splitlines():
        f = ln.rstrip("\r").split("\t")
        if f and f[0] == "E" and len(f) >= 3:
            engine = {"engine": f[1], "host": f[2]}
        elif f and f[0] == "R" and len(f) == 14:
            recs[f[1]] = {"src_err": f[2], "src": dict(zip(FIELDS, f[3:7])), "rhs_err": f[7],
                          "rhs": dict(zip(FIELDS, f[8:12])), "eq": f[12], "vartype_eq": f[13]}
    return engine, recs


class Wine:
    def __init__(self, a, sb):
        self.a, self.sb = a, sb
        w = Path(a.wine_root) if a.wine_root else None
        wine = Path(a.wine).resolve() if a.wine else (Path(shutil.which("wine")).resolve() if shutil.which("wine") else None)
        if wine is None or not wine.exists():
            raise SystemExit("no Wine found: pass --wine /path/to/wine (or --wine-root DIR containing usr/bin/wine)")
        self.bin = wine
        if w is None:  # <root>/usr/bin/wine  ->  root ; system wine (/usr/bin/wine) needs no extra mapping
            w = wine.parents[2] if len(wine.parents) >= 3 and wine.parent.name == "bin" and wine.parent.parent.name == "usr" else None
        self.root = None if (w is None or str(w) == "/") else w.resolve()
        self.dlldir = ((self.root or Path("/")) / "usr/lib/wine/x86_64-windows")

    def maps(self):
        return [(self.root, "/wine", "ro")] if self.root else []

    def exe(self):
        return "/wine/usr/bin/wine" if self.root else str(self.bin)

    def env(self):
        return {"PATH": "/usr/bin:/bin", "HOME": "/state", "WINEPREFIX": "/state/prefix", "WINEDEBUG": "-all",
                "WINEDLLOVERRIDES": "mscoree,mshtml=d", "DISPLAY": "", "LC_ALL": "C", "WINEARCH": "win64"}

    def run(self, prefix, workdir, args, timeout):
        return self.sb.run([self.exe()] + args, self.env(), maps=self.maps() + [(prefix, "/state", "rw"), (workdir, "/work", "ro")],
                           chdir="/work", timeout=timeout)

    def version(self, tmp):
        p, w = Path(tempfile.mkdtemp(dir=tmp)), Path(tempfile.mkdtemp(dir=tmp))
        r = self.run(p, w, ["--version"], 60)
        shutil.rmtree(p, True); shutil.rmtree(w, True)
        return r.stdout.decode().strip()

    def hashes(self):
        h = {"wine_binary": str(self.bin), "wine_binary_sha256": sha256_file(self.bin)}
        for n in ("cscript.exe", "vbscript.dll"):
            f = self.dlldir / n
            h[n.replace(".", "_") + "_sha256"] = sha256_file(f) if f.exists() else None
        return h


def wine_phase(a, out, work, sb, probes, runs):
    """probes: list of (key, src, rhs). Returns [{run: n, engine, results{key: rec}}...]."""
    wine = Wine(a, sb)
    all_runs = []
    raw = out / "raw"
    for run in range(1, runs + 1):
        prefix, results, engine = Path(tempfile.mkdtemp(prefix="vbsd-prefix-", dir=work)), {}, None
        try:
            host_batch = max(1, a.wine_batch_size)
            batches = [probes[i:i + host_batch] for i in range(0, len(probes), host_batch)]
            for bi, batch in enumerate(batches, 1):
                def attempt(chunk, tag):
                    nonlocal engine
                    wd = Path(tempfile.mkdtemp(prefix="vbsd-wd-", dir=work))
                    (wd / "batch.vbs").write_bytes(vbs_for(chunk).encode("ascii"))
                    shutil.copy(wd / "batch.vbs", raw / (tag + ".vbs"))
                    try:
                        r = wine.run(prefix, wd, ["cscript.exe", "//nologo", "//T:%d" % a.script_timeout, "Z:\\work\\batch.vbs"], a.wine_timeout)
                        rc, so, se = r.returncode, r.stdout, r.stderr
                    except subprocess.TimeoutExpired as e:
                        rc, so, se = "timeout", e.stdout or b"", e.stderr or b""
                    shutil.rmtree(wd, True)
                    (raw / (tag + ".stdout")).write_bytes(so)
                    (raw / (tag + ".stderr")).write_bytes(se)
                    eng, got = parse_wine(so)
                    engine = engine or eng
                    LOG.info("wine %s rc=%s items=%d parsed=%d", tag, rc, len(chunk), len(got))
                    return got
                got = attempt(batch, "wine_run%d_batch%03d" % (run, bi))
                for key, src, rhs in batch:
                    if key not in got:  # batch aborted (compile error / timeout): isolate this item
                        LOG.warning("wine item %s missing from batch; retrying alone", key)
                        got.update(attempt([(key, src, rhs)], "wine_run%d_batch%03d_item_%s" % (run, bi, key)))
                results.update(got)
        finally:
            shutil.rmtree(prefix, ignore_errors=True)
        all_runs.append({"run": run, "engine": engine, "results": results})
    return all_runs, wine


def compare(wrec, precision):
    """Mechanical comparison of one probe record: numeric equality vs subtype preservation."""
    if wrec is None:
        return {"verdict": "WINE_NO_RESULT"}
    if wrec["src_err"] != "0":
        return {"verdict": "SOURCE_ERROR_%s" % wrec["src_err"]}
    if wrec["rhs_err"] != "0":
        return {"verdict": "TOOL_RHS_ERROR_%s" % wrec["rhs_err"]}
    try:
        da, db = decimal.Decimal(wrec["src"]["cdbl"]), decimal.Decimal(wrec["rhs"]["cdbl"])
        dec_eq = sig(da, precision) == sig(db, precision)
    except decimal.InvalidOperation:
        return {"verdict": "UNPARSEABLE_VALUE"}
    vba_eq = wrec["eq"] == "True"
    sub_eq = wrec["src"]["vartype"] == wrec["rhs"]["vartype"]
    num_eq = vba_eq and dec_eq
    verdict = ("VALUE_AND_SUBTYPE_PRESERVED" if sub_eq else "VALUE_EQUAL_SUBTYPE_CHANGED") if num_eq else "VALUE_DIFFERS"
    return {"numeric_equal_vbs": vba_eq, "numeric_equal_decimal_at_precision": dec_eq, "subtype_preserved": sub_eq,
            "src_subtype": "%s(%s)" % (wrec["src"]["typename"], wrec["src"]["vartype"]),
            "rhs_subtype": "%s(%s)" % (wrec["rhs"]["typename"], wrec["rhs"]["vartype"]),
            "src_value": wrec["src"]["cstr"], "rhs_value": wrec["rhs"]["cstr"], "verdict": verdict}


# ----------------------------------------------------------------------------- reporting
def write_reports(out, recs, sites, env, precision):
    cols = ["site_id", "kind", "expr", "version", "mode", "status", "reason", "tool_rhs", "bytes_added", "src_subtype",
            "rhs_subtype", "src_value", "rhs_value", "numeric_equal_vbs", "numeric_equal_decimal_at_precision",
            "subtype_preserved", "verdict", "wine_runs_consistent"]
    with open(out / "results.csv", "w", newline="") as f:
        w = csv.DictWriter(f, cols, extrasaction="ignore", lineterminator="\n")
        w.writeheader()
        w.writerows(recs)
    (out / "results.json").write_text(json.dumps({"environment": env, "sites": sites, "records": recs}, indent=1) + "\n")
    L = ["# vbs_differential summary", "",
         "Generated %s. Precision declared: %d significant digits (Decimal compare of CStr(CDbl(v))). " % (env["generated_utc"], precision)
         + "Wine's vbscript.dll is a reimplementation; it is **not** Microsoft's engine. "
         "Expression text was never decoded, concatenated or reconstructed; every tool output below is what the tool printed.", "",
         "Definitions: **numeric equality** = original and tool RHS are equal values (VBScript `=` and Decimal at the declared precision). "
         "**Subtype preservation** = `VarType(original) == VarType(tool RHS)`. They are independent: `VALUE_EQUAL_SUBTYPE_CHANGED` means the "
         "number is the same but the Variant subtype is not.", "",
         "## Tool status by version/mode", "", "| version | mode | sites | unchanged | constant_output | rewritten_expression | refused |", "|---|---|---|---|---|---|---|"]
    keyset = sorted({(r["version"], r["mode"]) for r in recs if r["version"]})
    for ver, mode in keyset:
        rs = [r for r in recs if (r["version"], r["mode"]) == (ver, mode)]
        c = lambda s: sum(1 for r in rs if r["status"] == s)
        L.append("| %s | %s | %d | %d | %d | %d | %d |" % (ver, mode, len(rs), c("unchanged"), c("constant_output"), c("rewritten_expression"), c("refused")))
    nref = sum(1 for r in recs if r["version"] is None)
    L += ["", "Sites refused at input (never run anywhere): %d" % nref, "", "## Differential (constant/rewritten outputs measured under Wine)", "",
          "| version | mode | verdict | count |", "|---|---|---|---|"]
    from collections import Counter
    cnt = Counter((r["version"], r["mode"], r["verdict"]) for r in recs if r.get("verdict"))
    for (v, m, vd), n in sorted(cnt.items()):
        L.append("| %s | %s | %s | %d |" % (v, m, vd, n))
    L += ["", "## Per site", "", "| site | version | mode | status | tool RHS | original (Wine) | tool RHS (Wine) | verdict |", "|---|---|---|---|---|---|---|---|"]
    for r in recs:
        L.append("| %s | %s | %s | %s%s | `%s` | %s | %s | %s |" % (
            r["site_id"], r["version"], r["mode"], r["status"], (" (%s)" % r["reason"]) if r.get("reason") else "",
            (r.get("tool_rhs") or "").replace("|", "\\|"),
            ("%s = %s" % (r["src_subtype"], r["src_value"])) if r.get("src_subtype") else "",
            ("%s = %s" % (r["rhs_subtype"], r["rhs_value"])) if r.get("rhs_subtype") else "", r.get("verdict", "")))
    (out / "summary.md").write_text("\n".join(L) + "\n")


# ----------------------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--sites", required=True, help="CSV with header site_id,kind,expr (kind: numeric|conditional)")
    ap.add_argument("--out", required=True, help="new or empty output directory")
    ap.add_argument("--wine", help="wine binary (default: `wine` on PATH); tree layout <root>/usr/bin/wine is mapped read-only")
    ap.add_argument("--wine-root", help="override: directory containing usr/bin/wine")
    ap.add_argument("--dotnet", help="dotnet executable (SDK needed to build the adapters)")
    ap.add_argument("--versions", default="1.0.0,1.2.1.1", help="comma-separated vbSparkle NuGet versions")
    ap.add_argument("--adapter-src", default=str(HERE / "adapter" / "VbSparkleSites.cs"))
    ap.add_argument("--tfm", default="net8.0")
    ap.add_argument("--nuget-source", action="append", help="NuGet source (repeatable; default nuget.org)")
    ap.add_argument("--nuget-packages", help="NuGet global packages folder (default: OUT/_work/nuget_pkgs)")
    ap.add_argument("--work", help="scratch dir (default: OUT/_work)")
    ap.add_argument("--runs", type=int, default=2, help="independent Wine runs, each with a fresh prefix")
    ap.add_argument("--precision", type=int, default=15, help="declared significant digits for numeric comparison")
    ap.add_argument("--batch-size", type=int, default=48, help="items per vbSparkle invocation")
    ap.add_argument("--wine-batch-size", type=int, default=1500, help="paired observations per isolated Wine invocation")
    ap.add_argument("--max-sites", type=int, default=500)
    ap.add_argument("--tool-timeout", type=int, default=120)
    ap.add_argument("--wine-timeout", type=int, default=240)
    ap.add_argument("--script-timeout", type=int, default=60)
    ap.add_argument("--build-timeout", type=int, default=600)
    ap.add_argument("--skip-tool", action="store_true", help="measure only the original expressions under Wine")
    ap.add_argument("--allow-unsandboxed", action="store_true", help="run without bwrap (NOT network isolated)")
    a = ap.parse_args()

    out = Path(a.out).resolve()
    if out.exists() and any(out.iterdir()):
        sys.exit("refused: --out must be new or empty")
    (out / "raw").mkdir(parents=True, exist_ok=True)
    work = Path(a.work).resolve() if a.work else out / "_work"
    work.mkdir(parents=True, exist_ok=True)
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s",
                        handlers=[logging.FileHandler(out / "run.log"), logging.StreamHandler(sys.stderr)])
    if not a.skip_tool and not a.dotnet:
        sys.exit("--dotnet is required unless --skip-tool")
    sb = Sandbox(a.allow_unsandboxed)
    versions = [v for v in a.versions.split(",") if v]
    for v in versions:
        if not re.match(r"\A[0-9]+(\.[0-9]+){1,3}\Z", v):
            sys.exit("bad version " + v)
    sites, sites_sha = load_sites(a.sites, a.max_sites)
    shutil.copy(a.sites, out / "sites.input.csv")
    LOG.info("sites: %d total, %d accepted", len(sites), sum(s["accepted"] for s in sites))

    env = {"generated_utc": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
           "python": sys.version.split()[0], "platform": " ".join(platform.uname()), "bwrap": sb.version(),
           "sandboxed": sb.sandboxed, "sites_csv_sha256": sites_sha, "precision_sig_digits": a.precision,
           "runner_sha256": sha256_file(__file__), "allowlist_sha256": sha256_file(HERE / "allowlist.py"),
           "adapter_cs_sha256": sha256_file(a.adapter_src) if Path(a.adapter_src).exists() else None,
           "envelopes": {k: v[2] for k, v in MODES.items()}, "args": vars(a)}

    recs, tool_meta = [], {}
    if not a.skip_tool:
        recs, tool_meta = tool_phase(a, out, work, sb, sites, versions)
        env["dotnet"] = {"path": str(Path(a.dotnet).resolve()), "sha256": sha256_file(Path(a.dotnet).resolve()),
                         "sdk": subprocess.run([a.dotnet, "--version"], capture_output=True, text=True,
                                               env={"PATH": "/usr/bin:/bin", "DOTNET_CLI_TELEMETRY_OPTOUT": "1", "HOME": str(work / "home")}).stdout.strip()}
        env["vbsparkle"] = tool_meta
    else:
        recs = [{"site_id": s["site_id"], "kind": s["kind"], "expr": s["expr"], "version": None, "mode": "source_only",
                 "status": "source_only" if s["accepted"] else "refused", "reason": None if s["accepted"] else "input_denied:" + s["refusal"],
                 "tool_rhs": None} for s in sites]

    # Wine probes: one source-only probe per accepted site + one pair per distinct measured RHS
    probes, pmap, n = [], {}, 0
    kind_of = {s["site_id"]: s for s in sites}

    def probe(site_id, rhs):
        nonlocal n
        k = (site_id, rhs)
        if k not in pmap:
            n += 1
            pmap[k] = "p%05d" % n
            probes.append((pmap[k], kind_of[site_id]["expr"], rhs))
        return pmap[k]
    for s in sites:
        if s["accepted"]:
            probe(s["site_id"], None)
    for r in recs:
        if r["status"] in ("constant_output", "rewritten_expression"):
            r["probe"] = probe(r["site_id"], r["tool_rhs"])
        elif r["status"] == "source_only" or (r["status"] == "unchanged" and r["site_id"] in kind_of):
            r["probe"] = probe(r["site_id"], None)  # the original expression's own subtype
    runs, wine = wine_phase(a, out, work, sb, probes, a.runs)
    env["wine"] = {"version": wine.version(work), **wine.hashes(), "engine": runs[0]["engine"], "root_mapped": str(wine.root) if wine.root else None}

    for r in recs:
        pk = r.get("probe")
        if not pk:
            continue
        per_run = [run["results"].get(pk) for run in runs]
        r["wine_runs_consistent"] = all(x == per_run[0] for x in per_run)
        r["wine"] = per_run[0]
        if r["status"] in ("constant_output", "rewritten_expression"):
            r.update(compare(per_run[0], a.precision))
        elif per_run[0] and per_run[0]["src_err"] == "0":
            r["src_subtype"] = "%s(%s)" % (per_run[0]["src"]["typename"], per_run[0]["src"]["vartype"])
            r["src_value"] = per_run[0]["src"]["cstr"]
        LOG.info("WINE site=%s ver=%s mode=%s %s src=%s rhs=%s consistent=%s", r["site_id"], r["version"], r["mode"], r.get("verdict", r["status"]),
                 r.get("src_subtype"), r.get("rhs_subtype"), r["wine_runs_consistent"])
    env["wine_runs"] = [{"run": x["run"], "engine": x["engine"]} for x in runs]
    shutil.rmtree(work / "tmp", True)
    write_reports(out, recs, sites, env, a.precision)
    (out / "environment.json").write_text(json.dumps(env, indent=1) + "\n")
    with open(out / "SHA256SUMS", "w") as f:
        for p in sorted(out.rglob("*")):
            if p.is_file() and "_work" not in p.parts and p.name != "SHA256SUMS":
                f.write("%s  %s\n" % (sha256_file(p), p.relative_to(out)))
    LOG.info("done -> %s", out)


if __name__ == "__main__":
    main()
