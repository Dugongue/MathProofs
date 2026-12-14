"""Check the factor bound by exact reconstruction and noisy pivot decoding."""
from itertools import product, combinations
from fractions import Fraction as F
from BorderChecks import compatible_graph, forms


def test(m, edges):
    color = next((c for c in product((1, 2, 3), repeat=m)
                  if all(c[i] != c[j] for i, j in edges)), None)
    if not color:
        return False
    groups, allowed = compatible_graph(m, edges)
    N = sum(map(len, groups))+1
    g = len(groups)-2
    baselines, changes = [], []
    for b in (0, 1):
        base = {0, groups[-1][b]}
        for j, group in enumerate(groups[:-1]):
            base.add(group[color[j % m] if j//m == b else 0])
        baselines.append(base)
        for j, group in enumerate(groups[:-1]):
            if j//m != b:
                changes.extend((b, i, base-{group[0]} | {i}) for i in group[1:])
    full = baselines + [c for _, _, c in changes]
    pairs = sorted(allowed)
    points = full + [{0, i, j} for i, j in pairs]
    slices = list(forms(m, edges))
    assert len(slices) == len(points)
    used = set()
    for M in slices:
        q = [M.get((0, i), 0) for i in range(N)]
        for i, j in pairs:
            q[i] -= M.get((i, j), 0)
            q[j] -= M.get((i, j), 0)
        initial = [-q[v] for v in groups[-1]]
        coeffs = initial.copy()
        for b, i, _ in changes:
            change = -q[i]-sum(w for base, w in zip(baselines, initial) if i in base)
            coeffs[b] -= change
            coeffs.append(change)
        fixes = {e: g*M.get(e, 0) for e in pairs}
        for point, w in zip(full, coeffs):
            if w:
                for e in combinations(sorted(point-{0}), 2):
                    fixes[e] -= w
        coeffs.extend(fixes.values())
        assert max(map(abs, coeffs)) <= 12*N
        result = {}
        for h, (point, w) in enumerate(zip(points, coeffs)):
            if w:
                used.add(h)
                for ij in product(point, repeat=2):
                    result[ij] = result.get(ij, 0)+w
        assert {ij:v for ij,v in result.items() if v} == {ij:g*v for ij,v in M.items()}
    assert len(used) == len(points)

    delta = F(1, 10**5*N**6)
    eps = delta/(100*N*len(points))
    # Perturb both factors by at most eps per entry, keeping the third.
    assert (2*eps+eps**2)*12*N*len(points)/g <= delta
    for point in reversed(points):
        x = [int(i in point)+(-1)**i*eps for i in range(N)]
        y = [int(i in point)-eps for i in range(N)]
        decoded = {i for i in range(N) if x[i]*y[0]/(x[0]*y[0]) > F(1,2)}
        assert decoded == point
        if len(decoded) == 3:
            continue
        b = next(j for j, v in enumerate(groups[-1]) if v in decoded)
        cols = [next(c for c, v in enumerate(group) if v in decoded)
                for group in groups[b*m:(b+1)*m]]
        assert min(cols) > 0 and all(cols[i] != cols[j] for i,j in edges)
    return True


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    count = 0
    for m in range(1, 5):
        pairs = list(combinations(range(m), 2))
        for flags in product((0,1), repeat=len(pairs)):
            count += test(m, {e for e, flag in zip(pairs, flags) if flag})
    assert count == 74
    print(count, "exact integer reconstructions and perturbation checks passed.")
