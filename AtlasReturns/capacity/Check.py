"""Exact finite tests for the common refinement capacity reduction."""
from itertools import combinations, permutations, product
from math import comb, factorial, prod

def compositions(n,q):
    if q==1:
        yield (n,)
    else:
        for i in range(n+1):
            for c in compositions(n-i,q-1):
                yield (i,)+c

def T(a):
    return factorial(sum(a))//prod(factorial(i) for i in a)

refinements=0
for q,hmax in [(2,6),(3,4),(4,3),(5,2)]:
    for h in range(1,hmax+1):
        n=q*((1<<h)-1)
        sizes=[1<<j for j in reversed(range(h)) for i in range(q)]
        assert T(sizes)<=(4*q)**n
        for c in compositions(n,q):
            rem=list(c)
            for a in sizes:
                j=next(i for i,z in enumerate(rem) if z>=a)
                rem[j]-=a
            assert not any(rem)
            refinements+=1
ratios=0
for q in range(2,5):
    for n in range(q,8):
        for k in range(1,5):
            for b in compositions(n*k,q):
                a=[i//k for i in b]
                s=[i%k for i in b]
                assert T(a)**k*T(s)*(4*n*(n+1))**(q*k)>=T(b)
                ratios+=1
print("Refinements, projection ratios",refinements,ratios)

# Enumerate all possible intersection sizes rather than all pairs of sets.
parities=0
for d in range(2,10):
    base=range(2*d+1)
    S=set(range(d))
    for j in range(d+1):
        Tset=set(range(d-j,2*d-j))
        assert len(S&Tset)==j
        bits=set()
        for x in combinations(base,d):
            u=set(x)
            p,q=len(S&u)%2,len(Tset&u)%2
            if p==q:
                bits.add(p)
            if len(bits)==2:
                break
        assert bits=={0,1}
        parities+=1
print("Intersection sizes",parities)

# Tiny model with ell=1. The size-of-edit promise needs larger ell.
# Other algebraic and symmetry statements use D>=n and D>=2 only.
pos=set(range(5))
v=[]
for i in range(5):
    for pair in combinations(sorted(pos-{i}),2):
        for a in permutations(sorted(pos-{i}-set(pair))):
            v.append((i,frozenset(pair),a))
assert len(v)==60
def acts(s,x):
    i,S,a=x
    return s[i],frozenset(s[j] for j in S),tuple(s[j] for j in a)
def odd(s):
    return sum(a>b for a,b in combinations(s,2))%2
group=[s for s in permutations(sorted(pos)) if not odd(s)]
assert {acts(s,v[0]) for s in group}==set(v)

cases=0
for complete in [True,False]:
    for c in range(3):
        def proj(x):
            return tuple(int(i<c) for i in sorted(range(2),key=x[2].__getitem__))
        def edge(x,y):
            i,S,a=x
            j,T,b=y
            if x==y:
                return False
            if i!=j:
                return len(S&T)%2==0
            return S!=T or complete or proj(x)==proj(y)
        nb={x:{y for y in v if edge(x,y)} for x in v}
        assert len({len(row) for row in nb.values()})==1
        for x,y in combinations(v,2):
            assert nb[x]&nb[y] and (set(v)-{x,y}-nb[x]-nb[y])
            if x[0]==y[0] and y not in nb[x]:
                assert x[1]==y[1] and proj(x)!=proj(y) and not complete
        for s in group:
            for x in v:
                assert {acts(s,y) for y in nb[x]}==nb[acts(s,x)]
        cases+=1
print("Small full graphs",cases)


sections=0
for b in range(3,10):
    slots=range(1,2**b)
    stars={i:{j for j in slots if not (i & -i) & j} for i in slots}
    assert all(i not in s and len(s)==2**(b-1)-1 for i,s in stars.items())
    for i,j in combinations(slots,2):
        assert len(stars[i]&stars[j])%2==1
        sections+=1
print("Odd hyperplane intersections",sections)
