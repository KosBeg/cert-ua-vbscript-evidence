"""Identify genuine numeric operands and source coordinates in VBScript control predicates."""
import argparse
from collections import Counter
import csv
import hashlib
import importlib.util
import json
from pathlib import Path
import re

IDENT=re.compile(r"[a-z_][a-z0-9_]{0,31}\Z",re.I)
NUMBER=re.compile(r"[0-9]{1,10}(?:\.[0-9]{1,8})?\Z")
HEADERS={("if",),("elseif",),("while",),("do","while"),("do","until"),("loop","while"),("loop","until")}
COMPARE={"=","<>","<",">","<=",">="}
LOGIC={"and","or","xor"}
COLS=("report","sha256","md5","encoding","line","byte_from","byte_to","span_sha256",
      "prefix","comparator","lhs_kind","lhs","rhs_kind","rhs","numeric_start","numeric_end","numeric_span_sha256")

def kind(text):
    if NUMBER.fullmatch(text):return "numeric literal"
    if IDENT.fullmatch(text):return "identifier"
    if "." in text and all(IDENT.fullmatch(s) for s in text.split(".")):return "member"
    return None

def comparisons(tokens):
    lower=[t[1].lower() for t in tokens]
    n=2 if tuple(lower[:2]) in HEADERS else 1
    header=tuple(lower[:n])
    if header not in HEADERS:return
    rest=tokens[n:]
    if header in (("if",),("elseif",)):
        cut=next((i for i,v in enumerate(rest) if v[1].lower()=="then"),None)
        if cut is None:return
        rest=rest[:cut]
    # Compare only complete simple conjuncts. Calls and embedded arithmetic remain outside this census.
    cut=0
    for i in range(len(rest)+1):
        if i<len(rest) and rest[i][1].lower() not in LOGIC:continue
        con=rest[cut:i];cut=i+1
        while len(con)>=2 and con[0][1]=="(" and con[-1][1]==")":
            con=con[1:-1]
        ci=next((n for n,t in enumerate(con) if t[1] in COMPARE),None)
        if ci is None:continue
        op=con[ci][1];tail=ci+1
        if tail<len(con) and op+con[tail][1] in COMPARE and con[tail][2]==con[ci][2]+1:
            op+=con[tail][1];tail+=1
        left=con[:ci];right=con[tail:]
        if not left or not right:continue
        # Only identifiers with optional member names, or a single bounded decimal literal.
        if any(t[0] not in ("id","num") and t[1]!="." for t in left+right):continue
        lhs="".join(t[1] for t in left);rhs="".join(t[1] for t in right)
        lk,rk=kind(lhs),kind(rhs)
        if not lk or not rk:continue
        num=left if lk=="numeric literal" else right if rk=="numeric literal" else []
        if num and len(num)!=1:continue
        yield (" ".join(header),op,lk,lhs,rk,rhs,con,num)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ("extractor","inventory","samples","out"):
        p.add_argument("--"+k,type=Path,required=True)
    a=p.parse_args()
    spec=importlib.util.spec_from_file_location("extract_sites",a.extractor)
    analyzer=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(analyzer)
    data=[]
    files=analyzer.load_inventory(a.inventory)
    for f in files:
        raw,error=analyzer.safe_read(a.samples,f)
        if error:raise ValueError(error)
        enc,cls,start,width,view=analyzer.classify(raw,f["name"])
        if not view:continue
        def span(tokens):
            if not tokens:return "","",""
            i=start+width*tokens[0][2]
            j=start+width*(tokens[-1][2]+len(tokens[-1][1]))
            return i,j,hashlib.sha256(raw[i:j]).hexdigest()
        for block in analyzer.blocks(view,cls,Counter()):
            for tokens,_ in analyzer.statements(view,*block):
                for head,op,lk,lhs,rk,rhs,fragment,num in comparisons(tokens):
                    data.append([f["rid"],f["sha"],f["md5"],enc,fragment[0][3],*span(fragment),
                                 head,op,lk,lhs,rk,rhs,*span(num)])
    a.out.mkdir(parents=True,exist_ok=True)
    with (a.out/"sites.csv").open("w",encoding="utf-8",newline="") as f:
        w=csv.writer(f);w.writerow(COLS);w.writerows(data)
    summary={"files_checked":len(files),"positions":len(data),"files":len({r[1] for r in data}),
             "reports":len({r[0] for r in data}),"with_literal":sum(bool(r[-1]) for r in data),
             "literal_files":len({r[1] for r in data if r[-1]}),"literal_reports":len({r[0] for r in data if r[-1]})}
    (a.out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    print(json.dumps(summary))
if __name__=="__main__":main()
