"""Finite diagnostics for the graph capacity prefix construction."""
from itertools import combinations, product
from math import comb
from fractions import Fraction
from random import Random

def rank(rows, p=None):
    basis = {}
    for row in rows:
        v = list(map(Fraction, row)) if p is None else [x % p for x in row]
        for j in sorted(basis):
            if v[j]:
                v = [a-v[j]*b for a,b in zip(v,basis[j])]
                if p is not None:
                    v = [a % p for a in v]
        j = next((j for j,x in enumerate(v) if x), None)
        if j is not None:
            if p is None:
                basis[j] = [a / v[j] for a in v]
            else:
                basis[j] = [(a*pow(v[j],-1,p)) % p for a in v]
    return len(basis)

for p,e in ((2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(7,1)):
    M = p**e
    for r in range(500):
        assert comb(r+M-1,M-1)%p == int(r%M==0)
    words = list(product(range(3), repeat=4))
    A = [[int(sum((x-y)**2 for x,y in zip(u,v))%M==0)
          for v in words] for u in words]
    assert rank(A,p) <= comb(4+2*M-2,4)
print("Prime-power indicators and fitting matrix ranks:",7)

def polyvalue(a,i):
    return sum(c*i**j for j,c in enumerate(a))

def poly_square(a):
    return [sum(x*y for j,x in enumerate(a) for k,y in enumerate(a) if j+k==s)
            for s in range(2*len(a)-1)]

rng = Random(54)
for _ in range(150):
    k = rng.randint(1,6)
    d = rng.randint(1,5)
    D = 2*d-1
    m = k+D
    vals = list(range(1,m+1))
    L = rng.randint(1,8)
    Q = 20
    P,P1 = [[[rng.randrange(Q) for j in range(d)] for i in range(L)] for b in range(2)]
    polys = [poly_square([x-y for x,y in zip(u,v)]) for u,v in zip(P,P1)]
    f = list(map(sum,zip(*polys)))
    assert any(f) and max(map(abs,f)) <= L*d*(Q-1)**2
    assert all(polyvalue(f,i)==sum((polyvalue(u,i)-polyvalue(v,i))**2
               for u,v in zip(P,P1)) for i in vals)
    basis = [[rng.randint(-5,5) for _ in range(D)] for _ in range(rng.randint(1,D))]
    t = rank(basis)
    if not t:
        continue
    groups = {}
    for i in vals:
        S = tuple(sorted([i]+rng.sample([x for x in vals if x!=i], k-1)))
        groups.setdefault(S,[]).append(i)
    w = {i:[polyvalue(b,i) for b in basis] for i in vals}
    assert all(rank([w[i] for i in vals if i not in g])==t for g in groups.values())
    assert sum(rank([w[i] for i in g]) for g in groups.values())>t
print("Integer projections, subspace ranks and deletion tests: 150")

Q = 2**16
B = 1+9*(Q-1)
assert Q**10>B**8
# Enumerate set partitions of eight points, no part larger than five.
def partitions(sets,n):
    if n==8:
        yield sets
        return
    for j,g in enumerate(sets):
        if len(g)<5:
            yield from partitions(sets[:j]+[g+[n]]+sets[j+1:],n+1)
    yield from partitions(sets+[[n]],n+1)

count = 0
for groups in partitions([],0):
    for zero in range(-1,8):
        largest = max(groups,key=len)
        if len(largest)>=3:
            assert len(set(range(8))-set(largest)-{zero})>=2
        else:
            assert sum(bool(set(g)-{zero}) for g in groups)>=4
        count += 1
print("Elementary partition and possible zero patterns:",count)

# Exhaustive maximum independent code via a clique search on distinguishable pairs.
def alpha2(V,dist):
    words = list(product(V,repeat=2))
    edges = [sum(1<<j for j,v in enumerate(words)
                 if any(dist(x,y) for x,y in zip(u,v))) for u in words]
    best = 0
    def visit(bits,chosen):
        nonlocal best
        best = max(best,chosen)
        free = bits
        colors = 0
        while free:
            colors += 1
            pool = free
            while pool:
                b = pool & -pool
                pool ^= b
                free ^= b
                pool &= ~edges[b.bit_length()-1]
        if colors+chosen<=best:
            return
        while bits.bit_count()+chosen>best:
            b = bits & -bits
            bits ^= b
            visit(bits & edges[b.bit_length()-1],chosen+1)
    visit((1<<len(words))-1,0)
    return best

# F = 5-cycle. The exact support sum over j=2 is 2*2+5=9.
def distinguish(x,y):
    if x<5 and y<5:
        return (x-y)%5 in (2,3)
    return min(x,y)>=5 and x!=y

assert alpha2(range(5),distinguish)==5
T = 11
assert alpha2(list(range(5,5+T))+list(range(5)),distinguish)==T*T
print("Square of five-cycle joined to 11 independent vertices: 121")
