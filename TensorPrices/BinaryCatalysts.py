"""Exact small binary-field examples for the geometric solver.

Integers encode polynomials in the power basis, low coefficient first.
Addition of field elements is XOR. No external finite-field library is needed.
"""
from itertools import product
from math import log2
from pathlib import Path
import sys

from TensorCompiler import TensorCompiler
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "GeometricConstraintSolvers"))
from engine import Problem


def remainder(a, b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a


class Field:
    def __init__(self, degree):
        if type(degree) is not int or degree < 1:
            raise ValueError("Expected a positive integer degree")
        self.d = degree
        self.q = 1 << degree
        # Test all monic divisors through half the degree.
        self.polynomial = next(p for p in range(self.q,2*self.q)
                               if all(remainder(p,f) for f in range(2,2 << (degree//2))))

    def mul(self,a,b):
        value = 0
        while b:
            if b & 1:
                value ^= a
            b >>= 1
            a <<= 1
            if a >= self.q:
                a ^= self.polynomial
        return value

    def evaluate(self,problem,point):
        if len(point) != len(problem.variables) or any(x not in range(self.q) for x in point):
            raise ValueError("Point outside the specified field or wrong length")
        values = []
        for op,x,*y in problem.ops:
            if op == 'var':
                a = point[x]
            elif op == 'switch':
                a = 1
            elif op == 'pin':
                a = int(x) % 2
            elif op == '*':
                a = self.mul(values[x],values[y[0]])
            elif op == '+':
                a = values[x] ^ values[y[0]]
            elif op == 'neg':
                a = values[x]
            else:
                raise ValueError(op)
            values.append(a)
        return values

    def first(self,problem):
        for point in product(range(self.q),repeat=len(problem.variables)):
            values = self.evaluate(problem,point)
            if all(values[j]==0 for j in problem.outputs):
                return point
        return None

    def multiplication(self):
        """Support triples (output, first input, second input) of M_E."""
        return {(i,j,k) for i,j,k in product(range(self.d),repeat=3)
                if self.mul(1<<j,1<<k) & (1<<i)}


def least_degree(problems,limit):
    """Exhaustive. A None result excludes only degrees 1 through limit."""
    problems = tuple(problems)
    for d in range(1,limit+1):
        field = Field(d)
        points = [field.first(p) for p in problems]
        if all(x is not None for x in points):
            return field, points
    return None


def terms_over_extension(compiler, field, point):
    """Compute the three local maps over E by triangular elimination."""
    problem = compiler.problem
    values = field.evaluate(problem,point)
    if any(values[i] for i in problem.outputs):
        raise ValueError("Invalid solution")
    chart = {0:1,1:1}
    chart.update({i+3:x for i,x in enumerate(values) if x})
    residual = {(i,j):field.mul(a,b) for i,a in chart.items() for j,b in chart.items()}
    for ij in ((0,0),(1,0),(0,1)):
        residual[ij] ^= 1
    yield chart,chart,{0:1}
    # The other factors and every target entry here lie in the prime field.
    for h,(i,j,row,col) in enumerate(compiler._regular(0,2),1):
        coefficient = residual.get((i,j),0)
        if coefficient:
            for ij in product(row,col):
                residual[ij] = residual.get(ij,0) ^ coefficient
        yield row,col,({h:1,0:coefficient} if coefficient else {h:1})
    if any(residual.values()):
        raise ArithmeticError("Shear did not recover the distinguished slice")


def catalyst_maps(compiler,field,point):
    """Three sparse binary matrices. Each column is a set of output indices.

    Column (h,a) has flat index h*d+a. Rows are flattened the same way.
    The maps take Delta_r times M_E to the target times the same M_E.
    """
    d = field.d
    blocks = {}
    for a in range(field.q):
        support = [(i,j) for i,j in product(range(d), repeat=2)
                   if field.mul(a,1<<j) & (1<<i)]
        for tr in [False, True]:
            blocks[a,tr] = [[i for i,j in ([(v,u) for u,v in support] if tr else support)
                             if j==c] for c in range(d)]
    maps = ([],[],[])
    for term in terms_over_extension(compiler,field,point):
        for mode,vector in enumerate(term):
            for c in range(d):
                maps[mode].append({d*r+i for r,a in vector.items()
                                   for i in blocks[a,mode!=0][c]})
    return maps


def verify_maps(compiler,field,maps):
    """Contract the actual three binary linear maps. No chart identities used."""
    d = field.d
    if len(maps)!=3 or any(len(m)!=compiler.r*d for m in maps):
        return False
    for mat,n in zip(maps,compiler.format):
        if any(i not in range(d*n) for col in mat for i in col):
            return False
    a,b,c = maps
    mult = field.multiplication()
    mismatch = set()
    for h,sl in enumerate(compiler.slices(0,2)):
        for i,j,k in mult:
            mismatch.symmetric_difference_update(product(a[h*d+i],b[h*d+j],c[h*d+k]))
            mismatch.symmetric_difference_update((u*d+i,v*d+j,h*d+k) for u,v in sl)
    return not mismatch


def demo():
    import sympy as sp
    x = sp.Symbol("x")
    quad = Problem([x],[x*x+x+1])
    cubic = Problem([x],[x**3+x+1])
    for problems, expected in (([quad],2),([cubic],3),([quad,cubic],6)):
        field,points = least_degree(problems,6)
        if field.d != expected:
            raise ArithmeticError("Unexpected joint minimum")
        print("Minimum degree",field.d,"field modulus",bin(field.polynomial),
              "points",points,"conditional equilateral price",1.5*log2(field.d))
    # The final pair above used one and the same degree-six field.
    for problem, point in zip(problems, points):
        compiled = TensorCompiler(problem)
        maps = catalyst_maps(compiled, field, point)
        if not verify_maps(compiled, field, maps):
            raise ArithmeticError("Invalid common catalyst")
    print("Both tasks passed with the same six-dimensional catalyst.")
    field, (point,) = least_degree([quad],2)
    compiler = TensorCompiler(quad)
    print("Compact tensor",compiler.metadata())
    maps = catalyst_maps(compiler,field,point)
    if not verify_maps(compiler,field,maps):
        raise ArithmeticError("Invalid catalytic witness")
    maps[0][0].clear()
    if verify_maps(compiler,field,maps):
        raise ArithmeticError("Failed to detect a corrupted witness")
    if least_degree([Problem([], [1])],5) is not None:
        raise ArithmeticError("False positive on inconsistent input")
    print("Full binary contraction and negative controls passed.")


if __name__=="__main__":
    demo()
