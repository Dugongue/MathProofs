"""Finite tests of comparison graphs and the single missing place. Python 3.10+."""
from itertools import product
from math import gcd


def graph_test():
    # Minimal point 0. The closure of 1 is {1,2,3}. Point 4 lies on a different branch.
    closures = [{0, 1, 2, 3, 4}, {1, 2, 3}, {2}, {3}, {4}]
    arrows = [(x, s) for s, cls in enumerate(closures) for x in cls if x != s]

    def connected(vertices, chosen):
        seen = {min(vertices)}
        while True:
            nxt = seen | {v for edge in chosen if seen.intersection(edge)
                          and vertices.issuperset(edge) for v in edge}
            if nxt == seen:
                return seen == vertices
            seen = nxt

    def assignments(supports):
        slots = [(s, x) for s in supports for x in sorted(closures[s])]
        for bits in product(range(2), repeat=len(slots)):
            table = dict(zip(slots, bits))
            yield {e for e in arrows if any(table[s, e[0]] != table[s, e[1]]
                                            for s in supports if e[1] in closures[s])}

    n = 0
    for supports in ((0,), (0, 1), tuple(range(5))):
        # Independent binary sections on the indicated supports model the obstruction.
        bad = [conflicts for conflicts in assignments(supports) if conflicts]
        for bits in product(range(2), repeat=len(arrows)):
            chosen = {a for a, b in zip(arrows, bits) if b}
            detected = all(conflicts & chosen for conflicts in bad)
            assert detected == all(connected(closures[s], chosen) for s in supports)
            n += 1
    print(n, "finite diagram tests passed")


def local_tests():
    # At p test all x,y,A,B for each unit u with F(v)=v^2-1 and a=p.
    # The model with a=1 must have the same chart coordinates.
    tests = 0
    for p, n in [(2, 2), (2, 4), (2, 8), (3, 3), (3, 9), (5, 5), (7, 7)]:
        units = [i for i in range(n) if i % p]
        for u in units:
            for a in (1, p):
                c = 6*p*((a*u)**2-1) % n
                for y in units:
                    d = (2*y+c) % n
                    actual = {(x, A, B) for x, A, B in product(units, range(n), range(n))
                              if (x+d) % p and (A*(x-c)+B*d-1) % n == 0}
                    seen = set()
                    for r, h in product(units, range(n)):
                        if p == 2:
                            x, B = r, h
                            A = (1-B*d)*pow(x-c, -1, n) % n
                        elif (1-r) % p:
                            x, A = -d*r % n, h
                            B = (1-A*(x-c))*pow(d, -1, n) % n
                        else:
                            continue
                        assert (x, A, B) not in seen
                        seen.add((x, A, B))
                    assert seen == actual
                    tests += 1

        # Away from p the scaling respects all divisibility maps among tested moduli.
        for m in range(2, 41):
            if gcd(p, m) != 1:
                continue
            for u in range(m):
                if gcd(u, m) != 1:
                    continue
                a = p**3
                scaled = a*u % m
                assert scaled*pow(a, -1, m) % m == u
                assert ((a*u)**2-1) % m == (scaled**2-1) % m
                for d in range(2, m):
                    if m % d == 0:
                        assert scaled % d == a*(u % d) % d
    print(tests, "local chart enumerations and complementary scaling passed")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    graph_test()
    local_tests()
