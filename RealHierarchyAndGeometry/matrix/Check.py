"""Exact regression tests for the real hierarchy and geometry arguments."""
from fractions import Fraction as F
from itertools import product, combinations, permutations


def scale_checks():
    # Compare exponents, avoiding evaluation of enormous powers.
    cases = 0
    for m in range(1, 6):
        for base in range(2, 9):
            tuples = list(product(range(base), repeat=m))
            assert sorted(tuples, key=lambda a: a[::-1]) == sorted(
                tuples, key=lambda a: sum(x * base**i for i, x in enumerate(a)))
            cases += len(tuples)
    print("Distinct monomials in nested sign orders:", cases)
    # The worst-case family from Sharpness. Test every coordinate cell
    # (including endpoints) of the forbidden intervals in absolute value.
    cells = 0
    for d in range(1, 5):
        for k in (2, 3):
            roots = [F(1, 2)]
            for _ in range(d):
                roots.append(roots[-1]**(2*k))
            bad = [r*r/2 for r in roots[:-1]]
            gaps = [(r**(2*k), r) for r in roots]
            assert all(lo < b < hi-lo for b, (lo, hi) in zip(bad, gaps))
            ends = sorted({F(0), F(1)} | set(roots) | {lo for lo, hi in gaps})
            samples = ends + [(a+b)/2 for a, b in zip(ends, ends[1:])]
            masks = [sum(1 << i for i, (a, b) in enumerate(gaps) if a < v < b)
                     for v in samples]
            for vals in product(masks, repeat=d):
                union = 0
                for v in vals:
                    union |= v
                assert union != (1 << (d+1))-1
                cells += 1
    print("Scale covering cells:", cells)


def rigid_checks():
    count = 0
    for n in range(3, 7):
        c = [(0,)*n, (100,) + (0,)*(n-1)]
        for i in range(n):
            c.append(tuple(c[1][j] + (i == j)*10**(i+4) for j in range(n)))
        dist = {(i,j): sum((a-b)**2 for a,b in zip(x,y))
                for i,x in enumerate(c) for j,y in enumerate(c)}

        def close(a,b):
            # |sqrt(a)-sqrt(b)| <= 10
            return a+b <= 100 or (a+b-100)**2 <= 4*a*b

        pairs = list(combinations(range(len(c)), 2))
        allowed = [p for p in permutations(range(len(c))) if all(
            close(dist[i,j], dist[p[i],p[j]]) for i,j in pairs)]
        assert allowed == [tuple(range(len(c)))]
        count += 1
    print("Unique rigid center matchings in dimensions of Q tested:", count)


def logic_checks():
    # All predicates on three Boolean inputs. Independently measure the
    # shattering number and the translated two-way main-cluster test.
    v = [F(-1,20), F(1,20)]
    labels = list(product(v, repeat=3))
    w = F(399,401)
    z0 = F(40,401)
    assert z0*z0 + w*w == 1 and w >= F(9,10)
    safety = {(0,y,0,F(3,2)) for y in v}
    left = safety | {(0,y,0,0) for y in v}
    universe = set(product(v, range(3)))

    def covered(a,b):
        return all(any(sum((i-j)**2 for i,j in zip(p,q)) <= 1 for q in b) for p in a)

    for table in product([False, True], repeat=8):
        good = {t for t,b in zip(labels,table) if b}
        wins = any(all(any((x,y,z) in good for z in v) for y in v) for x in v)
        right = safety | {(x,y,z0 if z>0 else -z0,w) for x,y,z in good}
        def match(t):
            a = {(x+t,y,z,h) for x,y,z,h in left}
            return covered(a,right) and covered(right,a)
        assert wins == any(match(t) for t in v+[F(0)])
        fibers = [set()]
        for x in v:
            for b0,b1,b2 in product(range(2), repeat=3):
                if not b0 or (x,v[b1],v[b2]) in good:
                    # Here b1,b2 are a two-bit universal block, no inner witness.
                    fibers.append({(x,i) for i,b in enumerate((b0,b1,b2)) if b})
        shattered = any(len({frozenset(f.intersection(a)) for f in fibers}) == 8
                        for a in combinations(universe,3))
        assert shattered == any(all((x,y,z) in good for y,z in product(v, repeat=2)) for x in v)
    print("Boolean tables for matching and shattering:", 256)


if __name__ == "__main__":
    scale_checks()
    rigid_checks()
    logic_checks()
