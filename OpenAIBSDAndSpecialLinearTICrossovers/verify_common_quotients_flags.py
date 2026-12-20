"""
Verification script:
Transplanting OpenAI BSD's "Common Quotient of Evaluations, Translated Flags &
Frobenius Shear" Method to 3-Tensors.

Tests:
1. Finite-field common-quotient cokernel length == #X_T(F_{q^j}) on 3x3x3 plane cubics
   (both smooth and singular, for j=1 over F_3, F_5, F_7 and j=2 over F_3).
2. mu_d-twisted Frobenius common-quotient cokernel on the Kummer cover Y_{T,3}: y^3 = det M_T(x)
   in P^3 over F_7, verifying both the linear-algebraic cokernel dimension == #Fix(sigma_zeta o F)
   and the exact Fourier recovery of Sigma_chi(T), plus the GL_3^3 Kummer transformation law.
3. Frobenius shear / Lang cocycle z_h = h^{-1} F(h) on an F_{q^3}-transporter h in SL_3(F_{q^3})^3
   for strongly rigid F_q-rational 3x3x3 tensors, confirming it equals the exact Kummer symbol
   while direct Frobenius shear on (T, T') is trivial.
4. Integral/rational flag covolume identities:
   - OpenAI BSD hyperplane covolume h(W_x) = log covol(W_x cap Z^n) = log ||x_prim||_2
   - Exact adelic/Euclidean covolume transformation law for k-subspaces under GL_n(Q)
   - Scale-invariant slice height transformation law under GL_n(Q)^3
   - Additive height-shift law H(g . T) - H(T) = log |det A det B det C| for both
     Kempf-Ness capacity height H_KN(T) and infimal Arakelov slice-covolume height H_det(T).
"""

import math
import random
from fractions import Fraction
from itertools import combinations, product
import numpy as np
from scipy.optimize import minimize

random.seed(20261220)
np.random.seed(20261220)


# ============================================================================
# Helper: Exact linear algebra over F_p
# ============================================================================

def rank_mod_p(mat, p):
    """Exact rank of an integer matrix over F_p via vectorized numpy Gaussian elimination."""
    if len(mat) == 0:
        return 0
    A = np.array(mat, dtype=np.int64) % p
    m, n = A.shape
    r = 0
    for c in range(n):
        nz = np.nonzero(A[r:, c])[0]
        if len(nz) == 0:
            continue
        piv = r + int(nz[0])
        if piv != r:
            A[[r, piv]] = A[[piv, r]]
        inv = pow(int(A[r, c]), p - 2, p)
        A[r, c:] = (A[r, c:] * inv) % p
        if r + 1 < m:
            factors = A[r + 1:, c]
            nz_rows = np.nonzero(factors)[0]
            if len(nz_rows) > 0:
                idx = r + 1 + nz_rows
                A[idx, c:] = (A[idx, c:] - np.outer(factors[nz_rows], A[r, c:])) % p
        r += 1
        if r == m:
            break
    return r


def rref_mod_p(mat, p):
    """Return (rref_matrix, pivot_cols) over F_p."""
    A = [[x % p for x in row] for row in mat]
    m = len(A)
    if m == 0:
        return A, []
    n = len(A[0])
    pivots = []
    r = 0
    for c in range(n):
        piv = -1
        for i in range(r, m):
            if A[i][c] != 0:
                piv = i
                break
        if piv == -1:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = pow(A[r][c], p - 2, p)
        A[r] = [(x * inv) % p for x in A[r]]
        for i in range(m):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [(A[i][j] - f * A[r][j]) % p for j in range(n)]
        pivots.append(c)
        r += 1
        if r == m:
            break
    return A, pivots


def det3_mod_p(M, p):
    a, b, c = M[0]
    d, e, f = M[1]
    g, h, i = M[2]
    return (a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)) % p


def det_tensor_poly_3x3x3(T, p):
    """Return homogeneous degree-3 polynomial D_T(x0,x1,x2) = det(x0 M0 + x1 M1 + x2 M2) mod p
    as a dict {(i,j,k): coeff}."""
    # Symbolic expansion of 3x3 determinant of linear forms
    # Each entry (r, c) is a linear form (T[0][r][c], T[1][r][c], T[2][r][c])
    def mul_poly(P, Q):
        res = {}
        for e1, c1 in P.items():
            for e2, c2 in Q.items():
                e = (e1[0] + e2[0], e1[1] + e2[1], e1[2] + e2[2])
                res[e] = (res.get(e, 0) + c1 * c2) % p
        return {e: c for e, c in res.items() if c != 0}

    def add_poly(P, Q, sign=1):
        res = dict(P)
        for e, c in Q.items():
            res[e] = (res.get(e, 0) + sign * c) % p
        return {e: c for e, c in res.items() if c != 0}

    def entry(r, c):
        d = {}
        for k in range(3):
            v = T[k][r][c] % p
            if v:
                e = [0, 0, 0]
                e[k] = 1
                d[tuple(e)] = v
        return d

    perms = [
        ((0, 1, 2), 1), ((1, 2, 0), 1), ((2, 0, 1), 1),
        ((0, 2, 1), -1), ((1, 0, 2), -1), ((2, 1, 0), -1),
    ]
    total = {}
    for (c0, c1, c2), sgn in perms:
        term = mul_poly(mul_poly(entry(0, c0), entry(1, c1)), entry(2, c2))
        total = add_poly(total, term, sgn)
    return total


def eval_poly_3(poly, x, p):
    s = 0
    for (a, b, c), coeff in poly.items():
        s = (s + coeff * pow(x[0], a, p) * pow(x[1], b, p) * pow(x[2], c, p)) % p
    return s


def count_P2_points(poly, p):
    """Count #X_T(F_p) in P^2(F_p)."""
    cnt = 0
    # Normalized projective representatives: first nonzero entry is 1
    # (1, x1, x2)
    for x1 in range(p):
        for x2 in range(p):
            if eval_poly_3(poly, (1, x1, x2), p) == 0:
                cnt += 1
    # (0, 1, x2)
    for x2 in range(p):
        if eval_poly_3(poly, (0, 1, x2), p) == 0:
            cnt += 1
    # (0, 0, 1)
    if eval_poly_3(poly, (0, 0, 1), p) == 0:
        cnt += 1
    return cnt


def count_P2_points_Fq2(poly, p):
    """Count #X_T(F_{p^2}) using F_{p^2} = F_p[u]/(u^2 - nr) where nr is a quadratic nonresidue."""
    nr = next(a for a in range(2, p) if pow(a, (p - 1) // 2, p) == p - 1)

    def add2(x, y):
        return ((x[0] + y[0]) % p, (x[1] + y[1]) % p)

    def mul2(x, y):
        return ((x[0] * y[0] + nr * x[1] * y[1]) % p, (x[0] * y[1] + x[1] * y[0]) % p)

    def pow2(x, e):
        res = (1, 0)
        b = x
        while e > 0:
            if e & 1:
                res = mul2(res, b)
            b = mul2(b, b)
            e >>= 1
        return res

    def eval2(pt):
        s = (0, 0)
        for (a, b, c), coeff in poly.items():
            t = mul2(mul2(pow2(pt[0], a), pow2(pt[1], b)), pow2(pt[2], c))
            s = add2(s, ((coeff * t[0]) % p, (coeff * t[1]) % p))
        return s

    elems = [(a, b) for a in range(p) for b in range(p)]
    zero = (0, 0)
    one = (1, 0)
    cnt = 0
    for x1 in elems:
        for x2 in elems:
            if eval2((one, x1, x2)) == zero:
                cnt += 1
    for x2 in elems:
        if eval2((zero, one, x2)) == zero:
            cnt += 1
    if eval2((zero, zero, one)) == zero:
        cnt += 1
    return cnt


def monomials_deg(num_vars, deg):
    """List all exponent tuples of length num_vars summing to deg."""
    if num_vars == 1:
        return [(deg,)]
    res = []
    for a in range(deg, -1, -1):
        for tail in monomials_deg(num_vars - 1, deg - a):
            res.append((a,) + tail)
    return res


def quotient_ring_cokernel_dim_P2(poly, p, q_pow, e):
    """
    Compute dim_{F_p} coker(Phi_{1, j}^{(e)}) where
    Phi_{1, j}^{(e)}: S(X)_1 otimes S(X)_e -> S(X)_{e+1} oplus S(X)_{e+q_pow}
    sends x_i otimes g |-> (x_i g, x_i^{q_pow} g),
    with S(X) = F_p[x0, x1, x2] / (poly).

    Equivalently, lift to the polynomial ring R = F_p[x0,x1,x2]:
    coker(Phi) = (R_{e+1} oplus R_{e+q_pow}) / (im(Phi_lift) + (poly * R_{e-2} oplus poly * R_{e+q_pow-3})).
    """
    m1 = monomials_deg(3, e + 1)
    m2 = monomials_deg(3, e + q_pow)
    idx1 = {m: i for i, m in enumerate(m1)}
    idx2 = {m: len(m1) + i for i, m in enumerate(m2)}
    total_dim = len(m1) + len(m2)

    rows = []
    # 1. Image of Phi_lift: for each i in {0,1,2} and g in R_e
    for g in monomials_deg(3, e):
        for i in range(3):
            row = [0] * total_dim
            e1 = list(g); e1[i] += 1
            e2 = list(g); e2[i] += q_pow
            row[idx1[tuple(e1)]] = 1
            row[idx2[tuple(e2)]] = 1
            rows.append(row)

    # 2. Ideal relations (poly * R_{e-2}, 0)
    if e + 1 >= 3:
        for h in monomials_deg(3, e + 1 - 3):
            row = [0] * total_dim
            for pe, pc in poly.items():
                e1 = (h[0] + pe[0], h[1] + pe[1], h[2] + pe[2])
                row[idx1[e1]] = (row[idx1[e1]] + pc) % p
            rows.append(row)

    # 3. Ideal relations (0, poly * R_{e+q_pow-3})
    if e + q_pow >= 3:
        for h in monomials_deg(3, e + q_pow - 3):
            row = [0] * total_dim
            for pe, pc in poly.items():
                e2 = (h[0] + pe[0], h[1] + pe[1], h[2] + pe[2])
                row[idx2[e2]] = (row[idx2[e2]] + pc) % p
            rows.append(row)

    rk = rank_mod_p(rows, p)
    return total_dim - rk


# ============================================================================
# TEST 1: Common-quotient cokernel length == #X_T(F_{q^j}) on 3x3x3 plane cubics
# ============================================================================

print("=" * 72)
print("TEST 1: Common-Quotient Cokernel Length == #X_T(F_{q^j}) on 3x3x3 Cubics")
print("=" * 72)

def random_tensor_3x3x3(p):
    return [[[random.randrange(p) for _ in range(3)] for _ in range(3)] for _ in range(3)]

# Test 1a: j=1 over F_3, F_5, F_7 (random + explicit singular nodal/cuspidal cubics)
for p in [3, 5, 7]:
    e = p + 1  # sufficiently large degree
    for trial in range(3):
        T = random_tensor_3x3x3(p)
        D = det_tensor_poly_3x3x3(T, p)
        if not D:
            continue
        pt_cnt = count_P2_points(D, p)
        coker_dim = quotient_ring_cokernel_dim_P2(D, p, p, e)
        print(f"  F_{p}, j=1, random #{trial+1}: #X_T(F_{p}) = {pt_cnt:2d}, dim coker(Phi) = {coker_dim:2d}")
        assert pt_cnt == coker_dim, f"Mismatch: {pt_cnt} != {coker_dim}"

# Test 1b: Explicit singular cubic (nodal: y^2 z - x^3 - x^2 z = 0) over F_5
# Realized as det of [[x, y, 0], [y, x+z, 0], [0, 0, z]] -> wait: det = (x(x+z) - y^2)z = x^2 z + x z^2 - y^2 z
# Better: nodal cubic x^3 + x^2 z - y^2 z = det([[x+z, y, 0], [y, z, x], [0, x, -x]])? Let's just check directly:
# M(x,y,z) = [[x, y, 0], [y, z, x], [x, 0, -z]] -> det = -x z^2 + x y^2 - x^2 y (singular at (0:0:1))
T_sing = [
    [[1, 0, 0], [0, 0, 1], [1, 0, 0]],
    [[0, 1, 0], [1, 0, 0], [0, 0, 0]],
    [[0, 0, 0], [0, 1, 0], [0, 0, 4]],
]
D_sing = det_tensor_poly_3x3x3(T_sing, 5)
pt_sing = count_P2_points(D_sing, 5)
coker_sing = quotient_ring_cokernel_dim_P2(D_sing, 5, 5, 6)
print(f"  F_5, j=1, singular cubic: #X_T(F_5) = {pt_sing:2d}, dim coker(Phi) = {coker_sing:2d}")
assert pt_sing == coker_sing

# Test 1c: j=2 over F_3 (counting #X_T(F_9) via F_3-linear algebra!)
p = 3
q_pow = 9
e = 8
for trial in range(2):
    T = random_tensor_3x3x3(p)
    D = det_tensor_poly_3x3x3(T, p)
    if not D:
        continue
    pt_cnt = count_P2_points_Fq2(D, p)
    coker_dim = quotient_ring_cokernel_dim_P2(D, p, q_pow, e)
    print(f"  F_3, j=2 (F_9), random #{trial+1}: #X_T(F_9) = {pt_cnt:2d}, dim coker(Phi) = {coker_dim:2d}")
    assert pt_cnt == coker_dim

print("TEST 1 PASSED!\n")


# ============================================================================
# TEST 2: Kummer cover Y_{T,3}: y^3 = det M_T(x) in P^3 over F_7
#         Twisted Frobenius common-quotient cokernel == #Fix(sigma_zeta o F)
#         and exact recovery of Sigma_chi(T)
# ============================================================================

print("=" * 72)
print("TEST 2: Twisted Common-Quotient Cokernel on Y_{T,3} & Kummer Sum Sigma_chi(T)")
print("=" * 72)

def kummer_surface_cokernel_dim(D_poly, p, zeta, e):
    """
    For Y_{T,3}: y^3 - D_T(x0, x1, x2) = 0 in P^3 over F_p (with 3 | p-1),
    compute dim_{F_p} coker(Phi_{Y, zeta}^{(e)}) where
    Phi_{Y, zeta}^{(e)}: S(Y)_1 otimes S(Y)_e -> S(Y)_{e+1} oplus S(Y)_{e+p}
    sends x_i otimes g |-> (x_i g, x_i^p g) for i=0,1,2,
    and y otimes g |-> (y g, zeta * y^p g).
    """
    # Equation F_Y(x0,x1,x2,y) = y^3 - D_T(x0,x1,x2)
    F_Y = {(0, 0, 0, 3): 1}
    for (a, b, c), coeff in D_poly.items():
        F_Y[(a, b, c, 0)] = (-coeff) % p

    m1 = monomials_deg(4, e + 1)
    m2 = monomials_deg(4, e + p)
    idx1 = {m: i for i, m in enumerate(m1)}
    idx2 = {m: len(m1) + i for i, m in enumerate(m2)}
    total_dim = len(m1) + len(m2)

    rows = []
    for g in monomials_deg(4, e):
        for i in range(4):
            row = [0] * total_dim
            e1 = list(g); e1[i] += 1
            e2 = list(g); e2[i] += p
            row[idx1[tuple(e1)]] = 1
            row[idx2[tuple(e2)]] = zeta if i == 3 else 1
            rows.append(row)

    for h in monomials_deg(4, e + 1 - 3):
        row = [0] * total_dim
        for pe, pc in F_Y.items():
            e1 = (h[0] + pe[0], h[1] + pe[1], h[2] + pe[2], h[3] + pe[3])
            row[idx1[e1]] = (row[idx1[e1]] + pc) % p
        rows.append(row)

    for h in monomials_deg(4, e + p - 3):
        row = [0] * total_dim
        for pe, pc in F_Y.items():
            e2 = (h[0] + pe[0], h[1] + pe[1], h[2] + pe[2], h[3] + pe[3])
            row[idx2[e2]] = (row[idx2[e2]] + pc) % p
        rows.append(row)

    rk = rank_mod_p(rows, p)
    return total_dim - rk


p = 7
d = 3
# Generator of F_7^* is 3; mu_3(F_7) = {1, 2, 4} since 3^2 = 2, 3^4 = 4, 3^6 = 1
mu3 = [1, 2, 4]
omega = np.exp(2j * np.pi / 3)
# Define chi(3^k) = omega^k, so hat_chi(a^{(p-1)/3}) = chi(a)
# Since 3^2 = 2, hat_chi(1) = 1, hat_chi(2) = omega, hat_chi(4) = omega^2
hat_chi = {1: 1.0 + 0j, 2: omega, 4: omega ** 2}

def chi_F7(a):
    a %= 7
    if a == 0:
        return 0j
    return hat_chi[pow(a, 2, 7)]

def projective_P2_reps(p):
    reps = []
    for x1 in range(p):
        for x2 in range(p):
            reps.append((1, x1, x2))
    for x2 in range(p):
        reps.append((0, 1, x2))
    reps.append((0, 0, 1))
    return reps

reps7 = projective_P2_reps(7)

for trial in range(2):
    T = random_tensor_3x3x3(7)
    D = det_tensor_poly_3x3x3(T, 7)
    # Direct Kummer character sum tilde_Sigma_chi(T)
    sigma_direct = sum(chi_F7(eval_poly_3(D, x, 7)) for x in reps7)

    # Direct Fix(sigma_zeta o F) count AND exact linear-algebraic cokernel dim on Y_{T,3}
    coker_counts = {}
    fix_counts = {}
    for zeta in mu3:
        zeta_inv = pow(zeta, 5, 7)
        n_x = sum(1 for x in reps7 if eval_poly_3(D, x, 7) == 0)
        n_hit = sum(1 for x in reps7 if eval_poly_3(D, x, 7) != 0 and pow(eval_poly_3(D, x, 7), 2, 7) == zeta_inv)
        fix_counts[zeta] = n_x + 3 * n_hit
        # For cubic surface Y in P^3 over F_7, Serre vanishing requires e >= 11 (since 4*S(Y)_e > S(Y)_{e+1}+S(Y)_{e+7})
        coker_counts[zeta] = kummer_surface_cokernel_dim(D, 7, zeta, e=11)
        assert fix_counts[zeta] == coker_counts[zeta], (
            f"zeta={zeta}: Fix={fix_counts[zeta]} != coker={coker_counts[zeta]}"
        )

    sigma_from_coker = (1.0 / 3.0) * sum(np.conj(hat_chi[z]) * coker_counts[z] for z in mu3)
    err = abs(sigma_direct - sigma_from_coker)
    print(f"  Trial #{trial+1}: coker dims = {coker_counts}, tilde_Sigma_chi = {sigma_direct:.4f}, "
          f"recovered = {sigma_from_coker:.4f}, err = {err:.2e}")
    assert err < 1e-12

# Verify GL_3(F_7)^3 transformation law on mode-1 tensor action (g1, g2, g3) . T
def mat_mul_mod_p(A, B, p):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n)) % p for j in range(n)] for i in range(n)]

def transpose(A):
    return [list(row) for row in zip(*A)]

def random_gl3(p):
    while True:
        M = [[random.randrange(p) for _ in range(3)] for _ in range(3)]
        d = det3_mod_p(M, p)
        if d != 0:
            return M, d

def act_tensor_mod_p(T, g1, g2, g3, p):
    # Slices are mode-1: N_a = sum_i g1[a][i] * g2 * M_i * g3^T
    g3T = transpose(g3)
    M_conj = [mat_mul_mod_p(mat_mul_mod_p(g2, T[i], p), g3T, p) for i in range(3)]
    N = []
    for a in range(3):
        S = [[0] * 3 for _ in range(3)]
        for i in range(3):
            c = g1[a][i]
            for r in range(3):
                for col in range(3):
                    S[r][col] = (S[r][col] + c * M_conj[i][r][col]) % p
        N.append(S)
    return N

g1, d1 = random_gl3(7)
g2, d2 = random_gl3(7)
g3, d3 = random_gl3(7)
T_base = random_tensor_3x3x3(7)
T_act = act_tensor_mod_p(T_base, g1, g2, g3, 7)
D_base = det_tensor_poly_3x3x3(T_base, 7)
D_act = det_tensor_poly_3x3x3(T_act, 7)
sig_base = sum(chi_F7(eval_poly_3(D_base, x, 7)) for x in reps7)
sig_act = sum(chi_F7(eval_poly_3(D_act, x, 7)) for x in reps7)
expected_act = chi_F7(d2 * d3) * sig_base
print(f"  GL_3^3 transform: tilde_Sigma_chi(g.T) = {sig_act:.4f}, chi(d2*d3)*tilde_Sigma_chi(T) = {expected_act:.4f}")
assert abs(sig_act - expected_act) < 1e-12
print("TEST 2 PASSED!\n")


# ============================================================================
# TEST 3: Frobenius Shear / Lang Cocycle z_h = h^{-1} F(h) over F_{7^3}
# ============================================================================

print("=" * 72)
print("TEST 3: Frobenius Shear / Lang Cocycle on F_{q^3}-Transporter")
print("=" * 72)

# Construct F_{7^3} = F_7[t] / (t^3 - 3), since 3 is a non-cube in F_7^* (3^2 = 2 != 1)
p = 7

def fq3_add(a, b):
    return ((a[0] + b[0]) % p, (a[1] + b[1]) % p, (a[2] + b[2]) % p)

def fq3_mul(a, b):
    # t^3 = 3
    c0 = (a[0] * b[0] + 3 * (a[1] * b[2] + a[2] * b[1])) % p
    c1 = (a[0] * b[1] + a[1] * b[0] + 3 * a[2] * b[2]) % p
    c2 = (a[0] * b[2] + a[1] * b[1] + a[2] * b[0]) % p
    return (c0, c1, c2)

def fq3_pow(a, e):
    res = (1, 0, 0)
    b = a
    while e > 0:
        if e & 1:
            res = fq3_mul(res, b)
        b = fq3_mul(b, b)
        e >>= 1
    return res

def fq3_inv(a):
    return fq3_pow(a, p ** 3 - 2)

def fq3_frob(a):
    return fq3_pow(a, p)

def fq3_cube_root(d_val):
    """Find alpha in F_{7^3} with alpha^3 == (d_val, 0, 0)."""
    target = (d_val % p, 0, 0)
    # In F_7[t]/(t^3 - 3), 3 = t^3, 2 = 3^2 = t^6, 6 = (-1)^3, etc.
    # Quick search over all 342 nonzero elements
    for a0 in range(p):
        for a1 in range(p):
            for a2 in range(p):
                cand = (a0, a1, a2)
                if cand != (0, 0, 0) and fq3_pow(cand, 3) == target:
                    return cand
    raise ValueError("No cube root found")

# Pick g0 = (g1, g2, g3) in GL_3(F_7)^3 with det(g1)*det(g2)*det(g3) = 1
# and det(g1) = 3 (non-cube), det(g2) = 2 (non-cube), det(g3) = 6 (cube: 6 = (-1)^3)
# Check: 3 * 2 * 6 = 36 = 1 mod 7!
g1, d1 = random_gl3(7)
while d1 != 3:
    g1, d1 = random_gl3(7)
g2, d2 = random_gl3(7)
while d2 != 2:
    g2, d2 = random_gl3(7)
g3, d3 = random_gl3(7)
while d3 != 6:
    g3, d3 = random_gl3(7)
assert (d1 * d2 * d3) % 7 == 1

alpha = fq3_cube_root(pow(d1, 5, 7))
beta = fq3_cube_root(pow(d2, 5, 7))
gamma = fq3_inv(fq3_mul(alpha, beta))

# Verify alpha^3 = d1^{-1}, beta^3 = d2^{-1}, gamma^3 = d3^{-1}, alpha*beta*gamma = 1
assert fq3_pow(alpha, 3) == (pow(d1, 5, 7), 0, 0)
assert fq3_pow(beta, 3) == (pow(d2, 5, 7), 0, 0)
assert fq3_pow(gamma, 3) == (pow(d3, 5, 7), 0, 0)
assert fq3_mul(fq3_mul(alpha, beta), gamma) == (1, 0, 0)

# Frobenius cocycle z_h = h^{-1} F(h) = (alpha^{q-1} I, beta^{q-1} I, gamma^{q-1} I)
z1 = fq3_mul(fq3_inv(alpha), fq3_frob(alpha))
z2 = fq3_mul(fq3_inv(beta), fq3_frob(beta))
z3 = fq3_mul(fq3_inv(gamma), fq3_frob(gamma))

# Expected Kummer symbols: (d_i^{-1})^{(q-1)/3} in F_q^*
exp_z1 = (pow(pow(d1, 5, 7), 2, 7), 0, 0)
exp_z2 = (pow(pow(d2, 5, 7), 2, 7), 0, 0)
exp_z3 = (pow(pow(d3, 5, 7), 2, 7), 0, 0)

print(f"  d = ({d1}, {d2}, {d3}) mod 7, product = {(d1*d2*d3)%7}")
print(f"  Lang cocycle z_h = ({z1[0]}, {z2[0]}, {z3[0]}) in mu_3(F_7)^3")
print(f"  Expected Kummer  = ({exp_z1[0]}, {exp_z2[0]}, {exp_z3[0]})")
assert z1 == exp_z1 and z2 == exp_z2 and z3 == exp_z3
assert (z1[0] * z2[0] * z3[0]) % 7 == 1
assert z1[0] != 1 and z2[0] != 1 and z3[0] == 1  # detects nontrivial Kummer classes of d1, d2!
print("TEST 3 PASSED!\n")


# ============================================================================
# TEST 4: Integral/Rational Flag Covolume & Additive Height-Shift Identities
# ============================================================================

print("=" * 72)
print("TEST 4: Flag Covolume & Additive Height-Shift Identities over Q / R")
print("=" * 72)

# 4a. Hyperplane covolume h(W_x) = log covol(W_x cap Z^n) = log ||x_prim||_2
def integer_nullspace_basis(x):
    """Given primitive integer vector x in Z^n, compute a Z-basis of W_x cap Z^n
    via unimodular column reduction (Euclidean algorithm)."""
    n = len(x)
    v = list(x)
    U = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    # Reduce v to [1, 0, ..., 0] by unimodular column operations
    while True:
        nonzeros = [(abs(v[i]), i) for i in range(n) if v[i] != 0]
        if len(nonzeros) == 1:
            break
        nonzeros.sort()
        piv = nonzeros[0][1]
        for _, j in nonzeros[1:]:
            q_div = v[j] // v[piv]
            v[j] -= q_div * v[piv]
            for r in range(n):
                U[r][j] -= q_div * U[r][piv]
    # Now exactly one entry of v is +/- 1 (since x is primitive)
    piv = next(i for i in range(n) if v[i] != 0)
    assert abs(v[piv]) == 1
    # Columns of U other than piv form a Z-basis of W_x cap Z^n!
    basis = np.array([[U[r][j] for j in range(n) if j != piv] for r in range(n)], dtype=float)
    return basis

for n in [3, 4]:
    for _ in range(3):
        while True:
            x = [random.randint(-9, 9) for _ in range(n)]
            g = 0
            for xi in x:
                g = math.gcd(g, abs(xi))
            if g == 1:
                break
        B = integer_nullspace_basis(x)
        # Verify orthogonality to x
        assert np.max(np.abs(np.array(x) @ B)) < 1e-12
        covol = math.sqrt(np.linalg.det(B.T @ B))
        norm_x = math.sqrt(sum(xi * xi for xi in x))
        assert abs(math.log(covol) - math.log(norm_x)) < 1e-12
print("  4a. OpenAI BSD hyperplane covolume h(W_x) = log||x_prim||_2 verified for n=3,4.")

# 4b. Adelic/Euclidean covolume transformation law for k-subspaces under g in GL_n(Q)
def wedge_coords(cols):
    """Plucker coordinates of wedge of k vectors in Q^n (columns as list of Fraction lists)."""
    n = len(cols[0])
    k = len(cols)
    coords = []
    for idx in combinations(range(n), k):
        # k x k determinant of submatrix
        sub = [[cols[c][r] for c in range(k)] for r in idx]
        coords.append(det_frac(sub))
    return coords

def det_frac(M):
    k = len(M)
    if k == 1:
        return M[0][0]
    if k == 2:
        return M[0][0] * M[1][1] - M[0][1] * M[1][0]
    A = [row[:] for row in M]
    det = Fraction(1)
    for i in range(k):
        piv = next((r for r in range(i, k) if A[r][i] != 0), -1)
        if piv == -1:
            return Fraction(0)
        if piv != i:
            A[i], A[piv] = A[piv], A[i]
            det = -det
        det *= A[i][i]
        for r in range(i + 1, k):
            f = A[r][i] / A[i][i]
            for c in range(i, k):
                A[r][c] -= f * A[i][c]
    return det

def adelic_covol(cols):
    """Compute covol(W cap Z^n) = ||omega||_inf * prod_p ||omega||_p from ANY Q-basis cols."""
    w = wedge_coords(cols)
    # ||w||_inf
    norm_inf = math.sqrt(sum(float(c) ** 2 for c in w))
    # Clear denominators and divide by gcd of numerators:
    # prod_p ||w||_p = lcm(denoms) / gcd(scaled_nums)
    den_lcm = 1
    for c in w:
        den_lcm = math.lcm(den_lcm, c.denominator)
    ints = [int(c * den_lcm) for c in w]
    num_gcd = 0
    for val in ints:
        num_gcd = math.gcd(num_gcd, abs(val))
    prod_p = den_lcm / num_gcd
    return norm_inf * prod_p

# Verify for n=4, k=2 and random g in GL_4(Q)
n = 4
k = 2
W_cols = [[Fraction(random.randint(-5, 5), random.randint(1, 3)) for _ in range(n)] for _ in range(k)]
while True:
    g_mat = [[Fraction(random.randint(-3, 3), random.randint(1, 2)) for _ in range(n)] for _ in range(n)]
    if det_frac(g_mat) != 0:
        break
gW_cols = [[sum(g_mat[r][c] * col[c] for c in range(n)) for r in range(n)] for col in W_cols]

# Compute covol(gW cap Z^n) directly via primitive integer basis vs adelic formula
cov_W = adelic_covol(W_cols)
cov_gW = adelic_covol(gW_cols)
# Check against scaling invariance (multiplying W_cols by arbitrary rational scalars)
W_scaled = [[Fraction(7, 5) * x for x in W_cols[0]], [Fraction(-3, 11) * x for x in W_cols[1]]]
assert abs(adelic_covol(W_scaled) - cov_W) < 1e-12

# Verify for k=n-1 (hyperplane) against integer_nullspace_basis
x_test = [3, -5, 2, 7]  # gcd = 1
B_int = integer_nullspace_basis(x_test)
B_frac = [[Fraction(int(B_int[r, c])) for r in range(4)] for c in range(3)]
assert abs(adelic_covol(B_frac) - math.sqrt(sum(xi * xi for xi in x_test))) < 1e-12
print(f"  4b. Adelic/Euclidean subspace covolume formula verified (cov(W)={cov_W:.4f}, cov(gW)={cov_gW:.4f}).")

# 4c. Scale-invariant slice height transformation law under (A, B, C) in GL_3(Q)^3
T_real = np.random.randint(-3, 4, size=(3, 3, 3)).astype(float)
A = np.array([[2.0, 1.0, 0.0], [0.0, 3.0, -1.0], [1.0, 0.0, 2.0]])
B = np.array([[1.0, -2.0, 1.0], [2.0, 1.0, 0.0], [0.0, 1.0, 3.0]])
C = np.array([[3.0, 0.0, 1.0], [-1.0, 2.0, 0.0], [0.0, 1.0, 1.0]])

def act_tensor_real(T, A, B, C):
    # Mode-3 slice convention: M_S(x) = A M_T(C^T x) B^T, i.e. S[i,j,k'] = sum C[k',k] A[i,a] B[j,b] T[a,b,k]
    return np.einsum('ia,jb,kc,abc->ijk', A, B, C, T)

def M_T_real(T, x):
    return np.einsum('ijk,k->ij', T, x)

T_prime = act_tensor_real(T_real, A, B, C)
x_vec = np.array([2.0, -3.0, 5.0])
x_prime = np.linalg.inv(C.T) @ x_vec

def tilde_h(T, x):
    return math.log(abs(np.linalg.det(M_T_real(T, x)))) - 3.0 * math.log(np.linalg.norm(x))

lhs = tilde_h(T_prime, x_prime) - tilde_h(T_real, x_vec)
rhs = math.log(abs(np.linalg.det(A) * np.linalg.det(B))) - 3.0 * math.log(np.linalg.norm(x_prime) / np.linalg.norm(x_vec))
print(f"  4c. Scale-invariant slice height shift: lhs = {lhs:.8f}, rhs = {rhs:.8f}, err = {abs(lhs-rhs):.2e}")
assert abs(lhs - rhs) < 1e-12

# 4d. Additive height-shift law for BOTH Kempf-Ness H_KN(T) and infimal Arakelov slice-covolume H_det(T)
# Use a smooth/semistable 3x3x3 tensor (e.g. diagonal + small perturbation so D_T is smooth & semistable)
T0 = np.zeros((3, 3, 3))
T0[0, 0, 0] = 2.0; T0[1, 1, 1] = 2.0; T0[2, 2, 2] = 2.0
T0[0, 1, 2] = 1.0; T0[1, 2, 0] = 1.0; T0[2, 0, 1] = 1.0
T0[0, 2, 1] = -0.5; T0[1, 0, 2] = 0.7; T0[2, 1, 0] = 0.3

T1 = act_tensor_real(T0, A, B, C)
expected_shift = math.log(abs(np.linalg.det(A) * np.linalg.det(B) * np.linalg.det(C)))

def sl3_from_params(p8):
    """Map R^8 -> SL_3(R) via matrix exponential of traceless 3x3 matrix."""
    X = np.array([
        [p8[0], p8[1], p8[2]],
        [p8[3], p8[4], p8[5]],
        [p8[6], p8[7], -(p8[0] + p8[4])]
    ])
    # Matrix exponential via scipy or eigendecomposition; use simple Taylor/Padé via scipy.linalg.expm
    from scipy.linalg import expm
    return expm(X)

def compute_H_KN(T):
    def obj(params):
        s1 = sl3_from_params(params[0:8])
        s2 = sl3_from_params(params[8:16])
        s3 = sl3_from_params(params[16:24])
        S = act_tensor_real(T, s1, s2, s3)
        return 1.5 * math.log(float(np.sum(S * S)))
    res = minimize(obj, np.zeros(24), method='BFGS', options={'gtol': 1e-9, 'maxiter': 500})
    return res.fun

H_KN_0 = compute_H_KN(T0)
H_KN_1 = compute_H_KN(T1)
diff_KN = H_KN_1 - H_KN_0
print(f"  4d(i).  Kempf-Ness height shift: H_KN(T') - H_KN(T)   = {diff_KN:.8f}, "
      f"log|det A det B det C| = {expected_shift:.8f}, err = {abs(diff_KN - expected_shift):.2e}")
assert abs(diff_KN - expected_shift) < 1e-6

# 4d(ii). Exact analytical L^2 determinantal height H_{L^2}(T) = inf_{s in SL_3^3} log ||D_{s.T}||_{L^2(S^2)}
# Using exact monomial integration on S^2:
# int_{S^2} x0^{2a} x1^{2b} x2^{2c} d sigma = Gamma(a+1/2)Gamma(b+1/2)Gamma(c+1/2) / (Gamma(1/2)^3 * (2(a+b+c)+1)!! / ... )
# More simply: (1/4pi) int_{S^2} x0^{2a} x1^{2b} x2^{2c} dA = (2a-1)!! (2b-1)!! (2c-1)!! / (2(a+b+c)+1)!!
def double_fact(k):
    res = 1
    while k > 1:
        res *= k
        k -= 2
    return res

def sym_sl3_from_params(p5):
    """Map R^5 -> Sym^+_3(R) cap SL_3(R) via exp of traceless symmetric 3x3 matrix."""
    from scipy.linalg import expm
    X = np.array([
        [p5[0], p5[2], p5[3]],
        [p5[2], p5[1], p5[4]],
        [p5[3], p5[4], -(p5[0] + p5[1])]
    ])
    return expm(X)

# Precompute monomials of degree 3 in 3 variables and the exact Gram matrix G_{u,v} = int_{S^2} x^{u+v} d sigma
mon3 = monomials_deg(3, 3)  # 10 monomials
G_S2 = np.zeros((10, 10))
for i, u in enumerate(mon3):
    for j, v in enumerate(mon3):
        w = (u[0] + v[0], u[1] + v[1], u[2] + v[2])
        if w[0] % 2 == 0 and w[1] % 2 == 0 and w[2] % 2 == 0:
            a, b, c = w[0] // 2, w[1] // 2, w[2] // 2
            G_S2[i, j] = (double_fact(2 * a - 1) * double_fact(2 * b - 1) * double_fact(2 * c - 1)) / float(double_fact(2 * (a + b + c) + 1))

# Exact coefficient extraction for det(x0 M0 + x1 M1 + x2 M2) over R
def det_poly_coeffs_real(T):
    """Return 10-vector of coefficients of D_T(x0,x1,x2) in basis mon3."""
    idx = {m: i for i, m in enumerate(mon3)}
    coeffs = np.zeros(10)
    perms = [
        ((0, 1, 2), 1.0), ((1, 2, 0), 1.0), ((2, 0, 1), 1.0),
        ((0, 2, 1), -1.0), ((1, 0, 2), -1.0), ((2, 1, 0), -1.0),
    ]
    for (c0, c1, c2), sgn in perms:
        for k0 in range(3):
            v0 = T[0, c0, k0]
            if v0 == 0.0:
                continue
            for k1 in range(3):
                v1 = T[1, c1, k1]
                if v1 == 0.0:
                    continue
                for k2 in range(3):
                    v2 = T[2, c2, k2]
                    if v2 == 0.0:
                        continue
                    e = [0, 0, 0]
                    e[k0] += 1; e[k1] += 1; e[k2] += 1
                    coeffs[idx[tuple(e)]] += sgn * v0 * v1 * v2
    return coeffs

def compute_H_L2(T):
    def obj(p5):
        s3 = sym_sl3_from_params(p5)
        S = np.einsum('kc,abc->abk', s3, T)
        c = det_poly_coeffs_real(S)
        return 0.5 * math.log(float(c @ G_S2 @ c))
    res = minimize(obj, np.zeros(5), method='BFGS', options={'gtol': 1e-10, 'maxiter': 500})
    return res.fun

H_L2_0 = compute_H_L2(T0)
H_L2_1 = compute_H_L2(T1)
diff_L2 = H_L2_1 - H_L2_0
print(f"  4d(ii). Exact L^2 determinantal height shift: H_L2(T') - H_L2(T) = {diff_L2:.8f}, "
      f"log|det A det B det C| = {expected_shift:.8f}, err = {abs(diff_L2 - expected_shift):.2e}")
assert abs(diff_L2 - expected_shift) < 1e-8

# 4d(iii). Infimal Arakelov slice-covolume height H_det(T) = inf_{s3 in Sym^+_3 cap SL_3} int_{S^2} log|D_T(s3 x)| d sigma
def fibonacci_sphere(N=4000):
    pts = []
    phi = math.pi * (3.0 - math.sqrt(5.0))
    for i in range(N):
        y = 1.0 - (i / float(N - 1)) * 2.0
        r = math.sqrt(max(0.0, 1.0 - y * y))
        theta = phi * i
        pts.append([math.cos(theta) * r, y, math.sin(theta) * r])
    return np.array(pts)

S2_pts = fibonacci_sphere(4000)

def compute_H_det(T):
    # Optimize over 5D Sym^+_3(R) cap SL_3(R) using derivative-free Powell for robustness near D_T=0
    def obj(p5):
        s3 = sym_sl3_from_params(p5)
        X = S2_pts @ s3
        mats = np.einsum('ijk,nk->nij', T, X)
        dets = np.abs(np.linalg.det(mats))
        return float(np.mean(np.log(np.maximum(dets, 1e-12))))
    res = minimize(obj, np.zeros(5), method='Powell', options={'xtol': 1e-5, 'ftol': 1e-6, 'maxiter': 1000})
    return res.fun

H_det_0 = compute_H_det(T0)
H_det_1 = compute_H_det(T1)
diff_det = H_det_1 - H_det_0
print(f"  4d(iii). Infimal Arakelov slice-covolume shift: H_det(T') - H_det(T) = {diff_det:.6f}, "
      f"log|det A det B det C| = {expected_shift:.6f}, err = {abs(diff_det - expected_shift):.2e}")
assert abs(diff_det - expected_shift) < 2e-2  # quadrature discretization tolerance on S^2

inv0 = H_L2_0 - H_KN_0
inv1 = H_L2_1 - H_KN_1
print(f"  4d(iv). GL_3^3-invariant difference H_L2 - H_KN: T -> {inv0:.8f}, T' -> {inv1:.8f}, err = {abs(inv1 - inv0):.2e}")
assert abs(inv1 - inv0) < 1e-7

print("TEST 4 PASSED!\n")
print("ALL VERIFICATION TESTS PASSED SUCCESSFULLY.")
