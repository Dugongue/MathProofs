# Exact finite checks

[Main proof](README.md)

Run the following script with Python 3.10 or newer and assertions enabled. It expands and checks all coefficients of the output forms on small grids satisfying the separation conditions of Section 2, with shared corrections including repeated indices in Section 3. The Boolean case uses sets of one fixed size with distinct singleton splits. The interpolation case uses four exponents of squared radius one and splits differing only along a centered coordinate. These finite examples test extraction and reuse. The asymptotic label counts require the estimates in the proof. The final checks cover the Walsh correction identities and numerical inequalities.

~~~text
Boolean output forms 2728
Interpolation output forms 1364
Walsh and exponent checks passed.
~~~

~~~python
"""Exact checks for the dot product and cross-term construction. Python 3.10+."""
from fractions import Fraction as F
from itertools import product, combinations
from functools import cache
from math import prod


def masks(width, count):
    options = [x for x in range(1 << width) if x.bit_count() == width // 2]
    def cost(x, y):
        return 1 << (width - (x & ~y).bit_count())
    out = []
    for _ in range(count):
        out.append(min(options, key=lambda x: sum(cost(x, y) for y in out)))
    total = 2 * sum(cost(x, y) for x, y in combinations(out, 2))
    avg_sum = sum(cost(options[0], y) for y in options)
    assert total * len(options) <= count*(count-1)*avg_sum
    return out, total


def select(z, mask, width):
    val = 0
    for i in range(width):
        if (mask >> i) & 1:
            val = 2*val + ((z >> i) & 1)
    return val


@cache
def lagrange(size, node):
    # Polynomial equal to 1 at node and 0 at all other grid points.
    c = [F(1)]
    for i in range(size):
        if i == node:
            continue
        c = [(a - i*b)/(node-i) for a,b in zip([F(0)]+c,c+[F(0)])]
    return c


def recipes(interpolate, k):
    # Small examples chosen to satisfy the separation inequalities directly.
    if interpolate:
        assert k == 2
        size, width = 5, 2
        labels = [(1,2), (2,1), (2,3), (3,2)]
        splits = [[(0,0), (int(a == 2),int(b == 2))] for a,b in labels]
    else:
        size, width = 2, k+2
        labels = [a for a in product(range(2), repeat=width) if sum(a)==k][:4]
        splits = [[tuple(int(i==j) for i in range(width))
                   for j,b in enumerate(a) if b] for a in labels]
    grid = list(product(range(size), repeat=width))
    def eval_monomial(g, a):
        return prod(u**v for u,v in zip(g,a))
    def coefficient(g, a):
        return prod(lagrange(size, u)[v] for u,v in zip(g,a))
    left = [[[eval_monomial(g,v) for v in vs] for vs in splits] for g in grid]
    right = [[[eval_monomial(g,[i-j for i,j in zip(a,v)]) for v in vs]
              for a,vs in zip(labels,splits)] for g in grid]
    recover = [[coefficient(g,a) for g in grid] for a in labels]
    return left, right, recover


def check(d, k, interpolate):
    # Compile actual coefficients on each physical matrix monomial.
    size = 1 << d
    width = 2*d-2
    left, right, recover = recipes(interpolate,k)
    sets, budget = masks(width,4)
    stored, outputs = {}, set()
    repeated = 0
    for z in range(1 << width):
        cells = [((s//2)*(size//2) + select(z,sets[s],width),
                  (s%2)*(size//2) + select(z,~sets[s],width)) for s in range(4)]
        rows, cols = zip(*cells)
        repeated += len(set(rows)) < 4 or len(set(cols)) < 4
        forms = []
        for g,(a,b) in enumerate(zip(left,right)):
            form = {}
            for s,t in product(range(4),repeat=2):
                for j,l in product(range(k),repeat=2):
                    key = (rows[s],j,l,cols[t])
                    form[key] = form.get(key,0) + a[s][j]*b[t][l]
            for s,t in product(range(4),repeat=2):
                if s == t:
                    continue
                key = (g,s,t,rows[s],cols[t])
                if key not in stored:
                    stored[key] = [((rows[s],j,l,cols[t]),a[s][j]*b[t][l])
                                   for j,l in product(range(k),repeat=2)]
                for monomial,value in stored[key]:
                    form[monomial] -= value
            forms.append(form)
        for label,(r,c) in enumerate(cells):
            assert (r,c) not in outputs
            outputs.add((r,c))
            for key in forms[0]:
                result = sum(w*f[key] for w,f in zip(recover[label],forms) if w)
                i,j,l,h = key
                assert result == int(i==r and h==c and j==l)
    assert repeated and len(outputs) == size*size
    assert len(stored) <= budget*len(left)
    return len(outputs)


def walsh(q,k):
    group = range(1 << q)
    masks = [j % (1 << q) for j in range(k)]
    # Character product and number of separate correction products.
    for i,j in product(masks,repeat=2):
        indices = {s & ~(i^j) for s in group}
        assert len(indices) == 1 << (q-(i^j).bit_count())
        for s in group:
            assert (s & i) ^ (s & ~j) == s & ~(i^j)
    for a,b in product(group,repeat=2):
        assert sum((-1)**((a^b)&p).bit_count() for p in group) == (1 << q)*(a==b)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    assert 853554**250*2**57 < 10**1500
    assert 2*(2*853554-10**6)**2 > 10**12
    assert 1796*228 > 408000
    assert 204*995 > 202000 and 101*995 > 100000
    assert 42*16 < 1000
    print("Boolean output forms",sum(check(d,k,False) for d in range(1,6) for k in (2,3)))
    print("Interpolation output forms",sum(check(d,2,True) for d in range(1,6)))
    for q in range(1,7):
        walsh(q,5)
    print("Walsh and exponent checks passed.")
~~~

## Vertex cover examples

This separate script requires SymPy. It uses a cover to construct test inputs, then solves the systems in Section 5 using only the projected matrix spaces and contractions. It verifies the dimension, edge minors and resulting independent set in all three modes. These examples use exact constant restrictions. They do not test the limiting or perturbation arguments.

~~~text
2 [(0, 1)] verified all modes
3 [(0, 1), (0, 2)] verified all modes
3 [(0, 1), (1, 2), (2, 0)] verified all modes
4 [(0, 1), (0, 2), (0, 3)] verified all modes
4 [(0, 1), (1, 2), (2, 3), (3, 0)] verified all modes
4 [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)] verified all modes
5 [(0, 1), (0, 2), (0, 3), (0, 4)] verified all modes
5 [(0, 1), (1, 2), (2, 3), (3, 4), (4, 0)] verified all modes
~~~

~~~python
from sympy import Matrix, zeros, ones, eye, diag, Rational as R, linear_eq_to_matrix, symbols, linsolve
from itertools import combinations
def solve(eqs,xs):
    values = next(iter(linsolve(eqs,xs)))
    return {x:v.subs(dict.fromkeys(xs,0)) for x,v in zip(xs,values)}
def null(A):
    return Matrix.hstack(*A.nullspace())
def test(n,g):
    m=len(g)
    S=next(set(S) for k in range(n+1) for S in combinations(range(n),k)
           if all(i in S or j in S for i,j in g))
    # Construct rank-one projected spaces in all modes from a cover.
    terms=[]
    rest={s:zeros(m,1) for s in S}
    for l,(i,j) in enumerate(g):
        b=eye(m+1)[:,l]
        if j in S:
            rest[j][l]+=1
        else:
            rest[i][l]-=1
            b[m]=1
        terms.append((eye(n)[:,i]+eye(n)[:,j],b,eye(m)[:,l]))
    for s in S:
        terms.append((eye(n)[:,s],eye(m+1)[:,m],rest[s]))
    u=Matrix([1+R(1,2)**(i+1) for i in range(n)])
    def T(y):
        return sum((a.dot(y)*b*c.T for a,b,c in terms),zeros(m+1,m))
    inv=T(u)[:m,:].inv()
    norm=inv.row_join(zeros(m,1)).col_join((-T(u)[m,:]*inv).row_join(ones(1)))
    def M(i):
        return (norm*T(eye(n)[:,i]))[:m,:]
    def w(i):
        return (norm*T(eye(n)[:,i]))[m,:]
    t=len(terms)
    def recover(L):
        h=L.cols
        assert h>=n-len(S)
        for i,j in g:
            assert L[[i,j],:].rank()<=1
        chosen=L.T.rref()[1]
        assert len(chosen)==h and not any(i in chosen and j in chosen for i,j in g)
    # Variable mode linear system.
    v=Matrix([[R(1,3)**(i+1) for i in range(m)]])
    Z=[norm*b*c.T for a,b,c in terms]
    xs=symbols('x:'+str(m*t))
    Y=[sum((xs[i*t+j]*Z[j] for j in range(t)),zeros(m+1,m)) for i in range(m)]
    eqs=[]
    for i in range(m):
        eqs.extend(Y[i][m,:]+v*Y[i][:m,:]-eye(m)[i,:])
        for j in range(i):
            eqs.extend(Y[i][j,:]-Y[j][i,:])
    sol=solve(eqs,xs)
    phi=Matrix.hstack(*[Y[i].subs(sol).reshape((m+1)*m,1) for i in range(m)])
    inputs=Matrix.hstack(*[(norm*T(eye(n)[:,i])).reshape((m+1)*m,1) for i in range(n)])
    recover(null(null(phi.T).T*inputs))
    # Row mode linear system.
    basis=[c*a.T for a,b,c in terms]
    K=null(Matrix.hstack(*[B*u for B in basis]))
    F=[sum((x*B for x,B in zip(K[:,l],basis)),zeros(m,n)) for l in range(K.cols)]
    xs=symbols('x:'+str(n*len(F)))
    eqs=[]
    for i,j in combinations(range(n),2):
        L=w(j)*M(i)-w(i)*M(j)
        for a,f in enumerate(F):
            L-=xs[a*n+i]*f[:,j].T-xs[a*n+j]*f[:,i].T
        eqs.extend(L)
    sol=solve(eqs,xs)
    recover(null(Matrix(len(F),n,xs).subs(sol)))
    # Column mode.
    rows=[]
    for a,b,c in terms:
        Z=norm*b*a.T
        rows.append([Z[m,i]-w(i).dot(Z[:m,:]*u) for i in range(n)])
    recover(null(Matrix(rows)))
    print(n,g,'verified all modes')
for n in [2,3,4,5]:
    g=list(combinations(range(n),2))
    test(n,g[:n-1])
    if n>2: test(n,[(i,(i+1)%n) for i in range(n)])
    if n==4: test(n,g)
~~~
