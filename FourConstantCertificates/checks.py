"""Finite regression tests. Run with Python 3.10 or later."""
from itertools import product
from collections import Counter, defaultdict
from fractions import Fraction
from math import exp, ceil, sqrt, comb


def heat():
    for k in range(6, 31):
        d = 2**k
        M = ceil(d*sqrt(k))
        def ratio(j):
            return exp(-(j*(j+d-2)-(d-1))/d**2)/(1-2/d)
        assert ratio(3) <= 1 and ratio(M+1) <= 1/d
        assert exp(1/d)/(1-2/d) <= 1+4/d
    # Sphere fourth moment, first-coordinate and mixed terms
    for d in range(2, 32):
        assert Fraction(3*d+d*(d-1), d*(d+2)) == 1
    print("Heat inequalities through k = 30")


def crossing(n, star):
    w = n+1
    sites = list(product(range(w), repeat=2))
    adj = [[j for j,(u,v) in enumerate(sites)
            if 0 < (max(abs(x-u),abs(y-v)) if star else abs(x-u)+abs(y-v)) <= 1]
           for x,y in sites]
    counts = Counter()
    for mask in range(1 << len(sites)):
        reached = {i for i in range(w) if mask >> i & 1}
        todo = list(reached)
        while todo:
            i = todo.pop()
            for j in adj[i]:
                if j not in reached and mask >> j & 1:
                    reached.add(j)
                    todo.append(j)
        if any(i >= w*n for i in reached):
            counts[mask.bit_count()] += 1
    return counts


def squares():
    for n in (1,2,3):
        a,b = crossing(n,False),crossing(n,True)
        N = (n+1)**2
        assert all(a[i]+b[N-i] == comb(N,i) for i in range(N+1))
        def below(p):
            return 2*sum(c*p**i*(1-p)**(N-i) for i,c in a.items()) < 1
        l,r = Fraction(0),Fraction(1)
        for _ in range(20):
            h = (l+r)/2
            if below(h):
                l = h
            else:
                r = h
        print("Square", n, "median in", l, r)


def path(word,d):
    p = [0]*d
    yield tuple(p)
    for i in word:
        p[i//2] += (-1)**(i%2)
        yield tuple(p)


def span(p):
    return max(max(c)-min(c) for c in zip(*p))


def split(p,m):
    D = span(p)
    if D < 4*m:
        return [p]
    x = next(c for c in zip(*p) if max(c)-min(c)==D)
    if x.index(min(x)) > x.index(max(x)):
        x = tuple(-v for v in x)
    a,b = x.index(min(x)),x.index(max(x))
    r = x.index(min(x)+D//2,a,b+1)
    v = min(range(r,b+1),key=x.__getitem__)
    u = max(range(a,v+1),key=x.__getitem__)
    assert r<=u<=v and min(span(p[a:u+1]),span(p[v:b+1]))>=2*m
    cuts = sorted(set([0,a,u,v,b,len(p)-1]))
    return [leaf for i,j in zip(cuts,cuts[1:]) for leaf in split(p[i:j+1],m)]


def exposed(p,i):
    return any(c[i] in (min(c),max(c)) for c in zip(*p))


def walks(d,n):
    groups = defaultdict(list)
    counts = Counter()
    for w in product(range(2*d),repeat=n):
        p = list(path(w,d))
        if span(p)>=4:
            leaves = split(p,1)
            assert len(leaves)<=4*sum(span(q)>=2 for q in leaves)-3
            assert all(exposed(q,-1) and exposed(t,0) for q,t in zip(leaves,leaves[1:]))
            assert all(span(q)<4 for q in leaves)
            counts['cuts'] += 1
        if len(set(p))!=len(p):
            continue
        counts['simple'] += 1
        x,y = list(zip(*p))[:2]
        if min(x)==0 and max(x)<=2*x[-1] and min(y)==y[-1] and span(p)<8:
            groups[x[-1]].append((w,-y[-1]))
    seen = set()
    for a,group in groups.items():
        for (u,h),(v,_) in product(group,repeat=2):
            # Reverse the word and reflect the first two axes.
            w = u+(3,)+tuple(i if i<4 else i^1 for i in reversed(v))
            p = list(path(w,d))
            x,y = list(zip(*p))[:2]
            assert len(set(p))==len(p) and span(p)<16
            assert min(x)==0 and max(x)==x[-1]==2*a
            assert [i for i in range(len(w)) if y[i]==-h and y[i+1]==-h-1]==[len(u)]
            assert (w,h) not in seen
            seen.add((w,h))
    assert counts['simple']=={2:2172,3:16926}[d]
    print("Dimension",d,counts,"pairs",len(seen))


if __name__=="__main__":
    heat()
    squares()
    walks(2,7)
    walks(3,6)
