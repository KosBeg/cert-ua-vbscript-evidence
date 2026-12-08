from collections import Counter
from hashlib import md5,sha256
from pathlib import Path
import codecs,csv,json,sys
repo,samples=map(Path,sys.argv[1:])
encodings=((codecs.BOM_UTF32_LE,'utf-32-le'),(codecs.BOM_UTF32_BE,'utf-32-be'),(codecs.BOM_UTF8,'utf-8'),(codecs.BOM_UTF16_LE,'utf-16-le'),(codecs.BOM_UTF16_BE,'utf-16-be'))
hits=[]
representation=Counter()
seen=set()
for name in ('origins/inventory.csv','revision6/corpus/inventory.csv'):
    with (repo/name).open(encoding='utf-8',newline='') as f:
        for row in csv.DictReader(f):
            path=samples/row['local_filename']
            assert path.resolve().parent==samples.resolve() and not path.is_symlink()
            raw=path.read_bytes()
            sha=sha256(raw).hexdigest()
            assert len(raw)==int(row['bytes']) and sha==row['sha256']
            assert md5(raw,usedforsecurity=False).hexdigest()==row['md5']
            assert sha not in seen
            seen.add(sha)
            bom,codec=next(((b,c) for b,c in encodings if raw.startswith(b)),(b'','utf-8'))
            try:
                body=raw[len(bom):]
                txt=body.decode(codec)
                assert txt.encode(codec)==body
            except UnicodeError:
                representation['not strict UTF-8 and no usable UTF BOM']+=1
                continue
            representation[codec+(' BOM' if bom else ' no BOM')]+=1
            any_nbmp=False
            for i,c in enumerate(txt):
                if ord(c)<=0xffff: continue
                any_nbmp=True
                start=max(txt.rfind('\n',0,i),txt.rfind('\r',0,i))+1
                j=i+1
                while j<len(txt) and txt[j] not in '\r\n' and not (txt[j].isprintable() and ord(txt[j])<128 and not txt[j].isspace()):
                    j+=1
                if j==len(txt) or txt[j] in '\r\n': continue
                b=len(bom)+len(txt[:j].encode(codec))
                stop=b+len(txt[j].encode(codec))
                prefix=txt[start:j]
                assert len(prefix.encode('utf-16-le'))//2>len(prefix)
                hits.append({'file_sha256':sha,'bulletin':row['cert_ua_article_id'],'codec':codec,'has_bom':bool(bom),'byte_start':b,'byte_end':stop,'codepoint_column':len(prefix)+1,'utf16_column':len(prefix.encode('utf-16-le'))//2+1})
                break
            if any_nbmp and (not hits or hits[-1]['file_sha256']!=sha):
                representation['supplementary but no eligible downstream ASCII endpoint']+=1
summary={'files_verified':len(seen),'encoding_check':dict(representation),'positive_candidates':hits}
print(json.dumps(summary,indent=2))
