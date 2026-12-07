"""Compare the authentic same-named AppFinalDesktop pair by position; publish only digests, byte offsets and line numbers."""
import argparse,csv,hashlib,itertools,json,re
from pathlib import Path

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--inventory',type=Path,required=True);ap.add_argument('--samples',type=Path,required=True);ap.add_argument('--out',type=Path,required=True);a=ap.parse_args()
    data=[]
    for r in csv.DictReader(a.inventory.open(encoding='utf-8',newline='')):
        if r['cert_ua_article_id']=='6282902' and r['filename_in_report'].lower()=='appfinaldesktop.vbs':
            f=(a.samples/r['local_filename']);raw=f.read_bytes()
            if hashlib.sha256(raw).hexdigest()!=r['sha256']:raise ValueError('source mismatch')
            data.append((r['sha256'],raw))
    data.sort()
    if len(data)!=2 or len(data[0][1])!=len(data[1][1]):raise ValueError('unexpected file pair')
    sha,x=data[0];shb,y=data[1]
    ind=[i for i,(v,w) in enumerate(zip(x,y)) if v!=w]
    spans=[]
    for _,members in itertools.groupby(enumerate(ind),lambda k:k[1]-k[0]):
        g=[v for k,v in members];i=g[0];j=g[-1]+1
        spans.append({'start':i,'end':j,'different':len(g),'line':1+len(re.findall(rb'\r\n|\r|\n',x[:i]))})
    at=(4448,4472);xx=x[slice(*at)];yy=y[slice(*at)]
    if xx!=yy or xx!=b'maxFileSize = 1073741824':raise ValueError('assignment differs')
    out={'report':'6282902','file_sha256':[sha,shb],'bytes_each':len(x),'different_bytes':len(ind),'regions':spans,'equal_assignment':{'start':at[0],'end':at[1],'sha256':hashlib.sha256(xx).hexdigest()}}
    a.out.parent.mkdir(parents=True,exist_ok=True);a.out.write_text(json.dumps(out,indent=2)+'\n')
if __name__=='__main__':main()
