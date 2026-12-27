"""Small exhaustive checks for the cylinder tests. Python 3.10+."""

from itertools import permutations, product
from math import factorial


def sign(perm):
    return (-1)**sum(x > y for i, x in enumerate(perm) for y in perm[i+1:])


def partitions(n, labels=()):
    if len(labels) == n:
        yield labels
    else:
        for x in range(max(labels, default=-1)+2):
            yield from partitions(n, labels+(x,))


def wire_test(k):
    terms = []
    for perm in permutations(range(k+1)):
        for mask in range(1 << (k+1)):
            wires = [(i, k+1+j) for i, j in enumerate(perm) if mask >> i & 1]
            terms.append((sign(perm)*(-1)**(k+1-len(wires)), wires))
    count = 0
    for rel in partitions(2*k):
        a, b = rel[:k], rel[k:]
        total = 0
        for coeff, wires in terms:
            labels = [-1, *a, -2, *b]
            for i, j in wires:
                old, new = labels[i], labels[j]
                labels = [new if v == old else v for v in labels]
            if labels[0] == labels[k+1]:
                total += coeff
        expected = 0
        if len(set(a)) == k and set(a) == set(b):
            expected = sign([a.index(x) for x in b])*(-1)**k*factorial(k)
        assert total == expected
        count += 1
    return count


def layer_test(width, diagonal):
    k = 2*width//3 if diagonal else width//2
    edges = [(j, j+width) for j in range(width)]
    for j in range(width):
        r = (j+1) % width
        if diagonal:
            edges.append((j, width+r))
        else:
            edges.extend([(j, r), (j+width, r+width)])
    hits = 0
    for bits in product(range(2), repeat=2*width):
        labels = [i if x else -1 for i, x in enumerate(bits)]
        for i, j in edges:
            if bits[i] and bits[j]:
                old, new = labels[i], labels[j]
                labels = [new if v == old else v for v in labels]
        spanning = (set(labels[:width]) & set(labels[width:])) - {-1}
        if len(spanning) >= k:
            hits += 1
            mod = 3 if diagonal else 2
            c = bits[:width].index(0)
            assert all(bits[j] == (j % mod != c) for j in range(width))
            d = (c-1) % mod if diagonal else c
            assert all(bits[j+width] == (j % mod != d) for j in range(width))
    assert hits == (3 if diagonal else 2)
    return 1 << (2*width)


if __name__ == "__main__":
    print(sum(wire_test(k) for k in range(1, 4)), "port partitions passed")
    print(sum(layer_test(w, False) for w in [6, 8]) +
          sum(layer_test(w, True) for w in [6, 9]), "layer pairs passed")
