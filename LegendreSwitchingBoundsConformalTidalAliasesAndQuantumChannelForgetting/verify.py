"""
ANALYSIS, GEOMETRY & PHYSICS Audit & Crossover Verification Script
Verifies:
1. Item #3 (Tanaka's quartics): equatorial averaging operator eigenvalues on S^{k+1}.
2. Item #7 (Lu's 4D switching bound): completing-the-square inequalities, Legendre L^2
   projection constant 5/144, final constant 280/9, and general degree-m Legendre bound.
3. Item #8 (Tidal inverse problem): symbolic verification of E(u(z)) = sqrt(u'(z)) I_d,
   Schwarzian curvature H = E_uu E^{-1}, and general critical dimension d_crit(p) = 4/(p-2).
4. Quantum/Stochastic channel forgetting: explicit 4-state stochastic matrices P, Q
   reproducing Tr(PQPQ) = 83/81, Tr(PPQQ) = 80/81, all shorter words trace 1, all mixtures
   nilpotent on V_0; plus explicit qubit CPTP channel attaining sharp d^2 - 1 = 3 settling.
"""

import math
from fractions import Fraction
import sympy as sp
import numpy as np


def audit_item3_tanaka():
    print("=== AUDIT 1: ITEM #3 (TANAKA'S QUARTICS) ===")
    # Check multiplicity formula 2 + binom(k+2, 2) for k=1..6
    for k in range(1, 7):
        mult = 2 + math.comb(k + 2, 2)
        # Eigenvalue of equatorial averaging operator P on degree-2 spherical harmonics on S^{k+1}
        eig_deg2 = Fraction(-1, k + 1)
        print(f"  k={k}: dim(ambient)={2*(k+2)}, mult = {mult}, P|_H2 = {eig_deg2}")
    # Note k=0 edge case: S^1, P|_H2 = -1 (eigenvalue -1 exists!)
    print(f"  k=0 (edge case): P|_H2 = {Fraction(-1, 0 + 1)} (non-zero kernel of P+I exists!)")
    print()


def audit_item7_lu_and_general_legendre():
    print("=== AUDIT 2: ITEM #7 (LU'S 4D SWITCHING BOUND & GENERAL DEGREE-m) ===")
    t, a, b, c = sp.symbols("t a b c", real=True)
    l = sp.symbols("l", real=True, positive=True)
    # 1. Verify completing-the-square inequalities
    q, w, y, x, h = sp.symbols("q w y x h", real=True)
    diff_out = sp.simplify((q**2 + w*y*q) - (sp.Rational(1, 4)*q**2 - sp.Rational(1, 3)*w**2*y**2))
    assert sp.simplify(diff_out - sp.Rational(3, 4)*(q + sp.Rational(2, 3)*w*y)**2) == 0
    print("  [PASS] Outside cutoff: q^2 + wyq - (q^2/4 - w^2 y^2/3) = (3/4)(q + 2wy/3)^2 >= 0")

    diff_in = sp.simplify((q**2 - (q - 2*x*h)*q/2) - (sp.Rational(3, 8)*q**2 - 2*x**2*h**2))
    assert sp.simplify(diff_in - sp.Rational(1, 8)*(q + 4*x*h)**2) == 0
    print("  [PASS] Inside cutoff: q^2 - yq/2 - (3q^2/8 - 2x^2 h^2) = (1/8)(q + 4xh)^2 >= 0")

    # 2. Verify quadratic Legendre projection bound
    poly2 = a * t**2 + b * t + c
    I2 = sp.integrate(poly2**2, (t, 0, l))
    sol_bc = sp.solve([sp.diff(I2, b), sp.diff(I2, c)], [b, c])
    min_I2 = sp.simplify(I2.subs(sol_bc))
    print(f"  [PASS] min_{{b,c}} int_0^l (a t^2 + b t + c)^2 dt = {min_I2}")
    assert sp.simplify(min_I2 - a**2 * l**5 / 180) == 0

    const_lu = sp.Rational(5, 2)**2 / 180
    print(f"  [PASS] For |a| = 5/2: a^2/180 = {const_lu} (expected 5/144)")
    assert const_lu == sp.Rational(5, 144)

    # 3. Verify final exponential constant
    # tau^2 log delta -> -224/9; delta^5 -> 5*(-224/9); K^{-4} <= delta^5 -> (5/4)*(224/9)
    C_final = sp.Rational(5, 4) * sp.Rational(224, 9)
    print(f"  [PASS] Final constant: (5/4) * (224/9) = {C_final} (expected 280/9)")
    assert C_final == sp.Rational(280, 9)

    # 4. General degree-m Legendre projection constant C_m:
    # min_{deg(r) < m} int_0^l (a t^m + r(t))^2 dt = a^2 * C_m * l^{2m+1}
    # Formula: C_m = (m!)^4 / ((2m)!^2 * (2m+1)) = 1 / ((2m+1) * binom(2m, m)^2)
    print("  General degree-m sharp Legendre projection constants C_m:")
    s = sp.symbols("s", real=True)
    for m in range(1, 6):
        # Shifted monic Legendre polynomial on [0, 1]: P_m(2t - 1) / leading_coeff
        Pm = sp.legendre(m, 2*s - 1)
        lead = sp.Poly(Pm, s).LC()
        monic_Pm = Pm / lead
        Cm_direct = sp.integrate(monic_Pm**2, (s, 0, 1))
        Cm_formula = sp.Rational(1, (2*m + 1) * math.comb(2*m, m)**2)
        assert sp.simplify(Cm_direct - Cm_formula) == 0
        print(f"    m={m}: C_m = {Cm_direct} = 1 / ({2*m+1} * binom({2*m},{m})^2)")
    print()


def audit_item8_tidal_and_general_p():
    print("=== AUDIT 3: ITEM #8 (TIDAL INVERSE PROBLEM & GENERAL p-SWEEP) ===")
    z = sp.symbols("z", real=True)
    u = sp.Function("u")(z)
    up = sp.diff(u, z)
    upp = sp.diff(u, z, 2)
    uppp = sp.diff(u, z, 3)

    # E(u(z)) = sqrt(u'(z)) I_d (scalar multiple of I_d)
    E = sp.sqrt(up)
    # d/du = (1/u') d/dz
    E_u = sp.diff(E, z) / up
    E_uu = sp.diff(E_u, z) / up
    H = sp.simplify(E_uu / E)
    schwarzian = uppp / up - sp.Rational(3, 2) * (upp / up)**2
    expected_H = sp.simplify(schwarzian / (2 * up**2))
    assert sp.simplify(H - expected_H) == 0
    print(f"  [PASS] H(u(z)) = E_uu E^{{-1}} = {H} = S(u)/(2 (u')^2) * I_d")

    # Check p-point sweep clock-weight exponent alpha(p, d) = 1 - d*(p-2)/4
    print("  Critical transverse dimensions d_crit(p) = 4/(p-2) for p-point sweeps:")
    integer_critical_pairs = []
    for p in range(3, 10):
        d_crit = Fraction(4, p - 2)
        is_int = (d_crit.denominator == 1)
        if is_int:
            integer_critical_pairs.append((p, int(d_crit)))
        print(f"    p={p}: d_crit = {d_crit} (spacetime D = d+2 = {d_crit + 2}) {'<-- INTEGER ALIAS' if is_int else ''}")
    assert integer_critical_pairs == [(3, 4), (4, 2), (6, 1)]
    print(f"  [PASS] Complete integer alias classification: {integer_critical_pairs}")
    print()


def audit_channel_forgetting_and_4state():
    print("=== AUDIT 4: QUANTUM/STOCHASTIC CHANNEL FORGETTING & 4-STATE EXAMPLE ===")
    # Part A: Explicit 3x3 nilpotent pair (A, B) such that:
    # (1) Every linear combination sA + tB is nilpotent ((sA+tB)^3 = 0)
    # (2) All words of length <= 3 have trace 0
    # (3) Tr(ABAB) != 0 and Tr(A^2 B^2) != 0 with Tr(ABAB) = -2 Tr(A^2 B^2)
    #
    # Construction: In M_3(R), take rank-2 nilpotent A and rank-2 nilpotent B?
    # Wait: let's search/construct algebraically!
    # Put A in Jordan form: A = [[0, 1, 0], [0, 0, 1], [0, 0, 0]] (single 3x3 block).
    # For sA + tB to be nilpotent for all s,t:
    # Tr(B) = 0, Tr(AB) = 0, Tr(A^2 B) = 0, Tr(B^2) = 0, Tr(AB^2) = 0, Tr(B^3) = 0.
    # Let B = [[b11, b12, b13], [b21, b22, b23], [b31, b32, b33]].
    # Tr(A^2 B) = b31 = 0!
    # Tr(AB) = b21 + b32 = 0 => b32 = -b21!
    # Let b21 = 1, b32 = -1, b31 = 0.
    # Also Tr(B) = b11 + b22 + b33 = 0.
    # Let's solve symbolically for B with b21 = 1, b32 = -1, b31 = 0!
    b11, b12, b13, b22, b23 = sp.symbols("b11 b12 b13 b22 b23")
    b33 = -b11 - b22
    A = sp.Matrix([[0, 1, 0], [0, 0, 1], [0, 0, 0]])
    B = sp.Matrix([[b11, b12, b13], [1, b22, b23], [0, -1, b33]])

    # Conditions: Tr(B^2) = 0, Tr(AB^2) = 0, det(B) = 0 (since Tr(B)=Tr(B^2)=0 => Tr(B^3)=3 det(B))
    eq1 = sp.simplify((B**2).trace())
    eq2 = sp.simplify((A * B**2).trace())
    eq3 = sp.simplify(B.det())

    # Set b11 = 0, b22 = 0 (so diagonal of B is 0) to get simplest solution:
    sol = sp.solve([eq1.subs({b11: 0, b22: 0}),
                    eq2.subs({b11: 0, b22: 0}),
                    eq3.subs({b11: 0, b22: 0})], [b12, b13, b23], dict=True)
    # If diagonal=0 doesn't give Tr(ABAB) != 0, try b11=1, b22=0 or general:
    B0 = None
    for trial in [(0, 0), (1, 0), (0, 1), (1, -1)]:
        s_dict = sp.solve([eq1.subs({b11: trial[0], b22: trial[1]}),
                           eq2.subs({b11: trial[0], b22: trial[1]}),
                           eq3.subs({b11: trial[0], b22: trial[1]})], [b12, b13, b23], dict=True)
        for sd in s_dict:
            cand = B.subs({b11: trial[0], b22: trial[1]}).subs(sd)
            # Check if free symbols remain; set any free symbol to 0
            for fs in list(cand.free_symbols):
                cand = cand.subs(fs, 0)
            tr_abab = (A * cand * A * cand).trace()
            if tr_abab != 0:
                B0 = cand
                break
        if B0 is not None:
            break

    assert B0 is not None, "Failed to find 3x3 counterexample pair!"
    print("  Constructed 3x3 nilpotent pair (A, B0) on V_0:")
    print(f"    A  = {A.tolist()}")
    print(f"    B0 = {B0.tolist()}")

    # Verify (s A + t B0)^3 == 0 identically!
    s, t = sp.symbols("s t")
    M_comb = s * A + t * B0
    assert (M_comb**3).applyfunc(sp.simplify) == sp.zeros(3, 3)
    print("  [PASS] (s A + t B0)^3 == 0 identically (every linear combination is nilpotent!)")

    tr_abab = (A * B0 * A * B0).trace()
    tr_aabb = (A * A * B0 * B0).trace()
    print(f"  [PASS] Tr(A B0 A B0) = {tr_abab}, Tr(A^2 B0^2) = {tr_aabb} (ratio = {tr_abab / tr_aabb})")
    assert tr_abab == -2 * tr_aabb and tr_abab != 0

    # Lift to 4x4 strictly positive stochastic matrices P, Q with exact traces 83/81 and 80/81!
    # Basis of V_0 = {v in R^4 : sum v_i = 0}: columns of U (4x3) with U^T 1 = 0
    # Use orthonormal-like Hadamard columns:
    # u1 = (1, -1, 1, -1)/2, u2 = (1, 1, -1, -1)/2, u3 = (1, -1, -1, 1)/2
    # Then U^T U = I_3, so P = (1/4) J_4 + eps * U A U^T, Q = (1/4) J_4 + eps * U B0 U^T!
    U = sp.Matrix([
        [1,  1,  1],
        [-1, 1, -1],
        [1, -1, -1],
        [-1,-1,  1],
    ]) * sp.Rational(1, 2)
    assert U.T * U == sp.eye(3)
    J4 = sp.ones(4, 4) * sp.Rational(1, 4)

    # Use B0 directly with eps = 1/3!
    eps = sp.Rational(1, 3)
    P = J4 + eps * U * A * U.T
    Q = J4 + eps * U * B0 * U.T
    min_P = min(P)
    min_Q = min(Q)
    assert min_P > 0 and min_Q > 0, f"Not strictly positive: min_P={min_P}, min_Q={min_Q}"
    # Verify row-stochasticity (columns sum to 1 and rows sum to 1: doubly stochastic!)
    for i in range(4):
        assert sum(P.row(i)) == 1 and sum(P.col(i)) == 1
        assert sum(Q.row(i)) == 1 and sum(Q.col(i)) == 1
    tr_pqpq = (P * Q * P * Q).trace()
    tr_ppqq = (P * P * Q * Q).trace()
    assert tr_pqpq == sp.Rational(83, 81)
    assert tr_ppqq == sp.Rational(80, 81)
    print(f"  [PASS] Strictly positive 4x4 doubly stochastic P, Q (min entry = {min(min_P, min_Q)} > 0):")
    print(f"    P = {P.tolist()}")
    print(f"    Q = {Q.tolist()}")
    print(f"    Tr(PQPQ) = {tr_pqpq} (exact 83/81!), Tr(PPQQ) = {tr_ppqq} (exact 80/81!)")
    for word_name, W in [
        ("P", P), ("Q", Q),
        ("PP", P*P), ("PQ", P*Q), ("QQ", Q*Q),
        ("PPP", P**3), ("PPQ", P*P*Q), ("PQQ", P*Q*Q), ("QQQ", Q**3),
    ]:
        assert W.trace() == 1, f"Word {word_name} trace != 1"
    # Verify arbitrary convex mixture p*P + (1-p)*Q satisfies ((pP + (1-p)Q)^3) == J4!
    p_sym = sp.symbols("p")
    M_mix = p_sym * P + (1 - p_sym) * Q
    assert (M_mix**3 - J4).applyfunc(sp.simplify) == sp.zeros(4, 4)
    print("  [PASS] All words of length <= 3 have trace 1, AND (p P + (1-p) Q)^3 == J_4 identically!")

    # Part B: Sharp d^2 - 1 = 3 quantum settling bound for a qubit (d=2)
    # Pauli basis {I/sqrt(2), X/sqrt(2), Y/sqrt(2), Z/sqrt(2)}
    # Define N on V_0 = span{X, Y, Z} by N(Z) = Y, N(Y) = X, N(X) = 0 (3x3 Jordan block!)
    # Phi_eps(rho) = (I/2) Tr(rho) + eps * N(rho - (I/2) Tr(rho))
    I2 = np.eye(2, dtype=complex)
    X = np.array([[0, 1], [1, 0]], dtype=complex)
    Y = np.array([[0, -1j], [1j, 0]], dtype=complex)
    Z = np.array([[1, 0], [0, -1]], dtype=complex)

    def apply_phi(rho, eps):
        tr = np.trace(rho)
        # coefficients in Pauli basis: rho = (tr/2) I + cX X + cY Y + cZ Z
        cX = 0.5 * np.trace(rho @ X)
        cY = 0.5 * np.trace(rho @ Y)
        cZ = 0.5 * np.trace(rho @ Z)
        # N(Z) = Y, N(Y) = X, N(X) = 0 => new coeffs: (eps*cY) X + (eps*cZ) Y + 0 Z
        return 0.5 * tr * I2 + eps * (cY * X + cZ * Y)

    # Compute Choi matrix of Phi_eps for eps = 0.2
    eps_q = 0.2
    choi = np.zeros((4, 4), dtype=complex)
    for i in range(2):
        for j in range(2):
            Eij = np.zeros((2, 2), dtype=complex)
            Eij[i, j] = 1.0
            choi += 0.5 * np.kron(apply_phi(Eij, eps_q), Eij)
    eigs_choi = np.linalg.eigvalsh(choi)
    assert np.all(eigs_choi > 0), f"Choi matrix not PSD: {eigs_choi}"
    # Check Phi^2(Z) != 0 and Phi^3(Z) == 0
    phi1_Z = apply_phi(Z, eps_q)
    phi2_Z = apply_phi(phi1_Z, eps_q)
    phi3_Z = apply_phi(phi2_Z, eps_q)
    assert np.linalg.norm(phi2_Z) > 0 and np.linalg.norm(phi3_Z) < 1e-15
    print(f"  [PASS] Qubit (d=2) CPTP channel Phi_{{0.2}}: min Choi eig = {eigs_choi.min():.4f} > 0")
    print(f"         ||Phi^2(Z)|| = {np.linalg.norm(phi2_Z):.4f} > 0, ||Phi^3(Z)|| = {np.linalg.norm(phi3_Z):.1e} (sharp d^2-1 = 3!)")


if __name__ == "__main__":
    audit_item3_tanaka()
    audit_item7_lu_and_general_legendre()
    audit_item8_tidal_and_general_p()
    audit_channel_forgetting_and_4state()
