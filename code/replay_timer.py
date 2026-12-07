"""Verify source ancestry and replay only the numeric guard of a CERT-UA timer.

No sample is executed. The omitted external predicate is a fixed condition of
the observation. The independent variable is the original numeric transition
or the transformation actually emitted by a pinned release.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory

UPDATE = re.compile(r"waited\s*=\s*(waited\s*\+\s*([0-9]+(?:\.[0-9]+)?))\Z", re.I)
LOOP_CLAUSE = re.compile(rb"(?im)^[ \t]*do[ \t]+while[^\r\n]*\band\s+(waited\s*<\s*maxWait)[ \t]*\r?$")
INIT = {"init_maxWait":b"maxWait = 30", "init_waited":b"waited = 0", "step_waited":b"waited = waited + 0.5"}
SETTINGS = [("invariant","C","1"), ("english", "en_US.UTF-8","0"), ("ukrainian","uk_UA.UTF-8","0")]
VERSIONS = ["1.0.0", "1.2.1.1"]

def prepare_sources(root, locator):
    files = []
    for variant in json.loads(locator.read_text(encoding="utf-8"))["files"]:
        path = root / variant["rel_path"]
        if path.resolve().parent != root.resolve() or path.is_symlink():
            raise ValueError("invalid specimen path")
        raw = path.read_bytes()
        if hashlib.sha256(raw).hexdigest() != variant["sha256"]:
            raise ValueError("specimen digest mismatch")
        points = {}
        for role, expected in INIT.items():
            src = variant["sites"][role]
            start = src["byte_offset"]
            stop = start + src["byte_length"]
            value = raw[start:stop]
            if value != expected or hashlib.sha256(value).hexdigest() != src["slice_sha256"]:
                raise ValueError(f"source coordinates changed for {role}")
            points[role] = {"start":start, "end":stop, "text":value.decode("ascii"), "sha256":src["slice_sha256"]}
        left = points["init_waited"]["end"]
        right = points["step_waited"]["start"]
        matches = list(LOOP_CLAUSE.finditer(raw, left, right))
        if len(matches) != 1:
            raise ValueError("numeric conjunct absent or ambiguous")
        match = matches[0]
        point = match.group(1)
        if point != b"waited < maxWait":
            raise ValueError("unexpected numeric condition")
        points["guard"] = {"start": match.start(1), "end": match.end(1), "text": point.decode("ascii"),
                           "sha256":hashlib.sha256(point).hexdigest()}
        files.append({"report":"6318634", "sha256":variant["sha256"], "md5":variant["md5"], "points":points})
    if len(files) != 3:
        raise ValueError("unexpected number of source variants")
    return files

def emissions(update, runner, adapters, dotnet, output):
    sys.path.insert(0, str(runner.resolve()))
    from vbs_differential import Sandbox
    sandbox=Sandbox(False)
    with TemporaryDirectory(dir=output.resolve()) as tmp:
        scratch=Path(tmp)
        request=[{"key":"unbound-update", "mode":"public", "text":update}]
        (scratch/"input.json").write_text(json.dumps(request),encoding="ascii")
        for version in VERSIONS:
            path=(adapters/("adapter_"+version.replace(".", "_"))/"bin").resolve()
            for setting, locale, invariant in SETTINGS:
                output_name=scratch/"out.json"
                output_name.unlink(missing_ok=True)
                env={"HOME":"/tmp", "PATH":"/usr/bin:/bin", "DOTNET_ROOT":"/dotnet",
                     "LC_ALL":locale, "DOTNET_SYSTEM_GLOBALIZATION_INVARIANT":invariant, "DOTNET_NOLOGO":"1"}
                proc=sandbox.run(["/dotnet/dotnet","/adapter/adapter.dll","/work/input.json","/work/out.json"],env,
                                 maps=[(dotnet.resolve().parent,"/dotnet","ro"),(path,"/adapter","ro"),(scratch,"/work","rw")],
                                 chdir="/work",timeout=60)
                proc.check_returncode()
                doc=json.loads(output_name.read_text())
                r=doc["results"][0]
                (output/f"tool-{version}-{setting}.json").write_text(json.dumps(doc,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
                yield {"version":version, "setting":setting, "reported_output":r["output"],
                       "exception":r["exception_type"], "syntax_errors":r["syntax_errors"]}

def make_probe(files, cases):
    points=files[0]["points"]
    header=[
        "Option Explicit",
        "Dim k, maxWait, waited, enterStep",
        'WScript.Echo "ENV" & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & vbTab & ScriptEngineMinorVersion & vbTab & ScriptEngineBuildVersion & vbTab & WScript.Version',
    ]
    for i,text in enumerate(cases):
        if UPDATE.fullmatch(text) is None:raise ValueError("independent transition must depend on waited")
        header.extend([points["init_maxWait"]["text"],points["init_waited"]["text"],"For k = 0 To 128",
                       f'enterStep = ({points["guard"]["text"]})',
                       f'WScript.Echo "{i}" & vbTab & CStr(k) & vbTab & CStr(waited) & vbTab & CStr(VarType(waited)) & vbTab & CStr(enterStep)',
                       "If Not enterStep Then Exit For",text,"Next"])
    return ("\r\n".join(header)+"\r\n").encode("ascii")

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ("locator","samples","runner","adapters","dotnet","out"):
        p.add_argument("--"+name,type=Path,required=True)
    a=p.parse_args()
    a.out.mkdir(parents=True,exist_ok=True)
    files=prepare_sources(a.samples,a.locator)
    source=files[0]["points"]["step_waited"]["text"]
    cases=[source]
    results=list(emissions(source,a.runner,a.adapters,a.dotnet,a.out))
    for row in results:
        text=row["reported_output"]
        # Retain exactly the single-genuine-variable update class. Constant specializations
        # under a bound starting value are not applicable throughout a loop.
        if text and UPDATE.fullmatch(text.strip()):
            text=text.strip()
            if text not in cases:
                cases.append(text)
            row["probe_case"]=cases.index(text)
        else:
            row["probe_case"]=None
    (a.out/"sources.json").write_text(json.dumps(files,indent=2)+"\n")
    (a.out/"experiment.json").write_text(json.dumps({"cases":cases, "original_case":0, "transformations":results},indent=2)+"\n")
    (a.out/"numeric-guard.vbs").write_bytes(make_probe(files,cases))
    for r in results:print(r["version"],r["setting"],repr(r["reported_output"]),r["exception"],r["probe_case"])

if __name__=="__main__":
    main()
