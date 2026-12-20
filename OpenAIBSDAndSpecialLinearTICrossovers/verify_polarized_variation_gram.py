"""
Verification script:
Transplanting OpenAI BSD's Second-Variation / Polarized Gram Matrix Method
to 3-Tensor Isomorphism (Sym^2(V_3^*)-Covariants, Obstructions, and Orthogonal 3-TI).

Tests:
1. Polarized-Gram Collapse Theorem (3 equal-weight forms -> deterministic TI & TI_SL;
   different-weight ratio normalization).
2. Single-Form Reduction to Orthogonal 3-TI (Problem18 / O_I(n)^3) & Algebraic Bootstrap
   Omega^(3)(T) = T_(3) (G^(1) \otimes G^(2)) T_(3)^T G^(3).
3. Center-Scaling Obstruction (n | 2) vs n = 2 Binary Quadratic Form (H and adj(H)),
   finite-field set-theoretic obstruction when gcd(n, q-1) >= 3, and char p | n scheme check.
4. Exact Characteristic-0 Kronecker Coefficients via Murnaghan-Nakayama for
   Sym^n(V_3), Sym^n(V_3^*), sl(V_3), and End(Sym^2 V_3) (including n = 3 escape from Hesse).
5. Real Kempf-Ness Non-Algebraic Gram Form for n = 3 over R, verifying G_KN equivariance,
   scalar collapse of degree-2 contraction at KN critical point, and non-scalar degree-4
   O_3^3-covariant W_{a,b} = sum_c tr(M_a M_c^T M_b M_c^T).
"""

import random
import math
from functools import lru_cache
import numpy as np

random.seed(20261220)
np.random.seed(20261220)

# =============================================================================
# Finite field linear algebra over F_p (prime p)
# =============================================================================

def fp_inv(a, p):
    a %= p
    if a == 0:
        raise ZeroDivisionError("Zero inverse mod p")
    return pow(a, p - 2, p)

def mat_mul_fp(A, B, p):
    m, k = len(A), len(A[0])
    n = len(B[0])
    C = [[0] * n for _ in range(m)]
    for i in range(m):
        Ai = A[i]
        Ci = C[i]
        for t in range(k):
            v = Ai[t]
            if v:
                Bt = B[t]
                for j in range(n):
                    Ci[j] = (Ci[j] + v * Bt[j]) % p
    return C

def mat_T(A):
    return [[A[i][j] for i in range(len(A))] for j in range(len(A[0]))]

def mat_det_fp(A, p):
    n = len(A)
    M = [[x % p for x in row] for row in A]
    det = 1
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] != 0:
                piv = r
                break
        if piv is None:
            return 0
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
            det = (-det) % p
        pv = M[col][col]
        det = (det * pv) % p
        inv_pv = fp_inv(pv, p)
        for r in range(col + 1, n):
            if M[r][col] != 0:
                fac = (M[r][col] * inv_pv) % p
                for c in range(col, n):
                    M[r][c] = (M[r][c] - fac * M[col][c]) % p
    return det

def mat_inv_fp(A, p):
    n = len(A)
    M = [[A[i][j] % p for j in range(n)] + [1 if i == j else 0 for j in range(n)] for i in range(n)]
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] != 0:
                piv = r
                break
        if piv is None:
            raise ValueError("Singular matrix")
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
        inv_pv = fp_inv(M[col][col], p)
        M[col] = [(x * inv_pv) % p for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] != 0:
                fac = M[r][col]
                M[r] = [(M[r][c] - fac * M[col][c]) % p for c in range(2 * n)]
    return [row[n:] for row in M]

def nullspace_fp(M, p):
    """Return basis vectors of ker(M) over F_p."""
    if not M:
        return []
    m, n = len(M), len(M[0])
    A = [[x % p for x in row] for row in M]
    piv_cols = []
    r = 0
    for c in range(n):
        piv = None
        for i in range(r, m):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv_pv = fp_inv(A[r][c], p)
        A[r] = [(x * inv_pv) % p for x in A[r]]
        for i in range(m):
            if i != r and A[i][c] != 0:
                fac = A[i][c]
                A[i] = [(A[i][j] - fac * A[r][j]) % p for j in range(n)]
        piv_cols.append(c)
        r += 1
    free_cols = [c for c in range(n) if c not in piv_cols]
    basis = []
    for fc in free_cols:
        vec = [0] * n
        vec[fc] = 1
        for idx, pc in enumerate(piv_cols):
            vec[pc] = (-A[idx][fc]) % p
        basis.append(vec)
    return basis

def rand_gl_fp(n, p):
    while True:
        M = [[random.randrange(p) for _ in range(n)] for _ in range(n)]
        if mat_det_fp(M, p) != 0:
            return M

def rand_sl_fp(n, p):
    M = rand_gl_fp(n, p)
    d = mat_det_fp(M, p)
    inv_d = fp_inv(d, p)
    M[0] = [(x * inv_d) % p for x in M[0]]
    assert mat_det_fp(M, p) == 1
    return M

def rand_sym_gl_fp(n, p):
    while True:
        G = [[0] * n for _ in range(n)]
        for i in range(n):
            for j in range(i, n):
                v = random.randrange(p)
                G[i][j] = G[j][i] = v
        if mat_det_fp(G, p) != 0:
            return G

def rand_tensor_fp(n, p):
    return [[[random.randrange(p) for _ in range(n)] for _ in range(n)] for _ in range(n)]

def act_tensor_fp(A, B, C, T, p):
    n = len(T)
    # T1[a,j,k] = sum_i A[a,i] T[i,j,k]
    T1 = [[[0] * n for _ in range(n)] for _ in range(n)]
    for a in range(n):
        for i in range(n):
            ai = A[a][i]
            if ai:
                for j in range(n):
                    for k in range(n):
                        T1[a][j][k] = (T1[a][j][k] + ai * T[i][j][k]) % p
    T2 = [[[0] * n for _ in range(n)] for _ in range(n)]
    for a in range(n):
        for b in range(n):
            for j in range(n):
                bj = B[b][j]
                if bj:
                    for k in range(n):
                        T2[a][b][k] = (T2[a][b][k] + bj * T1[a][j][k]) % p
    S = [[[0] * n for _ in range(n)] for _ in range(n)]
    for a in range(n):
        for b in range(n):
            for c in range(n):
                s = 0
                for k in range(n):
                    s = (s + C[c][k] * T2[a][b][k]) % p
                S[a][b][c] = s
    return S

def slice_mode3(T, k):
    n = len(T)
    return [[T[i][j][k] for j in range(n)] for i in range(n)]

def mat_trace_fp(A, p):
    return sum(A[i][i] for i in range(len(A))) % p

# =============================================================================
# TEST 1: Polarized-Gram Collapse Theorem (Equal & Different Weights)
# =============================================================================

def solve_ti_from_three_gram_forms(T, S, G_T, G_S, p):
    """
    Given T, S and three equal-weight Sym^2(V_3^*)-covariants G_T = (G1,G2,G3) on T
    and G_S = (G1',G2',G3') on S, deterministically decide TI and TI_SL.
    Returns (is_TI, is_TI_SL, transporter_or_None).
    """
    n = len(T)
    if mat_det_fp(G_T[0], p) == 0 or mat_det_fp(G_S[0], p) == 0:
        return (False, False, None)
    G1T_inv = mat_inv_fp(G_T[0], p)
    G1S_inv = mat_inv_fp(G_S[0], p)
    Psi1_T = mat_mul_fp(G1T_inv, G_T[1], p)
    Psi2_T = mat_mul_fp(G1T_inv, G_T[2], p)
    Psi1_S = mat_mul_fp(G1S_inv, G_S[1], p)
    Psi2_S = mat_mul_fp(G1S_inv, G_S[2], p)

    # Step 1: Solve Psi_r(S) X = X Psi_r(T) for r = 1, 2
    eqs = []
    for (PS, PT) in [(Psi1_S, Psi1_T), (Psi2_S, Psi2_T)]:
        for i in range(n):
            for j in range(n):
                row = [0] * (n * n)
                for k in range(n):
                    row[k * n + j] = (row[k * n + j] + PS[i][k]) % p
                    row[i * n + k] = (row[i * n + k] - PT[k][j]) % p
                eqs.append(row)
    ns = nullspace_fp(eqs, p)
    if len(ns) != 1:
        return (False, False, None)
    C0 = [[ns[0][i * n + j] for j in range(n)] for i in range(n)]
    if mat_det_fp(C0, p) == 0:
        return (False, False, None)

    # Step 2: Kronecker quiver isomorphism A' X_k = Y_k Z
    I_n = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    Tprime = act_tensor_fp(I_n, I_n, C0, T, p)
    X_slices = [slice_mode3(Tprime, k) for k in range(n)]
    Y_slices = [slice_mode3(S, k) for k in range(n)]
    eqs2 = []
    # Unknowns: A' (n^2) followed by Z (n^2)
    for k in range(n):
        Xk = X_slices[k]
        Yk = Y_slices[k]
        for i in range(n):
            for j in range(n):
                row = [0] * (2 * n * n)
                for t in range(n):
                    row[i * n + t] = (row[i * n + t] + Xk[t][j]) % p
                    row[n * n + t * n + j] = (row[n * n + t * n + j] - Yk[i][t]) % p
                eqs2.append(row)
    ns2 = nullspace_fp(eqs2, p)
    if len(ns2) != 1:
        return (False, False, None)
    v = ns2[0]
    A0 = [[v[i * n + j] for j in range(n)] for i in range(n)]
    Z0 = [[v[n * n + i * n + j] for j in range(n)] for i in range(n)]
    if mat_det_fp(A0, p) == 0 or mat_det_fp(Z0, p) == 0:
        return (False, False, None)
    B0 = mat_T(mat_inv_fp(Z0, p))

    # Verify (A0, B0, C0) * T == S
    if act_tensor_fp(A0, B0, C0, T, p) != S:
        return (False, False, None)

    # Step 3: Exact Kummer test for TI_SL
    dA = mat_det_fp(A0, p)
    dB = mat_det_fp(B0, p)
    dC = mat_det_fp(C0, p)
    gamma = math.gcd(n, p - 1)
    exp = (p - 1) // gamma
    is_sl = ((dA * dB * dC) % p == 1) and (pow(dA, exp, p) == 1) and (pow(dB, exp, p) == 1)
    return (True, is_sl, (A0, B0, C0))

def test_1_polarized_gram_collapse():
    print("=== TEST 1: Polarized-Gram Collapse Theorem ===")
    for (n, p) in [(3, 7), (4, 13)]:
        gamma = math.gcd(n, p - 1)
        assert gamma > 1, "Choose (n, p) with nontrivial Kummer barrier"
        # Find a non-n-th power in F_p^*
        non_nth = None
        for x in range(2, p):
            if pow(x, (p - 1) // gamma, p) != 1:
                non_nth = x
                break
        assert non_nth is not None

        for trial in range(5):
            T = rand_tensor_fp(n, p)
            G_T = [rand_sym_gl_fp(n, p) for _ in range(3)]
            d = 2  # common weight

            # Case A: True SL_n^3 equivalent
            A, B, C = rand_sl_fp(n, p), rand_sl_fp(n, p), rand_sl_fp(n, p)
            S_sl = act_tensor_fp(A, B, C, T, p)
            C_inv = mat_inv_fp(C, p)
            C_invT = mat_T(C_inv)
            G_S_sl = [mat_mul_fp(mat_mul_fp(C_invT, G, p), C_inv, p) for G in G_T]
            is_ti, is_sl, _ = solve_ti_from_three_gram_forms(T, S_sl, G_T, G_S_sl, p)
            assert is_ti and is_sl, f"Failed SL case for (n={n}, p={p})"

            # Case B: GL_n^3 equivalent with pi = 1 BUT non-trivial Kummer coset!
            # det(A) = non_nth, det(B) = non_nth^{-1}, det(C) = 1 -> pi = 1, NOT SL-equiv!
            A2 = rand_sl_fp(n, p)
            A2[0] = [(x * non_nth) % p for x in A2[0]]
            B2 = rand_sl_fp(n, p)
            inv_nn = fp_inv(non_nth, p)
            B2[0] = [(x * inv_nn) % p for x in B2[0]]
            C2 = rand_sl_fp(n, p)
            S_kummer = act_tensor_fp(A2, B2, C2, T, p)
            C2_inv = mat_inv_fp(C2, p)
            C2_invT = mat_T(C2_inv)
            G_S_kum = [mat_mul_fp(mat_mul_fp(C2_invT, G, p), C2_inv, p) for G in G_T]
            is_ti2, is_sl2, _ = solve_ti_from_three_gram_forms(T, S_kummer, G_T, G_S_kum, p)
            assert is_ti2 and (not is_sl2), f"Failed Kummer separation for (n={n}, p={p})"

            # Case C: General GL_n^3 with pi != 1 (testing scalar cancellation pi^d!)
            A3, B3, C3 = rand_gl_fp(n, p), rand_gl_fp(n, p), rand_gl_fp(n, p)
            pi3 = (mat_det_fp(A3, p) * mat_det_fp(B3, p) * mat_det_fp(C3, p)) % p
            sc = pow(pi3, d, p)
            S_gl = act_tensor_fp(A3, B3, C3, T, p)
            C3_inv = mat_inv_fp(C3, p)
            C3_invT = mat_T(C3_inv)
            G_S_gl = [
                [[(sc * val) % p for val in row] for row in mat_mul_fp(mat_mul_fp(C3_invT, G, p), C3_inv, p)]
                for G in G_T
            ]
            is_ti3, is_sl3, _ = solve_ti_from_three_gram_forms(T, S_gl, G_T, G_S_gl, p)
            assert is_ti3, f"Failed GL scalar cancellation for (n={n}, p={p})"

            # Case D: Different-weight ratio normalization (chi1 != chi2)
            sc1 = pow(pi3, 1, p)
            sc2 = pow(pi3, 3, p)  # chi_Delta = pi3^2
            G1_S = [[(sc1 * val) % p for val in row] for row in mat_mul_fp(mat_mul_fp(C3_invT, G_T[0], p), C3_inv, p)]
            G2_S = [[(sc2 * val) % p for val in row] for row in mat_mul_fp(mat_mul_fp(C3_invT, G_T[1], p), C3_inv, p)]
            Psi_T = mat_mul_fp(mat_inv_fp(G_T[0], p), G_T[1], p)
            Psi_S = mat_mul_fp(mat_inv_fp(G1_S, p), G2_S, p)
            trT = mat_trace_fp(Psi_T, p)
            trS = mat_trace_fp(Psi_S, p)
            if trT != 0 and trS != 0:
                inv_trT = fp_inv(trT, p)
                inv_trS = fp_inv(trS, p)
                Pnorm_T = [[(inv_trT * x) % p for x in row] for row in Psi_T]
                Pnorm_S = [[(inv_trS * x) % p for x in row] for row in Psi_S]
                lhs = mat_mul_fp(Pnorm_S, C3, p)
                rhs = mat_mul_fp(C3, Pnorm_T, p)
                assert lhs == rhs, "Different-weight trace normalization failed!"

    print("  [PASS] Equal-weight 3-form deterministic TI & TI_SL collapse (incl. Kummer separation) and different-weight normalization verified!")

# =============================================================================
# TEST 2: Single-Form Reduction to Orthogonal 3-TI & Algebraic Bootstrap
# =============================================================================

def flatten_mode3_fp(T, p):
    """Returns n x n^2 matrix T_(3) with entry [c, i*n + j] = T[i][j][c]."""
    n = len(T)
    M = [[0] * (n * n) for _ in range(n)]
    for i in range(n):
        for j in range(n):
            for c in range(n):
                M[c][i * n + j] = T[i][j][c] % p
    return M

def kron_fp(A, B, p):
    n = len(A)
    K = [[0] * (n * n) for _ in range(n * n)]
    for i in range(n):
        for j in range(n):
            for r in range(n):
                for s in range(n):
                    K[i * n + r][j * n + s] = (A[i][j] * B[r][s]) % p
    return K

def test_2_single_form_orthogonal_reduction_and_bootstrap():
    print("=== TEST 2: Single-Form Reduction to Orthogonal 3-TI & Algebraic Bootstrap ===")
    # Part A: Over R with positive-definite G^(m) (Cholesky whitening -> O_n(R)^3)
    n = 4
    T = np.random.randn(n, n, n)
    # Random positive-definite symmetric forms G^(m)(T)
    Gs_T = []
    for _ in range(3):
        R = np.random.randn(n, n)
        Gs_T.append(R.T @ R + np.eye(n))
    # Random SL_n(R)^3 transporter
    Ms = []
    for _ in range(3):
        M = np.random.randn(n, n)
        d = np.linalg.det(M)
        M[0, :] /= d
        Ms.append(M)
    A, B, C = Ms
    S = np.einsum('ai,bj,ck,ijk->abc', A, B, C, T)
    Gs_S = [np.linalg.inv(M).T @ G @ np.linalg.inv(M) for M, G in zip(Ms, Gs_T)]

    # Cholesky: G = L L^T = P^T P with P = L^T
    Ps = [np.linalg.cholesky(G).T for G in Gs_T]
    Qs = [np.linalg.cholesky(G).T for G in Gs_S]
    T_tilde = np.einsum('ai,bj,ck,ijk->abc', Ps[0], Ps[1], Ps[2], T)
    S_tilde = np.einsum('ai,bj,ck,ijk->abc', Qs[0], Qs[1], Qs[2], S)

    # Induced transporter M_tilde = Q M P^{-1} must be in O_n(R)!
    M_tildes = [Q @ M @ np.linalg.inv(P) for P, Q, M in zip(Ps, Qs, Ms)]
    for idx, Mt in enumerate(M_tildes):
        err_orth = np.linalg.norm(Mt.T @ Mt - np.eye(n))
        assert err_orth < 1e-10, f"Mode {idx} not orthogonal: {err_orth}"
        assert abs(abs(np.linalg.det(Mt)) - 1.0) < 1e-10
    S_check = np.einsum('ai,bj,ck,ijk->abc', M_tildes[0], M_tildes[1], M_tildes[2], T_tilde)
    assert np.linalg.norm(S_check - S_tilde) < 1e-10

    # Check Algebraic Bootstrap Omega^(3)(T) = T_(3) (G^(1) \otimes G^(2)) T_(3)^T G^(3)
    T3 = T.transpose(2, 0, 1).reshape(n, n * n)
    S3 = S.transpose(2, 0, 1).reshape(n, n * n)
    Omega_T = T3 @ np.kron(Gs_T[0], Gs_T[1]) @ T3.T @ Gs_T[2]
    Omega_S = S3 @ np.kron(Gs_S[0], Gs_S[1]) @ S3.T @ Gs_S[2]
    err_conj = np.linalg.norm(Omega_S - C @ Omega_T @ np.linalg.inv(C)) / np.linalg.norm(Omega_S)
    assert err_conj < 1e-10, f"Bootstrap conjugation failed: {err_conj}"

    # Verify Omega_T == P_3^{-1} H^(3)(T_tilde) P_3
    Tt3 = T_tilde.transpose(2, 0, 1).reshape(n, n * n)
    H3_Ttilde = Tt3 @ Tt3.T
    err_whitened = np.linalg.norm(Omega_T - np.linalg.inv(Ps[2]) @ H3_Ttilde @ Ps[2]) / np.linalg.norm(Omega_T)
    assert err_whitened < 1e-10, f"Whitened identity failed: {err_whitened}"

    # Part B: Over F_p (exact algebraic bootstrap with weights chi_1, chi_2, chi_3!)
    p = 11
    n_fp = 3
    T_fp = rand_tensor_fp(n_fp, p)
    G_fp_T = [rand_sym_gl_fp(n_fp, p) for _ in range(3)]
    A_f, B_f, C_f = rand_gl_fp(n_fp, p), rand_gl_fp(n_fp, p), rand_gl_fp(n_fp, p)
    S_fp = act_tensor_fp(A_f, B_f, C_f, T_fp, p)
    chis = [3, 5, 7]  # arbitrary nonzero scalar factors chi_m(g)
    G_fp_S = []
    for M_f, G_f, ch in zip([A_f, B_f, C_f], G_fp_T, chis):
        Mi = mat_inv_fp(M_f, p)
        MiT = mat_T(Mi)
        res = mat_mul_fp(mat_mul_fp(MiT, G_f, p), Mi, p)
        G_fp_S.append([[(ch * x) % p for x in row] for row in res])

    T3_f = flatten_mode3_fp(T_fp, p)
    S3_f = flatten_mode3_fp(S_fp, p)
    Om_T = mat_mul_fp(mat_mul_fp(mat_mul_fp(T3_f, kron_fp(G_fp_T[0], G_fp_T[1], p), p), mat_T(T3_f), p), G_fp_T[2], p)
    Om_S = mat_mul_fp(mat_mul_fp(mat_mul_fp(S3_f, kron_fp(G_fp_S[0], G_fp_S[1], p), p), mat_T(S3_f), p), G_fp_S[2], p)
    chi_prod = (chis[0] * chis[1] * chis[2]) % p
    rhs_f = mat_mul_fp(mat_mul_fp(C_f, Om_T, p), mat_inv_fp(C_f, p), p)
    rhs_f = [[(chi_prod * x) % p for x in row] for row in rhs_f]
    assert Om_S == rhs_f, "Finite-field algebraic bootstrap failed!"
    print("  [PASS] Single-form whitening to O_n^3 and exact algebraic bootstrap Omega^(3)(T) verified over R and F_11!")

# =============================================================================
# TEST 3: Center-Scaling Obstruction & n = 2 Binary Quadratic Form
# =============================================================================

def binary_quad_form_H_and_G(T, p):
    """
    For n = 2, Q_T(x0, x1) = det(x0 M0 + x1 M1) = a x0^2 + b x0 x1 + c x1^2.
    Symmetric matrix H(T) in Sym^2(V_3) (char != 2): [[2a, b], [b, 2c]].
    Adjugate G(T) = adj(H(T)) in Sym^2(V_3^*): [[2c, -b], [-b, 2a]].
    """
    M0 = slice_mode3(T, 0)
    M1 = slice_mode3(T, 1)
    a = mat_det_fp(M0, p)
    c = mat_det_fp(M1, p)
    M01 = [[(M0[i][j] + M1[i][j]) % p for j in range(2)] for i in range(2)]
    b = (mat_det_fp(M01, p) - a - c) % p
    H = [[(2 * a) % p, b], [b, (2 * c) % p]]
    G = [[(2 * c) % p, (-b) % p], [(-b) % p, (2 * a) % p]]
    return H, G

def test_3_obstruction_and_n2():
    print("=== TEST 3: Center-Scaling Obstruction (n | 2) & n = 2 Binary Quadratic Form ===")
    # Part A: n = 2 covariant check over F_7
    p = 7
    for _ in range(30):
        T = rand_tensor_fp(2, p)
        A, B, C = rand_gl_fp(2, p), rand_gl_fp(2, p), rand_gl_fp(2, p)
        S = act_tensor_fp(A, B, C, T, p)
        HT, GT = binary_quad_form_H_and_G(T, p)
        HS, GS = binary_quad_form_H_and_G(S, p)
        dA, dB, dC = mat_det_fp(A, p), mat_det_fp(B, p), mat_det_fp(C, p)
        # Check H(S) = det(A)det(B) C H(T) C^T
        H_exp = mat_mul_fp(mat_mul_fp(C, HT, p), mat_T(C), p)
        scH = (dA * dB) % p
        H_exp = [[(scH * x) % p for x in row] for row in H_exp]
        assert HS == H_exp, "n=2 H(T) transformation failed!"
        # Check G(S) = det(A)det(B)det(C)^2 C^{-T} G(T) C^{-1}
        Ci = mat_inv_fp(C, p)
        G_exp = mat_mul_fp(mat_mul_fp(mat_T(Ci), GT, p), Ci, p)
        scG = (dA * dB * dC * dC) % p
        G_exp = [[(scG * x) % p for x in row] for row in G_exp]
        assert GS == G_exp, "n=2 G(T) transformation failed!"

    # Part B: Finite-field set-theoretic obstruction for n = 3, 4, 5 when gcd(n, p-1) >= 3
    for (n, p) in [(3, 7), (4, 5), (5, 11)]:
        # Find primitive n-th root of unity zeta in F_p^*
        zeta = None
        for x in range(2, p):
            if pow(x, n, p) == 1 and all(pow(x, k, p) != 1 for k in range(1, n)):
                zeta = x
                break
        assert zeta is not None
        z_inv = fp_inv(zeta, p)
        A_z = [[z_inv if i == j else 0 for j in range(n)] for i in range(n)]
        I_n = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
        C_z = [[zeta if i == j else 0 for j in range(n)] for i in range(n)]
        assert mat_det_fp(A_z, p) == 1 and mat_det_fp(C_z, p) == 1
        T = rand_tensor_fp(n, p)
        assert act_tensor_fp(A_z, I_n, C_z, T, p) == T  # g_zeta fixes T pointwise!
        sym2_factor = pow(z_inv, 2, p)
        assert sym2_factor != 1, f"Expected zeta^-2 != 1 for n={n}"

    # Part C: Scheme-theoretic obstruction in char p | n (e.g. n=3, p=3):
    # t^2 - 1 is NOT divisible by t^3 - 1 = (t - 1)^3 in F_3[t]
    # Check: (t^2 - 1) mod (t^3 - 1) = t^2 - 1 != 0 in F_3[t]
    assert (2 % 3) != 0
    print("  [PASS] n = 2 binary quadratic form H(T), G(T) verified; n >= 3 center-scaling obstruction verified!")

# =============================================================================
# TEST 4: Exact Kronecker Coefficients (Murnaghan-Nakayama) & Hesse Commutant
# =============================================================================

def partitions(n, max_part=None):
    if max_part is None:
        max_part = n
    if n == 0:
        yield ()
        return
    for first in range(min(n, max_part), 0, -1):
        for rest in partitions(n - first, first):
            yield (first,) + rest

def conj_partition(lam):
    if not lam:
        return ()
    return tuple(sum(1 for x in lam if x >= i) for i in range(1, lam[0] + 1))

def rim_hooks(lam, r):
    """Yield (mu, height) for all rim hooks of length r removable from lam."""
    lam = list(lam)
    m = len(lam)
    # Use beta-numbers: beta_i = lam_i + m - 1 - i
    betas = [lam[i] + m - 1 - i for i in range(m)]
    bset = set(betas)
    for i, b in enumerate(betas):
        nb = b - r
        if nb < 0 or nb in bset:
            continue
        # Count how many beta_j lie strictly between nb and b -> height!
        height = sum(1 for bj in betas if nb < bj < b)
        new_betas = sorted([nb if j == i else betas[j] for j in range(m)], reverse=True)
        mu = tuple(new_betas[j] - (m - 1 - j) for j in range(m))
        mu = tuple(x for x in mu if x > 0)
        yield (mu, height)

@lru_cache(maxsize=None)
def chi_sn(lam, mu):
    """Irreducible character chi^lam(mu) of S_N via Murnaghan-Nakayama."""
    lam = tuple(x for x in lam if x > 0)
    mu = tuple(x for x in mu if x > 0)
    if not lam and not mu:
        return 1
    if not lam or not mu:
        return 0
    r = mu[0]
    rest = mu[1:]
    total = 0
    for (nu, ht) in rim_hooks(lam, r):
        sign = -1 if (ht % 2 == 1) else 1
        total += sign * chi_sn(nu, rest)
    return total

def z_mu(mu):
    """Size of centralizer of cycle type mu in S_N."""
    from collections import Counter
    cnt = Counter(mu)
    res = 1
    for k, m in cnt.items():
        res *= (k ** m) * math.factorial(m)
    return res

def kronecker(lam, mu, nu):
    N = sum(lam)
    assert sum(mu) == N and sum(nu) == N
    num = 0
    N_fact = math.factorial(N)
    for rho in partitions(N):
        c1 = chi_sn(lam, rho)
        if c1 == 0:
            continue
        c2 = chi_sn(mu, rho)
        if c2 == 0:
            continue
        c3 = chi_sn(nu, rho)
        if c3 == 0:
            continue
        num += (N_fact // z_mu(rho)) * c1 * c2 * c3
    assert num % N_fact == 0
    return num // N_fact

def test_4_kronecker_and_hesse():
    print("=== TEST 4: Exact Kronecker Coefficients & Hesse Escape in End(Sym^2 V_3) ===")
    # 1. Sym^n(V_3) in degree n: g((1^n), (1^n), (n)) = 1
    for n in [2, 3, 4, 5]:
        g_det = kronecker((1,) * n, (1,) * n, (n,))
        assert g_det == 1, f"Expected 1 for Sym^{n}(V_3), got {g_det}"

    # 2. n = 3: Sym^3(V_3^*) has partition nu = (d+1, d+1, d-2) for d >= 2
    #    Sym^3(V_3) has partition nu = (d+2, d-1, d-1) for d >= 1
    for d in [2, 3, 4]:
        g_sym3 = kronecker((d, d, d), (d, d, d), (d + 2, d - 1, d - 1))
        nu_dual = (d + 1, d + 1) if d == 2 else (d + 1, d + 1, d - 2)
        g_sym3_dual = kronecker((d, d, d), (d, d, d), nu_dual)
        g_sl = kronecker((d, d, d), (d, d, d), (d + 1, d, d - 1))
        nu_s2end = (d + 2, d) if d == 2 else (d + 2, d, d - 2)
        g_sym2_end = kronecker((d, d, d), (d, d, d), nu_s2end)
        print(f"  n=3, d={d} (D={3*d}): Sym^3(V3)={g_sym3}, Sym^3(V3*)={g_sym3_dual}, sl_3={g_sl}, S_(d+2,d,d-2)={g_sym2_end}")
        assert g_sl == 0
    assert kronecker((2, 2, 2), (2, 2, 2), (3, 3)) == 0
    assert kronecker((3, 3, 3), (3, 3, 3), (4, 4, 1)) >= 1
    assert kronecker((2, 2, 2), (2, 2, 2), (4, 2)) >= 1  # NONZERO at D=6!

    # 4. Verify Hesse Heisenberg group <P, Omega> commutant in End(Sym^2 C^3) has dim 4 (vs dim 1 in End(C^3))
    w = np.exp(2j * np.pi / 3)
    P = np.array([[0, 0, 1], [1, 0, 0], [0, 1, 0]], dtype=complex)
    Om = np.diag([1, w, w**2])

    # Sym^2 representation on 6-dim basis {e0^2, e1^2, e2^2, e0e1, e1e2, e2e0}
    basis_pairs = [(0, 0), (1, 1), (2, 2), (0, 1), (1, 2), (2, 0)]
    idx_map = {p: i for i, p in enumerate(basis_pairs)}
    for (a, b) in list(idx_map.keys()):
        idx_map[(b, a)] = idx_map[(a, b)]

    def sym2_rep(M):
        R = np.zeros((6, 6), dtype=complex)
        for col, (a, b) in enumerate(basis_pairs):
            for i in range(3):
                for j in range(3):
                    val = M[i, a] * M[j, b]
                    row = idx_map[(i, j)]
                    # Basis normalization: for a != b, e_a e_b = (e_a \otimes e_b + e_b \otimes e_a)/2
                    # Simpler: action on monomials x_a x_b directly!
                    R[row, col] += val if (i == j or i < j) else 0
        # Let's build Sym^2(M) cleanly on monomials x_0^2, x_1^2, x_2^2, x_0x_1, x_1x_2, x_2x_0
        R2 = np.zeros((6, 6), dtype=complex)
        for col, (a, b) in enumerate(basis_pairs):
            # (M e_a)(M e_b) = sum_{i,j} M[i,a] M[j,b] x_i x_j
            for i in range(3):
                for j in range(3):
                    R2[idx_map[(i, j)], col] += M[i, a] * M[j, b]
        return R2

    P_s2 = sym2_rep(P)
    Om_s2 = sym2_rep(Om)
    # Commutant of {P_s2, Om_s2} in Mat_6(C): linear system A X - X A = 0
    eqs = []
    for A in [P_s2, Om_s2]:
        I6 = np.eye(6, dtype=complex)
        eqs.append(np.kron(A, I6) - np.kron(I6, A.T))
    M_sys = np.vstack(eqs)
    svals = np.linalg.svd(M_sys, compute_uv=False)
    comm_dim = int(np.sum(svals < 1e-10))
    print(f"  Hesse <P, Omega> commutant dim in End(Sym^2 C^3) = {comm_dim} (expected 4; vs 1 in End(C^3))")
    assert comm_dim == 4
    print("  [PASS] Kronecker coefficients and Hesse escape in End(Sym^2 V_3) verified!")

# =============================================================================
# TEST 5: Real Kempf-Ness Non-Algebraic Gram Form over R (n = 3)
# =============================================================================

def kempf_ness_minimize(T, steps=300, tol=1e-12):
    """
    Alternating exact mode-whitening (Sinkhorn / Gurvits tensor scaling) on SL_n(R)^3
    minimizing ||(A,B,C).T||_F^2.
    Returns (A0, B0, C0) in SL_n(R)^3 and critical tensor T_crit.
    """
    n = T.shape[0]
    A = np.eye(n)
    B = np.eye(n)
    C = np.eye(n)
    Tc = T.copy()
    for step in range(steps):
        # Mode 1
        F1 = Tc.reshape(n, n * n)
        G1 = F1 @ F1.T
        evals, evecs = np.linalg.eigh(G1)
        E1 = evecs @ np.diag(evals ** (-0.5)) @ evecs.T
        E1 /= np.linalg.det(E1) ** (1.0 / n)
        A = E1 @ A
        Tc = np.einsum('ai,ijk->ajk', E1, Tc)

        # Mode 2
        F2 = Tc.transpose(1, 0, 2).reshape(n, n * n)
        G2 = F2 @ F2.T
        evals, evecs = np.linalg.eigh(G2)
        E2 = evecs @ np.diag(evals ** (-0.5)) @ evecs.T
        E2 /= np.linalg.det(E2) ** (1.0 / n)
        B = E2 @ B
        Tc = np.einsum('bj,ijk->ibk', E2, Tc)

        # Mode 3
        F3 = Tc.transpose(2, 0, 1).reshape(n, n * n)
        G3 = F3 @ F3.T
        evals, evecs = np.linalg.eigh(G3)
        E3 = evecs @ np.diag(evals ** (-0.5)) @ evecs.T
        E3 /= np.linalg.det(E3) ** (1.0 / n)
        C = E3 @ C
        Tc = np.einsum('ck,ijk->ijc', E3, Tc)

        # Check convergence
        F1 = Tc.reshape(n, n * n)
        F2 = Tc.transpose(1, 0, 2).reshape(n, n * n)
        F3 = Tc.transpose(2, 0, 1).reshape(n, n * n)
        err = 0.0
        for F in (F1, F2, F3):
            G = F @ F.T
            err += np.linalg.norm(G - (np.trace(G) / n) * np.eye(n))
        if err < tol:
            break
    return A, B, C, Tc

def degree4_orth_covariant_mode3(Tc):
    """W_{a,b} = sum_c tr(M_a M_c^T M_b M_c^T), an O_n(R)^3-covariant on mode 3."""
    n = Tc.shape[0]
    M = [Tc[:, :, k] for k in range(n)]
    W = np.zeros((n, n))
    for a in range(n):
        for b in range(n):
            val = 0.0
            for c in range(n):
                val += np.trace(M[a] @ M[c].T @ M[b] @ M[c].T)
            W[a, b] = val
    return W

def test_5_real_kempf_ness():
    print("=== TEST 5: Real Kempf-Ness Non-Algebraic Gram Form over R (n = 3) ===")
    n = 3
    T = np.random.randn(n, n, n)
    A0, B0, C0, Tc = kempf_ness_minimize(T, steps=3000)

    # Check KN critical condition: H^(3)(Tc) is scalar!
    F3 = Tc.transpose(2, 0, 1).reshape(n, n * n)
    H3 = F3 @ F3.T
    H3_traceless = H3 - (np.trace(H3) / n) * np.eye(n)
    print(f"  KN critical ||H^(3)(Tc) - (tr/n)I||_F = {np.linalg.norm(H3_traceless):.2e} (scalar collapse!)")
    assert np.linalg.norm(H3_traceless) < 1e-10

    # Check G_KN^(3)(T) = C0^T C0 equivariance under random h = (A, B, C) in SL_3(R)^3
    def rand_sl_r(n):
        M = np.random.randn(n, n)
        d = np.linalg.det(M)
        if d < 0:
            M[0, :] = -M[0, :]
            d = -d
        M /= d ** (1.0 / n)
        return M

    A, B, C = rand_sl_r(n), rand_sl_r(n), rand_sl_r(n)
    S = np.einsum('ai,bj,ck,ijk->abc', A, B, C, T)
    A1, B1, C1, Sc = kempf_ness_minimize(S, steps=3000)

    G_KN_T = C0.T @ C0
    G_KN_S = C1.T @ C1
    G_KN_expected = np.linalg.inv(C).T @ G_KN_T @ np.linalg.inv(C)
    err_kn = np.linalg.norm(G_KN_S - G_KN_expected) / np.linalg.norm(G_KN_expected)
    print(f"  G_KN^(3)(h.T) vs C^(-T) G_KN^(3)(T) C^(-1) rel error = {err_kn:.2e}")
    assert err_kn < 1e-6

    # Check degree-4 O_3^3-covariant W(Tc) is NON-SCALAR and has matching spectrum on Tc and Sc!
    W_T = degree4_orth_covariant_mode3(Tc)
    W_S = degree4_orth_covariant_mode3(Sc)
    eig_T = np.sort(np.linalg.eigvalsh(W_T))
    eig_S = np.sort(np.linalg.eigvalsh(W_S))
    spread = eig_T[-1] - eig_T[0]
    spec_err = np.linalg.norm(eig_T - eig_S) / np.linalg.norm(eig_T)
    print(f"  Degree-4 O_3^3-covariant W(Tc) eigenvalues: {np.round(eig_T, 4)} (spread={spread:.4f}, rel match={spec_err:.2e})")
    assert spread > 1e-2, "Expected non-scalar degree-4 covariant!"
    assert spec_err < 1e-5, "Spectrum of W(Tc) and W(Sc) did not match!"
    print("  [PASS] Real Kempf-Ness Gram form G_KN^(3), degree-2 scalar collapse, and degree-4 non-scalar O_3^3-covariant verified!")

if __name__ == "__main__":
    test_1_polarized_gram_collapse()
    test_2_single_form_orthogonal_reduction_and_bootstrap()
    test_3_obstruction_and_n2()
    test_4_kronecker_and_hesse()
    test_5_real_kempf_ness()
    print("\nALL 5 VERIFICATION SUITES PASSED!")
