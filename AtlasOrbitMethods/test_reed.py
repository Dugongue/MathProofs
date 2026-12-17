import unittest
from itertools import combinations
from fractions import Fraction
from random import Random
import reed


class TestReed(unittest.TestCase):
    def check(self,w,edges):
        r = reed.solve({"weights":w,"edges":edges})
        self.assertTrue(r["answer"])
        n = len(w)
        closed = [x for x in w]
        for i,j in edges:
            closed[i]+=w[j]
            closed[j]+=w[i]
        cliques = [sum(w[i] for i in S) for k in range(n+1)
                   for S in combinations(range(n),k)
                   if all([i,j] in edges or [j,i] in edges for i,j in combinations(S,2))]
        self.assertEqual(r["bound"],(max(closed)+max(cliques)+1)//2)
        counts = [0]*n
        self.assertLessEqual(sum(t for s,t in r["classes"]),r["bound"])
        for s,t in r["classes"]:
            self.assertFalse(any(i in s and j in s for i,j in edges))
            for i in s:
                counts[i]+=t
        self.assertEqual(w,counts)
        return r

    def test_layers(self):
        for n in (5,7,9):
            edges = [[i,(i+1)%n] for i in range(n)]
            r = self.check([n//2*1000000]*n,edges)
            self.assertEqual(Fraction(r["fractional_cost"]),n*1000000)
            self.assertEqual(r["triangle_free_layers"][0]["private_loss"],n*(n//2-2))
        self.check([4,7,3,1,2],[[i,(i+1)%5] for i in range(5)])

    def test_petersen(self):
        pairs = list(combinations(range(5),2))
        edges = [[i,j] for i,j in combinations(range(10),2)
                 if set(pairs[i]).isdisjoint(pairs[j])]
        w = [5+int(set(p).isdisjoint(pairs[0])) for p in pairs]
        r = self.check(w,edges)
        self.assertEqual(r["bound"],17)
        self.assertEqual(r["triangle_free_layers"][0]["alpha"],4)
        self.assertEqual(r["triangle_free_layers"][0]["support_sets"],5)

    def test_stability(self):
        rng = Random(61)
        for n in range(4,13):
            for _ in range(40):
                a = [0]*n
                edges = list(combinations(range(n),2))
                rng.shuffle(edges)
                for i,j in edges:
                    if not a[i]&a[j] and rng.random()<0.72:
                        a[i] |= 1<<j
                        a[j] |= 1<<i
                d = max(map(int.bit_count,a))
                sets,_,data = reed.layers(a,[1]*n)[0]
                u = sum(row[0] for row in data.values())
                t = sum(row[1] for row in data.values())
                count = sum(max(0,adj.bit_count()-2) for s in sets for i,adj in enumerate(a)
                            if not s>>i&1 and (s&adj).bit_count()==2)
                self.assertLessEqual(2*count,2*(4*d-3)*t+d*max(0,d-2)*u)

    def test_search(self):
        rng = Random(13)
        for _ in range(25):
            edges = [[i,j] for i,j in combinations(range(5),2) if rng.randrange(2)]
            self.check([rng.randrange(1,4) for _ in range(5)],edges)
        a = [0]*7
        for i in range(7):
            a[i] = (1<<((i+1)%7)) | (1<<((i-1)%7))
        self.assertIsNone(reed.bounded(a,[3]*7,6))
        self.assertIsNotNone(reed.bounded(a,[3]*7,7))

    def test_bad_edges(self):
        with self.assertRaises(ValueError):
            reed.solve({"weights":[2,1],"edges":[[0,1],[1,0]]})


if __name__ == "__main__":
    unittest.main()
