"""verify.py -- brute-force checks for README.md (free group actions and sandpile groups).

Everything is exact integer arithmetic.  The sandpile group is always computed from the Laplacian of
the big graph G (Smith normal form; in test 4 the rank mod p); no formula of the paper is used to produce the numbers that
are being tested.  Runs in about a minute:   python verify.py [seed]
"""
import sys, time, random, itertools
from math import gcd
from collections import Counter

T0 = time.time()
random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 20261224)
FAIL = []
def check(ok, *info):
    if not ok:
        FAIL.append(info); print("   FAILURE", *info)
    return ok

# ------------------------------------------------------------------ exact linear algebra
def smith(A):
    """diagonal of the Smith normal form of an integer matrix (list of rows), zeros included"""
    A = [list(r) for r in A]; m = len(A); n = len(A[0]) if m else 0
    out = []; t = 0
    while t < min(m, n):
        piv = None
        for i in range(t, m):
            for j in range(t, n):
                if A[i][j] and (piv is None or abs(A[i][j]) < abs(A[piv[0]][piv[1]])): piv = (i, j)
        if piv is None: break
        i, j = piv; A[t], A[i] = A[i], A[t]
        for r in A: r[t], r[j] = r[j], r[t]
        p = A[t][t]; clean = True
        for i in range(t+1, m):
            q = A[i][t] // p
            if q: A[i] = [a - q*b for a, b in zip(A[i], A[t])]
            if A[i][t]: clean = False
        for j in range(t+1, n):
            q = A[t][j] // p
            if q:
                for r in A: r[j] -= q*r[t]
            if A[t][j]: clean = False
        if not clean: continue
        bad = next((i for i in range(t+1, m) if any(x % p for x in A[i][t+1:])), None)
        if bad is not None:
            A[t] = [a+b for a, b in zip(A[t], A[bad])]; continue
        out.append(abs(p)); t += 1
    return out + [0]*(min(m, n)-len(out))

def rank_mod(A, p):
    A = [[x % p for x in r] for r in A]; r = 0
    for c in range(len(A[0]) if A else 0):
        k = next((i for i in range(r, len(A)) if A[i][c]), None)
        if k is None: continue
        A[r], A[k] = A[k], A[r]; inv = pow(A[r][c], -1, p); A[r] = [x*inv % p for x in A[r]]
        for i in range(len(A)):
            if i != r and A[i][c]:
                f = A[i][c]; A[i] = [(x-f*y) % p for x, y in zip(A[i], A[r])]
        r += 1
    return r

def coker(rows, n):
    """invariant factors (>1, and 0 for free part) of Z^n / <rows>"""
    if not rows: return [0]*n
    d = smith(rows); d += [0]*(n-len(d))
    return [x for x in d if x != 1]

# ------------------------------------------------------------------ graphs
def laplacian(n, E):
    L = [[0]*n for _ in range(n)]
    for u, v in E:
        if u != v: L[u][u] += 1; L[v][v] += 1; L[u][v] -= 1; L[v][u] -= 1
    return L
def connected(n, E):
    p = list(range(n))
    def f(x):
        while p[x] != x: x = p[x]
        return x
    for u, v in E: p[f(u)] = f(v)
    return len({f(x) for x in range(n)}) == 1
def K(n, E):
    """invariant factors > 1 of the sandpile group (delete row and column 0)"""
    L = laplacian(n, E); return [x for x in smith([r[1:] for r in L[1:]]) if x != 1]
def exponent(inv): return inv[-1] if inv else 1
def order(inv):
    r = 1
    for x in inv: r *= x
    return r

# ------------------------------------------------------------------ finite groups as tables, 0 = identity
def from_perms(gens):
    e = tuple(range(len(gens[0]))); S = {e: 0}; L = [e]; i = 0
    while i < len(L):
        for g in gens:
            h = tuple(g[x] for x in L[i])
            if h not in S: S[h] = len(L); L.append(h)
        i += 1
    return [[S[tuple(a[x] for x in b)] for b in L] for a in L]
def cyc(n): return [[(a+b) % n for b in range(n)] for a in range(n)]
def prod(T, U):
    a, b = len(T), len(U)
    return [[T[i//b][j//b]*b + U[i % b][j % b] for j in range(a*b)] for i in range(a*b)]
G = {'Z%d' % n: cyc(n) for n in range(1, 13)}
G['Z2^2'] = prod(cyc(2), cyc(2)); G['Z2^3'] = prod(G['Z2^2'], cyc(2)); G['Z3^2'] = prod(cyc(3), cyc(3))
G['Z4xZ2'] = prod(cyc(4), cyc(2)); G['S3'] = from_perms([(1,0,2),(1,2,0)])
G['D4'] = from_perms([(1,2,3,0),(0,3,2,1)]); G['D5'] = from_perms([(1,2,3,4,0),(0,4,3,2,1)])
G['D6'] = from_perms([(1,2,3,4,5,0),(0,5,4,3,2,1)]); G['A4'] = from_perms([(1,2,0,3),(1,0,3,2)])
G['Q8'] = from_perms([(1,2,3,0,5,6,7,4),(4,7,6,5,2,1,0,3)])
ORD = {'Z2^2':4,'Z2^3':8,'Z3^2':9,'Z4xZ2':8,'S3':6,'D4':8,'D5':10,'D6':12,'A4':12,'Q8':8}
for k, v in ORD.items(): assert len(G[k]) == v
SCHUR = {'Z2^2':[2],'Z4xZ2':[2],'Z3^2':[3],'D4':[2],'D6':[2],'A4':[2],'Z2^3':[2,2,2]}   # H^3(Gamma,Z), else 0

def inverse(T): return [r.index(0) for r in T]
def generated(T, S):
    H = {0}; todo = [0]
    while todo:
        a = todo.pop()
        for s in S:
            b = T[a][s]
            if b not in H: H.add(b); todo.append(b)
    return frozenset(H)
_sub = {}
def subgroups(name):
    if name not in _sub:
        T = G[name]; S = {generated(T, [])}; new = set(S)
        while new:
            new = {generated(T, list(H)+[g]) for H in new for g in range(len(T)) if g not in H} - S
            S |= new
        _sub[name] = S
    return _sub[name]
def abelianization(T, H, extra=()):
    """H^ab / <extra> from the presentation <x_h | x_a + x_b = x_ab>"""
    H = sorted(H); ix = {h: i for i, h in enumerate(H)}; rows = []
    for a in H:
        for b in H:
            r = [0]*len(H); r[ix[a]] += 1; r[ix[b]] += 1; r[ix[T[a][b]]] -= 1; rows.append(r)
    for x in extra: r = [0]*len(H); r[ix[x]] = 1; rows.append(r)
    return coker(rows, len(H))
def embeds(A, B):
    """is prod Z/a_i isomorphic to a subgroup of prod Z/b_j (finite groups)?"""
    for p in {p for x in A for p in range(2, x+1) if x % p == 0 and all(p % q for q in range(2, p))}:
        def e(L):
            r = []
            for x in L:
                k = 0
                while x % p == 0: x //= p; k += 1
                if k: r.append(k)
            return sorted(r, reverse=True)
        a, b = e(A), e(B)
        if len(a) > len(b) or any(x > y for x, y in zip(a, b)): return False
    return True

# ------------------------------------------------------------------ regular covers (derived graphs)
def cover(nH, EH, T, volt):
    """vertex (v,g) = v*|T|+g, edges (u,g)-(v,g*s); Gamma acts by left multiplication on g"""
    k = len(T); return nH*k, [(u*k+g, v*k+T[g][s]) for (u, v), s in zip(EH, volt) for g in range(k)]
def act(T, nH, c):   # permutation of V(G) given by c
    k = len(T); return [v*k+T[c][g] for v in range(nH) for g in range(k)]
def random_cover(names, nmax, vmax=4, extra=3):
    while True:
        nm = random.choice(names); T = G[nm]; nH = random.randint(1, vmax)
        if nH*len(T) > nmax: continue
        EH = [(random.randrange(nH), random.randrange(nH)) for _ in range(random.randint(max(1, nH-1), nH+extra))]
        if not connected(nH, EH): continue
        volt = [random.randrange(len(T)) for _ in EH]; n, E = cover(nH, EH, T, volt)
        if connected(n, E): return nm, T, nH, EH, volt, n, E

# ------------------------------------------------------------------ TEST 1: Theorem (A) and embedding of Delta^ab
def test1():
    seen = 0; types = Counter()
    def one(nm, nH, EH, volt, n, E):
        T = G[nm]; inv = K(n, E)
        check(exponent(inv) % len(T) == 0, "(A)", nm, nH, EH, volt, inv)
        for H in subgroups(nm):
            check(embeds(abelianization_cached(nm, H), inv), "(D) embedding", nm, nH, EH, volt, sorted(H), inv)
    cache = {}
    def abelianization_cached(nm, H):
        if (nm, H) not in cache: cache[nm, H] = abelianization(G[nm], H)
        return cache[nm, H]
    bases = [(1, [(0,0)]*k) for k in (1,2,3)] + [(2, [(0,1)]*k) for k in (2,3)] + \
            [(2, [(0,1),(0,0)]), (2, [(0,1),(0,0),(1,1)]), (2, [(0,1),(0,1),(0,0)]), (3, [(0,1),(1,2),(2,0)])]
    for nm in ['Z1','Z2','Z3','Z4','Z2^2','Z5','Z6','S3']:
        for nH, EH in bases if len(G[nm]) < 5 else bases[:5]:
            for volt in itertools.product(range(len(G[nm])), repeat=len(EH)):
                n, E = cover(nH, EH, G[nm], volt)
                if connected(n, E): one(nm, nH, EH, volt, n, E); seen += 1
    ex = seen; t = time.time()
    while time.time()-t < 7:
        nm, T, nH, EH, volt, n, E = random_cover([x for x in G if x != 'Z1' and len(G[x]) <= 12], 28); one(nm, nH, EH, volt, n, E); seen += 1
    print("[1] exponent and embedding of Delta^ab for every subgroup Delta: %d exhaustive small covers + %d random covers (up to 28 vertices)" % (ex, seen-ex))

# ------------------------------------------------------------------ TEST 2: Tate cohomology by the bar resolution
def subquotient(gens_im, cons, mods, m, nb):
    """{x in Z^nb : cons[k].x = 0 mod mods[k]} / <gens_im>;  gens_im must lie in the kernel. m = multiple of all mods"""
    U = [[int(i == j) for j in range(nb)] for i in range(nb)]           # basis vectors (rows), kept mod m
    Y = [[g[i] for g in gens_im] for i in range(nb)]                    # coordinates of gens (rows = basis index)
    for w, c in zip(cons, mods):
        val = [sum(a*b for a, b in zip(w, u)) % c for u in U]
        while True:
            nz = [i for i in range(nb) if val[i]]
            if len(nz) <= 1: break
            i = min(nz, key=lambda k: val[k])
            for j in nz:
                if j != i:
                    q = val[j]//val[i]
                    U[j] = [(a-q*b) % m for a, b in zip(U[j], U[i])]; val[j] -= q*val[i]
                    Y[i] = [a+q*b for a, b in zip(Y[i], Y[j])]
        if nz:
            i = nz[0]; t = c//gcd(c, val[i]); U[i] = [a*t % m for a in U[i]]
            assert all(y % t == 0 for y in Y[i]); Y[i] = [y//t for y in Y[i]]
    return Y
def test2():
    """K = K(G) as a Z[Gamma]-module, then ^H^i(Gamma,K), i=-2,-1,0,1, straight from the definitions"""
    cnt = Counter(); t = time.time(); names = ['Z2','Z3','Z4','Z2^2','Z5','Z6','S3','Z4xZ2','D4','Q8','Z2^3','Z3^2','A4','D6']
    idx = 0
    while time.time()-t < 13 or idx < 2*len(names):
        nm = names[idx % len(names)]; idx += 1
        nm, T, nH, EH, volt, n, E = random_cover([nm], 24 if len(G[nm]) < 9 else 14, 3, 2)
        g = len(T); L = laplacian(n, E)
        # K = Z^{n-1}/M, D (degree 0) <-> its coordinates at vertices 1..n-1;  relations = rows of L without entry 0
        M = [r[1:] for r in L]; r = n-1; m = exponent(K(n, E))
        if m > 10**7: continue
        # matrices of gamma on Z^{n-1}: e_x - e_0  ->  e_{gx} - e_{g0}
        A = []
        for c in range(g):
            pm = act(T, nH, c); mat = []
            for x in range(1, n):
                v = [0]*n; v[pm[x]] += 1; v[pm[0]] -= 1; mat.append(v[1:])
            A.append(mat)                                              # rows = images of basis vectors
        # membership in the relation lattice: x in M  <=>  adj-type test; use Smith-free test via m*M^{-1}
        W = inverse_times(m, [row for row in M[1:]])                   # integer matrix, x*W = 0 mod m <=> x in lattice
        def rel(k): return [[0]*(r*j)+list(row)+[0]*(r*(k-1-j)) for j in range(k) for row in M]
        def image_cons(maps, nblocks):
            """constraints saying sum_j x_j * maps[j] = 0 in K (maps[j] r x r or None)"""
            cons = []
            for col in range(r):
                w = []
                for j in range(nblocks):
                    if maps[j] is None: w += [0]*r
                    else: w += [sum(maps[j][a][b]*W[b][col] for b in range(r)) % m for a in range(r)]
                cons.append(w)
            return cons
        I = [[int(a == b) for b in range(r)] for a in range(r)]
        def lin(*terms): return [[sum(c*X[a][b] for c, X in terms) for b in range(r)] for a in range(r)]
        N = lin(*[(1, X) for X in A]); D = [lin((1, X), (-1, I)) for X in A]
        gens = [c for c in range(g)]
        def H(im, cons, nb):
            Y = subquotient(im, cons, [m]*len(cons), m, nb); return [x for x in coker_mod(Y, nb, g) if x != 1]
        # i = 0: K^Gamma / N K
        c0 = [w for c in gens[1:] for w in image_cons([D[c]], 1)]
        h0 = H(N + rel(1), c0, r)
        # i = -1: ker N / I K
        hm1 = H([row for c in gens[1:] for row in D[c]] + rel(1), image_cons([N], 1), r)
        ab = abelianization(T, range(g)); schur = SCHUR.get(nm, [])
        check(h0 == ab, "H^0", nm, nH, EH, volt, h0, ab); check(hm1 == ab, "H^-1", nm, nH, EH, volt, hm1, ab)
        cnt['i=0,-1'] += 1
        if g <= 4 and r*g <= 48 or g <= 6 and r*g <= 36 or (nm in ('Z4xZ2','D4','Q8','Z2^3') and r <= 7) :
            want = norm(schur+[g])
            # i = 1: f(ab) = f(a) + a f(b)  modulo  f(a) = (a-1)k ; unknowns f(a) for all a
            cons = []
            for a in range(g):
                for b in range(g):
                    mp = [None]*g
                    def add(j, c, X): mp[j] = lin((c, X)) if mp[j] is None else lin((1, mp[j]), (c, X))
                    add(T[a][b], 1, I); add(a, -1, I); add(b, -1, A[a]); cons += image_cons(mp, g)
            im = [sum([D[a][row] for a in range(g)], []) for row in range(r)] + rel(g)
            h1 = H(im, cons, r*g)
            check(h1 == want, "H^1", nm, nH, EH, volt, h1, want)
            # i = -2 (= H_1):  k[a] -> (a^{-1}-1)k ;  boundary of k[a|b] = a^{-1}k[b] - k[ab] + k[a]
            inv = inverse(T); im = rel(g)
            for a in range(g):
                for b in range(g):
                    for row in range(r):
                        v = [0]*(r*g)
                        for j, x in enumerate(A[inv[a]][row]): v[b*r+j] += x
                        v[T[a][b]*r+row] -= 1; v[a*r+row] += 1; im.append(v)
            h2 = H(im, image_cons([D[inv[a]] for a in range(g)], g), r*g)
            check(h2 == want, "H^-2", nm, nH, EH, volt, h2, want); cnt['i=1,-2 '+nm] += 1
    print("[2] Tate cohomology of K(G) from the bar resolution:", dict(cnt))
def norm(L):
    n = len(L); return [x for x in smith([[L[i] if i == j else 0 for j in range(n)] for i in range(n)]) if x != 1]
def coker_mod(Y, nb, g):
    """cokernel of Y (rows = coordinates), using that the answer is killed by |Gamma|=g (added as relations after a check)"""
    cols = [[Y[i][j] % (g*g) for i in range(nb)] for j in range(len(Y[0]))]
    cols = [list(c) for c in {tuple(c) for c in cols} if any(c)]
    # reduce with modulus g^2: relations g^2*e_i would hide nothing of a group killed by g; we test 'killed by g' on the result
    piv = []
    d = smith_mod(cols, nb, g*g)
    check(all(g % x == 0 for x in d), "Tate group not killed by |Gamma|", d)
    return d
def smith_mod(rows, n, m):
    """invariant factors of Z^n/(<rows>+mZ^n)"""
    basis = []                                                        # incremental echelon form mod m, keeps things small
    ech = [None]*n
    todo = [list(r) for r in rows]
    while todo:
        v = [x % m for x in todo.pop()]
        for c in range(n):
            if not v[c]: continue
            if ech[c] is None:
                g0, s = ext(v[c], m); w = [x*s % m for x in v]         # leading entry becomes gcd(v[c],m)
                ech[c] = w; q = v[c]//g0; v = [(x-q*y) % m for x, y in zip(v, w)]
                k = m//g0; todo.append([x*k % m for x in w])
            else:
                w = ech[c]
                if v[c] % w[c]:
                    ech[c] = None; todo.append(w)
                    g0 = gcd(v[c], w[c]); # Euclid step between v and w
                    a, b = v, w
                    while b[c]: q = a[c]//b[c]; a, b = b, [(x-q*y) % m if i != c else x-q*y for i, (x, y) in enumerate(zip(a, b))]
                    todo.append(a); todo.append(b); v = [0]*n; break
                q = v[c]//w[c]; v = [(x-q*y) % m for x, y in zip(v, w)]
    M = [w for w in ech if w] + [[m if i == j else 0 for j in range(n)] for i in range(n) if ech[i] is None]
    return smith(M)
def ext(a, m):
    """g=gcd(a,m) and a unit-multiplier s mod m with a*s = g mod m"""
    g = gcd(a, m); s = pow(a//g, -1, m//g) if m//g > 1 else 1
    while gcd(s, m) != 1: s += m//g
    return g, s
def inverse_times(m, B):
    """m * B^{-1} for an integer matrix B with m*B^{-1} integral (fraction-free elimination)"""
    n = len(B); M = [list(r)+[int(i == j) for j in range(n)] for i, r in enumerate(B)]; prev = 1
    for k in range(n):
        if M[k][k] == 0:
            i = next(i for i in range(k+1, n) if M[i][k]); M[k], M[i] = M[i], [-x for x in M[k]]
        pk = M[k][k]
        for i in range(n):
            if i != k: f = M[i][k]; M[i] = [(pk*a-f*b)//prev for a, b in zip(M[i], M[k])]
        prev = pk
    out = [[m*x for x in r[n:]] for r in M]
    assert all(x % prev == 0 for r in out for x in r); return [[x//prev for x in r] for r in out]

# ------------------------------------------------------------------ TEST 3: lemmas of the elementary proofs
def test3():
    t = time.time(); c = 0
    while time.time()-t < 5:
        nm, T, nH, EH, volt, n, E = random_cover([x for x in G if x != 'Z1' and len(G[x]) <= 12], 24); g = len(T); c += 1
        L = laplacian(n, E); inv = K(n, E); m = exponent(inv)
        # Foster: sum over edges of a_e = m(n-1), a_e integers, constant on orbits
        W = inverse_times(m, [r[1:] for r in L[1:]])
        pot = lambda u, v, x: (W[x-1][v-1] if x and v else 0) - (W[x-1][u-1] if x and u else 0)
        a = [pot(u, v, v)-pot(u, v, u) for u, v in E]
        check(sum(a) == m*(n-1), "Foster", nm, EH, volt)
        check(all(len(set(a[i*g:(i+1)*g])) == 1 for i in range(len(EH))), "orbit constancy", nm, EH, volt)
        # exact sequence 0 -> Gamma^ab -> K(G)_Gamma -> K(H) -> 0 : sizes, and the order of the subgroup <gx-x>
        rows = [r[1:] for r in L]
        for s in range(1, g):
            pm = act(T, nH, s)
            for x in range(1, n):
                v = [0]*n; v[pm[x]] += 1; v[pm[0]] -= 1; v[x] -= 1; v[0] += 1; rows.append(v[1:])
        co = coker(rows, n-1); ab = abelianization(T, range(g)); kH = K(nH, EH)
        check(order(co) == order(ab)*order(kH), "coinvariants", nm, EH, volt, co, ab, kH)
        th = [act(T, nH, s) for s in range(1, g)]; rows2 = [list(r) for r in rows]
        for pm in th: v = [0]*n; v[pm[0]] += 1; v[0] -= 1; rows2.append(v[1:])
        check(coker(rows2, n-1) == kH, "kernel of push-forward", nm, EH, volt)
        check(embeds(ab, co), "Gamma^ab in coinvariants", nm, EH, volt)
    print("[3] Foster identity, orbit constancy, 0->Gamma^ab->K(G)_Gamma->K(H)->0: %d random covers" % c)

# ------------------------------------------------------------------ TEST 4: rank bounds, Theorem (B), (C), (C')
G['Z3^3'] = prod(G['Z3^2'], cyc(3)); G['Z4^2'] = prod(cyc(4), cyc(4)); G['Z2^4'] = prod(G['Z2^3'], cyc(2)); G['Z2^5'] = prod(G['Z2^4'], cyc(2))
def layers(T, p):
    """h_d = dim m^d/m^(d+1), m = augmentation ideal of F_p[P]; by linear algebra from the definition"""
    g = len(T); cur = [[int(i == a)-int(i == 0) for i in range(g)] for a in range(1, g)]; dims = [g]
    while True:
        d = rank_mod(cur, p) if cur else 0
        dims.append(d)
        if d == 0: return [x-y for x, y in zip(dims, dims[1:])]
        nxt = []
        for v in cur:
            for a in range(1, g):
                w = [0]*g
                for i, x in enumerate(v): w[T[i][a]] += x; w[i] -= x
                nxt.append([x % p for x in w])
        ech = {}
        for v in nxt:                                                  # echelon basis of the span
            for c in range(g):
                if v[c]:
                    if c in ech: f = v[c]; v = [(x-f*y) % p for x, y in zip(v, ech[c])]
                    else: i = pow(v[c], -1, p); ech[c] = [x*i % p for x in v]; break
        cur = list(ech.values())
def rank2(rows):
    b = {}; r = 0
    for v in rows:
        while v:
            h = v.bit_length()
            if h in b: v ^= b[h]
            else: b[h] = v; r += 1; break
    return r
def lap2(n, E):
    R = [0]*n
    for x, y in E:
        if x != y: e = (1 << x) | (1 << y); R[x] ^= e; R[y] ^= e
    return R
def test4():
    PG = [('Z2',2,2),('Z4',2,4),('Z8',2,8),('Z2^2',2,2),('Z4xZ2',2,4),('Z2^3',2,2),('Z4^2',2,4),('D4',2,0),('Q8',2,0),('Z3',3,3),('Z9',3,9),('Z3^2',3,3),('Z3^3',3,3),('Z5',5,5),('Z7',7,7)]
    h = {nm: layers(G[nm], p) for nm, p, q in PG}; res = {}; t = time.time(); i = 0
    while time.time()-t < 9:
        nm, p, q = PG[i % len(PG)]; i += 1; P = len(G[nm])
        _, T, nH, EH, volt, n, E = random_cover([nm], 54 if P == 27 else 48 if P == 16 else 27, 4 if P < 16 else 2)
        rk = n-1-rank_mod(laplacian(n, E), p); k = nH-1-rank_mod(laplacian(nH, EH), p); hh = h[nm]+[0]
        B = max(x+y for x, y in zip(hh, hh[1:]))-1
        check(rk >= B, "(B)", nm, EH, volt, rk, B); check(k == 0 or rk+1 >= (k+1)*max(hh), "(B) fine", nm, EH, volt, rk, k)
        if q: check(rk >= (2*P//q if p == 2 else P//q)-1, "(C)", nm, EH, volt, rk)
        c, mn, ex = res.get(nm, (0, 999, None))
        res[nm] = (c+1, rk, (nH, EH, volt)) if rk < mn else (c+1, mn, ex)
    print("[4] (B): group, layers h_d, bound, covers tested, smallest p-rank seen (= bound means sharp), a cover attaining it")
    for nm, p, q in PG:
        hh = h[nm]+[0]; print("     ", nm, h[nm], max(x+y for x, y in zip(hh, hh[1:]))-1, *res[nm])
    # (C) and (C') for (Z/2)^r, r <= 5: free on vertices, with or without inverted edges
    out = {}; t = time.time()
    while time.time()-t < 7:
        r = random.randint(1, 5); g = 1 << r; nH = random.randint(1, 5); inversions = random.random() < .5
        E = []; EH = []; ninv = 0
        for _ in range(random.randint(nH-1, nH+r+4)):
            u, v, s = random.randrange(nH), random.randrange(nH), random.randrange(g)
            if inversions and u == v and s and random.random() < .8:
                E += [(u*g+a, v*g+(a ^ s)) for a in range(g) if a < a ^ s]; ninv += 1          # a single inverted orbit
            else: E += [(u*g+a, v*g+(a ^ s)) for a in range(g)]; EH.append((u, v))
        n = nH*g
        if not connected(n, E): continue
        rk = n-1-rank2(lap2(n, E)); k = nH-1-rank2(lap2(nH, EH)); key = (r, 'inverted edges' if ninv else 'no inversion')
        check(rk >= (g//2 if ninv else g)-1, "(C)/(C')", r, nH, E, rk)
        if not ninv and k == 0: check(rk == g-1, "(C) equality for tau(H) odd", r, nH, E, rk)
        c, mn = out.get(key, (0, 999)); out[key] = (c+1, min(mn, rk))
    print("    (C),(C'): (r, type): (graphs, smallest 2-rank seen)  against 2^r-1 resp. 2^(r-1)-1:"); print("     ", {k: out[k] for k in sorted(out)})
    # (C') for abelian 2-groups of exponent q >= 4, inverted edges allowed: bound 2|P|/q - 1
    G['Z4xZ2^2'] = prod(G['Z4xZ2'], cyc(2)); G['Z8xZ2'] = prod(cyc(8), cyc(2)); G['Z4^2xZ2'] = prod(G['Z4^2'], cyc(2)); out = {}; t = time.time()
    AB = [('Z4',4),('Z8',8),('Z4xZ2',4),('Z4^2',4),('Z4xZ2^2',4),('Z8xZ2',8),('Z4^2xZ2',4)]; invol = {nm: [s for s in range(1, len(G[nm])) if G[nm][s][s] == 0] for nm, q in AB}
    while time.time()-t < 6:
        nm, q = random.choice(AB); T = G[nm]; g = len(T); nH = random.randint(1, 4); E = []; ninv = 0
        for _ in range(random.randint(nH, nH+6)):
            u, v, s = random.randrange(nH), random.randrange(nH), random.randrange(g)
            if random.random() < .4: v = u; s = random.choice(invol[nm])
            if u == v and s in invol[nm] and random.random() < .8: E += [(u*g+a, u*g+T[a][s]) for a in range(g) if a < T[a][s]]; ninv += 1
            else: E += [(u*g+a, v*g+T[a][s]) for a in range(g)]
        n = nH*g
        if not connected(n, E): continue
        rk = n-1-rank2(lap2(n, E)); key = (nm, 'inverted edges' if ninv else 'no inversion')
        check(rk >= 2*g//q-1, "(C') q>=4", nm, nH, E, rk); c, mn, b = out.get(key, (0, 999, 0)); out[key] = (c+1, min(mn, rk), 2*g//q-1)
    print("    abelian 2-groups of exponent q >= 4: (graphs, smallest 2-rank seen, bound 2|P|/q-1):"); print("     ", {k: out[k] for k in sorted(out)})
    # sharpness: bouquet with one loop x of order q and every element y as a doubled loop
    for nm, q in AB+[('Z2^2',2),('Z2^3',2),('Z2^4',2),('Z2^5',2)]:
        T = G[nm]; g = len(T); x = next(x for x in range(1, g) if len(generated(T, [x])) == q)
        E = [(a, T[a][x]) for a in range(g)]+[(a, T[a][y]) for y in range(1, g) for a in range(g)]*2
        check(connected(g, E) and g-1-rank2(lap2(g, E)) == 2*g//q-1, "sharpness of (C)", nm)
    print("    equality in (C) for the covers of the sharpness remark: 11 abelian 2-groups")
    for r in range(1, 7):
        Q = [(x, x ^ 1 << i) for x in range(1 << r) for i in range(r) if not x >> i & 1]
        check((1 << r)-1-rank2(lap2(1 << r, Q)) == (1 << r-1)-1, "cube", r)
    print("    hypercube Q_r has 2-rank exactly 2^(r-1)-1 for r = 1..6")
    # lemma: over R = F_2[(Z/2)^r], entries in m:  T alternating => T^N = 0;  T arbitrary => T^(2N) = 0;  over F_3[(Z/3)^2]: T^(3N) = 0
    def mul(a, b, op, p):
        c = [0]*len(a)
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    if y: c[op[i][j]] = (c[op[i][j]]+x*y) % p
        return c
    cnt = 0
    for nm, p, trials in [('Z2^2',2,60),('Z2^3',2,60),('Z2^4',2,6),('Z3^2',3,30)]:
        T = G[nm]; g = len(T)
        def rnd():
            v = [random.randrange(p) for _ in range(g)]; v[0] = (v[0]-sum(v)) % p; return v
        def power(M, e):
            N = len(M); X = M
            for _ in range(e-1):
                X = [[[sum(z) % p for z in zip(*[mul(X[i][l], M[l][j], T, p) for l in range(N)])] for j in range(N)] for i in range(N)]
            return X
        zero = lambda X: not any(any(e) for row in X for e in row)
        for _ in range(trials):
            N = random.randint(1, 4); M = [[rnd() for _ in range(N)] for _ in range(N)]
            check(zero(power(M, p*N)), "nilpotent pN", nm, N); cnt += 1
            if p == 2:
                for i in range(N):
                    M[i][i] = [0]*g
                    for j in range(i): M[i][j] = M[j][i]
                check(zero(power(M, N)), "alternating T^N=0", nm, N); cnt += 1
    for nm, q in [('Z4',4),('Z8',8),('Z4xZ2',4)]:                          # Hermitian over F_2[P], entries in m: T^(Nq/2) = 0
        T = G[nm]; g = len(T); inv = inverse(T); star = lambda v: [v[inv[i]] for i in range(g)]
        for _ in range(40):
            N = random.randint(1, 3); M = [[None]*N for _ in range(N)]
            for i in range(N):
                for j in range(i, N):
                    v = [random.randrange(2) for _ in range(g)]; v[0] = (v[0]-sum(v)) % 2
                    if i == j:
                        v = [v[min(a, inv[a])] for a in range(g)]; v[0] = (v[0]-sum(v)) % 2
                    M[i][j] = v; M[j][i] = star(v)
            def pw(X, e):
                Y = X
                for _ in range(e-1): Y = [[[sum(z) % 2 for z in zip(*[mul(Y[i][l], X[l][j], T, 2) for l in range(N)])] for j in range(N)] for i in range(N)]
                return Y
            check(not any(any(e) for row in pw(M, N*q//2) for e in row), "Hermitian T^(Nq/2)=0", nm, N); cnt += 1
    print("    nilpotency lemma: %d random matrices" % cnt)

# ------------------------------------------------------------------ TEST 5: arbitrary actions (A') and Cayley graphs with involutions
def automorphisms(n, adj):
    out = []
    def go(p):
        i = len(p)
        if i == n: out.append(tuple(p)); return
        for v in range(n):
            if v not in p and all(adj[i][j] == adj[v][p[j]] for j in range(i)): go(p+[v])
    go([]); return out
def orbits(X, perms, f):
    left = set(X); res = []
    while left:
        x = left.pop(); orb = {x}; todo = [x]
        while todo:
            y = todo.pop()
            for q in perms:
                z = f(q, y)
                if z not in orb: orb.add(z); todo.append(z)
        left -= orb; res.append(len(orb))
    return res
def test5():
    ng = na = sharp = 0
    for n in range(2, 6):
        pairs = list(itertools.combinations(range(n), 2))
        for mask in range(1, 1 << len(pairs)):
            E = [e for i, e in enumerate(pairs) if mask >> i & 1]
            deg = [sum(x in e for e in E) for x in range(n)]
            if deg != sorted(deg) or not connected(n, E): continue           # cheap symmetry reduction
            adj = [[0]*n for _ in range(n)]
            for u, v in E: adj[u][v] = adj[v][u] = 1
            m = exponent(K(n, E)); A = automorphisms(n, adj); ng += 1
            for grp in [A]+[[q] for q in A[:40]]+[[q, r] for q in A[1:5] for r in A[1:5]]:
                na += 1; S = grp
                if len(grp) <= 2:                                           # close up to detect inversions
                    S = {tuple(range(n))}; todo = list(S)
                    while todo:
                        q = todo.pop()
                        for r in grp:
                            s = tuple(r[x] for x in q)
                            if s not in S: S.add(s); todo.append(s)
                ov = orbits(range(n), S, lambda q, x: q[x]); oe = orbits(E, S, lambda q, e: tuple(sorted((q[e[0]], q[e[1]]))))
                gv = 0
                for x in ov: gv = gcd(gv, x)
                ge = gv
                for x in oe: ge = gcd(ge, x)
                invn = any(q[u] == v and q[v] == u for q in S for u, v in E)
                check(m % ge == 0 and 2*m % gv == 0 and (invn or m % gv == 0), "(A') general action", n, E, gv, ge, m)
                sharp += gv == m > 1
    nc = nz = 0
    for nm in list(ORD)+['Z%d' % i for i in range(2, 13)]:
        T = G[nm]; g = len(T); inv = inverse(T)
        cls = sorted({tuple(sorted((s, inv[s]))) for s in range(1, g)})
        if len(cls) > 11 or g == 1: continue
        for mask in range(1, 1 << len(cls)):
            S = [cls[i] for i in range(len(cls)) if mask >> i & 1]
            if len(cls) > 6 and random.random() > 25/2**len(cls): continue
            if len(generated(T, [x for s in S for x in s])) != g: continue
            E = [(a, T[a][s]) for s, si in S for a in range(g) if s != si or a < T[a][s]]
            kk = K(g, E); m = exponent(kk); nc += 1; z = 0
            for s, si in S:
                if s == si: z = T[z][s]; nz += 1
            check(2*m % g == 0, "Cayley 2exp", nm, S, kk)
            check(embeds(abelianization(T, range(g), [z]), kk), "Cayley z", nm, S, kk)
    print("[5] arbitrary actions: %d graphs on <=5 vertices, %d (graph, group) pairs, equality gcd=exp in %d; %d simple Cayley graphs" % (ng, na, sharp, nc))

# ------------------------------------------------------------------ TEST 6: the hypotheses are needed; sample values
def test6():
    K33 = [(i, 3+j) for i in range(3) for j in range(3)]
    print("[6] K(K_{3,3}) =", K(6, K33), " -> vertex-transitive on 6 vertices, exponent 9: the factor 2 in (A') is needed")
    check(exponent(K(6, K33)) == 9)
    # irregular d-fold cover of a connected graph with d not dividing the exponent
    found = None
    for d in (3, 4):
        P = list(itertools.permutations(range(d)))
        for a in P:
            for b in P:
                E = [(i, a[i]) for i in range(d)]+[(i, b[i]) for i in range(d)]
                if connected(d, E) and exponent(K(d, E)) % d and found is None: found = (d, a, b, K(d, E))
    print("    irregular cover of the bouquet of two loops: d, permutations, K =", found); check(found is not None)
    # exp K(G) need not be a multiple of |Gamma| * exp K(H)
    best = None
    for nm in ['Z2','Z3','Z4','Z2^2','S3']:
        for nH, EH in [(2, [(0,1)]*2+[(0,0)]*j) for j in (0,1)]+[(2, [(0,1)]*3)]:
            for volt in itertools.product(range(len(G[nm])), repeat=len(EH)):
                n, E = cover(nH, EH, G[nm], volt)
                if connected(n, E):
                    m, h = exponent(K(n, E)), exponent(K(nH, EH))
                    if m % (h*len(G[nm])) and (best is None or n+len(E) < best[0]): best = (n+len(E), nm, nH, EH, volt, K(nH, EH), K(n, E))
    print("    |Gamma|*exp K(H) does not divide exp K(G) in general:", best)
    for n in (3, 5, 7, 9): check(K(n, list(itertools.combinations(range(n), 2))) == [n]*(n-2))
    print("    K(K_n) = (Z/n)^(n-2) for n = 3,5,7,9 (exponent = |Gamma| for every group of odd order n)")
    Q3 = [(x, x ^ 1 << i) for x in range(8) for i in range(3) if not x >> i & 1]
    T33 = [(3*i+j, 3*((i+1) % 3)+j) for i in range(3) for j in range(3)]+[(3*i+j, 3*i+(j+1) % 3) for i in range(3) for j in range(3)]
    print("    worked example C_3 x C_3: K =", K(9, T33), "  cube Q_3: K =", K(8, Q3))

for f in (test1, test2, test3, test4, test5, test6):
    t = time.time(); f(); print("    (%.1fs)" % (time.time()-t)); sys.stdout.flush()
print("TOTAL %.0fs   " % (time.time()-T0) + ("ALL CHECKS PASSED" if not FAIL else "%d FAILURES" % len(FAIL)))
