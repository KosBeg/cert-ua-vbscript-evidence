"""Count actual repeated predicate bytes at different source positions."""

import argparse
from collections import Counter, defaultdict
import csv
import hashlib
import json
from math import comb
from pathlib import Path
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent))
from coordinate_audit import SCANNER_PATH, scanner_from


def conditions(path):
    points=defaultdict(list)
    with path.open(encoding="utf-8",newline="") as inp:
        for row in csv.DictReader(inp):
            points[row["sha256"]].append(row)
    return points


def statement_kind(ts):
    first=ts[0][1].casefold()
    if first in ("if","elseif","for","next","do","loop","while","exit","end"):
        return "control"
    if first=="set" or (len(ts)>1 and ts[1][1]=="="):
        return "assignment"
    if first=="on" and len(ts)>1 and ts[1][1].casefold()=="error":
        return "error_mode"
    if first=="call" or any(token[1]=="." for token in ts):
        return "call_or_member"
    return "other"


def record_locations(scanner,source,raw,requested):
    _,fmt,base,width,text=scanner.classify(raw,source["name"])
    locations={}
    if text is None:
        raise ValueError("known predicate does not decode as script text")
    for block in scanner.blocks(text,fmt,Counter()):
        previous=None
        for ts,_ in scanner.statements(text,*block):
            start=base+width*ts[0][2]
            end=base+width*(ts[-1][2]+len(ts[-1][1]))
            for row in requested:
                a,b=int(row["byte_from"]),int(row["byte_to"])
                if not start<=a<b<=end:
                    continue
                digest=hashlib.sha256(raw[a:b]).hexdigest()
                if digest!=row["span_sha256"] or (a,b) in locations:
                    raise ValueError("ambiguous source predicate or changed byte digest")
                locations[a,b]={"file":source["sha"],"report":source["rid"],"byte_span":[a,b],
                                "fragment_sha256":digest,"line":int(row["line"]),
                                "previous_statement":previous, "lhs_kind":row["lhs_kind"],
                                "rhs_kind":row["rhs_kind"],"comparison":row["comparator"]}
            previous={"kind":statement_kind(ts),"span_sha256":hashlib.sha256(raw[start:end]).hexdigest()}
    if len(locations)!=len(requested):
        raise ValueError("could not locate every known predicate in its actual statement")
    return locations.values()


def verify_variant_regions(root,scanner,samples,inventory):
    published=json.loads((root/"origins/variant-difference.json").read_text())
    variants={r["sha"]:r for r in inventory if r["sha"] in published["file_sha256"]}
    reads={}
    for sha,source in variants.items():
        raw,refusal=scanner.safe_read(samples,source)
        if refusal:
            raise ValueError("unverified file version")
        reads[sha]=raw
    first,second=(reads[sha] for sha in published["file_sha256"])
    if len(first)!=len(second) or len(first)!=published["bytes_each"]:
        raise ValueError("history does not match the two file sizes")
    difference={i for i,(a,b) in enumerate(zip(first,second)) if a!=b}
    reported={i for r in published["regions"] for i in range(r["start"],r["end"])}
    if difference!=reported:
        raise ValueError("historical differing file offsets have changed")
    categories={}
    for sha,source in variants.items():
        _,fmt,base,width,text=scanner.classify(reads[sha],source["name"])
        classes=Counter()
        for block in scanner.blocks(text,fmt,Counter()):
            for tokens,_ in scanner.statements(text,*block):
                for kind,value,start,_ in tokens:
                    interval=range(base+width*start,base+width*(start+len(value)))
                    changes=len(difference.intersection(interval))
                    if changes:
                        classes[kind]+=changes
        if sum(classes.values())!=len(difference):
            raise ValueError("a differing byte has no unique lexical category")
        categories[sha]=dict(classes)
    return {"different_bytes":len(difference),"categories":categories}


def analyze(root,samples):
    scanner=scanner_from(root/SCANNER_PATH)
    anchors=conditions(root/"conditions/sites.csv")
    records=[]
    inventory=scanner.load_inventory(root/"origins/inventory.csv")
    for source in inventory:
        requested=anchors.get(source["sha"])
        if not requested:
            continue
        raw,refusal=scanner.safe_read(samples,source)
        if refusal:
            raise ValueError("unverified source " + refusal)
        records.extend(record_locations(scanner,source,raw,requested))
    if len(records)!=sum(map(len,anchors.values())):
        raise ValueError("predicate records and source inventory differ")
    groups=defaultdict(list)
    for row in records:
        groups[row["file"],row["fragment_sha256"]].append(row)
    repeated=[]
    for (file,digest),items in groups.items():
        if len(items)>1:
            earlier=[x["previous_statement"] for x in items if x["previous_statement"]]
            repeated.append({"file":file,"fragment_sha256":digest,"source_lines":[x["line"] for x in items],
                             "distinct_previous_statements":len({x["span_sha256"] for x in earlier}),
                             "previous_statement_kinds":dict(Counter(x["kind"] for x in earlier)),
                             "cross_region_pairs":comb(len(items),2)})
    return {"positions":len(records),"predicate_files":len(anchors),
            "distinct_fragment_digests":len({x["fragment_sha256"] for x in records}),
            "equal_byte_content_with_distinct_locator_pairs":sum(v["cross_region_pairs"] for v in repeated),
            "file_variant_differences":verify_variant_regions(root,scanner,samples,inventory),
            "repeated_predicate_groups":repeated,"exact_locations":records}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--samples",type=Path,required=True)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    a.out.write_text(json.dumps(analyze(a.root,a.samples),indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
