"""Compare Chr only on authentic argument sites with measured changes of numeric subtype."""

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from allowlist import check_expression
from source_substitution import prepare as substitution, read_csv
from vbs_differential import parse_wine


def selected(root):
    origin = {r['site_id']: r for r in read_csv(root/'scalar/positions.csv')}
    typed = [r for r in read_csv(root/'typed-ir/comparison.csv') if r['host']=='native' and r['method']=='ast']
    archived = {(x['site_id'], x['policy']): x for x in typed}
    measurements = {}
    for f in sorted((root/'serialization-audit/substitution/native-1').glob('typed-lrewrite-*.txt')):
        engine, rows = parse_wine(f.read_bytes())
        if not engine or measurements.keys() & rows.keys():
            raise ValueError('the reference substitution observations are inconsistent')
        measurements.update(rows)
    queries, evidence = substitution(root)
    change = {row['site']: row for row in evidence if measurements[row['queries']['inner']]['vartype_eq']=='False'}
    by_id = {q[0]: q[1:] for q in queries}
    cases = []

    def add(site, scope, policy, original, candidate):
        source = origin[site]
        if source['kind'] != 'chr_arg' or source['expr'] != original or hashlib.sha256(original.encode('ascii')).hexdigest() != source['span_sha256']:
            raise ValueError('a consumer query was detached from its archived source')
        check_expression(original, 'numeric')
        check_expression(candidate, 'numeric')
        query_id = hashlib.sha256(f'{site}|{scope}|{policy}'.encode('ascii')).hexdigest()[:20]
        cases.append({'id': query_id, 'site': site, 'scope': scope, 'policy': policy,
                      'source': original, 'replacement': candidate})

    for s in typed:
        if s['policy']=='numeric-literal' and s['verdict']=='same_value_different_type' and s['kind']=='chr_arg':
            for policy in ('numeric-literal','explicit-type'):
                chosen = archived[s['site_id'],policy]
                add(s['site_id'],'whole-result',policy,chosen['source'],chosen['emitted'])
    for site, row in change.items():
        for key, policy in (('bare_outer','numeric-literal'),('typed_outer','explicit-type')):
            add(site,'inner-conversion',policy,*by_id[row['queries'][key]])
    widths = Counter((x['scope'], x['policy']) for x in cases)
    expected = {(scope, policy): n for scope, n in (('whole-result',134), ('inner-conversion',63))
                for policy in ('numeric-literal','explicit-type')}
    if widths!=expected or len({q['id'] for q in cases})!=len(cases):
        raise ValueError('consumer study changed its source denominator')
    return sorted(cases,key=lambda x:x['id'])


def probes(cases, out):
    out.mkdir(parents=True,exist_ok=True)
    start = ["Option Explicit", "Dim a, b, e1, e2, same", "Call SetLocale(1033)",
             'WScript.Echo "ENV" & vbTab & ScriptEngine & vbTab & ScriptEngineMajorVersion & "." & ScriptEngineMinorVersion & "." & ScriptEngineBuildVersion & vbTab & GetLocale()',
             "On Error Resume Next"]
    for i in range(0,len(cases),512):
        lines = start.copy()
        for q in cases[i:i+512]:
            lines.extend(("Err.Clear", f'a = Chr({q["source"]})', "e1 = Err.Number", "Err.Clear",
                          f'b = Chr({q["replacement"]})', "e2 = Err.Number", "same = 0",
                          "If e1 = 0 And e2 = 0 And a = b Then same = -1",
                          f'WScript.Echo "{q["id"]}" & vbTab & e1 & vbTab & e2 & vbTab & same'))
        (out/f'chr-audit-{i//512+1:02d}.vbs').write_bytes(('\r\n'.join(lines)+'\r\n').encode('ascii'))


def replay(paths, cases):
    versions, rows = set(), {}
    for path in sorted(paths):
        head,*body = path.read_text(encoding='ascii').splitlines()
        fields = head.split('\t')
        if len(fields)!=4 or fields[:2]!=['ENV','VBScript'] or fields[3]!='1033':
            raise ValueError('unconfirmed runtime and locale in consumer log')
        versions.add(fields[2])
        for line in body:
            key,e1,e2,same = line.split('\t')
            if key in rows or e1!='0' or e2!='0' or same not in ('0','-1'):
                raise ValueError('consumer log contained duplicate IDs or errors')
            rows[key] = same=='-1'
    if len(versions)!=1 or rows.keys()!={q['id'] for q in cases}:
        raise ValueError('incomplete or inconsistent consumer logs')
    groups = Counter((q['scope'],q['policy'],rows[q['id']]) for q in cases)
    return {'engine':next(iter(versions)), 'cases':len(cases),
            'counts':[{'scope':s,'policy':p,'same_character':e,'positions':n} for (s,p,e),n in sorted(groups.items())]}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root', required=True,type=Path)
    p.add_argument('--probes',type=Path)
    p.add_argument('--logs',type=Path)
    p.add_argument('--out',type=Path)
    args=p.parse_args()
    cases=selected(args.root)
    if args.probes is not None:
        probes(cases,args.probes)
    if args.logs is not None:
        result=replay(args.logs.glob('chr-audit-*.txt'),cases)
        args.out.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')


if __name__=='__main__':
    main()
