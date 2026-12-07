"""Pair verbatim scalar tool output with each run's original Wine output record; remove run-local ordering."""
import argparse,csv,hashlib,json
from pathlib import Path

def rows(p):
    with p.open(newline='',encoding='utf-8') as f:return list(csv.DictReader(f))
def main():
    a=argparse.ArgumentParser(description=__doc__)
    for k in ['run','public-sites','original-sites','out']:a.add_argument('--'+k,required=True,type=Path)
    x=a.parse_args()
    pub={k['site_id']:k for k in rows(x.public_sites)};real={s['site_id']:s for s in rows(x.original_sites)}
    mapping={}
    for key,s in real.items():
        fingerprint='|'.join(s[k] for k in ('report_id','sha256','start','end','span_sha256'))
        pid=key if s['kind'] in ('assign_rhs','increment_known') else 's-'+hashlib.sha256(fingerprint.encode('ascii')).hexdigest()[:32]
        if pub[pid]['expr']!=s['expr']: raise ValueError(key)
        mapping[key]=pid
    replies=[]
    for k in (1,2):
        log={}
        for file in sorted((x.run/'raw').glob(f'wine_run{k}_*.stdout')):
            for line in file.read_text().splitlines():
                parts=line.split('\t')
                if len(parts)>2 and parts[0]=='R':log[parts[1]]=parts[2:]
        if not log: raise ValueError('missing run')
        replies.append(log)
    out=[]
    for obs in json.loads((x.run/'results.json').read_text())['records']:
        d={k:obs.get(k) for k in ('version','mode','text_sent','text_sent_sha256','tool_output_verbatim','tool_rhs','tool_exception','tool_syntax_errors','status','verdict')}
        d['site_id']=mapping[obs['site_id']]
        probe=obs.get('probe');d['wine_tsv_fields_runs']=[o[probe] for o in replies] if probe else []
        out.append(d)
    out.sort(key=lambda r:(r['site_id'],r['version'],r['mode']))
    x.out.write_text(''.join(json.dumps(o,sort_keys=True)+'\n' for o in out),encoding='utf-8')
if __name__=='__main__':main()
