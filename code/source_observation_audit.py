"""Summarize source conversions, historical refusals and decimal display equality."""

import argparse
from collections import Counter
import csv
import json
from pathlib import Path
import re
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent))
from vbs_differential import parse_wine


def read_csv(path):
    with path.open(encoding="utf-8",newline="") as f:
        return list(csv.DictReader(f))


def conversion_classes(root):
    mapping=read_csv(root/"native/supplementary-map/intermediate.csv")
    _, observations=parse_wine((root/"native/run-2/intermediate.txt").read_bytes())
    classes=Counter()
    for row in mapping:
        match=re.fullmatch(r'CLng\("&H([0-9a-f]+)"\)',row["expression"],re.I)
        if match is None:
            raise ValueError("unexpected observed conversion")
        original=int(match[1],16)
        value=observations[row["query"]]
        actual=value["src"]
        if value["src_err"]!="0" or actual["typename"]!="Long" or int(actual["cstr"])!=original:
            raise ValueError("recorded conversion differs from the literal's expected positive Long")
        group="at most 0x7fff" if original<0x8000 else "0x8000 to 0xffff" if original<=0xffff else "above 0xffff"
        classes[group]+=1
    return dict(classes)


def historical_reasons(root):
    labels={row["site_id"]:row for row in read_csv(root/"scalar/positions.csv")}
    groups=Counter()
    for row in read_csv(root/"scalar/benchmark.csv"):
        if row["legacy_status"]=="ok":
            groups["accepted"]+=1
            continue
        note=row["reason"]
        starting=labels[row["site_id"]]
        if starting["kind"]=="increment_known":
            group="conditional expression outside legacy profile"
        elif "unsupported expression" in note:
            group="unsupported expression in legacy syntax"
        elif "unsupported hexadecimal sign extension" in note:
            group="legacy guard for hexadecimal text conversion"
        else:
            raise ValueError("unclassified historical refusal")
        groups[group]+=1
    return dict(groups)


def display_differences(root):
    mapping=json.loads((root/"native/query-map.json").read_text())
    sites={r["site_id"]:r for r in read_csv(root/"scalar/positions.csv")}
    observed={}
    for file in sorted((root/"native/run-2").glob("neutral-*.txt")):
        _,obs=parse_wine(file.read_bytes())
        if observed.keys() & obs.keys():
            raise ValueError("duplicate native measurement")
        observed.update(obs)
    if observed.keys()!=mapping.keys():
        raise ValueError("incomplete set of native scalar observations")
    groups=Counter()
    for key,m in mapping.items():
        reading=observed[key]
        if m["tool_rhs"] is None:
            continue
        if reading["src_err"]!="0" or reading["rhs_err"]!="0":
            raise ValueError("unexpected error in measured scalar pair")
        role=sites[m["site_id"]]["kind"]
        equal_source=reading["eq"]=="True"
        same_display=reading["src"]["cstr"]==reading["rhs"]["cstr"]
        groups[role,equal_source,same_display]+=1
    return [{"role":r,"host_operator_equal":h,"same_display":d,"pairs":n} for (r,h,d),n in sorted(groups.items())]


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    data={"native_text_to_long":conversion_classes(a.root),"legacy_observer":historical_reasons(a.root),
          "native_numeric_operator_vs_decimal_display":display_differences(a.root)}
    a.out.write_text(json.dumps(data,indent=2)+"\n",encoding="utf-8")


if __name__=="__main__":
    main()
