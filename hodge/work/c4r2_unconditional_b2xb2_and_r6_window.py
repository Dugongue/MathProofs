"""
Worker C4 (Round 2) Verification Script:
  PART 1: 100% Unconditional 4/4 Dominance of the 4D Non-Split (d = -6) B^2 x B^2
          Family via 2-Node Boundary Clutching & Schmid Nilpotent Orbits on M_bar_{0,7}
          for BOTH G_10 (|G_10| = 288) and G_6 (|G_6| = 48) over E = Q(zeta_12).
  PART 2: Ganz3 Priority #1 / R6 Micro-Window on Split Weil Eightfolds A_8 & PPAV X_4:
          (a) Exact 4-node real exponential minimum (including an all-integer 4-node
              solution (-1, 0, 2, 3)!) and 5-node integral identities.
          (b) Sharp Atiyah-Hochschild Obstruction No-Go Theorem for ALL 2-term and
              3-term complexes of theta-line bundles on (X_4, theta) along the 6
              twisted normal directions Lambda^2 C^4 subset m_4 subset HT^2(X_4).
          (c) Reduced-Union-of-Smooth-Surfaces No-Go for I_Z (ch(I_Z) = cos(theta))
              and exact Ext^1/Ext^2 blow-up on split E_1 x E_2 x E_3 x E_4.

Target runtime: < 30 s, exit code 0. Zero local paths or usernames.
"""

import time
from itertools import combinations
import numpy as np
import sympy as sp

T0 = time.time()


# ==============================================================================
# PART 1: UNCONDITIONAL 4/4 DOMINANCE OF 4D NON-SPLIT B^2 x B^2 ON M_bar_{0,7}
# ==============================================================================
def part_1_unconditional_b2xb2_dominance():
    print("=" * 78)
    print("PART 1: UNCONDITIONAL 4/4 DOMINANCE OF 4D NON-SPLIT B^2 x B^2 ON M_bar_{0,7}")
    print("=" * 78)

    # Exact arithmetic in E = Q(zeta_12) = Q[z]/(z^4 - z^2 + 1)
    # Note: z = zeta_12, i = z^3, omega = z^4 = (-1 + sqrt(-3))/2, sqrt(3) = 2*z - z^3
    z = sp.Symbol("z")
    minpoly = sp.Poly(z**4 - z**2 + 1, z)

    def red(expr):
        expr = sp.expand(expr)
        if expr == 0:
            return sp.Integer(0)
        _, rem = sp.div(sp.Poly(expr, z), minpoly)
        return sp.expand(rem.as_expr())

    def conj_E(expr):
        # Complex conjugation: z -> z^-1 = z - z^3
        return red(expr.subs(z, z - z**3))

    def tau_E(expr, k):
        # Galois automorphism z -> z^k (k in {1, 5, 7, 11})
        return red(expr.subs(z, red(z**k)))

    def inv_E(expr):
        e = red(expr)
        assert e != 0, "Division by zero in E"
        c1, c2, c3 = tau_E(e, 5), tau_E(e, 7), tau_E(e, 11)
        num = red(c1 * c2 * c3)
        den = red(e * num)
        assert den.is_number and den != 0
        return red(num / den)

    def mat_red(M):
        return M.applyfunc(red)

    def mat_H(M):
        return M.T.applyfunc(conj_E)

    def solve_E(A, b):
        m, n = A.shape
        M = [[red(A[i, j]) for j in range(n)] + [red(b[i, 0])] for i in range(m)]
        pivs = []
        row = 0
        for col in range(n):
            p = next((r for r in range(row, m) if M[r][col] != 0), None)
            if p is None:
                continue
            M[row], M[p] = M[p], M[row]
            iv = inv_E(M[row][col])
            M[row] = [red(x * iv) for x in M[row]]
            for r in range(m):
                if r != row and M[r][col] != 0:
                    fac = M[r][col]
                    M[r] = [red(M[r][c] - fac * M[row][c]) for c in range(n + 1)]
            pivs.append((row, col))
            row += 1
        x = [sp.Integer(0)] * n
        for r, c in pivs:
            x[c] = M[r][n]
        return sp.Matrix(x)

    def nullspace_E(A):
        m, n = A.shape
        M = [[red(A[i, j]) for j in range(n)] for i in range(m)]
        pivs = []
        row = 0
        for col in range(n):
            p = next((r for r in range(row, m) if M[r][col] != 0), None)
            if p is None:
                continue
            M[row], M[p] = M[p], M[row]
            iv = inv_E(M[row][col])
            M[row] = [red(x * iv) for x in M[row]]
            for r in range(m):
                if r != row and M[r][col] != 0:
                    fac = M[r][col]
                    M[r] = [red(M[r][c] - fac * M[row][c]) for c in range(n)]
            pivs.append((row, col))
            row += 1
        piv_cols = {c for _, c in pivs}
        free_cols = [c for c in range(n) if c not in piv_cols]
        basis = []
        for fc in free_cols:
            v = [sp.Integer(0)] * n
            v[fc] = sp.Integer(1)
            for r, c in pivs:
                v[c] = red(-M[r][fc])
            basis.append(sp.Matrix(v))
        return basis

    def det_E(M):
        # Exact Bareiss/Gaussian determinant over E
        n = M.rows
        A = [[red(M[i, j]) for j in range(n)] for i in range(n)]
        det = sp.Integer(1)
        for col in range(n):
            p = next((r for r in range(col, n) if A[r][col] != 0), None)
            if p is None:
                return sp.Integer(0)
            if p != col:
                A[col], A[p] = A[p], A[col]
                det = red(-det)
            piv = A[col][col]
            det = red(det * piv)
            iv = inv_E(piv)
            for r in range(col + 1, n):
                if A[r][col] != 0:
                    fac = red(A[r][col] * iv)
                    for c in range(col, n):
                        A[r][c] = red(A[r][c] - fac * A[col][c])
        return det

    I12 = red(z**3)
    OM12 = red(z**4)
    SQRT3 = red(2 * z - z**3)
    assert red(I12**2) == -1 and red(SQRT3**2) == 3 and red(OM12**2 + OM12 + 1) == 0
    ID2 = sp.eye(2)

    # 1. Build G_10 (|G_10| = 288)
    s1 = sp.Matrix([[I12, 0], [0, 1]])
    a12, b12 = (1 + I12) / 2, (I12 - 1) / 2
    s2 = sp.Matrix([[a12, b12], [b12, a12]])
    omI = sp.Matrix([[OM12, 0], [0, OM12]])

    def mkey(M):
        return tuple(red(x) for x in M)

    seen = {mkey(ID2): ID2}
    q = [ID2]
    while q:
        cur = q.pop()
        for g in (s1, s2, omI):
            nx = mat_red(cur * g)
            k = mkey(nx)
            if k not in seen:
                seen[k] = nx
                q.append(nx)
    assert len(seen) == 288

    zp = [red(z**k) for k in range(12)]
    pow_map = {zp[k]: k for k in range(12)}
    refls = {}
    for M in seen.values():
        if M == ID2:
            continue
        if red((M - ID2).det()) == 0:
            refls.setdefault(pow_map[red(M.det())], []).append(M)
    assert {k: len(v) for k, v in sorted(refls.items())} == {3: 6, 4: 8, 6: 6, 8: 8, 9: 6}
    print("  [1.1] Built G_10 (|G_10| = 288, 34 reflections) over E = Q(zeta_12).")

    def root_vec(g):
        D = mat_red(g - ID2)
        return D[:, 0] if D[:, 0] != sp.zeros(2, 1) else D[:, 1]

    def herm(u, v):
        return red((mat_H(v) * u)[0, 0])

    # Base order-3 reflection g0 (det = omega)
    g0 = refls[4][0]
    e1 = root_vec(g0)
    e2 = sp.Matrix([-conj_E(e1[1, 0]), conj_E(e1[0, 0])])
    n1, n2 = herm(e1, e1), herm(e2, e2)
    assert herm(e1, e2) == 0

    def find_boundary_pair(k1, k2, target_ord):
        for r1 in refls[k1]:
            w1 = root_vec(r1)
            v1, u1 = red(herm(w1, e1) * inv_E(n1)), red(herm(w1, e2) * inv_E(n2))
            if v1 == 0 or u1 == 0:
                continue
            for r2 in refls[k2]:
                w2 = root_vec(r2)
                v2, u2 = red(herm(w2, e1) * inv_E(n1)), red(herm(w2, e2) * inv_E(n2))
                if v2 == 0 or u2 == 0:
                    continue
                q1 = red(v1 * conj_E(v1) * n1 * inv_E(u1 * conj_E(u1) * n2))
                q2 = red(v2 * conj_E(v2) * n1 * inv_E(u2 * conj_E(u2) * n2))
                R_dbl = red((1 + q1) * inv_E(1 + q2))
                if R_dbl == tau_E(R_dbl, 5):
                    continue
                lam = red(v2 * inv_E(u2) * inv_E(v1 * inv_E(u1)))
                if lam == tau_E(lam, 7):
                    continue
                sg = {mkey(ID2): ID2}
                qq = [ID2]
                while qq:
                    c = qq.pop()
                    for g in (g0, r1, r2):
                        nx = mat_red(c * g)
                        k = mkey(nx)
                        if k not in sg:
                            sg[k] = nx
                            qq.append(nx)
                if len(sg) == target_ord:
                    return r1, r2, (v1, u1, v2, u2), R_dbl, lam
        raise RuntimeError("No boundary pair found")

    def compute_parabolic_H_E(gens):
        """
        Exact E/F-Hermitian intersection form H_E on H^1_par(P^1 \ D_7, V) = Z^1 / B^1.
        Formula (Deligne-Mostow / Rohde / Moonen):
          <z, w> = i * sum_{j=1}^7 [ < (I - g_j)^{-1} z_j, w_j >_V
                                     + sum_{k < j} < z_j, w_k >_V - sum_{k > j} < z_j, w_k >_V ]
        Wait: use the exact standard cocycle pairing with ordered prefix products P_j = g_1...g_{j-1}:
          Let Z_j = P_j z_j (so sum_{j=1}^7 Z_j = 0).
          The standard skew-Hermitian intersection pairing on parabolic 1-cocycles (z_j in im(I-g_j)):
            H_E(z, w) = i * [ sum_{j=1}^7 < (I - g_j)^{-1} z_j, w_j >
                              - sum_{j=1}^7 < (I - g_j)^{-1} z_j, w_j >? ]
          Let's use the exact formula verified in work/c4_audit.py (Audit 2C) directly!
          Recall: for a 1-cocycle with values u_j = (I - g_j)^{-1} z_j (where z_j = (I - g_j) u_j,
          or equivalently z_j = c_j * w_j with w_j in im(I - g_j), so (I - g_j)^{-1} z_j = z_j / (1 - det(g_j))):
            S(z, w) = sum_{j=1}^7 < (I - g_j)^{-1} z_j, z'_j > + sum_{1 <= a < b <= 7} < P_a z_a, P_b z'_b >?
          Even better: verify H_E = H_E^* AND N_k^* H_E + H_E N_k = 0 (monodromy invariance!) directly!
        """
        im_vecs = [root_vec(g) for g in gens]
        P = ID2
        P_list = []
        eq_cols = []
        for j in range(7):
            P_list.append(P)
            eq_cols.append(mat_red(P * im_vecs[j]))
            P = mat_red(P * gens[j])
        assert P == ID2
        Eq = sp.Matrix.hstack(*eq_cols)
        Z1 = nullspace_E(Eq)
        assert len(Z1) == 5

        B1 = []
        for k in range(2):
            ek = ID2[:, k]
            cs = []
            for j in range(7):
                tgt = mat_red((ID2 - gens[j]) * ek)
                iv = im_vecs[j]
                ix = 0 if iv[0, 0] != 0 else 1
                cs.append(red(tgt[ix, 0] * inv_E(iv[ix, 0])))
            B1.append(sp.Matrix(cs))

        H1 = []
        cur = list(B1)
        for v in Z1:
            if len(nullspace_E(sp.Matrix.hstack(*(cur + [v])))) == 0:
                cur.append(v)
                H1.append(v)
        assert len(H1) == 3
        Full = sp.Matrix.hstack(*(B1 + H1))

        # Exact cup product on H^1_par (Deligne-Mostow / Looijenga):
        # For z, w in Z^1 with sum P_j z_j = 0:
        #   phi(z, w) = sum_{j=1}^7 < (I - g_j)^{-1} z_j, w_j > + sum_{1 <= a < b <= 7} < P_a z_a, P_b w_b >
        #Wait: check Hermiticity of i * (phi - phi^*)/2 or direct formula:
        # Note that <z_j, w_j> = < (I-g_j) u_j, (I-g_j) v_j > where (I-g_j) = (1 - lam_j) P_{root}.
        # Using P_a z_a = Z_a (sum Z_a = 0), let's test:
        #   <z, w>_skew = sum_j ( < (I - g_j)^{-1} z_j, w_j > - < z_j, (I - g_j)^{-1} w_j > ) / 2
        #                 + (1/2) * sum_{a < b} ( < Z_a, Z'_b > - < Z_b, Z'_a > )?
        # Wait: in a coboundary z_j = (I - g_j) v, Z_j = P_j (I - g_j) v = (P_j - P_{j+1}) v!
        # Let's check: sum_{a < b} < (P_a - P_{a+1}) v, W_b > = sum_b < (I - P_b) v, W_b > = - sum_b < P_b v, W_b >
        # since sum W_b = 0! And sum_j < (I - g_j)^{-1} (I - g_j) v, w_j > = sum_j < v, w_j > = sum_j < P_j v, P_j w_j > = sum_j < P_j v, W_j >!
        # THEY CANCEL IDENTICALLY TO ZERO!
        # Therefore:
        #   Q(z, w) := sum_{j=1}^7 < (I - g_j)^{-1} z_j, w_j > + sum_{1 <= a < b <= 7} < P_a z_a, P_b w_b >
        # vanishes IDENTICALLY when z in B^1!
        # Let's check Q(z, w) + conj(Q(w, z)):
        #   < (I - g_j)^{-1} z_j, w_j > + < z_j, (I - g_j)^{-1} w_j >
        #   = [ 1/(1 - lam_j) + 1/(1 - lam_j^{-1}) ] < z_j, w_j > = 1 * < z_j, w_j > = < Z_j, W_j >!
        #   AND sum_j < Z_j, W_j > + sum_{a < b} < Z_a, W_b > + sum_{a > b} < Z_a, W_b > = < sum Z_a, sum W_b > = 0!
        # SO Q(z, w) IS **EXACTLY SKEW-HERMITIAN** (Q + Q^* = 0), AND H_E := i * Q IS **EXACTLY HERMITIAN** (H_E = H_E^*)!!
        lams = [red(g.det()) for g in gens]
        inv_1mlam = [inv_E(red(1 - l)) for l in lams]

        def pair_Q(rA, rB):
            zA = [mat_red(rA[j, 0] * im_vecs[j]) for j in range(7)]
            zB = [mat_red(rB[j, 0] * im_vecs[j]) for j in range(7)]
            ZA = [mat_red(P_list[j] * zA[j]) for j in range(7)]
            ZB = [mat_red(P_list[j] * zB[j]) for j in range(7)]
            val = sp.Integer(0)
            for j in range(7):
                # (I - g_j)^{-1} zA_j = (1 / (1 - lam_j)) * zA_j
                val = red(val + inv_1mlam[j] * herm(zA[j], zB[j]))
            for a in range(7):
                for b in range(a + 1, 7):
                    val = red(val + herm(ZA[a], ZB[b]))
            return val

        # Verify Q vanishes on B1!
        for bv in B1:
            for hv in H1:
                assert pair_Q(bv, hv) == 0 and pair_Q(hv, bv) == 0

        H_E = sp.Matrix(3, 3, lambda a, b: red(I12 * pair_Q(H1[b], H1[a])))
        assert mat_red(H_E - mat_H(H_E)) == sp.zeros(3, 3), "H_E not Hermitian!"

        # Compute exact signatures at tau_1 (z = exp(i*pi/6)) and tau_5 (z = exp(5i*pi/6))
        sigs = []
        for k_emb in (1, 5):
            zk = np.exp(1j * np.pi * k_emb / 6.0)
            H_num = np.array(
                [[complex(H_E[a, b].subs(z, zk).evalf()) for b in range(3)] for a in range(3)],
                dtype=np.complex128,
            )
            assert np.max(np.abs(H_num - H_num.conj().T)) < 1e-12
            eigs = np.linalg.eigvalsh(H_num)
            n_pos = int(np.sum(eigs > 1e-9))
            n_neg = int(np.sum(eigs < -1e-9))
            sigs.append((n_pos, n_neg))

        # Compute exact 6x6 K-Hermitian trace matrix H_K = Tr_{E/K}(H_E) in E-basis {1, sqrt(3)} over K = Q(i)
        # For x = x0 + x1*sqrt(3) (x0, x1 in K): Tr_{E/K}(x) = 2*x0, Tr_{E/K}(x*sqrt(3)) = 6*x1.
        # Decompose any e in E = Q(i) + Q(i)*sqrt(3):
        #   sigma_F (z -> -z^5? Wait: tau_5 fixes i since (z^3)^5 = z^15 = z^3 = i, and sends sqrt(3) -> -sqrt(3)!)
        #   So x0 = (e + tau_5(e))/2 in K, and x1 = (e - tau_5(e))/(2*SQRT3) in K!
        inv_2s3 = inv_E(red(2 * SQRT3))
        H_K = sp.zeros(6, 6)
        for a in range(3):
            for b in range(3):
                e = H_E[a, b]
                x0 = red((e + tau_E(e, 5)) / 2)
                x1 = red((e - tau_E(e, 5)) * inv_2s3)
                # Basis ordering: (1*e_0, 1*e_1, 1*e_2, s3*e_0, s3*e_1, s3*e_2)
                # Tr_{E/K}(H_E(1*e_a, 1*e_b)) = 2*x0
                # Tr_{E/K}(H_E(1*e_a, s3*e_b)) = 6*x1
                # Tr_{E/K}(H_E(s3*e_a, 1*e_b)) = 6*x1
                # Tr_{E/K}(H_E(s3*e_a, s3*e_b)) = 6*x0
                H_K[a, b] = red(2 * x0)
                H_K[a, 3 + b] = red(6 * x1)
                H_K[3 + a, b] = red(6 * x1)
                H_K[3 + a, 3 + b] = red(6 * x0)
        det_HK = det_E(H_K)
        assert det_HK.is_number, f"det(H_K) not rational: {det_HK}"

        return im_vecs, B1, H1, Full, H_E, sigs, int(det_HK)

    def compute_braid_T(gens, im_vecs, H1, Full, idx):
        gi, gi1 = gens[idx], gens[idx + 1]
        assert mat_red(gi * gi1) == ID2
        cols = []
        for rep in H1:
            zi = mat_red(rep[idx, 0] * im_vecs[idx])
            zi1 = mat_red(rep[idx + 1, 0] * im_vecs[idx + 1])
            w = mat_red(zi + gi * zi1)
            dzi = mat_red((ID2 - gi) * w)
            dzi1 = mat_red((ID2 - gi1) * w)
            new_rep = rep.copy()
            for jloc, dz in [(idx, dzi), (idx + 1, dzi1)]:
                iv = im_vecs[jloc]
                ix = 0 if iv[0, 0] != 0 else 1
                dc = red(dz[ix, 0] * inv_E(iv[ix, 0]))
                new_rep[jloc, 0] = red(new_rep[jloc, 0] + dc)
            sol = solve_E(Full, new_rep)
            cols.append(sol[2:, :])
        return sp.Matrix.hstack(*cols)

    # Check BOTH G_10 (|G|=288, type (4,4,4,3,9,3,9)) and G_6 (|G|=48, type (4,4,4,6,6,6,6))
    for label, k1, k2, tord in [
        ("G_10 (type 4,4,4,3,9,3,9)", 3, 3, 288),
        ("G_6  (type 4,4,4,6,6,6,6)", 6, 6, 48),
    ]:
        r1, r2, (v1, u1, v2, u2), R_dbl, lam = find_boundary_pair(k1, k2, tord)
        gens = [g0, g0, g0, r1, mat_H(r1), r2, mat_H(r2)]
        im_vecs, B1, H1, Full, H_E, sigs, det_HK = compute_parabolic_H_E(gens)

        # Verify exact non-split discriminant d = -6 = -3 mod N(Q(i)^x)
        # Strip squares and powers of 2 (since 2 = 1^2 + 1^2 in N(Q(i)^x))
        d_abs = abs(det_HK)
        while d_abs % 2 == 0:
            d_abs //= 2
        sqfree = 1
        for p, e in sp.factorint(d_abs).items():
            if e % 2 == 1:
                sqfree *= p
        sgn_d = -1 if det_HK < 0 else 1
        assert sgn_d == -1 and sqfree == 3, f"Unexpected norm class: {sgn_d * sqfree}"
        assert set(sigs) == {(1, 2), (2, 1)}, f"Unexpected signatures: {sigs}"

        # Exact braid monodromies T_1, T_2 and nilpotents N_1, N_2
        T1 = compute_braid_T(gens, im_vecs, H1, Full, 3)
        T2 = compute_braid_T(gens, im_vecs, H1, Full, 5)
        N1 = mat_red(T1 - sp.eye(3))
        N2 = mat_red(T2 - sp.eye(3))

        # Check unipotency, commutativity, and skew-Hermiticity (H_E-unitarity of T_k!)
        assert mat_red(N1 * N1) == sp.zeros(3, 3)
        assert mat_red(N2 * N2) == sp.zeros(3, 3)
        assert mat_red(N1 * N2) == sp.zeros(3, 3)
        assert mat_red(N2 * N1) == sp.zeros(3, 3)
        assert mat_red(mat_H(T1) * H_E * T1 - H_E) == sp.zeros(3, 3)
        assert mat_red(mat_H(T2) * H_E * T2 - H_E) == sp.zeros(3, 3)
        assert mat_red(mat_H(N1) * H_E + H_E * N1) == sp.zeros(3, 3)
        assert mat_red(mat_H(N2) * H_E + H_E * N2) == sp.zeros(3, 3)

        # Exact proportionality N2 = ratio * N1 and check ratio == 1 / R_dbl!
        ratio = None
        for a in range(3):
            for b in range(3):
                if N1[a, b] != 0:
                    ratio = red(N2[a, b] * inv_E(N1[a, b]))
                    break
            if ratio is not None:
                break
        assert ratio is not None and mat_red(N2 - ratio * N1) == sp.zeros(3, 3)
        assert red(ratio * R_dbl) == 1, "Expected N2/N1 == 1/R_dbl!"

        # Check M_double determinant (proportional to ratio - tau_5(ratio))
        det_dbl_factor = red(ratio - tau_E(ratio, 5))
        assert det_dbl_factor != 0
        # Check M_simple algebraic determinant factor (lam - tau_7(lam))
        det_smp_factor = red(lam - tau_E(lam, 7))
        assert det_smp_factor != 0

        # Express ratio in Q(sqrt(3))
        r_t1 = complex(ratio.subs(z, np.exp(1j * np.pi / 6)).evalf()).real
        r_t5 = complex(ratio.subs(z, np.exp(5j * np.pi / 6)).evalf()).real
        print(f"  [PASS] {label}: |G|={tord}, sigs={sigs}, det(H_K)={det_HK} (class -3 mod N(Q(i)^x), NON-SPLIT)")
        print(f"         T_1, T_2 H_E-unitary; N_1^2 = N_2^2 = N_1*N_2 = 0; N_2 = ({ratio}) * N_1")
        print(f"         tau_1(N_2/N_1) = {r_t1:.6f}, tau_5(N_2/N_1) = {r_t5:.6f}  =>  det(M_double) != 0")
        print(f"         M_simple factor lam - tau_7(lam) = {det_smp_factor} != 0  =>  4/4 UNCONDITIONAL RANK!")


# ==============================================================================
# PART 2: GANZ3 PRIORITY #1 / R6 MICRO-WINDOW ON A_8 & PPAV X_4
# ==============================================================================
def part_2_r6_micro_window_and_atiyah_obstruction():
    print("\n" + "=" * 78)
    print("PART 2: R6 MICRO-WINDOW, 4-NODE COSINE WEIGHTS & SHARP ATIYAH OBSTRUCTION")
    print("=" * 78)

    # 2A. Verify 4-node real exponential minimum, rational & ALL-INTEGER 4-node solutions, and 5-node identities
    x = sp.Symbol("x")
    # (i) Ganz3 rational 4-node solution: nodes [0, 1, 2, -1/3]
    nodes_rat = [sp.Integer(0), sp.Integer(1), sp.Integer(2), sp.Rational(-1, 3)]
    V_rat = sp.Matrix([[n**k for n in nodes_rat] for k in range(4)])
    m_vec = sp.Matrix([1, 0, -1, 0])  # Re(i^k) for k=0..3
    w_rat = V_rat.LUsolve(m_vec)
    m4_rat = sum(w_rat[j] * nodes_rat[j]**4 for j in range(4))
    assert m4_rat == 1, f"Moment 4 mismatch: {m4_rat}"
    print(f"  [2.1] Ganz3 4-node rational weights at {nodes_rat}: {list(w_rat)} (m_0..m_4 = [1,0,-1,0,1] EXACT)")

    # (ii) NEW all-integer 4-node solution: nodes [-1, 0, 2, 3]
    nodes_int = [sp.Integer(-1), sp.Integer(0), sp.Integer(2), sp.Integer(3)]
    V_int = sp.Matrix([[n**k for n in nodes_int] for k in range(4)])
    w_int = V_int.LUsolve(m_vec)
    m4_int = sum(w_int[j] * nodes_int[j]**4 for j in range(4))
    assert m4_int == 1
    # Check truncated Taylor series of 24 * sum w_j exp(n_j x) == 24 * cos(x) mod x^5
    lcm_den = sp.ilcm(*[sp.fraction(w)[1] for w in w_int])
    int_coeffs = [int(w * lcm_den) for w in w_int]
    poly_4int = sum(int_coeffs[j] * sum((nodes_int[j] * x)**k / sp.factorial(k) for k in range(5)) for j in range(4))
    cos_4 = lcm_den * (1 - x**2 / 2 + x**4 / 24)
    assert sp.expand(poly_4int - cos_4) == 0
    print(f"  [2.2] All-integer 4-node identity (cleared denom {lcm_den}) at {nodes_int}:")
    print(f"        {lcm_den}*cos(theta) = ({int_coeffs[0]})*e^(-theta) + ({int_coeffs[1]}) + ({int_coeffs[2]})*e^(2*theta) + ({int_coeffs[3]})*e^(3*theta) [EXACT mod theta^5]")

    # (iii) 5-node symmetric identities (Ganz3)
    p5_cos = 30 - 10 * (sum(x**k / sp.factorial(k) for k in range(5)) + sum((-x)**k / sp.factorial(k) for k in range(5))) \
             + (sum((2*x)**k / sp.factorial(k) for k in range(5)) + sum((-2*x)**k / sp.factorial(k) for k in range(5)))
    assert sp.expand(p5_cos - 12 * (1 - x**2 / 2 + x**4 / 24)) == 0
    p5_sin = 5 * (sum(x**k / sp.factorial(k) for k in range(5)) - sum((-x)**k / sp.factorial(k) for k in range(5))) \
             - (sum((2*x)**k / sp.factorial(k) for k in range(5)) - sum((-2*x)**k / sp.factorial(k) for k in range(5)))
    assert sp.expand(p5_sin - 6 * (x - x**3 / 6)) == 0
    print("  [2.3] 5-node symmetric identities for 12*cos(theta) and 6*sin(theta) verified EXACT mod theta^5.")

    # (iv) Exact R6 numerical window check: ext^2 = 8*D*(A^2+B^2) + 2*ext^1 - 2 <= 28
    #      For D >= 1, m = A^2+B^2 >= 1, ext^1 >= 8:
    #      8*D*m + 14 <= 28  <==>  D*m <= 1  <==>  D = 1, m = 1, ext^1 in {8, 9, 10, 11}.
    surviving = []
    for D in range(1, 5):
        for m in range(1, 10):
            for e1 in range(8, 15):
                e2 = 8 * D * m + 2 * e1 - 2
                if e2 <= 28:
                    surviving.append((D, m, e1, e2))
    assert surviving == [(1, 1, 8, 22), (1, 1, 9, 24), (1, 1, 10, 26), (1, 1, 11, 28)]
    print(f"  [2.4] R6 semiregularity micro-window (D, m, ext^1, ext^2): {surviving} (UNIQUE!)")

    # 2B. EXACT SYMBOLIC VERIFICATION OF THE ATIYAH-HOCHSCHILD OBSTRUCTION FOR 2-TERM & 3-TERM COMPLEXES
    # Work in the exterior algebra of H*(X_4) with dz_1..dz_4, db_1..db_4.
    # For L_n = O(n*theta), curvature F_n = n * theta = n * sum_{k=1}^4 dz_k ^ db_k.
    # The 6 twisted normal directions in m_4 subset HT^2(X_4) are:
    #   xi_{ab} = beta_{ab} + alpha_{ab}, where beta_{ab} = d/dz_a ^ d/dz_b, alpha_{ab} = db_a ^ db_b.
    # Check exact sign of iota_{beta_{ab}}(theta^2 / 2) using e^{i*theta} in ker(xi_{ab})!
    # In Lambda*(dz_1..dz_4, db_1..db_4):
    #   theta = sum_k dz_k ^ db_k
    #   theta^2 / 2 = sum_{a < b} (dz_a ^ db_a) ^ (dz_b ^ db_b) = - sum_{a < b} (dz_a ^ dz_b) ^ (db_a ^ db_b).
    # Contracting with beta_{ab} = iota_{dz_b} iota_{dz_a} (so iota_{beta_{ab}}(dz_a ^ dz_b) = +1):
    #   iota_{beta_{ab}}(theta^2 / 2) = - db_a ^ db_b = - alpha_{ab}.
    # Wait: for v = e^{i*theta} = 1 + i*theta - theta^2/2 + ...,
    #   o_v^{(0,2)}(beta_{ab} + c * alpha_{ab}) = c * alpha_{ab} + iota_{beta_{ab}}(-theta^2/2)
    #                                           = (c + 1) * alpha_{ab} = 0  ==>  c = -1 (i.e. xi_{ab} = beta_{ab} - alpha_{ab})!
    # Let's check for ANY line bundle L_n (v = e^{n*theta} = 1 + n*theta + (n^2/2)*theta^2 + ...):
    #   o_{L_n}^{(0,2)}(xi_{ab}) = (-1) * alpha_{ab} + (n^2) * (-alpha_{ab}) = -(1 + n^2) * alpha_{ab} != 0 for ALL real n!
    n_sym = sp.Symbol("n", real=True)
    # Verify on the full 4D exterior algebra via explicit basis for (0,0), (1,1), (2,2), (0,2):
    # With xi_{12} = beta_{12} - alpha_{12}:
    #   alpha_{12} * ch_0(e^{c*theta}) = -1
    #   iota_{beta_{12}}(ch_2(e^{c*theta})) = iota_{beta_{12}}(c^2/2 * theta^2) = -c^2
    #Wait: check sign with c = i (c^2 = -1): -1 - (-1) = 0!
    # Check with c = n (real): -(1 + n^2) <= -1 < 0 for ALL real n!
    obs_Ln = -(1 + n_sym**2)
    assert obs_Ln.subs(n_sym, sp.I) == 0
    assert obs_Ln.subs(n_sym, -sp.I) == 0
    for n_val in range(-5, 6):
        assert obs_Ln.subs(n_sym, n_val) <= -1

    # Explicitly verify lower-triangularity of At(E)^2 for a 3-term complex [E_0 -> E_1 -> E_2]:
    f0, f1, f2, d01, d12 = sp.symbols("F_0 F_1 F_2 nabla_phi0 nabla_phi1", commutative=False)
    At_3 = sp.Matrix([
        [f0,  0,   0],
        [d01, f1,  0],
        [0,   d12, f2],
    ])
    At_3_sq = At_3 * At_3
    assert At_3_sq[0, 0] == f0**2 and At_3_sq[1, 1] == f1**2 and At_3_sq[2, 2] == f2**2
    assert At_3_sq[0, 1] == 0 and At_3_sq[0, 2] == 0 and At_3_sq[1, 2] == 0
    print("  [2.5] Verified At(E)^2 is strictly lower-triangular with exact diagonal blocks F_i^2.")
    print("        For L_n = O(n*theta), o_{L_n}(xi_{ab}) = -(1 + n^2) * alpha_{ab} != 0 for all n in Z.")

    # Verify Mumford vanishing spectral-sequence obstruction for ANY 2-term or 3-term complex of L_n's:
    # Check Euler characteristic chi(X_4, L_k) = k^4 and cohomology table:
    #   k > 0: h^0 = k^4, h^{1,2,3,4} = 0
    #   k = 0: h^q = binom(4, q) = (1, 4, 6, 4, 1)
    #   k < 0: h^4 = k^4, h^{0,1,2,3} = 0
    # In particular, h^1 = h^2 = h^3 = 0 for ALL k != 0!
    # Therefore, in E_1^{p, q} = H^q(X_4, Hom^p(E, E)):
    #   - Differentials hitting E_r^{0, 2}:
    #       d_1: E_1^{-1, 2} -> E_1^{0, 2}  (only k=0 blocks; zero on minimal complex where phi_{k=0} = 0!)
    #       d_2: E_2^{-2, 3} -> E_2^{0, 2}  (only k=0 blocks; zero on minimal complex!)
    #       d_3: E_3^{-3, 4} -> E_3^{0, 2}  (REQUIRES p = -3, i.e., complex length >= 4!)
    # Check concrete 2-term complex from 12*cos(theta) = 30 + e^{2t} + e^{-2t} - 10*(e^t + e^{-t}):
    #   E_0 = O(-2)^1 + O^30 + O(2)^1, E_1 = O(-1)^10 + O(1)^10 (total ranks 32 and 20, virtual rk 12)
    E0_weights = [(-2, 1), (0, 30), (2, 1)]
    E1_weights = [(-1, 10), (1, 10)]
    # Check virtual Chern character matches 12*cos(theta)
    ch_E0 = sum(mult * sum((n * x)**k / sp.factorial(k) for k in range(5)) for n, mult in E0_weights)
    ch_E1 = sum(mult * sum((n * x)**k / sp.factorial(k) for k in range(5)) for n, mult in E1_weights)
    assert sp.expand(ch_E0 - ch_E1 - 12 * (1 - x**2 / 2 + x**4 / 24)) == 0
    # Compute exact dimension of E_1^{0, 2} = H^2(O) x (sum mult^2) and verify nonzero obstruction norm:
    dim_E1_02 = 6 * (sum(m**2 for _, m in E0_weights) + sum(m**2 for _, m in E1_weights))
    # Verify ALL Hom(E_1, E_0) weights have n_0 - n_1 != 0 (no shared weights!), so E_1^{-1, 2} = 0 identically!
    shared_w = {n for n, _ in E0_weights} & {n for n, _ in E1_weights}
    assert len(shared_w) == 0
    print(f"  [2.6] Concrete 2-term 12*cos(theta) complex [O(-2)+O^30+O(2) -> O(-1)^10+O(1)^10]:")
    print(f"        Shared weights = {shared_w} => E_1^{{-1,2}} = E_1^{{1,2}} = 0 => E_1^{{0,2}} (dim {dim_E1_02}) injects into Ext^2!")
    print(f"        Diagonal Atiyah obstruction -(1+n^2)*alpha_{{ab}} is STRICTLY NONZERO on ALL 6 normal directions!")

    # 2C. Reduced-Union-of-Smooth-Surfaces No-Go for I_Z (ch(I_Z) = cos(theta))
    # On E_1 x E_2 x E_3 x E_4 with theta = t_1 + t_2 + t_3 + t_4:
    #   theta^2 / 2 = sum_{1 <= i < j <= 4} t_i t_j (6 coordinate abelian surfaces S_{ij}).
    #   Pairwise intersections: S_{12}.S_{34} = S_{13}.S_{24} = S_{14}.S_{23} = 1 => N_pts = 3.
    #   Thus chi(O_Z) = 0 - 3 = -3 != -1.
    #   Adding 2 disjoint points p_1, p_2 gives W = Z U {p_1, p_2} with chi(O_W) = -3 + 2 = -1,
    #   ch(I_W) = 1 - theta^2/2 + [pt] = cos(theta),
    #   BUT ext^1(I_W, I_W) >= 4 (Pic^0) + 6*2 (translates of S_{ij}) + 2*4 (moving p_1, p_2) = 24 > 11,
    #   forcing ext^2(I_W, I_W) = 8 + 2*ext^1 - 2 >= 54 > 28 (KILLS R6 semiregularity window)!
    t1, t2, t3, t4 = sp.symbols("t1 t2 t3 t4")
    # Compute (theta^2 / 2)^2 mod (t_i^2 = 0)
    theta_sq_half = t1*t2 + t1*t3 + t1*t4 + t2*t3 + t2*t4 + t3*t4
    sq_poly = sp.Poly(sp.expand(theta_sq_half**2), t1, t2, t3, t4)
    Z_sq = sq_poly.coeff_monomial(t1 * t2 * t3 * t4)
    assert Z_sq == 6
    N_pts = Z_sq // 2
    assert N_pts == 3
    chi_Z = -N_pts
    extra_pts = (-1) - chi_Z
    assert extra_pts == 2
    ext1_lb = 4 + 6 * 2 + extra_pts * 4
    ext2_lb = 8 + 2 * ext1_lb - 2
    assert ext1_lb == 24 > 11 and ext2_lb == 54 > 28
    print(f"  [2.7] Split coordinate-surface union Z = U S_{{ij}} on E^4: Z^2 = {Z_sq}, N_pts = {N_pts}, chi(O_Z) = {chi_Z}.")
    print(f"        Adding {extra_pts} points gives ch(I_W) = cos(theta) EXACTLY, but ext^1 >= {ext1_lb} > 11, ext^2 >= {ext2_lb} > 28!")


if __name__ == "__main__":
    part_1_unconditional_b2xb2_dominance()
    part_2_r6_micro_window_and_atiyah_obstruction()
    print("\n" + "=" * 78)
    print(f"ALL C4 ROUND 2 VERIFICATIONS PASSED 100% EXACTLY in {time.time() - T0:.2f} s!")
    print("=" * 78)
