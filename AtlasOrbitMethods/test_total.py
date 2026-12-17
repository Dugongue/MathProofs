import random
import unittest
from itertools import combinations
import total


class TestTotal(unittest.TestCase):
    def check(self,b,k,cross):
        out = total.solve({"blocks":b,"size":k,"cross":cross})
        self.assertTrue(out["answer"])
        n = b*k
        expected = {tuple(sorted(e)) for e in cross}
        expected.update((i,j) for i,j in combinations(range(n),2) if i//k == j//k)
        self.assertEqual(expected, {tuple(sorted(e)) for e in out["edges"]})
        self.assertEqual(len(expected),len(out["colors"]))
        used = [[a] for a in out["vertices"]]
        for (i,j),c in zip(out["edges"],out["colors"]):
            self.assertNotEqual(used[i][0],used[j][0])
            used[i].append(c)
            used[j].append(c)
        limit = 1+max(map(len,used))
        for row in used:
            self.assertEqual(len(row),len(set(row)))
            self.assertTrue(set(row) <= set(range(limit)))
        return out["method"]

    def test_triangles(self):
        for k in (6,10,14,18):
            edges = [[i+j*k,i+((j+1)%3)*k] for i in range(k) for j in range(3)]
            self.assertEqual(self.check(3,k,edges),"paired holes")

    def test_small(self):
        edges = [[i,j] for i,j in combinations(range(6),2) if i//2 != j//2]
        rng = random.Random(7)
        for _ in range(80):
            self.check(3,2,[e for e in edges if rng.randrange(2)])
        self.check(1,3,[])
        self.check(1,1,[])

    def test_balance(self):
        k = 30
        edges = [[i,i+k] for i in range(k)] + [[i+k,i+2*k] for i in range(k)]
        labels = total.balance(3,k,edges,[0]*k+[1]*k,3)
        for i in range(3*k):
            row = [c for e,c in zip(edges,labels) if i in e]
            self.assertEqual(len(row),len(set(row)))
        for j in range(3):
            row = [c for e,c in zip(edges,labels) for v in e if v//k == j]
            counts = [row.count(c) for c in range(3)]
            self.assertLessEqual(max(counts)-min(counts),2)

    def test_reject(self):
        with self.assertRaises(ValueError):
            total.solve({"blocks":2,"size":2,"cross":[[0,2],[2,0]]})


if __name__ == "__main__":
    unittest.main()
