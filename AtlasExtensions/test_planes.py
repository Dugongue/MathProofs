import unittest
from math import isqrt
from planes import solve


class TestPlanes(unittest.TestCase):
    def test_direct(self):
        primes = [3,5,7,13]
        for g,u,s,r,v in [(1,2,3,1,1),(3,3,3,2,3),(3,2,1,1,5),(1,1,1,2,3)]:
            data = dict(g=g,u=u,s=s,r=r,v=v,lo=0,hi=70,primes=primes)
            expected = []
            uncut = False
            for t in range(71):
                from math import gcd
                x,y = r+t*s//gcd(u,s),v+t*u//gcd(u,s)
                c = (g-1)//2+u*x
                a,b = c+u*y,c+s*x
                self.assertEqual((a-c)*(b-c),c*c+c+1-g)
                def ok(n):
                    return all(p%q in {j*j%q for j in range(q)}
                               for p in primes if n%p==0
                               for q in primes if q>3 and (n*n+n+1)%q==0)
                uncut |= all(map(ok,(c,a,b)))
                if all(ok(n) or isqrt(n)**2==n for n in (c,a,b)):
                    expected.append([t,c,a,b])
            answer = solve(data)
            self.assertEqual(answer["survivors"],expected)
            self.assertEqual(answer["uncut_exists"],uncut)

    def test_bad(self):
        with self.assertRaises(ValueError):
            solve(dict(g=3,u=1,s=1,r=2,v=3,lo=0,hi=1,primes=[7]))
