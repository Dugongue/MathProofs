"""Finite checks for the line-scheme constructions. Run with assertions enabled."""
from itertools import product, permutations, combinations
from collections import Counter


def projective(p, n):
    for i in range(n):
        for end in product(range(p), repeat=n-i-1):
            yield (0,)*i + (1,) + end


def belongs(pair, line, p):
    return (pair[0]*line[1]-pair[1]*line[0]) % p == 0


def check_gates(p):
    P1, P2 = list(projective(p, 2)), list(projective(p, 3))
    for x, y in product(range(p), repeat=2):
        for gate, desired in enumerate(((x+y) % p, (x-y) % p, x*y % p)):
            hits = []
            for a, b, c in P2:
                if not belongs((a, b), (1, x), p):
                    continue
                if not belongs((b if gate == 2 else a, c), (1, y), p):
                    continue
                for line in P1:
                    if belongs((a, (b+c,b-c,c)[gate]), line, p):
                        hits.append(line)
            assert hits == [(1, desired)]
    inp = []
    for x in P1:
        y = x[0], (x[1]-x[0]) % p
        for a, b, c in P2:
            if belongs((a, b), x, p) and belongs((b, c), y, p) and c == 0:
                inp.append(x)
    assert set(inp) == {(1, 0), (1, 1)} and len(inp) == 2


def check_matching(p):
    labels = [(1,0),(0,1),(1,1)]
    total = 0
    for choices in product(projective(p, 3), repeat=3):
        ways = 1
        for j in range(3):
            ways *= sum(all(belongs(tuple(choices[i][j]*v for v in labels[i]), target, p)
                            for i in range(3)) for target in projective(p, 2))
        total += ways
    assert total == len(list(permutations(range(3))))


def check_ranks():
    for s in range(1,6):
        for m in range(1,4):
            for ranks in product(range(m+3), repeat=s):
                if sum(ranks) != m*s:
                    continue
                cap = sum(x*y for x,y in combinations(ranks, 2))
                assert (cap >= s*(s-1)//2*m*m) == (len(set(ranks)) == 1)
    primes = [n for n in range(201,401) if all(n % i for i in range(2, n))]
    sums = Counter(x+y for x,y in combinations(primes, 2))
    w, k = sums.most_common(1)[0]
    assert len({i for pair in combinations(primes, 2) if sum(pair)==w for i in pair}) == 2*k


def check_power_vectors(p):
    # Two factors of dimension one, using M=3*5. Include bad characteristics.
    def multiply(a,b):
        c = [0]*15
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                c[(i+j)%15] += x*y
        return [v%p for v in c]
    for u,v in product(projective(p,2), repeat=2):
        w = multiply(u,v)
        for _ in range(8):
            assert any(w)
            w = multiply(w,w)


if __name__ == "__main__":
    for prime in (2,3,5,7):
        check_gates(prime)
        check_power_vectors(prime)
    for prime in (2,3):
        check_matching(prime)
    check_ranks()
    print("Gate fibres, Boolean boundary, matching counts and rank and power vector identities passed.")
