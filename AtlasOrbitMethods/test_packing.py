"""Independent tests for spectral block packing."""
from itertools import permutations, product
import unittest
import packing
from math import isqrt


def family(q):
    m = q*q
    def edges(blue):
        e = []
        for r in range(16):
            internal = bool(r & 8) == blue
            if internal:
                for x in range(m):
                    for d in [1,2]:
                        e.append([r*m+x,r*m+(x+d)%m])
            for bit in [1,2,4,8]:
                s = r ^ (bit + int(blue and bit != 1))
                if r >= s:
                    continue
                for x in range(m):
                    if bit == 1:
                        a,b = divmod(x,q)
                        dest = [((a+t)%q)*q+(b+t*t)%q for t in range(1,q)]
                    else:
                        dest = [(x+t)%m for t in range(q-4*int(bit == 2 and internal))]
                    e.extend([r*m+x,s*m+y] for y in dest)
        return e
    return dict(width=m,blocks=16,red=edges(False),blue=edges(True),trial=q+isqrt(4*q)+2,
                copies=1+(q-3-isqrt(4*q))//2)


class PackingTests(unittest.TestCase):
    def test_family(self):
        data = family(11)
        n = 16*121
        for color in ["red","blue"]:
            degree = [0]*n
            for x,y in data[color]:
                degree[x] += 1
                degree[y] += 1
            self.assertEqual(set(degree),{43})
        answer = packing.solve(data)
        self.assertTrue(answer["answer"])
        self.assertTrue(all(x != y for x,y in zip(*answer["packings"])))
        perm = answer["permutation"]
        self.assertEqual(sorted(perm),list(range(n)))
        blue = {tuple(sorted(e)) for e in data["blue"]}
        self.assertTrue(all(tuple(sorted((perm[x],perm[y]))) not in blue
                            for x,y in data["red"]))

    def test_small(self):
        for m in range(1,4):
            for a,b in product(range(m+1),repeat=2):
                def edges(d):
                    return [[x,m+(x+t)%m] for x in range(m) for t in range(d)]
                spec = dict(width=m,blocks=2,red=edges(a),blue=edges(b),exact=True)
                out = packing.solve(spec)
                brute = sum(all([p[x],m+r[y-m]] not in spec["blue"]
                                for x,y in spec["red"])
                            for p,r in product(permutations(range(m)),repeat=2))
                self.assertEqual(out["answer"],brute>0)
                if "core_count" in out:
                    self.assertEqual(out["core_count"],brute)

    def test_core(self):
        e = [[i,2+i] for i in range(2)] + [[2+i,4+i] for i in range(2)]
        spec = dict(width=2,blocks=3,red=e,blue=e)
        self.assertTrue(packing.solve(spec)["answer"])
        spec["blue"] = e + [[0,3],[1,2]]
        self.assertEqual(packing.solve(spec)["core"],[0,1])
        self.assertFalse(packing.solve(dict(**spec,exact=True))["answer"])

    def test_invalid(self):
        for e in [[[0,1]],[[0,2]],[[0,2],[2,0]]]:
            with self.assertRaises(ValueError):
                packing.solve(dict(width=2,blocks=2,red=e,blue=e))


if __name__ == "__main__":
    unittest.main()

