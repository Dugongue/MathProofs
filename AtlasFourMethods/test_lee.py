import unittest
from fractions import Fraction
from itertools import product
from lee import solve


class TestLee(unittest.TestCase):
    def test_cutoffs(self):
        for n in range(3,9):
            for r in range(2*n-1,2*n+4):
                for M in [r,3*r,n*r]:
                    ans = solve(dict(n=n,radius=r,minimum=n-1,maximum=M))
                    self.assertTrue(ans["answer"])
                    valid = [t for t in range(n,M+1) if r+t+1>=n*(r-n+2)]
                    self.assertEqual(ans["one_step"],not valid)
                    self.assertTrue(all(n*(t-n+2)>r+t+1 for t in valid))

    def test_volume(self):
        n,r = 3,5
        V = sum(sum(map(abs,z))<=r for z in product(range(-r,r+1),repeat=n))
        ans = solve(dict(n=n,radius=r,minimum=r,maximum=r))
        self.assertEqual(Fraction(*ans["uniform_gap"]),Fraction(8,8+24*V))

    def test_exception(self):
        for n in range(3,7):
            for s,t in product(range(2,9),repeat=2):
                a = [s+1,2,0]+[0]*(n-3)
                b = [t+1,0,2]+[0]*(n-3)
                self.assertLess(sum(abs(x-y) for x,y in zip(a,b)),s+t+1)

    def test_scope(self):
        self.assertTrue(solve(dict(n=4,radius=7,minimum=3))["answer"])
        self.assertFalse(solve(dict(n=4,radius=7,minimum=2))["answer"])
        self.assertFalse(solve(dict(n=4,radius=6,minimum=3))["answer"])
        with self.assertRaises(ValueError):
            solve(dict(n=4,radius=7,minimum=3,maximum=5))
