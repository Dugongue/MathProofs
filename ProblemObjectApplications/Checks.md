# Reproducible checks

Use Python 3.11 or later with assertions enabled. All files use the standard library. The final two modules reproduce the Engine routines used by the small tests, with abbreviated module descriptions.

Save this document as `Checks.md` and run the following snippet from its directory to create the files. It refuses to overwrite existing files.

~~~python
from pathlib import Path
text = Path("Checks.md").read_text(encoding="utf8")
for name in ['ratings', 'eight', 'check_books', 'check_graph', 'check_geometry', 'PowerChecks', 'arithmetic', 'graphs']:
    body = text.split("## " + name + ".py\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name + ".py", "x", encoding="utf8", newline="\n") as out:
        out.write(body + "\n")
~~~

Run the following commands in the resulting directory. The layer enumeration in the third command is the longest test.

~~~text
python -B ratings.py
python -B eight.py
python -B check_books.py
python -B check_graph.py graphs.py
python -B check_geometry.py
python -B PowerChecks.py
python -B -c "import PowerChecks, arithmetic; assert PowerChecks.check_arithmetic(arithmetic) == 1055"
~~~

The [overview](README.md) distinguishes proof computations from test examples.

## ratings.py

~~~python
"""An exact obstruction and limitation test for proper book games."""
from math import comb, perm
from fractions import Fraction as Q
from functools import cache


def partitions(n, cap):
    if n == 0:
        yield ()
    for a in range(min(n, cap), 0, -1):
        for p in partitions(n-a, a):
            yield (a,)+p


def avoid(a, h):
    """Probability a permutation of the guesses misses a fixed page word."""
    counts = [1]
    for x, y in zip(a, h):
        nex = [0]*(len(counts)+min(x, y))
        for j in range(min(x, y)+1):
            coeff = comb(x, j)*perm(y, j)
            for i, c in enumerate(counts):
                nex[i+j] += c*coeff
        counts = nex
    return sum(Q((-1)**j*c, perm(sum(a), j)) for j, c in enumerate(counts))


def probability(a, h):
    @cache
    def mean(rest, slots):
        if len(slots) == len(a):
            return avoid(a, slots)
        return sum(mean(rest[:j]+rest[j+1:], slots+(x,))*rest.count(x)
                   for j, x in enumerate(rest) if j == 0 or x != rest[j-1])/len(rest)
    return mean(h, ())


def barrier(k, q, n):
    v = q-k
    d, r = divmod(n, v)
    h = (d+1,)*r + (d,)*(v-r)
    cases = [(probability(a, h)*(v-len(a)+1)/k, a)
             for a in partitions(n, n) if len(a) <= v]
    return max(cases)


def rate(k, q, n):
    """Either a universal obstruction, a balanced barrier, or an undecided gap."""
    if not (k >= 1 and q > k and n >= 1):
        raise ValueError("Expected k >= 1, q > k, n >= 1")
    v = q-k
    score, witness = barrier(k, q, n)
    if score <= 1:
        return "barrier", score, witness
    histograms = [p+(0,)*(v-len(p)) for p in partitions(n, n) if len(p) <= v]
    for a in [witness]+[p for p in partitions(n, n) if len(p) <= v and p != witness]:
        ratio = min(probability(a, h) for h in histograms)*(v-len(a)+1)/k
        if ratio > 1:
            return "impossible", ratio, a
    return "undecided", None, None


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for q, n, ratio in ((8,5,Q(11,12)), (9,6,Q(15,14)), (9,7,Q(6,7)),
                        (10,7,Q(19,16)), (10,8,Q(1)), (11,9,Q(9,8)), (11,10,Q(80,81))):
        tag, value, witness = rate(2,q,n)
        print(q, n, tag, value, witness)
        assert value == ratio and tag == ("impossible" if ratio > 1 else "barrier")
~~~

## eight.py

~~~python
"""Independent matching replay of Zhai, Theorem 6.2."""
from itertools import product


def mul(a, b):
    # Binary polynomial basis modulo X^3 + X + 1.
    c = 0
    while b:
        if b & 1:
            c ^= a
        b >>= 1
        a <<= 1
        if a & 8:
            a ^= 11
    return c


def covers(edges):
    owners = {}

    def augment(e, seen):
        for v in e:
            if v not in seen:
                seen.add(v)
                if v not in owners or augment(owners[v], seen):
                    owners[v] = e
                    return True
        return False

    return all(augment(e, set()) for e in edges)


def check():
    colors = range(8)
    cells = [(x, y) for x in colors for y in colors if x != y]
    full = (1 << len(cells))-1
    keep = [[sum(1 << i for i, (x,y) in enumerate(cells)
                 if z not in (x, y, x ^ mul(a, x ^ y))) for z in colors]
            for a in range(2,8)]
    checked = {0}
    for z in product(colors, repeat=6):
        mask = full
        for row, c in zip(keep, z):
            mask &= row[c]
        if mask in checked:
            continue
        edges = [(x, y+8) for i, (x,y) in enumerate(cells) if (mask >> i) & 1]
        if not covers(edges):
            raise AssertionError(z)
        checked.add(mask)
    print("All", 8**6, "page vectors passed.")


if __name__ == "__main__":
    check()
~~~

## check_books.py

~~~python
"""Integer proofs for Books.md. Python 3.10+ with assertions on."""
from itertools import product
from math import comb


def minimum_size(k):
    return 1 + sum(i**i for i in range(1, k+1))


def projections(k, limit):
    # Lower bounds using slices alone, independently of the initial segment theorem.
    f = [0] + [1]*limit
    infinity = (k+1)*limit+1
    for _ in range(2, k+1):
        cost = [0] + [infinity]*limit
        g = [0] + [infinity]*limit
        for cap in range(1, limit+1):
            unit = f[cap]
            for t in range(cap, limit+1):
                cost[t] = min(cost[t], cost[t-cap]+unit)
                g[t] = min(g[t], cap+cost[t])
        f = g
    return f


def shape(k):
    if k == 1:
        return {(0,), (1,)}
    return set(product(range(k), repeat=k)) | {(k,)+t for t in shape(k-1)}


def upper(k):
    points = {tuple(k*i+x if x < k else k*k-1 for i, x in enumerate(t))
              for t in shape(k)}
    assert all(len(set(t)) == k for t in points)
    assert len(points) == minimum_size(k)
    assert len(set().union(*points)) == k*k
    assert sum(len({t[:i]+t[i+1:] for t in points}) for i in range(k)) == len(points)-1


def lower(k):
    low = minimum_size(k-1)
    goal = minimum_size(k)+k*k
    f = projections(k-1, goal)
    assert next(j for j in range(1, goal+1) if f[j] < j) == low
    # best[i] minimizes f[j]/j over low <= j <= i.
    best = [0]*low+[low]
    for j in range(low+1, goal+1):
        v = best[-1]
        best.append(j if f[j]*v < f[v]*j else v)

    def possible(n, cost, cap):
        if not n:
            return cost <= N-1
        if cap < low:
            return False
        v = best[cap]
        return n*f[v] <= (N-1-cost)*v

    def extend(n, cost, sizes):
        if not n:
            for p in range(sizes[0], sizes[0]+N-cost):
                ell = len(sizes)
                yield p, sum(ell*x > (ell-1)*p for x in sizes)
            return
        for i in range(min(sizes[-1], n), low-1, -1):
            if not possible(n, cost, i):
                break
            if possible(n-i, cost+f[i], min(i, n-i)):
                yield from extend(n-i, cost+f[i], sizes+(i,))

    result = []
    for N in range(minimum_size(k), goal-2*k+1):
        pairs = set()
        for top in range(low, N):
            if possible(N, top, top) and possible(N-top, top+f[top], min(top, N-top)):
                pairs.update(extend(N-top, top+f[top], (top,)))
        states = {0: 0}
        for _ in range(k):
            nxt = {}
            for s, g in states.items():
                for p, h in pairs:
                    nxt[s+p] = min(nxt.get(s+p, k*N+1), g+h)
            states = nxt
        result.append(states[N-1])
        assert N+result[-1] >= goal
    print(k, goal, result, flush=True)
    return result


def stabilization():
    # Round each expected count upward in millionths.
    total = 0
    for s in range(4, 11):
        d = 11-s
        for n in range(max(6, d), 2*s+2):
            count = comb(11, s)*comb(s*(s-1), n)
            if n == 6:
                count = 9240
            if n == 7 and s == 4:
                count = 3960
            ways = sum((-1)**j*comb(d,j)*(9-j)**n for j in range(d+1))
            num = 10**6*count*(9**n-ways)**2319
            den = 9**(n*2319)
            total += (num+den-1)//den
    assert total < 758*10**6
    print("Remaining in millionths", total, flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    stabilization()
    for k in (3, 4, 5):
        upper(k)
    assert lower(3) == [9, 10, 10, 10]
    assert lower(4) == [16]*5+[15]+[14]*3
    assert lower(5) == [25]*16
~~~

## check_graph.py

~~~python
"""Independent small-order checks for Graph.md, using Python 3.10+.

Run python check_graph.py on its own. To replay the constraint certificates
as well, pass the filename of the companion graphs.py as a positional argument.
"""
import sys
import importlib.util
from functools import lru_cache
from itertools import product, combinations


def plane(q):
    """Affine chart completed by a point for each direction."""
    R = range(q)
    infinity = q*q
    rows = [{q*x + (a*x+b) % q for x in R} | {infinity+a}
            for a in R for b in R]
    rows.extend({q*x+y for y in R} | {infinity+q} for x in R)
    rows.append(set(range(infinity, infinity+q+1)))
    n = q*q + q + 1
    assert len(rows) == n and all(len(L) == q+1 for L in rows)
    assert all(len(K & L) == 1 for K, L in combinations(rows, 2))
    assert all(sum(x in L and y in L for L in rows) == 1
               for x, y in combinations(range(n), 2))
    return rows


def each(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def game(lines):
    n = len(lines)
    C = [1 << i for i in range(2*n)]
    for j, L in enumerate(lines, n):
        for i in L:
            C[i] |= 1 << j
            C[j] |= 1 << i

    @lru_cache(None)
    def value(U):
        # For each indication, a maximizing reply matching the current
        # upper bound makes further replies to that indication unnecessary.
        best = U.bit_count()
        for i in each(U):
            worst = 0
            for j in each(C[i]):
                worst = max(worst, 1 + value(U & ~C[j]))
                if worst >= best:
                    break
            best = min(best, worst)
        return best
    return value((1 << (2*n)) - 1)


def test_triangle(engine):
    S = {0, 1, 3}
    H = [L for L in plane(3) if L & S]
    assert len(H) == 9 and all(len(L & S) <= 2 for L in H)
    D = range(len(H))
    constraints = []

    def impose(scope, condition):
        scope = list(scope)
        allowed = [list(row) for row in product((0, 1), repeat=len(scope))
                   if condition(row)]
        constraints.append(dict(scope=scope, allowed=allowed))

    impose(D, lambda row: sum(row) == 3)
    for x in range(13):
        incident = [i for i in D if x in H[i]]
        impose(incident, lambda row: int(x in S) <= sum(row) <= 2)
    for x in set(range(13)) - S:
        def reply(row):
            covered = set().union(*(H[i] for i in D if row[i]))
            return x in covered or any(L - covered == {x} for L in H)
        impose(D, reply)

    problem = dict(kind="graphs", domains=[2]*len(H), constraints=constraints)
    relation = [(r["scope"], set(map(tuple, r["allowed"]))) for r in constraints]
    valid = {frozenset(i for i in D if row[i])
             for row in product((0, 1), repeat=len(H))
             if all(tuple(row[i] for i in scope) in allowed
                    for scope, allowed in relation)}
    exceptional = {frozenset(i for i in D if H[i] & S in ({x}, S-{x})) for x in S}
    assert len(valid) == 3 and valid == exceptional
    print("Triangle test passed. Three exceptional triples.")
    if engine is not None:
        predicted = engine.bound(problem)
        result = engine.solve(problem)
        assert engine.verify(problem, result) and result["answer"]
        assert predicted == result["work"] == 1022
        assert result["certificate"]["count"] == len(valid)
        print("Constraint certificate checked.", predicted, "bag assignments.")


def local_tests():
    lines = plane(2)
    # Point indices 0, 1 denote (0,0), (0,1). The two horizontal
    # lines have vertex indices 7, 8.
    edges = {(i, j) for j, L in enumerate(lines, 7) for i in L}
    for removed, suppressed in (({0, 7}, set()), ({0}, {(1, 8)})):
        vertices = set(range(14)) - removed
        C = {i: 1 << i for i in vertices}
        for i, j in edges - suppressed:
            if i in vertices and j in vertices:
                C[i] |= 1 << j
                C[j] |= 1 << i
        assert all(c.bit_count() in (3, 4) for c in C.values())
        ports = sum(1 << i for i in vertices if C[i].bit_count() == 3)

        @lru_cache(None)
        def local(W):
            if not W & ~ports:
                return 0
            erasures = [local(W ^ (1 << i)) for i in each(W & ports)]
            turns = [1 + max(local(W & ~C[j]) for j in each(C[i]))
                     for i in each(W)]
            return min(erasures + turns)
        value = local(sum(1 << i for i in vertices))
        print(len(vertices), "vertices,", ports.bit_count(), "ports, local value", value)
        assert value == 6


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    engine = None
    if len(sys.argv) == 2:
        spec = importlib.util.spec_from_file_location("graphs", sys.argv[1])
        engine = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(engine)
    elif len(sys.argv) != 1:
        raise ValueError("At most one argument, the filename of graphs.py")
    local_tests()
    test_triangle(engine)
    for q, expected in ((2, 8), (3, 13)):
        actual = game(plane(q))
        assert actual == expected
        print("Order", q, "game value", actual)


if __name__ == "__main__":
    main()
~~~

## check_geometry.py

~~~python
"""Exact finite checks for the binary pencil. Standard library, Python 3.8+."""

from fractions import Fraction as Q
from itertools import permutations
from math import factorial, comb


def trim(a):
    while a and not a[-1]:
        a.pop()
    return a


def add(a, b, scale=1):
    c = list(a) + [0] * max(0, len(b) - len(a))
    for j, v in enumerate(b):
        c[j] += v * scale
    return trim(c)


def mul(a, b):
    c = [0] * (len(a) + len(b))
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            c[i+j] += u*v
    return trim(c)


def coprime(a, b):
    a, b = list(map(Q, a)), list(map(Q, b))
    while b:
        while len(a) >= len(b):
            a = add(a, [0] * (len(a)-len(b)) + b, -a[-1]/b[-1])
        a, b = b, a
    return len(a) == 1


def determinant(a):
    out = []
    m = len(a)
    for perm in permutations(range(m)):
        term = [1]
        for i, j in enumerate(perm):
            term = mul(term, a[i][j])
        sign = (-1)**sum(u > v for i, u in enumerate(perm) for v in perm[i+1:])
        out = add(out, term, sign)
    return out


def direct_pairing(L, e):
    # Expand by y-exponent, retaining the parameter as a polynomial variable.
    f = {0: [1]}
    for _ in range(e):
        g = {}
        for j, poly in f.items():
            for h, weight in ((0, [0, 1]), (L, [1]), (2*L, [0, 1])):
                g[j+h] = add(g.get(j+h, []), mul(poly, weight))
        f = g
    n = L*e
    h = {j: mul(poly, [Q(factorial(j)*factorial(2*n-j), factorial(n)**2)])
         for j, poly in f.items()}
    return [[h.get(n+i-j, []) for j in range(n+1)] for i in range(n+1)]


def small_example():
    P = [-49, -315, 849, 984, -42420, -167472, -276624, -78336, 37440]
    opposite = [((-1)**i)*v for i, v in enumerate(P)]
    assert coprime(P, opposite) and coprime(P, [0, -1, 0, 4])
    assert coprime(P, [i*P[i] for i in range(1, len(P))])
    for e in range(1, 5):
        a = direct_pairing(2, e)
        for parity in range(2):
            D = determinant([row[parity::2] for row in a[parity::2]])
            assert sum(v*2**i for i, v in enumerate(D))
            if e == 4 and parity == 1:
                assert mul([2401], D) == mul(P, opposite)
            else:
                assert coprime(P, D)


def residue(v, p):
    assert v.denominator % p
    return (v.numerator * pow(v.denominator, -1, p)) % p


def reduced_entry(L, e, k, q, p):
    n = L*e
    x = Q(comb(n+L*k, L*k), comb(n, L*k))
    return trim([residue(x * comb(e, j) * comb(j, (j-k)//2) * q**j, p)
                 if j >= k and (j-k) % 2 == 0 else 0 for j in range(e+1)])


def path(m, c, p):
    a, b = [1], [1]
    for _ in range(2, m+1):
        a, b = b, trim([x % p for x in add(b, [0, 0]+a, -c*c)])
    return b


def gcd_degree(a, b, p):
    while b:
        while len(a) >= len(b):
            a = trim([x % p for x in add(a, [0]*(len(a)-len(b))+b,
                                         -a[-1]*pow(b[-1], -1, p))])
        a, b = b, a
    return len(a)-1


def first_drop(L, q, p):
    d = (q+L-1)//L
    for e in range(1, d+1):
        assert reduced_entry(L, e, 0, q, p) == [1]
        for k in range(1, e+1):
            v = reduced_entry(L, e, k, q, p)
            if e < d or k >= 2:
                assert not v
            else:
                assert len(v) == 2 and v[0] == 0 and v[1] != 0
                c = v[1]
    a, b = path(d, c, p), path(d+1, c, p)
    assert gcd_degree(a, b, p) == 0
    product = [x % p for x in mul(a, b)]
    assert len(product) == 2*d+1
    der = trim([j*v % p for j, v in enumerate(product) if j])
    assert gcd_degree(product, der, p) == 0
    for b in (1, 2):
        e = p**b
        if e < 130:
            assert all(not reduced_entry(L, e, k, q, p) for k in range(1, e+1))


def comparison():
    for L, prime in ((2, 2), (3, 3), (4, 2), (5, 5), (8, 2), (9, 3)):
        for e in range(1, 31):
            assert reduced_entry(L, e, 0, prime, prime) == [1]
            assert all(not reduced_entry(L, e, k, prime, prime) for k in range(1, e+1))


def long_interval():
    p, L, B = 401, 2, 3
    d = (p+1)//2
    c = reduced_entry(L, d, 1, p, p)[1]
    D = path(d+1, c, p)
    loss = 0
    for t in range(2, B+1):
        e = (t*p+1)//2
        coeff = reduced_entry(L, e, 1, p, p)
        if coeff:
            for m in (e, e+1):
                loss += gcd_degree(D, path(m, coeff[1], p), p)
    H = 2*(L*d-p)+4*L
    assert d-H*(B*(B+1)-2) > 0
    assert len(D)-1-loss >= d-H*(B*(B+1)-2)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without optimization so checks execute.")
    small_example()
    comparison()
    for L, q, p in ((2, 7, 7), (2, 11, 11), (2, 49, 7), (3, 11, 11),
                    (3, 121, 11), (4, 13, 13), (6, 19, 19), (10, 43, 43)):
        first_drop(L, q, p)
    long_interval()
    print("Passed direct quartic example, comparison forms, first drops and isolation.")
~~~

## PowerChecks.py

~~~python
"""Exact checks for power gaps and extrema. Requires Python 3.10+."""
from itertools import combinations
from math import gcd, isqrt, prod


def ceil_sqrt(n):
    return 0 if not n else isqrt(n - 1) + 1


def cube_root(n):
    lo, hi = 0, 1 << ((n.bit_length() + 2)//3)
    while hi > lo + 1:
        mid = (lo + hi)//2
        if mid**3 <= n:
            lo = mid
        else:
            hi = mid
    return lo


def windows(a, b):
    divisors = {e for d in range(1, isqrt(a)+1) if a%d == 0 for e in (d, a//d)}
    E = sum(ceil_sqrt(2*a//d) for d in divisors)
    T = cube_root(27*a*b*E) + 1
    H = isqrt(8*ceil_sqrt(a*b)*E) + 1
    return min(a, T), min(a, 2*H)


def square_pair(a, b):
    """Return least represented and largest missing positive square."""
    if not (2 <= a < b and gcd(a, b) == 1):
        raise ValueError("expected 2 <= a < b coprime")
    c = pow(b, -1, a)
    def threshold(n):
        return ceil_sqrt(b*((c*n*n) % a))
    S, L = windows(a, b)
    first = next(n for n in range(1, S+1) if n >= threshold(n))
    U = isqrt(a*b)
    if L < a:
        last = next(n for n in range(U, U-L, -1) if n < threshold(n))
    else:
        def last_in_class(t):
            top = threshold(t)-1
            return top - (top-t) % a
        last = max(map(last_in_class, range(a)))
    return first**2, last**2


def root_floor(m, k):
    lo, hi = 0, 1 << ((m.bit_length()+k-1)//k)
    while hi-lo > 1:
        mid = (lo+hi)//2
        if mid**k <= m:
            lo = mid
        else:
            hi = mid
    return lo


def power_pair(a, b, k):
    """Two-generator power extrema, with the asymptotic choice of branch."""
    if not (2 <= a < b and gcd(a,b)==1 and k >= 2):
        raise ValueError("expected coprime generators and exponent >= 2")
    if k == 2:
        return square_pair(a,b)
    if k >= (a*b).bit_length():
        return 2**k, 1
    c = pow(b,-1,a)
    def cost(n):
        return b*((c*pow(n,k,a)) % a)
    U = root_floor(a*b,k)
    # H = ceil(U^((d-1)/d)). When d is large the sufficient check
    # 2^d >= U implies U^((d-1)/d) >= U/2.
    d = 2*(1+3*k+k*2**(k-1))
    if (2*a <= U and d >= U.bit_length()) or (
            d < U.bit_length() and (a-1)**d < U**(d-1)):
        first = a
        last = 1
        for t in range(1,a+1):
            v = cost(t)
            h = root_floor(v-1,k)+1 if v else 0
            n = max(1,h)
            first = min(first, n+(t-n)%a)
            last = max(last, h-1-(h-1-t)%a)
    else:
        first = next(n for n in range(1,a+1) if n**k >= cost(n))
        last = next(n for n in range(U,0,-1) if n**k < cost(n))
    return first**k, last**k


def higher_checks():
    count = 0
    for b in range(3, 60):
        for a in range(2, b):
            if gcd(a,b) != 1:
                continue
            ok = direct([a,b], a*b)
            for k in (3,4,5,6,10,17):
                gaps = [x**k for x in range(1,a+1) if x**k <= a*b and not ok[x**k]]
                # The largest gap may be above a**k if b is very large.
                gaps.extend(x**k for x in range(a+1, a*b+1) if x**k <= a*b and not ok[x**k])
                first = next(x**k for x in range(1,a+1) if x**k > a*b or ok[x**k])
                assert power_pair(a,b,k) == (first,max(gaps))
                count += 1
    return count


def gap_mask(gens, k):
    """Evaluate the arithmetic identities after contracting unique witnesses."""
    J = sum(1 << g for g in set(gens))
    h = J.bit_length()-1
    C = h*h
    B = (h+2)**C+1
    A = sum(B**j for j in range(h+1) if (J >> j) & 1)
    # Terms above degree C cannot affect the digits used below.
    G = pow(1+A, C, B**(C+1))
    D = (C+1)**k+C+1
    W = 0
    for i in range(C):
        t = pow(D, k, D-i-1)
        if t <= C and G//B**t % B == 0:
            W += 1 << i
    return W


def direct(gens, limit):
    reachable = [True]
    for n in range(1, limit+1):
        reachable.append(any(n >= g and reachable[n-g] for g in gens))
    return reachable


def power_checks():
    count = 0
    for size in range(1, 5):
        for gs in combinations(range(1, 8), size):
            if gcd(*gs) != 1:
                continue
            C = max(gs)**2
            ok = direct(gs, C)
            for k in (2, 3, 4, 7):
                actual = gap_mask(gs, k)
                want = sum(1 << (i-1) for i in range(1, C+1) if i**k <= C and not ok[i**k])
                assert actual == want
                count += 1
    return count


def square_checks():
    count = 0
    for b in range(3, 101):
        for a in range(2, b):
            if gcd(a, b) != 1:
                continue
            ok = direct([a,b], a*b)
            roots = range(1, isqrt(a*b)+1)
            first = min(n for n in roots if ok[n*n])
            last = max(n for n in roots if not ok[n*n])
            assert square_pair(a,b) == (first**2, last**2)
            count += 1
    # Exercise both short windows. Independently project by inverting a modulo b.
    for a, b in [(65537,65539), (121393,196418), (999983,1000003)]:
        S, L = windows(a,b)
        assert L < a and S < a
        inv = pow(a,-1,b)
        def member(n):
            return a*((inv*n*n) % b) <= n*n
        first = next(n for n in range(1,a+1) if member(n))
        last = next(n for n in range(isqrt(a*b),0,-1) if not member(n))
        assert square_pair(a,b) == (first**2, last**2)
        count += 1
    return count


def count_zeros(lengths, terms, w):
    """Small instances of the fixed-width packing formula.

    Terms are (coefficient, [(degree, exponential base), ...]).
    """
    def moment(p, z, L):
        if L == 1:
            return int(p == 0)
        if L == 2:
            return z + int(p == 0)
        # Three evaluations at degree <= 2 from geometric-series differentiation.
        zL = z**L
        g0 = (zL-1)//(z-1)
        g1 = (L*zL-z*g0)//(z-1)
        g2 = (L*L*zL-z*(g0+2*g1))//(z-1)
        return (g0,g1,g2)[p]
    R = 1 << (2*w)
    packed = 0
    for c, factors in terms:
        packed += c*prod(moment(p,b*R**prod(lengths[:i]),lengths[i])
                         for i,(p,b) in enumerate(factors))
    bits = ((2**w-1)*packed).bit_count()
    assert bits % w == 0
    return prod(lengths)-bits//w


def packing_checks():
    # (1+x-2^y)^2 vanishes for x=2^y-1.
    terms = [(1, [(0,1),(0,1)]), (2, [(1,1),(0,1)]), (1, [(2,1),(0,1)]),
             (-2, [(0,1),(0,2)]), (-2, [(1,1),(0,2)]), (1, [(0,1),(0,4)])]
    for L in range(1,21):
        for H in range(1,11):
            assert count_zeros([L,H],terms,22) == min(L.bit_length(),H)
    for m in range(25):
        B = 2**(2*m+1)
        central = (B+1)**(2*m)//B**m % B
        assert (central & -central).bit_length()-1 == m.bit_count()
    for a in range(1,14):
        for b in range(1,14):
            base = a*b+1
            p = (base**(a*b)-1)//(base**a-1)
            q = (base**(a*b)-1)//(base**b-1)
            assert p*q//base**(b*(a-1)) % base == gcd(a,b)


def special_checks():
    prev, curr = 0, 1
    for n in range(1, 81):
        V = 2**(n+2)
        assert V**(n+1)//(V*V-V-1) % V == curr
        prev, curr = curr, prev+curr
    for a in range(2,41):
        for b in range(4*a**3,4*a**3+2*a):
            if gcd(a,b)!=1:
                continue
            c = pow(b,-1,a)
            levels = [(c*t*t)%a for t in range(a)]
            v = ceil_sqrt(b*max(levels))-1
            root = v-min((v-t)%a for t,r in enumerate(levels) if r==max(levels))
            assert square_pair(a,b)[1] == root**2


def template_checks():
    # Each summand encodes a coefficient times one ordinary monomial and
    # optionally a power base^variable. The squares are expanded exactly.
    def packed(names, lengths, equations):
        out = []
        for eq in equations:
            for c1, v1, e1 in eq:
                for c2, v2, e2 in eq:
                    out.append((c1*c2, [((v1+v2).count(x), e1.get(x,1)*e2.get(x,1))
                                        for x in names]))
        return count_zeros(lengths, out, 16)
    for J in (2,4,6):
        h = J.bit_length()-1
        B = 4 if h == 1 else 2
        value = packed("jqrswz",[h+1,J+1,2**h,2**h,B**h,B**h],[
            [(J,"",{}),(-2,"q",{"j":2}),(-1,"",{"j":2}),(-1,"r",{})],
            [(1,"r",{}),(1,"s",{}),(1,"",{}),(-1,"",{"j":2})],
            [(1,"w",{}),(1,"z",{}),(1,"",{}),(-1,"",{"j":B})]])
        assert value == sum(B**j for j in range(h+1) if (J>>j)&1)
    # C=1, k=2, D=6. Include both a zero and a nonzero digit at t=1.
    for G in (1,3):
        value = packed("ituqrswz",[1,2,37,G+1,2,2,2,2],[
            [(36,"",{}),(-5,"u",{}),(1,"ui",{}),(-1,"t",{})],
            [(G,"",{}),(-2,"q",{"t":2}),(-1,"r",{})],
            [(1,"r",{}),(1,"s",{}),(1,"",{}),(-1,"",{"t":2})],
            [(1,"w",{}),(1,"z",{}),(1,"",{}),(-1,"",{"i":2})]])
        assert value == int(G==1)


def check_arithmetic(engine):
    """Optional independent quantified linear membership replay."""
    count = 0
    for b in range(3, 21):
        for a in range(2, b):
            if gcd(a, b) != 1:
                continue
            hits, gaps = [], []
            for n in range(1, isqrt(a*b)+1):
                p = {"kind":"arithmetic", "prefix":[["exists","x"],["exists","y"]],
                     "formula":["and", [">=",{"x":1},0], [">=",{"y":1},0],
                                ["=",{"x":a,"y":b},n*n]]}
                result = engine.solve(p)
                assert engine.verify(p,result)
                (hits if result["answer"] else gaps).append(n*n)
                count += 1
            assert square_pair(a,b) == (min(hits), max(gaps))
    return count


if __name__ == "__main__":
    packing_checks()
    special_checks()
    template_checks()
    print("Power masks", power_checks())
    print("Coprime square pairs", square_checks())
    print("Higher powers", higher_checks())
~~~

## arithmetic.py

~~~python
"""Quantified linear integer arithmetic with replayable elimination."""
from hashlib import sha256
from itertools import combinations
from math import gcd, lcm
from fractions import Fraction

_TRUE, _FALSE = ((),), ()
_CMP = {"<", "<=", "=", "!=", ">", ">="}
_MOD = {"mod", "nmod"}


def _require(ok):
    if not ok:
        raise ValueError("invalid arithmetic syntax or certificate")


def _parse(problem):
    """Return prefix and a flat, fully checked postfix program."""
    _require(type(problem) is dict and set(problem) == {"kind", "prefix", "formula"})
    _require(type(problem["kind"]) is str and problem["kind"] == "arithmetic")
    prefix = problem["prefix"]
    _require(type(prefix) is list)
    names = {}
    for entry in prefix:
        _require(type(entry) is list and len(entry) == 2)
        q, name = entry
        _require(type(q) is str and q in ("exists", "forall"))
        _require(type(name) is str and name and name not in names)
        names[name] = len(names)
    todo = [(problem["formula"], False)]
    opened, code = set(), []
    while todo:
        node, closing = todo.pop()
        if closing:
            opened.remove(id(node))
            code.append((node[0], len(node) - 1))
        elif type(node) is bool:
            code.append(("constant", node))
        else:
            _require(type(node) is list and node and type(node[0]) is str)
            op = node[0]
            if op in ("and", "or", "not"):
                _require(id(node) not in opened and (op != "not" or len(node) == 2))
                opened.add(id(node))
                todo.append((node, True))
                todo.extend((part, False) for part in reversed(node[1:]))
                continue
            _require(op in _CMP | _MOD and len(node) == (4 if op in _MOD else 3))
            terms, b = node[1:3]
            _require(type(terms) is dict and type(b) is int)
            m = node[3] if op in _MOD else 0
            _require(type(m) is int and (op not in _MOD or m > 0))
            a = [0] * len(names)
            for key, value in terms.items():
                _require(type(key) is str and key in names and type(value) is int)
                a[names[key]] = value
            code.append((op, tuple(a), b, m))
    return prefix, code


def recognizes(problem):
    try:
        _parse(problem)
        return True
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return False


def _digest(rows):
    """Bounded-depth encoding, with no decimal conversion of large integers."""
    h = sha256()
    for row in rows:
        h.update(repr(row).encode("ascii", "backslashreplace"))
        h.update(b"\n")
    return h.hexdigest()


def _input_id(prefix, code):
    def rows():
        for q, var in prefix:
            yield q, ascii(var)
        for item in code:
            if len(item) == 2:
                yield item
            else:
                op, a, b, m = item
                yield op, tuple(map(hex, a)), hex(b), hex(m)
    return _digest(rows())


def _stage_id(dnf):
    return _digest(tuple((op, tuple(map(hex, a)), hex(b), hex(m))
                         for op, a, b, m in clause) for clause in dnf)


def _neg(a):
    return tuple(-v for v in a)


def _atom(op, a, b, m=0):
    """Normalized literal a dot x <= b, = b, or (not) congruent b mod m."""
    g = gcd(m, *a)
    if not g:
        return b >= 0 if op == "le" else b == 0
    if op != "le" and b % g:
        return op == "nmod"
    a, b, m = tuple(v // g for v in a), b // g, m // g
    if m:
        if m == 1:
            return op == "mod"
        a = tuple(v % m for v in a)
        b %= m
        a, b = min((a, b), (tuple(-v % m for v in a), -b % m))
    elif op == "eq" and a < _neg(a):
        a, b = _neg(a), -b
    return op, a, b, m


def _clause(items):
    constraints, bounds = set(), {}
    for literal in items:
        if literal is False:
            return None
        if literal is True:
            continue
        op, a, b, m = literal
        if op == "le":
            bounds[a] = min(bounds.get(a, b), b)
        else:
            if m and ("nmod" if op == "mod" else "mod", a, b, m) in constraints:
                return None
            constraints.add(literal)
    for a, b in bounds.items():
        other = bounds.get(_neg(a))
        if other is not None:
            if b + other < 0:
                return None
            if b + other == 0:
                constraints.add(_atom("eq", a, b))
                continue
        constraints.add(("le", a, b, 0))
    return tuple(sorted(constraints))


def _dnf(clauses):
    values = set()
    for clause in clauses:
        if clause == ():
            return _TRUE
        if clause is not None:
            values.add(clause)
    return tuple(sorted(values))


def _product(left, right):
    if not left or not right:
        return _FALSE
    return _dnf(_clause(x + y) for x in left for y in right)


def _single(op, a, b, m=0):
    return _dnf([_clause([_atom(op, a, b, m)])])


def _opposite(literal):
    op, a, b, m = literal
    if op == "le":
        return _single("le", _neg(a), -b - 1)
    if op == "eq":
        return _dnf(_single("le", a, b - 1) + _single("le", _neg(a), -b - 1))
    return _single("mod" if op == "nmod" else "nmod", a, b, m)


def _complement(dnf):
    out = _TRUE
    for clause in dnf:
        out = _product(out, _dnf(piece for atom in clause for piece in _opposite(atom)))
    return out


def _start(code, invert):
    # Mark polarity in a backwards pass. Only needed disjunctive forms are built.
    signs, todo = [], [invert]
    for item in reversed(code):
        sign = todo.pop()
        signs.append(sign)
        if item[0] in ("and", "or", "not"):
            todo.extend([sign ^ (item[0] == "not")] * item[1])
    stack = []
    for item, sign in zip(code, reversed(signs)):
        op = item[0]
        if op == "constant":
            stack.append(_TRUE if sign ^ item[1] else _FALSE)
        elif op == "not":
            pass
        elif op in ("and", "or"):
            count = item[1]
            pieces = [stack.pop() for _ in range(count)]
            if (op == "and") ^ sign:
                combined = _TRUE
                for piece in pieces:
                    combined = _product(combined, piece)
            else:
                combined = _dnf(c for piece in pieces for c in piece)
            stack.append(combined)
        else:
            op, a, b, m = item
            if op in (">", ">="):
                a, b = _neg(a), -b
            if op in ("<", ">"):
                b -= 1
            if op == "!=":
                sign = not sign
            kind = op if m else "eq" if op in ("=", "!=") else "le"
            stack.append(_opposite((kind, a, b, m)) if sign else _single(kind, a, b, m))
    return stack[0]


def _without(a, j):
    return a[:j] + (0,) + a[j+1:]


def _plan(c, j):
    indices = [i for i, (_, a, _, _) in enumerate(c) if a[j]]
    eqs = [i for i in indices if c[i][0] == "eq"]
    if not indices:
        return "skip", [], 1, 1
    if eqs:
        return "pivot", [min(eqs, key=lambda i: abs(c[i][1][j]))], 1, 1
    low = [i for i in indices if c[i][0] == "le" and c[i][1][j] < 0]
    high = [i for i in indices if c[i][0] == "le" and c[i][1][j] > 0]
    mods = [i for i in indices if c[i][3]]
    banned = sum(c[i][0] == "nmod" for i in mods)
    period = lcm(*(c[i][3] // gcd(c[i][3], c[i][1][j]) for i in mods))
    if not low or not high:
        if not banned:
            return "compatibility", mods, period, 1 + len(mods)*(len(mods)+1)//2
        choice = ("residues", mods, period, period)
    else:
        side = min((low, high), key=lambda rows: sum(abs(c[i][1][j]) for i in rows))
        choice = ("boundary", side, period, period*sum(abs(c[i][1][j]) for i in side))
        # A narrow strip can be enumerated even when the period is enormous.
        for i in low:
            for k in high:
                if c[k][1] == _neg(c[i][1]):
                    width = c[i][2] + c[k][2] + 1
                    if width < choice[3]:
                        choice = ("strip", [i, k], period, width)
    if (1 << banned) < choice[3] and all(not any(_without(c[i][1], j)) for i in indices):
        return "interval", indices, period, 1 << banned
    return choice


def _join(left, right):
    if left is None or right is None:
        return None
    x, m = left
    y, n = right
    g = gcd(m, n)
    if (y-x) % g:
        return None
    step = (y-x)//g * pow(m//g, -1, n//g) % (n//g)
    return x + m*step, m*(n//g)


def _count_interval(active, j, period):
    lo = hi = None
    base, forbidden = (0, 1), []
    for op, a, b, m in active:
        u = a[j]
        if not m:
            if u > 0:
                hi = b//u if hi is None else min(hi, b//u)
            else:
                lo = -((-b)//u) if lo is None else max(lo, -((-b)//u))
        else:
            # A primitive unary modular literal has invertible coefficient.
            pair = (b * pow(u, -1, m) % m, m)
            if op == "mod":
                base = _join(base, pair)
            else:
                forbidden.append(pair)
    if lo is None:
        lo = 0 if hi is None else hi - period + 1
    hi = lo + period - 1 if hi is None else min(hi, lo + period - 1)
    if hi < lo or base is None:
        return 0
    total = 0
    for size in range(len(forbidden)+1):
        for subset in combinations(forbidden, size):
            group = base
            for pair in subset:
                group = _join(group, pair)
            if group is not None:
                x, m = group
                total += (-1)**size * ((hi-x)//m - (lo-1-x)//m)
    return total


def _solve_clause(c, j, plan):
    mode, rows, period, cost = plan
    if mode == "skip":
        return [c], None
    fixed = [atom for atom in c if not atom[1][j]]
    active = [atom for atom in c if atom[1][j]]
    if mode == "interval":
        count = _count_interval(active, j, period)
        return ([tuple(fixed)] if count else []), hex(count)
    if mode == "compatibility":
        out = list(fixed)
        for i in rows:
            _, a, b, m = c[i]
            out.append(_atom("mod", _without(a, j), b, gcd(a[j], m)))
        for i, k in combinations(rows, 2):
            _, a, b, m = c[i]
            _, z, d, n = c[k]
            div = gcd(m*n, m*z[j], n*a[j])
            out.append(_atom("mod", tuple(z[j]*v-a[j]*w for v,w in zip(a,z)),
                             z[j]*b-a[j]*d, div))
        return [_clause(out)], None
    if mode == "residues":
        return [_clause(fixed + [_atom(op, _without(a,j), b-a[j]*r, m)
                                  for op,a,b,m in (c[i] for i in rows)])
                for r in range(period)], None
    out = []
    for i in rows[:1] if mode == "strip" else rows:
        _, a, b, _ = c[i]
        den, sign = abs(a[j]), (1 if a[j] > 0 else -1)
        linear = tuple(-sign*v for v in _without(a,j))
        for slack in range(cost if mode != "boundary" else den*period):
            const = sign*(b-slack)
            branch = fixed + [_atom("mod", linear, -const, den)]
            for op,z,d,n in active:
                v = tuple(den*r+z[j]*s for r,s in zip(_without(z,j),linear))
                branch.append(_atom(op, v, den*d-z[j]*const, den*n))
            out.append(_clause(branch))
    return out, None


def solve(problem):
    """Return a truth value and a compressed trace. No artificial variable box."""
    try:
        prefix, code = _parse(problem)
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return None
    inverted = bool(prefix) and prefix[-1][0] == "forall"
    dnf = _start(code, inverted)
    stages = []
    work = len(code)
    for j in reversed(range(len(prefix))):
        if (prefix[j][0] == "forall") != inverted:
            dnf = _complement(dnf)
            inverted = not inverted
        outputs, rules = [], []
        for clause in dnf:
            plan = _plan(clause,j)
            mode, rows, period, cost = plan
            branches, detail = _solve_clause(clause, j, plan)
            work += cost
            outputs.extend(branches)
            rules.append([mode, rows, hex(period), hex(cost), detail])
        dnf = _dnf(outputs)
        stages.append([rules, _stage_id(dnf)])
    _require(dnf in (_TRUE, _FALSE))
    return {"answer": bool(dnf) ^ inverted,
            "certificate": {"input": _input_id(prefix, code), "stages": stages},
            "work": work}


# The checker has its own Boolean compiler, interval counter and projection
# engine. It shares syntax checking and canonical literal/set arithmetic.
def _audit_formula(node, prefix, negated):
    flips = {"<":">=", "<=":">", ">":"<=", ">=":"<", "=":"!=", "!=":"=",
             "mod":"nmod", "nmod":"mod"}
    queue, results = [(node, negated, False)], []
    while queue:
        f, inv, reduce = queue.pop()
        if type(f) is bool:
            results.append(_TRUE if f != inv else _FALSE)
        elif reduce:
            out = _TRUE if (f[0] == "and") != inv else _FALSE
            for _ in f[1:]:
                part = results.pop()
                if (f[0] == "and") != inv:
                    out = _product(part,out)
                else:
                    out = _dnf(part+out)
            results.append(out)
        elif f[0] == "not":
            queue.append((f[1], not inv, False))
        elif f[0] in ("and","or"):
            queue.append((f,inv,True))
            # Reproduce the right-to-left fold. Joining adjacent opposite
            # inequalities into an equation can depend on grouping.
            queue.extend((sub,inv,False) for sub in reversed(f[1:]))
        else:
            rel = flips[f[0]] if inv else f[0]
            row = tuple(f[1].get(name,0) for _,name in prefix)
            rhs = f[2]
            if rel in _MOD:
                out = _single(rel,row,rhs,f[3])
            elif rel == "=":
                out = _single("eq",row,rhs)
            else:
                out = _FALSE
                if rel in ("<", "<=", "!="):
                    out += _single("le",row,rhs-int(rel!="<="))
                if rel in (">", ">=", "!="):
                    out += _single("le",_neg(row),-rhs-int(rel!=">="))
                out = _dnf(out)
            results.append(out)
    return results[0]


def _audit_count(c, j, period):
    # A signed collection of progressions, intersected one literal at a time.
    lower, upper = [], []
    weights = {(0,1): 1}
    for op,a,b,n in c:
        v = a[j]
        if not v:
            continue
        if op == "le":
            bound = Fraction(b,v)
            if v < 0:
                lower.append(bound.__ceil__())
            else:
                upper.append(bound.__floor__())
            continue
        next_weights = dict(weights) if op == "nmod" else {}
        for (x,d),w in weights.items():
            common = gcd(v*d,n)
            offset = b - v*x
            if offset % common:
                continue
            size = n // common
            k = (offset//common * pow(v*d//common, -1, size)) % size
            key = (x+d*k, d*size)
            next_weights[key] = next_weights.get(key,0) + (w if op=="mod" else -w)
        weights = {key:w for key,w in next_weights.items() if w}
    start = max(lower) if lower else min(upper)-period+1 if upper else 0
    stop = min(upper+[start+period-1])
    total = 0
    for (x,d),w in weights.items():
        first = start + (x-start)%d
        if first <= stop:
            total += w*(1 + (stop-first)//d)
    return total


def _audit_rule(c, j, rule):
    _require(type(rule) is list and len(rule)==5)
    mode, rows, tag, budget, detail = rule
    _require(type(mode) is str and type(rows) is list and all(type(i) is int for i in rows))
    _require(type(tag) is str and type(budget) is str)
    # Reject noncanonical, potentially expensive substitutions before replay.
    policy = _plan(c, j)
    _require((mode, rows, tag, budget) == (*policy[:2], hex(policy[2]), hex(policy[3])))
    _require(detail is None or (mode=="interval" and type(detail) is str))
    used = [i for i,(_,a,_,_) in enumerate(c) if a[j]]
    _require(all(i in used for i in rows))
    fixed = tuple(t for t in c if not t[1][j])
    low, high, tests, equal = [], [], [], []
    period = 1
    for i in used:
        op,a,b,m = c[i]
        if m:
            tests.append(i)
            period = lcm(period, m//gcd(a[j],m))
        elif op=="eq":
            equal.append(i)
        elif a[j]>0:
            high.append(i)
        else:
            low.append(i)
    if mode == "skip":
        _require(not used and rows == [] and tag == "0x1" and budget == "0x1")
        return [c],1
    _require(used)
    if mode == "pivot":
        _require(len(rows)==1 and rows[0] in equal and tag=="0x1")
        cost = 1
    else:
        _require(not equal and tag == hex(period))
        if mode == "compatibility":
            _require(rows==tests and (not low or not high))
            _require(all(c[i][0]=="mod" for i in tests))
            cost = 1 + len(rows)*(len(rows)+1)//2
        elif mode == "residues":
            _require(rows==tests and (not low or not high))
            cost = period
        elif mode == "interval":
            _require(rows==used and all(not any(_without(c[i][1],j)) for i in used))
            cost = 2**sum(c[i][0]=="nmod" for i in tests)
        elif mode == "boundary":
            _require(rows and (rows==low or rows==high))
            cost = sum(abs(c[i][1][j])*period for i in rows)
        else:
            _require(mode=="strip" and len(rows)==2 and rows[0] in low and rows[1] in high)
            p,q = (c[i] for i in rows)
            _require(p[1] == _neg(q[1]))
            cost = p[2]+q[2]+1
    _require(cost>0 and budget == hex(cost))
    if mode=="interval":
        count = _audit_count(c,j,period)
        _require(detail==hex(count))
        return ([fixed] if count else []), cost
    if mode=="compatibility":
        passed = list(fixed)
        for idx,i in enumerate(tests):
            _,a,b,m = c[i]
            ga = gcd(a[j],m)
            passed.append(_atom("mod",_without(a,j),b,ga))
            for k in tests[:idx]:
                _,v,d,n = c[k]
                gv = gcd(v[j],n)
                divisor = ga*gv*gcd(m//ga,n//gv)
                diff = tuple(a[j]*w-v[j]*u for u,w in zip(a,v))
                passed.append(_atom("mod",diff,a[j]*d-v[j]*b,divisor))
        return [_clause(passed)],cost
    if mode=="residues":
        outputs = []
        for residue in range(period):
            implications = list(fixed)
            for idx in tests:
                op,a,b,m = c[idx]
                implications.append(_atom(op,_without(a,j),b-a[j]*residue,m))
            outputs.append(_clause(implications))
        return outputs,cost

    # Project using integer cross-products with the tested boundary row.
    outputs = []
    for idx in rows if mode=="boundary" else rows[:1]:
        _,p,q,_ = c[idx]
        u = p[j]
        for offset in range(abs(u)*period if mode=="boundary" else cost):
            atoms = [_atom("mod",_without(p,j),q-offset,abs(u))]
            for op,a,b,m in c:
                if not a[j]:
                    atoms.append((op,a,b,m))
                    continue
                other = tuple(u*y - a[j]*x for x,y in zip(p,a))
                rhs = u*b - a[j]*(q-offset)
                if u < 0:
                    other, rhs = _neg(other), -rhs
                atoms.append(_atom(op,other,rhs,abs(u)*m))
            outputs.append(_clause(atoms))
    return outputs,cost


def verify(problem, result):
    """Replay the certificate with checked coverage and independent projections."""
    try:
        prefix, code = _parse(problem)
        _require(type(result) is dict and set(result)=={"answer","certificate","work"})
        _require(type(result["answer"]) is bool and type(result["work"]) is int)
        proof = result["certificate"]
        _require(type(proof) is dict and set(proof)=={"input","stages"})
        _require(type(proof["input"]) is str and proof["input"]==_input_id(prefix,code))
        stages = proof["stages"]
        _require(type(stages) is list and len(stages)==len(prefix))
        polarity = bool(prefix) and prefix[-1][0]=="forall"
        formula = _audit_formula(problem["formula"],prefix,polarity)
        units = len(code)
        for j, stage in zip(reversed(range(len(prefix))),stages):
            _require(type(stage) is list and len(stage)==2)
            negative = prefix[j][0]=="forall"
            if negative != polarity:
                formula = _complement(formula)
                polarity = negative
            rules, end_id = stage
            _require(type(rules) is list and len(rules)==len(formula))
            _require(type(end_id) is str)
            residual = []
            for clause, rule in zip(formula,rules):
                branch, amount = _audit_rule(clause,j,rule)
                units += amount
                residual.extend(branch)
            formula = _dnf(residual)
            _require(end_id==_stage_id(formula))
        _require(formula in (_TRUE,_FALSE))
        return (units == result["work"] and result["answer"] == ((formula==_TRUE) != polarity))
    except (ValueError, TypeError, IndexError, KeyError, RecursionError, ArithmeticError):
        return False


def _choose(clause):
    """A concrete integer in a satisfiable normalized one-variable clause."""
    if clause is None:
        return None
    eq = next((b for op,a,b,m in clause if op == "eq"), None)
    if eq is not None:
        # Normalization gives the primitive equation x = eq.
        return eq if all(_atom(op, (), b-a[0]*eq, m) is True
                         for op,a,b,m in clause) else None
    lo = next((-b for op,a,b,m in clause if op=="le" and a[0]<0), None)
    hi = next((b for op,a,b,m in clause if op=="le" and a[0]>0), None)
    modular = [row for row in clause if row[3]]
    period = lcm(*(row[3] for row in modular))
    if lo is None:
        lo = 0 if hi is None else hi-period+1
    hi = min(hi,lo+period-1) if hi is not None else lo+period-1
    if period <= (1 << sum(row[0]=="nmod" for row in modular)):
        return next((x for x in range(lo,hi+1) if
                     all((((a[0]*x-b) % m)==0) == (op=="mod")
                         for op,a,b,m in modular)),None)

    def count(start,stop):
        return _count_interval(modular+[("le",(-1,),-start,0),("le",(1,),stop,0)],0,period)
    if not count(lo,hi):
        return None
    while lo < hi:
        mid = (lo+hi)//2
        if count(lo,mid):
            hi = mid
        else:
            lo = mid+1
    return lo


def move(problem, history):
    """Return an integer winning next move or None if no such move exists.

    History assigns an initial segment of the quantified variables. Existential
    turns aim to make the matrix true, universal turns to make it false.
    A malformed or complete history raises ValueError.
    """
    prefix, code = _parse(problem)
    _require(type(history) is list and len(history)<len(prefix)
             and all(type(n) is int for n in history))
    index = len(history)
    inv = prefix[-1][0]=="forall"
    dnf = _start(code,inv)
    for j in reversed(range(index,len(prefix))):
        if (prefix[j][0]=="forall") != inv:
            dnf = _complement(dnf)
            inv = not inv
        if j == index:
            break
        dnf = _dnf(branch for c in dnf for branch in _solve_clause(c,j,_plan(c,j))[0])
    for c in dnf:
        unary = _clause(_atom(op,(a[index],),b-sum(u*v for u,v in zip(a,history)),m)
                        for op,a,b,m in c)
        value = _choose(unary)
        if value is not None:
            return value
    return None


def examples():
    """Representative sentences, including unbounded alternating quantifiers."""
    def sentence(prefix,formula):
        return {"kind":"arithmetic","prefix":prefix,"formula":formula}
    xy = [["forall","x"],["exists","y"]]
    return [
        (sentence(xy,["and",["<=",{"y":7,"x":-1},0],["<",{"x":1,"y":-7},7]]), True),
        (sentence(xy,["=",{"y":2,"x":-1},0]), False),
        (sentence([["exists","x"],["forall","y"]],[">=",{"x":1,"y":-1},0]), False),
        (sentence(xy,["and",["mod",{"y":1,"x":-1},0,12],
                            ["mod",{"y":1,"x":-1},6,18],[">",{"y":1,"x":-3},4]]), True),
        (sentence([["exists","n"]],["and",["mod",{"n":1},7,10**60+7],
                                          ["nmod",{"n":1},7,19],[">",{"n":1},10**100]]),True),
        (sentence([["exists","n"]],["and",["nmod",{"n":1},0,2],
                                          ["nmod",{"n":1},1,2]]),False),
        (sentence([],["not",["or"]]), True)
    ]
~~~

## graphs.py

~~~python
"""Finite-domain elimination with checkable minima and multiplicities."""
from itertools import product
from math import prod


def _require(ok):
    if not ok:
        raise ValueError("Invalid graph or certificate")


def _nat(v):
    return type(v) is int and v >= 0


def _indices(seq, n):
    _require(type(seq) is list and all(_nat(i) and i < n for i in seq))
    _require(len(set(seq)) == len(seq))
    return tuple(seq)


def _parse(p):
    _require(type(p) is dict and p.get("kind") == "graphs")
    task = p.get("task", "csp")
    common = {"kind", "task", "order", "budget"}
    budget = p.get("budget")
    _require("budget" not in p or _nat(budget))
    rules = []
    if task == "catalyst":
        _require(set(p) <= common | {"vertices", "edges", "inverted"})
        n = p["vertices"]
        _require(_nat(n) and budget is not None and budget > 0)
        _require(type(p["edges"]) is list)
        available = set(_indices(p["inverted"], n)) if "inverted" in p else range(n)
        dom = tuple(2 if i in available else 1 for i in range(n))
        for edge in p["edges"]:
            scope = _indices(edge, n)
            _require(scope)
            rules.append((scope, None))
        costs = None
    else:
        _require(task == "csp" and set(p) <= common | {"domains", "constraints", "costs"})
        _require(type(p["domains"]) is list)
        dom = tuple(p["domains"])
        n = len(dom)
        _require(all(_nat(d) and d for d in dom))
        costs = p.get("costs")
        if "costs" in p:
            _require(type(costs) is list and len(costs) == n)
            for d, row in zip(dom, costs):
                _require(type(row) is list and len(row) == d and all(map(_nat, row)))
        _require(type(p["constraints"]) is list)
        for spec in p["constraints"]:
            _require(type(spec) is dict and set(spec) == {"scope", "allowed"})
            scope = _indices(spec["scope"], n)
            _require(type(spec["allowed"]) is list)
            allowed = set()
            for row in spec["allowed"]:
                _require(type(row) is list and len(row) == len(scope))
                _require(all(_nat(a) and a < dom[i] for a, i in zip(row, scope)))
                allowed.add(tuple(row))
            rules.append((scope, allowed))
    given = _indices(p["order"], n) if "order" in p else None
    _require(given is None or len(given) == n)
    return task, dom, costs, rules, budget, given


def _plan(p):
    task, dom, costs, rules, budget, given = _parse(p)
    adj = {i: set() for i in range(len(dom))}
    for scope, _ in rules:
        for i in scope:
            adj[i].update(scope)
            adj[i].discard(i)
    order, borders = [], []
    work = 0
    while adj:
        if given is None:
            v = min(adj, key=lambda i: (dom[i] * prod(dom[j] for j in adj[i]), i))
        else:
            v = given[len(order)]
        border = adj.pop(v)
        order.append(v)
        borders.append(tuple(sorted(border)))
        work += dom[v] * prod(dom[j] for j in border)
        for j in border:
            adj[j].update(border)
            adj[j].difference_update((j, v))
    return task, dom, costs, rules, budget, order, borders, work


def bound(problem):
    """Exact number of bag assignments evaluated before any pruning."""
    try:
        return _plan(problem)[-1]
    except (ValueError, TypeError, KeyError, OverflowError):
        return None


def recognizes(problem):
    return bound(problem) is not None


def _tuples(dom, scope):
    for code in range(prod(dom[i] for i in scope)):
        values = []
        for i in reversed(scope):
            code, digit = divmod(code, dom[i])
            values.append(digit)
        yield tuple(reversed(values))


def solve(problem):
    try:
        task, dom, costs, rules, budget, order, borders, total = _plan(problem)
    except (ValueError, TypeError, KeyError, OverflowError):
        return None
    n = len(dom)
    pos = {v: k for k, v in enumerate(order)}
    original = [[] for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for scope, allowed in rules:
        original[min((pos[v] for v in scope), default=n)].append((scope, allowed))
    tables, choices = [], []
    spent = 0
    for k, (v, sep) in enumerate(zip(order, borders)):
        table, pick = {}, {}
        for key in _tuples(dom, sep):
            values = dict(zip(sep, key))
            best, count = None, 0
            for a in range(dom[v]):
                spent += 1
                values[v] = a
                cost = a if task == "catalyst" else (costs[v][a] if costs else 0)
                weight = 1
                for scope, allowed in original[k]:
                    t = tuple(values[i] for i in scope)
                    if not (any(t) if allowed is None else t in allowed):
                        weight = 0
                        break
                if not weight:
                    continue
                for j in children[k]:
                    low, num = tables[j][tuple(values[i] for i in borders[j])]
                    if not num:
                        weight = 0
                        break
                    cost += low
                    weight *= num
                if weight and (best is None or cost < best):
                    best, count = cost, weight
                    pick[key] = a
                elif weight and cost == best:
                    count += weight
            table[key] = [best, count]
        tables.append(table)
        choices.append(pick)
        children[min((pos[i] for i in sep), default=n)].append(k)

    low, count = 0, 1
    for k in children[n]:
        c, t = tables[k][()]
        low += c or 0
        count *= t
    if any(() not in allowed for _, allowed in original[n]):
        count = 0
    witness = None
    if count:
        witness = [0] * n
        for k in reversed(range(n)):
            witness[order[k]] = choices[k][tuple(witness[i] for i in borders[k])]
    optimum = None if not count else ((1 << low) if task == "catalyst" else low)
    cert = {"order": order, "tables": [list(t.values()) for t in tables],
            "optimum": optimum, "count": count, "witness": witness}
    if spent != total:
        raise ArithmeticError("Enumeration disagrees with the plan")
    return {"answer": optimum is not None and (budget is None or optimum <= budget),
            "certificate": cert, "work": spent}


def _check(p, result):
    # Scope elimination here uses a list of live relations, independently of
    # the solver's parent links and border construction.
    task, dom, costs, rules, budget, requested = _parse(p)
    n = len(dom)
    _require(type(result) is dict and set(result) == {"answer", "certificate", "work"})
    _require(type(result["answer"]) is bool and _nat(result["work"]))
    cert = result["certificate"]
    _require(type(cert) is dict and set(cert) ==
             {"order", "tables", "optimum", "count", "witness"})
    order = _indices(cert["order"], n)
    _require(len(order) == n and (requested is None or order == requested))
    _require(type(cert["tables"]) is list and len(cert["tables"]) == n)
    live = [(scope, "hard", allowed) for scope, allowed in rules]
    remaining = set(range(n))
    spent = 0
    for v, table in zip(order, cert["tables"]):
        if requested is None:
            around = {i: {i} for i in remaining}
            for scope, _, _ in live:
                for i in scope:
                    around[i].update(scope)
            _require(v == min(remaining, key=lambda i: (prod(dom[j] for j in around[i]), i)))
        remaining.remove(v)
        bucket = [rel for rel in live if v in rel[0]]
        live = [rel for rel in live if v not in rel[0]]
        sep = sorted({i for scope, _, _ in bucket for i in scope if i != v})
        rows = prod(dom[i] for i in sep)
        spent += dom[v] * rows
        _require(spent <= result["work"] and type(table) is list and len(table) == rows)
        for key, pair in zip(product(*(range(dom[i]) for i in sep)), table):
            _require(type(pair) is list and len(pair) == 2)
            target, multiplicity = pair
            _require((target is None or _nat(target)) and _nat(multiplicity))
            # A row has to certify a lower bound on *each* feasible alternative
            # and account exactly for the mass attaining that bound.
            mass = 0
            values = dict(zip(sep, key))
            for a in range(dom[v]):
                values[v] = a
                score = a if task == "catalyst" else (costs[v][a] if costs else 0)
                ways = 1
                for scope, typ, entries in bucket:
                    if typ == "hard":
                        if entries is None:
                            legal = sum(values[i] for i in scope) >= 1
                        else:
                            legal = tuple(values[i] for i in scope) in entries
                        if not legal:
                            ways = 0
                            break
                    else:
                        index = 0
                        for i in scope:
                            index = index * dom[i] + values[i]
                        term, how_many = entries[index]
                        if not how_many:
                            ways = 0
                            break
                        score += term
                        ways *= how_many
                if ways:
                    _require(target is not None and target <= score)
                    if target == score:
                        mass += ways
            _require(mass == multiplicity and (target is None) == (mass == 0))
        live.append((sep, "message", table))

    _require(spent == result["work"] and _nat(cert["count"]))
    value, count = 0, 1
    for scope, typ, entries in live:
        _require(not scope)
        if typ == "hard":
            count *= int(() in entries)
        else:
            val, num = entries[0]
            value += val or 0
            count *= num
    _require(count == cert["count"])
    witness = cert["witness"]
    optimum = cert["optimum"]
    if not count:
        return witness is None and optimum is None and result["answer"] is False
    _require(_nat(optimum) and optimum == ((1 << value) if task == "catalyst" else value))
    _require(type(witness) is list and len(witness) == n)
    _require(all(_nat(a) and a < d for a, d in zip(witness, dom)))
    if task == "catalyst":
        _require(sum(witness) == value)
        _require(all(any(witness[i] for i in edge) for edge in p["edges"]))
    else:
        _require(sum(costs[i][a] if costs else 0 for i, a in enumerate(witness)) == value)
        for rule in p["constraints"]:
            _require([witness[i] for i in rule["scope"]] in rule["allowed"])
    return result["answer"] == (budget is None or optimum <= budget)


def verify(problem, result):
    """Check every local inequality and attainment count, then the witness."""
    try:
        return _check(problem, result)
    except (ValueError, TypeError, KeyError, IndexError, OverflowError):
        return False


def examples():
    star = {"kind": "graphs", "task": "catalyst", "vertices": 5,
            "edges": [[0, i] for i in range(1, 5)], "budget": 2}
    return [
        (star, True),
        ({**star, "inverted": [1, 2, 3, 4]}, False),
        ({**star, "inverted": [1, 2]}, False),
        ({"kind": "graphs", "task": "catalyst", "vertices": 5,
          "edges": [[0, 1, 2], [2, 3, 4]], "budget": 2}, True),
        ({"kind": "graphs", "domains": [2, 3, 2],
          "constraints": [{"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
                          {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}],
          "costs": [[0, 2], [0, 0, 0], [1, 0]], "budget": 1}, True),
        ({"kind": "graphs", "domains": [2] * 3,
          "constraints": [{"scope": [i, (i + 1) % 3], "allowed": [[0, 1], [1, 0]]}
                          for i in range(3)]}, False),
    ]
~~~
