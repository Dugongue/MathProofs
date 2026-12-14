"""Decision and certificate routines for two classes in the accompanying proofs."""
from collections import deque
from itertools import count, product
from math import gcd
import sympy as sp
from engine import projective, projector, Problem


def kernel_cost(m, n, r, length):
    """Cost of rank <= r for every combination of length matrices."""
    if not (m >= n > r >= 0 and length >= 1):
        raise ValueError("require m >= n > r >= 0, length >= 1")
    return (length*m-r)*(n-r)


def universal(dimensions, tests):
    """Segre observations. Return codimension, deficient tests and allocation.
    dimensions gives projective variety dimensions. Each test is (scope, cost).
    All coefficient maps are independent. Refer to Logic.md for hypotheses."""
    dims = list(dimensions)
    tests = [(sorted(set(S)),c) for S,c in tests]
    if any(type(c) is not int or c < 0 for c in dims+[c for S,c in tests]):
        raise ValueError("capacities must be nonnegative integers")
    n = len(tests)
    src,sink = n+len(dims),n+len(dims)+1
    cap = [{} for _ in range(sink+1)]
    def edge(a,b,c):
        cap[a][b] = c
        cap[b][a] = 0
    total = sum(c for S,c in tests)
    for i,(S,c) in enumerate(tests):
        edge(src,i,c)
        for j in S:
            if not 0<=j<len(dims):
                raise ValueError("bad factor index")
            edge(i,n+j,total+1)
    for j,d in enumerate(dims):
        edge(n+j,sink,d)
    value = 0
    while True:
        parent = {src:None}
        queue = deque([src])
        while queue and sink not in parent:
            a = queue.popleft()
            for b,c in cap[a].items():
                if c and b not in parent:
                    parent[b] = a
                    queue.append(b)
        if sink not in parent:
            break
        path = []
        b = sink
        while b != src:
            path.append((parent[b],b))
            b = parent[b]
        change = min(cap[a][b] for a,b in path)
        for a,b in path:
            cap[a][b] -= change
            cap[b][a] += change
        value += change
    chosen = [i for i in range(n) if i in parent]
    allocation = [{j:cap[n+j][i] for j in S if cap[n+j][i]} for i,(S,c) in enumerate(tests)]
    return dict(codimension=total-value, deficient=chosen, allocation=allocation)


def quadric(matrix):
    """Symmetric integer matrix. Decide existence of a nonzero rational zero.
    A yes gives a primitive vector and an integral projector. A no gives
    a definite real signature certificate or a modulus. Exponential search."""
    M = sp.Matrix(matrix)
    n = M.rows
    if not n or M != M.T or any(not t.is_Integer for t in M):
        raise ValueError("expected nonempty symmetric integer matrix")
    minors = [int(M[:i,:i].det()) for i in range(1,n+1)]
    for s in (1,-1):
        if all(s**i*a > 0 for i,a in enumerate(minors,1)):
            return dict(exists=False, leading_minors=minors)
    terms = [(i,j,int(M[i,j])) for i in range(n) for j in range(n) if M[i,j]]
    def form(x):
        return sum(a*x[i]*x[j] for i,j,a in terms)
    def witness(x):
        return dict(exists=True, point=tuple(x), projector=projector(x))
    if not minors[-1]:
        x = M.nullspace()[0]
        lcm = 1
        for t in x:
            lcm = sp.ilcm(lcm,t.q)
        y = [int(t*lcm) for t in x]
        g = gcd(*y)
        return witness([t//g for t in y])
    for h in count(1):
        for x in product(range(-h,h+1), repeat=n):
            if max(map(abs,x)) == h and gcd(*x)==1 and form(x)==0:
                return witness(x)
        m = h+1
        if not any(gcd(m,*x)==1 and form(x)%m==0 for x in product(range(m), repeat=n)):
            return dict(exists=False, modulus=m)


def quadric_pattern(matrix):
    """The Gram problem corresponding to quadric(matrix)."""
    M = sp.Matrix(matrix)
    xs,eq,_ = projective(M.rows, [lambda x: (x.T*M*x)[0]])
    return Problem(xs,eq)


if __name__ == '__main__':
    c = kernel_cost(3,2,1,2)
    for d in (4,5):
        print("Shared parameters",d,5,universal([d,5],[([0],c),([0,1],c)]))
    for k in (3,5):
        M = sp.diag(1,1,-k)
        ans = quadric(M)
        G = quadric_pattern(M)
        if ans['exists']:
            G.encode(ans['projector'])
        else:
            G.encode([0]*9,fallback=True)
        print("x^2+y^2 =",k,"z^2",ans)
