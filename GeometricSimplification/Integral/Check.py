"""Exact finite tests of additive coverage, conductor costs and parity."""
from itertools import product, combinations
from math import ceil, sqrt
from fractions import Fraction


def finite_groups():
    tests = 0
    for a, b in [(n, 1) for n in range(1, 13)] + [(2, 2), (4, 2), (3, 3), (4, 3)]:
        g = set(product(range(a), range(b)))
        u = {(0, 0), (1 % a, 0), (0, 1 % b)}
        add = lambda x, y: {((i+k) % a, (j+l) % b)
                            for i, j in x for k, l in y}
        for size in range(1, len(g)+1):
            for t in combinations(sorted(g), size):
                step = add(t, u)
                reached = {(0, 0)}
                for _ in range((len(g)+size-1)//size):
                    reached = add(reached, step)
                    if reached == g:
                        break
                assert reached == g
                tests += 1
    return tests


def quotient_costs():
    tests = 0
    for n in range(3, 51):
        # Build S independently as l successive additions of {0,1,n}.
        layers = [{0}]
        for _ in range(1, 2*n+2):
            layers.append({i+j for i in layers[-1] for j in (0, 1, n)})
        # Every residual is a canonical probe plus nonnegative basis columns.
        for t in range(n-1):
            ok = ((n*t in layers[2*t]) +
                  sum(n*t+r in layers[2*t+1] for r in range(1, n)))
            assert ok == t+2
            tests += 1
    return tests


def shared_calls():
    """Exact second moment for paired reuses in cyclic groups."""
    tests = 0
    for n in range(1, 18):
        def convol(x, y):
            return [sum(x[a]*y[(i-a) % n] for a in range(n))
                    for i in range(n)]

        def mult_difference(k):
            out = [0]*n
            for v in range(1-k, k):
                out[v % n] += k-abs(v)
            return out

        # f(i) = w[i]/2, testing integral and randomized solvers.
        cases = [[2]*s+[0]*(n-s) for s in range(1, n+1)]
        cases.extend([[(i*i+a*i+1) % 3 for i in range(n)]
                      for a in range(3)])
        cases.append([2*(i % 2 == 0) for i in range(n)])
        for w in cases:
            alpha = Fraction(sum(w), 2*n)
            q = ceil(4/alpha)
            j = (q-1).bit_length()
            # Unnormalized autocorrelation of w, also law of A-B.
            auto = convol(w, [w[-i] for i in range(n)])
            # Two trials reuse their A,B pair. Its contribution to
            # T-T' is (U-U')*(A-B). Integrate out that shared pair.
            pair = [0]*n
            for i, mass in enumerate(mult_difference(2*q)):
                for k, weight in enumerate(auto):
                    pair[(i*k) % n] += mass*weight
            law = [1]+[0]*(n-1)
            for _ in range(4*j):
                law = convol(law, pair)
            for p in range(2, min(n, q)+1):
                if n % p == 0 and all(p % d for d in range(2, p)):
                    for _ in range(j):
                        law = convol(law, mult_difference(q))
            moment = Fraction(sum(v*a for v, a in zip(law, auto)),
                              4*n*sum(law))
            assert 0 <= moment-alpha**2 <= alpha/(4**j)
            tests += 1
    return tests


def tent_law():
    tests = 0
    for b in range(1, 18):
        prob = {i:(b+1-abs(i))**2 for i in range(-b, b+1)}
        denom = sum(prob.values())
        for r in range(1, b+2):
            overlap = sum(min(p, prob.get(r-i, 0)) for i,p in prob.items())
            tv = 1-Fraction(overlap, denom)
            assert tv**2 <= Fraction(3*r*r, (b+1)**2)
            tests += 1
    return tests


def stars():
    choices = list(product((0, 1),repeat=3))
    # A spoke is coded 0, the edge opposite it is coded 1.
    def connected(bits):
        pairs = [({0, i} if bit == 0 else {0, 1, 2, 3}-{0, i})
                 for i, bit in enumerate(bits, 1)]
        vertices = {0}
        for _ in range(3):
            for e in pairs:
                if e & vertices:
                    vertices |= e
        return len(vertices) == 4
    assert [x for x in choices if connected(x)] == [
        (0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0)]
    tests = 0
    for b in range(1, 14):
        m = 2*b
        count = 0
        for x in product(range(2*m-b, 2*m+b+1),repeat=3):
            w = [8*m-sum(x)] + [sum(x)-2*i for i in x]
            assert min(w) >= 0 and sum(w) == 8*m
            for i in range(3):
                assert 2*x[i] == sum(w[1:])-w[i+1]
            ok = all(i % 2 == 0 for i in w)
            assert ok == (sum(x) % 2 == 0)
            count += ok
            tests += 1
        assert abs(2*count-(2*b+1)**3) == 1
    return tests


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    print(f"{finite_groups()} nonempty residue sets, {quotient_costs()} conductor levels checked.")
    print(f"{tent_law()} tent shifts and {stars()} graphic parity perturbations checked.")
    print(f"{shared_calls()} shared-call second moments checked.")
