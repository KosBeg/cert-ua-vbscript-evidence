"""Check whether supported numeric observations can refer to one recorded cut."""

from dataclasses import asdict, dataclass
from decimal import Decimal
import argparse
import csv
import hashlib
import json
from pathlib import Path
import re


@dataclass(frozen=True)
class Point:
    bulletin: str
    file_sha256: str
    start: int
    end: int
    visit: int
    side: str


@dataclass(frozen=True)
class Binding:
    name: str
    subtype: str
    value: str


@dataclass(frozen=True)
class Claim:
    key: str
    point: Point
    semantic_profile: str
    mode: str
    assumptions: tuple[str, ...]
    inputs: tuple[Binding, ...]
    values: tuple[Binding, ...]
    producer: str
    log_sha256: str
    supported: bool = True


def normalized(rows):
    values={}
    for bind in rows:
        if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*",bind.name):
            raise ValueError("outside ASCII identifier profile")
        n=bind.name.casefold()
        v=Decimal(bind.value)
        if not v.is_finite() or bind.subtype not in ("Integer","Long","Double"):
            raise ValueError("outside numeric observation profile")
        if bind.subtype!="Double":
            limit=32768 if bind.subtype=="Integer" else 2**31
            if v != v.to_integral_value() or not -limit <= v < limit:
                raise ValueError("inconsistent signed integral observation")
        new=(bind.subtype, v)
        if n in values and values[n]!=new:
            raise ValueError("conflicting spellings of the same VBScript name")
        values[n]=new
    return values


def decimal_text(value):
    if value == 0:
        return "0"
    text = format(value, "f")
    return text.rstrip("0").rstrip(".") if "." in text else text


def state_key(row):
    p=row.point
    if not re.fullmatch(r"[0-9a-f]{64}",p.file_sha256) or p.start<0 or p.end<=p.start or p.visit<0:
        raise ValueError("invalid source cut")
    ordered_inputs=sorted((k,t,decimal_text(v)) for k,(t,v) in normalized(row.inputs).items())
    fields=[asdict(p),row.semantic_profile,row.mode,sorted(set(row.assumptions)),ordered_inputs]
    return hashlib.sha256(json.dumps(fields,sort_keys=True,separators=(",",":")).encode()).hexdigest()


def compare(a,b):
    same_native_location_and_input=a.point==b.point and normalized(a.inputs)==normalized(b.inputs)
    if not (a.supported and b.supported):
        return same_native_location_and_input,"unsupported result",[]
    if state_key(a)!=state_key(b):
        return same_native_location_and_input,"different cut or premises",[]
    va,vb=normalized(a.values),normalized(b.values)
    names=[n for n in sorted(va.keys() & vb.keys()) if va[n]!=vb[n]]
    if names:
        return same_native_location_and_input,"conflicting observed output",names
    if not (va and vb):
        return same_native_location_and_input,"empty projection",[]
    return same_native_location_and_input,"compatible",[]


def read_timer(path):
    lines=path.read_bytes().decode("ascii").splitlines()
    if not lines[0].startswith("ENV\t"):
        raise ValueError("missing engine declaration")
    table={}
    for line in lines[1:]:
        case,k,value,typ,entered=line.split("\t")
        table[(int(case),int(k))]=Binding("waited",{"2":"Integer","3":"Long","5":"Double"}[typ],value)
    return table,hashlib.sha256(path.read_bytes()).hexdigest()


def export_sarif(claims, *, legacy_order=False):
    artifacts=sorted({c.point.file_sha256 for c in claims})
    version = (Path(__file__).resolve().parents[1] / "SARIF_EXPORTER_VERSION").read_text().strip()
    doc={"version":"2.1.0",
         "$schema":"https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json",
         "runs":[{"tool":{"driver":{"name":"Typed observation audit","version":version,
                  "informationUri":"https://github.com/KosBeg/cert-ua-vbscript-evidence",
                  "rules":[{"id":"typed-observation","shortDescription":{"text":"Typed local state observation"}}]}},
                  "artifacts":[{"location":{"uri":"urn:sha256:"+x},"hashes":{"sha-256":x}} for x in artifacts],
                  "results":[]}]}
    def state(vals):
        return {k:{"text":t+" "+decimal_text(v)} for k,(t,v) in normalized(vals).items()}
    for c in claims:
        p=c.point
        loc={"physicalLocation":{"artifactLocation":{"index":artifacts.index(p.file_sha256)},
                                  "region":{"byteOffset":p.start,"byteLength":p.end-p.start}}}
        entry_order = p.visit * 2
        observation_order = entry_order + 1
        if not legacy_order and p.visit and p.side == "after":
            observation_order += 1
        flows=[{"location":loc,"state":state(c.inputs),"executionOrder":entry_order},
               {"location":loc,"state":state(c.values),"executionOrder":observation_order}]
        doc["runs"][0]["results"].append(
            {"ruleId":"typed-observation","ruleIndex":0,"level":"note","kind":"informational","message":{"text":c.producer},
             "locations":[loc],"codeFlows":[{"threadFlows":[{"locations":flows}]}],
             "properties":{"entry":c.key,"bulletin":p.bulletin,"mode":c.mode,"pointSide":p.side,
                           "profile":c.semantic_profile,"assumptions":list(c.assumptions),
                           "producerLogSha256":c.log_sha256,"cutSha256":state_key(c)}})
    return doc


def sarif_full_key(results, left, right):
    def get_result(key):
        result=results[key]
        loc=result["codeFlows"][0]["threadFlows"][0]["locations"]
        return loc[0],loc[1]
    pre1,post1=get_result(left)
    pre2,post2=get_result(right)
    common=set(post1["state"]) & set(post2["state"])
    conflict=any(post1["state"][k]!=post2["state"][k] for k in common)
    return pre1==pre2 and post1["location"]==post2["location"] and post1["executionOrder"]==post2["executionOrder"] and not conflict


def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ("sources","timer","phase","initializations","out"):
        p.add_argument("--"+name,type=Path,required=True)
    a=p.parse_args()
    origins=json.loads(a.sources.read_text(encoding="utf-8"))
    phase=json.loads(a.phase.read_text(encoding="utf-8"))
    timer,timer_hash=read_timer(a.timer)
    sheet=list(csv.DictReader(a.initializations.open(encoding="utf-8",newline="")))
    states={(v["version_setting"],int(v["step"])):Binding("waited",v["typename"],v["value"]) for v in sheet}
    sha_init=hashlib.sha256(a.initializations.read_bytes()).hexdigest()
    mode="isolated scalar re-evaluation"
    profile="typed observations under recorded VBScript host"
    common=("external loop predicate permits the evaluated first step",)
    all_claims=[]
    pairs=[]
    for f in origins:
        sha=f["sha256"]
        point=f["points"]["step_waited"]
        cut=Point(f["report"],sha,point["start"],point["end"],1,"after")
        var0=(timer[0,0],)
        if normalized(var0)!=normalized((timer[1,0],)):
            raise ValueError("first update inputs are not the same")
        orig=Claim(sha[:12]+":source-step",cut,profile,mode,common,var0,(timer[0,1],),"original RHS",timer_hash)
        alt=Claim(sha[:12]+":transformed-step",cut,profile,mode,common,var0,(timer[1,1],),"vbSparkle 1.2.1.1",timer_hash)
        all_claims.extend((orig,alt))
        pairs.append(("same input, different computed value",orig,alt))
        init=f["points"]["init_waited"]
        q=Point(f["report"],sha,init["start"],init["end"],0,"after")
        a0=Claim(sha[:12]+":source-init",q,profile,mode,(),(),(states["source",1],),"original initializer",sha_init)
        a1=Claim(sha[:12]+":tool-init",q,profile,mode,(),(),(states["1.2.1.1/ukrainian",1],),
                 "vbSparkle 1.2.1.1 uk_UA",sha_init)
        all_claims.extend((a0,a1))
        pairs.append(("same numeric value, different subtype",a0,a1))

        # The initializers were measured in the same phase and source origin, as separate named projections.
        projs=[x for x in phase["join_projections"] if x["sha256"]==sha]
        positive=[]
        for pr in projs:
            cut=Point(f["report"],sha,pr["byte_offset"],pr["byte_offset"]+pr["byte_length"],0,"after")
            value=Binding(pr["name"],pr["projected"]["typename"],pr["projected"]["value"])
            positive.append(Claim(sha[:12]+":"+pr["name"],cut,profile,mode,tuple(pr["assumptions"]),(),(value,),
                                  "initial-state projection",hashlib.sha256(a.phase.read_bytes()).hexdigest()))
        if len(positive)!=2:
            raise ValueError("missing positive initial projections")
        all_claims.extend(positive)
        pairs.append(("complementary actual projections",*positive))
    sarif=export_sarif(all_claims)
    lookup={r["properties"]["entry"]:r for r in sarif["runs"][0]["results"]}
    result=[]
    for group,left,right in pairs:
        same,status,names=compare(left,right)
        result.append({"category":group,"left":left.key,"right":right.key,"native_pre_state_equal":same,
                       "native_input_output_compatible":sarif_full_key(lookup,left.key,right.key),
                       "verdict":status,"different_names":names})
    a.out.mkdir(parents=True,exist_ok=True)
    (a.out/"claims.sarif").write_text(json.dumps(sarif,indent=2)+"\n")
    (a.out/"pairs.json").write_text(json.dumps(result,indent=2)+"\n")
    (a.out/"claims.json").write_text(json.dumps([{**asdict(x),"cut_sha256":state_key(x)} for x in all_claims],indent=2)+"\n")
    for group in sorted({r["category"] for r in result}):
        rows=[r for r in result if r["category"]==group]
        print(group,len(rows),sum(r["native_pre_state_equal"] for r in rows),rows[0]["verdict"])

if __name__=="__main__":main()
