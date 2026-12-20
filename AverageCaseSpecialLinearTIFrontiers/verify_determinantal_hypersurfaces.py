"""
Verification script:
Determinantal Hypersurface Reduction and Flex-Point / Hessian Algorithm
for Special-Linear 3-Tensor Isomorphism (TI_SL) on n x n x 3 tensors over F_p.

Tests:
1. Random n x n x 3 YES-instances (SL_n x SL_n x SL_3 equivalent) for n=4, 5 over large primes p.
2. GL-equivalent but NOT SL-equivalent NO-instances (exact determinant-filter test).
3. Transpose NO-instances: S = T^T (same determinantal curve D_T = D_S, NOT strictly equivalent).
4. Random independent NO-instances.
5. Explicit SL witness reconstruction and entry-by-entry verification.
"""

import random
import math
import time
from typing import List, Tuple, Optional, Dict
import sympy as sp

# ============================================================
# Basic modular arithmetic & linear algebra over F_p
# ============================================================

def modinv(a: int, p: int) -> int:
    a %= p
    if a == 0:
        raise ZeroDivisionError("Zero has no inverse mod p")
    return pow(a, p - 2, p)

def mat_mul(A: List[List[int]], B: List[List[int]], p: int) -> List[List[int]]:
    n = len(A)
    m = len(B[0])
    k = len(B)
    res = [[0] * m for _ in range(n)]
    for i in range(n):
        Ai = A[i]
        ri = res[i]
        for t in range(k):
            v = Ai[t]
            if v:
                Bt = B[t]
                for j in range(m):
                    ri[j] = (ri[j] + v * Bt[j]) % p
    return res

def mat_transpose(A: List[List[int]]) -> List[List[int]]:
    return [list(col) for col in zip(*A)]

def mat_det(A: List[List[int]], p: int) -> int:
    n = len(A)
    M = [row[:] for row in A]
    det = 1
    for i in range(n):
        pivot = -1
        for r in range(i, n):
            if M[r][i] % p != 0:
                pivot = r
                break
        if pivot == -1:
            return 0
        if pivot != i:
            M[i], M[pivot] = M[pivot], M[i]
            det = (p - det) % p
        val = M[i][i] % p
        det = (det * val) % p
        inv = modinv(val, p)
        Mi = M[i]
        for r in range(i + 1, n):
            factor = (M[r][i] * inv) % p
            if factor:
                Mr = M[r]
                for c in range(i, n):
                    Mr[c] = (Mr[c] - factor * Mi[c]) % p
    return det

def mat_inv(A: List[List[int]], p: int) -> List[List[int]]:
    n = len(A)
    M = [A[i][:] + [1 if i == j else 0 for j in range(n)] for i in range(n)]
    for i in range(n):
        pivot = -1
        for r in range(i, n):
            if M[r][i] % p != 0:
                pivot = r
                break
        if pivot == -1:
            raise ValueError("Singular matrix")
        if pivot != i:
            M[i], M[pivot] = M[pivot], M[i]
        inv = modinv(M[i][i], p)
        M[i] = [(x * inv) % p for x in M[i]]
        Mi = M[i]
        for r in range(n):
            if r != i and M[r][i] != 0:
                factor = M[r][i]
                Mr = M[r]
                for c in range(2 * n):
                    Mr[c] = (Mr[c] - factor * Mi[c]) % p
    return [row[n:] for row in M]

def nullspace_fp(M: List[List[int]], p: int) -> List[List[int]]:
    """Compute a basis for the right nullspace of M over F_p."""
    if not M:
        return []
    rows = len(M)
    cols = len(M[0])
    A = [row[:] for row in M]
    pivots = []
    r = 0
    for c in range(cols):
        pivot = -1
        for i in range(r, rows):
            if A[i][c] % p != 0:
                pivot = i
                break
        if pivot == -1:
            continue
        A[r], A[pivot] = A[pivot], A[r]
        inv = modinv(A[r][c], p)
        Ar = A[r]
        for j in range(c, cols):
            Ar[j] = (Ar[j] * inv) % p
        for i in range(rows):
            if i != r and A[i][c] != 0:
                factor = A[i][c]
                Ai = A[i]
                for j in range(c, cols):
                    Ai[j] = (Ai[j] - factor * Ar[j]) % p
        pivots.append(c)
        r += 1
        if r == rows:
            break
    pivot_set = set(pivots)
    free_cols = [c for c in range(cols) if c not in pivot_set]
    basis = []
    for fc in free_cols:
        vec = [0] * cols
        vec[fc] = 1
        for idx, pc in enumerate(pivots):
            vec[pc] = (p - A[idx][fc]) % p
        basis.append(vec)
    return basis

def apply_tensor_action(T: List[List[List[int]]], A, B, C, p: int):
    """Apply (A, B, C) to n x n x 3 tensor T: N_{k'} = sum_k C_{k', k} A M_k B^T."""
    n = len(T[0])
    BT = mat_transpose(B)
    AMBT = [mat_mul(mat_mul(A, M, p), BT, p) for M in T]
    S = []
    for k_out in range(3):
        Nk = [[0] * n for _ in range(n)]
        for k_in in range(3):
            c = C[k_out][k_in] % p
            if c:
                for i in range(n):
                    for j in range(n):
                        Nk[i][j] = (Nk[i][j] + c * AMBT[k_in][i][j]) % p
        S.append(Nk)
    return S

def random_gl(n: int, p: int, rng: random.Random) -> List[List[int]]:
    while True:
        M = [[rng.randrange(p) for _ in range(n)] for _ in range(n)]
        if mat_det(M, p) != 0:
            return M

def random_sl(n: int, p: int, rng: random.Random) -> List[List[int]]:
    M = random_gl(n, p, rng)
    d = mat_det(M, p)
    inv_d = modinv(d, p)
    M[0] = [(x * inv_d) % p for x in M[0]]
    assert mat_det(M, p) == 1
    return M

# ============================================================
# Homogeneous trivariate polynomials over F_p
# Represented as dict {(i, j, k): coeff} with i + j + k = deg
# ============================================================

def compute_det_form(T: List[List[List[int]]], p: int) -> Dict[Tuple[int, int, int], int]:
    """
    Compute D_T(x0, x1, x2) = det(x0 M0 + x1 M1 + x2 M2) over F_p
    via bivariate Lagrange/Vandermonde interpolation on (1, a, b), 0 <= a, b <= n.
    Requires p > n.
    """
    n = len(T[0])
    assert p > n, "Need p > n for grid interpolation"
    # Precompute inverse of (n+1)x(n+1) Vandermonde matrix at 0, 1, ..., n
    V = [[pow(a, e, p) for e in range(n + 1)] for a in range(n + 1)]
    Vinv = mat_inv(V, p)
    # Evaluate F(a, b) = det(M0 + a M1 + b M2)
    M0, M1, M2 = T
    vals = [[0] * (n + 1) for _ in range(n + 1)]
    for a in range(n + 1):
        for b in range(n + 1):
            M = [
                [(M0[i][j] + a * M1[i][j] + b * M2[i][j]) % p for j in range(n)]
                for i in range(n)
            ]
            vals[a][b] = mat_det(M, p)
    # Coeffs[j][k] = coeff of x1^j x2^k in D_T(1, x1, x2) = Vinv * vals * Vinv^T
    tmp = mat_mul(Vinv, vals, p)
    coeffs_2d = mat_mul(tmp, mat_transpose(Vinv), p)
    poly = {}
    for j in range(n + 1):
        for k in range(n + 1 - j):
            c = coeffs_2d[j][k] % p
            if c != 0:
                poly[(n - j - k, j, k)] = c
    return poly

def poly_deriv(poly: Dict[Tuple[int, int, int], int], var: int, p: int) -> Dict[Tuple[int, int, int], int]:
    res = {}
    for exp, c in poly.items():
        e = exp[var]
        if e > 0:
            new_c = (c * e) % p
            if new_c:
                new_exp = list(exp)
                new_exp[var] -= 1
                res[tuple(new_exp)] = new_c
    return res

def poly_add(A, B, p: int, sign: int = 1):
    res = dict(A)
    for k, v in B.items():
        nv = (res.get(k, 0) + sign * v) % p
        if nv:
            res[k] = nv
        elif k in res:
            del res[k]
    return res

def poly_mul(A, B, p: int):
    res = {}
    for (i1, j1, k1), c1 in A.items():
        for (i2, j2, k2), c2 in B.items():
            key = (i1 + i2, j1 + j2, k1 + k2)
            res[key] = (res.get(key, 0) + c1 * c2) % p
    return {k: v for k, v in res.items() if v != 0}

def compute_hessian(D: Dict[Tuple[int, int, int], int], p: int) -> Dict[Tuple[int, int, int], int]:
    """Compute H(x0, x1, x2) = det(d_i d_j D) over F_p."""
    Hmat = [[None] * 3 for _ in range(3)]
    for i in range(3):
        di = poly_deriv(D, i, p)
        for j in range(i, 3):
            dij = poly_deriv(di, j, p)
            Hmat[i][j] = dij
            Hmat[j][i] = dij
    # 3x3 determinant
    t1 = poly_mul(Hmat[0][0], poly_add(poly_mul(Hmat[1][1], Hmat[2][2], p),
                                       poly_mul(Hmat[1][2], Hmat[2][1], p), p, -1), p)
    t2 = poly_mul(Hmat[0][1], poly_add(poly_mul(Hmat[1][0], Hmat[2][2], p),
                                       poly_mul(Hmat[1][2], Hmat[2][0], p), p, -1), p)
    t3 = poly_mul(Hmat[0][2], poly_add(poly_mul(Hmat[1][0], Hmat[2][1], p),
                                       poly_mul(Hmat[1][1], Hmat[2][0], p), p, -1), p)
    return poly_add(poly_add(t1, t2, p, -1), t3, p, 1)

def poly_eval_point(poly: Dict[Tuple[int, int, int], int], pt: Tuple[int, int, int], p: int) -> int:
    x0, x1, x2 = pt
    s = 0
    for (i, j, k), c in poly.items():
        s = (s + c * pow(x0, i, p) * pow(x1, j, p) * pow(x2, k, p)) % p
    return s

def poly_substitute_linear(poly: Dict[Tuple[int, int, int], int], P: List[List[int]], deg: int, p: int):
    """Compute poly(P * x) for 3x3 matrix P over F_p via interpolation (fast & exact)."""
    V = [[pow(a, e, p) for e in range(deg + 1)] for a in range(deg + 1)]
    Vinv = mat_inv(V, p)
    vals = [[0] * (deg + 1) for _ in range(deg + 1)]
    for a in range(deg + 1):
        for b in range(deg + 1):
            y0 = (P[0][0] + P[0][1] * a + P[0][2] * b) % p
            y1 = (P[1][0] + P[1][1] * a + P[1][2] * b) % p
            y2 = (P[2][0] + P[2][1] * a + P[2][2] * b) % p
            vals[a][b] = poly_eval_point(poly, (y0, y1, y2), p)
    coeffs_2d = mat_mul(mat_mul(Vinv, vals, p), mat_transpose(Vinv), p)
    res = {}
    for j in range(deg + 1):
        for k in range(deg + 1 - j):
            c = coeffs_2d[j][k] % p
            if c != 0:
                res[(deg - j - k, j, k)] = c
    return res

def check_proportional(A: Dict, B: Dict, p: int) -> Optional[int]:
    """Return mu in F_p^* such that A = mu * B, or None."""
    if len(A) != len(B) or not A:
        return None
    mu = None
    for k, va in A.items():
        vb = B.get(k, 0)
        if vb == 0:
            return None
        ratio = (va * modinv(vb, p)) % p
        if mu is None:
            mu = ratio
        elif ratio != mu:
            return None
    return mu

# ============================================================
# Resultant Res_{x2}(D(1, t, x2), H(1, t, x2)) in F_p[t]
# via univariate evaluation + interpolation!
# ============================================================

def sylvester_det_fp(f_coeffs: List[int], g_coeffs: List[int], p: int) -> int:
    """
    f_coeffs = [c_0, c_1, ..., c_m] (deg m), g_coeffs = [d_0, ..., d_k] (deg k).
    Compute Resultant(f, g) mod p as (m+k)x(m+k) Sylvester determinant.
    """
    m = len(f_coeffs) - 1
    k = len(g_coeffs) - 1
    size = m + k
    S = [[0] * size for _ in range(size)]
    # Leading coeffs first
    f_rev = list(reversed(f_coeffs))
    g_rev = list(reversed(g_coeffs))
    for i in range(k):
        for j in range(m + 1):
            S[i][i + j] = f_rev[j] % p
    for i in range(m):
        for j in range(k + 1):
            S[k + i][i + j] = g_rev[j] % p
    return mat_det(S, p)

def compute_flex_resultant(D: Dict, H: Dict, n: int, p: int) -> List[int]:
    """
    Compute R(t) = Res_{x2}(D(1, t, x2), H(1, t, x2)) in F_p[t] of degree <= 3n(n-2)
    by evaluating at 3n(n-2)+1 points t = 0, 1, ..., deg_R and interpolating.
    Assumes D(0,0,1) != 0 and H(0,0,1) != 0 and p > 3n(n-2).
    Returns coefficient list [r_0, r_1, ..., r_d] (ascending powers of t).
    """
    deg_H = 3 * (n - 2)
    deg_R = n * deg_H
    assert p > deg_R, "Need p > 3n(n-2) for univariate interpolation of resultant"
    # Pre-group D(1, t, x2) and H(1, t, x2) by power of x2
    D_by_x2 = [[] for _ in range(n + 1)]
    for (i, j, k), c in D.items():
        D_by_x2[k].append((j, c))
    H_by_x2 = [[] for _ in range(deg_H + 1)]
    for (i, j, k), c in H.items():
        H_by_x2[k].append((j, c))

    vals = []
    for t in range(deg_R + 1):
        f_c = [sum(c * pow(t, j, p) for j, c in D_by_x2[k]) % p for k in range(n + 1)]
        g_c = [sum(c * pow(t, j, p) for j, c in H_by_x2[k]) % p for k in range(deg_H + 1)]
        vals.append(sylvester_det_fp(f_c, g_c, p))

    # Interpolate via Newton divided differences mod p
    dd = vals[:]
    for j in range(1, deg_R + 1):
        inv_j = modinv(j, p)
        for i in range(deg_R, j - 1, -1):
            dd[i] = ((dd[i] - dd[i - 1]) * inv_j) % p
    # Convert Newton basis to monomial basis
    coeffs = [0] * (deg_R + 1)
    basis = [1]  # prod_{m=0}^{k-1} (t - m)
    for k in range(deg_R + 1):
        ck = dd[k]
        if ck:
            for idx, b in enumerate(basis):
                coeffs[idx] = (coeffs[idx] + ck * b) % p
        if k < deg_R:
            # multiply basis by (t - k)
            new_basis = [0] * (len(basis) + 1)
            for idx, b in enumerate(basis):
                new_basis[idx + 1] = (new_basis[idx + 1] + b) % p
                new_basis[idx] = (new_basis[idx] - k * b) % p
            basis = new_basis
    while len(coeffs) > 1 and coeffs[-1] == 0:
        coeffs.pop()
    return coeffs

# ============================================================
# Extension field K = F_p[t] / (g(t)) arithmetic
# Elements are lists of length <= d (ascending powers of t)
# ============================================================

class ExtField:
    def __init__(self, p: int, mod_poly: List[int]):
        self.p = p
        # Normalize mod_poly to be monic
        while len(mod_poly) > 1 and mod_poly[-1] == 0:
            mod_poly = mod_poly[:-1]
        inv_lc = modinv(mod_poly[-1], p)
        self.mod = [(c * inv_lc) % p for c in mod_poly]
        self.d = len(self.mod) - 1
        self.zero = []
        self.one = [1]
        self.gen = [0, 1] if self.d > 1 else [(-self.mod[0]) % p]

    def trim(self, a: List[int]) -> List[int]:
        while a and a[-1] == 0:
            a.pop()
        return a

    def from_fp(self, c: int) -> List[int]:
        c %= self.p
        return [c] if c else []

    def is_fp(self, a: List[int]) -> bool:
        return len(a) <= 1

    def to_fp(self, a: List[int]) -> int:
        return a[0] if a else 0

    def add(self, a: List[int], b: List[int]) -> List[int]:
        p = self.p
        m = max(len(a), len(b))
        res = [0] * m
        for i in range(len(a)):
            res[i] = a[i]
        for i in range(len(b)):
            res[i] = (res[i] + b[i]) % p
        return self.trim(res)

    def sub(self, a: List[int], b: List[int]) -> List[int]:
        p = self.p
        m = max(len(a), len(b))
        res = [0] * m
        for i in range(len(a)):
            res[i] = a[i]
        for i in range(len(b)):
            res[i] = (res[i] - b[i]) % p
        return self.trim(res)

    def neg(self, a: List[int]) -> List[int]:
        p = self.p
        return [(p - x) % p for x in a]

    def mul(self, a: List[int], b: List[int]) -> List[int]:
        if not a or not b:
            return []
        p = self.p
        res = [0] * (len(a) + len(b) - 1)
        for i, ai in enumerate(a):
            if ai:
                for j, bj in enumerate(b):
                    res[i + j] = (res[i + j] + ai * bj) % p
        # Reduce mod self.mod
        d = self.d
        mod = self.mod
        for i in range(len(res) - 1, d - 1, -1):
            c = res[i]
            if c:
                for j in range(d):
                    res[i - d + j] = (res[i - d + j] - c * mod[j]) % p
                res[i] = 0
        return self.trim(res[:d])

    def pow(self, a: List[int], e: int) -> List[int]:
        res = self.one[:]
        base = a[:]
        while e > 0:
            if e & 1:
                res = self.mul(res, base)
            base = self.mul(base, base)
            e >>= 1
        return res

    def frob(self, a: List[int]) -> List[int]:
        return self.pow(a, self.p)

    def inv(self, a: List[int]) -> List[int]:
        if not a:
            raise ZeroDivisionError("Zero inverse in ExtField")
        # Extended Euclidean algorithm in F_p[t]
        p = self.p
        r0, r1 = self.mod[:], a[:]
        t0, t1 = [], [1]
        while r1:
            # poly divmod r0 by r1
            q = [0] * max(1, len(r0) - len(r1) + 1)
            rem = r0[:]
            inv_lc = modinv(r1[-1], p)
            deg1 = len(r1) - 1
            while len(rem) >= len(r1):
                shift = len(rem) - len(r1)
                coef = (rem[-1] * inv_lc) % p
                q[shift] = coef
                for j in range(deg1 + 1):
                    rem[shift + j] = (rem[shift + j] - coef * r1[j]) % p
                self.trim(rem)
            self.trim(q)
            # t_new = t0 - q * t1 (no mod needed, deg stays < d)
            qt1 = [0] * (len(q) + len(t1)) if q and t1 else []
            for i, qi in enumerate(q):
                if qi:
                    for j, tj in enumerate(t1):
                        qt1[i + j] = (qt1[i + j] + qi * tj) % p
            self.trim(qt1)
            t_new = self.sub(t0, qt1)
            r0, r1 = r1, rem
            t0, t1 = t1, t_new
        inv_r0 = modinv(r0[0], p)
        return [(c * inv_r0) % p for c in t0]

    # Polynomial arithmetic over K[X] (list of K-elements, ascending powers)
    def kpoly_trim(self, f):
        while f and not f[-1]:
            f.pop()
        return f

    def kpoly_mod(self, a, b):
        a = [x[:] for x in a]
        self.kpoly_trim(a)
        b = self.kpoly_trim([x[:] for x in b])
        if not b:
            raise ZeroDivisionError()
        inv_lc = self.inv(b[-1])
        deg_b = len(b) - 1
        while len(a) >= len(b):
            shift = len(a) - len(b)
            coef = self.mul(a[-1], inv_lc)
            for j in range(deg_b + 1):
                a[shift + j] = self.sub(a[shift + j], self.mul(coef, b[j]))
            self.kpoly_trim(a)
        return a

    def kpoly_mul_mod(self, a, b, mod_f):
        if not a or not b:
            return []
        res = [[] for _ in range(len(a) + len(b) - 1)]
        for i, ai in enumerate(a):
            if ai:
                for j, bj in enumerate(b):
                    if bj:
                        res[i + j] = self.add(res[i + j], self.mul(ai, bj))
        return self.kpoly_mod(res, mod_f)

    def kpoly_pow_mod(self, base, e: int, mod_f):
        res = [self.one[:]]
        cur = self.kpoly_mod(base, mod_f)
        while e > 0:
            if e & 1:
                res = self.kpoly_mul_mod(res, cur, mod_f)
            cur = self.kpoly_mul_mod(cur, cur, mod_f)
            e >>= 1
        return res

    def kpoly_gcd(self, a, b):
        a = self.kpoly_trim([x[:] for x in a])
        b = self.kpoly_trim([x[:] for x in b])
        while b:
            a, b = b, self.kpoly_mod(a, b)
        if a:
            inv_lc = self.inv(a[-1])
            a = [self.mul(x, inv_lc) for x in a]
        return a

    def kpoly_div(self, a, b):
        a = [x[:] for x in a]
        self.kpoly_trim(a)
        b = self.kpoly_trim([x[:] for x in b])
        q = [[] for _ in range(max(1, len(a) - len(b) + 1))]
        inv_lc = self.inv(b[-1])
        deg_b = len(b) - 1
        while len(a) >= len(b):
            shift = len(a) - len(b)
            coef = self.mul(a[-1], inv_lc)
            q[shift] = coef
            for j in range(deg_b + 1):
                a[shift + j] = self.sub(a[shift + j], self.mul(coef, b[j]))
            self.kpoly_trim(a)
        return self.kpoly_trim(q)

    def find_roots_in_K(self, f_fp: List[int], rng: random.Random) -> List[List[int]]:
        """
        Given an irreducible polynomial f_fp in F_p[X] of degree d (which splits completely in K),
        find all d roots of f_fp in K via Cantor-Zassenhaus.
        """
        f = [self.from_fp(c) for c in f_fp]
        self.kpoly_trim(f)
        if len(f) <= 1:
            return []
        inv_lc = self.inv(f[-1])
        f = [self.mul(x, inv_lc) for x in f]
        q_size = self.p ** self.d
        exp = (q_size - 1) // 2  # p is odd (> n >= 4)

        roots = []
        stack = [f]
        while stack:
            cur = stack.pop()
            deg = len(cur) - 1
            if deg == 0:
                continue
            if deg == 1:
                roots.append(self.neg(cur[0]))
                continue
            # Cantor-Zassenhaus split: pick random linear X + a in K[X]
            while True:
                a = self.trim([rng.randrange(self.p) for _ in range(self.d)])
                g = self.kpoly_pow_mod([a, self.one[:]], exp, cur)
                # g - 1
                if g:
                    g[0] = self.sub(g[0], self.one)
                else:
                    g = [self.neg(self.one)]
                h = self.kpoly_gcd(cur, g)
                if 0 < len(h) - 1 < deg:
                    stack.append(h)
                    stack.append(self.kpoly_div(cur, h))
                    break
        return roots

# ============================================================
# Projective geometry over K: 3x3 determinant and 4-point PGL_3 map
# ============================================================

def det3_K(K: ExtField, M) -> List[int]:
    a = K.mul(M[0][0], K.sub(K.mul(M[1][1], M[2][2]), K.mul(M[1][2], M[2][1])))
    b = K.mul(M[0][1], K.sub(K.mul(M[1][0], M[2][2]), K.mul(M[1][2], M[2][0])))
    c = K.mul(M[0][2], K.sub(K.mul(M[1][0], M[2][1]), K.mul(M[1][1], M[2][0])))
    return K.add(K.sub(a, b), c)

def solve_3x3_K(K: ExtField, M, rhs):
    """Solve M * v = rhs for 3x3 invertible M over K."""
    A = [[x[:] for x in row] + [rhs[i][:]] for i, row in enumerate(M)]
    for i in range(3):
        piv = -1
        for r in range(i, 3):
            if A[r][i]:
                piv = r
                break
        if piv == -1:
            return None
        if piv != i:
            A[i], A[piv] = A[piv], A[i]
        inv = K.inv(A[i][i])
        for c in range(i, 4):
            A[i][c] = K.mul(A[i][c], inv)
        for r in range(3):
            if r != i and A[r][i]:
                fac = A[r][i]
                for c in range(i, 4):
                    A[r][c] = K.sub(A[r][c], K.mul(fac, A[i][c]))
    return [A[i][3] for i in range(3)]

def mat_inv_3x3_K(K: ExtField, M):
    A = [[x[:] for x in M[i]] + [K.one[:] if i == j else [] for j in range(3)] for i in range(3)]
    for i in range(3):
        piv = -1
        for r in range(i, 3):
            if A[r][i]:
                piv = r
                break
        if piv == -1:
            return None
        if piv != i:
            A[i], A[piv] = A[piv], A[i]
        inv = K.inv(A[i][i])
        for c in range(6):
            A[i][c] = K.mul(A[i][c], inv)
        for r in range(3):
            if r != i and A[r][i]:
                fac = A[r][i]
                for c in range(6):
                    A[r][c] = K.sub(A[r][c], K.mul(fac, A[i][c]))
    return [row[3:] for row in A]

def mat_mul_3x3_K(K: ExtField, A, B):
    res = [[[] for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            s = []
            for t in range(3):
                s = K.add(s, K.mul(A[i][t], B[t][j]))
            res[i][j] = s
    return res

def is_general_position_4(K: ExtField, pts) -> bool:
    for skip in range(4):
        sub = [pts[i] for i in range(4) if i != skip]
        if not det3_K(K, sub):
            return False
    return True

def pgl3_from_4_points(K: ExtField, src_pts, dst_pts):
    """
    Compute unique [P] in PGL_3(K) such that P * src_pts[k] = lambda_k * dst_pts[k]
    for k = 0, 1, 2, 3 (all 4 in general position).
    """
    # Map standard frame e0, e1, e2, e0+e1+e2 -> src_pts via M_src
    M1 = [[src_pts[j][i] for j in range(3)] for i in range(3)]
    c1 = solve_3x3_K(K, M1, src_pts[3])
    if c1 is None or any(not x for x in c1):
        return None
    A_src = [[K.mul(M1[i][j], c1[j]) for j in range(3)] for i in range(3)]

    M2 = [[dst_pts[j][i] for j in range(3)] for i in range(3)]
    c2 = solve_3x3_K(K, M2, dst_pts[3])
    if c2 is None or any(not x for x in c2):
        return None
    A_dst = [[K.mul(M2[i][j], c2[j]) for j in range(3)] for i in range(3)]

    A_src_inv = mat_inv_3x3_K(K, A_src)
    if A_src_inv is None:
        return None
    P = mat_mul_3x3_K(K, A_dst, A_src_inv)
    # Normalize by first nonzero entry
    first = None
    for i in range(3):
        for j in range(3):
            if P[i][j]:
                first = P[i][j]
                break
        if first is not None:
            break
    if first is None:
        return None
    inv_f = K.inv(first)
    return [[K.mul(P[i][j], inv_f) for j in range(3)] for i in range(3)]

# ============================================================
# Flex lifting and full TI_SL decision algorithm for n x n x 3
# ============================================================

def lift_flex_point(K: ExtField, D: Dict, H: Dict, n: int, alpha: List[int]) -> Optional[List[List[int]]]:
    """
    Given alpha in K, compute gcd(D(1, alpha, x2), H(1, alpha, x2)) in K[x2].
    If linear (x2 - beta), return [1, alpha, beta].
    """
    deg_H = 3 * (n - 2)
    # Precompute powers of alpha
    max_j = max(n, deg_H)
    apow = [K.one[:]]
    for _ in range(max_j):
        apow.append(K.mul(apow[-1], alpha))

    f = [[] for _ in range(n + 1)]
    for (i, j, k), c in D.items():
        term = K.mul(K.from_fp(c), apow[j])
        f[k] = K.add(f[k], term)
    g = [[] for _ in range(deg_H + 1)]
    for (i, j, k), c in H.items():
        term = K.mul(K.from_fp(c), apow[j])
        g[k] = K.add(g[k], term)

    G = K.kpoly_gcd(f, g)
    if len(G) == 2:
        beta = K.neg(G[0])
        return [K.one[:], alpha, beta]
    return None

def factor_univariate_fp(coeffs: List[int], p: int) -> List[Tuple[List[int], int]]:
    """Factor univariate polynomial (ascending coeffs) over F_p using SymPy."""
    t = sp.Symbol('t')
    expr = sum(c * t**i for i, c in enumerate(coeffs))
    poly = sp.Poly(expr, t, modulus=p)
    _, factors = poly.factor_list()
    out = []
    for fac, mult in factors:
        fc = [int(c) % p for c in reversed(fac.all_coeffs())]
        out.append((fc, mult))
    return out

def check_scalar_strict_stabilizer(T: List[List[List[int]]], p: int) -> bool:
    """Check dim E_T = 1 where E_T = {(X, Y): X M_k = M_k Y for k=0,1,2}."""
    n = len(T[0])
    # Variables: X (n^2 entries), Y (n^2 entries) -> 2 n^2 cols
    rows = []
    for k in range(3):
        Mk = T[k]
        for i in range(n):
            for j in range(n):
                row = [0] * (2 * n * n)
                # (X M_k)_{i,j} = sum_r X_{i,r} Mk_{r,j}
                for r in range(n):
                    v = Mk[r][j] % p
                    if v:
                        row[i * n + r] = (row[i * n + r] + v) % p
                # -(M_k Y)_{i,j} = - sum_r Mk_{i,r} Y_{r,j}
                for r in range(n):
                    v = Mk[i][r] % p
                    if v:
                        row[n * n + r * n + j] = (row[n * n + r * n + j] - v) % p
                rows.append(row)
    ns = nullspace_fp(rows, p)
    return len(ns) == 1

def solve_strict_equivalence_scalar(M_prime, N, p: int):
    """
    Given M'_k and N_k with dim E_T = 1, solve A M'_k = N_k Y for invertible A, Y.
    Returns (A0, B0) with A0 M'_k B0^T = N_k, or None.
    """
    n = len(N[0])
    rows = []
    for k in range(3):
        Mp = M_prime[k]
        Nk = N[k]
        for i in range(n):
            for j in range(n):
                row = [0] * (2 * n * n)
                for r in range(n):
                    v = Mp[r][j] % p
                    if v:
                        row[i * n + r] = (row[i * n + r] + v) % p
                for r in range(n):
                    v = Nk[i][r] % p
                    if v:
                        row[n * n + r * n + j] = (row[n * n + r * n + j] - v) % p
                rows.append(row)
    ns = nullspace_fp(rows, p)
    if len(ns) != 1:
        return None
    vec = ns[0]
    A0 = [[vec[i * n + j] for j in range(n)] for i in range(n)]
    Y0 = [[vec[n * n + i * n + j] for j in range(n)] for i in range(n)]
    if mat_det(A0, p) == 0 or mat_det(Y0, p) == 0:
        return None
    B0 = mat_transpose(mat_inv(Y0, p))
    return A0, B0

def egcd(a: int, b: int) -> Tuple[int, int, int]:
    if b == 0:
        return a, 1, 0
    g, x1, y1 = egcd(b, a % b)
    return g, y1, x1 - (a // b) * y1

def deterministic_sl_det_check(detA0: int, detB0: int, detC0: int, n: int, p: int) -> bool:
    """
    Exact deterministic test for existence of (alpha, lambda) in (F_p^*)^2 such that:
      alpha^3 * detC0 = 1
      lambda^n = detB0
      alpha^{-n} * lambda^n * detA0 = 1  <=>  alpha^n = detA0 * detB0
    """
    # 1. Check detB0 is an n-th power in F_p^*
    g_n = math.gcd(n, p - 1)
    if pow(detB0, (p - 1) // g_n, p) != 1:
        return False
    # 2. Check simultaneous system alpha^3 = u, alpha^n = v
    u = modinv(detC0, p)
    v = (detA0 * detB0) % p
    d, s, t = egcd(3, n)
    # w = u^s * v^t
    ws = pow(u, s, p) if s >= 0 else pow(modinv(u, p), -s, p)
    wt = pow(v, t, p) if t >= 0 else pow(modinv(v, p), -t, p)
    w = (ws * wt) % p
    if pow(w, 3 // d, p) != u:
        return False
    if pow(w, n // d, p) != v:
        return False
    g_d = math.gcd(d, p - 1)
    if pow(w, (p - 1) // g_d, p) != 1:
        return False
    return True

def nth_root_fp(val: int, n: int, p: int) -> int:
    """Find an n-th root of val in F_p^* by factoring X^n - val over F_p."""
    X = sp.Symbol('X')
    poly = sp.Poly(X**n - val, X, modulus=p)
    _, factors = poly.factor_list()
    for fac, _ in factors:
        if fac.degree() == 1:
            c = [int(x) % p for x in fac.all_coeffs()]
            return (-c[1] * modinv(c[0], p)) % p
    raise ValueError("No n-th root exists")

def reconstruct_sl_witness(A0, B0, C0, n: int, p: int):
    detA0 = mat_det(A0, p)
    detB0 = mat_det(B0, p)
    detC0 = mat_det(C0, p)
    lam = nth_root_fp(detB0, n, p)
    u = modinv(detC0, p)
    v = (detA0 * detB0) % p
    d, s, t = egcd(3, n)
    ws = pow(u, s, p) if s >= 0 else pow(modinv(u, p), -s, p)
    wt = pow(v, t, p) if t >= 0 else pow(modinv(v, p), -t, p)
    w = (ws * wt) % p
    alpha = w if d == 1 else nth_root_fp(w, d, p)
    # A = alpha^{-1} * lam * A0, B = lam^{-1} * B0, C = alpha * C0
    cA = (modinv(alpha, p) * lam) % p
    cB = modinv(lam, p)
    A = [[(cA * x) % p for x in row] for row in A0]
    B = [[(cB * x) % p for x in row] for row in B0]
    C = [[(alpha * x) % p for x in row] for row in C0]
    return A, B, C

def find_sl3_chart_shift(D: Dict, H: Dict, n: int, p: int) -> List[List[int]]:
    """
    Deterministically find L in SL_3(F_p) of the form [[1,0,0],[0,1,0],[a,b,1]]
    such that D(a, b, 1) != 0 and H(a, b, 1) != 0.
    """
    if poly_eval_point(D, (0, 0, 1), p) != 0 and poly_eval_point(H, (0, 0, 1), p) != 0:
        return [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
    limit = min(p, 4 * n + 2)
    for a in range(limit):
        for b in range(limit):
            if poly_eval_point(D, (a, b, 1), p) != 0 and poly_eval_point(H, (a, b, 1), p) != 0:
                return [[1, 0, 0], [0, 1, 0], [a, b, 1]]
    raise ValueError("Could not find chart shift off V(D) U V(H)")

def decide_ti_sl_nxnx3(T, S, p: int, rng: random.Random, want_witness: bool = False):
    """
    End-to-end flex-point / Hessian algorithm for TI_SL on n x n x 3 tensors over F_p (p > 3n(n-2)).
    Returns (decision: bool, info: dict).
    """
    n = len(T[0])
    info = {}

    # 0. Check source promise: scalar strict stabilizer
    if not check_scalar_strict_stabilizer(T, p):
        return False, {"status": "promise_failed_stabilizer"}

    # 1. Compute determinantal forms D_T, D_S and Hessians H_T, H_S
    D_T = compute_det_form(T, p)
    D_S = compute_det_form(S, p)
    H_T = compute_hessian(D_T, p)
    H_S = compute_hessian(D_S, p)

    # Apply deterministic SL_3 chart shifts if [0:0:1] lies on V(D) U V(H)
    Id_n = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    L_T = find_sl3_chart_shift(D_T, H_T, n, p)
    L_S = find_sl3_chart_shift(D_S, H_S, n, p)
    if L_T != [[1, 0, 0], [0, 1, 0], [0, 0, 1]]:
        T_work = apply_tensor_action(T, Id_n, Id_n, L_T, p)
        D_T = compute_det_form(T_work, p)
        H_T = compute_hessian(D_T, p)
    else:
        T_work = T
    if L_S != [[1, 0, 0], [0, 1, 0], [0, 0, 1]]:
        S_work = apply_tensor_action(S, Id_n, Id_n, L_S, p)
        D_S = compute_det_form(S_work, p)
        H_S = compute_hessian(D_S, p)
    else:
        S_work = S

    # 2. Compute flex resultants R_T(t), R_S(t)
    R_T = compute_flex_resultant(D_T, H_T, n, p)
    R_S = compute_flex_resultant(D_S, H_S, n, p)
    if len(R_T) <= 1 or len(R_S) <= 1:
        return False, {"status": "degenerate_resultant"}

    # 3. Factor R_T and R_S over F_p
    facs_T = factor_univariate_fp(R_T, p)
    facs_S = factor_univariate_fp(R_S, p)

    # Quick degree-pattern check (when all flexes have finite distinct t-coords)
    # Group factors by degree
    by_deg_T: Dict[int, List[List[int]]] = {}
    for f, _ in facs_T:
        by_deg_T.setdefault(len(f) - 1, []).append(f)
    by_deg_S: Dict[int, List[List[int]]] = {}
    for f, _ in facs_S:
        by_deg_S.setdefault(len(f) - 1, []).append(f)

    # Find an irreducible factor g of R_T of degree d >= 4 whose Frobenius orbit has 4 pts in general position
    chosen_g = None
    chosen_K = None
    chosen_indices = None
    chosen_src_pts = None

    for d in sorted(by_deg_T.keys()):
        if d < 4:
            continue
        for g in by_deg_T[d]:
            K = ExtField(p, g)
            pt0 = lift_flex_point(K, D_T, H_T, n, K.gen)
            if pt0 is None:
                continue
            orbit = [pt0]
            cur = pt0
            for _ in range(d - 1):
                cur = [K.one[:], K.frob(cur[1]), K.frob(cur[2])]
                orbit.append(cur)
            # Search for 4 points in general position in this single orbit
            found = False
            for i1 in range(d):
                for i2 in range(i1 + 1, d):
                    for i3 in range(i2 + 1, d):
                        for i4 in range(i3 + 1, d):
                            quad = [orbit[i1], orbit[i2], orbit[i3], orbit[i4]]
                            if is_general_position_4(K, quad):
                                chosen_g = g
                                chosen_K = K
                                chosen_indices = (i1, i2, i3, i4)
                                chosen_src_pts = quad
                                found = True
                                break
                        if found:
                            break
                    if found:
                        break
                if found:
                    break
            if found:
                break
        if chosen_g is not None:
            break

    if chosen_g is None:
        return False, {"status": "no_single_orbit_frame_found"}

    d = len(chosen_g) - 1
    info["orbit_degree"] = d
    target_facs = by_deg_S.get(d, [])
    if not target_facs:
        info["candidates_tested"] = 0
        info["pgl3_isos_found"] = 0
        return False, info

    # 4. Enumerate all P in Iso_{PGL_3(F_p)}(D_T, D_S)
    K = chosen_K
    i1, i2, i3, i4 = chosen_indices
    pgl3_isos = []
    seen = set()
    candidates_tested = 0

    for h in target_facs:
        roots = K.find_roots_in_K(h, rng)
        for gamma in roots:
            candidates_tested += 1
            q0 = lift_flex_point(K, D_S, H_S, n, gamma)
            if q0 is None:
                continue
            q_orb = [q0]
            cur = q0
            for _ in range(d - 1):
                cur = [K.one[:], K.frob(cur[1]), K.frob(cur[2])]
                q_orb.append(cur)
            q_quad = [q_orb[i1], q_orb[i2], q_orb[i3], q_orb[i4]]
            if not is_general_position_4(K, q_quad):
                continue
            # Solve P * q_quad[k] = chosen_src_pts[k]  (so D_S(x) = mu D_T(P x))
            P_K = pgl3_from_4_points(K, q_quad, chosen_src_pts)
            if P_K is None:
                continue
            # Check if P_K has all entries in F_p
            if all(K.is_fp(P_K[r][c]) for r in range(3) for c in range(3)):
                P_fp = [[K.to_fp(P_K[r][c]) for c in range(3)] for r in range(3)]
                key = tuple(tuple(row) for row in P_fp)
                if key in seen:
                    continue
                seen.add(key)
                # Verify D_S(x) = mu * D_T(P_fp * x)
                D_T_P = poly_substitute_linear(D_T, P_fp, n, p)
                if check_proportional(D_S, D_T_P, p) is not None:
                    pgl3_isos.append(P_fp)

    info["candidates_tested"] = candidates_tested
    info["pgl3_isos_found"] = len(pgl3_isos)

    # 5. For each P in Iso_{PGL_3}, test strict equivalence and deterministic SL det check
    strict_matches = 0
    for P_fp in pgl3_isos:
        C0 = mat_transpose(P_fp)
        # M'_k = sum_j C0_{k, j} T_work_j
        M_prime = []
        for k_out in range(3):
            Mk = [[0] * n for _ in range(n)]
            for k_in in range(3):
                c = C0[k_out][k_in] % p
                if c:
                    for i in range(n):
                        for j in range(n):
                            Mk[i][j] = (Mk[i][j] + c * T_work[k_in][i][j]) % p
            M_prime.append(Mk)
        res = solve_strict_equivalence_scalar(M_prime, S_work, p)
        if res is None:
            continue
        strict_matches += 1
        A0, B0 = res
        detA0 = mat_det(A0, p)
        detB0 = mat_det(B0, p)
        detC0 = mat_det(C0, p)
        if deterministic_sl_det_check(detA0, detB0, detC0, n, p):
            info["strict_matches"] = strict_matches
            if want_witness:
                A, B, C_work = reconstruct_sl_witness(A0, B0, C0, n, p)
                C = mat_mul(mat_mul(mat_inv(L_S, p), C_work, p), L_T, p)
                S_check = apply_tensor_action(T, A, B, C, p)
                assert S_check == S, "Witness verification FAILED!"
                assert mat_det(A, p) == 1 and mat_det(B, p) == 1 and mat_det(C, p) == 1
                info["witness_verified"] = True
            return True, info

    info["strict_matches"] = strict_matches
    return False, info

# ============================================================
# Test suite
# ============================================================

def run_tests():
    rng = random.Random(20261220)
    print("=" * 70)
    print("Verification: Flex-Point / Hessian Algorithm for TI_SL (n x n x 3)")
    print("=" * 70)

    configs = [
        (4, 1009),        # n=4, gcd(3,4)=1
        (4, 1000000007),  # n=4, 10-digit prime (q^6 ~ 10^54!)
        (5, 1009),        # n=5, gcd(3,5)=1
        (6, 1009),        # n=6, gcd(3,6)=3 (tests d=3 branch & cube roots!)
    ]

    for n, p in configs:
        print(f"\n--- Testing n = {n}, p = {p} (deg R = {3*n*(n-2)}) ---")
        # Generate random source tensor T
        T = [[[rng.randrange(p) for _ in range(n)] for _ in range(n)] for _ in range(3)]

        # Test 1: YES-instance (SL_n x SL_n x SL_3)
        A = random_sl(n, p, rng)
        B = random_sl(n, p, rng)
        C = random_sl(3, p, rng)
        S_yes = apply_tensor_action(T, A, B, C, p)
        t0 = time.time()
        dec, info = decide_ti_sl_nxnx3(T, S_yes, p, rng, want_witness=True)
        dt = time.time() - t0
        print(f"  [Test 1: SL-equivalent YES]   dec={dec} (expected True)  time={dt:.2f}s  info={info}")
        assert dec is True and info.get("witness_verified") is True

        # Test 2: GL-equivalent, NOT SL-equivalent
        # Choose A_gl with det(A_gl) not an n-th power (if gcd(n, p-1) > 1) or det(B_gl) not n-th power
        # Even simpler: scale B by a non-square / primitive element when gcd(n, p-1) > 1,
        # or pick det(B) not an n-th power mod p.
        g_n = math.gcd(n, p - 1)
        if g_n > 1:
            non_nth = 2
            while pow(non_nth, (p - 1) // g_n, p) == 1:
                non_nth += 1
            B_gl = [row[:] for row in B]
            B_gl[0] = [(x * non_nth) % p for x in B_gl[0]]
            S_gl = apply_tensor_action(T, A, B_gl, C, p)
            t0 = time.time()
            dec_gl, info_gl = decide_ti_sl_nxnx3(T, S_gl, p, rng)
            dt = time.time() - t0
            print(f"  [Test 2: GL-only NO]          dec={dec_gl} (expected False) time={dt:.2f}s  info={info_gl}")
            assert dec_gl is False and info_gl["pgl3_isos_found"] >= 1 and info_gl["strict_matches"] >= 1
        else:
            # When gcd(n, p-1) == 1, scale C by a non-cube if 3 | (p-1), or scale A so detA*detB*detC != 1?
            # Wait: for gcd(3, n) = 1, alpha is uniquely determined by alpha^3 = detC^{-1} and alpha^n = detA*detB,
            # so any mismatch (detA*detB)^3 != (detC)^{-n} makes it GL-equivalent but NOT SL-equivalent!
            A_gl = [row[:] for row in A]
            A_gl[0] = [(x * 2) % p for x in A_gl[0]]  # detA = 2, detB = 1, detC = 1 -> 2^3 = 8 != 1
            S_gl = apply_tensor_action(T, A_gl, B, C, p)
            t0 = time.time()
            dec_gl, info_gl = decide_ti_sl_nxnx3(T, S_gl, p, rng)
            dt = time.time() - t0
            print(f"  [Test 2: GL-only NO]          dec={dec_gl} (expected False) time={dt:.2f}s  info={info_gl}")
            assert dec_gl is False and info_gl["pgl3_isos_found"] >= 1 and info_gl["strict_matches"] >= 1

        # Test 3: Transpose NO-instance (S = (A, B, C) . T^T, same determinantal curve!)
        T_trans = [mat_transpose(M) for M in T]
        S_trans = apply_tensor_action(T_trans, A, B, C, p)
        t0 = time.time()
        dec_tr, info_tr = decide_ti_sl_nxnx3(T, S_trans, p, rng)
        dt = time.time() - t0
        print(f"  [Test 3: Transpose NO]        dec={dec_tr} (expected False) time={dt:.2f}s  info={info_tr}")
        assert dec_tr is False and info_tr["pgl3_isos_found"] >= 1 and info_tr["strict_matches"] == 0

        # Test 4: Independent random NO-instance
        S_rand = [[[rng.randrange(p) for _ in range(n)] for _ in range(n)] for _ in range(3)]
        t0 = time.time()
        dec_rd, info_rd = decide_ti_sl_nxnx3(T, S_rand, p, rng)
        dt = time.time() - t0
        print(f"  [Test 4: Random NO]           dec={dec_rd} (expected False) time={dt:.2f}s  info={info_rd}")
        assert dec_rd is False and info_rd["pgl3_isos_found"] == 0

    print("\nALL TESTS PASSED SUCCESSFULLY!")

if __name__ == "__main__":
    run_tests()
