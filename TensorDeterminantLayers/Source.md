# Counting comparisons of truncated polynomial multiplication tensors

The two Python files below extend the Universal Engine with the problem kind `tensor_lengths`. Use Python 3.11 or later and NumPy. Save the two blocks under their indicated names alongside the modules from *Two executable additions to the Universal Engine* and *Executable extensions for tensor determinants*, with the base engine modules. The tests also use the earlier test_bracket helpers for independent changes of basis.

The input is a JSON object with keys `kind`, `p`, `shape`, `A`, `B` and optionally `target`. Use a prime and three positive dimensions, then two row-major lists in input, input, output order with residues from zero to one less than the prime. The default target is the all-one determinant triple. The implementation requires the sixth power of the product of the prime and the largest dimension to be below two to the sixtieth power for integer arithmetic. The theorem over fixed finite fields has no such restriction.

Run `python tensor_lengths.py solve problem.json` and inspect `evidence.test.fibers`. Each row contains three determinants and the number of comparisons. If neither tensor is recognized, the previous automatic solver takes over and may use exponential time. Verification recomputes the result.

## Checks

Run `python check_lengths.py` with assertions enabled. Five processes test 21 independently rebased examples over the fields of orders 2, 3, 5 and 7, then compare incompatible lists of the same dimension. Eight small cases compute the full automorphism determinant distribution independently by enumerating all generator substitutions. On the other examples the expected counts use the formula and known frame changes. These finite checks do not certify the general theorem.

For instance, for lengths 2 and 3 in characteristic three over the prime field, the total is 688747536. One can obtain this directly from 2916 automorphisms and two independent unit groups of order 486.

## tensor_lengths.py

~~~python
"""Truncated polynomial tensors with independent truncation lengths."""
from itertools import product, groupby
from collections import Counter
from math import prod, factorial
import json, sys
import numpy as np
import tensor_auto as ta
from tensor_auto import b,tc,flatten,project

def ppart(s,p):
    t=1
    while s%(t*p)==0:t*=p
    return t

def profile(S,p):
    d=prod(S)
    D=Counter({1:1})
    for s,block in groupby(S):
        m=len(list(block))
        t=ppart(s,p)
        a=sum(x<s and x<=t for x in S)
        h=list(S)
        h.remove(s)
        bad=prod(1+(x-1)//t for x in h)-1-sum(x>t for x in h)
        free=d-1-len(S)-bad+a
        E=d*(s-1)//2
        C=Counter()
        if s==t:
            for u in range(1,p):
                C[pow(u,E,p)]+=tc.gl(m,p)//(p-1)
        else:
            sign=pow(-1,(d//s)*(s-1)//2,p)
            for u in range(1,p):
                for v in ([1,sign] if m>1 else [1]):
                    C[v*pow(u,E,p)%p]+=(p-1)**(m-1)*(factorial(m)//(2 if m>1 else 1))
        R=Counter()
        for x,n in D.items():
            for y,k in C.items():R[x*y%p]+=n*k*p**(free*m)
        D=R
    return D

def lift(x,s,J,p):
    t=ppart(s,p)
    for r in range(2,len(J)):
        if not b.power(x,s,p).any():return x
        j=s+t*(r-1)
        if j>=len(J):break
        A=b.power(x,s-t,p)
        Z=[A @ b.power(y,t,p)%p*(s//t)%p for y in J[r]]
        F=J[j+1] if j+1<len(J) else []
        M=np.stack([*Z,*F,b.power(x,s,p)])
        K=b.kernel(M.reshape(len(M),-1).T,p)
        if not K[-1].any():return
        c=K[:,np.flatnonzero(K[-1])[0]]
        x=(x+b.lin(c[:len(Z)]*pow(int(c[-1]),-1,p)%p,J[r],p))%p
    if not b.power(x,s,p).any():return x

def basis(C,p):
    d=len(C)
    z=p
    while z<d:z*=p
    J=[C,b.restrict(np.array([b.power(x,z,p) for x in C]),C,p)]
    if len(J[1])!=d-1:return
    while True:
        W=b.span((J[1][:,None] @ J[-1]%p).reshape(-1,d,d),p)
        if not len(W):break
        if len(W)>=len(J[-1]):return
        J.append(W)
    G=[];L=list(J[2]) if len(J)>2 else []
    for v in J[1]:
        if len(b.span(np.stack(L+[v]),p))>len(L):G.append(v);L.append(v)
    e=len(G)
    if not e or 2**e>d:return
    S=[];chosen=[];V=[]
    for s in range(2,d+1):
        if d%(prod(S)*s):continue
        for a in product(range(p),repeat=e):
            if next((u for u in a if u),0)!=1:continue
            if len(b.rows(np.array(V+[a]),p)[0])<=len(V):continue
            y=lift(b.lin(a,G,p),s,J,p)
            if y is None:continue
            V.append(a);S.append(s);chosen.append(y)
            if d%prod(S):return
            if len(V)==e:break
        if len(V)==e:break
    if len(S)!=e or prod(S)!=d:return
    W=[b.eye(d)]
    for x,s in zip(chosen,S):
        W=[w @ b.power(x,r,p)%p for w in W for r in range(s)]
    if len(b.span(np.stack(W),p))==d:return S,W

def identify(T,p):
    d=len(T)
    if T.shape!=(d,d,d) or d<2:return
    if any(len(b.rows(flatten(T,i),p)[0])<d for i in range(3)):return
    C=ta.centroid(T,p)
    if len(C)!=d:return
    res=basis(C,p)
    if not res:return
    S,W=res
    frames=[]
    for i in range(3):
        if i==0:H=np.array(W)
        else:
            R=b.leftinv(flatten(T,i).T,p)
            H=np.array([flatten(project(T,0,w,p),i) @ R.T%p for w in W])
        # A cyclic vector in the dual module is detected by the last monomial.
        j=int(np.flatnonzero(H[-1].any(axis=1))[0])
        U=H[:,j,:].T
        if not tc.det(b.flat(U),p):return
        frames.append(U)
    V=T
    for i,u in enumerate(frames):V=project(V,i,u.T,p)
    z=b.leftinv(V[:,:,0].T,p)[:,-1]
    F=sum(int(a)*w for a,w in zip(z,W))%p
    frames[0]=F.T @ frames[0]%p
    dets=[tc.det(b.flat(x),p) for x in frames]
    if not all(dets):return
    return S,(dets[0],dets[1],pow(dets[2],-1,p))

def parse(P):
    if P['kind']!='tensor_lengths' or set(P)-{'kind','A','B','p','shape','target'}:raise ValueError()
    p,dims,T=tc.parse(dict(P,kind='tensor_count'))[:3]
    if max(dims)**6*p**6>=2**60:raise ValueError('integer range')
    return p,dims,T

def solve(P):
    p,dims,T=parse(P)
    A,B=[identify(np.array(P[k],dtype=np.int64).reshape(dims),p) for k in ('A','B')]
    if not A and not B:return ta.solve(dict(P,kind='tensor_auto'))
    C=Counter()
    if A and B and A[0]==B[0]:
        d=dims[0]
        z=tuple(y*pow(x,-1,p)%p for x,y in zip(A[1],B[1]))
        for h,n in profile(A[0],p).items():
            for u,v in product(range(1,p),repeat=2):
                C[tc.mul(z,tuple(pow(w,d,p)*h%p for w in (u,v,u*v)),p)]+=n*p**(2*d-2)
    return dict(answer=bool(C[T]),total=sum(C.values()),count=C[T],
                fibers=[list(k)+[C[k]] for k in sorted(C)],certificate=[A,B])

def recognizes(P):
    try:parse(P);return True
    except (KeyError,TypeError,ValueError):return False

def bounds(P):
    p,dims,target=parse(P)
    return dict(law='power lifting and automatic fallback',shape=dims)

def verify(P,R):
    try:return json.dumps(solve(P),sort_keys=True)==json.dumps(R,sort_keys=True,allow_nan=False)
    except (KeyError,TypeError,ValueError,IndexError,ArithmeticError):return False

def register():
    import sys
    e=ta.register()
    if e.MODULES.setdefault('tensor_lengths',sys.modules[__name__]) is not sys.modules[__name__]:
        raise ValueError('existing tensor_lengths module')
    return e

if __name__=='__main__':raise SystemExit(register().main())
~~~

## check_lengths.py

~~~python
from tensor_lengths import *
from test_bracket import act,rand,flat,rng

def make(S):
    d=prod(S)
    A=np.zeros((d,d,d),dtype=np.int64)
    M=list(product(*(range(s) for s in S)))
    for i,a in enumerate(M):
        for j,c in enumerate(M):
            if all(x+y<s for x,y,s in zip(a,c,S)):A[i,j,i+j]=1
    return A

def brute(A,S,p):
    d=len(A)
    def options(s):
        for a in product(range(p),repeat=d-1):
            m=b.lin(a,A[1:],p)
            if not b.power(m,s,p).any():yield [b.power(m,i,p) for i in range(s)]
    R=Counter()
    for F in product(*(options(s) for s in S)):
        U=[b.eye(d)[0]]
        for powers in F:U=[u @ x%p for u in U for x in powers]
        v=tc.det(flat(np.stack(U)),p)
        if v:R[v]+=1
    return R

def run(i):
    rng.seed(501+i)
    engine=register()
    cases=[[(2,[2,2]),(2,[2,3]),(2,[2,2,2]),(2,[3,4])],
           [(3,[2,2]),(3,[2,3]),(3,[3,3]),(3,[2,6])],
           [(5,[2,2]),(5,[2,3]),(5,[3,3]),(5,[3,4])],
           [(7,[2]),(7,[3]),(7,[2,3]),(7,[2,2,2]),(7,[2,4])],
           [(3,[4]),(3,[2,4]),(3,[2,2,3]),(3,[3,4])]]
    for p,S in cases[i]:
        d=prod(S)
        A=make(S)
        g=[rand(d,p) for _ in range(3)]
        B=act(A,g,p)
        P=dict(kind='tensor_lengths',p=p,shape=[d]*3,A=flat(A),B=flat(B))
        r=engine.solve(P)
        assert engine.verify(P,r)
        a=r['evidence']['test']
        assert a['certificate'][0][0]==S==a['certificate'][1][0]
        small=p**((d-1)*len(S))<70000
        H=brute(A,S,p) if small else profile(S,p)
        assert H==profile(S,p),(S,p,H,profile(S,p))
        z=tuple(tc.det(flat(x),p) for x in g)
        R=Counter()
        for h,n in H.items():
            for u,v in product(range(1,p),repeat=2):
                R[tc.mul(z,tuple(pow(w,d,p)*h%p for w in (u,v,u*v)),p)]+=n*p**(2*d-2)
        assert a['fibers']==[list(k)+[R[k]] for k in sorted(R)],(a,R)
        print(i,p,S,small,a['total'],a['count'],flush=True)
    T=make([2,3])
    P=dict(kind='tensor_lengths',p=p,shape=[6]*3,A=flat(T),B=flat(make([6])))
    assert engine.solve(P)['evidence']['test']['total']==0

if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(5) as pool:list(pool.map(run,range(5)))
~~~
