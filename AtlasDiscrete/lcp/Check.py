"""Compile the unweighted graph core. Exact arithmetic tests, Python 3.10+."""
from fractions import Fraction as F
from math import factorial
from random import Random

d = F(1, 8)


class Core:
    def node(self, *parents):
        self.arcs.append(list(parents))
        return len(self.arcs)-1

    def copy(self, a):
        return self.node(self.node(a))

    def tri(self, u):
        a = self.node(u)
        b = self.node(a)
        c = self.node(b)
        self.arcs[a].append(c)
        self.feedback.add(c)
        return c

    def const(self, v):
        assert 0 <= v <= 1
        if v == 1:
            return self.node()
        if not v:
            return self.node(self.node())
        if v < F(1, 2):
            return self.tri(self.node(self.const(2*v)))
        return self.node(self.tri(self.const(2*v-1)))

    def neg(self, u, h=d):
        return self.node(u, self.const(1-h-d))

    def add(self, a, b):
        return self.neg(self.node(a, b), 1-2*d)

    def __init__(self, M, q):
        self.arcs, self.feedback = [], set()
        n = self.n = len(q)
        H = max(1, *map(abs, q), *(abs(c) for row in M for c in row))
        D = factorial(n)*H**n
        B = (8*n*D).bit_length()
        K = (128*(1 << B)*(n+1)*D).bit_length()
        self.eps = F(1, 1 << B)
        self.scale = F(1, 1 << K)
        taps = {}
        x = [self.node() for _ in q]
        heads = []
        for j in x:
            u = self.copy(self.neg(self.neg(j, 0)))
            sign = 1
            for i in x:
                for b in range(B):
                    if (abs(M[i][j]) >> b) & 1:
                        goal = -1 if M[i][j] > 0 else 1
                        if sign != goal:
                            u, sign = self.neg(u), goal
                        u = self.copy(u)
                        taps[i, j, b] = u
            heads.append(u if sign == 1 else self.neg(u))
        for i, u in enumerate(heads):
            for b in reversed(range(B)):
                v = self.copy(u)
                u = self.add(self.copy(v), self.copy(v))
                for j in x:
                    if (i, j, b) in taps:
                        u = self.add(u, taps[i, j, b])
            for _ in range(B):
                u = self.neg(self.tri(u), (1-d)/2)
            self.arcs[i] = [self.neg(u), self.const(1-d+self.eps*self.scale*q[i])]
        out = [0]*len(self.arcs)
        for i, parents in enumerate(self.arcs):
            assert len(set(parents)) == len(parents) <= 2
            for j in parents:
                assert i != j and i not in self.arcs[j]
                out[j] += 1
        assert all(k <= 2 and k+len(row) <= 3 for k, row in zip(out, self.arcs))

    def evaluate(self, values, cut=(), affine=False):
        x = list(map(F, values))
        for i in range(self.n, len(self.arcs)):
            if i in cut:
                v = F(0)
            elif i+2 in self.feedback:
                v = (int(affine)-x[self.arcs[i][0]]) / (1 if {i+1, i+2}.intersection(cut) else 2)
            else:
                v = F(int(affine))-sum((x[j] for j in self.arcs[i]), F(0))
            x.append(v)
        if affine:
            for i, parents in enumerate(self.arcs):
                assert x[i] == max(0, 1-sum(x[j] for j in parents))
        return [x[i]+sum(x[j] for j in self.arcs[i])-int(affine) for i in range(self.n)]


def check():
    rng = Random(52)
    for M, q, z in [([[2, -3], [4, 1]], [-1, -9], [2, 1]),
                    ([[1, 3], [-4, 3]], [1, -1], [0, F(1, 3)]),
                    ([[1, -5], [3, 2]], [0, 0], [0, 0])]:
        core = Core(M, q)
        core.evaluate([u*core.scale for u in z], affine=True)
        for trial in range(101):
            cut = set(rng.sample(range(2, len(core.arcs)), trial % 13))
            a, c = core.evaluate([1, 0], cut)
            b, e = core.evaluate([0, 1], cut)
            if not cut:
                assert [a, b, c, e] == [core.eps*u for row in M for u in row]
            assert min(a, e, a*e-b*c) > 0
    print('Three graph compilations and 303 Schur tests passed.')
    for den in range(1, 45):
        for num in range(den):
            y = F(num, den)
            for i in range(12):
                u = max(0, F(1, 2)-y)
                for _ in range((2*den-1).bit_length()):
                    u = min(1, 2*u)
                b = 1-u
                assert b == int(2*y)
                y = max(0, min(1, 2*y)-b)+max(0, 2*y-1)
                assert y == F((num << (i+1)) % den, den)
    print('990 rational readouts checked for 12 places.')


if __name__ == '__main__':
    check()
