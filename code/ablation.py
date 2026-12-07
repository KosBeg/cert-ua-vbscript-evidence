"""Compare alternative evidence keys on observed state visits and initial projections."""
import argparse,csv,itertools,json
from pathlib import Path

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--audit',type=Path,required=True);p.add_argument('--out',type=Path,required=True);a=p.parse_args()
    audit=json.loads(a.audit.read_text());d=audit['step_observations'];j=audit['join_projections'];a.out.mkdir(parents=True,exist_ok=True)
    def same(fields,x,y):return all(x[k]==y[k] for k in fields)
    sums=[];rows=[]
    for group,records in [('step',d),('initial',j)]:
        st='input_state' if group=='step' else 'state'
        for key,fields in [('region',['byte_offset','byte_length']),('span_phase',['source_span_sha256','executionOrder']),('state_phase',[st,'executionOrder']),('file_region',['sha256','byte_offset','byte_length']),('file_region_state_phase',['sha256','byte_offset','byte_length',st,'executionOrder'])]:
            a1=a0=n1=n0=0
            for x,y in itertools.combinations(records,2):
                # Source point + conditional phase is the observed unit. Initial name projections share it.
                expect=x['file_id']==y['file_id'] and x['executionOrder']==y['executionOrder']
                got=same(fields,x,y)
                if got and expect:a1+=1
                if got and not expect:a0+=1
                if not got and expect:n1+=1
                if not got and not expect:n0+=1
                rows.append([group,key,x.get('obs_id',x['file_id']+'-'+x.get('name','')),y.get('obs_id',y['file_id']+'-'+y.get('name','')),int(expect),int(got)])
            sums.append([group,key,len(records)*(len(records)-1)//2,a1,a0,n1,n0])
    for name,head,res in [('summary',['stratum','key','pairs','valid_match','false_match','missed_match','correct_rejection'],sums),('pairs',['stratum','key','left','right','same_observation_cut','matched'],rows)]:
        with (a.out/(name+'.csv')).open('w',newline='',encoding='utf-8') as f:
            w=csv.writer(f);w.writerow(head);w.writerows(res)
if __name__=='__main__':main()
