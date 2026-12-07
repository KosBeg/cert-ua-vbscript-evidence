"""Identify exact Split-to-For source adjacencies and the observability of names, without reading array contents into outputs."""
import argparse,csv,hashlib,importlib.util,json,re
from collections import Counter
from pathlib import Path

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ('extractor','inventory','samples','out'):p.add_argument('--'+k,type=Path,required=True)
    a=p.parse_args();spec=importlib.util.spec_from_file_location('extract_sites',a.extractor);h=importlib.util.module_from_spec(spec);spec.loader.exec_module(h)
    records=h.load_inventory(a.inventory);allrows=[];stats=Counter()
    for r in records:
        raw,error=h.safe_read(a.samples,r)
        if error:raise ValueError(error)
        enc,cls,base,scale,view=h.classify(raw,r['name']);stats['verified_files']+=1
        if view is None:continue
        def span(ts):
            i=base+scale*ts[0][2];j=base+scale*(ts[-1][2]+len(ts[-1][1]))
            return i,j,hashlib.sha256(raw[i:j]).hexdigest()
        for block in h.blocks(view,cls,Counter()):
            before=[];last=[]
            for ts,cond in h.statements(view,*block):
                tokens=[v[1] for v in ts];low=[t.lower() for t in tokens]
                if len(ts)==12 and low[0]=='for' and low[2:5]==['=','lbound','('] and low[6:10]==[')','to','ubound','('] and low[11]==')' and all(ts[i][0]=='id' for i in (1,5,10)):
                    stats['headers']+=1
                    b=[t[1] for t in last];bb=[t.lower() for t in b]
                    split=(len(bb)>=6 and last[0][0]=='id' and bb[1:4]==['=','split','('] and bb[-1]==')')
                    name=b[0] if split else ''
                    normalized=(split and name.casefold()==low[5]==low[10])
                    exact=(split and name==tokens[5]==tokens[10])
                    i,j,sha=span(ts)
                    di,dj,dsha=span(last) if split else ('','','')
                    old=[t[1] for t in before]
                    # Check only whether the previous assignment defines the source operand; record no literal contents.
                    src_direct=(split and len(bb)>=6 and last[4][0]=='id' and len(old)>=3 and old[0].casefold()==bb[4] and old[1]=='=')
                    allrows.append([r['rid'],r['sha'],enc,ts[0][3],i,j,sha,di,dj,dsha,name,tokens[5],tokens[10],int(split),int(normalized),int(exact),int(bool(cond)),int(src_direct)])
                before,last=last,ts
    a.out.mkdir(parents=True,exist_ok=True)
    with (a.out/'sites.csv').open('w',newline='',encoding='utf-8') as f:
        w=csv.writer(f);w.writerow(['report','sha256','encoding','line','for_start','for_end','for_sha256','split_start','split_end','split_sha256','defined_array','lower_array','upper_array','adjacent_split','same_binding_casefold','same_spelling','inline_conditional','immediately_preceding_input_definition']);w.writerows(allrows)
    stats.update({'header_files':len({x[1] for x in allrows}),'header_reports':len({x[0] for x in allrows}),'adjacent_split':sum(x[13] for x in allrows),'same_binding_casefold':sum(x[14] for x in allrows),'exact_spelling':sum(x[15] for x in allrows)})
    (a.out/'summary.json').write_text(json.dumps(stats,indent=2,sort_keys=True)+'\n')
    print(dict(stats))
if __name__=='__main__':main()
