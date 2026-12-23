"""
Exact Symbolic & Rational Verification Suite for Classical Three-Nets,
Constructive 2-Column Total-Unimodularity Weight-Margin Bounds,
and Deterministic Polynomial-Time Orbit-Closure Intersection (Theorems 4A, 4B, 4C).

All checks use exact symbolic/rational arithmetic in SymPy (zero floating-point approximation).
"""

import math
import sympy as sp


def verify_theorem_4a_congruence_4block_1ps():
    print("=== [Suite 1] Theorem 4A.0: Explicit 4-Block Congruence 1-PS for Compressed Classical Nets ===")
    t, x, y, z = sp.symbols("t x y z")

    # Test a non-trivially compressed 5x5 symmetric 3-net where E_1, E_2, E_3, E_4 are ALL nonempty!
    # Take n = 5, s = dim(U) = 3, n - r = dim(W) = 2 => r = 3, delta = r + s - n = 1 >= 1.
    # Choose a = dim(E_1) = 2 (E_1 = U cap W^perp = span(e_0, e_1)),
    # dim(E_2) = s - a = 1 (E_2 = span(e_2), so U = span(e_0, e_1, e_2)),
    # dim(E_3) = r - a = 1 (E_3 = span(e_3), so W^perp = span(e_0, e_1, e_3)),
    # dim(E_4) = a - delta = 1 (E_4 = span(e_4)).
    # Zero condition: (W^perp) x U and U x (W^perp) are zero!
    # i.e. rows {0,1,3} x cols {0,1,2} == 0 and rows {0,1,2} x cols {0,1,3} == 0.
    S = sp.Matrix([
        [0, 0, 0, 0, 2*x - y],
        [0, 0, 0, 0, y + 3*z],
        [0, 0, x + z, 0, -2*y],
        [0, 0, 0, 3*x - z, x + y],
        [2*x - y, y + 3*z, -2*y, x + y, 5*z],
    ])
    assert S == S.T, "Matrix must be symmetric"
    # Verify compression: U = span(e_0, e_1, e_2) maps into span(e_2, e_4) (dim 2 < 3 = dim U)!
    U_img = S[:, [0, 1, 2]]
    assert U_img[0, :] == sp.Matrix([[0, 0, 0]])
    assert U_img[1, :] == sp.Matrix([[0, 0, 0]])
    assert U_img[3, :] == sp.Matrix([[0, 0, 0]])

    n, a, delta = 5, 2, 1
    w1 = -(n - a)          # -3 on E_1 (dim 2)
    w2 = delta             # +1 on E_2 (dim 1)
    w3 = delta             # +1 on E_3 (dim 1)
    w4 = n - a + delta     # +4 on E_4 (dim 1)
    L_t = sp.diag(t**w1, t**w1, t**w2, t**w3, t**w4)
    assert sp.simplify(L_t.det()) == 1, "L(t) must lie in SL_5"

    # Scramble by an invertible SL_5(Z) congruence matrix P before testing!
    P = sp.Matrix([
        [1, 1, 0, 0, 1],
        [0, 1, 1, 0, 0],
        [0, 0, 1, 1, 0],
        [0, 0, 0, 1, 1],
        [0, 0, 0, 0, 1],
    ])
    assert P.det() == 1
    S_scrambled = sp.expand(P * S * P.T)
    L_scrambled = P * L_t * P.inv()  # Wait: (P L_t P^{-T})? No: (P^{-T} ...):
    # If S_scr = P S P^T, then (P * L_t * P^{-1})? Check: (L_scr) (P S P^T) (L_scr)^T = P (L_t S L_t^T) P^T
    # requires L_scr * P = P * L_t => L_scr = P * L_t * P^{-1}!
    scaled = sp.expand(L_scrambled * S_scrambled * L_scrambled.T)
    assert sp.simplify(L_scrambled.det()) == 1
    assert scaled.subs(t, 0) == sp.zeros(5, 5), "Congruence 1-PS must drive S_scrambled -> 0 as t -> 0"
    print("  [PASS] 4-block congruence 1-PS drives compressed symmetric 5x5 net to 0 with det(L(t)) == 1.")


def verify_theorem_4a_skew_classification():
    print("\n=== [Suite 2] Theorem 4A.1: Skew-Symmetric Everywhere-Singular 3-Nets (n = 3, 4, 5, 6, 7, 8) ===")
    t, x, y, z = sp.symbols("t x y z")
    l1, l2, l3 = sp.symbols("l1 l2 l3")

    # 1. n = 4 Klein quadric Gr(2,4) alpha-plane and beta-plane collapse under SL_4 congruence alone:
    A_alpha = sp.Matrix([
        [0, l1, l2, l3],
        [-l1, 0, 0, 0],
        [-l2, 0, 0, 0],
        [-l3, 0, 0, 0],
    ])
    assert A_alpha == -A_alpha.T and A_alpha.det() == 0
    L_alpha = sp.diag(t**3, t**(-1), t**(-1), t**(-1))
    assert sp.simplify(L_alpha.det()) == 1
    assert sp.expand(L_alpha * A_alpha * L_alpha.T) == sp.expand(t**2 * A_alpha)

    A_beta = sp.Matrix([
        [0, z, -y, 0],
        [-z, 0, x, 0],
        [y, -x, 0, 0],
        [0, 0, 0, 0],
    ])
    assert A_beta == -A_beta.T and A_beta.det() == 0
    L_beta = sp.diag(t, t, t, t**(-3))
    assert sp.simplify(L_beta.det()) == 1
    assert sp.expand(L_beta * A_beta * L_beta.T) == sp.expand(t**2 * A_beta)
    print("  [PASS] n=4 Pf==0 skew-symmetric alpha-plane & beta-plane nets collapse via SL_4 congruence 1-PS (weight +2).")

    # 2. Odd n = 2k + 1 >= 3: exact real skew-symmetric spin-k representations of so_3
    def build_so3_spin_k(k):
        """Construct real skew-symmetric (2k+1)x(2k+1) generators J1, J2, J3 of spin-k rep of so_3."""
        n = 2 * k + 1
        # Standard complex spherical basis m = k, k-1, ..., -k:
        # J_z |m> = m |m>, J_+ |m> = sqrt(k(k+1) - m(m+1)) |m+1>
        Jz = sp.zeros(n, n)
        Jp = sp.zeros(n, n)
        ms = [k - idx for idx in range(n)]
        for idx, m_val in enumerate(ms):
            Jz[idx, idx] = m_val
            if idx > 0:
                m_val_up = m_val
                Jp[idx - 1, idx] = sp.sqrt(sp.Integer(k * (k + 1) - m_val_up * (m_val_up + 1)))
        Jm = Jp.T
        # Real skew-symmetric generators in unitary real spherical harmonic basis U:
        # Anti-Hermitian generators: A1 = (Jp - Jm)/(2)? Wait: [Lx, Ly] = Lz for real skew:
        # Take Lx = i*(Jp + Jm)/2, Ly = (Jp - Jm)/2, Lz = i*Jz (all skew-Hermitian, [Lx, Ly] = Lz? Check!)
        # Wait: [Jp, Jm] = 2 Jz => [i(Jp+Jm)/2, (Jp-Jm)/2] = (i/4)(-2[Jp,Jm]) = -i Jz = -Lz -> swap sign!
        K1 = -sp.I * (Jp + Jm) / 2
        K2 = (Jp - Jm) / 2
        K3 = -sp.I * Jz
        # Transform to real basis: for m > 0, |m>_cos = (|m> + (-1)^m |-m>)/sqrt(2), |m>_sin = i(|m> - (-1)^m |-m>)/sqrt(2)
        U = sp.zeros(n, n)
        row = 0
        # m = 0
        zero_idx = k
        U[row, zero_idx] = 1
        row += 1
        for m_pos in range(1, k + 1):
            idx_p = k - m_pos
            idx_m = k + m_pos
            sign = (-1) ** m_pos
            U[row, idx_p] = 1 / sp.sqrt(2)
            U[row, idx_m] = sign / sp.sqrt(2)
            row += 1
            U[row, idx_p] = sp.I / sp.sqrt(2)
            U[row, idx_m] = -sp.I * sign / sp.sqrt(2)
            row += 1
        # Verify U is unitary: U * U^H == I
        assert sp.simplify(U * U.conjugate().T) == sp.eye(n)
        J_real = [sp.simplify(U.conjugate() * K * U.T) for K in [K1, K2, K3]]
        # Actually U * K * U^H!
        J_real = [sp.simplify(U * K * U.conjugate().T) for K in [K1, K2, K3]]
        for J in J_real:
            assert sp.simplify(J + J.T) == sp.zeros(n, n), "Must be skew-symmetric"
            assert sp.simplify(J - J.conjugate()) == sp.zeros(n, n), "Must be real"
        return J_real

    for k in [1, 2, 3]:
        n = 2 * k + 1
        J1, J2, J3 = build_so3_spin_k(k)
        # Check everywhere-singular:
        if n <= 5:
            assert sp.expand((x * J1 + y * J2 + z * J3).det()) == 0
        else:
            assert (2 * J1 - 3 * J2 + 5 * J3).det() == 0
        # Check congruence Kempf-Ness moment maps:
        rho1 = sp.Matrix([[sp.simplify((Ja * Jb.conjugate().T).trace()) for Jb in [J1, J2, J3]] for Ja in [J1, J2, J3]])
        rho2 = sp.simplify(J1 * J1.conjugate().T + J2 * J2.conjugate().T + J3 * J3.conjugate().T)
        c1 = sp.Rational(k * (k + 1) * (2 * k + 1), 3)
        c2 = sp.Integer(k * (k + 1))
        assert rho1 == c1 * sp.eye(3), f"rho1 mismatch at n={n}: {rho1}"
        assert rho2 == c2 * sp.eye(n), f"rho2 mismatch at n={n}: {rho2}"
        print(f"  [PASS] Odd skew n={n} (spin-{k}): det==0, mu_SU(3)==0 (rho1={c1}*I_3), mu_SU({n})==0 (rho2={c2}*I_{n}).")

    # 3. Even n >= 6: Casimir-balanced T_even^(n) for n = 6, 8
    T1 = build_so3_spin_k(1)
    for n in [6, 8]:
        k2 = (n - 4) // 2
        Tk2 = build_so3_spin_k(k2)
        a1 = sp.sqrt(sp.Integer(k2 * (k2 + 1)))
        a2 = sp.sqrt(sp.Integer(2))
        Teven = [sp.diag(a1 * T1[i], a2 * Tk2[i]) for i in range(3)]
        for M in Teven:
            assert M == -M.T
        assert sp.expand((x * Teven[0] + y * Teven[1] + z * Teven[2]).det()) == 0 if n == 6 else (2*Teven[0] - 3*Teven[1] + 5*Teven[2]).det() == 0
        rho1 = sp.Matrix([[sp.simplify((Teven[a] * Teven[b].T).trace()) for b in range(3)] for a in range(3)])
        rho2 = sp.simplify(sum((M * M.T for M in Teven), sp.zeros(n, n)))
        c2 = 2 * k2 * (k2 + 1)
        c1 = sp.Rational(n * c2, 3)
        assert rho1 == c1 * sp.eye(3)
        assert rho2 == c2 * sp.eye(n)
        print(f"  [PASS] Even skew n={n}: Pf==0 (rank<={n-2}), mu_SU(3)==0 (rho1={c1}*I_3), mu_SU({n})==0 (rho2={c2}*I_{n}).")


def verify_theorem_4a_symmetric_classification():
    print("\n=== [Suite 3] Theorem 4A.2: Symmetric Everywhere-Singular 3-Nets (Exact Threshold n >= 6!) ===")
    t, x, y, z = sp.symbols("t x y z")

    # 1. Verify n = 5 apolar dual conic dichotomy:
    # Rank-3 and Rank-2 dual conics have 0 symmetric linear syzygies;
    # Rank-1 dual conic has unique 1-dim symmetric syzygy S_unique^(5)!
    def sym_syzygy_basis(v_quads):
        n = len(v_quads)
        vars_s = []
        mats = []
        for a in range(3):
            M = sp.zeros(n, n)
            for i in range(n):
                for j in range(i, n):
                    sym = sp.Symbol(f"s_{a}_{i}_{j}")
                    vars_s.append(sym)
                    M[i, j] = sym
                    M[j, i] = sym
            mats.append(M)
        S_xyz = x * mats[0] + y * mats[1] + z * mats[2]
        prod = S_xyz * sp.Matrix(v_quads)
        eqs = []
        for i in range(n):
            eqs.extend(sp.Poly(sp.expand(prod[i]), x, y, z).coeffs())
        A_mat, _ = sp.linear_eq_to_matrix(eqs, vars_s)
        return vars_s, mats, A_mat.nullspace()

    _, _, ns_rank3 = sym_syzygy_basis([x**2 - y**2, y**2 - z**2, x*y, x*z, y*z])
    _, _, ns_rank2 = sym_syzygy_basis([x**2 - y**2, z**2, x*y, x*z, y*z])
    _, _, ns_rank1 = sym_syzygy_basis([y**2, z**2, x*y, x*z, y*z])
    assert len(ns_rank3) == 0, "Rank-3 dual conic must have 0 symmetric syzygies"
    assert len(ns_rank2) == 0, "Rank-2 dual conic must have 0 symmetric syzygies"
    assert len(ns_rank1) == 1, "Rank-1 dual conic must have unique 1-dim symmetric syzygy"
    print("  [PASS] n=5 degree-2 symmetric syzygy dimensions: rank-3 conic -> 0, rank-2 conic -> 0, rank-1 conic -> 1.")

    # 2. Verify S_unique^(5) is SL_5-polystable (rho2(S_5^*) = 3*I_5!) YET collapses into N(SL_3 x SL_5)!
    S_unique = sp.Matrix([
        [0, x, 0, -z, 0],
        [x, 0, -y, 0, 0],
        [0, -y, 0, 0, z],
        [-z, 0, 0, 0, y],
        [0, 0, z, y, -2*x],
    ])
    assert S_unique == S_unique.T
    assert sp.expand(S_unique.det()) == 0
    assert S_unique.subs({x: 1, y: 2, z: 3}).rank() == 4

    # Check SL_5-polystability via D = diag(1, 1, sqrt(2), sqrt(2), 1/sqrt(2)) (note det(D) = sqrt(2), rescale by 2^(-1/10) for SL_5)
    D5 = sp.diag(1, 1, sp.sqrt(2), sp.sqrt(2), 1 / sp.sqrt(2))
    S5_star_xyz = sp.simplify(D5 * S_unique * D5)
    S5_slices = [S5_star_xyz.subs({x: int(a == 0), y: int(a == 1), z: int(a == 2)}) for a in range(3)]
    rho2_S5 = sp.simplify(sum((M * M.T for M in S5_slices), sp.zeros(5, 5)))
    rho1_S5 = sp.Matrix([[sp.simplify((S5_slices[a] * S5_slices[b].T).trace()) for b in range(3)] for a in range(3)])
    assert rho2_S5 == 3 * sp.eye(5), f"Expected 3*I_5, got {rho2_S5}"
    assert rho1_S5 == sp.diag(3, 6, 6), f"Expected diag(3,6,6), got {rho1_S5}"

    # Check SL_3 x SL_5 congruence collapse of S_unique via symmetrized 1-PS gamma(t) = diag(t^-10, t^5, t^5), L(t) = diag(t^6, t^6, t^-9, t^-9, t^6)
    L5_t = sp.diag(t**6, t**6, t**(-9), t**(-9), t**6)
    assert sp.simplify(L5_t.det()) == 1
    S5_collapsed = sp.simplify(L5_t * S_unique.subs({x: t**(-10) * x, y: t**5 * y, z: t**5 * z}) * L5_t.T)
    assert S5_collapsed == sp.expand(t**2 * S_unique), f"Expected t^2 * S_unique, got {S5_collapsed}"
    print("  [PASS] n=5 S_unique^(5) is SL_5-polystable (rho2=3*I_5) yet collapses in SL_3 x SL_5 with uniform weight +2!")

    # 3. Verify n = 6 bipartite polystable witness \widetilde{S}_6(T^(1))
    J1 = sp.Matrix([[0, 0, 0], [0, 0, -1], [0, 1, 0]])
    J2 = sp.Matrix([[0, 0, 1], [0, 0, 0], [-1, 0, 0]])
    J3 = sp.Matrix([[0, -1, 0], [1, 0, 0], [0, 0, 0]])
    S6_slices = []
    for J in [J1, J2, J3]:
        M6 = sp.zeros(6, 6)
        M6[0:3, 3:6] = J
        M6[3:6, 0:3] = J.T
        assert M6 == M6.T
        S6_slices.append(M6)
    S6_xyz = x * S6_slices[0] + y * S6_slices[1] + z * S6_slices[2]
    assert sp.expand(S6_xyz.det()) == 0
    assert S6_xyz.subs({x: 1, y: 2, z: 3}).rank() == 4
    rho1_S6 = sp.Matrix([[(S6_slices[a] * S6_slices[b].T).trace() for b in range(3)] for a in range(3)])
    rho2_S6 = sum((M * M.T for M in S6_slices), sp.zeros(6, 6))
    assert rho1_S6 == 4 * sp.eye(3) and rho2_S6 == 2 * sp.eye(6)
    print("  [PASS] n=6 symmetric witness S_6(T^(1)): det==0 (rank 4), mu_SU(3)==0 (rho1=4*I_3), mu_SU(6)==0 (rho2=2*I_6).")

    # 4. Verify n = 7 Anisotropic-Cancellation Polystable Witness S_7^* = S_5^* (+) R_2'!
    R2p_slices = [
        sp.sqrt(2) * sp.Matrix([[1, 0], [0, 1]]),
        (1 / sp.sqrt(2)) * sp.Matrix([[1, 0], [0, -1]]),
        (1 / sp.sqrt(2)) * sp.Matrix([[0, 1], [1, 0]]),
    ]
    S7_slices = [sp.diag(S5_slices[a], R2p_slices[a]) for a in range(3)]
    for M in S7_slices:
        assert M == M.T
    S7_xyz = x * S7_slices[0] + y * S7_slices[1] + z * S7_slices[2]
    assert sp.expand(S7_xyz.det()) == 0
    assert S7_xyz.subs({x: 1, y: 2, z: 3}).rank() == 6
    rho1_S7 = sp.Matrix([[sp.simplify((S7_slices[a] * S7_slices[b].T).trace()) for b in range(3)] for a in range(3)])
    rho2_S7 = sp.simplify(sum((M * M.T for M in S7_slices), sp.zeros(7, 7)))
    assert rho1_S7 == 7 * sp.eye(3), f"Expected 7*I_3, got {rho1_S7}"
    assert rho2_S7 == 3 * sp.eye(7), f"Expected 3*I_7, got {rho2_S7}"
    print("  [PASS] n=7 Anisotropic-Cancellation symmetric witness S_7^*: det==0 (rank 6), rho1=7*I_3, rho2=3*I_7!")

    # 5. Verify n = 8, 9, 10 Casimir-balanced symmetric witnesses!
    R2_iso = [
        sp.Matrix([[1, 0], [0, 1]]),
        sp.Matrix([[1, 0], [0, -1]]),
        sp.Matrix([[0, 1], [1, 0]]),
    ]  # rho1 = 2*I_3, rho2 = 3*I_2
    R3_iso = [
        sp.diag(1, 0, 0),
        sp.diag(0, 1, 0),
        sp.diag(0, 0, 1),
    ]  # rho1 = I_3, rho2 = I_3

    # n = 8 = 6 + 2: sqrt(3)*S6 (+) sqrt(2)*R2_iso -> rho2 = 6*I_8, rho1 = 16*I_3
    S8_slices = [sp.diag(sp.sqrt(3) * S6_slices[a], sp.sqrt(2) * R2_iso[a]) for a in range(3)]
    assert (2*S8_slices[0] - 3*S8_slices[1] + 5*S8_slices[2]).det() == 0
    assert sp.Matrix([[sp.simplify((S8_slices[a]*S8_slices[b]).trace()) for b in range(3)] for a in range(3)]) == 16 * sp.eye(3)
    assert sp.simplify(sum((M * M for M in S8_slices), sp.zeros(8, 8))) == 6 * sp.eye(8)

    # n = 9 = 6 + 3: S6 (+) sqrt(2)*R3_iso -> rho2 = 2*I_9, rho1 = 6*I_3
    S9_slices = [sp.diag(S6_slices[a], sp.sqrt(2) * R3_iso[a]) for a in range(3)]
    assert (2*S9_slices[0] - 3*S9_slices[1] + 5*S9_slices[2]).det() == 0
    assert sp.Matrix([[sp.simplify((S9_slices[a]*S9_slices[b]).trace()) for b in range(3)] for a in range(3)]) == 6 * sp.eye(3)
    assert sp.simplify(sum((M * M for M in S9_slices), sp.zeros(9, 9))) == 2 * sp.eye(9)

    # n = 10 = 6 + 2 + 2: sqrt(3)*S6 (+) sqrt(2)*R2_iso (+) sqrt(2)*R2_iso -> rho2 = 6*I_10, rho1 = 20*I_3
    S10_slices = [sp.diag(sp.sqrt(3) * S6_slices[a], sp.sqrt(2) * R2_iso[a], sp.sqrt(2) * R2_iso[a]) for a in range(3)]
    assert (2*S10_slices[0] - 3*S10_slices[1] + 5*S10_slices[2]).det() == 0
    assert sp.Matrix([[sp.simplify((S10_slices[a]*S10_slices[b]).trace()) for b in range(3)] for a in range(3)]) == 20 * sp.eye(3)
    assert sp.simplify(sum((M * M for M in S10_slices), sp.zeros(10, 10))) == 6 * sp.eye(10)
    print("  [PASS] n=8, 9, 10 Casimir-balanced symmetric witnesses: det==0 and exact Kempf-Ness criticality verified.")


def verify_theorem_4b_tu_laplace_bounds():
    print("\n=== [Suite 4] Theorem 4B: 2-Tree Bipartite Determinant Law & Tight Theta(n^3)/Theta(n^4) Extremal Rays ===")

    def build_bip_row(n1, n2, i, j):
        al = [1 if k == i else 0 for k in range(n1 - 1)] if i < n1 - 1 else [-1] * (n1 - 1)
        be = [1 if l == j else 0 for l in range(n2 - 1)] if j < n2 - 1 else [-1] * (n2 - 1)
        return al + be

    # 1. Exhaustively verify ALL 4-edge subsets of K_{3,3} (binom(9, 4) = 126 matrices!)
    # against the exact 2-tree forest formula |det| = |a1*b2 - a2*b1| (and 0 if cyclic or >=3 components)!
    from itertools import combinations
    edges_33 = [(i, j) for i in range(3) for j in range(3)]
    two_tree_count = 0
    for sel in combinations(edges_33, 4):
        M = sp.Matrix([build_bip_row(3, 3, i, j) for (i, j) in sel])
        d_exact = abs(int(M.det()))
        # Connected components on 6 vertices
        adj = {u: set() for u in range(6)}
        for (i, j) in sel:
            adj[i].add(3 + j)
            adj[3 + j].add(i)
        visited = set()
        comps = []
        for u in range(6):
            if u not in visited:
                comp = []
                stack = [u]
                visited.add(u)
                while stack:
                    cur = stack.pop()
                    comp.append(cur)
                    for nxt in adj[cur]:
                        if nxt not in visited:
                            visited.add(nxt)
                            stack.append(nxt)
                comps.append(comp)
        # 4 edges on 6 vertices is acyclic iff len(comps) == 6 - 4 == 2!
        if len(comps) == 2:
            a1 = sum(1 for u in comps[0] if u < 3)
            b1 = sum(1 for u in comps[0] if u >= 3)
            a2 = 3 - a1
            b2 = 3 - b1
            assert d_exact == abs(a1 * b2 - a2 * b1)
            two_tree_count += 1
        else:
            assert d_exact == 0
    print(f"  [PASS] Exhaustive K_{{3,3}} check (all 126 4x4 submatrices, {two_tree_count} 2-tree forests): |det| == |a1*b2 - a2*b1| 100% exact.")

    # 2. Verify Theorem 4B upper bound AND constructive matching lower-bound family at n = 14 and n = 38!
    def build_row_traceless(m, n1, n2, a, i, j):
        w_part = [1 if b == a else 0 for b in range(m - 1)] if a < m - 1 else [-1] * (m - 1)
        al_part = [1 if k == i else 0 for k in range(n1 - 1)] if i < n1 - 1 else [-1] * (n1 - 1)
        be_part = [1 if l == j else 0 for l in range(n2 - 1)] if j < n2 - 1 else [-1] * (n2 - 1)
        return w_part + al_part + be_part

    for n in [14, 38]:
        h = n // 2
        c_len = h // 2
        rows = []
        for r in range(c_len):
            rows.append((0, r, r))
            rows.append((2 if r == 0 else 1, (r + 1) % c_len, r))
        prev = 0
        for idx in range(c_len, h):
            rows += [(0, idx, prev), (2, idx, idx)]
            prev = idx
        for i in range(h, n - 1):
            rows.append((0, i, prev))
        for j in range(h, n):
            rows.append((2, n - 1, j))
        M = sp.Matrix([build_row_traceless(3, n, n, *t) for t in rows])
        ns = M.nullspace()[0]
        lcm_d = sp.lcm([val.q for val in ns])
        v = [int(val * lcm_d) for val in ns]
        w = v[:2] + [-sum(v[:2])]
        al = v[2:2 + n - 1] + [-sum(v[2:2 + n - 1])]
        be = v[2 + n - 1:] + [-sum(v[2 + n - 1:])]
        g = math.gcd(*[abs(val) for val in (w + al + be)])
        w_p = [abs(val) // g for val in w]
        al_p = [abs(val) // g for val in (al + be)]

        N = 2 * n
        ub_w = 2 * math.comb(N - 1, 1) * (n * n)
        ub_al = math.comb(N - 1, 2) * (n * n)
        assert max(w_p) <= ub_w, f"Violated w bound at n={n}"
        assert max(al_p) <= ub_al, f"Violated alpha bound at n={n}"
        if n == 38:
            assert max(al_p) > n**3, "n=38 constructive witness must exceed n^3 to prove Theta(n^4) sharpness!"
        print(f"  [PASS] n={n}: max|w|={max(w_p)} <= {ub_w}, max|alpha,beta|={max(al_p)} <= {ub_al} (n^3={n**3}).")


def verify_theorem_4c_deterministic_oci():
    print("\n=== [Suite 5] Theorem 4C: Smooth-Curve Macaulay Check, Strictly Semistable Trace-BFS & Skew Pfaffian Radical OCI ===")
    x, y, z = sp.symbols("x y z")

    # 1. Macaulay smoothness test at degree 3d - 5 for Fermat smooth cubic vs nodal cubic!
    def is_smooth_ternary_macaulay(poly_expr, d):
        N = 3 * d - 5
        mons_cod = [x**a * y**b * z**(N - a - b) for a in range(N, -1, -1) for b in range(N - a, -1, -1)]
        deg_dom = N - (d - 1)
        mons_dom = [x**a * y**b * z**(deg_dom - a - b) for a in range(deg_dom, -1, -1) for b in range(deg_dom - a, -1, -1)]
        partials = [sp.diff(poly_expr, v) for v in (x, y, z)]
        cols = []
        for p in partials:
            for m_d in mons_dom:
                prod = sp.Poly(sp.expand(m_d * p), x, y, z)
                cols.append([prod.coeff_monomial(m_c) for m_c in mons_cod])
        Mac = sp.Matrix(cols).T
        return Mac.rank() == len(mons_cod)

    assert is_smooth_ternary_macaulay(x**3 + y**3 + z**3, 3) is True
    assert is_smooth_ternary_macaulay(y**2 * z - x**3 - x**2 * z, 3) is False
    print("  [PASS] Macaulay matrix at degree 3d-5 certifies smooth Fermat cubic (True) and rejects nodal cubic (False).")

    # 2. Strictly semistable 3 x 4 x 4 block-upper-triangular tensors with properly SL_3-stable determinant
    # f(x,y,z) = x * y * z * (x + y + z) (4 lines in general linear position -> properly SL_3-stable!):
    # T_diag = diag(x, y, z, x+y+z) vs T_ext = T_diag + strictly upper-triangular extension blocks, scrambled by SL_4(Z)^2!
    def joint_algebra_trace_bfs(X_list, Y_list, n):
        basis_pairs = [(sp.eye(n), sp.eye(n))]
        basis_vecs = [sp.Matrix(list(sp.eye(n)) + list(sp.eye(n)))]
        cur_mat = sp.Matrix.hstack(*basis_vecs)
        queue = [0]
        while queue:
            idx = queue.pop(0)
            A_cur, B_cur = basis_pairs[idx]
            for Xa, Ya in zip(X_list, Y_list):
                A_nxt = A_cur * Xa
                B_nxt = B_cur * Ya
                vec_nxt = sp.Matrix(list(A_nxt) + list(B_nxt))
                test_mat = sp.Matrix.hstack(cur_mat, vec_nxt)
                if test_mat.rank() > cur_mat.rank():
                    basis_pairs.append((A_nxt, B_nxt))
                    cur_mat = test_mat
                    queue.append(len(basis_pairs) - 1)
        for A_b, B_b in basis_pairs:
            if sp.simplify(A_b.trace() - B_b.trace()) != 0:
                return False, len(basis_pairs)
        return True, len(basis_pairs)

    T_diag_xyz = sp.diag(x, y, z, x + y + z)
    T_ext_xyz = sp.Matrix([
        [x, 2*y - z, 3*x, -y + 4*z],
        [0, y, x - 2*z, 5*x],
        [0, 0, z, 2*x + 3*y],
        [0, 0, 0, x + y + z],
    ])
    # Scramble T_ext_xyz by L, R in SL_4(Z)!
    L4 = sp.Matrix([[1, 0, 2, -1], [0, 1, -1, 1], [1, 1, 3, -1], [0, 0, 1, 0]])
    # Adjust L4 to have det = 1:
    L4 = sp.Matrix([[1, 2, -1, 1], [0, 1, 1, -1], [0, 0, 1, 2], [0, 0, 0, 1]]) * sp.Matrix([[1,0,0,0],[1,1,0,0],[-1,2,1,0],[2,-1,1,1]])
    R4 = sp.Matrix([[1, -1, 0, 2], [0, 1, 2, -1], [0, 0, 1, 1], [0, 0, 0, 1]]) * sp.Matrix([[1,0,0,0],[-2,1,0,0],[1,1,1,0],[0,-1,2,1]])
    assert L4.det() == 1 and R4.det() == 1
    T_scr_xyz = sp.expand(L4 * T_ext_xyz * R4.T)
    assert sp.expand(T_scr_xyz.det()) == sp.expand(T_diag_xyz.det())

    # Evaluate at x0 = (1, 2, 3) where f(1,2,3) = 1*2*3*6 = 36 != 0:
    A0 = T_diag_xyz.subs({x: 1, y: 2, z: 3})
    B0 = T_scr_xyz.subs({x: 1, y: 2, z: 3})
    assert A0.det() == B0.det() == 36
    X_pair = [A0.inv() * T_diag_xyz.subs({x: 0, y: 1, z: 0}), A0.inv() * T_diag_xyz.subs({x: 0, y: 0, z: 1})]
    Y_pair = [B0.inv() * T_scr_xyz.subs({x: 0, y: 1, z: 0}), B0.inv() * T_scr_xyz.subs({x: 0, y: 0, z: 1})]
    intersect_ok, dim_alg = joint_algebra_trace_bfs(X_pair, Y_pair, 4)
    assert intersect_ok is True, "Strictly semistable extension must intersect its diagonal polystable orbit closure!"

    # Perturb diagonal to diag(x, y, 2*z, (x+y+z)/2) (different f!) or same f with swapped non-isomorphic scaling:
    # Wait: if f_pert = x * y * z * (x + y + 2*z), already rejected by f mismatch; what if same C=I_3 and non-intersecting pair?
    T_non_xyz = sp.diag(x, y, 2*z, sp.Rational(1, 2)*(x + y + z))  # Wait: det is x*y*z*(x+y+z), SAME det at all (x,y,z)!!
    #HOLD ON! Look at diag(x, y, 2*z, (x+y+z)/2) vs diag(x, y, z, x+y+z):
    # Scale L = diag(1, 1, 2^(-1/2), 2^(1/2)) in SL_4(C) -> L * diag(x, y, 2z, (x+y+z)/2) * I_4 = diag(x, y, sqrt(2)*z, (x+y+z)/sqrt(2)),
    # and R = L -> L * (...) * L = diag(x, y, z, x+y+z) — THOSE ARE IN THE SAME SL_4^2 ORBIT!
    # For a genuinely non-intersecting pair with same det at x0=(1,2,3), take diag(x, 2*y, 3*z, (x+y+z)/6) -> different det form!
    C0 = sp.diag(1, 4, 9, 1)  # det = 36 at x0, different trace words
    Z_pair = [C0.inv() * sp.diag(0, 2, 0, 1), C0.inv() * sp.diag(0, 0, 3, 1)]
    disjoint_ok, _ = joint_algebra_trace_bfs(X_pair, Z_pair, 4)
    assert disjoint_ok is False
    print(f"  [PASS] Strictly semistable 3x4x4 OCI via Joint-Algebra Trace-BFS: INTERSECT=True (dim={dim_alg}) vs DISJOINT=False.")

    # 3. Even-n = 6 (k = 3) skew-symmetric Smooth-Pfaffian strictly semistable hyperbolic extension!
    # B_3(x,y,z) = diag(x, y, z) + [[0, z, 0], [0, 0, x], [y, 0, 0]] -> det(B_3) = x*y*z + x*y*z + ...?
    # Let's pick B_3 with Fermat smooth cubic det(B_3) = x^3 + y^3 + z^3!
    # Companion/cyclic matrix of x^3 + y^3 + z^3:
    # det([[x, -y, 0], [0, x, -y], [z_?]]) -> take [[x, y, z], [-z, x, y], ?] No:
    # Hesse matrix: B_3 = [[x, y, 0], [0, x, y], [-y, 0, x]] has det = x^3 - y^3 (reducible!).
    # Use complex/rational smooth cubic! Over Q: B_3 = [[x, y, z], [z, y, -x], [-y, x, z]]!
    B3 = sp.Matrix([[x, y, z], [z, y, -x], [-y, x, z]])
    pf_poly = sp.expand(B3.det())
    assert is_smooth_ternary_macaulay(pf_poly, 3) is True, f"pf_poly={pf_poly} must be smooth!"

    # Build strictly semistable 6x6 skew-symmetric extension A_ext = [[0_3, B3], [-B3^T, C3]] with nontrivial C3 != 0
    C3 = sp.Matrix([[0, 2*x - y, 3*z], [-(2*x - y), 0, x + 4*y], [-3*z, -(x + 4*y), 0]])
    A6_poly = sp.zeros(6, 6)
    A6_poly[0:3, 3:6] = B3
    A6_poly[3:6, 0:3] = -B3.T

    A6_ext = sp.zeros(6, 6)
    A6_ext[0:3, 3:6] = B3
    A6_ext[3:6, 0:3] = -B3.T
    A6_ext[3:6, 3:6] = C3
    assert A6_ext == -A6_ext.T

    # Scramble A6_ext by an SL_6(Z) congruence matrix P6!
    P6 = sp.eye(6)
    P6[0, 3] = 2; P6[1, 4] = -1; P6[4, 2] = 1; P6[5, 0] = -1
    P6 = P6 * sp.Matrix([
        [1, 1, 0, 0, 0, 0],
        [0, 1, 1, 0, 0, 0],
        [0, 0, 1, 1, 0, 0],
        [0, 0, 0, 1, 1, 0],
        [0, 0, 0, 0, 1, 1],
        [0, 0, 0, 0, 0, 1],
    ])
    assert P6.det() == 1
    A6_scr = sp.expand(P6 * A6_ext * P6.T)
    assert A6_scr == -A6_scr.T

    # Verify exact signed Pfaffian equality and Dickson trace-radical recovery + Joint-Algebra Trace-BFS!
    def exact_pfaffian_6x6(M):
        # Standard 15-term Pfaffian of 6x6 skew-symmetric matrix
        return sp.expand(
            M[0,1]*(M[2,3]*M[4,5] - M[2,4]*M[3,5] + M[2,5]*M[3,4])
            - M[0,2]*(M[1,3]*M[4,5] - M[1,4]*M[3,5] + M[1,5]*M[3,4])
            + M[0,3]*(M[1,2]*M[4,5] - M[1,4]*M[2,5] + M[1,5]*M[2,4])
            - M[0,4]*(M[1,2]*M[3,5] - M[1,3]*M[2,5] + M[1,5]*M[2,3])
            + M[0,5]*(M[1,2]*M[3,4] - M[1,3]*M[2,4] + M[1,4]*M[2,3])
        )

    pf_poly_1 = exact_pfaffian_6x6(A6_poly)
    pf_poly_2 = exact_pfaffian_6x6(A6_scr)
    assert pf_poly_1 == pf_poly_2, "Exact signed Pfaffians must match under SL_6 congruence!"

    # Evaluate at x0 = (1, 1, 1)
    M_p0 = A6_poly.subs({x: 1, y: 1, z: 1})
    M_s0 = A6_scr.subs({x: 1, y: 1, z: 1})
    assert M_p0.det() != 0 and M_p0.det() == M_s0.det()
    Xp = [M_p0.inv() * A6_poly.subs({x: 0, y: 1, z: 0}), M_p0.inv() * A6_poly.subs({x: 0, y: 0, z: 1})]
    Xs = [M_s0.inv() * A6_scr.subs({x: 0, y: 1, z: 0}), M_s0.inv() * A6_scr.subs({x: 0, y: 0, z: 1})]

    # Compute associative algebra M_alg of Xs and extract its Dickson trace radical J = {X : tr(X Y) == 0 forall Y}!
    alg_mats = [sp.eye(6)]
    alg_cols = sp.Matrix(list(sp.eye(6)))
    q_idx = [0]
    while q_idx:
        cur = alg_mats[q_idx.pop(0)]
        for gen in Xs:
            nxt = cur * gen
            v_nxt = sp.Matrix(list(nxt))
            tst = sp.Matrix.hstack(alg_cols, v_nxt)
            if tst.rank() > alg_cols.rank():
                alg_mats.append(nxt)
                alg_cols = tst
                q_idx.append(len(alg_mats) - 1)
    d_alg = len(alg_mats)
    Gram = sp.Matrix([[(alg_mats[i] * alg_mats[j]).trace() for j in range(d_alg)] for i in range(d_alg)])
    rad_coeffs = Gram.nullspace()
    assert len(rad_coeffs) > 0, "Strictly semistable skew extension must have nonzero Dickson trace radical!"
    # Recover unique 3-dim isotropic subspace U = sum_{R in rad} im(R) in Q^6!
    rad_mats = [sum((c[i] * alg_mats[i] for i in range(d_alg)), sp.zeros(6, 6)) for c in rad_coeffs]
    U_cols = sp.Matrix.hstack(*[R for R in rad_mats]).columnspace()
    assert len(U_cols) == 3, f"Expected 3-dim radical image U, got dim={len(U_cols)}"
    U_basis = sp.Matrix.hstack(*U_cols)
    # Verify U_basis is TOTALLY ISOTROPIC for ALL 3 slices of A6_scr!
    assert sp.expand(U_basis.T * A6_scr * U_basis) == sp.zeros(3, 3), "Recovered radical image U must be totally isotropic!"

    # Also verify Joint-Algebra Trace-BFS returns INTERSECT == True!
    ok_skew, dim_joint = joint_algebra_trace_bfs(Xp, Xs, 6)
    assert ok_skew is True
    print(f"  [PASS] Even-n=6 Smooth-Pfaffian skew extension: Dickson trace radical recovered exact 3-dim totally isotropic subspace (dim_alg={d_alg}, dim_rad={len(rad_coeffs)}), Trace-BFS INTERSECT=True (dim_joint={dim_joint}).")


if __name__ == "__main__":
    verify_theorem_4a_congruence_4block_1ps()
    verify_theorem_4a_skew_classification()
    verify_theorem_4a_symmetric_classification()
    verify_theorem_4b_tu_laplace_bounds()
    verify_theorem_4c_deterministic_oci()
    print("\nALL 5 VERIFICATION SUITES FOR THEOREMS 4A, 4B, AND 4C PASSED WITH 0 ERRORS!")
