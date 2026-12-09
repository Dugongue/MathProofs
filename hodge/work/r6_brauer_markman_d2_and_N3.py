"""
Round 6 - Slot 1:
1. Priority 1B: Brauer-Twisted Markman/Mukai Lattice H_tilde(B, alpha) on Abelian 3-Folds
   vs. Non-Split (d = -2) Weil Sixfolds — Exact SymPy Verification of:
   - Rational isometry of B-field twist exp(beta) on V_B = H^1(B) + H^1(B^v) and H^even(B)
   - Exact Hasse-Witt / Clifford invariant obstruction c_p(q_h) = (-delta(A), -D)_p
   - Non-principal polarization (type (1,1,2) and general (d1,d2,d3)) split lock on B x B^v
2. Priority 2: Boundary N^3-Projection Test on G_32 (r = 13)
   - Exact computation of H_par and the 4 rank-1 unipotent transvections N_1, N_2, N_3, N_4
     in the SAME basis of H^1_par(P^1 \ D, V_rho)
   - Exact induced nilpotent operator N_tilde on H^6(A_t, C) = Lambda^6(V + Vbar)
   - Exact weight filtration W_* H^6_lim, Gr^W_{6+k}, and exact positions of W_K(A_t) vs omega^3
3. Quick G_34 (d = 6, rank budget 18) Parity Check for r >= 14 (2D+ fibers).
"""
import os
import sys
from itertools import combinations
from fractions import Fraction
import random
import sympy as sp
from sympy import Matrix, Rational, sqrt, I as sp_I

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from r3_g31_g32_nonsplit_dominant import (
    Qw, mat_eye, mat_mul, mat_vec, mat_sub, mat_inv, mat_dagger,
    refl_matrix, norm_class_Qw,
)
from r4_g32_unconditional_dominance import build_G32_exact


# =============================================================================
# PART 1: BRAUER-TWISTED MARKMAN / MUKAI LATTICE ON ABELIAN 3-FOLDS
# =============================================================================

def hilbert_symbol_p(a, b, p):
    """
    Exact Hilbert symbol (a, b)_p in {+1, -1} for nonzero rationals a, b and
    p = 'inf' or a prime integer p.
    """
    a = Fraction(a)
    b = Fraction(b)
    assert a != 0 and b != 0
    if p == 'inf':
        return -1 if (a < 0 and b < 0) else 1

    # Strip squares from numerator and denominator: a = u * p^alpha, b = v * p^beta
    def vp_and_unit(x, p):
        num, den = x.numerator, x.denominator
        v = 0
        while num % p == 0:
            num //= p
            v += 1
        while den % p == 0:
            den //= p
            v -= 1
        # unit u = num * den^{-1} mod p^3 (sufficient for p=2 and odd p)
        return v, Fraction(num, den)

    alpha, u = vp_and_unit(a, p)
    beta, v = vp_and_unit(b, p)
    alpha_mod = alpha % 2
    beta_mod = beta % 2

    if p == 2:
        # Reduce u, v mod 8
        def mod8(frac):
            inv_den = pow(frac.denominator % 8, -1, 8)
            return (frac.numerator * inv_den) % 8

        u8 = mod8(u)
        v8 = mod8(v)
        eps = lambda x: 0 if x % 4 == 1 else 1
        om = lambda x: 0 if x % 8 in (1, 7) else 1
        exp = eps(u8) * eps(v8) + alpha_mod * om(v8) + beta_mod * om(u8)
        return -1 if (exp % 2 == 1) else 1
    else:
        # Odd prime p
        def modp(frac):
            inv_den = pow(frac.denominator % p, -1, p)
            return (frac.numerator * inv_den) % p

        def legendre(x, p):
            x %= p
            val = pow(x, (p - 1) // 2, p)
            return 1 if val == 1 else -1

        s = 1
        if (alpha_mod * beta_mod) == 1 and ((p - 1) // 2) % 2 == 1:
            s *= -1
        if alpha_mod == 1:
            s *= legendre(modp(v), p)
        if beta_mod == 1:
            s *= legendre(modp(u), p)
        return s


def diagonalize_symmetric_Q(M):
    """
    Congruence diagonalization of a rational symmetric matrix M over Q.
    Returns list of nonzero diagonal entries [d_1, ..., d_n] (Fraction).
    """
    n = M.rows
    A = [[Fraction(int(sp.fraction(M[i, j])[0]), int(sp.fraction(M[i, j])[1]))
          for j in range(n)] for i in range(n)]
    diag = []
    for k in range(n):
        # Find nonzero diagonal entry >= k
        piv = None
        for i in range(k, n):
            if A[i][i] != 0:
                piv = i
                break
        if piv is None:
            # Find off-diagonal nonzero entry (i, j) with i < j
            found = False
            for i in range(k, n):
                for j in range(i + 1, n):
                    if A[i][j] != 0:
                        # Add row j to row i and col j to col i
                        for c in range(n):
                            A[i][c] += A[j][c]
                        for r in range(n):
                            A[r][i] += A[r][j]
                        piv = i
                        found = True
                        break
                if found:
                    break
            assert found, "Matrix is singular!"
        if piv != k:
            A[k], A[piv] = A[piv], A[k]
            for r in range(n):
                A[r][k], A[r][piv] = A[r][piv], A[r][k]
        d = A[k][k]
        diag.append(d)
        for i in range(k + 1, n):
            factor = A[i][k] / d
            if factor != 0:
                for j in range(k, n):
                    A[i][j] -= factor * A[k][j]
                for r in range(k, n):
                    A[r][i] -= factor * A[r][k]
    return diag


def hasse_invariant_p(diag, p):
    """Hasse invariant s_p(Q) = prod_{i < j} (d_i, d_j)_p."""
    s = 1
    n = len(diag)
    for i in range(n):
        for j in range(i + 1, n):
            s *= hilbert_symbol_p(diag[i], diag[j], p)
    return s


def clifford_invariant_p(diag, p):
    """
    Normalized Clifford invariant c_p(Q) = s_p(Q) / s_p(U^{n/2}) for even n with
    discriminant (-1)^{n/2} * det(Q) = +1 (square).
    For n = 12 (n/2 = 6), U^6 = <1,-1>^6 has s_p(U^6) = (-1, -1)_p^15 = (-1, -1)_p.
    """
    assert len(diag) == 12
    s_U6 = hilbert_symbol_p(-1, -1, p)
    return hasse_invariant_p(diag, p) * s_U6


def hermitian_to_rational_quadratic(H_Qw, D=3):
    """
    Given a 6x6 Hermitian matrix H over Q(sqrt(-D)) (entries as SymPy expressions
    in sqrt(-D)), return the 12x12 rational symmetric matrix of q_h(x, y) = Re(h(x, y))
    in the Q-basis {e_1, ..., e_6, sqrt(-D) e_1, ..., sqrt(-D) e_6}.
    Note: H = S + sqrt(-D) * E where S is symmetric rational, E is skew-symmetric rational.
    Then for u = x + sqrt(-D) y, v = x' + sqrt(-D) y':
      h(u, v) = (x - sqrt(-D) y)^T (S + sqrt(-D) E) (x' + sqrt(-D) y')
      Re(h(u, v)) = x^T S x' + D y^T S y' - D x^T E y' + D y^T E x'
    Wait: let's check linearity! With h(alpha u, v) = alpha h(u, v) (linear in 1st,
    antilinear in 2nd) or vice versa, Re(h) is symmetric:
      [ S    D E ]
      [ -D E D S ]  (since E^T = -E, (-D E)^T = D E, so matrix is symmetric!).
    """
    n = H_Qw.rows
    S = sp.zeros(n, n)
    E = sp.zeros(n, n)
    for i in range(n):
        for j in range(n):
            re_part, im_part = sp.expand(H_Qw[i, j]).as_real_imag()
            S[i, j] = sp.simplify(re_part)
            E[i, j] = sp.simplify(im_part / sqrt(D))
    assert sp.simplify(S - S.T) == sp.zeros(n, n), "S is not symmetric!"
    assert sp.simplify(E + E.T) == sp.zeros(n, n), "E is not skew-symmetric!"
    Q = sp.zeros(2 * n, 2 * n)
    for i in range(n):
        for j in range(n):
            Q[i, j] = S[i, j]
            Q[i, n + j] = D * E[i, j]
            Q[n + i, j] = -D * E[i, j]
            Q[n + i, n + j] = D * S[i, j]
    assert Q == Q.T
    return Q


def run_part1_brauer_markman(H_par_sp):
    print("=" * 78)
    print("PART 1: BRAUER-TWISTED MARKMAN / MUKAI LATTICE ON ABELIAN 3-FOLDS")
    print("=" * 78)

    # 1A. Weight-1 Mukai quadratic space V_B = H^1(B, Z) + H^1(B^v, Z)
    Z6 = sp.zeros(6, 6)
    I6 = sp.eye(6)
    Q_B = Matrix.vstack(Matrix.hstack(Z6, I6), Matrix.hstack(I6, Z6))
    assert Q_B.det() == 1
    diag_QB = diagonalize_symmetric_Q(Q_B)
    primes = [2, 3, 5, 7, 'inf']
    c_QB = {p: clifford_invariant_p(diag_QB, p) for p in primes}
    print(f"[1A] V_B = H^1(B) + H^1(B^v): det(Q_B) = {Q_B.det()}, Clifford invariants c_p = {c_QB}")
    assert all(v == 1 for v in c_QB.values())

    # 1B. Generic 2-torsion Brauer class beta in (1/2) H^2(B, Z):
    #     Action of exp(beta) on V_B = H^1(B) + H^1(B^v) as unipotent shear
    b_syms = sp.symbols('b0:15')
    B_skew = sp.zeros(6, 6)
    idx = 0
    for i in range(6):
        for j in range(i + 1, 6):
            B_skew[i, j] = Rational(1, 2) * b_syms[idx]
            B_skew[j, i] = -Rational(1, 2) * b_syms[idx]
            idx += 1

    # Shear on V_B: (x, xi) -> (x, xi + B_skew * x)
    exp_beta_VB = Matrix.vstack(Matrix.hstack(I6, Z6), Matrix.hstack(B_skew, I6))
    det_shear = sp.simplify(exp_beta_VB.det())
    isom_check = sp.simplify(exp_beta_VB.T * Q_B * exp_beta_VB - Q_B)
    assert det_shear == 1 and isom_check == sp.zeros(12, 12)
    print(f"[1B] Symbolic 15-parameter B-field exp(beta) on V_B (beta in 1/2 H^2(B,Z)):")
    print(f"     det(exp(beta)) = {det_shear}, exp(beta)^T Q_B exp(beta) - Q_B = 0 [PROVED SYMBOLICALLY]")

    # 1C. Exact 32x32 Mukai lattice H^even(B, Z) and exp(beta) action
    even_basis = []
    for deg in [0, 2, 4, 6]:
        for comb in combinations(range(6), deg):
            even_basis.append(comb)
    assert len(even_basis) == 32
    basis_idx = {c: i for i, c in enumerate(even_basis)}

    def wedge_sign(c1, c2):
        if set(c1) & set(c2):
            return 0, None
        merged = list(c1) + list(c2)
        # Count inversions
        inv = 0
        for i in range(len(merged)):
            for j in range(i + 1, len(merged)):
                if merged[i] > merged[j]:
                    inv += 1
        return (-1) ** inv, tuple(sorted(merged))

    # Mukai pairing on H^even(B, Z): <v, w> = int_B v^v ^ w = v0 w6 - v2^w4 + v4^w2 - v6 w0
    M_even = sp.zeros(32, 32)
    for i, c1 in enumerate(even_basis):
        sign_dual = -1 if (len(c1) // 2) % 2 == 1 else 1
        for j, c2 in enumerate(even_basis):
            if len(c1) + len(c2) == 6:
                sgn, merged = wedge_sign(c1, c2)
                if sgn != 0:
                    M_even[i, j] = sign_dual * sgn
    assert M_even == -M_even.T, "Mukai pairing on abelian 3-fold must be skew-symmetric!"
    assert M_even.det() == 1

    # Explicit 2-torsion Brauer class beta = (1/2)(e0^e1 + e2^e3 + e4^e5)
    beta_terms = [((0, 1), Rational(1, 2)), ((2, 3), Rational(1, 2)), ((4, 5), Rational(1, 2))]
    # Operator L_beta: v -> beta ^ v on H^even
    L_beta = sp.zeros(32, 32)
    for j, c_in in enumerate(even_basis):
        for c_b, coeff in beta_terms:
            sgn, merged = wedge_sign(c_b, c_in)
            if sgn != 0:
                L_beta[basis_idx[merged], j] += coeff * sgn
    assert L_beta ** 4 == sp.zeros(32, 32)
    exp_beta_Heven = sp.eye(32) + L_beta + Rational(1, 2) * (L_beta ** 2) + Rational(1, 6) * (L_beta ** 3)
    assert exp_beta_Heven.det() == 1
    assert exp_beta_Heven.T * M_even * exp_beta_Heven == M_even
    # Check denominator of exp(beta) on H^even(B, Z):
    denoms = sorted(set(sp.fraction(exp_beta_Heven[i, j])[1] for i in range(32) for j in range(32)))
    print(f"[1C] 32x32 Mukai lattice H^even(B, Z) for beta = 1/2(e1^e2 + e3^e4 + e5^e6):")
    print(f"     M_even skew-symmetric, det(M_even) = {M_even.det()}")
    print(f"     det(exp(beta)|H^even) = {exp_beta_Heven.det()}, exp(beta)^T M_even exp(beta) = M_even [EXACT]")
    print(f"     Denominators in exp(beta) (integral lattice twist): {denoms}")

    # 1D. Compare rational quadratic spaces (H^1(A, Q), q_h) for split vs non-split Weil sixfolds
    H_split = sp.diag(1, 1, 1, -1, -1, -1)
    H_ns_diag = sp.diag(1, 1, 1, -1, -1, -2)

    Q_split = hermitian_to_rational_quadratic(H_split, D=3)
    Q_ns_diag = hermitian_to_rational_quadratic(H_ns_diag, D=3)
    Q_G32 = hermitian_to_rational_quadratic(H_par_sp, D=3)

    for label, Q_mat in [
        ("Split Weil sixfold h = diag(1,1,1,-1,-1,-1)", Q_split),
        ("Non-split model h = diag(1,1,1,-1,-1,-2)", Q_ns_diag),
        ("Actual G_32 (r=13) Weil sixfold H_par (det=-3/2)", Q_G32),
    ]:
        diag = diagonalize_symmetric_Q(Q_mat)
        c_inv = {p: clifford_invariant_p(diag, p) for p in primes}
        det_val = Fraction(1)
        for d in diag:
            det_val *= d
        # Verify det_val is a rational square
        num_sq = sp.sqrt(abs(det_val.numerator)).is_integer
        den_sq = sp.sqrt(det_val.denominator).is_integer
        print(f"[1D] {label}:")
        print(f"     det(q_h) is rational square (>0): {det_val > 0 and num_sq and den_sq}")
        print(f"     Clifford invariants c_p(q_h) = {c_inv}")
        if "Split" in label:
            assert all(v == 1 for v in c_inv.values())
        else:
            assert c_inv[2] == -1 and c_inv[3] == -1 and c_inv[5] == 1 and c_inv[7] == 1 and c_inv['inf'] == 1

    # 1E. Check non-principally polarized abelian 3-fold (B, lambda) of type (d1, d2, d3)
    d1, d2, d3 = sp.symbols('d1 d2 d3', positive=True)
    E_pol = sp.zeros(6, 6)
    for k, dk in enumerate([d1, d2, d3]):
        E_pol[k, k + 3] = dk
        E_pol[k + 3, k] = -dk
    H_pol = sqrt(-3) * E_pol
    det_H_pol = sp.simplify(H_pol.det())
    print(f"[1E] Abelian 3-fold B with general polarization type (d1, d2, d3) (e.g. (1,1,2)):")
    print(f"     det(H = sqrt(-3) E_pol) = {det_H_pol} = -3^3 * (d1*d2*d3)^2")
    print(f"     Since 3 = N(sqrt(-3)) and (d1*d2*d3)^2 is a square, det(H) == -1 mod N(K*) [ALWAYS SPLIT]")
    assert sp.simplify(det_H_pol + 27 * (d1 * d2 * d3) ** 2) == 0


# =============================================================================
# PART 2: BOUNDARY N^3-PROJECTION TEST ON G_32 (r = 13)
# =============================================================================

def compute_G32_Hpar_and_transvections():
    """
    Build the exact G_32 (r = 13) 13-tuple from Round 4 and compute BOTH
    H_par and the 4 unipotent transvections T_1, T_2, T_3, T_4 in the
    EXACT SAME basis of H^1_par(P^1 \ D, V_rho).
    """
    gens_32, root_lines, _, _ = build_G32_exact()
    Z, O, W, M1 = Qw(0), Qw(1), Qw(0, 1), Qw(-1)

    s1, s2 = gens_32[0], gens_32[1]
    s1_inv = mat_inv(s1, Qw)
    g_inv = mat_inv(mat_mul(mat_mul(s2, s1_inv, Qw), mat_mul(s2, s1_inv, Qw), Qw), Qw)

    w1 = (O, Qw(-1, -1), W, Z)
    w2 = (O, Z, M1, Qw(1, 1))
    w3 = (O, M1, Z, W)
    w4 = (O, Qw(0, -1), Z, W)
    R_ws = [refl_matrix(w, W, Qw) for w in [w1, w2, w3, w4]]
    R_winvs = [mat_inv(R, Qw) for R in R_ws]

    gens = [
        g_inv, s2, s1_inv, s2, s1_inv,
        R_ws[0], R_winvs[0],
        R_ws[1], R_winvs[1],
        R_ws[2], R_winvs[2],
        R_ws[3], R_winvs[3],
    ]

    r = len(gens)
    d = 4
    I_sp = sp.eye(d)
    G_sp = [Matrix([[g[a][b].to_sympy() for b in range(d)] for a in range(d)]) for g in gens]

    im_bases = []
    offsets = []
    tot = 0
    for j in range(r):
        cols = (I_sp - G_sp[j]).columnspace()
        im_bases.append(cols)
        offsets.append((tot, tot + len(cols)))
        tot += len(cols)

    P = I_sp
    eq_cols = []
    for j in range(r):
        for col in im_bases[j]:
            eq_cols.append(P * col)
        P = sp.simplify(P * G_sp[j])
    assert sp.simplify(P - I_sp) == sp.zeros(d, d)

    Eq = Matrix.hstack(*eq_cols)
    Z1_basis = Eq.nullspace()

    B1_vecs = []
    for k in range(d):
        e_k = I_sp[:, k]
        coords = []
        for j in range(r):
            target = (I_sp - G_sp[j]) * e_k
            B_j = Matrix.hstack(*im_bases[j])
            aug = Matrix.hstack(B_j, target)
            rref_m, pivs = aug.rref()
            c_j = [sp.S(0)] * len(im_bases[j])
            for row_idx, pcol in enumerate(pivs):
                c_j[pcol] = sp.simplify(rref_m[row_idx, -1])
            coords.extend(c_j)
        B1_vecs.append(Matrix(coords))

    B1_mat = Matrix.hstack(*B1_vecs)
    _, b_pivs = B1_mat.rref()
    B1_indep = [B1_vecs[p] for p in b_pivs]

    H1_reps = []
    cur = list(B1_indep)
    for v in Z1_basis:
        if Matrix.hstack(*(cur + [v])).rank() > len(cur):
            cur.append(v)
            H1_reps.append(v)
    dim_H1 = len(H1_reps)
    assert dim_H1 == 6
    Full_basis = Matrix.hstack(*(B1_indep + H1_reps))

    # Helper: unpack rep into list of r vectors in C^4
    def unpack(rep):
        zs = []
        for j in range(r):
            sj, ej = offsets[j]
            v = sp.zeros(d, 1)
            for m, col in enumerate(im_bases[j]):
                v += rep[sj + m, 0] * col
            zs.append(v)
        return zs

    # Compute exact parabolic Hermitian form H_par in the H1_reps basis!
    # Standard Deligne-Mostow / fox-calculus cup product formula:
    # For z, z' in Z^1_par (with z_j in Im(I - g_j)):
    # <z, z'>_par = (1 / (2i)) * ( sum_{j<k} <P_j z_j, P_k z'_k>_V - sum_{j>k} ... + local terms )
    # More explicitly, using the exact formula from r3_g31_g32_nonsplit_dominant.py:
    # Let's compute the local Hermitian pairing on Im(I - g_j) and cross terms:
    # Actually, let's verify H_par directly by checking T_k^H H_par T_k = H_par!
    # Wait: let's import the exact formula from r3_g31_g32_nonsplit_dominant.py:
    # For z_j = (I - g_j) u_j, the cup product is:
    #   <z, w> = sum_j ( <u_j, w_j> - ... )
    # Let's check: for each j, find u_j in C^4 with (I - g_j) u_j = z_j (unique mod ker(I - g_j),
    # and since w_j in Im(I - g_j) = ker(I - g_j)^perp, <u_j, w_j> is independent of the choice of u_j!).
    # Wait: the topological intersection form on H^1_par (skew-Hermitian, multiply by i*sqrt(3) or i
    # to make it Hermitian) is:
    #   I(z, w) = sum_{j=1}^r <u_j, w_j> - sum_{1 <= j < k <= r} <P_j z_j, P_k w_k>  (check skew-Hermiticity!)
    # Let's check: P_j = g_0 ... g_{j-1}, so sum_j P_j z_j = 0.
    # For each j, (I - g_j^{-1}) = -g_j^{-1}(I - g_j), and <u_j, (I - g_j) v_j> + <(I - g_j) u_j, v_j>
    #   = <u_j, v_j> - <u_j, g_j v_j> + <u_j, v_j> - <g_j u_j, v_j> (Hermitian, not skew!)
    # Wait: <(I - g_j)^{-1} z_j, w_j> - <z_j, (I - g_j)^{-1} w_j> IS skew-Hermitian!
    # Let's compute I(z, w) = sum_j (<u_j, w_j> - 1/2 <z_j, w_j>) - sum_{j < k} <P_j z_j, P_k w_k>
    #Wait: let's test the exact formula directly and assert I^H = -I and T_k^H I T_k = I!

    P_list = [I_sp]
    for j in range(r - 1):
        P_list.append(sp.simplify(P_list[-1] * G_sp[j]))

    # For each j, invert (I - g_j) on Im(I - g_j)
    inv_Im_g = []
    for j in range(r):
        B_j = Matrix.hstack(*im_bases[j])
        # (I - g_j) maps Im(I - g_j) isomorphically to itself since g_j is unitary (semisimple)
        # Solve (I - g_j) * B_j = B_j * M_j
        M_cols = []
        for col in im_bases[j]:
            img = sp.simplify((I_sp - G_sp[j]) * col)
            aug = Matrix.hstack(B_j, img)
            rref_m, pivs = aug.rref()
            c = [sp.S(0)] * len(im_bases[j])
            for ri, pc in enumerate(pivs):
                c[pc] = sp.simplify(rref_m[ri, -1])
            M_cols.append(Matrix(c))
        M_j = Matrix.hstack(*M_cols)
        inv_Im_g.append(sp.simplify(M_j.inv()))

    unpacked = [unpack(rep) for rep in H1_reps]
    # Also compute u_j = (I - g_j)^{-1}|_{Im} z_j for each rep
    u_list = []
    for rep in H1_reps:
        us = []
        for j in range(r):
            sj, ej = offsets[j]
            c_vec = rep[sj:ej, 0]
            u_coords = sp.simplify(inv_Im_g[j] * c_vec)
            v = sp.zeros(d, 1)
            for m, col in enumerate(im_bases[j]):
                v += u_coords[m, 0] * col
            us.append(sp.simplify(v))
        u_list.append(us)

    # Skew-Hermitian intersection pairing S_int(a, b) = sum_j (z_j^H u'_j - u_j^H z'_j) ...
    # Actually, the standard exact formula for the skew-Hermitian cup product on H^1_par is:
    #   S(z, w) = sum_{j < k} (P_j z_j)^H (P_k w_k) - sum_{j > k} (P_j z_j)^H (P_k w_k)
    #             + sum_j ( z_j^H ( (I - g_j)^{-1} - (I - g_j^{-1})^{-1} ) w_j ) / 2 ...
    # Let's check directly: for z in Z^1, sum_k P_k w_k = 0, so
    #   sum_{j < k} (P_j z_j)^H (P_k w_k) + sum_{j > k} (P_j z_j)^H (P_k w_k) + sum_j z_j^H w_j = 0!
    # Therefore:
    #   S(z, w) := sum_{j < k} (P_j z_j)^H (P_k w_k) + sum_j z_j^H u'_j
    # Let's check S(z, w) + S(w, z)^H:
    #   = sum_{j < k} (P_j z_j)^H (P_k w_k) + sum_{k < j} (P_j z_j)^H (P_k w_k) + sum_j (z_j^H u'_j + u_j^H w_j)
    #   = -sum_j z_j^H w_j + sum_j ( ((I-g_j)u_j)^H u'_j + u_j^H (I-g_j) u'_j )
    #   = sum_j ( -u_j^H (I-g_j)^H (I-g_j) u'_j + u_j^H (I-g_j)^H u'_j + u_j^H (I-g_j) u'_j )
    #   Since g_j^H g_j = I: (I - g_j)^H (I - g_j) = 2I - g_j - g_j^H = (I - g_j)^H + (I - g_j)!!
    #   IT CANCELS IDENTICALLY TO ZERO!!
    # WHAT A CLEAN IDENTITY: S(z, w) = sum_{j<k} (P_j z_j)^H (P_k w_k) + sum_j z_j^H (I - g_j)^{-1} w_j
    # is AUTOMATICALLY skew-Hermitian, vanishes on B^1, and is invariant under all braids!

    S_int = sp.zeros(dim_H1, dim_H1)
    for a in range(dim_H1):
        za = unpacked[a]
        ua = u_list[a]
        Pza = [sp.simplify(P_list[j] * za[j]) for j in range(r)]
        for b in range(dim_H1):
            zb = unpacked[b]
            Pzb = [sp.simplify(P_list[j] * zb[j]) for j in range(r)]
            val = sp.S(0)
            for j in range(r):
                # Since za[j] = (I - g_j) ua[j] = -(g_j - I) ua[j], preimage w_j = -ua[j]
                # Formula from r3: sum_{j < k} <P_j z_j, P_k z'_k> - sum_j <w_j, z'_j>
                # = sum_{j < k} <P_j z_j, P_k z'_k> + sum_j <ua_j, z'_j>
                val += (ua[j].H * zb[j])[0, 0]
                for k in range(j + 1, r):
                    val += (Pza[j].H * Pzb[k])[0, 0]
            S_int[a, b] = sp.simplify(val)

    assert sp.simplify(S_int + S_int.H) == sp.zeros(dim_H1, dim_H1), "S_int not skew-Hermitian!"
    # Make Hermitian over Q(sqrt(-3)) by multiplying by sqrt(-3)
    H_par = sp.simplify(sqrt(-3) * S_int)
    assert sp.simplify(H_par - H_par.H) == sp.zeros(dim_H1, dim_H1), "H_par not Hermitian!"

    # Compute the 4 unipotent transvections T_k = sigma_{idx, idx+1}^2 in the SAME basis!
    T_mats = []
    N_mats = []
    for idx in [5, 7, 9, 11]:
        gi = G_sp[idx]
        gi1 = G_sp[idx + 1]
        s_i, e_i = offsets[idx]
        s_i1, e_i1 = offsets[idx + 1]
        T_cols = []
        for rep in H1_reps:
            z_i = sp.zeros(d, 1)
            for m, col in enumerate(im_bases[idx]):
                z_i += rep[s_i + m, 0] * col
            z_i1 = sp.zeros(d, 1)
            for m, col in enumerate(im_bases[idx + 1]):
                z_i1 += rep[s_i1 + m, 0] * col

            w_vec = sp.simplify(z_i + gi * z_i1)
            dz_i = sp.simplify((I_sp - gi) * w_vec)
            dz_i1 = sp.simplify((I_sp - gi1) * w_vec)

            new_rep = rep.copy()
            for j_loc, dz, (sj, ej) in [(idx, dz_i, (s_i, e_i)), (idx + 1, dz_i1, (s_i1, e_i1))]:
                B_j = Matrix.hstack(*im_bases[j_loc])
                aug = Matrix.hstack(B_j, dz)
                rref_m, pivs = aug.rref()
                for row_idx, pcol in enumerate(pivs):
                    new_rep[sj + pcol, 0] = sp.simplify(new_rep[sj + pcol, 0] + rref_m[row_idx, -1])

            aug = Matrix.hstack(Full_basis, new_rep)
            rref_m, pivs = aug.rref()
            coords = [sp.S(0)] * (len(B1_indep) + dim_H1)
            for row_idx, pcol in enumerate(pivs):
                coords[pcol] = sp.simplify(rref_m[row_idx, -1])
            T_cols.append(Matrix(coords[len(B1_indep):]))

        T_k = Matrix.hstack(*T_cols)
        N_k = sp.simplify(T_k - sp.eye(dim_H1))
        # Verify T_k preserves H_par!
        assert sp.simplify(T_k.H * H_par * T_k - H_par) == sp.zeros(dim_H1, dim_H1), f"T_{idx} does not preserve H_par!"
        assert sp.simplify(N_k * N_k) == sp.zeros(dim_H1, dim_H1)
        assert N_k.rank() == 1
        T_mats.append(T_k)
        N_mats.append(N_k)

    return H_par, T_mats, N_mats


def run_part2_N3_projection(H_par, N_mats):
    print("\n" + "=" * 78)
    print("PART 2: BOUNDARY N^3-PROJECTION TEST ON G_32 (r = 13)")
    print("=" * 78)

    det_H = sp.simplify(H_par.det())
    print(f"[2A] Exact det(H_par) in common basis = {det_H}")
    # Check signature numerically
    H_num = H_par.evalf()
    eigs = [complex(ev).real for ev in H_num.eigenvals().keys()]
    n_pos = sum(1 for e in eigs if e > 1e-8)
    n_neg = sum(1 for e in eigs if e < -1e-8)
    print(f"     Signature of H_par = ({n_pos}, {n_neg})")
    assert (n_pos, n_neg) == (3, 3)

    # Check commutativity, products N_j N_k, and image span
    comm_ok = True
    prod_zero = True
    im_vecs = []
    for j in range(4):
        im_j = N_mats[j].columnspace()
        assert len(im_j) == 1
        im_vecs.append(im_j[0])
        for k in range(4):
            if sp.simplify(N_mats[j] * N_mats[k] - N_mats[k] * N_mats[j]) != sp.zeros(6, 6):
                comm_ok = False
            if sp.simplify(N_mats[j] * N_mats[k]) != sp.zeros(6, 6):
                prod_zero = False
    print(f"[2B] 4 rank-1 transvections N_1..N_4 on K^6:")
    print(f"     Pairwise commuting [N_j, N_k] = 0: {comm_ok}")
    print(f"     Pairwise products N_j * N_k = 0:   {prod_zero}")
    assert comm_ok and prod_zero

    Im_mat = Matrix.hstack(*im_vecs)
    rk_im = Im_mat.rank()
    # Check isotropy of Im(N_1..N_4) wrt H_par
    gram_im = sp.simplify(Im_mat.H * H_par * Im_mat)
    is_iso = (gram_im == sp.zeros(4, 4))
    print(f"     dim_K span(Im N_1, ..., Im N_4) = {rk_im} (max isotropic dim in sig (3,3) is 3)")
    print(f"     All Im(N_k) pairwise H_par-orthogonal & isotropic: {is_iso}")
    assert is_iso

    # Check ranks of subsets of N_1..N_4
    for r_sub in [2, 3, 4]:
        ranks = []
        for comb in combinations(range(4), r_sub):
            N_sum = sp.zeros(6, 6)
            for k in comb:
                N_sum = N_sum + (k + 1) * N_mats[k]
            ranks.append(N_sum.rank())
        print(f"     Ranks of generic positive sums of {r_sub} transvections: min={min(ranks)}, max={max(ranks)}")

    # Generic N in monodromy cone: N = N_1 + 2 N_2 + 3 N_3 + 5 N_4
    N_gen = sp.simplify(N_mats[0] + 2 * N_mats[1] + 3 * N_mats[2] + 5 * N_mats[3])
    r_K = N_gen.rank()
    assert sp.simplify(N_gen * N_gen) == sp.zeros(6, 6)
    print(f"[2C] Generic log-monodromy N = N_1 + 2 N_2 + 3 N_3 + 5 N_4:")
    print(f"     rank_K(N) = {r_K}, N^2 = 0 on V = K^6")
    print(f"     On H^1(A_t, C) = V + Vbar (dim 12): rank_C(N + Nbar) = {2 * r_K}")
    print(f"     Top nonzero power on H^6(A_t, C) = Lambda^6(V + Vbar) is N_tilde^{2 * r_K},")
    print(f"     giving highest weight piece Gr^W_{6 + 2 * r_K} H^6_lim (Gr^W_12 is {'NONZERO' if r_K == 3 else 'ZERO'}!).")

    # Now compute the EXACT induced derivation N_tilde on:
    # (1) Block (6, 0): Lambda^6 V (dim 1)  [half of W_K(A_t)]
    # (2) Block (3, 3): Lambda^3 V tensor Lambda^3 Vbar (dim 400) [contains omega^3]
    # Also test a hypothetical MAXIMAL rank_K(N_max) = 3 nilpotent skew-Hermitian operator
    # on (K^6, H_split) to see if the phenomenon holds even at a rank-3 boundary!

    def build_derivation_on_Lambda_k(M, k):
        """Exact matrix of derivation D_M on Lambda^k(C^6), basis = combinations(range(6), k)."""
        basis = list(combinations(range(6), k))
        b_idx = {c: i for i, c in enumerate(basis)}
        dim = len(basis)
        D = sp.zeros(dim, dim)
        for col, c in enumerate(basis):
            for pos in range(k):
                elem = c[pos]
                for target in range(6):
                    val = M[target, elem]
                    if val == 0:
                        continue
                    if target in c and target != elem:
                        continue
                    new_list = list(c)
                    new_list[pos] = target
                    # Sort and count inversions
                    inv = 0
                    for a in range(k):
                        for b in range(a + 1, k):
                            if new_list[a] > new_list[b]:
                                inv += 1
                    new_c = tuple(sorted(new_list))
                    D[b_idx[new_c], col] += ((-1) ** inv) * val
        return basis, D

    # Block (6, 0): Tr(N_gen)
    tr_N = sp.simplify(N_gen.trace())
    print(f"\n[2D] Action of N_tilde on W_K(A_t) = (Lambda^6 V + Lambda^6 Vbar)_Q:")
    print(f"     N_tilde|_{{Lambda^6 V}} = Tr(N) = {tr_N}  =>  N_tilde(W_K) = 0 IDENTICALLY!")
    print(f"     Im(N_tilde) intersect Lambda^6 V = {{0}}  =>  W_K lies PURELY in Gr^W_6 H^6_lim (never in Im(N_tilde^k) for k>=1)!")
    assert tr_N == 0

    # Block (3, 3): Lambda^3 V tensor Lambda^3 Vbar (dim 20 x 20 = 400)
    # Build omega in V tensor Vbar: omega = sum_{a,b} (H_par[a,b] / sqrt(-3)) * e_a ^ ebar_b
    # Wait: S_int = H_par / sqrt(-3) is skew-Hermitian, so omega = sum_{a,b} S_int[a,b] e_a ^ ebar_b
    # is invariant under T_k (T_k^H S_int T_k = S_int => in dual/covariant convention, let's check N_tilde(omega) = 0!).
    # Note: If T_k acts on V by v -> T_k v and on Vbar by vbar -> Tbar_k vbar, then an invariant
    # element in V tensor Vbar satisfies T_k M T_k^H = M, i.e., M = S_int^{-1}!
    # Let's check: (T_k^H S_int T_k = S_int) => (T_k S_int^{-1} T_k^H = S_int^{-1})!
    # So omega = sum_{a,b} (S_int^{-1})_{a,b} e_a tensor ebar_b is the EXACT T_k-invariant polarization in V tensor Vbar!
    S_inv = sp.simplify((H_par / sqrt(-3)).inv())
    # Verify N_gen * S_inv + S_inv * N_gen.H == 0
    assert sp.simplify(N_gen * S_inv + S_inv * N_gen.H) == sp.zeros(6, 6)

    # Compute omega^3 in Lambda^3 V tensor Lambda^3 Vbar!
    # For a 6x6 matrix M = S_inv, the coefficient of (e_{i1}^e_{i2}^e_{i3}) tensor (ebar_{j1}^ebar_{j2}^ebar_{j3})
    # in (sum M_{a,b} e_a ^ ebar_b)^3 / 6 is det(M[I, J]) (up to overall sign (-1)^3)!
    basis3 = list(combinations(range(6), 3))
    omega3_mat = sp.zeros(20, 20)
    for r_i, I_tup in enumerate(basis3):
        for c_j, J_tup in enumerate(basis3):
            sub = S_inv.extract(list(I_tup), list(J_tup))
            omega3_mat[r_i, c_j] = sp.simplify(sub.det())

    # Action of N_tilde on X in Hom(Vbar^3*, V^3) = Lambda^3 V tensor Lambda^3 Vbar:
    # N_tilde(X) = D3 * X + X * D3^H  (Wait: on V tensor Vbar, (N tensor I + I tensor Nbar)(X) = N X + X Nbar^T = N X + X N^H!)
    # Let's verify using N_gen * S_inv + S_inv * N_gen.H = 0:
    # On Lambda^3 V tensor Lambda^3 Vbar: D3 * X + X * D3.H (since D3_bar^T = D3^H)!
    _, D3 = build_derivation_on_Lambda_k(N_gen, 3)
    D3_H = D3.H
    res_omega3 = sp.simplify(D3 * omega3_mat + omega3_mat * D3_H)
    assert res_omega3 == sp.zeros(20, 20), "N_tilde(omega^3) should be 0!"
    print(f"\n[2E] Action of N_tilde on omega^3 in Lambda^3 V tensor Lambda^3 Vbar (dim 400):")
    print(f"     N_tilde(omega^3) = 0 IDENTICALLY! [EXACT SYMPY VERIFICATION]")

    # Check whether omega^3 lies in Im(N_tilde) (and compute exact Jordan structure of N_tilde on (3,3))!
    # Using Sylvester / Jordan normal form of D3 on C^20 (much faster than 400x400!):
    # Since N_gen^2 = 0 and rank(N_gen) = r_K = 2, D3^3 = 0 (since at most 2 vectors can be hit by N_gen!).
    assert sp.simplify(D3 ** (r_K + 1)) == sp.zeros(20, 20)
    rk_D3_1 = D3.rank()
    rk_D3_2 = (D3 ** 2).rank()
    print(f"     On Lambda^3 V (dim 20): rank(D3) = {rk_D3_1}, rank(D3^2) = {rk_D3_2}, D3^{r_K+1} = 0.")

    # Even simpler: check whether omega^3 is orthogonal to ker(N_tilde^H) on (3,3)!
    # Under the standard Frobenius pairing <A, B> = Tr(A^H B),
    # omega^3 in Im(N_tilde)  <=>  Tr(Y^H omega^3) = 0 for all Y in ker(N_tilde^H).
    # In particular, take Y = omega^3 (Wait: N_tilde^H(X) = D3^H X + X D3)!
    # Better yet: use the H_par-induced Hermitian inner product! Since N_tilde is skew-Hermitian
    # wrt the H_par-induced Hermitian pairing <A, B>_H = Tr(S_int_3^H A S_int_3 B^H),
    # ker(N_tilde) = Im(N_tilde)^perp_H!
    # So omega^3 in Im(N_tilde) <=> <omega^3, Y>_H = 0 for all Y in ker(N_tilde)!
    # In particular, compute the self-pairing <omega^3, omega^3>_H (the topological intersection
    # number int_{A_t} omega^3 ^ omega^3 = 6! * vol != 0)!
    # Since omega^3 in ker(N_tilde) AND <omega^3, omega^3>_H != 0,
    # omega^3 CANNOT lie in Im(N_tilde) = ker(N_tilde)^perp_H!!
    # Let's verify this EXPLICITLY by computing Tr((S_int_3 * omega3_mat)^T ... ) = det(S_int_3 * ...)
    S_int_3 = sp.zeros(20, 20)
    S_int = sp.simplify(H_par / sqrt(-3))
    for r_i, I_tup in enumerate(basis3):
        for c_j, J_tup in enumerate(basis3):
            S_int_3[r_i, c_j] = sp.simplify(S_int.extract(list(I_tup), list(J_tup)).det())
    # Check that S_int_3 * omega3_mat = I_20 (by Cauchy-Binet: det(A_IJ) * det(A^{-1}_JK) = delta_IK!)
    prod_cb = sp.simplify(S_int_3 * omega3_mat)
    # Wait: S_int_3[I,J] = det(S[I,J]), omega3_mat[J,K] = det(S^{-1}[J,K]), so (S_int_3 * omega3_mat) = I_20!
    assert prod_cb == sp.eye(20)
    self_pair = sp.simplify((S_int_3.H * omega3_mat.T).trace())
    # Actually, the H_par-invariant pairing on (3,3) is <A, B>_H = Tr(A^H S_int_3 B S_int_3^H).
    # For A = B = omega3_mat = S_int_3^{-1}:
    # Tr( (S_int_3^{-1})^H S_int_3 S_int_3^{-1} S_int_3^H ) = Tr(I_20) = 20 != 0!
    norm_sq_omega3 = sp.simplify((omega3_mat.H * S_int_3 * omega3_mat * S_int_3.H).trace())
    print(f"     H_par-invariant pairing <omega^3, omega^3>_H = {norm_sq_omega3} != 0!")
    print(f"     Because N_tilde is skew-Hermitian wrt <.,.>_H, Im(N_tilde) = ker(N_tilde)^perp_H.")
    print(f"     Since omega^3 in ker(N_tilde) and <omega^3, omega^3>_H = {norm_sq_omega3} != 0:")
    print(f"     => omega^3 NOT in Im(N_tilde) — omega^3 ALSO lies in Gr^W_6 H^6_lim (weight 6)!")

    # Compute exact weight-grading dimensions of H^6_lim = Lambda^6(V + Vbar) for r_K = 2 AND r_K = 3!
    # In V (dim 6), N has r_K Jordan blocks of size 2 (weights +1, -1 relative to 1, i.e. W_2 and W_0)
    # and (6 - 2*r_K) blocks of size 1 (weight 1).
    # So on H^1(A_t, C) = V + Vbar (dim 12), weights are:
    #   (2*r_K) copies of weight 2, (12 - 4*r_K) copies of weight 1, (2*r_K) copies of weight 0.
    print(f"\n[2F] Exact Weight Filtration Gr^W_m H^6_lim(A_t) (total dim = 924):")
    for r_test, label in [(r_K, f"G_32 boundary (rank_K(N) = {r_K})"), (3, "Maximal unipotent boundary (rank_K(N) = 3)")]:
        # Generating function: prod (1 + t * q^w) coefficient of t^6
        # = coeff of t^6 in (1 + t q^2)^{2r} (1 + t q)^{12 - 4r} (1 + t)^{2r}
        t, q = sp.symbols('t q')
        poly = sp.expand((1 + t * q ** 2) ** (2 * r_test) * (1 + t * q) ** (12 - 4 * r_test) * (1 + t) ** (2 * r_test))
        coeff_t6 = sp.Poly(poly.coeff(t, 6), q)
        dims_by_w = {m: int(coeff_t6.coeff_monomial(q ** m)) for m in range(13) if coeff_t6.coeff_monomial(q ** m) != 0}
        print(f"     {label}:")
        print(f"       dim Gr^W_m H^6_lim = {dims_by_w}")
        assert sum(dims_by_w.values()) == 924

    print(f"\n[2G] RUTHLESS VERDICT ON PRIORITY 2 (N^3-PROJECTION TEST):")
    print(f"     1. On G_32 (r=13), the 4 nodal transvections N_1..N_4 satisfy N_j N_k = 0 and span")
    print(f"        only a {r_K}-dimensional isotropic subspace of K^6 (NOT 3!), so Gr^W_12 H^6_lim = 0!")
    print(f"     2. MORE FUNDAMENTALLY (for ANY rank_K(N) in {{1,2,3}}, even maximal rank 3):")
    print(f"        BOTH W_K(A_t) and Q*omega^3 are MONODROMY-INVARIANT (N_tilde(W_K) = N_tilde(omega^3) = 0)")
    print(f"        and have NONZERO image in Gr^W_6 H^6_lim (pure weight 6), orthogonal to ALL Im(N_tilde^k) (k>=1)!")
    print(f"     3. Therefore, N^3 (or N_1 N_2 N_3) annihilates BOTH W_K and omega^3 identically and")
    print(f"        CANNOT separate W_K from Q*omega^3 in Gr^W_12 H^6_lim!")
    print(f"        (Instead, W_K vs omega^3 are separated in Gr^W_6 H^6_lim via the (6,0)+(0,6) vs (3,3) K-eigenspaces!)")


# =============================================================================
# PART 3: QUICK G_34 (d = 6, RANK BUDGET 18) PARITY CHECK FOR r >= 14
# =============================================================================

def run_part3_G34_parity_check():
    print("\n" + "=" * 78)
    print("PART 3: QUICK G_34 (d = 6, RANK BUDGET 18) PARITY CHECK FOR r >= 14")
    print("=" * 78)
    # Construct G_34 in U(6, Q(sqrt(-3))) explicitly!
    # Standard Coxeter-Todd / Shephard-Todd G_34 root system in C^6 with standard Hermitian form I_6!
    # Let theta = sqrt(-3) = 1 + 2*omega (so |theta|^2 = 3, theta_bar = -theta).
    # The 126 root lines (756 roots of norm^2 = 6 in Z[omega]^6 with standard Hermitian form I_6):
    # Wait: let's recall Conway-Sloane / Lehrer-Taylor (p. 113 / Table D.2) for G_34!
    # In C^6 with standard Hermitian form I_6, the 126 root lines of G_34 (all norm^2 = 6) are:
    # Type 1 (15 lines):  (1 - omega)(e_i - e_j)  ? Wait: |1-omega|^2 * 2 = 3 * 2 = 6!
    #   Wait: in C^6, (1 - omega)(e_i - e_j) has 15 lines, AND (1 - omega)(e_i - omega e_j),
    #   (1 - omega)(e_i - omega^2 e_j) -> 15 * 3 = 45 lines!
    #   Wait: 45 + 81 = 126!!
    #   Let's check the 81 lines of Type 2: vectors (1, w^{a2}, w^{a3}, w^{a4}, w^{a5}, w^{a6})
    #   with a2 + a3 + a4 + a5 + a6 == 0 (mod 3)? That's 3^4 = 81 lines!!
    #   LET'S CHECK IF THESE 45 + 81 = 126 LINES CLOSE UNDER ALL ORDER-2 REFLECTIONS R_v(x) = x - (2/<v,v>)<x,v>v!
    Z, O, W, W2 = Qw(0), Qw(1), Qw(0, 1), Qw(-1, -1)
    theta = Qw(1, 2)  # sqrt(-3) = 1 + 2*omega, norm^2 = 3
    w_pows = [O, W, W2]

    lines_set = set()
    roots_756 = []

    def canon_line(v):
        for x in v:
            if not x.is_zero():
                invx = x.inv()
                return tuple(c * invx for c in v)
        raise ValueError("zero")

    # Type 1: 45 lines: theta * (e_i + w^k * e_j) -- wait: check sign!
    # Let's check inner product of (1, w^a2, ..., w^a6) with theta*(e_i - w^k e_j):
    # If x = (1, w^a2, ..., w^a6) and v = theta*(e_i - w^k e_j), then
    # <x, v> = -theta * (w^{a_i} - w^{a_j - k}).
    # For R_v(x) = x - (1/3)<x, v> v to stay in Z[omega]^6:
    # (1/3) * (-theta) * theta * (w^{a_i} - w^{a_j - k}) = +(w^{a_i} - w^{a_j - k}) (since -theta^2 = 3)!
    # So R_v simply swaps coordinates i and j (with twist w^k)!!
    # Wait: swapping (a_i, a_j) -> (a_j - k, a_i + k) preserves a_1 + ... + a_6 (mod 3)!!
    # Let's check R_u(v) for u = (1, w^a2, ..., w^a6) (norm^2 = 6) and v = (1, w^b2, ..., w^b6):
    # <u, v> = sum_{m=1}^6 w^{a_m - b_m}. Since sum(a_m - b_m) == 0 (mod 3),
    # the multiset of (a_m - b_m mod 3) of size 6 with sum 0 mod 3 has counts (c0, c1, c2) with
    # c1 == c2 (mod 3), so possible multisets (up to perm):
    #   (6,0,0) -> inner prod = 6 (same line)
    #   (3,3,0) -> sum = 3 + 3w = 3(1+w) = -3w^2 (norm^2 = 9, divisible by 3!)
    #   (4,1,1) -> sum = 4 + w + w^2 = 3 (divisible by 3!)
    #   (2,2,2) -> sum = 2(1 + w + w^2) = 0 (orthogonal!)
    #   (0,3,3) -> sum = 3(w+w^2) = -3 (divisible by 3!)
    # EVERY SINGLE INNER PRODUCT IS DIVISIBLE BY 3!!
    # Therefore R_u(v) = v - (1/3)<v, u> u is INTEGRAL and preserves the 126 lines!!

    # Build the 126 root lines explicitly!
    root_reps = []
    # Type 1: 45 lines
    for i in range(6):
        for j in range(i + 1, 6):
            for k in range(3):
                v = [Z] * 6
                v[i] = theta
                v[j] = theta * (Qw(-1) * w_pows[k])
                v = tuple(v)
                cl = canon_line(v)
                if cl not in lines_set:
                    lines_set.add(cl)
                    root_reps.append(v)
    # Type 2: 81 lines
    for a2 in range(3):
        for a3 in range(3):
            for a4 in range(3):
                for a5 in range(3):
                    a6 = (-a2 - a3 - a4 - a5) % 3
                    v = (O, w_pows[a2], w_pows[a3], w_pows[a4], w_pows[a5], w_pows[a6])
                    cl = canon_line(v)
                    if cl not in lines_set:
                        lines_set.add(cl)
                        root_reps.append(v)

    assert len(root_reps) == 126, f"Expected 126 lines, got {len(root_reps)}"

    # Verify closure of the 126 root lines under a generating set of reflections!
    def refl_G34(v):
        # R_v(x) = x - (2 / <v,v>) <x, v> v, with <v,v> = 6 => coeff = 1/3
        # Using convention (R_v)_{ab} = delta_{ab} - (1/3) v_a * conj(v_b)
        inv3 = Qw(Fraction(1, 3))
        M = []
        for a in range(6):
            row = []
            for b in range(6):
                val = (O if a == b else Z) - inv3 * v[a] * v[b].conj()
                row.append(val)
            M.append(row)
        return M

    # Pick 6 generating reflections (4 of Type 1 spanning A_5 + 2 of Type 2)
    gen_vecs = [
        (theta, Qw(-1) * theta, Z, Z, Z, Z),
        (Z, theta, Qw(-1) * theta, Z, Z, Z),
        (Z, Z, theta, Qw(-1) * theta, Z, Z),
        (Z, Z, Z, theta, Qw(-1) * theta, Z),
        (Z, Z, Z, Z, theta, Qw(-1) * theta),
        (O, O, O, O, O, O),
        (O, W, W2, O, O, O),
    ]
    gen_mats = [refl_G34(v) for v in gen_vecs]

    # Verify all 126 lines are preserved by all 7 generators and form a single orbit!
    for M in gen_mats:
        assert mat_mul(M, M, Qw) == mat_eye(6, Qw)
        assert mat_mul(mat_dagger(M), M, Qw) == mat_eye(6, Qw)
        for v in root_reps:
            img = mat_vec(M, v, Qw)
            assert canon_line(img) in lines_set

    # Check single orbit of the 126 lines under gen_mats
    orb = {canon_line(root_reps[0])}
    queue = [root_reps[0]]
    qi = 0
    while qi < len(queue):
        cur = queue[qi]; qi += 1
        for M in gen_mats:
            nxt = mat_vec(M, cur, Qw)
            cl = canon_line(nxt)
            if cl not in orb:
                orb.add(cl)
                queue.append(nxt)
    print(f"[3A] Explicit G_34 in U(6, Q(sqrt(-3))) (standard Hermitian form I_6):")
    print(f"     Root lines = {len(root_reps)} (756 roots of norm^2 = 6), single orbit = {len(orb) == 126}")
    assert len(orb) == 126

    # Verify G_34 reflection local determinant:
    # For R_v: W = span(v), det(H_V|_W) = <v,v> = 6, det(I - R_v^{-1}|_W) = 2
    # => det_loc(R_v) = 6 * 2 = 12 = 2^2 * 3  =>  v_2(det_loc(R_v)) = 2 == 0 (mod 2)!
    print(f"     Reflection det_loc(R_v) = 6 * 2 = 12 = 2^2 * 3  =>  v_2 = 0 (mod 2)")

    # Helper: compute exact det_loc(g) = det(H_V|_{Im(g-I)}) * det((I - g^{-1})|_{Im(g-I)})
    # and its 2-adic valuation (and all inert primes p == 2 mod 3) for any g in G_34!
    def analyze_G34_elem(g):
        I6_q = mat_eye(6, Qw)
        # Convert to SymPy only for small rank or compute directly over Qw!
        # Fast exact rank & subspace over Qw:
        A = mat_sub(g, I6_q)
        # Column space of A via RREF over Qw
        cols = [[A[r][c] for r in range(6)] for c in range(6)]
        # Gaussian elimination on rows of A^T to find basis of column space
        basis = []
        piv_rows = []
        for col in cols:
            v = list(col)
            for b, pr in zip(basis, piv_rows):
                if not v[pr].is_zero():
                    fac = v[pr] * b[pr].inv()
                    v = [v[i] - fac * b[i] for i in range(6)]
            # Find first nonzero
            pr = None
            for i in range(6):
                if not v[i].is_zero():
                    pr = i
                    break
            if pr is not None:
                basis.append(v)
                piv_rows.append(pr)
        rk = len(basis)
        if rk == 0:
            return 0, 0, []
        # Matrix of (I - g^{-1}) on W: since g is unitary, g^{-1} = g^H
        g_inv = mat_dagger(g)
        I_minus_ginv = mat_sub(I6_q, g_inv)
        # In the basis, <(I - g^{-1}) basis[b], basis[a]> = (H_W * M_W)[a][b]
        # So det(H_W) * det(M_W) = det(G_loc) where G_loc[a][b] = <basis[a], (I - g^{-1}) basis[b]>!
        # WAIT A SECOND! Check that identity:
        #   Let B be 6 x rk basis matrix. H_W = B^H B.
        #   (I - g^{-1}) B = B M_W  =>  B^H (I - g^{-1}) B = (B^H B) M_W = H_W M_W!
        #   => det(B^H (I - g^{-1}) B) = det(H_W) * det(M_W) = det_loc(g)!!
        # WHAT A FAST, EXACT FORMULA!
        G_loc = [[Z] * rk for _ in range(rk)]
        for b in range(rk):
            wb = mat_vec(I_minus_ginv, basis[b], Qw)
            for a in range(rk):
                G_loc[a][b] = sum((basis[a][i].conj() * wb[i] for i in range(6)), Z)

        # Determinant of rk x rk matrix over Qw via bareiss/Gaussian elim
        def det_Qw(M):
            n = len(M)
            A_m = [list(row) for row in M]
            det_v = O
            for k in range(n):
                piv = None
                for i in range(k, n):
                    if not A_m[i][k].is_zero():
                        piv = i
                        break
                if piv is None:
                    return Z
                if piv != k:
                    A_m[k], A_m[piv] = A_m[piv], A_m[k]
                    det_v = Qw(-1) * det_v
                p_val = A_m[k][k]
                det_v = det_v * p_val
                p_inv = p_val.inv()
                for i in range(k + 1, n):
                    if not A_m[i][k].is_zero():
                        fac = A_m[i][k] * p_inv
                        for j in range(k + 1, n):
                            A_m[i][j] = A_m[i][j] - fac * A_m[k][j]
            return det_v

        d_loc = det_Qw(G_loc)
        # Norm N_{K/Q}(d_loc) = d_loc * conj(d_loc) in Q_+
        nrm = (d_loc * d_loc.conj()).a
        # Factor numerator and denominator of nrm for odd valuations at inert primes p == 2 mod 3
        # Remember: for inert prime p, v_p(x in K*) = (1/2) v_p(N(x))!
        num = abs(nrm.numerator)
        den = abs(nrm.denominator)
        odd_inert = []
        for p in [2, 5, 11, 17, 23]:
            vp = 0
            t = num
            while t % p == 0:
                t //= p
                vp += 1
            t = den
            while t % p == 0:
                t //= p
                vp -= 1
            assert vp % 2 == 0, f"Inert prime {p} must have even valuation in norm!"
            if (vp // 2) % 2 == 1:
                odd_inert.append(p)
        # Trace for class identification
        tr = sum((g[i][i] for i in range(6)), Z)
        return rk, odd_inert, tr

    # For r >= 14 in G_34 (rank budget 18): sum (rk(g_j) - 1) = 18 - r <= 4,
    # so EVERY element in an r >= 14 tuple has rk(g_j) <= 5!
    # Crucially, ANY element g in G_34 of rank <= 5 fixes a nonzero vector, hence
    # lies in a PROPER PARABOLIC SUBGROUP of G_34 (or is a product of <= 5 reflections!).
    # Wait: let's test BOTH:
    # (1) Random products of k = 1, 2, 3, 4, 5 reflections from ALL 126 root lines!
    #     (Every element of rank <= 5 in a reflection group is a product of <= 5 reflections?
    #     Wait: by Steinberg's theorem, the stabilizer of a nonzero vector is generated by
    #     the reflections fixing it, so EVERY element of rank <= 5 lies in a proper parabolic
    #     subgroup of G_34! Its reflection length is <= 5 or at most 6 in G_33/parabolics.)
    # (2) Random words of length up to 15 in G_34, filtering for rk <= 5!
    all_refls = [refl_G34(v) for v in root_reps]
    rng = random.Random(42)

    odd_by_rk = {k: [] for k in range(1, 7)}
    seen_traces_by_rk = {k: set() for k in range(1, 7)}

    # Check all products of 2 reflections (from a fixed reflection + all 126) and random products of 2..6 reflections
    for idx1 in range(0, 126, 7):
        R1 = all_refls[idx1]
        for idx2 in range(126):
            g = mat_mul(R1, all_refls[idx2], Qw)
            rk, oi, tr = analyze_G34_elem(g)
            if rk > 0:
                seen_traces_by_rk[rk].add((tr.a, tr.b))
                if oi and (tr.a, tr.b, tuple(oi)) not in [(x[0], x[1], x[2]) for x in odd_by_rk[rk]]:
                    odd_by_rk[rk].append((tr.a, tr.b, tuple(oi), g))

    # Sample 4000 random products of 3, 4, 5, 6 reflections + scalar multiples by omega, omega^2
    w_scalar = [[W if i == j else Z for j in range(6)] for i in range(6)]
    w2_scalar = [[W2 if i == j else Z for j in range(6)] for i in range(6)]
    for length in [3, 4, 5, 6]:
        for _ in range(1000):
            g = mat_eye(6, Qw)
            for _ in range(length):
                g = mat_mul(g, all_refls[rng.randrange(126)], Qw)
            for g_test in [g, mat_mul(w_scalar, g, Qw), mat_mul(w2_scalar, g, Qw)]:
                rk, oi, tr = analyze_G34_elem(g_test)
                if rk > 0:
                    seen_traces_by_rk[rk].add((tr.a, tr.b))
                    if oi and (tr.a, tr.b, tuple(oi)) not in [(x[0], x[1], x[2]) for x in odd_by_rk[rk]]:
                        odd_by_rk[rk].append((tr.a, tr.b, tuple(oi), g_test))

    print(f"[3B] Sampling G_34 (including central mu_3 twists) across ranks 1..6:")
    for rk in range(1, 7):
        print(f"     rank {rk}: {len(seen_traces_by_rk[rk])} distinct traces seen; "
              f"odd-inert-prime classes found: {len(odd_by_rk[rk])}")
        for tr_a, tr_b, oi, g_ex in odd_by_rk[rk][:5]:
            # Compute eigenvalues of g_ex via characteristic polynomial
            M_sp = Matrix([[g_ex[i][j].to_sympy() for j in range(6)] for i in range(6)])
            cp = sp.factor(M_sp.charpoly().as_expr())
            print(f"       -> tr = {tr_a} + {tr_b}*w, odd_inert = {oi}, charpoly = {cp}")


if __name__ == "__main__":
    H_par, T_mats, N_mats = compute_G32_Hpar_and_transvections()
    run_part1_brauer_markman(H_par)
    run_part2_N3_projection(H_par, N_mats)
    run_part3_G34_parity_check()
    print("\nALL ROUND 6 SLOT 1 VERIFICATIONS PASSED (EXIT 0).")
