"""Test location preservation under a declared family of possible text decodings."""

import argparse
from collections import Counter
from copy import deepcopy
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from coordinate_audit import collect
from encoding_sensitivity import ENCODINGS, candidates_for, decodable
from sdk_region_audit import make_requests, read_json, sarif_regions


def from_authentic_bytes(root, samples):
    _, originals, emitted = collect(root, samples)
    folder = root/'coordinate-audit'
    history = read_json(folder/'historical-geometry.json')
    canonical = folder/'historical-byte-regions-verified.sarif'
    expected = {(r['file_sha256'], r['region']['byteOffset'], r['region']['byteLength']): r for r in emitted}
    baseline = [v for v in make_requests(root) if v['group']=='corrected']
    selected = []
    requests = []
    for original, old, inventory in zip(sarif_regions(canonical),history,baseline,strict=True):
        source_hash, region = original
        row = expected[source_hash, region['byteOffset'], region['byteLength']]
        if old['span_sha256']!=row['span_sha256']:
            raise ValueError('a historical region no longer resolves to the same source bytes')
        if row['encoding'] is not None:
            continue
        raw = originals[source_hash][0]
        if b'\0' in raw or raw.startswith((b'\xef\xbb\xbf',b'\xff\xfe',b'\xfe\xff')):
            raise ValueError('byte-only region is outside the BOM-less ASCII-compatible study')
        candidates = candidates_for(row, raw, tuple(decodable(raw)))
        alternatives = candidates['alternatives']
        if not alternatives or not candidates['relative_agreement']:
            raise ValueError('line-column claims differ among the tested source decodings')
        line, col = next(iter(alternatives.values()))['text_begin']
        end_line, end_col = next(iter(alternatives.values()))['text_end']
        common = {**region, 'startLine':line,'startColumn':col,'endLine':end_line,'endColumn':end_col}
        region_no = len(selected)
        selected.append({'region': common, 'scope': region_no, 'file': source_hash,
                         'span_sha256': row['span_sha256'], 'candidate_offsets': alternatives})
        for codec in alternatives:
            requests.append({**inventory,'id':len(requests),'group':'relative-repair',
                             'codec':codec,'preambleBytes':0,'region':common})
    return selected, requests


def diagnostic(selected, requests, sdk):
    if sdk['sdkVersion']!='5.8.0+33e5e287d4136acf2b1358c6cee0671126d61e6c' or sdk['sdkSha256']!='30575bb72af54b22dc72d9964a3954648fd11ba0bce268c7f512d47bedfbe025':
        raise ValueError('SDK report does not come from the pinned release')
    for source, result in zip(requests,sdk['cases'],strict=True):
        target = source['region']
        if source['id']!=result['id'] or source['group']!=result['group'] or not result['byteDigestMatches']:
            raise ValueError('SDK output does not refer to the expected region')
        if [result['textByteStart'],result['textByteEnd']]!=[target['byteOffset'],target['byteOffset']+target['byteLength']]:
            raise ValueError('the SDK did not resolve the same byte range')
        if result['textAndByteAgree'] is not True:
            raise ValueError('SDK region agreement flag differed from the coordinates')
    return {'unknown_encoding_sites':len(selected), 'strict_candidate_round_trips':len(requests),
            'candidates_per_site':dict(sorted(Counter(len(x['candidate_offsets']) for x in selected).items())),
            'sites_with_stable_absolute_offsets':sum(len({(z['char_offset'],z['char_length']) for z in x['candidate_offsets'].values()})==1 for x in selected),
            'selectable_charsets':list(ENCODINGS), 'successfully_resolved':len(requests)}


def output_document(root, selected):
    by_region = {(x['file'], x['region']['byteOffset'], x['region']['byteLength']): x for x in selected}
    output = deepcopy(read_json(root/'coordinate-audit/historical-byte-regions-verified.sarif'))
    used = 0
    for run in output['runs']:
        run['columnKind'] = 'utf16CodeUnits'
        run['newlineSequences'] = ['\r\n','\n']
        for result in run['results']:
            for loc in result['locations']:
                physical = loc['physicalLocation']
                sha = run['artifacts'][physical['artifactLocation']['index']]['hashes']['sha-256']
                r = physical['region']
                item = by_region.get((sha,r['byteOffset'],r['byteLength']))
                if item is not None:
                    physical['region']=item['region']
                    result.setdefault('properties',{})['auditedDecodings']=list(item['candidate_offsets'])
                    used+=1
    if used!=len(selected):
        raise ValueError('conditional export did not update every analyzed region')
    return output


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root', required=True,type=Path)
    p.add_argument('--samples',type=Path)
    p.add_argument('--out',required=True,type=Path)
    p.add_argument('--measurements',type=Path)
    a=p.parse_args()
    a.out.mkdir(parents=True,exist_ok=True)
    if a.samples is not None:
        selected, requests = from_authentic_bytes(a.root,a.samples)
        payload = {'conditional.sarif':output_document(a.root,selected),'sites.json':selected,'requests.json':requests}
        for name, value in payload.items():
            (a.out/name).write_text(json.dumps(value,indent=2)+'\n',encoding='utf-8')
    if a.measurements is not None:
        selected, requests = (read_json(a.out/n) for n in ('sites.json','requests.json'))
        report=diagnostic(selected, requests,read_json(a.measurements))
        (a.out/'summary.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8')


if __name__=='__main__':
    main()
