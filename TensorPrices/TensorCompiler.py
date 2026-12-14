"""Compact diagonal-source compiler for ExactPowers.md. Python 3.10+.

Pass a Problem from engine.py. Indices are zero based. Sparse vectors are
dictionaries index -> integer. Sparse matrices use (row, column) keys.
The source is the size-r diagonal. The target consists of the slices
yielded by slices(). The auxiliary labels used for the whole witness
scheme theorem are omitted. This version retains the chart and the
rank, power and catalyst tests.
"""
from collections import defaultdict
from itertools import combinations, product
from operator import index


def _normalize(v, mod):
    v = index(v)
    if mod is None:
        return v
    if mod < 2:
        raise ValueError("modulus must be at least two")
    return v % mod


def _inverse(v, mod):
    v = _normalize(v, mod)
    if mod is None:
        if v not in (-1, 1):
            raise ValueError("integer unit required")
        return v
    return pow(v, -1, mod)


def _sparse(vector, mod):
    return {i: w for i, v in vector.items() if (w := _normalize(v, mod))}


def _outer(a, b, mod):
    return _sparse({(i, j): x*y for i, x in a.items() for j, y in b.items()}, mod)


class TensorCompiler:
    """Specialize the quadratic system and rank-one deformation to a gate list.

    Coordinate 0 is the matrix pivot. 1 is the constant, 2 the split pair
    (a,b), and 3+w the coordinate of wire w. The remaining coordinates
    are the equation labels. All wire values include their pins, the
    switch fixed to one and intermediate outputs. The third mode starts
    with D and then has one coordinate per simple slice.
    """
    def __init__(self, problem):
        self.problem = problem
        self.k = len(problem.ops)+2
        self.I = range(1, self.k+1)
        self._coeff = defaultdict(dict)
        self._slope = {}
        self._next = self.k+1

        def equation(terms, slope=0):
            # Each term is an integer coefficient and two coordinate indices.
            h = self._next
            self._next += 1
            weights = defaultdict(int)
            for c, i, j in terms:
                weights[i, j] += index(c)
            for pair, v in weights.items():
                if v:
                    self._coeff[pair][h] = v
            if slope:
                self._slope[h] = index(slope)

        for i, j in combinations([i for i in self.I if i != 2], 2):
            equation([(1, i, j), (-1, j, i)])
        self._variables = []
        for w, (op, i, *rest) in enumerate(problem.ops):
            z = w+3
            if op == 'var':
                self._variables.append((i, z))
            elif op in ('pin', 'switch'):
                c = 1 if op == 'switch' else i
                equation([(1, z, 1), (-c, 1, 1)], c)
            elif op == 'neg':
                equation([(1, z, 1), (1, i+3, 1)])
            elif op == '+':
                equation([(1, z, 1), (-1, i+3, 1), (-1, rest[0]+3, 1)])
            elif op == '*':
                equation([(1, z, 1), (-1, i+3, rest[0]+3)])
            else:
                raise ValueError(f"unknown gate {op}")
        self._variables.sort()
        for output in problem.outputs:
            equation([(1, output+3, 1)])
        equation([(1, 2, 1)], -1)
        equation([(1, 1, 2), (-1, 2, 2)])
        self.J = range(self.k+1, self._next)
        m = len(self.J)
        self.r = (self.k+m)**2 + 2*self.k-1-m
        self.format = (self._next, self._next, self.r)

    def metadata(self):
        return dict(format=self.format, diagonal=self.r, wires=self.k-2,
                    equations=len(self.J), variables=len(self._variables),
                    direction_slice=1+2*(self.k-1)+self.k+1)

    def _column(self, i, j, t):
        col = dict(self._coeff.get((i, j), {}))
        if i == j == 2:
            for h, c in self._slope.items():
                col[h] = col.get(h, 0)+t*c
        return col

    def _regular(self, t, mod):
        for i in self.I:
            if i != 1:
                yield i, 0, {i: 1}, {0: 1}
                yield 0, i, {0: 1}, {i: 1}
        for i, j in product(self.I, repeat=2):
            x = {h: 1 for h in self.J}
            x[i] = 1
            y = {h: -c for h, c in self._column(i, j, t).items()}
            y[j] = 1
            yield i, j, x, _sparse(y, mod)
        for i, h in product(self.I, self.J):
            yield i, h, {i: 1}, {h: 1}
            yield h, i, {h: 1}, {i: 1}
        for h, g in product(self.J, repeat=2):
            if h != g:
                yield h, g, {h: 1}, {g: 1}

    def slices(self, t=0, mod=None):
        """Stream the actual target matrices of T + tZ in third-mode order."""
        t = _normalize(t, mod)
        yield {(0, 0): 1, (1, 0): 1, (0, 1): 1}
        for _, _, x, y in self._regular(t, mod):
            yield _outer(x, y, mod)

    def direction(self, mod=None):
        """The three vectors giving the simple tensor Z."""
        x = {h: 1 for h in self.J}
        x[2] = 1
        y = _sparse({h: -v for h, v in self._slope.items()}, mod)
        return x, y, {self.metadata()["direction_slice"]: 1}

    def _assemble(self, x, y, t, mod):
        # Coefficients alpha in M-D = sum alpha_i P_i from equation (4).
        terms = [(x, y, {0: 1})]
        sx = sum(x.get(i, 0) for i in self.I)
        ih = defaultdict(int)
        for i, j in product(self.I, repeat=2):
            v = x.get(i, 0)*y.get(j, 0)
            if v:
                for h, c in self._column(i, j, t).items():
                    ih[i, h] += v*c
        for l, (i, j, a, b) in enumerate(self._regular(t, mod), 1):
            if i in self.J:
                alpha = -sx*y.get(j, 0)
            elif j in self.J:
                alpha = ih[i, j]
            else:
                alpha = x.get(i, 0)*y.get(j, 0)
            terms.append((a, b, _sparse({l: 1, 0: -alpha}, mod)))
        if len(terms) != self.r:
            raise ArithmeticError("slice count mismatch")
        return terms

    def factor(self, xs, mod=None):
        """Return r triples giving T. Each triple is a column of each local map."""
        values = self.problem.evaluate([_normalize(x, mod) for x in xs], mod)
        if any(values[i] for i in self.problem.outputs):
            raise ValueError("inputs do not solve the equations")
        x = {0: 1, 1: 1}
        x.update({i+3: v for i, v in enumerate(values) if v})
        return self._assemble(x, dict(x), 0, mod)

    def deform(self, t=1, mod=None):
        """Return r triples for T + tZ. The parameter must be a unit."""
        inv = _inverse(t, mod)
        return self._assemble({0: 1, 1: 1, 2: 1}, {0: 1, 1: 1, 2: inv},
                              _normalize(t, mod), mod)

    def decode(self, row, col, mod=None):
        """Recover inputs from a valid chart product with unit pivot at t=0."""
        def normal(v):
            inv = _inverse(v.get(0, 0), mod)
            return _sparse({i: inv*x for i, x in v.items()}, mod)
        x, y = normal(row), normal(col)
        xs = tuple(x.get(i, 0) for _, i in self._variables)
        values = self.problem.evaluate(xs, mod)
        expected = {0: 1, 1: 1}
        expected.update({i+3: v for i, v in enumerate(values) if v})
        if x != expected or y != expected or any(values[i] for i in self.problem.outputs):
            raise ValueError("not a normalized solution after pivot scaling")
        return xs

    def verify(self, terms, t=0, mod=None):
        """Check a list of simple tensors by summing their sparse entries."""
        entries = defaultdict(int)
        for vectors in terms:
            if len(vectors) != 3 or any(i not in range(dim)
                    for v, dim in zip(vectors, self.format) for i in v):
                return False
            a, b, c = vectors
            for i, x in a.items():
                for j, y in b.items():
                    for l, z in c.items():
                        entries[i, j, l] += x*y*z
        for l, matrix in enumerate(self.slices(t, mod)):
            for (i, j), v in matrix.items():
                entries[i, j, l] -= v
        return all(_normalize(x, mod) == 0 for x in entries.values())
