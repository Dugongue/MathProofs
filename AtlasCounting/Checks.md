# Reproducing the finite examples

Use Python 3.11 with NumPy and SymPy. In an empty folder put the seven files below alongside the Universal Engine graph module graphs.py from EngineArithmetic. The module used here has SHA-256 fb639f5f3f8c9ddf9f370ecd0255ae54d255c8c0872f5cbbd8fccfd3bafeb364. Run the commands in order with assertions enabled. The period supplies the directory containing the graph module. The programs write small local JSON files. These tests check finite calculations only.

~~~text
python moments.py
python tables.py .
python corners.py .
python addition.py .
python cuts.py . check
python cuts.py . 2 3 4 5 6 7 8
python engine_check.py .
python split.py
~~~

## moments.py

Test the pairing sum on two-vertex graphs and four-cycles against the harmonic formulas. Relabel the disjoint cycles in the equality constraints to reuse identical computations.

~~~python
from pathlib import Path
from fractions import Fraction as Q
from math import prod
from itertools import product
from functools import lru_cache
import json,sys,hashlib
import graphs
def canonical(n,edges):
    # Relabel the equality cycles by consecutive indices.
    adj=[set() for _ in range(n)]
    for i,j in edges:
        adj[i].add(j)
        adj[j].add(i)
    seen=set()
    lengths=[]
    for start in range(n):
        if start in seen:continue
        k=0
        v=start
        while v not in seen:
            k+=1
            seen.add(v)
            v=next((i for i in adj[v] if i not in seen),start)
        lengths.append(k)
    out=[]
    a=0
    for k in sorted(lengths):
        assert k>=2
        out.extend((i,i+1) for i in range(a,a+k-1))
        if k>2:out.append((a,a+k-1))
        a+=k
    return tuple(out)
def matchings(indices):
 if not indices:
  yield ()
 else:
  for i in range(1,len(indices)):
   for t in matchings(indices[1:i]+indices[i+1:]):
    yield ((indices[0],indices[i]),)+t
calls=0
@lru_cache(None)
def evaluate(d,n,edges):
 global calls
 rules=[dict(scope=[i,j],allowed=[[k,k] for k in range(d)]) for i,j in edges]
 p=dict(kind="graphs",domains=[d]*n,constraints=rules)
 a=graphs.solve(p)
 assert graphs.verify(p,a) and a["answer"]
 calls+=1
 return a["certificate"]["count"]
def contraction(d,edges):
 vertices=sorted(set(sum(edges,())))
 blocks=[tuple(i for i,e in enumerate(edges) if v in e) for v in vertices]
 den=prod(prod(range(d,d+len(b),2)) for b in blocks)
 total=0
 for pair in product(*(matchings(b) for b in blocks)):
  total+=evaluate(d,len(edges),canonical(len(edges),sum(pair,())))
 return Q(total,den)
def simple(d,n):
 return Q(prod(range(1,n,2)),prod(range(d,d+n,2))) if n%2==0 else Q(0)
rows=[]
for d in (2,3,4,5):
 for n in (2,4,6,8):
  z=contraction(d,((0,1),)*n)
  assert z==simple(d,n)
  rows.append([d,n,str(z)])
 # A four-cycle with possibly cubed edges.  The degree-one and degree-three
 # eigenvalues of t^3 are 3/(d(d+2)) and 6/(d(d+2)(d+4)).
 for exps in ((1,1,1,1),(3,1,1,1),(3,3,1,1),(3,1,3,1),(3,3,3,1),(3,3,3,3)):
  z=contraction(d,tuple((i,(i+1)%4) for i,r in enumerate(exps) for _ in range(r)))
  y=d*prod(Q(1,d) if r==1 else Q(3,d*(d+2)) for r in exps)
  if min(exps)==3:y+=(d*(d+1)*(d+2)//6-d)*Q(6,d*(d+2)*(d+4))**4
  assert z==y,(d,exps,z,y)
  rows.append([d,exps,str(z)])
print("verified",calls,len(rows))
Path("moments.json").write_text(json.dumps(rows))
~~~

## tables.py

Compare rooted graph counts with character sums. For the larger tests, elimination over the prime field supplies candidate lists before the graph calculation. The example sizes fit signed 64-bit arithmetic.

~~~python
from itertools import product, combinations, combinations_with_replacement, permutations
from functools import lru_cache
from math import prod,factorial
from collections import Counter
import sys,json,hashlib,pathlib
import sympy,numpy as np
sys.path.insert(0,sys.argv[1])
import graphs
def parts(n,b=None):
    if not n: yield (); return
    for i in range(min(n,b or n),0,-1):
        for t in parts(n-i,i):yield (i,)+t
def sg(s):return (-1)**sum(a>b for i,a in enumerate(s) for b in s[i+1:])
@lru_cache(None)
def char(a,d):
    m=len(a)
    signs={tuple(a[i]-i+s[i] for i in range(m)):sg(s) for s in permutations(range(m))}
    ans=0
    for assign in product(range(m),repeat=len(d)):
        u=[0]*m
        for i,v in zip(assign,d):u[i]+=v
        ans+=signs.get(tuple(u),0)
    return ans
def actual(t):
    n=sum(t[0]);v=0
    for d in parts(n):
        z=prod(i**c*factorial(c) for i,c in Counter(d).items())
        v+=prod(char(a,d) for a in t)*(factorial(n)//z)
    assert v%factorial(n)==0
    return v//factorial(n)
def tables(t):
    rem=list(map(list,t))
    def go(seq):
        if len(seq)==sum(t[0]):yield seq;return
        for x in product(*[tuple(i for i,v in enumerate(r) if v) for r in rem]):
            if seq and x<seq[-1]:continue
            for r,i in zip(rem,x):r[i]-=1
            yield from go(seq+(x,))
            for r,i in zip(rem,x):r[i]+=1
    return list(go(()))
def walk(t,tabs):
    N=len(tabs);A=np.zeros((N,N),dtype='int64')
    pos={s:i for i,s in enumerate(tabs)}
    for j,s in enumerate(tabs):
        A[j,j]=sum(i*a for v in t for i,a in enumerate(v))
        for axis in range(3):
            for u,v in combinations(range(len(s)),2):
                if s[u][axis]==s[v][axis]:continue
                z=list(map(list,s))
                z[u][axis],z[v][axis]=z[v][axis],z[u][axis]
                A[pos[tuple(sorted(map(tuple,z)))],j]+=1
    return A
def compress(t,tabs,A):
    gens=[]
    pos={s:i for i,s in enumerate(tabs)}
    for k,r in enumerate(t):
        for i in range(1,len(r)):
            if r[i-1]!=r[i]:continue
            m=list(range(len(r)));m[i-1],m[i]=m[i],m[i-1]
            gens.append(((-1)**r[i],[pos[tuple(sorted(tuple(m[x] if h==k else x for h,x in enumerate(w)) for w in s))] for s in tabs]))
    seen=set();orbits=[]
    for v in range(len(tabs)):
        if v in seen:continue
        todo=[v];d={v:1};bad=False
        while todo:
            u=todo.pop()
            for f,g in gens:
                if g[u] not in d:todo.append(g[u]);d[g[u]]=f*d[u]
                elif d[g[u]]!=f*d[u]:bad=True
        seen.update(d)
        if not bad:orbits.append(d)
    if not orbits:return np.zeros((0,0),dtype='int64')
    E=np.array([[d.get(i,0) for d in orbits] for i in range(len(tabs))])
    B=(A@E)[[min(d) for d in orbits]]
    assert np.array_equal(A@E,E@B)
    return B
def rref(A,p):
    A=A.copy()%p
    rank=0;piv=[]
    for j in range(A.shape[1]):
        ii=np.flatnonzero(A[rank:,j])
        if len(ii)==0:continue
        i=rank+ii[0]
        A[[rank,i]]=A[[i,rank]]
        v=A[rank]*pow(int(A[rank,j]),-1,p)%p
        A=(A-A[:,[j]]*v)%p;A[rank]=v
        piv.append(j);rank+=1
    return A[:rank],piv
def basis(A,p):
    N=len(A);r,P=rref(A,p)
    F=[i for i in range(N) if i not in P]
    Q=np.eye(N,dtype='int64')[F,:]
    Q[:,P]=-r[:,F].T%p
    X,U=rref(Q,p)
    assert not (A@X.T%p).any()
    return X,U
def turn(A,p):
    B=np.eye(len(A),dtype='int64');m=p-1;A=A.T%p
    while m:
        if m&1:B=B@A%p
        A=A@A%p;m//=2
    return B
def test(A,p,g):
    N=len(A)
    X,U=basis(A,p); assert len(U)==g
    B=turn(A,p)
    assert not (X@B%p).any()
    for j in range(N):
        if j in U:continue
        y=np.zeros(N,dtype='int64');y[j]=p-1;y[U]=X[:,j]
        assert np.array_equal(B@y%p,y)
    if not N:return dict(N=N,g=g)
    if g>2:return dict(N=N,g=g)
    # Enumerate all normalized vanishing stars and all reverse stars compatible with possible edge colors.
    D=[[] for _ in range(N)];possible={}
    if N<=5 and p<=19:
        for i in range(N):
            for c in product(range(p),repeat=N-i-1):
                x=np.array([0]*i+[1,*c])
                if (A@x%p).any():continue
                v={int(j):int(x[j]) for j in np.flatnonzero(x) if j!=i}
                D[i].append((1,v))
                for j,b in v.items():possible.setdefault((i,j),{0}).add(b)
    for k,i in enumerate(U if N>5 or p>19 else []):
        for c in product(range(p),repeat=g-k-1):
            x=np.array([1,*c])@X[k:]%p
            assert not (A@x%p).any()
            v={int(j):int(x[j]) for j in np.flatnonzero(x) if j!=i}
            D[i].append((1,v))
            for j,b in v.items():possible.setdefault((i,j),{0}).add(b)
    for j in range(N):
        candidates=[i for i in range(j) if (i,j) in possible]
        for a in product(*(possible[i,j] for i in candidates)):
            y=np.zeros(N,dtype='int64');y[j]=p-1;y[candidates]=a
            if np.array_equal(B@y%p,y):
                D[j].append((0,{i:b for i,b in zip(candidates,a) if b}))
    assert all(D)
    R=[dict(scope=[i,j],allowed=[[h,k] for h,(_,x) in enumerate(D[i]) for k,(_,y) in enumerate(D[j]) if x.get(j,0)==y.get(i,0)]) for i,j in possible]
    for i in range(N):
        R.append(dict(scope=[i,N],allowed=[[h,j] for h,(side,x) in enumerate(D[i]) for j in range(N) if i!=j or side]))
    task=dict(kind='graphs',domains=[len(d) for d in D]+[N],constraints=R)
    res=graphs.solve(task)
    assert graphs.verify(task,res) and res['certificate']['count']==g
    return dict(N=N,g=g,work=res['work'],stars=sum(map(len,D)),possible=len(possible))
def main():
    out=[]
    for n in range(1,6):
        p=int(sympy.nextprime(max(n,3*n*(n-1))))
        for t in combinations_with_replacement(parts(n),3):
            T=tables(t)[::-1]
            if len(T)>120:continue
            A=walk(t,T)
            B=compress(t,T,A);g=actual(t)
            out.append(dict(t=t,p=p,raw=test(A,p,g),compressed=test(B,p,g)))
        print(n,len(out),flush=True)
    H=lambda f:hashlib.sha256(pathlib.Path(f).read_bytes()).hexdigest()
    json.dump(dict(engine=H(graphs.__file__),script=H(__file__),results=out),open('checked.json','w'))
    for side in ('raw','compressed'):
        rows=[a[side] for a in out]
        print(side,len(rows),sum('work' in a for a in rows),sum(a.get('work',0) for a in rows),max(a['N'] for a in rows),max(a['g'] for a in rows))
if __name__=='__main__':main()
~~~

## corners.py

Check first-row extension using one prime at both sizes. The script uses zero-based coordinates.

~~~python
from tables import *
def investigate(t,p):
    T=tables(t)[::-1]; A=walk(t,T); X,U=basis(A,p)
    Y={T[i]:{s:int(c) for s,c in zip(T,x) if c} for i,x in zip(U,X)}
    return Y
counts=Counter()
for n in range(2,6):
    p=int(sympy.nextprime(3*n*(n-1)))
    for t in combinations_with_replacement(parts(n),3):
        if not all(len(r)==1 or r[0]>r[1] for r in t):continue
        v=tuple((r[0]-1,)+r[1:] for r in t)
        if len(tables(t))>120:continue
        z=(0,0,0)
        lo=investigate(v,p);hi=investigate(t,p)
        assert { (z,)+k:{ (z,)+s:c for s,c in vals.items()} for k,vals in lo.items()}=={k:vals for k,vals in hi.items() if z in k}
        counts['transfers']+=1
        assert actual(t)==len(hi) and actual(v)==len(lo)
        assert actual(t)==actual(v)+sum(z not in k for k in hi)
        if len(lo) and len(hi)>len(lo):
            counts['mixed']+=1
            print(t,len(hi),[(k,len(vals)) for k,vals in hi.items()])
print(counts)
t=((1,1),(1,1),(2,));T=tables(t)[::-1];A=walk(t,T);print(t,T,A,basis(A,7),turn(A,7))
t=((3,2),(3,1,1),(3,1,1));T=tables(t)[::-1];A=walk(t,T);print([T[i] for i in basis(A,61)[1]])
~~~

## cuts.py

Compare the interval formula with direct completions, then calculate the maximum by normalized prefixes.

~~~python
from itertools import combinations, combinations_with_replacement, product
from functools import cmp_to_key
from fractions import Fraction
import random, hashlib, sys, json
from pathlib import Path
sys.path.insert(0,sys.argv[1])
import graphs

def det(A):
    if not A: return 1
    B = [list(row) for row in A]
    n = len(B)
    prev = s = 1
    for k in range(n-1):
        if not B[k][k]:
            i = next((i for i in range(k+1,n) if B[i][k]), None)
            if i is None: return 0
            B[k], B[i] = B[i], B[k]
            s *= -1
        for i in range(k+1,n):
            for j in range(k+1,n):
                r = B[i][j]*B[k][k]-B[i][k]*B[k][j]
                assert r%prev == 0
                B[i][j] = r//prev
        prev = B[k][k]
    return s*B[-1][-1]

def wedge(A):
    n = len(A)+2
    W = [[0]*n for _ in range(n)]
    for i,j in combinations(range(n),2):
        W[i][j] = (-1)**(i+j+1)*det([[v for k,v in enumerate(row) if k!=i and k!=j] for row in A])
        W[j][i] = -W[i][j]
    return W

def orient(W):
    n=len(W)
    p=next((i for i in range(n) if any(W[i])),None)
    if p is None: return list(range(n)), [1]*n
    q=next(i for i in range(n) if W[p][i]>0) if max(W[p])>0 else next(i for i in range(n) if W[p][i])
    z = [(W[i][q] * W[p][q], W[p][i]) for i in range(n)]
    sig=[1 if y>0 or (y==0 and x>=0) else -1 for x,y in z]
    order=sorted(range(n),key=cmp_to_key(lambda i,j: (not any(z[i]))-(not any(z[j])) or -W[i][j]*sig[i]*sig[j]))
    assert all(W[i][j]*sig[i]*sig[j]>=0 for i,j in combinations(order,2))
    return order,sig

def solve(A,direct=False):
    W=wedge(A)
    order,sig=orient(W)
    n=len(order)
    p=dict(kind='graphs',domains=[n+1,n+1],constraints=[dict(scope=[0,1],allowed=[[l,r] for l in range(n+1) for r in range(l,n+1)])],costs=[[0]*(n+1),[0]*(n+1)])
    total=0
    choices=[]
    for i,j in combinations(range(n),2):
        w=abs(W[order[i]][order[j]])
        if not w: continue
        total+=w
        t=len(p['domains'])
        p['domains'].append(2)
        p['costs'].append([w,0])
        p['constraints'].append(dict(scope=[0,1,t],allowed=[[l,r,int((l<=i<r) != (l<=j<r))] for l in range(n+1) for r in range(l,n+1)]))
        choices.append((w,i,j))
    p['order']=list(range(2,len(p['domains'])))+[0,1]
    result=graphs.solve(p)
    assert graphs.verify(p,result)
    cert=result['certificate']
    score=2*(total-cert['optimum'])
    l,r=cert['witness'][:2]
    x,y=[0]*n,[0]*n
    for k,v in enumerate(order):
        x[v],y[v]=sig[v]*(1 if k<r else -1),sig[v]*(1 if k>=l else -1)
    assert det(list(A)+[x,y])==score
    if direct:
        alt=[2*sum(w for w,i,j in choices if (l<=i<r)!=(l<=j<r)) for l in range(n+1) for r in range(l,n+1)]
        assert max(alt)==score and alt.count(score)==cert['count']
        if n<=5:
            brute=max(det(list(A)+[x,y]) for x in product([-1,1],repeat=n) for y in product([-1,1],repeat=n))
        else:
            brute=max(sum(abs(sum(x[i]*row[i] for i in range(n))) for row in W) for x in product([-1,1],repeat=n))
        assert brute==score
    return score,result['work'],cert['count'],x,y

def check():
    count=0
    work=0
    cases={}
    rng=random.Random(379)
    for n in range(2,10):
        if n<=5:
            pts=product(product([1,-1], repeat=n), repeat=n-3) if n>2 else [()]
            pts=([tuple([1]*n)]+list(rows) if n>2 else [] for rows in pts)
        else:
            pts=[[[rng.choice([-1,1]) for _ in range(n)] for _ in range(n-2)] for _ in range(50)]
        k=0
        for P in pts:
            d,w,c,x,y=solve(P,True)
            work+=w
            count+=1
            k+=1
        cases[n]=k
    obj=dict(cases=cases,total=count,assignments=work,hashes={str(f.name):hashlib.sha256(f.read_bytes()).hexdigest() for f in [Path(__file__),Path(graphs.__file__)]})
    Path('checks.json').write_text(json.dumps(obj,indent=2))
    print(obj)

def gram(A):
    return det([[sum(a*b for a,b in zip(x,y)) for y in A] for x in A])

def prefixes(n,m):
    def f(rows,groups):
        if len(rows)==n-2:
            yield rows
            return
        for pattern in product(*(range(g+1) for g in groups)):
            if pattern[0]==0: continue
            row=tuple(x for g,h in zip(groups,pattern) for x in [1]*h+[-1]*(g-h))
            B=rows+[row]
            if gram(B)*(1<<m) < n**len(B): continue
            yield from f(B,[a for g,h in zip(groups,pattern) for a in (h,g-h) if a])
    if n==2: yield []
    else: yield from f([(1,)*n],[n])

def optimize(n):
    work=cnt=m=0
    best=0
    while True:
        for A in prefixes(n,m):
            d,w,c,x,y=solve(A)
            if d>best:
                best=d
                rows=A+[x,y]
            work+=w
            cnt+=1
        if best*best*(1<<m)>=n**n: break
        m=1 if m==0 else m*2
    obj=dict(n=n,m=m,D=best,work=work,tested=cnt,rows=rows)
    Path('ext'+str(n)+'.json').write_text(json.dumps(obj))
    print(n,m,best,cnt,work,flush=True)
if __name__=='__main__':
    if sys.argv[2]=='check': check()
    else:
        for n in map(int,sys.argv[2:]): optimize(n)
~~~

## engine_check.py

Compare the rectangle polynomials with traversal. The display of inverse roots uses floating point. The coefficient comparisons are exact.

~~~python
import sys,hashlib,json
from pathlib import Path
from itertools import product
from collections import Counter
sys.path.insert(0,sys.argv[1])
import graphs
digest=lambda:hashlib.sha256(Path(graphs.__file__).read_bytes()).hexdigest()
h=digest()
def neighbors(x,y): return ((x-1,y),(x+1,y),(x,y-1),(x,y+1))
def csp(w,s,y,r):
    start=y
    end=s*w+r
    adj=[[a*w+b for a,b in neighbors(i//w,i%w) if 0<=a<=s and 0<=b<w] for i in range((s+1)*w)]
    # Inspect the verified separator counts at each reachable length.
    layers=[[(start,1<<start)]]
    rules=[]
    for i in range(len(adj)-1):
        table={}; arcs=[]
        for a,(v,M) in enumerate(layers[-1]):
            if v==end: continue
            for u in adj[v]:
                if M>>u&1: continue
                arcs.append([a,table.setdefault((u,M|(1<<u)),len(table))])
        if not table: break
        layers.append(list(table))
        rules.append(dict(scope=[i,i+1],allowed=arcs))
    p=dict(kind='graphs',domains=list(map(len,layers)),constraints=rules,order=list(range(len(layers))))
    result=graphs.solve(p);assert graphs.verify(p,result)
    counts=Counter()
    if start==end:counts[0]=1
    for i in range(1,len(layers)):
        count=sum(row[1] for row,(v,M) in zip(result['certificate']['tables'][i-1],layers[i]) if v==end)
        if count: counts[i]=count
    return counts,result['work']
def brute(w,s,y,r):
    C=Counter()
    def visit(p,seen):
        if p==(s,r):
            C[len(seen)]+=1
            return
        for q in neighbors(*p):
            if q not in seen and 0<=q[0]<=s and 0<=q[1]<w:visit(q,seen|{p})
    visit((0,y),set())
    return C
results={};work=0
for w in (2,3,4):
    best=None
    for s,y,r in product(range(w),repeat=3):
        if y>r or y+r>=w:continue
        C,L=csp(w,s,y,r);work+=L
        assert C==brute(w,s,y,r),(w,s,y,r,C,brute(w,s,y,r))
        results[str((w,s,y,r))]=dict(C)
        a,b=0.,1.
        for _ in range(60):
            z=(a+b)/2
            if sum(n*z**(i+1) for i,n in C.items())<1:a=z
            else:b=z
        cand=(1/b,s,y,r,dict(C))
        if best is None or cand[0]>best[0]:best=cand
    print(w,best,work,flush=True)
assert digest()==h
json.dump(dict(cases=results,work=work,sha=h),open('graph.json','w'),indent=2)
~~~

## split.py

Test the adaptive cuts on every eight-step word at three widths, then on 2,000 longer samples. Repeated vertices are allowed.

~~~python
from itertools import product
from collections import Counter
from random import Random
import json,hashlib
from pathlib import Path
def rng(P):return [max(t)-min(t) for t in zip(*P)]
def diam(P):return max(rng(P))
def split(P,w):
    D=diam(P)
    if D<=w:return [P]
    j=rng(P).index(D)
    X=[p[j] for p in P]
    if X.index(min(X))>X.index(max(X)):X=[-x for x in X]
    v=X.index(max(X));u=max(i for i in range(v) if X[i]==min(X))
    m=(min(X)+max(X))//2
    z=max(i for i in range(u,v) if X[i]==m)
    a=u+X[u:z+1].index(max(X[u:z+1]))
    b=a+X[a:v+1].index(min(X[a:v+1]))
    assert u<a<=b<v and 2*diam(P[u:a+1])>=w and 2*diam(P[b:v+1])>=w
    nodes=[0,u,a,b,v,len(P)-1]
    return [leaf for i,j in zip(nodes,nodes[1:]) if i<j for leaf in split(P[i:j+1],w)]
def check(P,w,t):
    leaves=split(P,w)
    for leaf in leaves[1:-1]:
        for p in (leaf[0],leaf[-1]):
            assert any(q in (min(C),max(C)) for q,C in zip(p,zip(*leaf)))
    assert all(diam(L)<=w for L in leaves)
    assert [P[0]]+[p for L in leaves for p in L[1:]]==P
    assert len(leaves)<=1+4*max(0,sum(2*diam(L)>=w for L in leaves)-1)
    if t:
        R=sum(sum(rng(P[i:i+t+1])) for i in range(0,len(P)-1,t))
        assert w*(len(leaves)-1)<=16*R
    return len(leaves)
moves=((0,1),(1,0),(-1,0),(0,-1))
def towalk(word):
    P=[(0,0)]
    for dx,dy in word:
        x,y=P[-1]
        P.append((x+dx,y+dy))
    return P
small={w:Counter(check(towalk(word),w,0) for word in product(moves,repeat=8)) for w in (1,2,3)}
random=Random(53)
big=Counter()
for i in range(2000):
    t=random.randrange(1,6)
    w=8*t
    x=random.choice(moves)
    seq=random.choices(moves+(x,)*(i%6),k=t*200)
    big[check(towalk(seq),w,t)]+=1
print(small,big)
out=dict(small=small,big=big,graphs=json.load(open('graph.json')),hashes={s:hashlib.sha256(Path(s).read_bytes()).hexdigest() for s in ['engine_check.py','split.py']})
json.dump(out,open('splits.json','w'))
~~~

## addition.py

Check inclusion of the sum of the two root sets in the combined root set on 119 small input pairs. Test the two translates separately for repeated triples of shapes (4, 2) and (6, 3).

~~~python
from tables import *
def plus(a,b):
    return tuple(tuple((x[i] if i<len(x) else 0)+(y[i] if i<len(y) else 0)
                       for i in range(max(len(x),len(y)))) for x,y in zip(a,b))
@lru_cache(None)
def leaders(t,p):
    v=tables(t)[::-1]
    u=basis(walk(t,v),p)[1]
    assert len(u)==actual(t)
    return {v[i] for i in u}
tested=strict=0
for n in range(2,6):
    p=int(sympy.nextprime(3*n*(n-1)))
    for k in range(1,n//2+1):
        for a in product(parts(k),repeat=3):
            for b in product(parts(n-k),repeat=3):
                t=plus(a,b)
                if len(tables(t))>120:continue
                x,y,z=(leaders(v,p) for v in (a,b,t))
                if not x or not y:continue
                grid={tuple(sorted(i+j)) for i in x for j in y}
                assert grid<=z and len(grid)>=len(x)+len(y)-1
                tested+=1
                strict+=int(len(z)>len(x)+len(y)-1)
print(tested,strict)

# Lists of sorted triples use the opposite order from vectors of cell counts.
def excess(x,y,z):
    first=max(y)
    last=min(x)
    left={tuple(sorted(u+first)) for u in x}
    right={tuple(sorted(last+v)) for v in y}
    assert left & right=={tuple(sorted(last+first))}
    assert left|right <= z
    return z-left-right
for k in (2,3):
    a=((2*k,k),)*3
    p=int(sympy.nextprime(3*(6*k)*(6*k-1)))
    x=leaders(a,p)
    z=leaders(plus(a,a),p)
    print(k,p,len(x),len(z),len(excess(x,x,z)))
~~~
