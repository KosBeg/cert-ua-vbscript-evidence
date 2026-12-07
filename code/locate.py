"""Translate verified statement spans and the published study inventory into source locators."""
import argparse
import csv
import hashlib
from pathlib import Path
import re

def read(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("flow-sites", "inventory", "samples", "out"):
        parser.add_argument("--"+name, type=Path, required=True)
    args = parser.parse_args()
    inventory = {v["md5"]: v for v in read(args.inventory) if v["cert_ua_article_id"] == "6318634"}
    rows = [v for v in read(args.flow_sites) if v["md5"] in inventory]
    fields = ["site_id","report_id","sha256","md5","line","start","end","span_sha256","expr"]
    output = []
    for md5, info in inventory.items():
        root=args.samples.resolve()
        local=(root/info["local_filename"])
        if local.is_symlink() or local.resolve().parent != root:
            raise ValueError("File outside study inventory")
        data=local.read_bytes()
        if hashlib.sha256(data).hexdigest() != info["sha256"]:
            raise ValueError("File identity mismatch")
        for v in rows:
            if v["md5"] != md5:
                continue
            source=data[int(v["start"]):int(v["end"])]
            if hashlib.sha256(source).hexdigest()!=v["span_sha256"] or source.decode("ascii")!=v["text"]:
                raise ValueError("Statement span mismatch")
            output.append(dict(v, sha256=info["sha256"],expr=v["text"]))
        anchor=info["target_fragments_line_1based_bytes_0based_end_exclusive"]
        match = re.search(r"Спільний блок[^|]*\| L(\d+)[^\[]*\[(\d+),(\d+)\)", anchor)
        if not match:
            # Variant files may document the shared block without the same editorial label.
            match = re.search(r"L(\d+)[–-]L?\d+\s*\[(\d+),(\d+)\)",anchor)
        if match:
            line,lo,hi=map(int,match.groups())
            if hi-lo!=177: raise ValueError("Shared block length mismatch")
            output.append(dict(site_id=md5[:12]+":block",report_id="6318634",md5=md5,sha256=info["sha256"],line=line,start=lo,end=hi,span_sha256=hashlib.sha256(data[lo:hi]).hexdigest(),expr=""))
    with args.out.open("w",encoding="utf-8",newline="") as stream:
        w=csv.DictWriter(stream,fieldnames=fields,extrasaction="ignore",lineterminator="\n");w.writeheader();w.writerows(output)
if __name__=="__main__": main()
