import unittest
from math import gcd
from markov import solve


class TestMarkov(unittest.TestCase):
    def test_splits(self):
        for m in range(1,501):
            if m%4 == 0 or m%3 == 0:
                continue
            n = m if m%2 else m//2
            def big(t):
                return (1<<49)*t**239>(3*m)**70
            possible = any(n%d==0 and gcd(d,n//d)==1 and big(d) and big(n//d)
                           for d in range(1,n+1))
            result = solve({"maximum":m})
            self.assertEqual(result["answer"],not possible)
            self.assertTrue(big(result["minimum"]))
            self.assertFalse(big(result["minimum"]-1))

    def test_exception_polynomial(self):
        for v in range(1,35):
            u = 1+v*v
            y = (u**4-1)//v
            T = (1+y*y)//u
            P = 0
            for c in (1,17,136,680,2375,6123,11986,18021,20772,18073,11480,5005,1336,177,11):
                P = P*v*v+c
            self.assertEqual(T**3-u,v*y*P)
            self.assertNotEqual(P%3,0)

    def test_invalid(self):
        with self.assertRaises(ValueError):
            solve({"maximum":True})
