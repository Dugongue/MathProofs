"""Independent full decision tree and signed counting checks."""
import unittest
from functools import lru_cache
from itertools import combinations
from math import factorial,prod
from collections import Counter
import evasion


def worst_leaves(n, threshold, r):
    edges = list(combinations(range(n),2))
    @lru_cache(None)
    def yes(mask):
        blocks = [{i} for i in range(n)]
        for j,(a,b) in enumerate(edges):
            if (mask>>j)&1:
                u,v = (next(t for t in blocks if x in t) for x in (a,b))
                if u != v:
                    u.update(v)
                    blocks.remove(v)
        return max(map(len,blocks)) >= threshold
    @lru_cache(None)
    def count(pending, ones):
        if not pending:
            return int(ones.bit_count()==r and not yes(ones))
        if yes(ones) or not yes(ones|pending):
            return 0
        return min(count(pending^b,ones)+count(pending^b,ones|b)
                   for b in [1<<j for j in range(len(edges))] if b&pending)
    return count((1<<len(edges))-1,0)


class EvasionTests(unittest.TestCase):
    def test_minimum(self):
        for n in range(3,6):
            for a in range(2,n):
                for b in range(1,n-a+1):
                    t = [a,b]+[1]*(n-a-b)
                    for h in range(a+1,n+1):
                        result = evasion.solve(dict(parts=t,threshold=h))
                        if result['answer']:
                            self.assertGreaterEqual(worst_leaves(n,h,n-len(t)),result['rank'])

    def test_balanced(self):
        self.assertEqual(evasion.solve(dict(parts=[3]*4,threshold=6))['rank'],246400)
        self.assertFalse(evasion.solve(dict(parts=[3,2,2],threshold=4))['answer'])

    def test_cancellation(self):
        p = dict(parts=[4,1,1,1,1,1],forbidden=[[5,1,1,1,1],[4,2,1,1,1],[3,2,2,2]])
        result = evasion.solve(p)
        self.assertGreaterEqual(result['rank'],378)
        def parts(n,m):
            if not n:
                yield ()
                return
            for i in range(1,min(m,n)+1):
                for tail in parts(n-i,i):
                    yield (i,)+tail
        total = 0
        for t in parts(9,9):
            # A block of size at least five, a four and another nonsingleton,
            # or the listed four-block partition and its coarsenings.
            if (t[0]>=5 or t[:1]==(4,) and t[1]>=2 or
                    t==(3,2,2,2)):
                continue
            total += (-1)**(9-len(t))*factorial(9)//(prod(t)*prod(factorial(x) for x in Counter(t).values()))
        self.assertEqual(total,0)


if __name__ == "__main__":
    unittest.main()

