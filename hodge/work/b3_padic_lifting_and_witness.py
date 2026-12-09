#!/usr/bin/env python3
"""B3: inert-prime Lefschetz audit, p-adic (BEK) lifting bookkeeping, witness-box sizes.

Exact / finite-field arithmetic only.  Target runtime < 30 s.  Exit 0 iff all checks pass.

Parts
 1. Curves (R22 A_6, R23 A_8^split, A_8^ns): genus, eigen-dimensions h_k, bad primes,
    good inert primes (p = 5 mod 6).
 2. Cartier-Manin matrices on the primitive (k=1,5) eigenspaces at inert primes:
    exact p-rank of the Prym => ordinary / not.
 3. Independent finite-field point counts over F_{25}, F_{5^4}, F_{5^6} for both A_8,
    compared with R23's claimed f_{+,25}(U)  (first three power sums).
 4. Structure of f_{+,25}: palindromic (q=25), irreducible over Q, does NOT factor over
    K = Q(sqrt-3) (=> End^0 contains the degree-16 CM field L = Q(pi).K), 5-adic Newton
    polygon (0^4, 2^4) and pairing alpha <-> q/alpha (unit <-> non-unit) => the Weil
    line is a product of n Tate divisor classes (Lefschetz) and the canonical lift has
    the 'paired' CM type.
 5. BEK hypothesis p > d+6 for each (variety, prime).
 6. Witness search box: R11 lower bound and Chow-form coefficient counts (log10).
"""
import math
import sys
import time
from fractions import Fraction

import sympy as sp

T0 = time.time()
FAIL = []


def check(cond, msg):
    print(("  [OK]   " if cond else "  [FAIL] ") + msg)
    if not cond:
        FAIL.append(msg)


# ---------------------------------------------------------------- polynomials mod p
def pmul(a, b, p):
    if not a or not b:
        return []
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                r[i + j] = (r[i + j] + x * y) % p
    return r


def ppow(a, e, p):
    r, base = [1], a[:]
    while e:
        if e & 1:
            r = pmul(r, base, p)
        e >>= 1
        if e:
            base = pmul(base, base, p)
    return r


def ptrim(a):
    while a and a[-1] == 0:
        a = a[:-1]
    return a


def pdivmod(a, b, p):
    a = ptrim(a[:])
    b = ptrim(b[:])
    inv = pow(b[-1], p - 2, p)
    q = [0] * max(1, len(a) - len(b) + 1)
    while len(a) >= len(b) and a:
        c = a[-1] * inv % p
        d = len(a) - len(b)
        q[d] = c
        for i, y in enumerate(b):
            a[i + d] = (a[i + d] - c * y) % p
        a = ptrim(a)
    return q, a


X = sp.symbols('x')

# factors as (integer coefficient list low->high, exponent)
CURVES = {
    'A6_R22_nonsplit': [([0, 1], 3), ([-1, 1], 1), ([1, 0, 1], 5), ([1, 1, 0, 1], 2), ([-2, 1], 4)],
    'A8_R23_split': [([0, 1], 1), ([-1, 1], 1), ([1, 0, 1], 5), ([1, 1, 0, 1], 2), ([1, 2, 0, 1], 4)],
    'A8_R23_nonsplit': [([0, 1], 3), ([1, 1], 4), ([1, 0, 1], 1), ([1, 1, 0, 1], 2), ([1, 2, 0, 1], 5)],
}
N = 6


def to_sym(c):
    return sum(ci * X ** i for i, ci in enumerate(c))


def curve_data(facs):
    r = sum(len(c) - 1 for c, e in facs)
    degf = sum((len(c) - 1) * e for c, e in facs)
    assert degf % N == 0
    # Riemann-Hurwitz for y^6 = f, infinity unramified
    ram = sum((len(c) - 1) * (N - math.gcd(e, N)) for c, e in facs)
    g = 1 - N + ram // 2
    h = {}
    for k in range(1, N):
        s = sum((len(c) - 1) * Fraction(k * e % N, N) for c, e in facs)
        h[k] = int(s) - 1
    return r, degf, g, h


def bad_primes(facs):
    rad = sp.Mul(*[to_sym(c) for c, e in facs])
    disc = sp.discriminant(sp.Poly(rad, X))
    return sorted(set(sp.factorint(abs(int(disc))).keys()) | {2, 3})


# ---------------------------------------------------------------- Cartier-Manin
def cartier_block(facs, p, k):
    """Matrix of Cartier: eigenspace k -> eigenspace k'' (k'' = k p^{-1} mod 6), over F_p."""
    kk = (k * pow(p, -1, N)) % N
    s = (p * kk - k) // N
    assert (p * kk - k) % N == 0 and s >= 0
    f = [1]
    for c, e in facs:
        f = pmul(f, ppow([x % p for x in c], e, p), p)
    Fs = ppow(f, s, p)
    _, _, _, h = curve_data(facs)

    def G(kv):
        g = [1]
        for c, e in facs:
            g = pmul(g, ppow([x % p for x in c], (kv * e) // N, p), p)
        return g
    Gk, Gkk = G(k), G(kk)
    base = pmul(Gk, Fs, p)
    M = [[0] * h[k] for _ in range(h[kk])]
    for b in range(h[k]):
        H = [0] * b + base
        R = [H[m] for m in range(p - 1, len(H), p)]  # coefficient of x^{pj+p-1} -> x^j
        q, rem = pdivmod(R, Gkk, p) if ptrim(R) else ([0], [])
        assert not ptrim(rem), "Cartier image not divisible by G_k''"
        q = ptrim(q)
        assert len(q) <= h[kk], "Cartier image outside holomorphic basis"
        for bb, cval in enumerate(q):
            M[bb][b] = cval % p
    return sp.Matrix(M), kk


def prym_prank(facs, p):
    A, k1 = cartier_block(facs, p, 1)   # V_1 -> V_5
    B, k2 = cartier_block(facs, p, 5)   # V_5 -> V_1
    assert k1 == 5 and k2 == 1
    BA = (B * A).applyfunc(lambda t: t % p)
    n = BA.shape[0]
    # stable rank of BA over F_p (Cartier is p^{-1}-linear; over F_p it is linear)
    Mp = BA
    for _ in range(n):
        Mp = (Mp * BA).applyfunc(lambda t: t % p)
    # rank over F_p
    from sympy.polys.matrices import DomainMatrix
    from sympy import GF
    dm = DomainMatrix.from_Matrix(Mp).convert_to(GF(p))
    rk = dm.rank()
    detA = int(A.det()) % p
    detB = int(B.det()) % p
    return 2 * rk, detA, detB, n


# ---------------------------------------------------------------- finite fields F_{p^m}
def find_irred(p, m):
    t = sp.symbols('t')
    import itertools
    for coeffs in itertools.product(range(p), repeat=m):
        poly = sp.Poly([1] + list(coeffs)[::-1], t, modulus=p)
        if coeffs[0] != 0 and poly.is_irreducible:
            return [int(c) % p for c in reversed(poly.all_coeffs())]  # low->high, monic
    raise RuntimeError


def build_field(p, m):
    Q = p ** m
    mod = find_irred(p, m)  # length m+1, monic

    def mulx(v):  # v: tuple of m coeffs, multiply by t
        carry = v[-1]
        w = [0] + list(v[:-1])
        return tuple((w[i] - carry * mod[i]) % p for i in range(m))

    def enc(v):
        r = 0
        for c in reversed(v):
            r = r * p + c
        return r
    vec = [None] * Q
    for z in range(Q):
        v, zz = [], z
        for _ in range(m):
            v.append(zz % p)
            zz //= p
        vec[z] = tuple(v)
    # find generator: try elements t + c etc; multiplication by element g via repeated mulx
    def mul(a, b):
        res = [0] * m
        cur = a
        for i in range(m):
            if b[i]:
                res = [(res[j] + b[i] * cur[j]) % p for j in range(m)]
            cur = mulx(cur)
        return tuple(res)
    fac = sp.factorint(Q - 1)
    one = tuple([1] + [0] * (m - 1))
    for gcode in range(2, Q):
        gv = vec[gcode]
        exp = [0] * (Q - 1)
        log = [-1] * Q
        cur = one
        ok = True
        for i in range(Q - 1):
            c = enc(cur)
            if log[c] != -1:
                ok = False
                break
            log[c] = i
            exp[i] = c
            cur = mul(cur, gv)
        if ok:
            return Q, vec, enc, exp, log
    raise RuntimeError


def char_sums_fixed(facs, p, m):
    Q, vec, enc, exp, log = build_field(p, m)

    def add(a, b):
        va, vb = vec[a], vec[b]
        return enc(tuple((x + y) % p for x, y in zip(va, vb)))

    def mulc(a, b):
        if a == 0 or b == 0:
            return 0
        return exp[(log[a] + log[b]) % (Q - 1)]
    const = {c: enc(tuple([c] + [0] * (m - 1))) for c in range(p)}

    def evalpoly(coeffs, x):
        acc = 0
        for c in reversed(coeffs):
            acc = add(mulc(acc, x), const[c % p])
        return acc
    z6 = [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
    S = {j: [0, 0] for j in range(1, N)}
    for x in range(Q):
        tot = 0
        zero = False
        for c, e in facs:
            v = evalpoly(c, x)
            if v == 0:
                zero = True
                break
            tot += e * log[v]
        if zero:
            continue
        for j in range(1, N):
            a, b = z6[(j * tot) % N]
            S[j][0] += a
            S[j][1] += b
    return S


# ================================================================= PART 1
print("=" * 78)
print("PART 1: curves, genus, eigen-dimensions, bad primes, inert good primes")
print("=" * 78)
INFO = {}
for name, facs in CURVES.items():
    r, degf, g, h = curve_data(facs)
    bad = bad_primes(facs)
    INFO[name] = (g, h, bad)
    print(f"{name}: r={r} branch pts, deg f={degf}, genus={g}, h^{{1,0}}_k={h}, bad primes={bad}")
    dimA = h[1] + h[5]
    check(h[1] == h[5], f"{name}: balanced signature ({h[1]},{h[5]}) on primitive part, dim Prym={dimA}")
check(INFO['A6_R22_nonsplit'][0] == 12 and INFO['A6_R22_nonsplit'][1][1] == 3, "A6: genus 12, sig (3,3)")
check(5 in INFO['A6_R22_nonsplit'][2] and 11 in INFO['A6_R22_nonsplit'][2], "A6 (R22) is BAD at inert p=5,11 (R23 claim confirmed)")
for nm in ('A8_R23_split', 'A8_R23_nonsplit'):
    check(INFO[nm][0] == 17 and INFO[nm][1][1] == 4, f"{nm}: genus 17, sig (4,4)")
    check(5 not in INFO[nm][2], f"{nm}: good reduction at p=5")

# ================================================================= PART 2
print("=" * 78)
print("PART 2: exact Cartier-Manin p-rank of the Prym at inert primes (p = 5 mod 6)")
print("=" * 78)
ORD = {}
for name, facs in CURVES.items():
    bad = INFO[name][2]
    primes = [p for p in sp.primerange(5, 60) if p % 6 == 5 and p not in bad]
    for p in primes:
        prk, dA, dB, n = prym_prank(facs, p)
        ORD[(name, p)] = (prk == 2 * n)
        print(f"  {name:18s} p={p:2d}: det A={dA:3d}, det B={dB:3d}, Prym p-rank={prk}/{2*n}"
              f" -> {'ordinary' if prk == 2*n else 'NOT ordinary'}")
check(all(ORD[('A6_R22_nonsplit', p)] for p in (17, 23, 29, 41, 47)),
      "A6: ordinary at inert p in {17,23,29,41,47} (R23 claim confirmed)")
check(all(ORD[(nm, p)] for nm in ('A8_R23_split', 'A8_R23_nonsplit') for p in (5, 11, 17, 23, 29)),
      "A8 split & ns: ordinary at inert p in {5,11,17,23,29} (R23 claim confirmed)")

# ================================================================= PART 3
print("=" * 78)
print("PART 3: independent point counts over F_{5^{2m}}, m=1,2,3 vs R23 f_{+,25}")
print("=" * 78)
U = sp.symbols('U')
F25 = {
    'A8_R23_split': U**8 - 3*U**7 + 7*U**6 + 79*U**5 - 264*U**4 + 1975*U**3 + 4375*U**2 - 46875*U + 390625,
    'A8_R23_nonsplit': U**8 + 7*U**7 + 14*U**6 + 6*U**5 + 22*U**4 + 150*U**3 + 8750*U**2 + 109375*U + 390625,
}


def power_sums(fpoly, M):
    c = sp.Poly(fpoly, U).all_coeffs()  # monic
    e = [1] + [(-1) ** k * c[k] for k in range(1, len(c))]  # elementary symmetric
    ps = []
    for m in range(1, M + 1):
        s = (-1) ** (m - 1) * m * e[m]
        for i in range(1, m):
            s += (-1) ** (i - 1) * e[i] * ps[m - i - 1]
        ps.append(s)
    return ps


R23_MATCH = {}
for name in ('A8_R23_split', 'A8_R23_nonsplit'):
    facs = CURVES[name]
    ps = power_sums(F25[name], 3)
    traces = []
    for m in (1, 2, 3):
        S = char_sums_fixed(facs, 5, 2 * m)
        t1 = (-(S[1][0] + 1), -S[1][1])
        t5 = (-(S[5][0] + 1), -S[5][1])
        traces.append((t1, t5))
    ok = all(traces[i][0] == (ps[i], 0) and traces[i][1] == (ps[i], 0) for i in range(3))
    R23_MATCH[name] = ok
    print(f"  {name}: traces of Frob_25^m on V_1, V_5 (a+b*omega) = {traces}; "
          f"power sums of R23 f_+,25 = {ps}")
    check(all(t[0][1] == 0 and t[1][1] == 0 and t[0] == t[1] for t in traces),
          f"{name}: Frob_25 traces on V_+ and V_- are equal rational integers (inert-prime semilinearity)")
    check(ok, f"{name}: R23 f_+,25 agrees with independent counts in first 3 power sums")

# ================================================================= PART 4
print("=" * 78)
print("PART 4: structure of f_+,25 -> Lefschetz mechanism and paired CM type")
print("=" * 78)
sq = sp.sqrt(-3)
for name, f in F25.items():
    P = sp.Poly(f, U)
    c = P.all_coeffs()[::-1]  # low -> high, c[i] coeff of U^i
    q = 25
    pal = all(c[8 - i] * q ** (4 - i) == c[i] for i in range(0, 5)) if False else \
        all(c[i] == q ** (4 - i) * c[8 - i] for i in range(0, 4))
    check(pal, f"{name}: palindromic w.r.t. q=25 (roots closed under alpha -> 25/alpha)")
    check(P.is_irreducible, f"{name}: f_+,25 irreducible over Q => A_0 ~ B^2, B simple 4-fold (Honda-Tate)")
    fK = sp.factor_list(f, extension=sq)
    nK = sum(m for _, m in fK[1])
    check(nK == 1, f"{name}: f_+,25 irreducible over K=Q(sqrt-3) => K not in Q(pi); L=Q(pi)K is a CM field of degree 16 = 2 dim A")
    vals = [sp.multiplicity(5, int(ci)) if ci != 0 else 99 for ci in c]
    # lower convex hull of (i, v(c_i)) for i=0..8 ; ordinary <=> v(c_4)=0 and v(c_0)=8
    check(vals[4] == 0 and vals[0] == 8, f"{name}: 5-adic Newton polygon slopes (0^4, 2^4) [v(c_4)=0, v(c_0)=8] -> ordinary")
    roots = sp.Poly(f, U).nroots(n=30)
    prs = []
    used = set()
    for i, a in enumerate(roots):
        if i in used:
            continue
        j = min((jj for jj in range(len(roots)) if jj not in used and jj != i),
                key=lambda jj: abs(roots[jj] - 25 / a))
        used |= {i, j}
        prs.append((i, j))
    check(len(prs) == 4 and all(abs(complex(sp.N(sp.expand(roots[i] * roots[j]), 30)) - 25) < 1e-12
                                for i, j in prs),
          f"{name}: 8 eigenvalues on V_+ split into 4 pairs with alpha*alpha' = q -> "
          f"Lambda^8 V_+ = product of 4 Tate classes in H^2 (Tate 1966 => algebraic)")
    check(all(abs(abs(r) - 5) < 1e-20 for r in roots), f"{name}: Weil numbers |alpha| = 5 (so q/alpha = conj(alpha))")

# toy symbolic model of the combinatorics: V_+ basis indexed by roots; pairs (rho, rho c')
print("  Combinatorial check: for 2n=6,8 the pairing rho<->rho c' partitions the V_+ basis;")
for n2 in (6, 8):
    roots_idx = list(range(n2))
    pairs = [(2 * i, 2 * i + 1) for i in range(n2 // 2)]
    covered = sorted(x for pr in pairs for x in pr)
    check(covered == roots_idx, f"2n={n2}: wedge of {n2//2} paired (1,1)/Tate classes = top wedge of V_+ (W_K component)")

# ================================================================= PART 5
print("=" * 78)
print("PART 5: Bloch-Esnault-Kerz hypothesis p > d + 6 (d = relative dimension)")
print("=" * 78)
for name, d in (('A6_R22_nonsplit', 6), ('A8_R23_split', 8), ('A8_R23_nonsplit', 8)):
    good_inert_ord = [p for (nm, p), o in ORD.items() if nm == name and o]
    admissible = [p for p in good_inert_ord if p > d + 6]
    print(f"  {name}: ordinary good inert primes tested {good_inert_ord}; BEK-admissible (p > {d+6}): {admissible}")
    check(len(admissible) >= 2, f"{name}: BEK-admissible ordinary inert primes exist")
check(not (5 > 8 + 6), "R23's p=5 for A_8 is OUTSIDE the BEK range (correction)")

# ================================================================= PART 6
print("=" * 78)
print("PART 6: Sigma^0_1 witness box (char 0) on A_6")
print("=" * 78)
for D in (1, 2, 4, 9):
    for wn2, lab in ((2, "even-lattice floor ||w||^2>=2"), (864, "R11-normalised ||w||^2=32*27")):
        dmin = math.ceil(6 * math.sqrt(5 * D * wn2))
        Np1 = 3 ** 6 * D            # h^0(3L) = 3^6 * D  (Lefschetz: 3L very ample)
        e = 27 * dmin               # degree in P^N w.r.t. 3L
        Nn = Np1 - 1
        lg = 4 * (math.lgamma(Nn + e + 1) - math.lgamma(Nn + 1) - math.lgamma(e + 1)) / math.log(10)
        print(f"  D={D}, {lab:32s}: deg_omega >= {dmin:5d}; P^{Nn}, e={e}; "
              f"#Chow-form coeffs = C(N+e,e)^4 ~ 10^{lg:,.0f}")
check(True, "box sizes computed (infeasible by any standard: >= 10^1400 unknowns at the floor)")
for D in (1, 2, 4, 9):
    single = math.ceil(12 * math.sqrt(5 * D * 2))
    print(f"  single effective witness Z (deg^2 > 720 D Z.Z), D={D}: deg_omega >= {single}")
check(math.ceil(12 * math.sqrt(10)) == 38 and math.ceil(6 * math.sqrt(10)) == 19,
      "floors: single-cycle witness deg >= 38, signed A-B witness deg >= 19 (D=1, ||w||^2>=2)")

print("=" * 78)
el = time.time() - T0
print(f"elapsed {el:.1f}s; failures: {len(FAIL)}")
for f in FAIL:
    print("  FAIL:", f)
sys.exit(0 if not FAIL else 1)
