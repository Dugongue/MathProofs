"""Python 3.10+. Verify forecasts and outcomes locally with assertions enabled."""
import json, hashlib, csv, math
from pathlib import Path
from statistics import mean
base=Path(__file__).resolve().parent
def read(n): return (base/n).read_text(encoding='utf-8-sig')
def sha(n):return hashlib.sha256((base/n).read_bytes()).hexdigest()
hashes=dict(zip(['Frozen.json','Trial.json','Revision.json'],['962032637bae8fb7ac44406a629ece041badf00419acb23a9b65c47b573ff406','0e40447d9f51732a3600824aff0cc87fa1a848a662297cdbe1143ca8a3bf2056','27a4067543b2300ea1d5ec60ee47c6581ad38bc66a11b2947f71322059b0fa5a']))
def original_hash(data):
 return hashlib.sha256(data.replace(b'\r\n',b'\n').replace(b'\n',b'\r\n')).hexdigest()
for f,h in hashes.items(): assert original_hash((base/f).read_bytes())==h,f
t=json.loads(read('Trial.json'))
r=json.loads(read('Revision.json'))
for f,h in r['files'].items():
 if f in ('D05.md','G01.md'):
  data=read('withdrawn-'+f[:3]+'.txt').split('\n\n',1)[1].encode()
 else:
  data=read(f).encode()
 # The frozen note files used LF internally and CRLF on their last line.
 # D13 had one additional terminal blank line.
 data=data.rstrip(b'\n')+b'\r\n'*(2 if f=='D13.md' else 1)
 assert hashlib.sha256(data).hexdigest()==h,f
g=dict(id='G13',name='P versus NP',field='Computational complexity',question='Does every language with polynomial-length certificates verifiable in deterministic polynomial time admit a deterministic polynomial-time decision algorithm?',prominence='Clay Millennium Prize Problem and a fundamental question of computational complexity.',sources=['https://www.claymath.org/millennium/p-vs-np/','https://www.claymath.org/wp-content/uploads/2022/05/pvsnp.pdf'], status='Clay lists this question as unsolved. A hardness reduction to a geometric problem transfers the difficulty of SAT. It cannot by itself separate complexity classes. Added only to the live register after the SIC exclusion.',scores=[8,12,4,7,2,7,3,2],predictions=[0,3,42],lever='Encode Boolean feasibility as existence of a point on a system of quadrics, retaining effective bit bounds for the forward and reverse reductions.',obstruction='An exact encoding still needs an efficient decision algorithm or an unconditional lower bound against every polynomial-time algorithm.',total=45,band='Low',round=0)
live={x['id']:x for x in t['forecasts'] if x['id']!='G04'}
live['G13']=g
for k,s,ids in [
 ('G03','The December undecidability claim concerns exact positivity for a single channel. That alone leaves additive approximation open. For example, the number equal to 2^−t if a machine first halts at t and zero otherwise admits uniform additive approximation by finite simulation even though positivity is undecidable.',['2612.01876']),
 ('D05','Recent preprints cover few parallel classes, split or paving hypotheses and repeated copies. These conditions differ from the hyperplane-size condition investigated here.',['2612.01761','2612.01857','2612.01759']),
 ('N06','The recent claim for uniform boundedness on the projective plane uses a Vojta preprint and does not supply the sharp period bound of three here.',['2612.01690']),
 ('A08','The December result includes hypotheses on dimension and the canonical bundle.',['2612.01201']),
 ('A02','A counterexample over a finite field of order 121 does not answer the complex case.',['2611.00999'])]:
 x=live[k].copy()
 x['sources']=list(dict.fromkeys(x['sources']+['https://hexagonmath.org/abs/'+i for i in ids]))
 x['status']+=' Later screen. '+s
 live[k]=x
W=[20,15,15,15,15,10,5,5]
names=['Construction freedom','Faithful return','Exceptional cases','Geometric leverage','Uniformity','Existing machinery','Witness recovery','Quantitative control']
V=r['weights']
def fit(x):return round(sum(a*b/c for a,b,c in zip(x['scores'],V,W)),1)
for x in live.values():
 assert len(x['scores'])==8 and all(0<=s<=m for s,m in zip(x['scores'],W)),x['id']
 assert x['total']==sum(x['scores']) and x['sources']
 assert x['band']==('High' if x['total']>=70 else 'Middle' if x['total']>=60 else 'Low')
assert len(live)==50
first='A01 D05 N01 G10 A09 D13 N06 G01'.split()
last='A04 D01 N05'.split()
attempts=first+last
assert set(attempts)=={k for k,x in live.items() if x['round']}
P={**r['initialProgress'],**dict.fromkeys(last,1)}
wide=r['initialFullScope']+['D01']
pos='D05 D13 N06 A04 D01'.split()
labels={k:[0,P[k],1,int(k in wide),int(k in pos)] for k in attempts}
new={x['id']:x['forecasts'] for x in r['validation']}
old={k:x['predictions'] for k,x in live.items()}
prior={k:[f,round(.65*p+21),round(.65*tr+28)] for k,(f,p,tr) in old.items()}
for k in last:
 x=live[k]
 z=fit(x)-x['total']
 f,p,tr=old[k]
 assert [f,round(.65*p+21+z),round(.65*tr+28+z)]==new[k]
const={k:[2,20,50] for k in attempts}
def brier(ids,pr):
 return [round(mean((pr[k][j]/100-labels[k][j])**2 for k in ids),6)for j in range(3)]
loss={s:{'original':brier(ids,old),'fixed':brier(ids,const),**({'revised':brier(ids,new),'prior shift alone':brier(ids,prior)} if s=='holdout' else {})}for s,ids in [('first eight',first),('holdout',last),('all eligible',attempts)]}
def diff(ids,j):
 return [round(100*(mean(live[k]['scores'][a]for k in ids if labels[k][j])-mean(live[k]['scores'][a]for k in ids if not labels[k][j]))/W[a],2) for a in range(8)]
def bands(b):
 ids=[k for k in attempts if live[k]['band']==b]
 return [len(ids)]+[sum(labels[k][j]for k in ids)for j in range(5)]
def auc(ids,s,j=1):
 p=[s(k)for k in ids if labels[k][j]]
 n=[s(k)for k in ids if not labels[k][j]]
 return round(mean((i>l)+.5*(i==l)for i in p for l in n),4)
stats=dict(loss=loss,bands={b:bands(b) for b in ['High','Middle','Low']},criteria=names,trainingDiff=diff(first,1),allDiff=diff(attempts,1),caseDiff=diff(attempts,4),wideDiff=diff(attempts,3),fitAUC=auc(attempts,lambda k:live[k]['total']),forecastAUC=auc(attempts,lambda k:old[k][1]),caseAUC=auc(attempts,lambda k:live[k]['total'],4),expected=[sum(old[k][j] for k in attempts)/100 for j in range(3)],zeroFifIndependent=math.prod(1-old[k][0]/100 for k in attempts),labels=labels)
assert stats==json.loads(read('analysis.json'))
import io
with io.StringIO(newline='') as f:
 out=csv.writer(f)
 out.writerow(['ID','Problem','Field','Set','Band','Fit',*[f'{s} /{w}'for s,w in zip(names,W)],'F %','P %','T %','Reweighted fit (descriptive)','Held-out F %','Held-out P %','Held-out T %','Full','Partial incl barriers','Translation','Full scope','Positive restricted result','Question','Prominence','Screen','Proposed approach','Obstacle','Sources'])
 for k,x in sorted(live.items(),key=lambda item:-item[1]['total']):
  out.writerow([k,x['name'],x['field'],'added after exclusion' if k=='G13' else ['untested','round 1','round 2','held out'][x['round']],x['band'],x['total'],*x['scores'],*old[k],fit(x),*new.get(k,['']*3),*labels.get(k,['']*5),*[x[j]for j in ['question','prominence','status','lever','obstruction']],' | '.join(x['sources'])])
 assert list(csv.reader(io.StringIO(f.getvalue())))==list(csv.reader(io.StringIO(read('Forecasts.csv'))))
print(json.dumps(stats,indent=1))
