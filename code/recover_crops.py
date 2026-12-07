import argparse,hashlib,json,sys
from io import BytesIO
from pathlib import Path
from PIL import Image

def main():
    p=argparse.ArgumentParser(description='Recover neutral scalar crops from the pinned official bulletin responses.')
    for k in ('records','cache','helpers','out'):p.add_argument('--'+k,type=Path,required=True)
    a=p.parse_args();sys.path.insert(0,str(a.helpers.resolve()))
    from certua_common import extract_images
    a.out.mkdir(exist_ok=True,parents=True)
    for meta in json.loads(a.records.read_text()):
        n=meta['article_id'];data=(a.cache/'raw'/f'a_{n}.json').read_bytes()
        obj=json.loads(data)
        if int(obj['id'])!=n or hashlib.sha256(data).hexdigest()!=meta['official_api_response_sha256']:raise ValueError('official response changed')
        matches=[b for number,mime,b in extract_images(obj['text']) if hashlib.sha256(b).hexdigest()==meta['official_figure']['sha256']]
        if len(matches)!=1:raise ValueError('figure digest mismatch')
        fig=Image.open(BytesIO(matches[0]));pic=fig.convert('RGB').crop(meta['official_figure']['crop_xyxy'])
        if hashlib.sha256(pic.tobytes()).hexdigest()!=meta['official_figure']['crop_rgb_sha256']:raise ValueError('crop mismatch')
        pic.save(a.out/f'CERT-UA-{n}-crop.png')
if __name__=='__main__':main()
