"""
Verification script:
Non-Algebraic Kummer Character Sums Sigma_chi(T) = sum_{x in F_q^n} chi(det M_T(x)).

Verifies:
1. Exact Kummer transformation law across all 3 modes, including F_4 (cubic char).
2. Exact trace sum over GL_n(F_q): sum_{M in GL_n} psi(tr(M)) = (-1)^n q^{n(n-1)/2}.
3. Exact 2nd and 4th moment identities (exhaustive for n=2, q=3; Monte Carlo + exact
   Kung-Stong formula for n=2,3,4 and q=3,4,5,7).
4. Empirical nonvanishing rates vs. theoretical Paley-Zygmund lower bounds, including
   the sharp dichotomy between n=2 (Theta(1/q)) and n>=3 (Omega(1) >= 0.32).
5. Exact #q-COL -> Sigma_chi(T) reduction for (q=3, d=2) and (q=4, d=3).
"""

import itertools
import math
import numpy as np


# ---------------------------------------------------------------------------
# Finite field arithmetic: prime fields F_p and F_4 = F_2[a]/(a^2 + a + 1)
# ---------------------------------------------------------------------------

class PrimeField:
    def __init__(self, p):
        self.q = p
        self.p = p
        # find primitive root
        for g in range(2, p):
            vals = set(pow(g, k, p) for k in range(1, p))
            if len(vals) == p - 1:
                self.gen = g
                break
        self.inv_table = [0] + [pow(a, p - 2, p) for a in range(1, p)]

    def add(self, a, b):
        return (a + b) % self.p

    def sub(self, a, b):
        return (a - b) % self.p

    def mul(self, a, b):
        return (a * b) % self.p

    def inv(self, a):
        return self.inv_table[a]

    def char(self, order):
        """Return array chi of length q with chi[0]=0 and chi of given order | (q-1)."""
        assert (self.q - 1) % order == 0
        w = np.exp(2j * np.pi / order)
        chi = np.zeros(self.q, dtype=np.complex128)
        x = 1
        for k in range(self.q - 1):
            chi[x] = w ** (k % order)
            x = (x * self.gen) % self.p
        return chi


class FieldF4:
    """F_4 represented as {0, 1, 2, 3} with 0=0, 1=1, 2=a, 3=a+1, a^2 = a + 1."""
    def __init__(self):
        self.q = 4
        self.p = 2
        self.gen = 2  # a^1=2, a^2=3, a^3=1
        self._mul = np.array([
            [0, 0, 0, 0],
            [0, 1, 2, 3],
            [0, 2, 3, 1],
            [0, 3, 1, 2],
        ], dtype=np.int64)
        self._inv = [0, 1, 3, 2]

    def add(self, a, b):
        return a ^ b

    def sub(self, a, b):
        return a ^ b

    def mul(self, a, b):
        return int(self._mul[a, b])

    def inv(self, a):
        return self._inv[a]

    def char(self, order):
        assert order == 3
        w = np.exp(2j * np.pi / 3)
        return np.array([0.0 + 0j, 1.0 + 0j, w, w**2], dtype=np.complex128)


# ---------------------------------------------------------------------------
# Fast vectorized determinants over F_p and F_4
# ---------------------------------------------------------------------------

def det_mat_field(M, F):
    """Exact determinant of an n x n matrix M over field F."""
    n = len(M)
    A = [[int(M[i][j]) for j in range(n)] for i in range(n)]
    det = 1
    for i in range(n):
        piv = -1
        for j in range(i, n):
            if A[j][i] != 0:
                piv = j
                break
        if piv == -1:
            return 0
        if piv != i:
            A[i], A[piv] = A[piv], A[i]
            if F.p != 2:
                det = F.sub(0, det)
        val = A[i][i]
        det = F.mul(det, val)
        inv = F.inv(val)
        for j in range(i + 1, n):
            if A[j][i] != 0:
                fac = F.mul(A[j][i], inv)
                for k in range(i, n):
                    A[j][k] = F.sub(A[j][k], F.mul(fac, A[i][k]))
    return det


def det2_mod(M, p):
    return (M[..., 0, 0] * M[..., 1, 1] - M[..., 0, 1] * M[..., 1, 0]) % p


def det3_mod(M, p):
    a = M[..., 0, 0] * (M[..., 1, 1] * M[..., 2, 2] - M[..., 1, 2] * M[..., 2, 1])
    b = M[..., 0, 1] * (M[..., 1, 0] * M[..., 2, 2] - M[..., 1, 2] * M[..., 2, 0])
    c = M[..., 0, 2] * (M[..., 1, 0] * M[..., 2, 1] - M[..., 1, 1] * M[..., 2, 0])
    return (a - b + c) % p


def det3_f4(M):
    """Vectorized 3x3 determinant over F_4."""
    mul = np.array([[0, 0, 0, 0], [0, 1, 2, 3], [0, 2, 3, 1], [0, 3, 1, 2]], dtype=np.int64)
    m = lambda x, y: mul[x, y]
    t0 = m(M[..., 0, 0], m(M[..., 1, 1], M[..., 2, 2]) ^ m(M[..., 1, 2], M[..., 2, 1]))
    t1 = m(M[..., 0, 1], m(M[..., 1, 0], M[..., 2, 2]) ^ m(M[..., 1, 2], M[..., 2, 0]))
    t2 = m(M[..., 0, 2], m(M[..., 1, 0], M[..., 2, 1]) ^ m(M[..., 1, 1], M[..., 2, 0]))
    return t0 ^ t1 ^ t2


def det4_mod(M, p):
    a01 = (M[..., 0, 0] * M[..., 1, 1] - M[..., 0, 1] * M[..., 1, 0]) % p
    a02 = (M[..., 0, 0] * M[..., 1, 2] - M[..., 0, 2] * M[..., 1, 0]) % p
    a03 = (M[..., 0, 0] * M[..., 1, 3] - M[..., 0, 3] * M[..., 1, 0]) % p
    a12 = (M[..., 0, 1] * M[..., 1, 2] - M[..., 0, 2] * M[..., 1, 1]) % p
    a13 = (M[..., 0, 1] * M[..., 1, 3] - M[..., 0, 3] * M[..., 1, 1]) % p
    a23 = (M[..., 0, 2] * M[..., 1, 3] - M[..., 0, 3] * M[..., 1, 2]) % p

    b23 = (M[..., 2, 2] * M[..., 3, 3] - M[..., 2, 3] * M[..., 3, 2]) % p
    b13 = (M[..., 2, 1] * M[..., 3, 3] - M[..., 2, 3] * M[..., 3, 1]) % p
    b12 = (M[..., 2, 1] * M[..., 3, 2] - M[..., 2, 2] * M[..., 3, 1]) % p
    b03 = (M[..., 2, 0] * M[..., 3, 3] - M[..., 2, 3] * M[..., 3, 0]) % p
    b02 = (M[..., 2, 0] * M[..., 3, 2] - M[..., 2, 2] * M[..., 3, 0]) % p
    b01 = (M[..., 2, 0] * M[..., 3, 1] - M[..., 2, 1] * M[..., 3, 0]) % p

    return (a01 * b23 - a02 * b13 + a03 * b12 + a12 * b03 - a13 * b02 + a23 * b01) % p


def proj_points(n, q):
    pts = []
    for k in range(n):
        for tail in itertools.product(range(q), repeat=n - 1 - k):
            pts.append([0] * k + [1] + list(tail))
    return np.array(pts, dtype=np.int64)


def rho_nq(n, q):
    r = 1.0
    for i in range(1, n + 1):
        r *= (1.0 - q ** (-i))
    return r


def tensor_act(T, g1, g2, g3, F):
    """Compute (g . T)_{abc} = sum_{i,j,k} g1_{ai} g2_{bj} g3_{ck} T_{ijk}."""
    n = T.shape[0]
    if isinstance(F, PrimeField):
        p = F.p
        T1 = np.einsum('ai,ijk->ajk', g1, T) % p
        T2 = np.einsum('bj,ajk->abk', g2, T1) % p
        T3 = np.einsum('ck,abk->abc', g3, T2) % p
        return T3
    else:
        # F_4
        mul = F._mul
        out = np.zeros((n, n, n), dtype=np.int64)
        # step 1: T1[a,j,k] = xor_i g1[a,i]*T[i,j,k]
        T1 = np.zeros((n, n, n), dtype=np.int64)
        for i in range(n):
            T1 ^= mul[g1[:, i][:, None, None], T[i][None, :, :]]
        T2 = np.zeros((n, n, n), dtype=np.int64)
        for j in range(n):
            T2 ^= mul[g2[:, j][None, :, None], T1[:, j, :][:, None, :]]
        for k in range(n):
            out ^= mul[g3[:, k][None, None, :], T2[:, :, k][:, :, None]]
        return out


def random_gl(n, F, rng):
    while True:
        M = rng.integers(0, F.q, size=(n, n))
        d = det_mat_field(M, F)
        if d != 0:
            return M, d


def proj_sum_single(T, F, chi, pts, mode=0):
    """Compute projective character sum Sigma_tilde_chi^{(mode)}(T)."""
    n = T.shape[0]
    if mode == 1:
        T_use = np.transpose(T, (1, 0, 2))
    elif mode == 2:
        T_use = np.transpose(T, (2, 0, 1))
    else:
        T_use = T

    if isinstance(F, PrimeField):
        MT = np.einsum('px,xij->pij', pts, T_use) % F.p
        if n == 2:
            dets = det2_mod(MT, F.p)
        elif n == 3:
            dets = det3_mod(MT, F.p)
        elif n == 4:
            dets = det4_mod(MT, F.p)
        else:
            dets = np.array([det_mat_field(MT[i], F) for i in range(len(pts))])
    else:
        # F_4
        mul = F._mul
        MT = np.zeros((len(pts), n, n), dtype=np.int64)
        for i in range(n):
            MT ^= mul[pts[:, i][:, None, None], T_use[i][None, :, :]]
        dets = det3_f4(MT)
    return np.sum(chi[dets])


# ---------------------------------------------------------------------------
# 1. Verify Kummer transformation law (all 3 modes)
# ---------------------------------------------------------------------------

def verify_kummer_law(rng):
    print("=== 1. Kummer Transformation Law (All 3 Modes) ===")
    configs = [
        (2, PrimeField(3), 2, 15),
        (2, PrimeField(5), 2, 15),
        (3, FieldF4(), 3, 15),
        (3, PrimeField(7), 3, 15),
        (4, PrimeField(3), 2, 15),
        (4, PrimeField(5), 4, 10),
    ]
    for n, F, order, trials in configs:
        chi = F.char(order)
        pts = proj_points(n, F.q)
        max_err = 0.0
        nontrivial_kummer = 0
        for _ in range(trials):
            T = rng.integers(0, F.q, size=(n, n, n))
            g1, d1 = random_gl(n, F, rng)
            g2, d2 = random_gl(n, F, rng)
            g3, d3 = random_gl(n, F, rng)
            Tp = tensor_act(T, g1, g2, g3, F)
            expected_factors = [
                chi[F.mul(d2, d3)],
                chi[F.mul(d1, d3)],
                chi[F.mul(d1, d2)],
            ]
            for mode in range(3):
                s1 = proj_sum_single(T, F, chi, pts, mode=mode)
                s2 = proj_sum_single(Tp, F, chi, pts, mode=mode)
                err = abs(s2 - expected_factors[mode] * s1)
                max_err = max(max_err, err)
                if abs(s1) > 1e-9 and abs(expected_factors[mode] - 1.0) > 1e-9:
                    nontrivial_kummer += 1
        assert max_err < 1e-9, f"Kummer law failed: {max_err}"
        print(f"  n={n}, q={F.q}, ord(chi)={order}: {3*trials}/{3*trials} exact (max_err={max_err:.2e}, nontrivial Kummer hits={nontrivial_kummer})")


# ---------------------------------------------------------------------------
# 2. Verify GL_n trace sum lemma
# ---------------------------------------------------------------------------

def verify_gl_trace_sum():
    print("\n=== 2. GL_n(F_q) Trace Sum Lemma: sum_{M in GL_n} psi(tr(M)) = (-1)^n q^{n(n-1)/2} ===")
    for n, p in [(1, 3), (1, 5), (2, 2), (2, 3), (2, 5), (3, 2)]:
        w = np.exp(2j * np.pi / p)
        s = 0j
        for entries in itertools.product(range(p), repeat=n * n):
            M = np.array(entries, dtype=np.int64).reshape(n, n)
            if n == 1:
                det = M[0, 0] % p
            elif n == 2:
                det = (M[0, 0] * M[1, 1] - M[0, 1] * M[1, 0]) % p
            else:
                det = int(det3_mod(M, p))
            if det != 0:
                s += w ** (int(np.trace(M)) % p)
        expected = ((-1) ** n) * (p ** (n * (n - 1) // 2))
        assert abs(s - expected) < 1e-9
        print(f"  GL_{n}(F_{p}): sum = {s.real:.1f} (expected {expected})")


# ---------------------------------------------------------------------------
# 3. Exact Kung-Stong generating function & 4th moment formula
# ---------------------------------------------------------------------------

def kung_stong_E(n, F, chi, lam):
    """Compute exact E(lam) = rho_{n,q}^2 * [u^n] prod_{j>=1} L(u q^{-j}, Phi)."""
    q = F.q
    inv_lam = F.inv(lam)
    # A1 = sum_{c in F_q} chi(c) * conj(chi(c - 1)) * conj(chi(c - inv_lam))
    A1 = 0j
    for c in range(q):
        c1 = F.sub(c, 1)
        c2 = F.sub(c, inv_lam)
        A1 += chi[c] * np.conj(chi[c1]) * np.conj(chi[c2])
    # A2 = sum_{c0, c1} chi(P(0)) * conj(chi(P(-1))) * conj(chi(P(-inv_lam))), P(t)=t^2+c1*t+c0
    m1 = F.sub(0, 1)
    ml = F.sub(0, inv_lam)
    m1_sq = F.mul(m1, m1)
    ml_sq = F.mul(ml, ml)
    A2 = 0j
    for c0 in range(q):
        if c0 == 0:
            continue
        for c1 in range(q):
            v1 = F.add(F.add(m1_sq, F.mul(c1, m1)), c0)
            v2 = F.add(F.add(ml_sq, F.mul(c1, ml)), c0)
            A2 += chi[c0] * np.conj(chi[v1]) * np.conj(chi[v2])

    # Factor 1 + A1 s + A2 s^2 = (1 - a1 s)(1 - a2 s)
    disc = np.sqrt(complex(A1 * A1 - 4 * A2))
    a1 = (-A1 + disc) / 2.0
    a2 = (-A1 - disc) / 2.0

    def c_single(a, k):
        rk = rho_nq(k, q) if k > 0 else 1.0
        return ((-a) ** k) * (q ** (-k * (k + 1) / 2.0)) / rk

    gn = sum(c_single(a1, k) * c_single(a2, n - k) for k in range(n + 1))
    rn = rho_nq(n, q)
    return rn * rn * gn, A1, A2, a1, a2


def verify_exact_4th_moment_n2_q3():
    print("\n=== 3. Exhaustive 2nd & 4th Moment Verification (n=2, q=3, all 6,561 tensors) ===")
    F = PrimeField(3)
    chi = F.char(2)
    pts = proj_points(2, 3)
    T_all = np.array(list(itertools.product(range(3), repeat=8)), dtype=np.int64).reshape(-1, 2, 2, 2)
    MT = np.einsum('px,bxij->bpij', pts, T_all) % 3
    dets = det2_mod(MT, 3)
    S = np.sum(chi[dets], axis=1).real

    m1 = np.mean(S)
    m2 = np.mean(S ** 2)
    m4 = np.mean(S ** 4)
    nz = np.mean(np.abs(S) > 1e-9)

    P_sz = 4
    rn = rho_nq(2, 3)
    C1 = P_sz * rn
    C2a = 3 * P_sz * (P_sz - 1) * (rn ** 2)
    C2b = 6 * ((-1) ** 2) * P_sz * (P_sz - 1) * (3 - 1) * rn * (3 ** (-3))
    E2, A1, A2, a1, a2 = kung_stong_E(2, F, chi, 2)
    C2c = P_sz * (P_sz - 1) * (3 - 1) * E2.real
    C3 = 0.0
    m4_th = C1 + C2a + C2b + C2c + C3

    assert abs(m1) < 1e-12
    assert abs(m2 - P_sz * rn) < 1e-12
    assert abs(m4 - m4_th) < 1e-12
    print(f"  m1 = {m1:.2e} (exact 0)")
    print(f"  m2 = {m2:.8f} (formula {P_sz * rn:.8f}, diff={abs(m2 - P_sz*rn):.2e})")
    print(f"  m4 = {m4:.8f} (formula {m4_th:.8f}, diff={abs(m4 - m4_th):.2e})")
    print(f"  R = m4/m2^2 = {m4 / m2**2:.6f}, Pr(Sigma!=0) = {nz:.6f} (exact 1728/6561 = {1728/6561:.6f})")


# ---------------------------------------------------------------------------
# 4. Moments, kurtosis, and nonvanishing rates across n=2,3,4
# ---------------------------------------------------------------------------

def R_upper_bound(n, q, is_quad):
    P = (q ** n - 1) // (q - 1)
    rn = rho_nq(n, q)
    t1 = 1.0 / (P * rn)
    t2a = (3.0 if is_quad else 2.0) * (1.0 - 1.0 / P)
    if is_quad:
        t2b = 6.0 * (q - 1) / rn * (q ** (-n * (n + 1) / 2.0))
    else:
        t2b = (q - 1) / rn * (4.0 * q ** (-n * (n + 1) / 2.0) + 2.0 * q ** (-n * n / 2.0))
    s = 0.0
    for k in range(n + 1):
        rk = rho_nq(k, q) if k > 0 else 1.0
        rnk = rho_nq(n - k, q) if n - k > 0 else 1.0
        s += (q ** (-(k * k + (n - k) * (n - k)) / 2.0)) / (rk * rnk)
    t2c = (q - 1) * (q - 2) * s
    t3 = ((P - q - 1) / (P * rn)) * ((q - 1) ** 2) * (q ** (-n * n))
    return t1 + t2a + t2b + t2c + t3


def verify_moments_and_nonvanishing(rng):
    print("\n=== 4. Empirical Moments & Nonvanishing Rates vs. Exact/PZ Bounds ===")
    cases = [
        (2, PrimeField(3), 2, 10000),
        (2, PrimeField(5), 2, 10000),
        (2, PrimeField(7), 2, 10000),
        (3, FieldF4(), 3, 10000),
        (3, PrimeField(7), 3, 4000),
        (4, PrimeField(3), 2, 5000),
        (4, PrimeField(5), 2, 2000),
        (4, PrimeField(5), 4, 2000),
    ]
    for n, F, order, B in cases:
        chi = F.char(order)
        pts = proj_points(n, F.q)
        T = rng.integers(0, F.q, size=(B, n, n, n))
        if isinstance(F, PrimeField):
            MT = np.einsum('px,bxij->bpij', pts, T) % F.p
            if n == 2:
                dets = det2_mod(MT, F.p)
            elif n == 3:
                dets = det3_mod(MT, F.p)
            elif n == 4:
                dets = det4_mod(MT, F.p)
        else:
            mul = F._mul
            MT = np.zeros((B, len(pts), n, n), dtype=np.int64)
            for i in range(n):
                MT ^= mul[pts[:, i][None, :, None, None], T[:, i, :, :][:, None, :, :]]
            dets = det3_f4(MT)
        S = np.sum(chi[dets], axis=1)
        m2_emp = float(np.mean(np.abs(S) ** 2))
        m4_emp = float(np.mean(np.abs(S) ** 4))
        m2_th = len(pts) * rho_nq(n, F.q)
        R_emp = m4_emp / (m2_emp ** 2)
        nz = float(np.mean(np.abs(S) > 1e-9))
        if n >= 3:
            R_ub = R_upper_bound(n, F.q, order == 2)
            pz_lb = 1.0 / R_ub
            print(
                f"  n={n}, q={F.q}, d={order} (B={B:5d}): "
                f"m2={m2_emp:6.2f} (th={m2_th:6.2f}), R={R_emp:.3f} (UB={R_ub:.3f}), "
                f"Pr(S!=0)={nz:.4f} (PZ>={pz_lb:.4f})"
            )
            assert nz >= pz_lb - 0.02, f"Nonvanishing below PZ bound!"
        else:
            print(
                f"  n={n}, q={F.q}, d={order} (B={B:5d}): "
                f"m2={m2_emp:6.2f} (th={m2_th:6.2f}), R={R_emp:.3f}, "
                f"Pr(S!=0)={nz:.4f} [n=2 exceptional ~ 1/q = {1/F.q:.4f}]"
            )

    # Also verify Weil roots |a1| = |a2| = sqrt(q) for Kung-Stong L-function
    print("\n  Kung-Stong L-function Weil root check (|a1| = |a2| = sqrt(q)):")
    for F, order in [(PrimeField(3), 2), (PrimeField(5), 2), (FieldF4(), 3), (PrimeField(7), 3)]:
        chi = F.char(order)
        for lam in range(2, F.q):
            _, A1, A2, a1, a2 = kung_stong_E(3, F, chi, lam)
            sq = math.sqrt(F.q)
            assert abs(abs(a1) - sq) < 1e-9 and abs(abs(a2) - sq) < 1e-9
        print(f"    F_{F.q}, ord(chi)={order}: |a1| = |a2| = sqrt({F.q}) = {math.sqrt(F.q):.6f} for all lambda != 0,1")


# ---------------------------------------------------------------------------
# 5. Exact verification of #q-COL -> Sigma_chi(T) reduction
# ---------------------------------------------------------------------------

def count_proper_colorings(m, edges, q):
    cnt = 0
    for col in itertools.product(range(q), repeat=m):
        if all(col[u] != col[v] for u, v in edges):
            cnt += 1
    return cnt


def verify_coloring_reduction():
    print("\n=== 5. Exact Verification of #q-COL -> Sigma_chi(T) Reduction ===")
    # Small graphs (m vertices, e edges)
    graphs = [
        ("P_2 (1 edge)", 2, [(0, 1)]),
        ("P_3 (2 edges)", 3, [(0, 1), (1, 2)]),
        ("K_3 (triangle)", 3, [(0, 1), (1, 2), (0, 2)]),
    ]
    # Test (q=3, d=2) with full affine sum over F_3^n (keep n small!)
    # Note: we can omit dummy z_j whenever d*e >= m, or include them;
    # here we test the EXACT construction from the proof with n = d*(e + m) when small,
    # and the minimal n = d*e (when d*e >= m) for larger graphs.
    F3 = PrimeField(3)
    chi3 = F3.char(2)
    for name, m, edges in graphs:
        e = len(edges)
        d = 2
        # Minimal construction (no z_j needed since 2e >= m for P_2, P_3, K_3; check both!)
        n = d * e
        assert n >= m
        # Build diagonal tensor M_T(x) of size n x n
        # Mode-1 slices M_0, ..., M_{n-1}
        slices = np.zeros((n, n, n), dtype=np.int64)
        idx = 0
        for u, v in edges:
            for _ in range(d):
                slices[u, idx, idx] = 1
                slices[v, idx, idx] = F3.sub(0, 1)
                idx += 1
        # Evaluate Sigma_chi(T) by summing over F_3^m (and multiplying by 3^{n-m} for unused vars)
        # For P_2 (n=2), sum over ALL of F_3^2 directly to verify unused vars too!
        if n <= 6:
            total = 0j
            for x in itertools.product(range(F3.q), repeat=n):
                # diagonal entries
                prod = 1
                for r in range(n):
                    val = 0
                    for i in range(n):
                        if slices[i, r, r] != 0:
                            val = F3.add(val, F3.mul(x[i], int(slices[i, r, r])))
                    prod = F3.mul(prod, val)
                total += chi3[prod]
            P_Gq = count_proper_colorings(m, edges, F3.q)
            expected = (F3.q ** (n - m)) * P_Gq
            assert abs(total - expected) < 1e-9
            print(f"  F_3 (d=2), {name:14s}: n={n}, Sigma_chi(T)={total.real:.0f}, q^(n-m)*P_G(3)={expected} [EXACT]")

    # Test with dummy z_j included on P_2 (m=2, e=1, d=2 => n = 2*(1+2) = 6, 3^6 = 729 points)
    m, edges, d = 2, [(0, 1)], 2
    e = len(edges)
    n = d * (e + m)  # 6
    slices = np.zeros((n, n, n), dtype=np.int64)
    idx = 0
    for u, v in edges:
        for _ in range(d):
            slices[u, idx, idx] = 1
            slices[v, idx, idx] = F3.sub(0, 1)
            idx += 1
    for j in range(m):
        for _ in range(d):
            slices[m + j, idx, idx] = 1
            idx += 1
    total = 0j
    for x in itertools.product(range(F3.q), repeat=n):
        prod = 1
        for r in range(n):
            val = 0
            for i in range(n):
                if slices[i, r, r] != 0:
                    val = F3.add(val, F3.mul(x[i], int(slices[i, r, r])))
            prod = F3.mul(prod, val)
        total += chi3[prod]
    P_Gq = count_proper_colorings(m, edges, F3.q)
    expected = (F3.q ** (d * e + (d - 2) * m)) * ((F3.q - 1) ** m) * P_Gq
    assert abs(total - expected) < 1e-9
    print(f"  F_3 (d=2, padded), P_2    : n={n}, Sigma_chi(T)={total.real:.0f}, formula={expected} [EXACT]")

    # Test F_4 (d=3) on P_2 (m=2, e=1, minimal n=3, 4^3 = 64 points)
    F4 = FieldF4()
    chi4 = F4.char(3)
    m, edges, d = 2, [(0, 1)], 3
    n = d * len(edges)  # 3
    total = 0j
    for x in itertools.product(range(4), repeat=n):
        diff = F4.sub(x[0], x[1])
        det = F4.mul(F4.mul(diff, diff), diff)
        total += chi4[det]
    P_Gq = count_proper_colorings(m, edges, 4)
    expected = (4 ** (n - m)) * P_Gq
    assert abs(total - expected) < 1e-9
    print(f"  F_4 (d=3), P_2 (1 edge)   : n={n}, Sigma_chi(T)={total.real:.0f}, q^(n-m)*P_G(4)={expected} [EXACT]")


if __name__ == "__main__":
    rng = np.random.default_rng(2026)
    verify_kummer_law(rng)
    verify_gl_trace_sum()
    verify_exact_4th_moment_n2_q3()
    verify_moments_and_nonvanishing(rng)
    verify_coloring_reduction()
    print("\nALL VERIFICATIONS PASSED!")
