"""Run with Python 3.10+ and SymPy, with assertions enabled."""
from itertools import product, permutations
from sympy import symbols, expand, Poly, Matrix, ZZ
from sympy.matrices.normalforms import hermite_normal_form

if not __debug__:
    raise RuntimeError("Enable Python assertions")

# Elliptic invariants, the resolvent and sign cocycles.
x, z, a = symbols("x z a")
b2, b4, b6, b8 = 1, -4, 16, 0
assert b2**2 - 24*b4 == 97
assert -b2*b2*b8 - 8*b4**3 - 27*b6**2 + 9*b2*b4*b6 == -64*109
poly = z**3 - 327*z + 11990
assert expand(poly.subs(z,9*x+1) - 243*(3*x**3+x**2-12*x+48)) == 0
assert Poly(poly.subs(z,-a*a-a), a).rem(Poly(a**3-109,a)).is_zero
G = list(product(range(3), range(2), range(3)))
V = list(product(range(3),repeat=2))
def mul(g,h):
    i,j,k = g
    l,b,c = h
    return ((i+(-1)**j*l)%3,(j+b)%2,(k+c)%3)
def act(g,v):
    i,j,k = g
    r,s = v
    return ((r+i*(-1)**j*s)%3,(-1)**j*s%3)
def add(v,w,e=1):
    return tuple((r+e*s)%3 for r,s in zip(v,w))
def coc(g,e):
    i,j,k = g
    return ((i*(i-1)//2-i+e*k)%3,i)
def agrees(sub):
    return any(all(add(coc(g,1),coc(g,-1),-e)==add(act(g,v),v,-1)
                   for g in sub) for v in V for e in (1,-1))
for g,h,e in product(G,G,(1,-1)):
    assert coc(mul(g,h),e)==add(coc(g,e),act(g,coc(h,e)))
assert not agrees(G)
for g in G:
    cyc = {(0,0,0)}
    t = g
    while t not in cyc:
        cyc.add(t)
        t = mul(t,g)
    assert agrees(cyc)
print("Elliptic identity and cyclic sign checks passed.")

# Exhaust all complete mappings on F_2^3, all decomposition elements,
# and all ordered choices of two different nonzero auxiliary vectors.
U = range(8)
def ev(g,x):
    return (g & x).bit_count() % 2
count = 0
seen = set()
for pi in permutations(U):
    if len({i^pi[i] for i in U}) < 8:
        continue
    count += 1
    planes = [frozenset((0,8+i,16+pi[i],24+(i^pi[i]))) for i in U]
    assert frozenset(planes) not in seen
    seen.add(frozenset(planes))
    for i,j in permutations(U,2):
        assert planes[i] & planes[j] == {0}
    for u in range(1,8):
        W = [frozenset((0,u))] + planes
        assert all(any(all(not ev(g,w) for w in B) for B in W)
                   for g in range(32))
        for B in planes:
            bad = [C for C in planes if any((w^u) in C for w in B)]
            assert len(bad) == 3
        for v in range(1,8):
            if v == u:
                continue
            assert not any(v in B for B in W)
            for h in U:
                if not (ev(h,u) and ev(h,v)):
                    continue
                images = {frozenset(2*ev(8,w)+ev(h,w) for w in B) for B in W}
                assert images == {frozenset((0,i)) for i in (1,2,3)} | {frozenset(range(4))}
assert count == 384
print("All 384 complete mappings passed the multinorm checks.")

# Compute the signed incidence obstruction for cyclic and Klein quotients.
def index(k,op):
    m = Matrix(3*k,k*k,lambda r,c:
               int(r in (c//k,k+c%k,2*k+op(c//k,c%k))))
    h = hermite_normal_form(m)
    v = h.gauss_jordan_solve(Matrix.ones(3*k,1))[0]
    return next(i for i in (1,2) if all(i*x in ZZ for x in v))
for k in range(1,9):
    assert index(k,lambda i,j:(i+j)%k)==(1 if k%2 else 2)
assert index(4,lambda i,j:i^j)==1
print("Signed incidence checks passed.")

# Every partition of four contains a part of size 1, 2 or 4.
def parts(n,b):
    if not n:
        yield ()
    for i in range(1,min(n,b)+1):
        for t in parts(n-i,i):
            yield (i,)+t
assert all(set(t)&{1,2,4} for t in parts(4,4))
for d in range(1,251):
    for r in range(1,d+1):
        h = (d-1)//r
        b = d-3-3*h
        if (d%3==1 and b<=4) or (d%3==2 and b<=2):
            assert all(3*e-2*d in (1,2,4) for e in range(d-h) if 3*e>=2*d)
print("Cubic residual degrees checked through 250.")
