"""Measure text-coordinate invariance for exact regions under candidate encodings."""

from collections import Counter
import argparse
import hashlib
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from coordinate_audit import LINE_BREAK, code_units, collect


ENCODINGS = ("utf-8", "cp1251", "cp1252", "latin-1")


def text_coordinates(prefix):
    line = 1
    start = 0
    for sep in LINE_BREAK.finditer(prefix):
        line += 1
        start = sep.end()
    return line, code_units(prefix[start:]) + 1


def decodable(raw):
    for encoding in ENCODINGS:
        try:
            decoded = raw.decode(encoding)
        except UnicodeError:
            continue
        if decoded.encode(encoding) == raw:
            yield encoding


def candidates_for(region, raw, encodings):
    published = region["region"]
    start = published["byteOffset"]
    end = start + published["byteLength"]
    digest = hashlib.sha256(raw[start:end]).hexdigest()
    if digest != region["span_sha256"]:
        raise ValueError("region digest no longer matches the source")
    interpretations = {}
    for encoding in encodings:
        try:
            begin = raw[:start].decode(encoding)
            finish = raw[:end].decode(encoding)
        except UnicodeError:
            continue
        interpretations[encoding] = {
            "text_begin":text_coordinates(begin), "text_end":text_coordinates(finish),
            "char_offset":code_units(begin), "char_length":code_units(finish)-code_units(begin),
        }
    relative = {(*x["text_begin"], *x["text_end"]) for x in interpretations.values()}
    absolute = {(x["char_offset"],x["char_length"]) for x in interpretations.values()}
    return {"source":region["file_sha256"],"bulletin":region["bulletin"],
            "byte_span":[start,end],"span_sha256":digest,"role":region["role"],
            "alternatives":interpretations,"relative_agreement":len(relative)==1,"absolute_agreement":len(absolute)==1}


def run(root,samples):
    _, originals, regions = collect(root, samples)
    opaque = {}
    evidence = []
    public = []
    for region in regions:
        if region["encoding"] is not None:
            continue
        digest = region["file_sha256"]
        if digest not in opaque:
            raw = originals[digest][0]
            opaque[digest] = raw, tuple(decodable(raw))
        raw, encodings = opaque[digest]
        interpreted = candidates_for(region,raw,encodings)
        evidence.append(interpreted)
        if region["public_coordinate"]:
            public.append(interpreted)
    signature = Counter(len(x["alternatives"]) for x in evidence)
    return {"candidate_encodings":ENCODINGS,"files":len(opaque),"positions":len(evidence),
            "candidates_by_position":dict(sorted(signature.items())),
            "agreed_line_column":sum(x["relative_agreement"] for x in evidence),
            "agreed_character_offset":sum(x["absolute_agreement"] for x in evidence),
            "observations":public}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--samples",type=Path,required=True)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    a.out.write_text(json.dumps(run(a.root,a.samples),indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
