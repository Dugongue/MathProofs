"""Finite checks for the bounded-rank argument. Run with assertions enabled."""
from itertools import product, combinations

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def bits(s):
    while s:
        x = s & -s
        yield x
        s ^= x


def maximal(universe, ok):
    return {s for s in ok if all(s | x not in ok for x in bits(universe ^ s))}


def exchange(universe, edges):
    """Recursion on rank via induced links. Edges are bit masks."""
    if 0 in edges:
        return set()
    if all(e.bit_count() <= 1 for e in edges):
        return {universe ^ sum(set(edges))}

    def extend(s):
        for x in bits(universe ^ s):
            if all((s | x) & e != e for e in edges):
                s |= x
        return s

    queue = [extend(0)]
    seen = set(queue)
    for s in queue:
        for x in bits(universe ^ s):
            link = {e ^ x for e in edges if e & x and (e ^ x) & s == e ^ x}
            local = set()
            for keep in exchange(s, link):
                child = extend(keep | x)
                assert child & s == keep and child not in local
                local.add(child)
                if child not in seen:
                    queue.append(child)
                    seen.add(child)
    return seen


def test(q, t, points, k, clauses, full):
    # Small prime fields. A clause is a list of (block, coefficient, value)
    # tests joined by OR, allowing repeated and opposite conditions.
    m, r, width = len(clauses), t + 1, len(points)
    assert m <= q and k >= r and len(set(points)) == width
    n = width*k
    allv = (1 << n)-1
    blocks = [((1 << width)-1) << (i*width) for i in range(k)]
    lit = [sum(1 << (i*width+u) for i in range(k) for u, p in enumerate(points)
               if any(i == block and p[j] == val for block, j, val in clause))
           for clause in clauses]
    fibers = [[sum(1 << (i*width+u) for i in range(k) for u, p in enumerate(points)
                   if sum(c*a**j for j, c in enumerate(p)) % q == z)
               for z in range(q)] for a in range(m)]

    def independent(s):
        for b in blocks:
            y = s & b
            if y.bit_count() >= 2 and not any(
                not (s & lit[j]) and any(y & f == y for f in fibers[j])
                for j in range(m)):
                return False
        return True

    good = {s for s in range(allv+1) if independent(s)}
    bad = {s for s in range(allv+1) if s not in good
           and all(s ^ x in good for x in bits(s))}
    assert max(map(int.bit_count, bad), default=0) <= r
    mis = maximal(allv, good)
    assert exchange(allv, bad) == mis
    answers = {s for s in mis if all((s & b).bit_count() == 1 for b in blocks)}
    if full:
        expected = {sum(a) for a in product(*(list(bits(b)) for b in blocks))
                    if all(sum(a) & l for l in lit)}
        assert expected == answers
    listed = set()
    for codes in product(range(-1, (m+1)*q), repeat=k):
        labels = {code//q-1 for code in codes if code >= q}
        if not labels:
            continue
        permitted = allv
        for j in labels:
            permitted &= ~lit[j]
        s = 0
        for code, b in zip(codes, blocks):
            if code < 0:
                continue
            j = min(labels) if code < q else code//q-1
            y = b & permitted & fibers[j][code % q]
            if (code < q and y.bit_count() != 1) or (code >= q and y.bit_count() < 2):
                break
            s |= y
        else:
            if s in mis:
                listed.add(s)
    assert listed == mis-answers
    ugood = {s for s in range(allv+1) if s.bit_count() < r or s in good}
    umis = maximal(allv, ugood)
    assert umis - answers == ({s for s in listed if s.bit_count() >= r}
                             | {s for s in umis if s.bit_count() < r})
    return len(mis), len(answers), len(listed)


p2 = list(product(range(2), repeat=2))
cases = [test(2, 2, p2, 3, [a, b], True)
         for a, b in combinations([[(i, j, z)] for i, j, z in
                                    product(range(3), range(2), range(2))], 2)]
cases.append(test(2, 2, p2, 4, [[(0, 0, 1), (1, 1, 0)], [(2, 0, 1)]], True))
# Restricted coefficient alphabets stress collisions at two distinct labels.
cases.append(test(3, 3, [(0, 0, 0), (0, 2, 1), (1, 1, 1), (1, 2, 0)],
                  4, [[(0, 0, 1)], [(1, 1, 2)], [(2, 2, 0)]], False))
print(len(cases), "instances with exact obstruction, maximality, decoding,",
      "uniformity and exchange checks.")
print("Totals for maximal sets, selectors and listed sets:", tuple(map(sum, zip(*cases))))
