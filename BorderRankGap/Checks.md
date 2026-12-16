# Finite checks

[Main proof](README.md)

The following Python 3 script uses the standard library. Run it without optimization so that assertions remain active. It checks the cover decompositions and independent-set counts, the normalized compression identity for rational matrices, the edge determinant calculation and the explicit gap arithmetic. The limit argument and the hardness reduction are proved in the main text.

~~~text
Nonempty labelled simple graphs through six vertices 33861
Bilinear tests on exact rational kernel bases 224
Edge determinant evaluations 2401
Gap arithmetic passed
~~~

~~~python
"""Finite checks for the graph tensor and the compression identity. Python 3."""
from itertools import combinations
from fractions import Fraction
from random import Random
from collections import Counter

def check_graphs():
    total = 0
    for n in range(2,7):
        pairs=list(combinations(range(n),2))
        subsets=sorted(range(1<<n),key=int.bit_count)
        for bits in range(1,1<<len(pairs)):
            edges=[p for i,p in enumerate(pairs) if (bits>>i)&1]
            m=len(edges)
            cover=next(S for S in subsets if all((S>>a|S>>b)&1 for a,b in edges))
            alpha=next(S.bit_count() for S in reversed(subsets)
                       if not any(S>>a & S>>b & 1 for a,b in edges))
            assert cover.bit_count()+alpha==n
            original=Counter()
            answer=Counter()
            corrections={}
            for i,(a,b) in enumerate(edges):
                original.update([(a,i,i),(b,i,i),(b,m,i)])
                rows=[i] if cover>>b&1 else [i,m]
                answer.update((v,j,i) for v in (a,b) for j in rows)
                v,sign=(b,1) if cover>>b&1 else (a,-1)
                corrections.setdefault(v,[]).append((i,sign))
            for v,terms in corrections.items():
                for i,sign in terms:
                    answer[v,m,i]+=sign
            assert all(answer[key]==value for key,value in original.items())
            assert all(original[key]==value for key,value in answer.items())
            assert len(original)==3*m and len(corrections)==n-alpha
            total+=1
    print("Nonempty labelled simple graphs through six vertices",total)

def mm(A,B):
    cols=list(zip(*B))
    return [[sum(x*y for x,y in zip(row,col)) for col in cols] for row in A]

def compression():
    # P=[I U], Q=[I-U V; V], p=[-w V,w(I-V U)].
    rng=Random(31)
    def mat(n,m):return [[rng.randrange(-4,5) for _ in range(m)] for _ in range(n)]
    def comp(A):return [[int(i==j)-x for j,x in enumerate(row)] for i,row in enumerate(A)]
    def left(A,d):return [[x*y for x,y in zip(row,d)] for row in A]
    def annihilator(A,n):
        R=[[Fraction(x) for x in row] for row in A]
        piv=[]
        for j in range(n):
            i=len(piv)
            p=next((p for p in range(i,len(R)) if R[p][j]),None)
            if p is None:continue
            R[i],R[p]=R[p],R[i]
            R[i]=[v/R[i][j] for v in R[i]]
            for t in range(len(R)):
                if t!=i and R[t][j]:
                    R[t]=[x-R[t][j]*y for x,y in zip(R[t],R[i])]
            piv.append(j)
        for j in range(n):
            if j not in piv:
                v=[0]*n
                v[j]=1
                for i,t in enumerate(piv):v[t]=-R[i][j]
                yield v
    count=0
    for m in range(1,8):
        for k in range(1,5):
            U,V,w=mat(m,k),mat(k,m),mat(1,k)
            P=[a+b for a,b in zip(comp([[0]*m for _ in range(m)]),U)]
            Q=comp(mm(U,V))+V
            p=[[-x for x in mm(w,V)[0]]+mm(w,comp(mm(V,U)))[0]]
            assert not any(map(any,comp(mm(P,Q)))) and not any(mm(p,Q)[0])
            K=comp(mm(Q,P))
            L=list(annihilator([[x*y for x,y in zip(p[0],col)] for col in zip(*K)],m+k))
            assert len(L)>=m
            for y,t in combinations(L,2):
                def product(a,b):
                    return mm(mm(left(p,a),Q),mm(left(P,b),Q))
                assert product(y,t)==product(t,y)
                count+=1
    print("Bilinear tests on exact rational kernel bases",count)

if __name__=="__main__":
    check_graphs()
    compression()
    assert (4+Fraction(53,52))/5==Fraction(261,260)
    for a,b,c,d in __import__('itertools').product(range(-3,4),repeat=4):
        assert (b-a)*(c+d)-(d-c)*(a+b)==2*(b*c-a*d)
    print("Edge determinant evaluations",7**4)
    print("Gap arithmetic passed")
~~~
