"""Recompute both papers' summaries and replay their reference calculations offline."""
import argparse,csv,hashlib,json,subprocess,sys
from collections import Counter
from decimal import Decimal
from pathlib import Path
from tempfile import TemporaryDirectory

def read_csv(path):
    with path.open(encoding='utf-8',newline='') as f:
        return list(csv.DictReader(f))

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def counts(rows,key):
    return dict(sorted(Counter(r[key] for r in rows).items()))

def keyed(rows):
    pairs={r['site_id']:r for r in rows}
    if len(pairs)!=len(rows):raise ValueError('duplicate site identifiers')
    return pairs

def run(script,*args):
    subprocess.run([sys.executable,'-I',str(script),*map(str,args)],check=True,stdout=subprocess.DEVNULL)

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1]);p.add_argument('--out',type=Path)
    a=p.parse_args();r=a.root
    mf=r/'SHA256SUMS'
    if mf.exists():
        for line in mf.read_text().splitlines():
            exp,rel=line.split('  ',1)
            if hashlib.sha256((r/rel).read_bytes()).hexdigest()!=exp:raise ValueError('checksum mismatch: '+rel)
    pos=keyed(read_csv(r/'scalar/positions.csv'));base=keyed(read_csv(r/'scalar/benchmark.csv'));host=keyed(read_csv(r/'scalar/source-wine.csv'))
    if not pos.keys()==base.keys()==host.keys():raise ValueError('different site sets')
    for i,s in pos.items():
        if hashlib.sha256(s['expr'].encode('ascii')).hexdigest()!=s['span_sha256']:
            raise ValueError('source text differs: '+i)
    agrees=sum(base[i]['reference_status']=='ok' and base[i]['reference_type']==host[i]['src_subtype'].split('(')[0] and Decimal(base[i]['reference_value'])==Decimal(host[i]['src_value']) for i in pos)
    vb=read_csv(r/'scalar/vbSparkle.csv')
    if len({(v['site_id'],v['version'],v['mode']) for v in vb})!=len(vb):raise ValueError('duplicate comparison')
    od={}
    for v in vb:
        if v['site_id'] not in pos or v['expr']!=pos[v['site_id']]['expr']:raise ValueError('invalid comparison')
        od.setdefault(v['version']+'/'+v['mode'],Counter())[v['verdict'] or v['status']]+=1
    with TemporaryDirectory() as d:
        d=Path(d)
        run(r/'code/benchmark.py','--sites',r/'scalar/positions.csv','--legacy-zip',r/'code/legacy-observer.zip','--out',d/'ast.csv')
        if keyed(read_csv(d/'ast.csv'))!=base:raise ValueError('fresh AST baseline diverges')
        run(r/'code/site_audit.py','--sites',r/'scalar/named-sites.csv','--benchmark',d/'ast.csv','--model',r/'code/benchmark.py','--inventory',r/'origins/inventory.csv','--out',d/'sites')
        for i in ('summary.json','observations.sarif','pairs.csv'):
            if (d/'sites'/i).read_bytes()!=(r/'sites'/i).read_bytes():raise ValueError('static audit diverges: '+i)
        run(r/'code/phase.py','audit','--input',r/'phase/wine.stdout','--locators',r/'phase/locators.json','--init-projections','--out',d/'phase')
        for i in ('audit.json','phase.sarif'):
            if read(d/'phase'/i)!=read(r/'phase'/i):raise ValueError('phase audit diverges: '+i)
    src=list(pos.values());files=read_csv(r/'origins/files.csv');off=read_csv(r/'origins/matched-official-rows.csv')
    if {v['sha256'] for v in files}!={v['local_sha256'] for v in off}:raise ValueError('origin and sample inventory disagree')
    consumers=read_csv(r/'consumers/comparisons.csv');locale=read_csv(r/'locale/clauses.csv')
    report={'files_checked':len(files),'reports_checked':len({f['report_id'] for f in files}),'official_md5':sum(x['official_md5']==x['local_md5'] for x in off),'official_sha256':sum(x['official_sha256']==x['local_sha256'] for x in off),'sites':len(src),'unique_texts':len({s['expr'] for s in src}),'positive_files':len({s['sha256'] for s in src}),'by_report':counts(src,'report_id'),'kinds':counts(src,'kind'),'source_subtypes':counts(host.values(),'src_subtype'),'typed_ast_matches':agrees,'ir':counts(base.values(),'legacy_status'),'comparison':od,'original_consumer_equal_both':sum(v['wine_1_equal']==v['wine_2_equal']=='True' for v in consumers),'original_consumer_count':len(consumers),'clause_observations':len(locale),'sites_audit':read(r/'sites/summary.json'),'phase_audit':read(r/'phase/audit.json')['summary']}
    nodes=keyed(read_csv(r/'intermediate/nodes.csv'));nested=keyed(read_csv(r/'intermediate/source-wine.csv'))
    if nodes.keys()!=nested.keys():raise ValueError('missing nested source observation')
    report['nested_calls']={interval:{'n':len(group),'matched_value_long':sum(nested[k]['src_subtype']=='Long(3)' and nested[k]['src_value']==nodes[k]['unsigned_hex_value'] and nested[k]['wine_runs_consistent']=='True' for k in group)} for interval in sorted({v['interval'] for v in nodes.values()}) for group in [[k for k in nodes if nodes[k]['interval']==interval]]}
    bounds=read_csv(r/'bounds/sites.csv')
    report['array_name_observations']={'rows':len(bounds),'files':len({q['sha256'] for q in bounds}),'reports':len({q['report'] for q in bounds}),'equal_spelling':sum(q['defined_array']==q['lower_array']==q['upper_array'] for q in bounds),'equal_casefold':sum(q['defined_array'].casefold()==q['lower_array'].casefold()==q['upper_array'].casefold() for q in bounds)}
    with TemporaryDirectory() as dd:
        dd=Path(dd);run(r/'code/ablation.py','--audit',r/'phase/audit.json','--out',dd)
        for f in ('summary.csv','pairs.csv'):
            if read_csv(dd/f)!=read_csv(r/'ablation'/f):raise ValueError('field comparison diverges: '+f)
    report['conditional_assignment_states']=read_csv(r/'locale/paired-state/observations.csv')
    trace=[json.loads(line) for line in (r/'scalar/paired-records.jsonl').read_text().splitlines()]
    by_public={(v['site_id'],v['version'],v['mode']):v for v in vb}
    if len(trace)!=len(by_public):raise ValueError('missing paired logs')
    for t in trace:
        expected=by_public[t['site_id'],t['version'],t['mode']]
        runs=t['wine_tsv_fields_runs']
        if t['status']!=expected['status'] or (t['verdict'] or '')!=expected['verdict']:raise ValueError('disagreement with tool records')
        if runs and (len(runs)!=2 or runs[0]!=runs[1]):raise ValueError('repeat disagreement')
        if expected['numeric_equal_vbs'] and (not runs or runs[0][-2]!=expected['numeric_equal_vbs']):raise ValueError('host equality and published table disagree')
    full=read_csv(r/'consumers/all/comparisons.csv')
    folded=Counter()
    for x in full:
        for ver in x['versions'].split(';'):
            v=by_public[x['site_id'],ver,'assign']
            if v['tool_rhs']!=x['numeric_tool_rhs'] or v['status']!='constant_output':raise ValueError('different source/tool operand for consumer check')
            folded[ver,'tested']+=1
            folded[ver,'equal']+=int(x['wine_1_equal']==x['wine_2_equal']=='True')
    report['immediate_consumers']={v:{k:folded[v,k] for k in ('tested','equal')} for v,k in folded}
    txt=json.dumps(report,ensure_ascii=False,indent=2,sort_keys=True)+'\n'
    if a.out:a.out.write_text(txt,encoding='utf-8')
    else:print(txt,end='')
if __name__=='__main__':main()
