"""A finite action compiled to rank-three partial symmetric matrices.
Only the test example is implemented. Run with Python 3.10+ and assertions.
"""
from itertools import product
from math import gcd

# Substitution x -> sign * x^j in Z[x]/(x^4), with (0,4) the zero map.
maps = [(s, j) for j in (1, 2, 3) for s in (1, -1)] + [(0, 4)]
identity = (1, 1)


def comp(g, f):
    s, i = g
    t, j = f
    return (s * t**i, i*j) if i*j < 4 else (0, 4)


def evaluate(f, x):
    s, j = f
    return s*x**j


def dot(v, w):
    return sum(a*b for a, b in zip(v, w))


def example(x):
    # Internal labels within one block are integers, including private frames.
    basis = [(1,0,0), (0,1,0), (0,0,1)]
    values, edges, sources, outputs = {}, {}, {}, {}

    def pin(a, b, u=0):
        assert a != b and u in (0, 1) and frozenset((a,b)) not in edges
        edges[frozenset((a,b))] = u

    for i, v in product(range(3), range(3)):
        values[('anchor', i, v)] = basis[v]
        for j in range(i):
            for w in range(3):
                pin(('anchor', i, v), ('anchor', j, w), int(v == w))
    previous = None
    for f in maps:
        nextid = 0
        last = {}

        def row(vector, fixed):
            nonlocal previous, nextid
            block = [(f, nextid+j) for j in range(4)]
            nextid += 4
            r, triple = block[0], block[1:]
            values[r] = vector
            for i, a in enumerate(triple):
                values[a] = basis[i]
                for j in range(3):
                    b = previous[j] if previous else ('anchor', i, j)
                    pin(a, b, int(i == j))
            previous = triple
            for j in fixed:
                pin(r, triple[j], vector[j])
            return r

        def diag():
            d = row((1,-1,0), (0,2))
            pin(d, row((1,1,0), (0,1,2)))
            return d

        def wire(g, fixed=False):
            t = evaluate(g, evaluate(f, x))
            a = row((t,t,1), (0,2) if fixed else (2,))
            pin(a, diag())
            b = row((1,0,-t), (0,1))
            c = row((0,1,-t), (0,1))
            pin(a, b)
            pin(a, c)
            if g in last:
                pin(last[g], b)
            last[g] = a
            return t, a, b, c

        zero = (0, 4)
        wire(zero, True)
        for j in [1, 2, 3]:
            t, _, a, _ = wire((1,j))
            _, _, _, b = wire(identity)
            z, _, _, c = wire((1,j+1) if j < 3 else zero)
            r = row((t,z,1), (2,))
            pin(r, a)
            pin(r, c)
            u = evaluate(f, x)
            w = row((1,u,1), (0,2))
            pin(w, b)
            v = row((u,-1,0), (2,))
            pin(v, w)
            minus = row((0,-1,0), (0,2))
            pin(minus, diag(), 1)
            pin(v, minus, 1)
            pin(r, v)
            # x^j + (-x^j) = 0
            _, _, e, _ = wire((1,j))
            _, _, _, h = wire((-1,j))
            _, _, z1, _ = wire(zero)
            r = row((t,-t,1), (2,))
            pin(r, e)
            pin(r, h)
            rz = row((0,0,1), (1,2))
            pin(rz, z1)
            ell = row((1,1,0), (0,1))
            pin(ell, rz)
            pin(r, ell)
        for g in maps:
            outputs[f,g] = wire(g)[1]
        wire(identity)  # Separate the last output from the first incoming slot.
        # Pad with a slot for every conceivable incoming comparison.
        for pair in product(maps, repeat=2):
            sources[f,pair] = wire(identity)[2]
    for f,g in product(maps, repeat=2):
        pin(outputs[f,g], sources[comp(g,f),(f,g)])
    return values, edges


def pull(h, r):
    return r if r[0] == 'anchor' else (comp(r[0], h), r[1])


def action_test():
    values, pins = example(0)
    deg = dict.fromkeys(values, 0)
    for pair in pins:
        for k in pair:
            deg[k] += 1
    assert max(deg.values()) == 7
    for r in values:
        assert pull(identity, r) == r
        for f,g in product(maps, repeat=2):
            assert pull(f, pull(g, r)) == pull(comp(g,f), r)
    cases = 0
    for modulus in (4,8,9,16):
        for x in range(modulus):
            if pow(x, 4, modulus):
                continue
            val, obs = example(x)
            assert pins == obs
            for edge,b in pins.items():
                i,j = edge
                assert (dot(val[i],val[j])-b) % modulus == 0
            for h in maps:
                target,_ = example(evaluate(h,x) % modulus)
                for r in val:
                    assert all((a-b) % modulus == 0 for a,b in zip(val[pull(h,r)],target[r]))
                cases += 1
    print("Rows",len(values),"pins",len(pins),"maximum pin degree",max(deg.values()))
    print("All 49 composition laws on all indices and",cases,"actions on nilpotent inputs passed.")


def coherence_test():
    count = 0
    for L in range(1, 51):
        # Minimal possible scaling exponent via direct divisibility.
        k = next(k for k in range(2,12) if all(
            not (L % (p**k) == 0) for p in range(2,L+1)))
        s = sum(gcd(i,L)==1 for i in range(1,L+1))
        for x in range(-5*L,5*L+1):
            y, r = divmod(x**k, L**(k-1))
            assert (r==0) == (x % L==0)
            if not r:
                assert y % L==0
            count += 1
        for p in (2,3,5,7,11):
            b = L
            while b % p == 0:
                b //= p
            assert (pow(p,s,b)-1) % b == 0
    print(count,"scaled divisibility tests and 250 unit rescalings passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    action_test()
    coherence_test()
