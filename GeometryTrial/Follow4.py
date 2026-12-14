"""Unscored follow-up to N06. Run with Python 3.9+ and assertions on."""
from itertools import product

def reductions(p, bound):
    # All residues of parameter and initial point, including zero.
    result = {}
    for c, x in product(range(p), repeat=2):
        v = x
        mu = 1
        for m in range(1, bound + 1):
            mu = mu * 2 * v % p
            v = (v*v + c) % p
            if v != x:
                continue
            periods = {m}
            if mu:
                r = next(j for j in range(1, p) if pow(mu,j,p) == 1)
                periods.add(m*r)
                if p == 3:
                    periods.add(3*m*r)
            for n in periods:
                if 6 <= n <= bound:
                    result.setdefault(n, []).append((c,x,m,mu))
            break
    return result

def words(n):
    pairs = [(i,j) for i in range(n) for j in range(i)]
    for w in product(range(2), repeat=n):
        rotations = [w[i:] + w[:i] for i in range(n)]
        if len(set(rotations)) != n:
            continue
        def d(i,j):
            return next(k-1 for k in range(n) if rotations[i][k]!=rotations[j][k])
        yield tuple(d((i+1)%n,(j+1)%n)-d(i,j) for i,j in pairs)

def reduced_targets(p, n, candidates):
    targets = set()
    for c,x,m,mu in candidates:
        w = [x]
        while len(w) < n:
            w.append((w[-1]**2+c)%p)
        z = tuple((w[i]+w[j])**2%p for i in range(n) for j in range(i))
        if 0 not in z:
            targets.add(z)
    return targets

def certificate(p, n, candidates):
    squares = {j*j%p for j in range(1,p)}
    C = {tuple(pow(t,a,p) for a in e) for e in words(n) for t in squares}
    T = reduced_targets(p,n,candidates)
    M = {tuple(i*j%p for i,j in zip(a,b)) for a in C for b in C}
    four_hits = {z for z in T if any(
        tuple(i*pow(j,-1,p)%p for i,j in zip(z,v)) in M for v in M)}
    print("test",p,"single",len(C),"double",len(M),"targets",len(T),"four hits",len(four_hits))
    if p == 7:
        # Independent size of the full product, using logs with base 2.
        logs = {pow(2,j,p):j for j in range(3)}
        A = {tuple(logs[t] for t in v) for v in M}
        B = {bytes((x+y)%3 for x,y in zip(a,b)) for a in A for b in A}
        assert len(B) == 221233
        assert not {bytes(logs[t] for t in z) for z in T} & B
        print("full product at 7",len(B))
    return four_hits

if __name__ == "__main__":
    primes = [3,5,7,11,13,17,19]
    tables = {p:reductions(p,18) for p in primes}
    for p in primes:
        print("good prime",p,"periods",sorted(tables[p]))
    assert tables[3] == {6:[(0,1,1,2)]}
    # The local Taylor argument also rules out 6 at good 3.
    forced = {n:{2,3}|{p for p in primes if n not in tables[p]} for n in range(6,19)}
    print("survivors",[(k,sorted(v)) for k,v in forced.items() if len(v)<=4])
    assert {k:v for k,v in forced.items() if len(v)<=4} == {6:{2,3,5}}
    for p, expected in [(7,0),(11,3),(13,0)]:
        hits = certificate(p,6,tables[p][6])
        assert len(hits) == expected
