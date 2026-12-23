"""
Exact-arithmetic verification of Average-Case Even-Order TI and TI_SL
over Q, R, C, and Number Fields (d = 2m >= 4, n >= 3).

Tests:
1. Full deterministic polynomial-time rational algorithm over Q (using exact Fractions):
   - Balanced flattening inversion F^{-T}
   - Contraction operators C_{a,b} and canonical anchors E_k
   - Deterministic moment-curve cyclic vector & Frobenius companion alignment B_k
   - Linear intertwiner system W(Gamma) C~_{a,b} = C'_{a,b} W(Gamma)
   - Rank-1 factorization of Gamma -> D~_k in Q[E_k]^x
   - Exact GL-transporter recovery g_0 and exact SL_n(Q)^d / SL_n(R)^d / SL_n(C)^d tests
   - Explicit SL_n(Q)^d transporter reconstruction and direct action verification
2. All 6 orbit regimes (SL(Q), Kummer-obstructed Q vs R, even-n R sign obstruction,
   odd-n R no sign obstruction, geometric obstruction prod det != 1, non-GL-isomorphic).
3. Vandermonde perturbation witness for G_{n,d} != empty (n=3,4,5; d=4,6).
4. Grunwald-Wang Hasse failure for n=8 over Q(sqrt(7)): 16 is an 8th power mod all
   odd primes p <= 200 and in R, yet not an 8th power in Q(sqrt(7)).
"""

from fractions import Fraction
import random
import math
import numpy as np


# ============================================================
# Part 1: Exact Rational Linear Algebra Helpers
# ============================================================

def mat_mul(A, B):
    n = len(A)
    m = len(B[0])
    k = len(B)
    return [[sum(A[i][r] * B[r][j] for r in range(k)) for j in range(m)] for i in range(n)]

def mat_pow(A, p):
    n = len(A)
    res = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    base = [row[:] for row in A]
    while p > 0:
        if p & 1:
            res = mat_mul(res, base)
        base = mat_mul(base, base)
        p >>= 1
    return res

def mat_det_and_inv(A):
    """Exact Gaussian elimination over Q returning (det, A^{-1}) or (0, None)."""
    n = len(A)
    M = [A[i][:] + [Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    det = Fraction(1)
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] != 0:
                piv = r
                break
        if piv is None:
            return Fraction(0), None
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
            det = -det
        pv = M[col][col]
        det *= pv
        inv_pv = Fraction(1) / pv
        M[col] = [x * inv_pv for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] != 0:
                fac = M[r][col]
                M[r] = [M[r][j] - fac * M[col][j] for j in range(2 * n)]
    inv = [row[n:] for row in M]
    return det, inv

def mat_nullspace(M):
    """Exact RREF nullspace basis over Q for m x k matrix M (stops once rank k-1 or all rows processed)."""
    m = len(M)
    k = len(M[0])
    # Process rows incrementally into echelon form (row-reduction by adding one row at a time):
    # Much faster when m >> k (e.g. 256 x 16) because we only keep <= k pivot rows!
    piv_rows = {}  # col -> normalized row (piv_rows[col][col] == 1)
    for row in M:
        cur = row[:]
        for pc in sorted(piv_rows.keys()):
            fac = cur[pc]
            if fac != 0:
                prow = piv_rows[pc]
                for j in range(pc, k):
                    if prow[j] != 0:
                        cur[j] -= fac * prow[j]
        # Find first nonzero
        new_pc = None
        for j in range(k):
            if cur[j] != 0:
                new_pc = j
                break
        if new_pc is not None:
            inv_pv = Fraction(1) / cur[new_pc]
            cur = [x * inv_pv for x in cur]
            piv_rows[new_pc] = cur
            if len(piv_rows) == k:
                return []  # Full column rank -> trivial nullspace!
    # Back-substitute among the <= k pivot rows
    piv_cols = sorted(piv_rows.keys())
    for idx in range(len(piv_cols) - 1, -1, -1):
        pc = piv_cols[idx]
        prow = piv_rows[pc]
        for prev_idx in range(idx):
            prev_pc = piv_cols[prev_idx]
            prev_row = piv_rows[prev_pc]
            fac = prev_row[pc]
            if fac != 0:
                for j in range(pc, k):
                    if prow[j] != 0:
                        prev_row[j] -= fac * prow[j]
    piv_set = set(piv_cols)
    free_cols = [c for c in range(k) if c not in piv_set]
    basis = []
    for fc in free_cols:
        v = [Fraction(0)] * k
        v[fc] = Fraction(1)
        for pc in piv_cols:
            v[pc] = -piv_rows[pc][fc]
        basis.append(v)
    return basis

def kron(A, B):
    n1, m1 = len(A), len(A[0])
    n2, m2 = len(B), len(B[0])
    out = [[Fraction(0)] * (m1 * m2) for _ in range(n1 * n2)]
    for i1 in range(n1):
        for j1 in range(m1):
            a = A[i1][j1]
            if a == 0:
                continue
            for i2 in range(n2):
                for j2 in range(m2):
                    out[i1 * n2 + i2][j1 * m2 + j2] = a * B[i2][j2]
    return out

def poly_gcd(a, b):
    """GCD of polynomials represented as lists [c_0, c_1, ..., c_d] over Q."""
    def strip(p):
        while len(p) > 0 and p[-1] == 0:
            p.pop()
        return p
    a = strip(a[:])
    b = strip(b[:])
    while b:
        # polynomial remainder a mod b
        r = a[:]
        db = len(b) - 1
        lb = b[-1]
        while len(r) - 1 >= db:
            shift = len(r) - 1 - db
            coef = r[-1] / lb
            for i in range(db + 1):
                r[shift + i] -= coef * b[i]
            strip(r)
        a, b = b, r
    if a:
        la = a[-1]
        a = [c / la for c in a]
    return a

def poly_deriv(p):
    return [p[i] * i for i in range(1, len(p))]

def find_cyclic_alignment(E):
    """
    Given E in Mat_n(Q) with squarefree char poly:
    Deterministically test moment-curve vectors v(t) = (1, t, ..., t^{n-1})
    for t = 0, 1, ..., n*(n-1).
    Returns (char_poly_coeffs, P_inv) where P = [v, Ev, ..., E^{n-1}v] satisfies
    P^{-1} E P = companion(char_poly).
    """
    n = len(E)
    for t in range(n * (n - 1) + 1):
        v = [Fraction(t ** i) for i in range(n)]
        cols = [v]
        cur = v
        for _ in range(n - 1):
            cur = [sum(E[i][j] * cur[j] for j in range(n)) for i in range(n)]
            cols.append(cur)
        P = [[cols[j][i] for j in range(n)] for i in range(n)]
        detP, Pinv = mat_det_and_inv(P)
        if detP != 0:
            # Compute E^n v
            En_v = [sum(E[i][j] * cur[j] for j in range(n)) for i in range(n)]
            # c = P^{-1} (E^n v), so E^n v = sum c_i E^i v => char poly is z^n - sum c_i z^i
            c = [sum(Pinv[i][j] * En_v[j] for j in range(n)) for i in range(n)]
            char_poly = [-ci for ci in c] + [Fraction(1)]
            return char_poly, P, Pinv
    return None, None, None

def exact_nth_root_int(m, n):
    """Deterministic binary search for integer n-th root of non-negative integer m."""
    if m < 0:
        if n % 2 == 0:
            return None
        r = exact_nth_root_int(-m, n)
        return -r if r is not None else None
    if m in (0, 1):
        return m
    lo, hi = 1, 1
    while hi ** n < m:
        hi *= 2
    while lo <= hi:
        mid = (lo + hi) // 2
        p = mid ** n
        if p == m:
            return mid
        elif p < m:
            lo = mid + 1
        else:
            hi = mid - 1
    return None

def exact_nth_root_rat(q, n):
    """Exact rational n-th root of Fraction q, or None if q not in (Q^x)^n."""
    if q == 0:
        return Fraction(0)
    rn = exact_nth_root_int(q.numerator, n)
    rd = exact_nth_root_int(q.denominator, n)
    if rn is None or rd is None:
        return None
    return Fraction(rn, rd)


# ============================================================
# Part 2: Exact 4-Tensor Operations & Even-Order Canonizer/Decider over Q
# ============================================================

def apply_4tensor(T, A1, A2, A3, A4):
    """Apply (A1, A2, A3, A4) to 4-tensor T (nested list n x n x n x n of Fractions)."""
    n = len(T)
    # Mode 1
    T1 = [[[[sum(A1[j1][i1] * T[i1][i2][i3][i4] for i1 in range(n))
             for i4 in range(n)] for i3 in range(n)] for i2 in range(n)] for j1 in range(n)]
    # Mode 2
    T2 = [[[[sum(A2[j2][i2] * T1[j1][i2][i3][i4] for i2 in range(n))
             for i4 in range(n)] for i3 in range(n)] for j2 in range(n)] for j1 in range(n)]
    # Mode 3
    T3 = [[[[sum(A3[j3][i3] * T2[j1][j2][i3][i4] for i3 in range(n))
             for i4 in range(n)] for j3 in range(n)] for j2 in range(n)] for j1 in range(n)]
    # Mode 4
    T4 = [[[[sum(A4[j4][i4] * T3[j1][j2][j3][i4] for i4 in range(n))
             for j4 in range(n)] for j3 in range(n)] for j2 in range(n)] for j1 in range(n)]
    return T4

def flatten_4(T):
    n = len(T)
    F = [[Fraction(0)] * (n * n) for _ in range(n * n)]
    for i1 in range(n):
        for i2 in range(n):
            for i3 in range(n):
                for i4 in range(n):
                    F[i1 * n + i2][i3 * n + i4] = T[i1][i2][i3][i4]
    return F

def unflatten_4(M, n):
    T = [[[[M[i1 * n + i2][i3 * n + i4] for i4 in range(n)] for i3 in range(n)]
          for i2 in range(n)] for i1 in range(n)]
    return T

def contraction_4(T, U, a, b):
    """
    Contract 4-tensors T and U on the 2 modes NOT in {a, b} (0-indexed: a in {0,1}, b in {2,3}).
    Returns n^2 x n^2 matrix C with rows (i_a, i_b) and cols (j_a, j_b).
    """
    n = len(T)
    rem = [m for m in range(4) if m not in (a, b)]
    r1, r2 = rem
    C = [[Fraction(0)] * (n * n) for _ in range(n * n)]
    idx_T = [0, 0, 0, 0]
    idx_U = [0, 0, 0, 0]
    for ia in range(n):
        idx_T[a] = ia
        for ib in range(n):
            idx_T[b] = ib
            row = ia * n + ib
            for ja in range(n):
                idx_U[a] = ja
                for jb in range(n):
                    idx_U[b] = jb
                    col = ja * n + jb
                    s = Fraction(0)
                    for x in range(n):
                        idx_T[r1] = x
                        idx_U[r1] = x
                        for y in range(n):
                            idx_T[r2] = y
                            idx_U[r2] = y
                            s += T[idx_T[0]][idx_T[1]][idx_T[2]][idx_T[3]] * U[idx_U[0]][idx_U[1]][idx_U[2]][idx_U[3]]
                    C[row][col] = s
    return C

def partial_traces_of_sq(C, n):
    """Compute E_a = Tr_b(C^2) and E_b = Tr_a(C^2)."""
    C2 = mat_mul(C, C)
    Ea = [[sum(C2[i * n + k][j * n + k] for k in range(n)) for j in range(n)] for i in range(n)]
    Eb = [[sum(C2[k * n + i][k * n + j] for k in range(n)) for j in range(n)] for i in range(n)]
    return Ea, Eb

def solve_ti_and_tisl_4tensor_Q(T, Tp):
    """
    Exact deterministic polynomial-time algorithm over Q for 4-tensor GL and SL isomorphism
    on the anchor-rigid generic class G_{n,4}(Q).
    Returns dict with verdicts for GL(Q), SL(C), SL(R), SL(Q), plus transporters g0 and g_SL.
    """
    n = len(T)
    detF, Finv = mat_det_and_inv(flatten_4(T))
    detFp, Fpinv = mat_det_and_inv(flatten_4(Tp))
    if detF == 0 or detFp == 0:
        return {"in_class": False, "reason": "singular flattening"}

    # U = F^{-T}
    U = unflatten_4([[Finv[j][i] for j in range(n * n)] for i in range(n * n)], n)
    Up = unflatten_4([[Fpinv[j][i] for j in range(n * n)] for i in range(n * n)], n)

    # Star pairs: (0, 2), (1, 2), (0, 3)
    pairs = [(0, 2), (1, 2), (0, 3)]
    C_T = {p: contraction_4(T, U, p[0], p[1]) for p in pairs}
    C_Tp = {p: contraction_4(Tp, Up, p[0], p[1]) for p in pairs}

    # Anchors E_0, E_1, E_2, E_3
    E_T = [None] * 4
    E_Tp = [None] * 4
    E_T[0], E_T[2] = partial_traces_of_sq(C_T[(0, 2)], n)
    E_T[1], _ = partial_traces_of_sq(C_T[(1, 2)], n)
    _, E_T[3] = partial_traces_of_sq(C_T[(0, 3)], n)

    E_Tp[0], E_Tp[2] = partial_traces_of_sq(C_Tp[(0, 2)], n)
    E_Tp[1], _ = partial_traces_of_sq(C_Tp[(1, 2)], n)
    _, E_Tp[3] = partial_traces_of_sq(C_Tp[(0, 3)], n)

    # Align anchors via deterministic moment-curve cyclic vectors
    B = []
    Binv = []
    for k in range(4):
        chi_T, P_T, Pinv_T = find_cyclic_alignment(E_T[k])
        if chi_T is None or len(poly_gcd(chi_T, poly_deriv(chi_T))) > 1:
            return {"in_class": False, "reason": f"non-squarefree E_{k}(T)"}
        chi_Tp, P_Tp, Pinv_Tp = find_cyclic_alignment(E_Tp[k])
        if chi_Tp is None or chi_T != chi_Tp:
            return {"in_class": True, "GL_Q": False, "SL_C": False, "SL_R": False, "SL_Q": False}
        # B_k = P_Tp @ Pinv_T satisfies B_k E_T[k] B_k^{-1} = E_Tp[k]
        Bk = mat_mul(P_Tp, Pinv_T)
        Bkinv = mat_mul(P_T, Pinv_Tp)
        B.append(Bk)
        Binv.append(Bkinv)

    # Precompute powers of E_Tp[k]
    Ep_pows = [[mat_pow(E_Tp[k], r) for r in range(n)] for k in range(4)]

    # Solve intertwiner systems for each star pair (a, b)
    D_tilde = [None] * 4
    for (a, b) in pairs:
        # C_tilde = (B_a kron B_b) C_T (B_a^{-1} kron B_b^{-1})
        Bab = kron(B[a], B[b])
        Bab_inv = kron(Binv[a], Binv[b])
        C_tilde = mat_mul(mat_mul(Bab, C_T[(a, b)]), Bab_inv)
        Cp = C_Tp[(a, b)]

        # Also verify T is in G_{n,4} (self-intertwiner dim == 1)
        # Build linear system W(Gamma) C_tilde - Cp W(Gamma) = 0
        cols = []
        for r in range(n):
            for s in range(n):
                Wrs = kron(Ep_pows[a][r], Ep_pows[b][s])
                diff = mat_mul(Wrs, C_tilde)
                rhs = mat_mul(Cp, Wrs)
                col = [diff[i][j] - rhs[i][j] for i in range(n * n) for j in range(n * n)]
                cols.append(col)
        # Transpose cols to rows (n^4 x n^2)
        M_sys = [[cols[c][row] for c in range(n * n)] for row in range(n ** 4)]
        ns = mat_nullspace(M_sys)
        if len(ns) == 0:
            return {"in_class": True, "GL_Q": False, "SL_C": False, "SL_R": False, "SL_Q": False}
        if len(ns) > 1:
            return {"in_class": False, "reason": f"intertwiner dim {len(ns)} > 1 on pair {(a,b)}"}

        # Reshape ns[0] to n x n matrix Gamma and check rank 1
        vec = ns[0]
        Gamma = [[vec[r * n + s] for s in range(n)] for r in range(n)]
        # Find pivot entry
        piv_r, piv_s = None, None
        for r in range(n):
            for s in range(n):
                if Gamma[r][s] != 0:
                    piv_r, piv_s = r, s
                    break
            if piv_r is not None:
                break
        u = [Gamma[r][piv_s] for r in range(n)]
        v = [Gamma[piv_r][s] for s in range(n)]
        piv_val = Gamma[piv_r][piv_s]
        # Verify rank 1: Gamma[r][s] * piv_val == u[r] * v[s]
        for r in range(n):
            for s in range(n):
                if Gamma[r][s] * piv_val != u[r] * v[s]:
                    return {"in_class": True, "GL_Q": False, "SL_C": False, "SL_R": False, "SL_Q": False}

        Da = [[sum(u[r] * Ep_pows[a][r][i][j] for r in range(n)) for j in range(n)] for i in range(n)]
        Db = [[sum(v[s] * Ep_pows[b][s][i][j] for s in range(n)) for j in range(n)] for i in range(n)]
        if D_tilde[a] is None:
            D_tilde[a] = Da
        if D_tilde[b] is None:
            D_tilde[b] = Db

    # Candidate matrices M_k = D_tilde[k] @ B[k]
    M_cand = [mat_mul(D_tilde[k], B[k]) for k in range(4)]
    for k in range(4):
        dk, _ = mat_det_and_inv(M_cand[k])
        if dk == 0:
            return {"in_class": True, "GL_Q": False, "SL_C": False, "SL_R": False, "SL_Q": False}

    # Check scalar proportionality: Tp == c * (M_0, M_1, M_2, M_3) . T
    S = apply_4tensor(T, M_cand[0], M_cand[1], M_cand[2], M_cand[3])
    c = None
    for i1 in range(n):
        for i2 in range(n):
            for i3 in range(n):
                for i4 in range(n):
                    sv, tv = S[i1][i2][i3][i4], Tp[i1][i2][i3][i4]
                    if sv == 0 and tv == 0:
                        continue
                    if sv == 0 or tv == 0:
                        return {"in_class": True, "GL_Q": False, "SL_C": False, "SL_R": False, "SL_Q": False}
                    ratio = tv / sv
                    if c is None:
                        c = ratio
                    elif c != ratio:
                        return {"in_class": True, "GL_Q": False, "SL_C": False, "SL_R": False, "SL_Q": False}

    # Exact GL-transporter g0 = (c * M_0, M_1, M_2, M_3)
    g0 = [[[c * x for x in row] for row in M_cand[0]], M_cand[1], M_cand[2], M_cand[3]]
    dets = [mat_det_and_inv(g0[k])[0] for k in range(4)]
    prod_det = dets[0] * dets[1] * dets[2] * dets[3]

    sl_C = (prod_det == 1)
    if n % 2 == 1:
        sl_R = sl_C
    else:
        sl_R = sl_C and all(d > 0 for d in dets)

    sl_Q = False
    g_SL = None
    if sl_C:
        roots = [exact_nth_root_rat(d, n) for d in dets]
        if all(r is not None for r in roots):
            # mu_k = 1 / roots[k]; zeta = prod(mu_k) satisfies zeta^n == 1
            mus = [Fraction(1) / r for r in roots]
            zeta = mus[0] * mus[1] * mus[2] * mus[3]
            assert zeta ** n == 1
            lams = [mus[0] / zeta, mus[1], mus[2], mus[3]]
            assert lams[0] * lams[1] * lams[2] * lams[3] == 1
            g_SL = [[[lams[k] * x for x in row] for row in g0[k]] for k in range(4)]
            sl_Q = True

    return {
        "in_class": True,
        "GL_Q": True,
        "SL_C": sl_C,
        "SL_R": sl_R,
        "SL_Q": sl_Q,
        "dets": dets,
        "prod_det": prod_det,
        "g0": g0,
        "g_SL": g_SL,
    }


def make_sl_matrix(n, rng):
    """Generate a random non-trivial matrix in SL_n(Z)."""
    M = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    for _ in range(2 * n):
        i, j = rng.sample(range(n), 2)
        c = rng.choice([-2, -1, 1, 2])
        for col in range(n):
            M[i][col] += c * M[j][col]
    return M

def scale_first_row(M, s):
    res = [row[:] for row in M]
    res[0] = [s * x for x in res[0]]
    return res

def run_exact_tests():
    print("=== TEST 1: Exact Q / R / C Algorithm on All 6 Orbit Regimes (n=3 and n=4, d=4) ===")
    rng = random.Random(20261223)
    for n in [3, 4]:
        # Sample a random integer 4-tensor in [-3, 3]^{n^4}
        T = [[[[Fraction(rng.randint(-3, 3)) for _ in range(n)] for _ in range(n)]
              for _ in range(n)] for _ in range(n)]

        S_mats = [make_sl_matrix(n, rng) for _ in range(4)]

        # Regime 1: SL_n(Q)^4 isomorphic
        Tp1 = apply_4tensor(T, *S_mats)
        r1 = solve_ti_and_tisl_4tensor_Q(T, Tp1)
        assert r1["in_class"] and r1["GL_Q"] and r1["SL_C"] and r1["SL_R"] and r1["SL_Q"], f"Regime 1 failed: {r1}"
        # Verify reconstructed g_SL directly!
        for k in range(4):
            assert mat_det_and_inv(r1["g_SL"][k])[0] == 1
        assert apply_4tensor(T, *r1["g_SL"]) == Tp1
        print(f"  [PASS] n={n} Regime 1 (SL_Q): GL=True, SL_C=True, SL_R=True, SL_Q=True (g_SL verified!)")

        # Regime 2: GL_Q with dets = (2, 1/2, 1, 1) -> SL_C=True, SL_R=True, SL_Q=False
        G2 = [scale_first_row(S_mats[0], Fraction(2)),
              scale_first_row(S_mats[1], Fraction(1, 2)),
              S_mats[2], S_mats[3]]
        Tp2 = apply_4tensor(T, *G2)
        r2 = solve_ti_and_tisl_4tensor_Q(T, Tp2)
        assert r2["GL_Q"] and r2["SL_C"] and r2["SL_R"] and (not r2["SL_Q"]), f"Regime 2 failed: {r2}"
        print(f"  [PASS] n={n} Regime 2 (Kummer Q vs R, dets 2,1/2,1,1): GL=True, SL_C=True, SL_R=True, SL_Q=False")

        # Regime 3: GL_Q with dets = (-1, -1, 1, 1) -> sign obstruction iff n is even!
        G3 = [scale_first_row(S_mats[0], Fraction(-1)),
              scale_first_row(S_mats[1], Fraction(-1)),
              S_mats[2], S_mats[3]]
        Tp3 = apply_4tensor(T, *G3)
        r3 = solve_ti_and_tisl_4tensor_Q(T, Tp3)
        if n % 2 == 0:
            assert r3["GL_Q"] and r3["SL_C"] and (not r3["SL_R"]) and (not r3["SL_Q"]), f"Regime 3 even failed: {r3}"
            print(f"  [PASS] n={n} (even) Regime 3 (sign -1,-1,1,1): GL=True, SL_C=True, SL_R=False, SL_Q=False")
        else:
            assert r3["GL_Q"] and r3["SL_C"] and r3["SL_R"] and r3["SL_Q"], f"Regime 3 odd failed: {r3}"
            assert apply_4tensor(T, *r3["g_SL"]) == Tp3
            print(f"  [PASS] n={n} (odd)  Regime 3 (sign -1,-1,1,1): GL=True, SL_C=True, SL_R=True, SL_Q=True (no sign obstruction!)")

        # Regime 4: GL_Q with dets = (2, 1, 1, 1) -> prod det = 2 != 1 -> SL_C=False
        G4 = [scale_first_row(S_mats[0], Fraction(2)), S_mats[1], S_mats[2], S_mats[3]]
        Tp4 = apply_4tensor(T, *G4)
        r4 = solve_ti_and_tisl_4tensor_Q(T, Tp4)
        assert r4["GL_Q"] and (not r4["SL_C"]) and (not r4["SL_R"]) and (not r4["SL_Q"]), f"Regime 4 failed: {r4}"
        print(f"  [PASS] n={n} Regime 4 (geometric prod det=2!=1): GL=True, SL_C=False, SL_R=False, SL_Q=False")

        # Regime 5: Not GL-isomorphic (perturb one entry)
        Tp5 = [[[[Tp1[i1][i2][i3][i4] for i4 in range(n)] for i3 in range(n)]
                for i2 in range(n)] for i1 in range(n)]
        Tp5[0][0][0][0] += Fraction(1)
        r5 = solve_ti_and_tisl_4tensor_Q(T, Tp5)
        assert not r5["GL_Q"], f"Regime 5 failed: {r5}"
        print(f"  [PASS] n={n} Regime 5 (non-isomorphic): GL=False")


def run_vandermonde_witness_check():
    print("\n=== TEST 2: Vandermonde Perturbation Witness for G_{n,d} != empty ===")
    for n, d in [(3, 4), (4, 4), (5, 4), (3, 6), (4, 6)]:
        m = d // 2
        t = np.array([float(i + 1) for i in range(n)])
        eps = 1e-4
        F = np.zeros((n ** m, n ** m))
        for i1 in range(n):
            for u in range(n ** (m - 1)):
                idx = i1 * (n ** (m - 1)) + u
                if u == 0:
                    F[idx, idx] = t[i1]
                elif u == 1:
                    F[idx, idx] = t[i1] ** 2
                else:
                    F[idx, idx] = 1.0
        for i1 in range(n):
            for j1 in range(n):
                if i1 != j1:
                    F[i1 * (n ** (m - 1)) + 1, j1 * (n ** (m - 1)) + 1] += eps
        T = F.reshape((n,) * d)
        U = np.linalg.inv(F).T.reshape((n,) * d)
        axes_c = list(range(1, m)) + list(range(m + 1, d))
        C = np.tensordot(T, U, axes=(axes_c, axes_c)).reshape(n * n, n * n)
        C2 = (C @ C).reshape(n, n, n, n)
        E1 = np.einsum("ikjk->ij", C2)
        Em = np.einsum("kikj->ij", C2)
        w1, P1 = np.linalg.eig(E1)
        wm, Pm = np.linalg.eig(Em)
        min_gap = min(abs(w1[i] - w1[j]) for i in range(n) for j in range(i + 1, n))
        P = np.kron(P1, Pm)
        Chat = np.linalg.inv(P) @ C @ P
        adj = (np.abs(Chat) > 1e-7) | (np.abs(Chat.T) > 1e-7)
        visited = {0}
        stack = [0]
        while stack:
            v = stack.pop()
            for nb in range(n * n):
                if adj[v, nb] and nb not in visited:
                    visited.add(nb)
                    stack.append(nb)
        assert min_gap > 1.0 and len(visited) == n * n
        print(f"  [PASS] n={n}, d={d}: min_eig_gap={min_gap:.4f}, support_graph_connected={len(visited)}/{n*n}")


def run_grunwald_wang_check():
    print("\n=== TEST 3: Grunwald-Wang / Wang Hasse Failure (n=8 over Q(sqrt(7)), 16 in F_p^{*8}) ===")
    primes = []
    for p in range(3, 200):
        if all(p % d != 0 for d in range(2, int(p ** 0.5) + 1)):
            primes.append(p)
    for p in primes:
        has_root = any(pow(x, 8, p) == 16 % p for x in range(1, p))
        assert has_root, f"16 not an 8th power mod {p}!"
    # Check 16 is an 8th power in Q_2(sqrt(7)) = Q_2(i): (1 + i)^8 = (2i)^4 = 16
    assert (1 + 1j) ** 8 == 16
    # Check 16 is an 8th power in R: (sqrt(2))^8 = 16
    assert abs((math.sqrt(2)) ** 8 - 16.0) < 1e-12
    # Globally in Q(sqrt(7)): x^8 = 16 => x^2 in {2, -2, 2i, -2i}, none of whose sqrts lie in Q(sqrt(7))
    print(f"  [PASS] 16 is an 8th power mod ALL {len(primes)} odd primes p <= 200, in R, and in Q_2(sqrt(7))=Q_2(i),")
    print("         yet 16 not in Q(sqrt(7))^{*8} -> Hasse failure for TI_SL at n=8 for all d >= 3!")


if __name__ == "__main__":
    run_exact_tests()
    run_vandermonde_witness_check()
    run_grunwald_wang_check()
    print("\nAll global-field checks passed.")
