"""Finite checks for the one-face comparison, Python 3.10+."""
from fractions import Fraction as Q
from itertools import combinations
from math import sqrt


def path(edges, active, left, right):
    seen = left & active
    while True:
        old = seen
        for i,j in edges:
            e=(1<<i)|(1<<j)
            if e & active == e and e & seen:
                seen |= e
        if seen & right:
            return True
        if old == seen:
            return False


def tables():
    cycle = [(i, (i+1)%4) for i in range(4)]
    extra = [e for e in combinations(range(6), 2) if e not in [(0,1),(1,2),(2,3),(0,3)]]
    result=set()
    for mask in range(1<<len(extra)):
        graph=cycle+[e for j,e in enumerate(extra) if mask>>j & 1]
        graph += [(i,6) for i in range(4)]
        table = tuple(path(graph,48+(f<<6)+c,16,32)
                      for f in (0,1) for c in range(16))
        result.add(table)
    return result


def verify_tables():
    cases=tables()
    for p in (Q(3,5),Q(2,3)):
        q = Q(2,5)
        u = p*(1-p)
        a=(min(1+p,1/p)+(1-2*p)*q)/(2*u)
        best=[]
        for t in cases:
            if len(set(t))==1:
                continue
            dp=dq=0
            for i in range(16):
                k=i.bit_count()
                w=p**k*(1-p)**(4-k)
                dp+=w*(k-4*p)/u*((1-q)*t[i]+q*t[16+i])
                dq+=w*(t[16+i]-t[i])
            assert dp >= 4*a*dq
            if dp==4*a*dq:
                best.append(t)
        assert len(best)==2
        assert not all(x<=y for x,y in zip(*best))
        assert not all(x>=y for x,y in zip(*best))
        for t in best:
            for j in range(4):
                shared=[1<<j,1<<((j+1)%4)]
                exclusive=[1<<i for i in range(4) if 1<<i not in shared]
                assert any(all(not t[k+v] and t[k+v+sum(shared)] for k in (0,16))
                           and any(t[v+x]!=t[16+v+x] for x in shared)
                           for v in exclusive)
    print(len(cases),"exterior response tables from 2048 graphs")


def squares(n):
    W=n+1
    N=W**2
    edges=[]
    for y in range(W):
        for x in range(W):
            k=x+y*W
            if x<n:
                edges.append((k,k+1))
            if y<n:
                edges.append((k,k+W))
            if x<n and y<n:
                edges.extend((i,N+y*n+x) for i in (k,k+1,k+W,k+W+1))
    left=sum(1<<(i*W) for i in range(W))
    counts={}
    for m in range(1<<(N+n*n)):
        if path(edges,m,left,left<<n):
            pair=((m%(1<<N)).bit_count(),(m>>N).bit_count())
            counts[pair]=counts.get(pair,0)+1

    def der(t,k,l):
        return ((k*t**(k-1)*(1-t)**l if k else 0)-
                (l*t**k*(1-t)**(l-1) if l else 0))

    def f(p,q):
        h=dp=dq=0
        for (i,j),c in counts.items():
            a=p**i*(1-p)**(N-i)
            b=q**j*(1-q)**(n*n-j)
            h+=c*a*b
            dp+=c*der(p,i,N-i)*b
            dq+=c*a*der(q,j,n*n-j)
        return h,dp,dq

    def sim(g,a=0,b=1,m=8):
        if m==8:
            return (b-a)*sum(w*g(a+i*(b-a)/4) for i,w in enumerate((7,32,12,32,7)))/90
        return ((b-a)/(3*m))*(g(a)+g(b)+sum((4 if i%2 else 2)*g(a+(b-a)*i/m)
                                             for i in range(1,m)))
    def s(p):
        return sqrt(p*(1-p))

    def local(p):
        def inner(q):
            _,dp,dq=f(p,q)
            a=(min(1+p,1/p)+(1-2*p)*q)/(2*s(p)**2)
            assert dp>=a*dq-1e-12
            return s(p)*(dp-a*dq)
        return sim(inner)

    def edge(p):
        z=min(1+p,1/p)/(2*s(p))
        return (z+(1-2*p)/(2*s(p)))*f(p,1)[0]-z*f(p,0)[0]

    def integral(g):
        r=(sqrt(5)-1)/2
        return sim(g,.5,r,100)+sim(g,r,.75,100)

    def avg(p):
        return s(p)*sim(lambda q:f(p,q)[0])
    first=integral(local)
    second=avg(.75)-avg(.5)-integral(edge)
    assert abs(first-second)<1e-10 and first>0
    print("side",n,"integrated defect",round(first,9))


if __name__=="__main__":
    verify_tables()
    squares(1)
    squares(2)
