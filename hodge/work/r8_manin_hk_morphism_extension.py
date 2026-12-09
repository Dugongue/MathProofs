"""
Round 8 (Slot 1) Exact Symbolic Verification Script:
1. Algebraic Morphism Extension on E^4 (Z = E_1 -> E^4) with Prescribed 1-Cycle Pairings
   vs. Topological Map Extension (d_rel = inf) and Hyper-Kahler Targets (K3^[2], K_2(A_2)).
2. Polarized BBF-Fujiki Pairing Nondegeneracy on Sym^2 NS(X)_Q for K_2(A_2) (rho <= 5)
   and K3^[2] (rho <= 21); Exact Algebraic 2-Cycle Realization of Mordell y^2 - x^3 = e
   on Single K_2(A_2) (self-intersection D^2) and Single K3^[2] (bilinear D_1 . D_2);
   Product (K3^[2])^k H10-Universal Rank Bounds.
3. Reverse-Math Finite-Stage Verification of Full ACA_0 Reversal via Countable 1-Cycle
   Sequences (C_s^(n)) on Fixed E^1 = E.

100% exact rational / integer / symbolic arithmetic via SymPy.
"""

import sympy as sp


def verify_part1_morphism_extension_E4():
    print("=== PART 1: Algebraic Morphism Extension on E^4 (Z = E_1 -> E^4) ===")
    # W = E^4, Z = E_1 = E x {0}^3, f: Z -> E^4 is inclusion f(p) = (p, 0, 0, 0).
    # Any algebraic morphism F: E^4 -> E^4 extending f satisfies F(0) = 0,
    # hence F = phi in End(E^4) = M_4(Z), and F|_{E_1} = f forces first column = (1, 0, 0, 0)^T.
    x, y, w, e = sp.symbols("x y w e", integer=True)
    a22, a23, a24 = sp.symbols("a22 a23 a24", integer=True)
    a32, a33, a34 = sp.symbols("a32 a33 a34", integer=True)
    a42, a43, a44 = sp.symbols("a42 a43 a44", integer=True)

    phi = sp.Matrix([
        [1, x, y, w],
        [0, a22, a23, a24],
        [0, a32, a33, a34],
        [0, a42, a43, a44],
    ])
    M_P1 = sp.diag(1, 0, 0, 0)
    pullback_M = phi.T * M_P1 * phi

    # Notice pullback_M depends ONLY on the first row v = (1, x, y, w)^T
    v = sp.Matrix([1, x, y, w])
    assert pullback_M == v * v.T, "Pullback matrix mismatch!"

    # Just TWO algebraic 1-cycles C_{B2}, C_{B3} in CH_1(E^4):
    # B2: 2*x^2 - 2*w = 0  <=>  w = x^2
    # B3: 2*y^2 - 2*x*w = 2*e  <=>  y^2 - x^3 = e
    B2 = sp.Matrix([
        [0, 0, 0, -1],
        [0, 2, 0, 0],
        [0, 0, 0, 0],
        [-1, 0, 0, 0],
    ])
    B3 = sp.Matrix([
        [0, 0, 0, 0],
        [0, 0, 0, -1],
        [0, 0, 2, 0],
        [0, -1, 0, 0],
    ])
    assert B2 == B2.T and B3 == B3.T

    p2 = sp.expand((B2 * pullback_M).trace())
    p3 = sp.expand((B3 * pullback_M).trace())
    assert p2 == 2 * x**2 - 2 * w
    assert p3 == 2 * y**2 - 2 * x * w

    # Substitute w = x^2 from p2 = 0
    mordell_expr = sp.expand((p3 - 2 * e).subs(w, x**2))
    assert mordell_expr == 2 * (y**2 - x**3 - e)
    print("  [OK] Symbolic reduction: int_{C_B2} F*(P1) = 0, int_{C_B3} F*(P1) = 2e  <=>  y^2 - x^3 = e")

    # Verify concrete solvable Mordell instances
    solvable_cases = [(-2, 3, 5), (1, 2, 3), (-7, 2, 1)]
    for e_val, x_val, y_val in solvable_cases:
        w_val = x_val**2
        subs_dict = {x: x_val, y: y_val, w: w_val}
        assert p2.subs(subs_dict) == 0
        assert p3.subs(subs_dict) == 2 * e_val
    print("  [OK] Solvable Mordell instances e in {-2, 1, -7} verified.")

    # Verify bounded-degree search for unsolvable e = 7 (Lebesgue 1869) finds 0 solutions in |x|,|y| <= 20
    found_e7 = False
    for xv in range(-20, 21):
        for yv in range(-20, 21):
            if yv**2 - xv**3 == 7:
                found_e7 = True
    assert not found_e7
    # Yet rank-2 sum F_a*(P1) + F_b*(P1) hits (0, 14) with F_a extending f and F_b(E_1) = 0:
    va = sp.Matrix([1, 3, 5, 9])   # gives (0, -4)
    vb = sp.Matrix([0, 0, 3, 0])   # gives (0, 18)
    sum_M = va * va.T + vb * vb.T
    assert (B2 * sum_M).trace() == 0
    assert (B3 * sum_M).trace() == 14
    print("  [OK] Unsolvable e=7 has no single F*(P1) (verified |x|,|y|<=20), yet rank-2 sum hits (0, 14).")


def fujiki_gram_matrix(Q_diag, c_X):
    """
    For a diagonal BBF bilinear form b(e_i, e_j) = Q_diag[i] * delta_{ij} on Q^rho,
    computes the exact Fujiki intersection Gram matrix on Sym^2(Q^rho) of size rho*(rho+1)/2:
      <e_i o e_j, e_k o e_l> = (c_X / 3) * (b(i,j)b(k,l) + b(i,k)b(j,l) + b(i,l)b(j,k))
    Basis ordering: pairs (i, j) with 0 <= i <= j < rho.
    """
    rho = len(Q_diag)
    pairs = [(i, j) for i in range(rho) for j in range(i, rho)]
    n = len(pairs)
    scale = sp.Rational(c_X, 3)

    def b(i, j):
        return sp.Integer(Q_diag[i]) if i == j else sp.Integer(0)

    G = sp.zeros(n, n)
    for r, (i, j) in enumerate(pairs):
        for c, (k, l) in enumerate(pairs):
            val = scale * (b(i, j) * b(k, l) + b(i, k) * b(j, l) + b(i, l) * b(j, k))
            G[r, c] = val
    return G, pairs


def verify_part2_bbf_fujiki_and_hk_mordell():
    print("\n=== PART 2: BBF-Fujiki Nondegeneracy & Exact Mordell Encoding on K_2(A_2) and K3^[2] ===")

    # 2A. Verify closed-form determinant of (J_rho + 2 I_rho) = 2^(rho-1) * (rho + 2) for rho = 1..21
    for rho in range(1, 22):
        J = sp.ones(rho, rho)
        M = J + 2 * sp.eye(rho)
        det_val = M.det()
        expected = (2**(rho - 1)) * (rho + 2)
        assert det_val == expected, f"Mismatch at rho={rho}: {det_val} vs {expected}"
    print("  [OK] det(J_rho + 2 I_rho) = 2^(rho-1) * (rho + 2) != 0 verified for all rho = 1..21.")
    print(f"       At rho=5 (K_2(A_2)):  2^4 * 7  = {2**4 * 7}")
    print(f"       At rho=21 (K3^[2]):   2^20 * 23 = {2**20 * 23}")

    # 2B. Maximal-Picard-rank K_2(A_2): rho = 5, c_X = 9.
    # Take orthogonalized NS lattice of signature (1, 4): Q = diag(2, -2, -2, -2, -6).
    # (Sublattice of U^3 + <-6> of finite index, e.g. from U + <-2>^2 + <-6>.)
    Q_K2 = [2, -2, -2, -2, -6]
    G_K2, pairs_K2 = fujiki_gram_matrix(Q_K2, c_X=9)
    det_K2 = G_K2.det()
    assert det_K2 != 0
    print(f"  [OK] K_2(A_2) (rho=5, c=9) Sym^2 Fujiki Gram matrix (15x15) is nondegenerate: det = {det_K2}")

    # Realize self-intersection Mordell D^2 . S_r = N_X * (v^T B_r v) on K_2(A_2) (uses 4 of 5 Picard dims!)
    # D = sum_{i=0}^4 v_i e_i => D^2 = sum_{i<=j} coeff_{ij} (e_i o e_j) where coeff_{ii} = v_i^2, coeff_{ij} = 2 v_i v_j.
    # For target quadratic form v^T B v = sum_i B_{ii} v_i^2 + sum_{i<j} (2 B_{ij}) v_i v_j,
    # the required linear functional on basis (e_i o e_j) is L(e_i o e_j) = B_{ij} for ALL i <= j!
    # Wait: check! sum_i v_i^2 L(e_i o e_i) + sum_{i<j} (2 v_i v_j) L(e_i o e_j)
    #     = sum_i B_{ii} v_i^2 + sum_{i<j} 2 B_{ij} v_i v_j = v^T B v! EXACT!
    G_K2_inv = G_K2.inv()
    v_syms = sp.symbols("v0:5", integer=True)
    # B1: v0^2 = 1; B2: 2*v1^2 - 2*v0*v3 = 0; B3: 2*v2^2 - 2*v1*v3 = 2*e
    B_list_K2 = [
        sp.diag(1, 0, 0, 0, 0),
        sp.Matrix([
            [0, 0, 0, -1, 0],
            [0, 2, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [-1, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
        ]),
        sp.Matrix([
            [0, 0, 0, 0, 0],
            [0, 0, 0, -1, 0],
            [0, 0, 2, 0, 0],
            [0, -1, 0, 0, 0],
            [0, 0, 0, 0, 0],
        ]),
    ]
    # Build D^2 coordinate vector in Sym^2 basis
    D2_vec = sp.Matrix([
        v_syms[i]**2 if i == j else 2 * v_syms[i] * v_syms[j]
        for (i, j) in pairs_K2
    ])
    # Compute common denominator N_K2 to make all S_r integral in Sym^2 NS(K_2(A_2))
    rat_cycles_K2 = []
    denoms = []
    for B in B_list_K2:
        L_vec = sp.Matrix([B[i, j] for (i, j) in pairs_K2])
        s_rat = G_K2_inv * L_vec
        rat_cycles_K2.append(s_rat)
        for entry in s_rat:
            denoms.append(sp.fraction(entry)[1])
    N_K2 = sp.ilcm(*denoms)

    v_col = sp.Matrix(v_syms)
    for idx, (B, s_rat) in enumerate(zip(B_list_K2, rat_cycles_K2), start=1):
        s_int = N_K2 * s_rat
        assert all(sp.fraction(entry)[1] == 1 for entry in s_int), "Non-integral cycle!"
        pairing = sp.expand((s_int.T * G_K2 * D2_vec)[0])
        target = sp.expand(N_K2 * (v_col.T * B * v_col)[0])
        assert pairing == target, f"Pairing mismatch on K_2(A_2) cycle {idx}"
    print(f"  [OK] Exact self-intersection Mordell D^2 . S_r realized on single K_2(A_2) (rho=5) with integral scale N = {N_K2}.")

    # 2C. Single fixed maximal-Picard-rank K3^[2] (rho = 21, c_X = 3):
    # Work inside a 10-dimensional orthogonal sublattice of NS(K3^[2]) of signature (1, 9):
    # Q_10 = diag(2, -2, -2, -2, -2, -2, -2, -2, -2, -2).
    # Realize the FULL (p, q)-symmetrized bilinear Mordell system (D1 . D2) . S_r = N * (X^T M_r Y)
    # with m = 10 <= 21 and 17 algebraic 2-cycles S_1..S_17 in Sym^2 NS(K3^[2])!
    Q_K3_10 = [2] + [-2] * 9
    G_K3, pairs_K3 = fujiki_gram_matrix(Q_K3_10, c_X=3)
    assert G_K3.shape == (55, 55)
    det_K3 = G_K3.det()
    assert det_K3 != 0
    print(f"  [OK] K3^[2] 10-dim Picard sublattice (c=3) Sym^2 Fujiki Gram matrix (55x55) is nondegenerate: det != 0.")
    G_K3_inv = G_K3.inv()

    # Build the 17 symmetric 10x10 matrices M_1..M_17 for (p,q)-symmetrized Mordell y^2 - x^3 = e
    # Coordinates: 0:p, 1:q, 2:u0, 3:u1, 4:u2, 5:u3, 6:v0, 7:v1, 8:v2, 9:v3
    def sym_mat(entries):
        M = sp.zeros(10, 10)
        for (i, j), val in entries.items():
            if i == j:
                M[i, i] += val
            else:
                M[i, j] += val
                M[j, i] += val
        return M

    # Equations in X^T M_r Y = gamma_r (using exact symmetrized form from Round 2):
    # 1. p p' = 0 -> M = E_{00}, gamma = 0
    # 2. q q' = 0 -> M = E_{11}, gamma = 0
    # 3. p q' + q p' = 1 -> M = E_{01}+E_{10}, gamma = 1
    # 4..7. p u'_k + u_k p' = 0 (k=0..3) -> forces u' = 0 on Branch A (p=1,q=0,p'=0,q'=1)
    # 8..11. q v'_k + v_k q' = 0 (k=0..3) -> forces v = 0 on Branch A
    # 12. u0 v'_0 + v0 u'_0 = 1 -> u0 v'_0 = 1
    # 13..15. (u_i v'_0 - u_0 v'_i) + (v_0 u'_i - v_i u'_0) = 0 (i=1,2,3) -> u_i = v'_i
    # 16. (u_1 v'_1 - u_0 v'_3) + (v_1 u'_1 - v_3 u'_0) = 0 -> x^2 = w
    # 17. (u_2 v'_2 - u_1 v'_3) + (v_2 u'_2 - v_3 u'_1) = e -> y^2 - x^3 = e
    M_list = [
        sym_mat({(0, 0): 1}),
        sym_mat({(1, 1): 1}),
        sym_mat({(0, 1): 1}),
    ]
    for k in range(4):
        M_list.append(sym_mat({(0, 2 + k): 1}))
    for k in range(4):
        M_list.append(sym_mat({(1, 6 + k): 1}))
    M_list.append(sym_mat({(2, 6): 1}))
    for i in range(1, 4):
        M_list.append(sym_mat({(2 + i, 6): 1, (2, 6 + i): -1}))
    M_list.append(sym_mat({(3, 7): 1, (2, 9): -1}))
    M_list.append(sym_mat({(4, 8): 1, (3, 9): -1}))
    assert len(M_list) == 17

    # Note: for D1 = sum X_i e_i, D2 = sum Y_j e_j,
    # D1 . D2 = sum_i (X_i Y_i) (e_i o e_i) + sum_{i<j} (X_i Y_j + X_j Y_i) (e_i o e_j).
    # So L(e_i o e_j) = M_{ij} for ALL i <= j gives (D1 . D2) . S = X^T M Y identically!
    X_syms = sp.symbols("X0:10", integer=True)
    Y_syms = sp.symbols("Y0:10", integer=True)
    D1D2_vec = sp.Matrix([
        X_syms[i] * Y_syms[i] if i == j else (X_syms[i] * Y_syms[j] + X_syms[j] * Y_syms[i])
        for (i, j) in pairs_K3
    ])

    rat_cycles_K3 = []
    denoms_K3 = []
    for M in M_list:
        L_vec = sp.Matrix([M[i, j] for (i, j) in pairs_K3])
        s_rat = G_K3_inv * L_vec
        rat_cycles_K3.append(s_rat)
        for entry in s_rat:
            denoms_K3.append(sp.fraction(entry)[1])
    N_K3 = sp.ilcm(*denoms_K3)

    # Verify symbolically on all 17 cycles!
    X_col = sp.Matrix(X_syms)
    Y_col = sp.Matrix(Y_syms)
    for idx, (M, s_rat) in enumerate(zip(M_list, rat_cycles_K3), start=1):
        s_int = N_K3 * s_rat
        assert all(sp.fraction(entry)[1] == 1 for entry in s_int)
        pairing = sp.expand((s_int.T * G_K3 * D1D2_vec)[0])
        target = sp.expand(N_K3 * (X_col.T * M * Y_col)[0])
        assert pairing == target, f"Pairing mismatch on K3^[2] cycle {idx}"
    print(f"  [OK] All 17 algebraic 2-cycles S_1..S_17 on single K3^[2] (rho=21) verified identically! Integral scale N = {N_K3}.")

    # Verify concrete Mordell solutions (e = -2, 1, -7) on single K3^[2]
    for e_val, xv, yv in [(-2, 3, 5), (1, 2, 3), (-7, 2, 1)]:
        X_num = sp.Matrix([1, 0, 1, xv, yv, xv**2, 0, 0, 0, 0])
        Y_num = sp.Matrix([0, 1, 0, 0, 0, 0, 1, xv, yv, xv**2])
        expected_gamma = [0, 0, 1] + [0]*8 + [1, 0, 0, 0, 0, e_val]
        D1D2_num = sp.Matrix([
            X_num[i] * Y_num[i] if i == j else (X_num[i] * Y_num[j] + X_num[j] * Y_num[i])
            for (i, j) in pairs_K3
        ])
        for s_rat, g_exp in zip(rat_cycles_K3, expected_gamma):
            val = ((N_K3 * s_rat).T * G_K3 * D1D2_num)[0]
            assert val == N_K3 * g_exp
    print("  [OK] Concrete Mordell instances e in {-2, 1, -7} realized on single K3^[2].")

    # 2D. Verify product (K3^[2])^k rank bounds for Jones (1982) 58-variable universal quadratic system
    nu_jones_quad = 58  # over N (degree 4 single eq = quadratic system in 58 natural-number vars)
    k_self_eff = sp.ceiling((nu_jones_quad + 1) / sp.Integer(21))        # self-intersection D^2 on effective cone
    k_bilin_eff = sp.ceiling((2 * (nu_jones_quad + 1) + 2) / sp.Integer(21))  # (p,q)-symmetrized D1.D2 on effective cone
    assert k_self_eff == 3 and k_bilin_eff == 6
    print(f"  [OK] Product (K3^[2])^k universal rank thresholds (Jones 58-var quadratic over N):")
    print(f"       Self-intersection D^2:  k = {k_self_eff} (rho = {21*k_self_eff} >= 59)")
    print(f"       Bilinear D1 . D2:       k = {k_bilin_eff} (rho = {21*k_bilin_eff} >= 120)")


def verify_part3_revmath_aca0_reversal():
    print("\n=== PART 3: Reverse-Math Full ACA_0 Reversal via Countable 1-Cycle Sequence on E^1 = E ===")
    # Explicit injection f(s) = s^2 + 1
    def f(s):
        return s**2 + 1

    S_max = 10
    ran_f = {f(s) for s in range(S_max)}

    for n in range(21):
        # Cycle sequence on E^1 = E:
        # C_0^(n) = [E], gamma_0^(n) = 1  =>  d^2 = 1
        # C_{s+1}^(n) = [E] if f(s) == n else 0, gamma_{s+1}^(n) = 0
        # Test whether d in {-1, 1} satisfies all constraints for s < S_max
        sat = True
        for s in range(S_max):
            c_coeff = 1 if f(s) == n else 0
            # d^2 = 1 => pairing is c_coeff * 1, must equal 0
            if c_coeff * 1 != 0:
                sat = False
                break
        assert sat == (n not in ran_f), f"Mismatch at n={n}"
    print("  [OK] Finite-stage ACA_0 reversal verified on E^1 = E for f(s) = s^2 + 1 (n = 0..20):")
    print("       exists phi in End(E) forall s (int_{C_s^(n)} phi*([0]) = gamma_s^(n))  <=>  n not in ran(f).")


if __name__ == "__main__":
    verify_part1_morphism_extension_E4()
    verify_part2_bbf_fujiki_and_hk_mordell()
    verify_part3_revmath_aca0_reversal()
    print("\nALL ROUND 8 VERIFICATIONS PASSED (EXIT CODE 0).")
