"""Extract actual CLng(hex string) operand texts from verified original source expressions."""
import argparse,csv,hashlib,re
from pathlib import Path
from collections import Counter

def rows(p):
    with p.open(encoding='utf-8',newline='') as f:return list(csv.DictReader(f))
def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ('sites','inventory','samples','out'):p.add_argument('--'+k,type=Path,required=True)
    a=p.parse_args(); lookup={v['md5']:v for v in rows(a.inventory)};files={};nodes=[]
    for s in rows(a.sites):
        for m in re.finditer(r'\bCLng\("&H([0-9a-f]+)"\)',s['expr'],re.I):
            if s['md5'] not in files:
                b=(a.samples/lookup[s['md5']]['local_filename']).read_bytes()
                if hashlib.sha256(b).hexdigest()!=s['sha256']:raise ValueError('source mismatch')
                files[s['md5']]=b
            start=int(s['start'])+m.start();end=int(s['start'])+m.end();node=m.group()
            if files[s['md5']][start:end]!=node.encode('ascii'):raise ValueError('span mismatch')
            word=int(m[1],16)
            fp='|'.join([s['sha256'],str(start),str(end),node])
            nodes.append(('n-'+hashlib.sha256(fp.encode('ascii')).hexdigest()[:32],s['report_id'],s['sha256'],node,word,'0..32767' if word<32768 else '32768..65535' if word<65536 else '65536+'))
    if len(set(n[0] for n in nodes))!=len(nodes):raise ValueError('duplicate')
    a.out.mkdir(parents=True,exist_ok=True);nodes.sort()
    with (a.out/'nodes.csv').open('w',encoding='utf-8',newline='') as f:
        w=csv.writer(f);w.writerow(['site_id','report_id','sha256','expr','unsigned_hex_value','interval']);w.writerows(nodes)
    with (a.out/'probe.csv').open('w',encoding='utf-8',newline='') as f:
        w=csv.writer(f);w.writerow(['site_id','kind','expr']);w.writerows((n[0],'numeric',n[3]) for n in nodes)
    print(len(nodes),'nested calls;',len({n[3] for n in nodes}),'texts;',dict(Counter(n[-1] for n in nodes)))
if __name__=='__main__':main()
