"""Independent small enumeration and integrity checks for reflected rows."""
import unittest
from itertools import product, permutations, combinations
from math import prod
import trees


A = [[3,0],[2,0],[1,0],[0,1],[1,3],[0,3]]
B = [[3,0],[2,0],[1,0],[1,2],[0,2],[0,3]]
C = [[6,0],[5,0],[6,2],[4,1],[2,0],[4,3],
     [3,4],[1,3],[1,4],[2,6],[0,5],[0,6]]


def connected(size, edges):
    adj = [[] for _ in range(size)]
    for i, j in edges:
        adj[i].append(j)
        adj[j].append(i)
    seen, stack = {0}, [0]
    while stack:
        for v in adj[stack.pop()]:
            if v not in seen:
                seen.add(v)
                stack.append(v)
    return len(seen) == size


def brute(n, pairs, middle=None, pattern=None):
    m = len(pairs)*2 + int(middle is not None)
    fixed = [(k*n+i, (m-1-k)*n+j) for k, pair in enumerate(pairs) for i, j in pair]
    z = (m//2)*n
    fixed += [(z+i, z+j) for i, j in middle or []]
    choices = [[(a, a+d*n) for a in range((m-d)*n)
                if pattern is None or [a//n, a//n+d] in pattern] for d in range(1, m)]
    return sum(connected(n*m, fixed+list(joins)) for joins in product(*choices))


def star(n):
    return [[i, 0] for i in range(1, n)] + [[0, i] for i in range(1, n)]


class ForestTests(unittest.TestCase):
    def check_tree(self, out, size):
        e = out["tree"]
        self.assertTrue(connected(size, [(a-1,b-1) for a,b in e]))
        self.assertEqual(sorted(abs(a-b) for a,b in e), list(range(1, size)))

    def test_patterns(self):
        for n, pairs in [(4,[A,B]), (7,[star(7),C]), (7,[C,C]), (1,[[],[]])]:
            result = trees.solve(dict(width=n, pairs=pairs, count=True))
            self.assertEqual(result["count"], brute(n,pairs))
            self.assertEqual(result["completable"], result["count"] > 0)
            if result["completable"]:
                self.check_tree(result, n*4)
            success = []
            for p in combinations(combinations(range(4),2), 3):
                if {b-a for a,b in p} != {1,2,3} or not connected(4,p):
                    continue
                pattern = list(map(list,p))
                out = trees.solve(dict(width=n, pairs=pairs, pattern=pattern, count=True))
                self.assertEqual(out["count"], brute(n,pairs,pattern=pattern))
                success.append(out["count"] > 0)
                parity = n*prod(map(len,out["separators"])) % 2
                self.assertEqual(out["count"] % 2, parity)
                if out["universal"]:
                    self.check_tree(out,n*4)
                    self.assertEqual(sorted(sorted([(a-1)//n,(b-1)//n])
                                            for a,b in out["joins"]), pattern)
            self.assertEqual(result["universal"], all(success))

    def test_middle(self):
        for n in [1,2,3]:
            mid = [[0,i] for i in range(1,n)]
            pairs = [star(n)]*2
            result = trees.solve(dict(width=n,pairs=pairs,middle=mid,count=True))
            self.assertEqual(result["count"], brute(n,pairs,mid))
            self.check_tree(result,n*5)

    def test_unequal_substitution(self):
        pattern = [[0,5],[5,1],[1,4],[4,2],[2,3]]
        for n in range(5,16):
            pair = [[4,0],[3,0],[4,2],[2,1],[0,1],[1,3],[0,3],[0,4]]
            pair += [[0,i] for i in range(5,n)] + [[i,0] for i in range(5,n)]
            out = trees.solve(dict(width=n, pairs=[pair,star(n),[e[::-1] for e in pair]],
                                   pattern=pattern))
            self.check_tree(out,6*n)
            self.assertEqual(out["joins"], [[n*i+1,n*j+1] for i,j in pattern])

    def test_series(self):
        for n in range(7,15):
            extra = [[0,i] for i in range(7,n)] + [[i,0] for i in range(7,n)]
            out = trees.solve(dict(width=n,pairs=[star(n)]+[C+extra]*4))
            self.assertFalse(out["universal"])
            self.assertEqual(out["separators"][1:], [[]]*4)
            self.check_tree(out,n*10)

    def test_synthesis(self):
        for shape in [star(3), [[0,1],[0,2],[1,1],[2,0]]]:
            count = sum({y[j]-x[i] for i,j in shape} == {-2,-1,1,2}
                        for x,y in product(permutations(range(3)), repeat=2))
            self.assertEqual(trees.solve(dict(width=3,shape=shape))["count"], count)

    def test_invalid(self):
        for bad in [dict(width=3,pairs=[star(2)]),
                    dict(width=2,pairs=[star(2)],middle=[]),
                    dict(width=2,pairs=[star(2)],pattern=[[0,0]]),
                    dict(width=3,shape=[[0,0],[0,1],[1,0],[1,1]])]:
            with self.assertRaises(ValueError):
                trees.solve(bad)


if __name__ == "__main__":
    unittest.main()

