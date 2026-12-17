import unittest
from itertools import product
from random import Random
from girth import solve


def direct(n, edges):
    a = [[0 if i==j else n+1 for j in range(n)] for i in range(n)]
    for i,j in edges:
        a[i][j] = 1
    for k,i,j in product(range(n),repeat=3):
        a[i][j] = min(a[i][j],a[i][k]+a[k][j])
    return min(1+a[j][i] for i,j in edges)


class GirthTests(unittest.TestCase):
    def test_quotient(self):
        for u,v in [(6,3),(3,4),(5,5),(6,8),(1,5)]:
            from math import lcm
            m = lcm(u,v)
            rng = Random(m)
            for _ in range(30):
                arcs = [[0,1,[0]],[1,0,[1]]]
                for i,j in product(range(2),repeat=2):
                    for x in range(m):
                        if (i!=j or x%[u,v][i]) and rng.randrange(6)==0:
                            arcs.append([i,j,[x]])
                result = solve(dict(moduli=[m],kernels=[[[u]],[[v]]],arcs=arcs))
                def vertex(i,x):
                    return (u if i else 0)+x%[u,v][i]
                edges = {(vertex(i,a),vertex(j,a+x)) for i,j,[x] in arcs for a in range(m)}
                self.assertEqual(result['girth'],direct(u+v,edges))
                cycle = [vertex(i,x) for i,[x] in result['cycle']]
                self.assertEqual(len(set(cycle)),len(cycle))
                self.assertTrue(all(e in edges for e in zip(cycle,cycle[1:]+cycle[:1])))

    def test_product(self):
        ex = dict(moduli=[2,3],arcs=[[0,0,[0,1]],[1,1,[0,1]],[0,1,[0,0]],[1,0,[1,0]]])
        self.assertEqual(solve(ex)['girth'],3)
        with self.assertRaises(ValueError):
            solve(dict(ex,kernels=[[[0,1]],[]]))

    def test_mixed(self):
        # Distinct pair sumsets with the best total size of the two inputs.
        for m in range(2,8):
            zero = frozenset([0])
            sets = [frozenset(i for i in range(m) if mask>>i&1) for mask in range(1<<m)]
            def plus(a,b):
                return frozenset((i+j)%m for i in a for j in b)
            for L in range(3,9):
                cross = [x for x in sets if len(x)*L>m]
                table = {}
                for x,y in product(cross,repeat=2):
                    d = plus(x,y)
                    table[d] = max(table.get(d,0),len(x)+len(y))
                for a in sets:
                    if len(a)*L>=m:
                        continue
                    powers = [zero]
                    for _ in range(L):
                        powers.append(plus(powers[-1],a))
                    if any(0 in b for b in powers[1:]):
                        continue
                    for d,s in table.items():
                        if (s+2*len(a))*L<4*m:
                            continue
                        sums = zero
                        hit = False
                        for t in range(1,L//2+1):
                            sums = plus(sums,d)
                            if any(0 in plus(sums,b) for b in powers[:L-2*t+1]):
                                hit = True
                                break
                        self.assertTrue(hit)


if __name__ == "__main__":
    unittest.main()
