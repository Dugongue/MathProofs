"""Independent checks by perfect matching enumeration and direct witness tests."""
import unittest
from itertools import product
import random
import covers


def direct(cycles):
    n = sum(map(len, cycles))
    m = n // 2
    edges = [[] for _ in range(m)]
    base = 0
    for c in cycles:
        for j, e in enumerate(c):
            edges[e].append(base+j)
            edges.append([base+j, base+(j+1) % len(c)])
        base += len(c)

    def match(vs):
        if not vs:
            yield ()
            return
        v = min(vs)
        for i, edge in enumerate(edges):
            if v in edge and set(edge) <= vs:
                for rest in match(vs-set(edge)):
                    yield (i,) + rest

    choices = list(match(set(range(n))))
    target = [1]*m + [2]*n
    def complete(k):
        if not k:
            return 1
        s = 0
        for row in choices:
            if all(target[e] for e in row):
                for e in row:
                    target[e] -= 1
                s += complete(k-1)
                for e in row:
                    target[e] += 1
        return s
    return complete(5)


def check(cycles, w):
    assert len(w["rims"]) == len(cycles)
    for c, row in zip(cycles, w["rims"]):
        assert len(c) == len(row)
        for j, i in enumerate(c):
            assert sorted(w["matching"][i]+row[j-1]+row[j]) == list(range(6))


def pairings(ports):
    if not ports:
        yield []
        return
    for j in range(1, len(ports)):
        for rest in pairings(ports[1:j]+ports[j+1:]):
            yield [(ports[0], ports[j])] + rest


class TestCovers(unittest.TestCase):
    def test_universal(self):
        for n in (2, 4, 6, 8, 10):
            known = {w for w, _, _ in covers.patterns(n)}
            for pairs in pairings(list(range(n))):
                def works(colors):
                    word = [0]*n
                    for a, (i, j) in zip(colors, pairs):
                        word[i] = word[j] = a
                    d = {}
                    return tuple(d.setdefault(a, len(d)) for a in word) in known
                universal = all(works(c) for c in product(range(5), repeat=n//2))
                self.assertEqual(universal, n <= 6 and all(j-i in (1, n-1) for i,j in pairs))

    def test_counts(self):
        for cycles in ([[0, 0]], [[0, 1, 2]]*2, [[0, 1, 0, 1]],
                       [[0, 1, 2, 3], [0, 2, 1, 3]],
                       [[0, 1, 2, 3, 4], [0, 2, 4, 1, 3]],
                       [[0, 1, 2, 3, 4, 5], [0, 1, 3, 4, 2, 5]],
                       [[0, 1, 2, 3, 4], [0, 2, 4, 5, 6], [1, 3, 5, 6, 7, 7]]):
            out = covers.solve({"cycles": cycles})
            self.assertEqual(out["count"], direct(cycles))
            if out["answer"]:
                check(cycles, out["witness"])

    def test_shuffled_routes(self):
        rng = random.Random(17)
        for h in range(1, 14):
            for _ in range(15):
                rims = [[] for _ in range(2*h)]
                long = []
                e = 0
                for j in range(5):
                    permutation = list(range(h))
                    rng.shuffle(permutation)
                    for i, k in enumerate(permutation):
                        rims[i].append(e)
                        if j < 3:
                            long.append([e, e+1])
                            e += 1
                        rims[h+k].append(e)
                        e += 1
                rng.shuffle(long)
                rims.append(sum(long, []))
                check(rims, covers.route({"cycles": rims}))

    def test_routes(self):
        for n in (2, 4, 6, 12, 50):
            cycles = [list(range(5*i, 5*i+5)) for i in range(n)]
            long = []
            for i in range(0, n, 2):
                for j in range(3):
                    long.extend([5*i+j, 5*i+5+j])
                cycles[i+1][3:] = cycles[i][3:]
            remap = {}
            cycles = [[remap.setdefault(e, len(remap)) for e in c] for c in cycles+[long]]
            check(cycles, covers.route({"cycles": cycles}))
        self.assertIsNone(covers.route({"cycles": [[0,1,2,3,4],[5,6,7,8,9],
                                                    [0,5,1,6,2,7,3,8,4,9]]}))


if __name__ == "__main__":
    unittest.main()
