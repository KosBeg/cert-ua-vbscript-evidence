"""Measure collisions of evidence descriptors on authentic named formal observations."""
import argparse
import csv
from collections import Counter
from decimal import Decimal
import hashlib
from itertools import combinations
import json
from pathlib import Path

def rows(p):
    with p.open(encoding='utf-8', newline='') as stream:
        return list(csv.DictReader(stream))

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def same_context(a,b):
    return all(a[k]==b[k] for k in ('report','sha','start','end','line','model','mode','assumptions'))

def compatible(a,b):
    if a['status']!='ok' or b['status']!='ok' or not same_context(a,b):
        return False
    if a['name'].casefold()!=b['name'].casefold():
        return True
    return (a['type'], Decimal(a['value'])) == (b['type'], Decimal(b['value']))

def sarif(claims):
    artifacts = []
    indexes = {}
    results = []
    version = (Path(__file__).resolve().parents[1] / "SARIF_EXPORTER_VERSION").read_text().strip()
    for c in claims:
        sha=c['sha']
        if sha not in indexes:
            indexes[sha] = len(artifacts)
            artifacts.append({'location':{'uri':'urn:sha256:'+sha}, 'hashes':{'sha-256':sha}, 'description':{'text':c['filename']}})
        loc = {'physicalLocation': {'artifactLocation': {'index':indexes[sha]},
               'region': {'byteOffset':c['start'], 'byteLength':c['end']-c['start']}}}
        st={c['name']:{'text':c['type']+' '+c['value']}}
        for name, value in c['assumptions']:
            st['input.'+name]={'text':value}
        thread={'locations':[{'location':loc,'executionOrder':1,'state':st}]}
        results.append({'ruleId':'scalar-observation','level':'note','message':{'text':'Local modeled value of '+c['name']},'locations':[loc],
            'codeFlows':[{'message':{'text':'Isolated local evaluation; program reachability not measured'},'threadFlows':[thread]}],
            'properties':{'report':c['report'],'sourceLine':c['line'],'semanticModelId':c['model'],
                          'mode':c['mode'],'status':c['status'],'inputAssumptions':dict(c['assumptions'])}})
    return {'version':'2.1.0','$schema':'https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json',
            'runs':[{'tool':{'driver':{'name':'Scalar observation audit','version':version,
                    'informationUri':'https://github.com/KosBeg/cert-ua-vbscript-evidence',
                    'rules':[{'id':'scalar-observation','shortDescription':{'text':'Typed local scalar observation'}}]}},
                     'artifacts':artifacts,'results':results}]}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    for k in ('sites','benchmark','model','inventory','out'):
        parser.add_argument('--'+k,type=Path,required=True)
    a=parser.parse_args()
    by_id={x['site_id']:x for x in rows(a.benchmark)}
    origins={x['sha256']:x for x in rows(a.inventory)}
    model='typed-ast-sha256:'+digest(a.model)
    claims=[]
    for s in rows(a.sites):
        if s['kind'] not in ('assign_rhs','increment_known') or not s['label']: continue
        r=by_id[s['site_id']]; origin=origins[s['sha256']]
        if s['report_id']!=origin['cert_ua_article_id'] or s['md5']!=origin['md5']: raise ValueError('provenance mismatch')
        assumptions=()
        if r['scope']=='initial_waited_zero':
            if s['report_id']!='6318634' or s['kind']!='increment_known' or s['expr'].lower().strip()!='waited + 0.5': raise ValueError('unexpected binding')
            assumptions=(('waited','Integer 0'),)
        elif r['scope']!='closed':raise ValueError('unknown scope')
        if r['reference_status']!='ok':raise ValueError('unsupported reference result for named site '+s['site_id'])
        claims.append({'id':s['site_id'],'name':s['label'],'report':s['report_id'],'sha':s['sha256'],'filename':origin['filename_in_report'],
                       'line':int(s['line']),'start':int(s['start']),'end':int(s['end']),'model':model,'mode':'typed-ast',
                       'status':r['reference_status'],'assumptions':assumptions,'type':r['reference_type'],'value':r['reference_value']})
    methods={'number':lambda c:Decimal(c['value']),'named_typed_value':lambda c:(c['name'].casefold(),c['type'],Decimal(c['value'])),
             'report_and_published_filename':lambda c:(c['report'],c['filename']),
             'sarif_artifact_and_region':lambda c:(c['sha'],c['start'],c['end'])}
    tallies=Counter()
    a.out.mkdir(parents=True,exist_ok=True)
    with (a.out/'pairs.csv').open('w',encoding='utf-8',newline='') as f:
        w=csv.writer(f,lineterminator='\n');w.writerow(['left','right','stratum',*methods,'compatible'])
        for x,y in combinations(claims,2):
            group='same_file' if x['sha']==y['sha'] else 'other_file_same_report' if x['report']==y['report'] else 'other_report'
            vals=[fn(x)==fn(y) for fn in methods.values()]; compat=compatible(x,y)
            for g in (group,'all'):
                tallies[g,'pairs']+=1
                for name,value in zip([*methods,'compatible'],[*vals,compat]): tallies[g,name]+=int(value)
            w.writerow([x['id'],y['id'],group,*map(int,vals),int(compat)])
    summary={'claims':len(claims),'files':len({c['sha'] for c in claims}),'reports':len({c['report'] for c in claims}),'counts':{g:{k:tallies[g,k] for k in ['pairs',*methods,'compatible']} for g in ('all','same_file','other_file_same_report','other_report')}}
    for name,obj in [('summary.json',summary),('observations.sarif',sarif(claims))]:
        (a.out/name).write_text(json.dumps(obj,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(summary))
if __name__=='__main__': main()
