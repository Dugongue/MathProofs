# Reproducible checks

Use Python 3.11 or newer with assertions enabled. Simplex.py also requires SymPy. Save the listings below under the indicated names, or run them from the extracted code directory. Cross.py imports Codes.py. The base checks run without the optional flag. The two additional replays use the Universal Engine modules in the engineatlas subdirectory. For these commands put that subdirectory on the Python module search path. All outputs below are from the included examples.

## Paley.py

~~~text
python -B Paley.py --engine
All 75 labelled cores through order four passed
order 16129 core 29 scale 7 edits 9308 fresh orbits 924
order 63001 core 89 scale 11 edits 59544 fresh orbits 5940
order 564001 core 181 scale 15 edits 357108 fresh orbits 35670
Engine checks passed for the copy count, pentagon and strong square
~~~

~~~python
"""Paley modification and exact checks. Run with Python 3.11+."""
from collections import Counter, defaultdict
from itertools import combinations
from math import isqrt
from random import Random


def make_core(m, edges, t):
    # Realize X = t disjoint copies as a retract in the nonadjacency order.
    assert t >= 4*m+3
    k = 2*m+1
    letters = list(range(m))
    def arc(c,d):
        a,b = min(c//k,2),min(d//k,2)
        if a==b:
            return a<2 and 0<(d-c)%k<=m
        if a==2 or b==2: return b==2
        if a==0: return (d-c)%k<m
        return (c-d)%k>=m
    def X(u,v):
        return u[0]==v[0] and (u[1]==v[1] or tuple(sorted((u[1],v[1]))) in edges)
    root=(-1,-1,-1)
    nodes=[root]+[(i,c,a) for c in range(t) for a in letters for i in range(4)]
    def project(x):
        i,c,a=x
        if x==root: return (2*k,0)
        if i%2==0: return (c,a)
        if i==1: return ([z for z in range(k) if arc(z,c)][a],0)
        return ([z for z in range(k,2*k) if arc(z,c)][a],0)
    def edge(x,y):
        assert x!=y
        if root in (x,y):
            return (y if x==root else x)[0]%2==0
        i,j=x[0],y[0]
        if i==j: return X(x[1:],y[1:]) != bool(i%2)
        if (j-i)%4==2: return i%2==0
        if (j-i)%4==3: x,y=y,x
        return arc(x[1],y[1]) != bool(x[0]%2)
    image={x:project(x) for x in nodes}
    for x,y in combinations(nodes,2):
        if X(image[x],image[y]): assert edge(x,y),(m,x,y,image[x],image[y])
        if x[0]==y[0]==0: assert edge(x,y)==X(x[1:],y[1:])
    return nodes,edge


def build(q,m,edges,t):
    nodes,edge=make_core(m,edges,t)
    h=len(nodes)
    assert q%4==3 and all(q%p for p in range(2,isqrt(q)+1))
    V=((x,y) for x in range(q) for y in range(q))
    origin=(0,0)
    sq={x*x%q for x in range(1,q)}
    a,b=next((x,y) for x,y in ((x,y) for x in range(q) for y in range(q)) if (1+x*x+y*y)%q==0)
    def T(v):
        x,y=v
        return ((a*x+b*y)%q,(b*x-a*y)%q)
    def orb(v):
        u=T(v)
        return [v,u,T(u),T(T(u))]
    def pal(x,y):
        return ((x[0]-y[0])**2+(x[1]-y[1])**2)%q in sq
    def col(v):
        return v[1]
    def row(v):
        return col(T(v))
    cross={(i,0) for i in range(q)}|{T((i,0)) for i in range(q)}
    S=[origin]
    used=set(cross)
    for v in V:
        if len(S)==h:break
        if v not in used:
            S.extend(orb(v))
            used.update(orb(v))
    assert len(S)==h
    D=set()
    delta=Counter()
    def change(x,y):
        e=tuple(sorted((x,y)))
        assert x!=y and e not in D
        D.add(e)
        diff=-1 if pal(x,y) else 1
        delta[x]+=diff
        delta[y]+=diff
    def final(x,y):
        return pal(x,y) != (tuple(sorted((x,y))) in D)
    for i,j in combinations(range(h),2):
        if pal(S[i],S[j])!=edge(nodes[i],nodes[j]): change(S[i],S[j])
    for x in S[1:]:
        for y in cross-{origin}:
            if pal(x,y)!=(col(y)==0): change(x,y)
    assert delta[origin]==0
    before=len(D)
    rng=Random(275)
    # Keep fresh orbits. Witness searches can reuse a rejected candidate.
    for v in sorted(used.copy()):
        if not delta[v]:continue
        assert v!=origin
        ov=orb(v)
        while delta[v]:
            minus=delta[v]>0
            for z in range(2000):
                w=(rng.randrange(q),rng.randrange(q))
                if w in used or row(v)==row(w) or col(v)==col(w):continue
                if pal(v,w)==minus and pal(origin,w)!=minus:break
            else:
                raise AssertionError("Witness search exhausted in this sample")
            ow=orb(w)
            used.update(ow)
            for x,y in zip(ov,ow):change(x,y)
            change(w,ow[2])
            change(ow[1],ow[3])
            assert all(not delta[y] for y in ow)
        assert all(not delta[y] for y in ov)
    assert not any(delta.values())
    assert len(D)<=4*before and before<3*q*h+h*h
    core_set=set(S)
    for x,y in D:
        assert tuple(sorted((T(x),T(y)))) in D
        if x not in core_set and y not in core_set:
            if col(x)==col(y):assert final(x,y)
            if row(x)==row(y)==0: assert not final(x,y)
    for i,j in combinations(range(h),2):
        assert final(S[i],S[j])==edge(nodes[i],nodes[j])
    for x in S:
        for y in cross-{origin}:assert final(x,y)==(col(y)==0)
    print("order",q*q,"core",h,"scale",t,"edits",len(D),"fresh orbits",(len(D)-before)//6)


def engine_tests():
    # Optional. The Universal Engine source listings must be on the module search path.
    from copy import deepcopy
    import engine
    def check(p,answer):
        r=engine.solve(p)
        assert r["answer"] is answer and engine.verify(p,r)
        b=deepcopy(r)
        b["answer"]=not answer
        assert not engine.verify(p,b)
        return r["evidence"]["test"]["certificate"]
    for m in (1,2,3,4,5):
        k=2*m+1
        f=["and",[">=",{"t":1},4*m+3],["<",{"t":1},2*k+1]]
        check(dict(kind="arithmetic",prefix=[["exists","t"]],formula=f),False)
    def ind(n,edges):
        p=dict(kind="graphs",domains=[2]*n,costs=[[1,0]]*n,
               constraints=[dict(scope=list(e),allowed=[[0,0],[1,0],[0,1]]) for e in edges])
        c=check(p,True)
        return n-c['optimum'],c['count']
    def adj(x,y):
        return (x-y)%5 in (0,1,4)
    assert ind(5,[(i,j) for i,j in combinations(range(5),2) if adj(i,j)])==(2,5)
    # An order with small separators for the strong square.
    edges=[(i,j) for i,j in combinations(range(25),2) if adj(i//5,j//5) and adj(i%5,j%5)]
    number,ways=ind(25,edges)
    assert number==5 and ways==10
    print("Engine checks passed for the copy count, pentagon and strong square")


if __name__=='__main__':
    import sys
    for m in range(1,5):
        pairs=list(combinations(range(m),2))
        for mask in range(1<<len(pairs)):
            make_core(m,{e for i,e in enumerate(pairs) if mask>>i&1},4*m+3)
    print("All 75 labelled cores through order four passed")
    build(127,1,set(),7)
    build(251,2,{(0,1)},11)
    build(751,3,{(0,1),(1,2)},15)
    make_core(5,{(0,1),(1,2),(2,3),(3,4),(0,4)},23)
    if '--engine' in sys.argv: engine_tests()
~~~

## Ramsey.py

~~~text
python -B Ramsey.py --engine
Exact constants verified, 92540 choice tests, 23449 intersection tests, triangle-free in both colours [1, 2, 6, 18, 12, 0]
Engine elimination certificates verified at orders 5 and 6
~~~

~~~python
"""Exact finite checks for uniform local growth of Ramsey numbers.

Run with Python 3.10 or newer. Add --engine to replay the optional
finite-domain elimination cross-check beside the engineatlas folder.
"""

from fractions import Fraction
from itertools import combinations, product
from math import comb, factorial
from pathlib import Path
import sys


def numeric_checks():
    p = Fraction(21, 500)
    c = p*(1-p)
    assert c == Fraction(10059, 250000)
    assert 1/c < Fraction(24854, 1000)
    assert 32*c > Fraction(51, 50)**9
    z = Fraction(21, 20)
    assert sum(z**j/factorial(j) for j in range(10)) > Fraction(28576, 10000)
    assert 500**1000 * 10000 < 21**42 * 479**958 * 2**250 * 28576


def all_graphs(n):
    pairs = tuple(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        g = [0]*n
        for idx, (i,j) in enumerate(pairs):
            if mask >> idx & 1:
                g[i] |= 1 << j
                g[j] |= 1 << i
        yield g


def clique_max(g):
    best = 0
    for mask in range(1, 1 << len(g)):
        size = mask.bit_count()
        if size > best and all(mask & ~(row | 1 << v) == 0
                               for v, row in enumerate(g) if mask >> v & 1):
            best = size
    return best


def complement(g):
    full = (1 << len(g))-1
    return [full ^ row ^ (1 << v) for v, row in enumerate(g)]


def ramsey(n):
    pairs = tuple(combinations(range(n), 2))
    forbid = [tuple(i for i, edge in enumerate(pairs) if set(edge) <= set(tri))
              for tri in combinations(range(n), 3)]
    return {"kind":"graphs", "domains":[2]*len(pairs),
            "constraints":[{"scope":list(tri), "allowed":[list(a)
                      for a in product(range(2), repeat=3) if 0 < sum(a) < 3]}
                      for tri in forbid]}


def replay_engine():
    from hashlib import sha256
    folder = Path(__file__).resolve().parent/"engineatlas"
    digest = sha256((folder/"graphs.py").read_bytes()).hexdigest()
    assert digest == "98cc8dae575dde81fb753b5ec406139bd0a570e2a5c4dc6bf477f77203425bb2"
    sys.path.insert(0, str(folder))
    import graphs
    for n, expected in ((5,12),(6,0)):
        problem = ramsey(n)
        result = graphs.solve(problem)
        assert graphs.verify(problem, result)
        assert result["certificate"]["count"] == expected
    print("Engine elimination certificates verified at orders 5 and 6")


def check():
    numeric_checks()
    # Exact R(j,3) needed for j = 1,2,3.
    bound = (None,1,3,6)
    counts = [0]*7
    drc = wedges = 0
    for n in range(1,7):
        for g in all_graphs(n):
            b = complement(g)
            w, a = clique_max(g), clique_max(b)
            if w < 3 and a < 3:
                counts[n] += 1
            if max(w,a) <= 3:
                for i,j in product(range(n), repeat=2):
                    assert (g[i] & b[j]).bit_count() <= 5
                for color in (g,b):
                    m = max(v.bit_count() for v in color)
                    assert m*(n-1-m) <= 5*n
                wedges += 1
            if a >= 3 or w >= 5:
                continue
            degrees = sum(v.bit_count() for v in g)
            for s in range(max(w+1,3),6):
                for u in range(2, min(s,n+1,4)):
                    H, B = bound[u], bound[s-u]
                    for r in range(1,6):
                        assert n * degrees**r <= ((H-1)*n**(2*r)
                                          + comb(n,u)*B**r*n**r)
                        drc += 1
    assert counts == [0,1,2,6,18,12,0]
    print("Exact constants verified,", drc, "choice tests,", wedges,
          "intersection tests, triangle-free in both colours", counts[1:])
    if "--engine" in sys.argv:
        replay_engine()


if __name__ == "__main__":
    check()
~~~

## Codes.py

~~~text
python -B Codes.py
h 3 N 11 number of circuits 462 incidence nullity 1 quadratic quotient dimension 1
replacement column (34, 7, 26, 56, 59)
h 3 N 11 number of circuits 462 incidence nullity 0 quadratic quotient dimension 0
h 3 N 12 number of circuits 924 incidence nullity 1 quadratic quotient dimension 1
~~~

~~~python
"""Independent exact checks for determinant and quadratic ranks in characteristic three."""
from itertools import combinations
from functools import lru_cache
from random import Random


def field():
    # F_3[t]/(t^4 + t + 2), encoded by the four base-three digits.
    q = 81
    add = [[sum(((i // a + j // a) % 3) * a for a in (1, 3, 9, 27))
            for j in range(q)] for i in range(q)]
    def mult(x, y):
        if not y:
            return 0
        tx = add[(3 * x) % q][(0, 7, add[7][7])[x // 27]]
        return add[(0, x, add[x][x])[y % 3]][mult(tx, y // 3)]
    mul = [[mult(i, j) for j in range(q)] for i in range(q)]
    inv = [0] + [row.index(1) for row in mul[1:]]
    return add, mul, inv


add, mul, inv = field()


def rank(rows):
    pivots = {}
    for row in rows:
        a = {i: v for i, v in row.items() if v}
        while a:
            j = min(a)
            if j not in pivots:
                scale = inv[a[j]]
                pivots[j] = {i: mul[v][scale] for i, v in a.items()}
                break
            factor = mul[2][a[j]]
            for i, v in pivots[j].items():
                x = add[a.get(i, 0)][mul[factor][v]]
                if x:
                    a[i] = x
                else:
                    a.pop(i, None)
    return len(pivots)


def det(columns):
    a = [list(v) for v in columns]
    ans = 1
    for j in range(len(a)):
        if not a[j][j]:
            i = next((i for i in range(j + 1, len(a)) if a[i][j]), None)
            if i is None:
                return 0
            a[j], a[i] = a[i], a[j]
            ans = mul[2][ans]
        ans = mul[a[j][j]][ans]
        for i in range(j + 1, len(a)):
            factor = mul[mul[2][a[i][j]]][inv[a[j][j]]]
            for k in range(j, len(a)):
                a[i][k] = add[a[i][k]][mul[factor][a[j][k]]]
    return ans


def nrc(t, dimension):
    v = [1]
    for _ in range(dimension - 1):
        v.append(mul[t][v[-1]])
    return tuple(v)


def defect(w, h):
    ell = 2 * h - 1
    assert len(w) >= 3 * h + 2
    assert all(len(x) == ell for x in w)
    X = range(len(w))

    @lru_cache(None)
    def minor(A):
        return det(w[i] for i in A)

    assert all(minor(A) for A in combinations(X, ell))
    circuits = list(combinations(X, ell + 1))
    coeff = {}
    for j, A in enumerate(circuits):
        coeff[A] = j, {i: mul[1 if s % 2 == 0 else 2][minor(tuple(t for t in A if t != i))]
                       for s, i in enumerate(A)}

    def incidence_rows():
        for B in combinations(X, ell + 2):
            local = [coeff[tuple(i for i in B if i != t)] for t in B]
            # Test all squarefree coordinates without reducing to a local basis.
            for U in combinations(B, h - 1):
                row = {}
                for j, c in local:
                    z = 1
                    for i in U:
                        z = mul[z][c.get(i, 0)]
                    row[j] = z
                yield row

    # Quotient first by the squares of the standard variables after a basis change.
    basis = tuple(range(ell))
    coordinates = [tuple(mul[inv[minor(basis)]][det(w[i] if j == s else w[j] for j in basis)]
                         for s in basis) for i in X]
    monomials = list(combinations(basis, h))
    def ideal_rows():
        for c in coordinates[ell:]:
            for J in combinations(basis, h - 2):
                row = {}
                for i, H in enumerate(monomials):
                    if set(J) <= set(H):
                        u, v = sorted(set(H) - set(J))
                        row[i] = mul[2][mul[c[u]][c[v]]]
                yield row

    a = len(circuits) - rank(incidence_rows())
    b = len(monomials) - rank(ideal_rows())
    assert a == b
    print('h', h, 'N', len(w), 'number of circuits', len(circuits),
          'incidence nullity', a, 'quadratic quotient dimension', b)
    return a


def main():
    w = [nrc(t, 5) for t in range(11)]
    assert defect(w, 3) == 1
    rng = Random(446)
    arc = w[:-1]
    for _ in range(10000):
        y = tuple(rng.randrange(81) for _ in range(5))
        if all(det(B + (y,)) for B in combinations(arc, 4)):
            print('replacement column', y)
            if defect(arc + [y], 3) == 0:
                break
    else:
        raise AssertionError('no example found')
    assert defect(w + [nrc(11, 5)], 3) == 1


if __name__ == '__main__':
    main()
~~~

## Defects.py

~~~text
python -B Defects.py
Verified 45 first differential entries and 120 second differential entries.
~~~

~~~python
"""Exact local incidence and sign checks for the characteristic-three rank formula."""
from itertools import combinations
from math import factorial


def merge(a, b, scale=1):
    z = a.copy()
    for x, c in b.items():
        z[x] = (z.get(x, 0) + scale * c) % 3
        if not z[x]:
            del z[x]
    return z


def d(a, H, t):
    image = {}
    for A, c in a.items():
        for T in combinations(sorted(set(H) - set(A)), t):
            B = tuple(sorted(A + T))
            image[B] = (image.get(B, 0) + c * factorial(t)) % 3
    return {B: c for B, c in image.items() if c}


def restrict(a, x):
    return {A: c for A, c in a.items() if x not in A}


def lift(target, H, degree, t):
    if not target:
        return {}
    pivots = {}
    for A in combinations(H, degree):
        v = {A: 1}
        w = d(v, H, t)
        while w:
            i = min(w)
            if i not in pivots:
                pivots[i] = v, w
                break
            a, b = pivots[i]
            z = -w[i] * b[i]
            v, w = merge(v, a, z), merge(w, b, z)
    v, w = {}, target
    while w:
        i = min(w)
        a, b = pivots[i]
        z = w[i] * b[i]
        v, w = merge(v, a, z), merge(w, b, -z)
    assert d(v, H, t) == target
    return v


def representative(H, gap):
    p = {(): 1}
    for i, j in zip(H[::2], H[1::2]):
        p = merge({A + (i,): c for A, c in p.items()},
                  {A + (j,): c for A, c in p.items()}, -1)
    if len(H) % 2 and gap == 2:
        p = {A + (H[-1],): c for A, c in p.items()}
    return p


def cohomology(a, H, gap):
    p = representative(H, gap)
    u = len(next(iter(p)))
    t = len(H) + gap - 2 * u
    assert not d(a, H, t)
    # The same signed product isolates the one surviving line.
    coef = sum(a.get(A, 0) * c for A, c in p.items()) * len(p) % 3
    lift(merge(a, p, -coef), H, u - (3 - t), 3 - t)
    return coef


def sign(i, H):
    return (-1)**(i - 1 - H.index(i))


def run():
    singles = doubles = 0
    for m in range(1, 10):
        H = tuple((i + 1) * (i + 2) // 2 for i in range(m))
        for i in H:
            J = tuple(z for z in H if z != i)
            a = restrict(representative(H, 1), i)
            c = cohomology(a, J, 2)
            assert (c * sign(i, H) * (-1)**i - (-1)**m) % 3 == 0
            singles += 1
        if m == 1:
            continue
        p = representative(H, 2)
        t = 1 if m % 2 else 2
        u = len(next(iter(p)))
        lifts = {}
        for i in H:
            J = tuple(z for z in H if z != i)
            lifts[i] = lift(restrict(p, i), J, u - (3 - t), 3 - t)
        for i, j in combinations(H, 2):
            K = tuple(z for z in H if z != i and z != j)
            v = merge(restrict(lifts[i], j), restrict(lifts[j], i), -1)
            c = cohomology(v, K, 1)
            exterior = sign(i, H) * sign(j, tuple(z for z in H if z != i))
            assert (c * exterior * (-1)**(i + j) - (2 if m % 2 else 1)) % 3 == 0
            doubles += 1
    print('Verified', singles, 'first differential entries and', doubles, 'second differential entries.')


if __name__ == '__main__':
    run()
~~~

## Cross.py

~~~text
python -B Cross.py
direct 10
operator 10
~~~

~~~python
"""End-to-end test for h=4, e=2, N=13, with the field helpers from Codes.py."""
from Codes import add, mul, inv, nrc, combinations, rank

def prod(a):
    z = 1
    for t in a:
        z = mul[z][t]
    return z

def general():
    X = tuple(range(13))
    def weight(i, A):
        return inv[prod(add[i][mul[2][j]] for j in A if j != i)]
    def key(A):
        return len([i for i in A if i < 3])
    C = sorted(combinations(X, 7), key=key)
    W = {A: (j, {i: weight(i, A) for i in A}) for j,A in enumerate(C)}
    def tests():
        # Three squarefree products of distinct coordinate restrictions span
        # the binary quadratic forms on the two-dimensional dependence space.
        for B in sorted(combinations(X, 8), key=key, reverse=True):
            cols = [W[tuple(i for i in B if i != t)] for t in B]
            for i,j in combinations(B[:3], 2):
                yield {a: mul[c.get(i,0)][c.get(j,0)] for a,c in cols}
    a = len(C) - rank(tests())
    print('direct', a,flush=True)
    # For the normal rational curve the dual columns have a nonzero
    # barycentric weight. Rescaling each l_i conjugates the differential
    # by diagonal products on subset bases, so ranks ignore these weights.
    L = [nrc(i, 7) for i in X]
    H = list(combinations(X, 4))
    coeff = {I: {t: tuple(sorted(set(J)-set(I))) for t,J in enumerate(H) if set(I)<=set(J)} for I in combinations(X, 2)}
    def d2():
        for V in coeff.values():
            for i in range(7):
                for j in range(i+1):
                    yield {t: add[mul[L[x][i]][L[y][j]]][mul[L[x][j]][L[y][i]]] for t,(x,y) in V.items()}
    b = len(H)-rank(d2())
    print('operator', b)
    assert a == b == 10

general()
~~~

## Simplex.py

~~~text
python -B Simplex.py
dimension 4 vertices 10 edges 15 absence cases 1023
dimension 6 vertices 35 edges 70 absence cases 35
dimension 8 vertices 126 edges 315 absence cases 126
All checks passed
~~~

~~~python
"""Exact checks accompanying Diameter bounds for regular simplex cells.

Python 3 and SymPy suffice. The finite checks supplement the geometric proof.
"""

from collections import deque
from fractions import Fraction as F
from itertools import combinations

from sympy import Rational, cancel, diff, simplify, sqrt, symbols


def check_algebra():
    n, s, q, e, A, Q = symbols("n s q e A Q", positive=True)
    N = n + 1
    X, Y = q + e, q - e
    T, S = (A - X) / s, (A - Y) / s
    t = (A - q) / s
    P = T * S
    G = 2*q + 2*n*P - 2*(X*S/T + Y*T/S)/N - 2*X*Y/(N*N*P)
    u = (A - Q/2) / s
    H = (1 - 2/N)*Q + 2*n*u*u - Q*Q/(2*N*N*u*u)
    penalty = 2*n*e**2/s**2 + 2*e**2/(N*N*P)*(
        4*N*A/s**2 + q*q/(s*s*t*t) - 1
    )
    assert cancel(G - H.subs(Q, 2*q) + penalty) == 0
    derivative = 1-2/N-2*n*u/s-Q/(N*N*u*u)-Q*Q/(2*N*N*s*u**3)
    assert cancel(diff(H, Q) - derivative) == 0
    a, b = (n+2)/(4*N), (n+2)/(2*N*sqrt(n))
    assert simplify(H.subs(Q, 2*a).subs(A, a+b*s) - 1) == 0
    assert simplify((b*sqrt(2)/a)**2 - 8/n) == 0
    r = (37 - sqrt(585))/40
    assert simplify((Rational(7, 10) - r)**2 - Rational(45, 100)*r) == 0
    assert Rational(32, 100) < r < Rational(321, 1000)


def odd_graph(k):
    n = 2*k
    N = n + 1
    labels = set(range(N))
    vertices = [frozenset(i) for i in combinations(range(N), k)]
    # Coordinates of sqrt(n) w_I are rational.
    w = {i: tuple(F(k, N) - int(j in i) for j in range(N)) for i in vertices}
    adj = {i: {} for i in vertices}
    for i, x in w.items():
        assert sum(x) == 0
        assert sum(t*t for t in x) == F(n*(n+2), 4*N)
        assert min(x) == -F(n+2, 2*N)
    for i, j in combinations(vertices, 2):
        d = sum((a-b)**2 for a, b in zip(w[i], w[j]))
        assert d == len(i ^ j) <= n
        if d == n:
            h, = labels - i - j
            assert w[i][h] == max(w[i]) and w[j][h] == max(w[j])
            adj[i][j] = adj[j][i] = h
    for i in vertices:
        assert len(adj[i]) == k+1 and set(adj[i].values()) == labels-i
    return vertices, adj


def circulation(vertices, adj):
    index = {i: j for j, i in enumerate(vertices)}
    flow = {i: {j: 0 for j in adj[i]} for i in vertices}
    power = 1
    for i in vertices:
        for j in adj[i]:
            if index[i] > index[j]:
                continue
            # Find a return path omitting the chosen edge.
            parent = {j: None}
            queue = deque([j])
            while i not in parent:
                u = queue.popleft()
                for v in adj[u]:
                    if v in parent or (u == j and v == i):
                        continue
                    parent[v] = u
                    queue.append(v)
            cycle = [(i, j)]
            u = i
            while u != j:
                cycle.append((parent[u], u))
                u = parent[u]
            for u, v in cycle:
                flow[u][v] += power
                flow[v][u] -= power
            power *= 2
    for i in vertices:
        assert sum(flow[i].values()) == 0
        for j, a in flow[i].items():
            assert a and a == -flow[j][i]


def missing(k, vertices, adj, absent):
    distance = {i: 0 for i in absent}
    queue = deque(absent)
    while queue:
        i = queue.popleft()
        for j in adj[i]:
            if j not in distance:
                distance[j] = 1 + distance[i]
                queue.append(j)
    assert len(distance) == len(vertices)
    flow = {}
    for i in vertices:
        if distance[i]:
            w = F(1, (k+1)**distance[i])
            flow[i] = {j: w for j in adj[i]}
            parent = next(j for j in adj[i] if distance[j] < distance[i])
            flow[i][parent] = -k*w
    for i in flow:
        assert sum(flow[i].values()) == 0
        for j, a in flow[i].items():
            if j in flow:
                assert a + flow[j][i] > 0


if __name__ == "__main__":
    check_algebra()
    for k in (2, 3, 4):
        vertices, adj = odd_graph(k)
        circulation(vertices, adj)
        cases = range(1, len(vertices)+1) if k == 2 else (1,)
        tested = 0
        for size in cases:
            for absent in combinations(vertices, size):
                missing(k, vertices, adj, absent)
                tested += 1
        edges = sum(map(len, adj.values())) // 2
        print("dimension", 2*k, "vertices", len(vertices), "edges", edges,
              "absence cases", tested)
    print("All checks passed")
~~~

[Back to overview](README.md)
