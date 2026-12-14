"""Exact finite examples for simultaneous strategies. Run with assertions enabled."""
from itertools import product
from collections import defaultdict
from math import comb


def signs():
    # Each local root can choose either sign. A target sign at each vertex of
    # the full cube couples the choices on three observed coordinate pairs.
    cells = list(product(range(2), repeat=3))
    views = [(0, 1), (1, 2), (2, 0)]
    out = defaultdict(int)
    for choices in product((0, 1), repeat=12):
        target = tuple(sum(choices[4*i+2*x[a]+x[b]]
                           for i, (a, b) in enumerate(views)) % 2 for x in cells)
        out[target] += 1
    # Every local assignment contributes its sign twice. Check the converse.
    for target in product((0, 1), repeat=8):
        assert out.get(target, 0) == (32 if sum(target) % 2 == 0 else 0)
    return len(out)


def copying():
    # Independent complex square roots alpha_i, beta_j, gamma_k at generic
    # challenge entries. Track monomial exponents, no numerical evaluation.
    # X=alpha*beta, Y=beta*gamma, Z=gamma*alpha. XYZ equals abc.
    table = {(0, 0, 0): ((0, 1), (1, 2), (0, 2))}
    sizes = [1, 1, 1]
    symbol = {(i, 0): i for i in range(3)}
    for j in [2, 0, 2, 1, 2, 1, 0]:
        old = symbol[j, 0]
        new = symbol[j, sizes[j]] = len(symbol)
        for point, responses in list(table.items()):
            if point[j]:
                continue
            key = list(point)
            key[j] = sizes[j]
            table[tuple(key)] = tuple(tuple(new if z == old else z for z in monomial)
                                      for monomial in responses)
        sizes[j] += 1
    local = {}
    assert set(table) == set(product(*(range(m) for m in sizes)))
    for point, responses in table.items():
        for monomial, (a, b) in zip(responses, [(0, 1), (1, 2), (0, 2)]):
            key = (a, b, point[a], point[b])
            assert local.setdefault(key, monomial) == monomial
            assert monomial == (symbol[a, point[a]], symbol[b, point[b]])
        assert sorted(sum(responses, ())) == sorted([symbol[j, point[j]] for j in range(3)]*2)
    return len(table), len(local)


def leading():
    # P=(a-b)^m*(Z^2-a). Even after a=b the menu equation must survive.
    # Sparse keys are powers of (t,u,v), values are coefficient pairs for (1,Z^2).
    count = 0
    for m in range(9):
        for a, b in product(range(-2, 3), repeat=2):
            d = defaultdict(lambda: [0, 0])
            for r in range(m+1):
                for j in range(r+1):
                    c = comb(m, r)*comb(r, j)*(a-b)**(m-r)*(-1)**(r-j)
                    d[r, j, r-j][0] -= c*a
                    d[r, j, r-j][1] += c
                    d[r+1, j+1, r-j][0] -= c
            key = min(k for k, value in d.items() if any(value))
            x, y = d[key]
            assert y and x == -a*y
            assert key == ((m, 0, m) if a == b else (0, 0, 0))
            count += 1
    return count


def trees():
    # Index roots of unity of order dividing ell^depth by exponents modulo
    # ell^depth. Multiplying an exponent by ell models the parent map.
    count = 0
    for ell in [2, 3, 5]:
        for depth in range(1, 5):
            n = ell**depth
            children = [[] for _ in range(n)]
            for v in range(1, n):
                children[v*ell % n].append(v)
            levels = [{0}]
            for step in range(depth):
                levels.append({y for x in levels[-1] for y in children[x]})
                assert len(levels[-1]) == (ell-1)*ell**step
            assert set.union(*levels) == set(range(n))
            # Compare all directed graphs on two labels and all root labels.
            for mask in range(16):
                edges = {(i, j) for i, j in product(range(2), repeat=2)
                         if mask & (1 << (2*i+j))}
                available = {}
                path = {0, 1}
                for i in range(depth, -1, -1):
                    for x in levels[i]:
                        available[x] = {a for a in [0, 1]
                                        if all(any((a, b) in edges for b in available[y])
                                               for y in children[x])}
                        assert available[x] == path
                    path = {a for a, b in edges if b in path}
                count += 2
    return count


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    print("Attainable sign tables out of 256:", signs())
    print("Copied cells and local variables:", copying())
    print("Leading coefficient checks:", leading())
    print("Tree and path comparisons:", trees())
