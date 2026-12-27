"""Small exact geometry and numerical aggregation checks."""
from itertools import product
from math import sqrt
from random import Random


def geometry(r,d):
    L = 4*r+5
    cuts,lengths = set(),set()
    for i,j in product(range(r),repeat=2):
        P = 'E'+''.join('ENESEE' if a==i else 'EEEE' for a in range(r))
        Q = 'EENNWW'+''.join('WWWW' if a==j else 'WWSWNW' for a in reversed(range(r)))
        Q += 'NN'+'E'*(L-1)+'N'*(L-4)+'U'*(L*(d-2))
        cuts.add(len(P))
        lengths.add(len(P+Q))
        x = [0]*d
        seen = {tuple(x)}
        for c in P+Q:
            k,m = dict(E=(0,1),W=(0,-1),N=(1,1),S=(1,-1),U=(2,1))[c]
            x[k]+=m
            assert 0<=x[k]<=L
            seen.add(tuple(x))
        assert x==[L]*d
        assert len(P+Q)+1-len(seen)==(0 if i==j else 2)
    assert len(cuts)==len(lengths)==1


def matrices(w,rng):
    r = w+1
    indices = range(r)
    def rnd():
        return rng.choice([0,0,0,1,-1,1j,-1j])
    def make():
        return [[rnd() for _ in range(w)] for _ in range(w)]
    def update(v,M):
        return [sum(a*b for a,b in zip(v,c)) for c in zip(*M)]
    parts=[[make() for _ in indices] for _ in range(4)]
    vals={}
    for key in product(indices,repeat=4):
        v=[1]*w
        for k,T in zip(key,parts):
            v=update(v,T[k])
        vals[key]=abs(sum(v))
    for p in [0,1,2]:
        g={k:(int(x>0) if p==0 else x**p) for k,x in vals.items()}
        b={(i,j):sum(g[i,j,k,l] for k,l in product(indices,repeat=2))
           for i,j in product(indices,repeat=2)}
        C=(r-1)**p
        assert any(b[j,j]<=C*sum(b[i,j] for i in indices if i!=j)+1e-10 for j in indices)
        theta=1-1/(2*r*(1+C))
        lhs=sum(sqrt(g[i,i,j,j]) for i,j in product(indices,repeat=2))
        assert lhs<=theta**2*r*sqrt(sum(g.values()))+1e-9


if __name__=="__main__":
    for r,d in product(range(2,11),[2,3]):
        geometry(r,d)
    rng=Random(410)
    for w in [1,2,3]:
        for _ in range(30):
            matrices(w,rng)
    print("18 slot families and 270 weighted two-block cases passed")
