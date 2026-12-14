"""Executable examples and regression checks for the Gram compiler."""
from engine import Problem, projector, projective
from itertools import product
import json
import sympy as sp

def check(G, x, m=None):
    rows = G.encode(x,m)
    data = json.loads(G.export())
    assert all(i<j for i,j,c in data['observations'])
    def entry(i,j):
        z = sum(u*v for u,v in zip(rows[i],rows[j]))
        return z if m is None else z%m
    assert G.decode(entry) == tuple(x)
    assert all(entry(i,j)==(c if m is None else c%m) for i,j,c in data['observations'])

def fallback(G):
    rows = G.encode([0]*len(G.variables), fallback=True)
    a,b = G.hinge
    assert all(len(v)==4 for v in rows)
    assert sp.Matrix(rows[6:9]+[rows[a]]).det() == 1
    broken = [v[:3] for v in rows]
    failures = [(i,j) for (i,j),c in G.edges.items()
                if sum(x*y for x,y in zip(broken[i],broken[j]))!=c]
    assert failures == [(a,b)]

x,y,p = sp.symbols('x y p')
for h in (-17,0,5):
    G = Problem([x,y],[x*y-x-y-p,x**3+11*y-2],{p:h})
    fallback(G)
    for m in range(2,13):
        sol = list(G.solutions(m))
        assert sol == [(a,b) for a,b in product(range(m),repeat=2)
                       if (a*b-a-b-h)%m==0 and (a**3+11*b-2)%m==0]
        for t in sol:
            check(G,t,m)
G = Problem([x],[x*x])
assert list(G.solutions(8)) == [(0,),(4,)]
check(G,(4,),8)
assert Problem([x],[x*x+1]).algebraic()[0]
assert not Problem([x],[x*x+1,x**4+1]).algebraic()[0]
assert Problem([],[]).algebraic()[0]
assert not Problem([],[1]).algebraic()[0]
U,F,E = projective(2)
G = Problem(U,F)
for m in (2,3,4,6,8,9):
    pts = list(G.solutions(m))
    assert len(pts) == m*m*sp.prod(sp.Rational(p+1,p) for p in sp.factorint(m))
    check(G,pts[-1],m)
    print("P^1 over Z/%d, lifts %d, points %d"%(m,len(pts),len(pts)//m))
U,F,E = projective(2,[lambda v: 3*v[0]-2*v[1]])
G = Problem(U,F)
check(G,projector([2,3]))
fallback(G)
U,F,E = projective(2,opens=[lambda v:v[0]])
G = Problem(U,F)
assert len(list(G.solutions(4))) == 4**3
for t in product(range(-4,5),repeat=3):
    if sp.gcd_list(t)==1:
        M = sp.Matrix(3,3,projector(t))
        assert M.trace()==1 and M*M==M and M*sp.Matrix(t)==sp.Matrix(t)
print("Gram, reconstruction, projector, nonreduced, open, lex and fallback tests passed.")


from solvers import universal, quadric, quadric_pattern
from random import Random
U,F,E = projective(2,opens=[lambda v:v[0]],prefix="x1")
assert len(set(U))==6 and len(F)==3
rng = Random(123)
for t in range(500):
    n = rng.randrange(1,7)
    d = [rng.randrange(7) for _ in range(n)]
    tests = [([j for j in range(n) if rng.randrange(2)],rng.randrange(7))
             for _ in range(rng.randrange(8))]
    def deficit(idx):
        return sum(tests[i][1] for i in idx)-sum(d[j] for j in set().union(*(tests[i][0] for i in idx)))
    expected = max(deficit([i for i in range(len(tests)) if mask>>i&1]) for mask in range(1<<len(tests)))
    ans = universal(d,tests)
    assert ans['codimension']==expected==deficit(ans['deficient'])
    alloc = ans['allocation']
    assert all(set(row)<=set(S) and sum(row.values())<=c for row,(S,c) in zip(alloc,tests))
    assert all(sum(row.get(j,0) for row in alloc)<=d[j] for j in range(n))
    assert sum(map(lambda row:sum(row.values()),alloc)) == sum(c for S,c in tests)-expected
for M in (sp.diag(1,1,-5),sp.diag(1,0),sp.Matrix([[4,-2],[-2,1]]),sp.zeros(1)):
    result = quadric(M)
    assert result['exists']
    check(quadric_pattern(M),result['projector'])
assert quadric(sp.diag(1,1,-3))['modulus']==4
assert quadric(-sp.eye(3))['leading_minors']==[-1,1,-1]
print("500 flow certificates, prefix regression and quadric checks passed.")
