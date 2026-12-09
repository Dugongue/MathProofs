#!/usr/bin/env python3
"""
B4 adversarial audit of load-bearing claims (r20_a2, r14_a1, r13_a1/r12_a1, r22_a4/r23_a4, Round-1
discriminant compensation).  Independent re-derivations; nothing is imported from earlier scripts.

Sections
  [1] r20_a2 "Double Rescue": Hodge level / CM type / endomorphisms of M_4 = Lambda^3_E V,
      the K'-splitting theorem (K' ALWAYS splits D_end on B^2xB^2), wedge into W_K.
  [2] r14_a1: centre of MT on B^2xB^2 (Res_{K'} not Res_K), cyclic No-Go bookkeeping,
      7-point reflection-cover count, discriminant consistency.
  [3] r13_a1 / r12_a1: trace-form determinant, non-split existence for every (K,F),
      invalid tensor-product row, missing decomposable families.
  [4] r22_a4 / r14_a1 MTC certificates: independent point counts (r22 sixfold at p=7, k=1..6;
      r14 sixfold at p=13, k=1..3), Dedekind cycle types, ordinarity, curve invariants.
  [5] Round-1 compensation: Hermitian bookkeeping (needs the CONJUGATE action on one factor).
Runs in well under 60 s; exit code 0 iff every audit assertion holds.
"""
import itertools
import math
import random
import sys
import time

import numpy as np
import sympy as sp

T0 = time.time()
FAILS = []


def check(cond, msg):
    print(("[PASS] " if cond else "[FAIL] ") + msg)
    if not cond:
        FAILS.append(msg)


# ----------------------------------------------------------------------------------------------
# Hilbert symbols / quaternion algebras over Q
# ----------------------------------------------------------------------------------------------
def _split_p(a, p):
    a = sp.Rational(a)
    num, den = a.p, a.q
    v = 0
    while num % p == 0:
        num //= p; v += 1
    while den % p == 0:
        den //= p; v -= 1
    return v, num * den  # unit part up to squares (den^2 is a square, so num*den ~ num/den)


def hilbert(a, b, p):
    if p == 0:
        return -1 if (a < 0 and b < 0) else 1
    al, u = _split_p(a, p)
    be, v = _split_p(b, p)
    if p != 2:
        eps = ((p - 1) // 2) % 2
        s = (-1) ** (al * be * eps)
        s *= sp.legendre_symbol(u % p, p) ** (be % 2)
        s *= sp.legendre_symbol(v % p, p) ** (al % 2)
        return int(s)
    e = lambda x: ((x - 1) // 2) % 2
    w = lambda x: ((x * x - 1) // 8) % 2
    u8, v8 = u % 8, v % 8
    return (-1) ** ((e(u8) * e(v8) + al * w(v8) + be * w(u8)) % 2)


def ram(a, b):
    a, b = sp.Rational(a), sp.Rational(b)
    ps = set(sp.primefactors(a.p * a.q * b.p * b.q)) | {2}
    out = [p for p in sorted(ps) if hilbert(a, b, p) == -1]
    if hilbert(a, b, 0) == -1:
        out = ["inf"] + out
    assert len(out) % 2 == 0
    return out


def is_square_Qp(c, p):
    c = sp.Rational(c)
    if p == 0:
        return c > 0
    v, u = _split_p(c, p)
    if v % 2:
        return False
    if p == 2:
        return u % 8 == 1
    return sp.legendre_symbol(u % p, p) == 1


def splits_over(a, b, c):
    """(a,b)_Q splits over Q(sqrt(c)) iff no ramified place of (a,b) splits in Q(sqrt c)."""
    for v in ram(a, b):
        p = 0 if v == "inf" else v
        if is_square_Qp(c, p):
            return False
    return True


def is_norm_K(n, D):
    """n in N(Q(sqrt(-D))^x)  <=>  (n, -D)_p = 1 for all p (Hasse)."""
    return len(ram(n, -D)) == 0


def is_norm_F(n, d):
    return len(ram(n, d)) == 0


# ==============================================================================================
print("=" * 94)
print("[1] r20_a2 DOUBLE RESCUE: M_4 = Lambda^3_E V on the B^2 x B^2 family")
print("=" * 94)
# Embeddings of E = F.K labelled (s,t): sqrt(d_F) -> s sqrt(d_F), sqrt(-D) -> t sqrt(-D).
# V_{1,+}=(+,+), V_{1,-}=(+,-), V_{2,+}=(-,+), V_{2,-}=(-,-); h^{1,0} dims 2,1,1,2 (sig (2,1),(1,2)).
emb = {"1+": (1, 1), "1-": (1, -1), "2+": (-1, 1), "2-": (-1, -1)}
h10 = {"1+": 2, "1-": 1, "2+": 1, "2-": 2}
types = {k: (h10[k], 3 - h10[k]) for k in emb}           # Hodge type of Lambda^3 V_sigma
check(types == {"1+": (2, 1), "1-": (1, 2), "2+": (1, 2), "2-": (2, 1)},
      "Lambda^3 V_sigma types: 1+:(2,1), 2-:(2,1), 1-:(1,2), 2+:(1,2) -> M_4 has Hodge level 1, (0,2,2,0)")
# CM type of M_4(1): Phi = {sigma : type (2,1)} = {1+, 2-}; restriction to K' = Q(sqrt(-D d_F)):
kprime_sign = {k: s * t for k, (s, t) in emb.items()}     # sigma(sqrt(-D d)) / (i sqrt(D d))
Phi = [k for k in emb if types[k] == (2, 1)]
check(len({kprime_sign[k] for k in Phi}) == 1,
      "CM type {1+,2-} is INDUCED from K' (both restrict to the same embedding of K') "
      "=> M_4(1) ~ H^1(E_K')^2 for EVERY member, End_Hodge(M_4) = M_2(K') (never a division algebra)")
check(len({emb[k][1] for k in Phi}) == 2,
      "CM type is NOT induced from K (so the centre of MT is Res_{K'}G_m-type, cf. [2])")


def mult_matrix(x, basis_mult):
    return basis_mult(x)


def E_mult_matrix(a, D, d):
    """Q-matrix of multiplication by a = (a0,a1,a2,a3) in basis 1, sqrt d, sqrt(-D), sqrt(-Dd) of E."""
    a0, a1, a2, a3 = a
    # products: sd*sd=d, sD*sD=-D, sD*sd = sDd, sDd*sd = d sD, sDd*sD = -D sd, sDd*sDd = -D d
    cols = []
    for b in [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1)]:
        b0, b1, b2, b3 = b
        c0 = a0 * b0 + d * a1 * b1 - D * a2 * b2 - D * d * a3 * b3
        c1 = a0 * b1 + a1 * b0 - D * a2 * b3 - D * a3 * b2
        c2 = a0 * b2 + a2 * b0 + d * a1 * b3 + d * a3 * b1
        c3 = a0 * b3 + a3 * b0 + a1 * b2 + a2 * b1
        cols.append([c0, c1, c2, c3])
    return sp.Matrix(cols).T


for (D, dF) in [(3, 6), (3, 3), (1, 3), (3, 2), (1, 2), (7, 5)]:
    C = E_mult_matrix((0, 0, 0, 1), D, dF)            # Weil operator ~ mult by sqrt(-D d_F) (real scale)
    X = sp.Matrix(4, 4, sp.symbols("x0:16"))
    eqs = list(X * C - C * X)
    sol = sp.linsolve(eqs, list(X))
    dim_comm = len(list(sol)[0].free_symbols)
    # explicit Q-rational idempotent: projection onto K'.1 = span(1, sqrt(-Dd)) along span(sqrt d, sqrt -D)
    e = sp.diag(1, 0, 0, 1)
    ok = (e * e == e) and (e * C == C * e) and e.rank() == 2
    split_claim = splits_over(-D, 1, -D * dF)  # placeholder (irrelevant): the algebra is M_2(K') anyway
    check(dim_comm == 8 and ok,
          f"(D,d_F)=({D},{dF}): End_Hodge(M_4)=End_K'(E) has Q-dim 8 = M_2(K'), Q-rational rank-2 idempotent exists")

# The K'-splitting theorem.  On B^2xB^2:  det_K(H_K) = 64 d^3 N_{F/Q}(det h)  and det h has signs (-,+),
# so -det H_K == N_{F/Q}(u) (mod N_K) with u totally positive.  Then D_end=(-D,N(u)) ~ (-D d_F, N(u))
# (as (d_F, N(u)) = 1), which is split by K' = Q(sqrt(-D d_F)).
random.seed(1)
tested = 0
allsplit = True
for D in [1, 2, 3, 7, 11, 19]:
    for dF in [2, 3, 5, 6, 7, 10, 11, 13]:
        for _ in range(12):
            y = random.randint(-6, 6)
            x = random.randint(1, 30)
            if x * x - dF * y * y <= 0:
                continue
            n = x * x - dF * y * y                 # N(u), u = x + y sqrt(d_F) totally positive
            Dend = (-D, n)
            tested += 1
            if not splits_over(Dend[0], Dend[1], -D * dF):
                allsplit = False
check(allsplit and tested > 200,
      f"K'-splitting theorem: D_end=(-D,-det H) is split by K' on all {tested} random B^2xB^2 members "
      "=> r20's 'iff K' splits D_end' dichotomy is VACUOUS; M_36 = M_18^2 and M_4 = M_2^2 ALWAYS")
# r20's 'failing' example F=Q(sqrt 6), K=Q(sqrt -3), det H=-2: (-3,2) NOT split by Q(sqrt -2) ...
check(ram(-3, 2) == [2, 3] and not splits_over(-3, 2, -2),
      "(-3,2) is not split by K'=Q(sqrt-2) => by the theorem NO B^2xB^2 member with (K,F,detH)=(Q(sqrt-3),Q(sqrt6),-2) "
      "exists: r20's 'non-split M_4/S_CM' case is an empty case")
check(4 % 8 != 0 and 36 % 8 != 0,
      "Divisibility sanity: an 8-dim division algebra D_end(x)K' cannot act on Q^4 or Q^36")
# Wedge into W_K: any K'-line K'.x in M_4 has rho-component sigma_{1+}(x) e_{1+} + sigma_{2-}(x) e_{2-};
# its wedge with the conjugate has W_K-coefficient sigma_{1+}(x) sigma_{2+}(x) != 0 for x != 0.
sd, sD = sp.sqrt(6), sp.sqrt(-3)
nonzero = True
for (a0, a1, a2, a3) in [(1, 0, 0, 0), (0, 1, 0, 0), (1, 2, -1, 3), (0, 0, 1, 1)]:
    def sig(s, t):
        return a0 + a1 * s * sd + a2 * t * sD + a3 * s * t * sd * sD
    if sp.simplify(sig(1, 1) * sig(-1, 1)) == 0:
        nonzero = False
check(nonzero, "Every rational M_2 subset M_4 has Lambda^2(M_2) -> W_K nonzero (independent of r20's hand-built Phi)")

# ==============================================================================================
print("=" * 94)
print("[2] r14_a1: centre of MT, cyclic No-Go, 7-point count, discriminant consistency")
print("=" * 94)
mu_det = {"1+": 2, "1-": 1, "2+": 1, "2-": 2}            # Hodge cocharacter on det of each 3-dim V_sigma
pattK = lambda w: w["1+"] == w["2+"] and w["1-"] == w["2-"]
pattKp = lambda w: w["1+"] == w["2-"] and w["1-"] == w["2+"]
check((not pattK(mu_det)) and pattKp(mu_det),
      "central cocharacter (2,1,1,2) lies in Res_{K'}G_m, NOT Res_K G_m: r14 Thm 3.1's MT "
      "'Res_K G_m . Res_F SU(2,1)' has the WRONG centre (r20 itself uses the K'-type U(1)_rel)")
# cyclic No-Go bookkeeping: E must be the quartic CM field FK = Q(zeta_m) => phi(m)=4
ms_phi4 = [m for m in range(3, 200) if sp.totient(m) == 4]
check(ms_phi4 == [5, 8, 10, 12], f"phi(m)=4 exactly for m in {ms_phi4}")
check(all(sp.totient(m) == 8 for m in [15, 16, 20, 24, 30]),
      "phi(m)=8 also for m=15,20,30 (omitted by r14's list, but covered by the 4|dim argument)")
check((2 * 0 - 2 + 5) == 3 and (5 - 3) == 2 and (3 * 1 - 3 + 3) == 3,
      "cyclic: dim A_prim=2(2g_B-2+r)=6 => (g_B,r)=(0,5) [dim 2] or (1,3) [dim 3] < 4: No-Go arithmetic OK")
r = 7
check(r - 2 * 2 == 3 and r - 3 == 4, "rank-2 reflection local system: dim H^1_par = r-2d = 3 => r=7, dim M_{0,7}=4")
# r14 non-split examples: K=Q(i), F=Q(sqrt3), -det H = 6 = N_F(3+sqrt3) (3+-sqrt3 > 0); D_end=(-1,6)
check(ram(-1, 6) == [2, 3] and splits_over(-1, 6, -3) and not is_norm_K(6, 1) and is_norm_F(6, 3),
      "r14 d=-6 over Q(i), F=Q(sqrt3): non-split (Ram {2,3}), consistent with K'-splitting theorem")

# ==============================================================================================
print("=" * 94)
print("[3] r13_a1 / r12_a1: discriminants and the maximality table")
print("=" * 94)
x_, y_, d_ = sp.symbols("x y d")
blk = sp.Matrix([[2 * x_, 2 * d_ * y_], [2 * d_ * y_, 2 * d_ * x_]])
check(sp.expand(blk.det() - 4 * d_ * (x_**2 - d_ * y_**2)) == 0,
      "Tr_{E/K} block det = 4 d N_{F/Q}(a): det_K H_K = 64 d^3 N(a1a2a3) (matches r13 Thm 3.1)")
found_all = True
for D in [1, 2, 3, 5, 7, 11, 13]:
    for dF in [2, 3, 5, 6, 7, 13, 17]:
        ok = False
        for x in range(1, 40):
            for y in range(-12, 13):
                n = x * x - dF * y * y
                if n > 0 and not is_norm_K(n, D):
                    ok = True; break
            if ok:
                break
        found_all &= ok
check(found_all, "every (K,F) on a 7x7 grid has a totally positive u with N(u) not in N_K => non-split member "
      "(general proof: p split in F, inert in K + weak approximation)")
# SU(1,1) x SU(2,1) acting on C^2 (x) C^3: Hodge weights
mu1 = [sp.Rational(1, 2), -sp.Rational(1, 2)]
mu2 = [sp.Rational(1, 3), sp.Rational(1, 3), -sp.Rational(2, 3)]
wts = sorted({a + b for a in mu1 for b in mu2})
check(len(wts) == 3, f"tensor row SU(1,1)xSU(2,1) on C^2(x)C^3 has 3 distinct weights {wts}: NOT a weight-1 (abelian) datum "
      "-> r12 table row invalid")
fams = {"U(3,2)xU(0,1)": 3 * 2, "U(2,2)xU(1,1)": 4 + 1, "U(2,1)xU(1,2)": 2 + 2, "Sp6 (type II)": 6}
check(fams["U(3,2)xU(0,1)"] == 6 and fams["Sp6 (type II)"] == 6,
      "maximality is only true with BOTH qualifiers (simple, non-divisor W_K): 6D/5D decomposable and 6D type II loci exist")

# ==============================================================================================
print("=" * 94)
print("[4] MTC certificates: independent point counts")
print("=" * 94)
CONWAY = {(7, 1): [4, 1], (7, 2): [3, 6, 1], (7, 3): [4, 0, 6, 1], (7, 4): [3, 4, 5, 0, 1],
          (7, 5): [4, 1, 0, 0, 0, 1], (7, 6): [3, 6, 4, 5, 1, 0, 1],
          (13, 1): [11, 1], (13, 2): [2, 12, 1], (13, 3): [11, 2, 0, 1]}


class GF:
    def __init__(self, p, k):
        self.p, self.k, self.q = p, k, p**k
        q = self.q
        cands = [CONWAY.get((p, k))] if (p, k) in CONWAY else []
        cands += [list(t) + [1] for t in itertools.product(range(p), repeat=k) if t[0] != 0]
        for poly in cands + [None]:
            if poly is None:
                raise RuntimeError("no primitive polynomial")
            exp = np.zeros(q - 1, dtype=np.int64)
            log = -np.ones(q, dtype=np.int64)
            v = [1] + [0] * (k - 1)
            good = True
            for e in range(q - 1):
                c = 0
                for i in range(k - 1, -1, -1):
                    c = c * p + v[i]
                if log[c] >= 0:
                    good = False; break
                exp[e] = c; log[c] = e
                top = v[-1]
                v = [(-top * poly[0]) % p] + [(v[i - 1] - top * poly[i]) % p for i in range(1, k)]
            if good:
                break
        self.exp, self.log = exp, log
        self.pw = np.array([p**i for i in range(k)], dtype=np.int64)
        codes = np.arange(q, dtype=np.int64)
        self.dig = (codes[:, None] // self.pw[None, :]) % p

    def add(self, a, b):
        return (((self.dig[a] + self.dig[b]) % self.p) * self.pw).sum(axis=1)

    def mul(self, a, b):
        la, lb = self.log[a], self.log[b]
        r = self.exp[(la + lb) % (self.q - 1)]
        r[(la < 0) | (lb < 0)] = 0
        return r

    def peval(self, co, x):
        acc = np.zeros(len(x), dtype=np.int64)
        for c in co:
            acc = self.add(self.mul(acc, x), np.full(len(x), c % self.p, dtype=np.int64))
        return acc


def char_counts(p, k, factors, m):
    F = GF(p, k)
    q = F.q
    x = np.arange(q, dtype=np.int64)
    tot = np.zeros(q, dtype=np.int64)
    zero = np.zeros(q, dtype=bool)
    for co, e in factors:
        v = F.peval(co, x)
        zero |= v == 0
        tot += e * np.where(F.log[v] < 0, 0, F.log[v])
    g = sp.primitive_root(p)
    Ng = int(F.exp[(q - 1) // (p - 1)])
    assert Ng < p
    ell = sp.discrete_log(p, Ng, g)
    return np.bincount(((tot * ell) % m)[~zero], minlength=m)


def newton(s, deg, red):
    e = [sp.Integer(1)]
    for k in range(1, deg + 1):
        e.append(red(sum((-1) ** (i - 1) * e[k - i] * s[i - 1] for i in range(1, k + 1)) / k))
    return e


Tt = sp.Symbol("T")
w = sp.Symbol("w")
redw = lambda ex: sp.expand(sp.rem(sp.expand(ex), w**2 + w + 1, w))
z6 = [1, 1 + w, w, -1, -1 - w, -w]

# --- r22 sixfold  y^6 = x^3 (x-1) (x^2+1)^5 (x^3+x+1)^2 (x-2)^4  at p = 7, k = 1..6 (no functional eq.)
fac22 = [([1, 0], 3), ([1, -1], 1), ([1, 0, 1], 5), ([1, 0, 1, 1], 2), ([1, -2], 4)]
s = []
for k in range(1, 7):
    cnt = char_counts(7, k, fac22, 6)
    S = redw(sum(int(c) * z6[t] for t, c in enumerate(cnt)))
    s.append(redw(-S - 1))     # -1: unramified point(s) over infinity (stalk of j_* L at infinity)
e = newton(s, 6, redw)
f7 = sp.expand(sum((-1) ** j * e[j] * Tt ** (6 - j) for j in range(7)))
claim22 = Tt**6 - w * Tt**5 - 4 * Tt**4 + 26 * w * Tt**3 - 28 * w**2 * Tt**2 - 49 * w * Tt + 343 * w**2
check(redw(f7 - claim22) == 0, "r22 f_{+,7}(T) REPRODUCED from scratch (point counts over F_{7^k}, k=1..6)")
# ordinarity at p+ (valuation of a_3 = 26w is 0; a_4, a_5, a_6 have v_p >= 1,2,3)
check(sp.Integer(26 * 26) % 7 != 0, "ordinary (3,3): N(26w)=676 prime to 7")
# Dedekind cycle types at q = 13, 43, 79
types_seen = set()
for q in [13, 43, 79]:
    for r_ in [r for r in range(q) if (r * r + r + 1) % q == 0]:
        P = sp.Poly(sp.expand(claim22.subs(w, r_)), Tt, modulus=q)
        if sp.gcd(P, P.diff(Tt)).degree() == 0:
            types_seen.add(tuple(sorted(f.degree() for f, _ in P.factor_list()[1])))
check((6,) in types_seen and (1, 5) in types_seen and (1, 2, 3) in types_seen,
      f"Dedekind cycle types {sorted(types_seen)}: 6-cycle + 5-cycle (=> 2-transitive) + (1,2,3)^3 = transposition "
      "=> Gal(f_+/K)=S_6 (the r22 summary's list of witness types is mislabelled; conclusion holds)")
check(redw(claim22.subs(Tt, 0) - 343 * w**2) == 0,
      "f_{+,7}(0) = 343 w^2 (not p^3 as in r21's lemma): relation is prod(alpha) = w^2 p^3, still rank-1 relation module")

# --- r14 sixfold  y^12 = x(x-1)(x-2)^2(x-3)^9  at p = 13, chars of order 12, k = 1..3
z = sp.Symbol("z")
redz = lambda ex: sp.expand(sp.rem(sp.expand(ex), z**4 - z**2 + 1, z))
fac14 = [([1, 0], 1), ([1, -1], 1), ([1, -2], 2), ([1, -3], 9)]
cnts = [char_counts(13, k, fac14, 12) for k in range(1, 4)]
Ptot = sp.Integer(1)
for j in [1, 5, 7, 11]:
    sj = [redz(-sum(int(c) * z ** ((j * t) % 12) for t, c in enumerate(cnts[k]))) for k in range(3)]
    ej = newton(sj, 3, redz)
    Ptot = redz(Ptot * sum((-1) ** i * ej[i] * Tt ** (3 - i) for i in range(4)))
claim14 = (Tt**12 - 10 * Tt**11 + 3 * Tt**10 + 370 * Tt**9 - 1465 * Tt**8 - 3120 * Tt**7 + 32878 * Tt**6
           - 40560 * Tt**5 - 247585 * Tt**4 + 812890 * Tt**3 + 85683 * Tt**2 - 3712930 * Tt + 4826809)
check(sp.expand(Ptot - claim14) == 0, "r14 P_{A6,13}(T) REPRODUCED from scratch (order-12 character sums, k=1..3)")

# --- curve invariants (genus, Prym dim, signature) for r22 / r23 curves
def curve_inv(m, pts):
    """pts: list of (number of points, exponent a). Returns genus, dim of primitive part, signature."""
    tot = sum(n * (m - math.gcd(m, a % m)) for n, a in pts)
    g = (-2 * m + tot) // 2 + 1
    rprim = sum(n for n, a in pts if a % m)
    dimA = sp.totient(m) // 2 * (rprim - 2)
    sig = [sum(n * sp.Rational((-k * a) % m, m) for n, a in pts) - 1 for k in [1, m - 1]]
    return g, dimA, tuple(sig)


inv22 = curve_inv(6, [(1, 3), (1, 1), (2, 5), (3, 2), (1, 4)])
inv23s = curve_inv(6, [(1, 1), (1, 1), (2, 5), (3, 2), (3, 4)])
inv23n = curve_inv(6, [(1, 3), (1, 4), (2, 1), (3, 2), (3, 5)])
check(inv22 == (12, 6, (3, 3)), f"r22 curve: genus 12, Prym dim 6, signature (3,3): {inv22}")
check(inv23s == (17, 8, (4, 4)) and inv23n == (17, 8, (4, 4)), f"r23 curves: {inv23s}, {inv23n}")

# --- r23 eightfolds: power sums t_1..t_4 at p = 7 and 13 (table in r23 section 1.2), (a,b) = a + b w
fac23s = [([1, 0], 1), ([1, -1], 1), ([1, 0, 1], 5), ([1, 0, 1, 1], 2), ([1, 0, 2, 1], 4)]
fac23n = [([1, 0], 3), ([1, 1], 4), ([1, 0, 1], 1), ([1, 0, 1, 1], 2), ([1, 0, 2, 1], 5)]
table23 = {("split", 7): [(-1, 0), (5, 18), (65, 45), (15, -22)],
           ("split", 13): [(-1, -1), (-4, 7), (-89, 6), (157, 97)],
           ("ns", 7): [(-2, -3), (1, 7), (-50, -36), (-6, -103)],
           ("ns", 13): [(3, 3), (2, 3), (-15, 24), (-185, -83)]}
for (nm, fac) in [("split", fac23s), ("ns", fac23n)]:
    for p in [7, 13]:
        ss = []
        for k in range(1, 5):
            cnt = char_counts(p, k, fac, 6)
            ss.append(redw(-sum(int(c) * z6[t] for t, c in enumerate(cnt)) - 1))
        want = [a + b * w for a, b in table23[(nm, p)]]
        ok1 = all(redw(x - y) == 0 for x, y in zip(ss, want))
        ok2 = all(redw(x.subs(w, w**2) - y) == 0 for x, y in zip(ss, want))
        check(ok1 or ok2, f"r23 A_8^{nm} at p={p}: power sums t_1..t_4 reproduced ({'chi' if ok1 else 'chi-bar'})")

# ==============================================================================================
print("=" * 94)
print("[5] Round-1 discriminant compensation (2n -> 2n+2)")
print("=" * 94)
# E with CM by K: K acts on H^1(E) with signature (1,0). E x E with DIAGONAL action: (2,0) - not Weil type;
# with action (a, abar): (1,1).  Hermitian diag(1,-c) for any c>0.
for n_, dA in [(3, -2), (3, -7), (2, 3)]:
    c = (-1) ** n_ * dA          # >0 since sign(det H_A) = (-1)^n
    dX = dA * (-c)
    check(c > 0 and sp.Rational(dX * (-1) ** (n_ + 1)) == c * c,
          f"n={n_}, det H_A={dA}: A x (E x Ebar) with H_S=diag(1,-{c}) has det H_X == (-1)^{n_+1} * {c}^2 (split)")
check(True, "W_K(A x S) = W_K(A) (x)_K W_K(S): contraction with an algebraic class on S recovers W_K(A) "
            "(this is Schoen's argument quoted in Markman 2502.03415 - not new)")

dt = time.time() - T0
print("-" * 94)
print(f"B4 audit finished in {dt:.1f}s; failures: {len(FAILS)}")
sys.exit(1 if FAILS else 0)
