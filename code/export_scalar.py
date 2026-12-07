"""Export scalar records in digest order, retaining positions for independent named observations."""
import argparse, csv, hashlib
from pathlib import Path

def load(path):
    with path.open(encoding='utf-8', newline='') as stream:
        return list(csv.DictReader(stream))

def save(path, rows, fields=None):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('w',encoding='utf-8',newline='') as stream:
        writer=csv.DictWriter(stream,fieldnames=fields or list(rows[0]),extrasaction='ignore',lineterminator='\n')
        writer.writeheader();writer.writerows(rows)

def public_id(s):
    if s['kind'] in ('assign_rhs','increment_known'):
        return s['site_id']
    fingerprint='|'.join(s[key] for key in ('report_id','sha256','start','end','span_sha256'))
    return 's-'+hashlib.sha256(fingerprint.encode('ascii')).hexdigest()[:32]

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ('sites','benchmark','results','source','out'):
        p.add_argument('--'+k,required=True,type=Path)
    a=p.parse_args();sites=load(a.sites); lookup={s['site_id']: public_id(s) for s in sites}
    if len(lookup)!=len(sites) or len(set(lookup.values()))!=len(lookup): raise ValueError('duplicate site')
    srows=sorted((dict(s,site_id=lookup[s['site_id']]) for s in sites),key=lambda s:s['site_id'])
    save(a.out/'positions.csv',srows,['site_id','report_id','sha256','kind','label','expr','span_sha256'])
    names=[s for s in srows if s['kind'] in ('assign_rhs','increment_known')]
    save(a.out/'named-sites.csv',names)
    replay=[dict(s,kind='conditional' if s['kind']=='increment_known' else 'numeric') for s in srows]
    save(a.out/'wine-input.csv',replay,['site_id','kind','expr'])
    for inp,name in ((a.benchmark,'benchmark.csv'),(a.results,'vbSparkle.csv'),(a.source,'source-wine.csv')):
        vals=[dict(r,site_id=lookup[r['site_id']]) for r in load(inp)]
        vals.sort(key=lambda r:(r['site_id'],r.get('version',''),r.get('mode','')))
        save(a.out/name,vals)
if __name__=='__main__':main()
