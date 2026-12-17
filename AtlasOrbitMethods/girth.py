"""Two orbits of a finite abelian group, including unequal coset spaces."""
from collections import deque
from itertools import product
from math import prod
import arithmetic


def require(x):
    if not x:
        raise ValueError("invalid moduli, generators or shifts")


def check_rounding(L):
    T,e = divmod(L,2)
    # The v >= 2 branch of the mixed sumset argument.
    q = dict(kind="arithmetic",prefix=[["exists","v"]],formula=[
        "and",[">=",{"v":1},2],["<",{"v":2*T-e},4*T-2]])
    proof = arithmetic.solve(q)
    if not arithmetic.verify(q,proof) or proof["answer"]:
        raise ArithmeticError("integer separation failed")
    return [2*T-e,4*T-2]


def solve(spec):
    require(set(spec) <= {"moduli","kernels","arcs"})
    mod = spec["moduli"]
    require(type(mod) is list and mod and all(type(x) is int and x>0 for x in mod))
    zero = (0,)*len(mod)

    def vec(v):
        require(type(v) is list and len(v)==len(mod) and
                all(type(x) is int for x in v))
        return tuple(x%q for x,q in zip(v,mod))

    def add(a,b):
        return tuple((x+y)%q for x,y,q in zip(a,b,mod))

    gens = spec.get("kernels",[[],[]])
    require(type(gens) is list and len(gens)==2)
    kernels = []
    for row in gens:
        require(type(row) is list)
        H = {zero}
        for g in row:
            g = vec(g)
            y = g
            base = list(H)
            while y not in H:
                H.update(add(x,y) for x in base)
                y = add(y,g)
        kernels.append(H)
    rep = [{},{}]
    for v in product(*(range(q) for q in mod)):
        for i in range(2):
            if v not in rep[i]:
                for h in kernels[i]:
                    rep[i][add(v,h)] = v
    steps = [set(),set()]
    require(type(spec["arcs"]) is list)
    for arc in spec["arcs"]:
        require(type(arc) is list and len(arc)==3)
        i,j,v = arc
        require(all(type(x) is int and x in (0,1) for x in (i,j)))
        v = vec(v)
        for h in kernels[i]:
            r = rep[j][add(v,h)]
            require(i!=j or r!=zero)
            steps[i].add((j,r))
    n = sum(prod(mod)//len(h) for h in kernels)
    k = min(map(len,steps))
    require(k>0)
    L = (n+k-1)//k
    steps = [sorted(row) for row in steps]

    def shortest(i):
        start = (i,zero)
        queue = deque([start])
        parent = {start:None}
        while queue:
            u = queue.popleft()
            for j,g in steps[u[0]]:
                w = j,rep[j][add(u[1],g)]
                if w==start:
                    path = []
                    while u is not None:
                        path.append([u[0],list(u[1])])
                        u = parent[u]
                    return path[::-1]
                if w not in parent:
                    parent[w] = u
                    queue.append(w)
        return None

    cycle = min(filter(None,map(shortest,range(2))),key=len)
    if len(cycle)>L:
        raise ArithmeticError("girth bound contradicted")
    return dict(answer=True, order=n, degrees=list(map(len,steps)), bound=L,
                girth=len(cycle),cycle=cycle,
                rounding=check_rounding(L) if L>=3 else [])
