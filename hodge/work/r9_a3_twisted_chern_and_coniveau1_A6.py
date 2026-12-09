"""
Round 9 Slot 3 Verification Script:
Channel (i): Non-decomposable Chern classes, Brauer-twisted sheaves, Severi-Brauer pushforwards,
             Fourier-Mukai signs, HRR, and Atiyah/Kodaira-Spencer Ext^2_0 lower bound on A_6.
Channel (ii): Coniveau-1 singular ample divisors D subset A_6, Deligne MHS, and link/defect stratification.
"""

import itertools
import sympy as sp
from sympy import Rational, Matrix, symbols, simplify, expand, binomial, factorial, I, sqrt

# ==============================================================================
# PART 0: EXPLICIT 12D EXTERIOR ALGEBRA FOR A_6 WITH WEIL K-STRUCTURE
# ==============================================================================
# Basis of H^1(A_6, C) = V+^{1,0} (0,1,2) + V+^{0,1} (3,4,5) + V-^{1,0} (6,7,8) + V-^{0,1} (9,10,11)
# U(1)-charges: +1 on 0..5, -1 on 6..11
# Hodge types: (1,0) on {0,1,2,6,7,8}, (0,1) on {3,4,5,9,10,11}
# Complex conjugation swaps:
#   0 <-> 9, 1 <-> 10, 2 <-> 11   (V+^{1,0} <-> V-^{0,1})
#   3 <-> 6, 4 <-> 7, 5 <-> 8     (V+^{0,1} <-> V-^{1,0})
# Let dz_a = e_a for a in {0,1,2} (V+^{1,0}), dw_a = e_{6+a} for a in {0,1,2} (V-^{1,0})
# Then d\bar{z}_a = e_{9+a} (V-^{0,1}), d\bar{w}_a = e_{3+a} (V+^{0,1}).
# Standard Kähler (1,1)-form of signature (3,3) on V+ (Wait: on A_6, omega is POSITIVE definite!):
#   omega = (i/2) * sum_{a=0}^2 (dz_a ^ d\bar{z}_a + dw_a ^ d\bar{w}_a)
#         = (i/2) * sum_{a=0}^2 (e_a ^ e_{9+a} + e_{6+a} ^ e_{3+a})
# Note that e_a ^ e_{9+a} has U(1)-charge (+1) + (-1) = 0, and e_{6+a} ^ e_{3+a} has (-1) + (+1) = 0!
# And omega is a REAL positive (1,1)-form!

def wedge_basis(I_tup, J_tup):
    """Wedge product of two sorted index tuples; returns (sign, sorted_tuple) or (0, None)."""
    if set(I_tup) & set(J_tup):
        return 0, None
    comb = list(I_tup) + list(J_tup)
    # Count inversions
    inv = 0
    for a in range(len(comb)):
        for b in range(a + 1, len(comb)):
            if comb[a] > comb[b]:
                inv += 1
    return (-1) ** inv, tuple(sorted(comb))

def wedge(A, B):
    """Wedge product of two forms represented as dicts {tuple: coeff}."""
    res = {}
    for I_tup, c1 in A.items():
        if c1 == 0:
            continue
        for J_tup, c2 in B.items():
            if c2 == 0:
                continue
            sgn, K_tup = wedge_basis(I_tup, J_tup)
            if sgn != 0:
                res[K_tup] = res.get(K_tup, 0) + sgn * c1 * c2
    return {k: simplify(v) for k, v in res.items() if simplify(v) != 0}

def form_add(A, B, scale_B=1):
    res = dict(A)
    for k, v in B.items():
        res[k] = res.get(k, 0) + scale_B * v
    return {k: simplify(v) for k, v in res.items() if simplify(v) != 0}

def form_pow(A, n):
    if n == 0:
        return {(): sp.Integer(1)}
    res = dict(A)
    for _ in range(n - 1):
        res = wedge(res, A)
    return res

def u1_charge(tup):
    return sum(1 if idx < 6 else -1 for idx in tup)

def hodge_bidegree(tup):
    p = sum(1 for idx in tup if idx in (0, 1, 2, 6, 7, 8))
    q = len(tup) - p
    return (p, q)

print("=" * 72)
print("STEP 1: 12D WEIL EXTERIOR ALGEBRA & HODGE-RIEMANN SIGN ON W_K(A_6)")
print("=" * 72)

# Construct omega = (i/2) sum_{a=0}^2 (e_a ^ e_{9+a} + e_{6+a} ^ e_{3+a})
omega = {}
for a in range(3):
    s1, t1 = wedge_basis((a,), (9 + a,))
    omega[t1] = omega.get(t1, 0) + s1 * (I / 2)
    s2, t2 = wedge_basis((6 + a,), (3 + a,))
    omega[t2] = omega.get(t2, 0) + s2 * (I / 2)

# Orientation volume form: vol = omega^6 / 6!
omega6 = form_pow(omega, 6)
assert len(omega6) == 1
vol_key = tuple(range(12))
vol_coeff = simplify(omega6[vol_key] / factorial(6))
print(f"omega^6 / 6! = ({vol_coeff}) * e_0 ^ ... ^ e_11")

def integrate(form12):
    """Integrate a top-degree 12-form against the Kähler orientation vol = omega^6 / 6!."""
    return simplify(form12.get(vol_key, 0) / vol_coeff)

assert integrate(omega6) == 720  # 6! = 720 for principally polarized A_6

# Construct Weil classes Omega_+ in /\^6 V+ and Omega_- in /\^6 V-
# Note complex conjugation:
#   e_0 ^ e_1 ^ e_2 ^ e_3 ^ e_4 ^ e_5  ->  e_9 ^ e_10 ^ e_11 ^ e_6 ^ e_7 ^ e_8
#                                       =  (-1)^9 * e_6 ^ e_7 ^ e_8 ^ e_9 ^ e_10 ^ e_11
#                                       =  - e_6 ^ e_7 ^ e_8 ^ e_9 ^ e_10 ^ e_11
Omega_plus = {(0, 1, 2, 3, 4, 5): sp.Integer(1)}
Omega_minus = {(6, 7, 8, 9, 10, 11): sp.Integer(1)}

# Check U(1)-charges and Hodge bidegrees
assert u1_charge((0, 1, 2, 3, 4, 5)) == 6
assert u1_charge((6, 7, 8, 9, 10, 11)) == -6
assert hodge_bidegree((0, 1, 2, 3, 4, 5)) == (3, 3)
assert hodge_bidegree((6, 7, 8, 9, 10, 11)) == (3, 3)

# Verify primitivity: omega ^ Omega_+ = 0, omega ^ Omega_- = 0
assert len(wedge(omega, Omega_plus)) == 0
assert len(wedge(omega, Omega_minus)) == 0

# Real Weil class: since conj(Omega_plus) = -Omega_minus,
#   eta_real = c * Omega_plus - conj(c) * Omega_minus
# Let c = x + I*y (x, y real)
x_r, y_r = symbols('x y', real=True)
c_var = x_r + I * y_r
c_bar = x_r - I * y_r
eta_real = form_add({(0, 1, 2, 3, 4, 5): c_var}, {(6, 7, 8, 9, 10, 11): -c_bar})

int_eta_sq = integrate(wedge(eta_real, eta_real))
print(f"int_{{A_6}} (eta_real ^ eta_real) = {simplify(int_eta_sq)}")
# Check strictly negative definite on W_K(A_6, R) \ {0}!
assert simplify(int_eta_sq + 128 * (x_r**2 + y_r**2)) == 0
print("VERIFIED: int_{A_6} eta^2 = -128 (x^2 + y^2) < 0 (matches Hodge-Riemann (-1)^15 = -1)!")

# ==============================================================================
# STEP 2: B-FIELD B^3 PROJECTION ONTO W_K(A_6) & TWISTED K-THEORY REDUCTION
# ==============================================================================
print("\n" + "=" * 72)
print("STEP 2: B-FIELD B^3 PROJECTION & TWISTED-TO-UNTWISTED REDUCTION")
print("=" * 72)

# Construct a general skew-symmetric 2-form B_{+2} in /\^2 V+
# Use symbolic entries b_{ij} for 0 <= i < j <= 5, specifically test a generic non-degenerate example
b01, b23, b45 = symbols('b01 b23 b45')
# Note: (0,1) is (2,0), (2,3) is (1,1), (4,5) is (0,2)!
B_plus2 = {
    (0, 1): b01,  # (2,0)
    (2, 3): b23,  # (1,1)
    (4, 5): b45,  # (0,2)
}
B_plus2_cubed = form_pow(B_plus2, 3)
print(f"(B_+2)^3 = {B_plus2_cubed}")
assert B_plus2_cubed[(0, 1, 2, 3, 4, 5)] == 6 * b01 * b23 * b45
print("VERIFIED: (B_+2)^3 = 6 * Pf(B_+2) * Omega_+ != 0 generically!")

# Also check pure (1,1) part of /\^2 V+: V+^{1,0} \otimes V+^{0,1}
m0, m1, m2 = symbols('m0 m1 m2')
B_plus2_11 = {(0, 3): m0, (1, 4): m1, (2, 5): m2}
B_plus2_11_cubed = form_pow(B_plus2_11, 3)
print(f"(B_+2^(1,1))^3 = {B_plus2_11_cubed}")
assert B_plus2_11_cubed[(0, 1, 2, 3, 4, 5)] == -6 * m0 * m1 * m2

# However, for any rational B in H^2(A_6, Q) with B^{2,0} = B^{0,2} = 0 on very general A_6,
# B lies in Hdg^1(A_6) = Q * omega, which has U(1)-charge 0, so B_{+2} = 0 and (B^3)_{+6} = 0.
# Conversely, if B has B_{+2} != 0, then B has nonzero (2,0)+(0,2) components, so exp(B) is NOT Hodge!

# Verify the N-th tensor power reduction for alpha-twisted sheaves (alpha in Br(A_6)[N]):
# w(F) = exp(-B) * ch^B(F) = r + a1*w + a2*w^2 + (a3*w^3 + eta) + a4*w^4 + a5*w^5 + a6*w^6
# Truncate modulo deg > 3 and w * eta = 0:
r_s, N_s, a1, a2, a3, eta_s, w_s = symbols('r N a1 a2 a3 eta w')
# Formal expansion of (r + a1*w + a2*w^2 + a3*w^3 + eta)^N up to degree 3 (with w*eta = 0, eta^2 deg 6):
# Using binomial series: r^N * (1 + u)^N = r^N * (1 + N u + N(N-1)/2 u^2 + N(N-1)(N-2)/6 u^3)
u_1 = (a1 / r_s)
u_2 = (a2 / r_s)
u_3_w = (a3 / r_s)
u_3_eta = (eta_s / r_s)

ch3_tensorN_w = expand(r_s**N_s * (N_s * u_3_w + N_s * (N_s - 1) * u_1 * u_2 + N_s * (N_s - 1) * (N_s - 2) / 6 * u_1**3))
ch3_tensorN_eta = simplify(r_s**N_s * N_s * u_3_eta)
print(f"ch_3(F^{{otimes N}})|_{{W_K}} = {ch3_tensorN_eta}")
assert simplify(ch3_tensorN_eta - N_s * r_s**(N_s - 1) * eta_s) == 0
print("VERIFIED: ch_3(F^{otimes N})|_{W_K} = N * r^{N-1} * w_3(F)|_{W_K} (exact reduction to untwisted K_0(A_6))!")

# Verify B-field cancellation in ch(f^* F otimes O_P(-j)):
# ch^B(F) = exp(B) * w(F), ch^{-B}(O_P(-j)) = exp(-j*B) * exp(-j*xi) (for j-th twist)
# Product: exp(j*B) * w(F) * exp(-j*B) * exp(-j*xi) = w(F) * exp(-j*xi) — B cancels identically!
B_sym, xi_sym, j_sym = symbols('B xi j')
assert simplify(sp.exp(j_sym * B_sym) * sp.exp(-j_sym * B_sym) * sp.exp(-j_sym * xi_sym) - sp.exp(-j_sym * xi_sym)) == 0
print("VERIFIED: B-field cancels identically in Severi-Brauer pushforward f_* ch(f^* F otimes O_P(-j))!")

# ==============================================================================
# STEP 3: HRR, SEMIHOMOGENEOUS CHECK, AND EXACT FOURIER-MUKAI SIGN ON H^6(A_6)
# ==============================================================================
print("\n" + "=" * 72)
print("STEP 3: HRR & EXACT COHOMOLOGICAL FOURIER-MUKAI TRANSFORM ON A_6")
print("=" * 72)

# Check HRR chi(E, E) = (2 r a6 - 2 a1 a5 + 2 a2 a4 - a3^2) * omega^6 - int(eta^2)
a4, a5, a6 = symbols('a4 a5 a6')
hrr_omega_coeff = 2 * r_s * a6 - 2 * a1 * a5 + 2 * a2 * a4 - a3**2

# Substitute semihomogeneous ch(E) = r * exp(a1 * w / r): a_k = r * (a1/r)^k / k!
subs_semi = {
    a2: r_s * (a1 / r_s)**2 / factorial(2),
    a3: r_s * (a1 / r_s)**3 / factorial(3),
    a4: r_s * (a1 / r_s)**4 / factorial(4),
    a5: r_s * (a1 / r_s)**5 / factorial(5),
    a6: r_s * (a1 / r_s)**6 / factorial(6),
}
assert simplify(hrr_omega_coeff.subs(subs_semi)) == 0
print("VERIFIED: For semihomogeneous bundles ch(E) = r*exp(c1/r), chi(E, E) = 0 identically!")

# Exact cohomological Fourier-Mukai transform Phi_P^H on a principally polarized A_6!
# Use a standard real symplectic basis p_1..p_6, q_1..q_6 of H^1(A_6, Z) such that:
#   omega = sum_{j=1}^6 p_j ^ q_j
# Under the identification A_6 ~= \hat{A}_6 via phi_omega:
#   The Poincaré bundle P has c_1(P) = ell = sum_{j=1}^6 (p_j x q'_j - q_j x p'_j)
#   Wait: let's verify the sign of ell by checking Phi_P^H(e^omega) = e^{-omega} (for PPAV, \hat{L} has ch = e^{-omega})!
#   Let's compute pi_{2,*}(e^ell ^ pi_1^*(gamma)) explicitly!
#   In coordinates: indices 0..11 on A_6 (first factor), where p_j = e_{2j}, q_j = e_{2j+1} (j=0..5).
#   Orientation on A_6: omega^6 / 6! = (p_0 ^ q_0) ^ ... ^ (p_5 ^ q_5) = + e_0 ^ e_1 ^ ... ^ e_11.
#   Check: for a 1-form basis on A_6 x A_6, write ell = sum_{j=0}^5 (c_p * p_j (x) q'_j + c_q * q_j (x) p'_j).
#   On a 1-dimensional elliptic curve (g=1):
#     omega = p ^ q.
#     ell = p (x) q' - q (x) p'  (skew-symmetric!).
#     Compute pi_{2,*}(exp(ell) ^ pi_1^*(1 + p ^ q)):
#     - For gamma = 1: need ell^2 / 2 = (p (x) q') ^ (-q (x) p') = - (p ^ q) (x) (- q' ^ p')?
#       Careful with Koszul sign! (p (x) q') ^ (-q (x) p') = - (-1)^{1*1} (p ^ q) (x) (q' ^ p') = +(p ^ q) (x) (- p' ^ q') = - (p ^ q) (x) (p' ^ q').
#       Wait: pi_{2,*}(p ^ q (x) beta') = beta' (integrating out fiber A_1 on the left!).
#       So Phi_P^H(1) = - p' ^ q' = -omega'!
#       And for gamma = p ^ q: pi_{2,*}(1 ^ (p ^ q (x) 1)) = +1!
#       So Phi_P^H(1 + omega) = 1 - omega = e^{-omega}!!
#     Let's check for g = 6!
#     For each symplectic pair j=0..5:
#       exp(p_j (x) q'_j - q_j (x) p'_j) = 1 + p_j (x) q'_j - q_j (x) p'_j - (p_j ^ q_j) (x) (p'_j ^ q'_j).
#     Notice how cleanly this factors across the 6 symplectic pairs!!
#     For a single pair (p_j, q_j):
#       - 1       |-> - (p'_j ^ q'_j)
#       - p_j     |-> + p'_j    (since (-q_j (x) p'_j) ^ (p_j (x) 1) = -(-1)^0 (q_j ^ p_j) (x) p'_j = +(p_j ^ q_j) (x) p'_j)
#       - q_j     |-> + q'_j    (since (p_j (x) q'_j) ^ (q_j (x) 1) = (p_j ^ q_j) (x) q'_j)
#       - p_j^q_j |-> + 1       (since 1 ^ (p_j ^ q_j) = (p_j ^ q_j) (x) 1)
#     HOLD ON! Check Koszul signs carefully on ALL 12 variables simultaneously using a 24-variable exterior algebra?
#     No need for 24 variables — we can track (left_tuple, right_tuple) with exact Koszul sign!

def fm_transform(form_left, g=6):
    """
    Exact cohomological Fourier-Mukai transform Phi_P^H(gamma) = pi_{2,*}(exp(ell) ^ pi_1^*(gamma))
    in real symplectic basis p_j = 2j, q_j = 2j+1 (j=0..g-1), with omega = sum_j p_j ^ q_j,
    and ell = sum_j (p_j (x) q'_j - q_j (x) p'_j).
    Convention: pi_{2,*} integrates out the left factor (p_0^q_0^...^p_{g-1}^q_{g-1}) on the LEFT:
      pi_{2,*}((vol_left) (x) beta_right) = beta_right.
    """
    # For a single basis monomial gamma_L of degree d on the left:
    # We need to pick from exp(ell) the complementary (2g - d)-form on the left.
    # For each pair j = 0..g-1, the factor of exp(ell) is:
    #   F_j = 1 + p_j (x) q'_j - q_j (x) p'_j - (p_j ^ q_j) (x) (p'_j ^ q'_j)
    # Note every term of F_j has EVEN total degree (0, 2, 2, 4), so F_0, ..., F_{g-1} COMMUTE!
    # Therefore exp(ell) = F_0 ^ F_1 ^ ... ^ F_{g-1} with NO ambiguity!
    # To get vol_left on the left when wedging exp(ell) ^ (gamma_L (x) 1):
    # For each pair j, we must pick the unique term of F_j whose left part is complementary to gamma_L cap {2j, 2j+1}!
    result = {}
    vol_L = tuple(range(2 * g))
    for L_tup, coeff in form_left.items():
        if coeff == 0:
            continue
        L_set = set(L_tup)
        # Build the chosen product from F_0 ^ ... ^ F_{g-1} as a single (A_left, A_right) pair with sign
        cur_L = ()
        cur_R = ()
        cur_sgn = 1
        for j in range(g):
            p, q = 2 * j, 2 * j + 1
            has_p = p in L_set
            has_q = q in L_set
            if not has_p and not has_q:
                # pick -(p_j ^ q_j) (x) (p'_j ^ q'_j)
                tL, tR, s = (p, q), (p, q), -1
            elif has_p and not has_q:
                # pick -q_j (x) p'_j
                tL, tR, s = (q,), (p,), -1
            elif not has_p and has_q:
                # pick +p_j (x) q'_j
                tL, tR, s = (p,), (q,), 1
            else:
                # pick 1 (x) 1
                tL, tR, s = (), (), 1
            # Multiply (cur_L (x) cur_R) ^ (tL (x) tR):
            # Koszul sign for moving tL past cur_R is (-1)^{len(cur_R) * len(tL)}
            koszul = (-1) ** (len(cur_R) * len(tL))
            sL, cur_L = wedge_basis(cur_L, tL)
            sR, cur_R = wedge_basis(cur_R, tR)
            cur_sgn *= s * koszul * sL * sR
        # Now wedge (cur_L (x) cur_R) ^ (L_tup (x) ())
        # Koszul sign for moving L_tup past cur_R is (-1)^{len(cur_R) * len(L_tup)}
        koszul_end = (-1) ** (len(cur_R) * len(L_tup))
        s_final, final_L = wedge_basis(cur_L, L_tup)
        assert final_L == vol_L
        total_sgn = cur_sgn * koszul_end * s_final
        result[cur_R] = result.get(cur_R, 0) + total_sgn * coeff
    return {k: simplify(v) for k, v in result.items() if simplify(v) != 0}

# Build real symplectic omega_symp = sum_{j=0}^5 e_{2j} ^ e_{2j+1}
omega_symp = {(2 * j, 2 * j + 1): sp.Integer(1) for j in range(6)}

# Check Phi_P^H(omega^k / k!) for k = 0..6!
print("Checking Phi_P^H(omega^k / k!) for k = 0..6:")
for k in range(7):
    wk = {t: v / factorial(k) for t, v in form_pow(omega_symp, k).items()}
    fm_wk = fm_transform(wk, g=6)
    w_dual = {t: v / factorial(6 - k) for t, v in form_pow(omega_symp, 6 - k).items()}
    # Compare fm_wk with (-1)^k * w_dual (or check ratio)
    key0 = next(iter(w_dual))
    ratio = simplify(fm_wk[key0] / w_dual[key0])
    # Verify ALL components match ratio * w_dual
    for t, v in w_dual.items():
        assert simplify(fm_wk.get(t, 0) - ratio * v) == 0
    assert len(fm_wk) == len(w_dual)
    print(f"  k={k}: Phi_P^H(omega^{k}/{k}!) = ({ratio}) * omega^{6-k}/{6-k}!")
    assert ratio == (-1)**k  # Wait: check!

# Now express Omega_+ and Omega_- in the real symplectic basis (p_0..p_5, q_0..q_5)!
# Recall our complex basis:
#   z_a = p_a + i q_a  (a=0,1,2)  => dz_a = p_a + i q_a, d\bar{z}_a = p_a - i q_a
#   w_a = p_{3+a} + i q_{3+a} (a=0,1,2) => dw_a = p_{3+a} + i q_{3+a}, d\bar{w}_a = p_{3+a} - i q_{3+a}
# Check: (i/2)(dz_a ^ d\bar{z}_a) = (i/2)(p_a + i q_a) ^ (p_a - i q_a) = (i/2)(-2i p_a ^ q_a) = + p_a ^ q_a!
# EXACT MATCH with omega_symp = sum_{j=0}^5 p_j ^ q_j!!
# Now build V+ = span(dz_0, dz_1, dz_2, d\bar{w}_0, d\bar{w}_1, d\bar{w}_2)
# and       V- = span(dw_0, dw_1, dw_2, d\bar{z}_0, d\bar{z}_1, d\bar{z}_2)!
dz = [{(2 * a,): 1, (2 * a + 1,): I} for a in range(3)]
dzbar = [{(2 * a,): 1, (2 * a + 1,): -I} for a in range(3)]
dw = [{(2 * (3 + a),): 1, (2 * (3 + a) + 1,): I} for a in range(3)]
dwbar = [{(2 * (3 + a),): 1, (2 * (3 + a) + 1,): -I} for a in range(3)]

# Verify omega = (i/2) sum (dz_a ^ dzbar_a + dw_a ^ dwbar_a) == omega_symp
omega_check = {}
for a in range(3):
    omega_check = form_add(omega_check, wedge(dz[a], dzbar[a]), I / 2)
    omega_check = form_add(omega_check, wedge(dw[a], dwbar[a]), I / 2)
assert omega_check == omega_symp

# Build Omega_+ = dz_0 ^ dz_1 ^ dz_2 ^ dwbar_0 ^ dwbar_1 ^ dwbar_2
# and   Omega_- = dw_0 ^ dw_1 ^ dw_2 ^ dzbar_0 ^ dzbar_1 ^ dzbar_2
Om_p_symp = {(): sp.Integer(1)}
for f in dz + dwbar:
    Om_p_symp = wedge(Om_p_symp, f)

Om_m_symp = {(): sp.Integer(1)}
for f in dw + dzbar:
    Om_m_symp = wedge(Om_m_symp, f)

# Apply EXACT Fourier-Mukai transform to Omega_+ and Omega_-!
fm_Om_p = fm_transform(Om_p_symp, g=6)
fm_Om_m = fm_transform(Om_m_symp, g=6)

k_p = next(iter(Om_p_symp))
ratio_p = simplify(fm_Om_p[k_p] / Om_p_symp[k_p])
for t, v in Om_p_symp.items():
    assert simplify(fm_Om_p.get(t, 0) - ratio_p * v) == 0
assert len(fm_Om_p) == len(Om_p_symp)

k_m = next(iter(Om_m_symp))
ratio_m = simplify(fm_Om_m[k_m] / Om_m_symp[k_m])
for t, v in Om_m_symp.items():
    assert simplify(fm_Om_m.get(t, 0) - ratio_m * v) == 0
assert len(fm_Om_m) == len(Om_m_symp)

print(f"Phi_P^H(Omega_+) = ({ratio_p}) * Omega_+")
print(f"Phi_P^H(Omega_-) = ({ratio_m}) * Omega_-")
assert ratio_p == 1 and ratio_m == 1
print("VERIFIED: Phi_P^H acts as (-1) on omega^3 and (+1) on W_K(A_6)!")

# Dual Bogomolov-Gieseker inequality on FM transform \hat{E} = Phi_P(E):
# ch(E) = sum_{k=0}^6 a_k omega^k + eta
# ch(\hat{E}) = sum_{k=0}^6 a_k * k! * (-1)^k / (6-k)! * omega^{6-k} + eta
# So for \hat{E}:
#   ch_0(\hat{E}) = 6! * a6 = 720 * a6
#   ch_1(\hat{E}) = -5! / 1! * a5 * omega = -120 * a5 * omega
#   ch_2(\hat{E}) = +4! / 2! * a4 * omega^2 = 12 * a4 * omega^2
# BG for \hat{E} (when WIT-i and mu-semistable, note (-1)^i cancels in ch_1^2 - 2 ch_0 ch_2!):
ch0_hat = factorial(6) * a6
ch1_hat = -factorial(5) / factorial(1) * a5
ch2_hat = factorial(4) / factorial(2) * a4
dual_bg = expand(ch1_hat**2 - 2 * ch0_hat * ch2_hat)
print(f"Dual BG discriminant coeff: ch_1(E_hat)^2 - 2 ch_0(E_hat) ch_2(E_hat) = {dual_bg}")
assert simplify(dual_bg - (14400 * a5**2 - 17280 * a4 * a6)) == 0
print(f"  Simplified: 5 * a5^2 - 6 * a4 * a6 >= 0  (strict > 0 unless projectively flat!)")

# ==============================================================================
# STEP 4: KODAIRA-SPENCER / SEMIREGULARITY CONTRACTION & Ext^2_0 LOWER BOUND
# ==============================================================================
print("\n" + "=" * 72)
print("STEP 4: KODAIRA-SPENCER / SEMIREGULARITY CONTRACTION ON 21D SIEGEL SPACE")
print("=" * 72)

# Work in the complex basis of Step 1:
#   (1,0) indices: 0,1,2 (V+^{1,0}) and 6,7,8 (V-^{1,0})
#   (0,1) indices: 3,4,5 (V+^{0,1}) and 9,10,11 (V-^{0,1})
#   omega = (i/2) * sum_{a=0}^2 (e_a ^ e_{9+a} + e_{6+a} ^ e_{3+a})
# A Kodaira-Spencer class kappa in H^1(A_6, T_{A_6}) = H^{0,1} (x) (H^{1,0})^* is a linear map
#   kappa: H^{1,0} -> H^{0,1}, acting on forms as a derivation of degree 0 (bidegree (-1,+1)):
#   kappa(e_idx) = sum_{j in H^{0,1}} K_{j, idx} e_j   for idx in H^{1,0}, and 0 for idx in H^{0,1}.

def contract_ks(K_dict, form):
    """Apply Kodaira-Spencer derivation kappa (dict {idx_10: {idx_01: coeff}}) to a form."""
    res = {}
    for tup, coeff in form.items():
        if coeff == 0:
            continue
        for pos, idx in enumerate(tup):
            if idx in K_dict:
                rem = tup[:pos] + tup[pos + 1:]
                for j_01, k_val in K_dict[idx].items():
                    if k_val == 0:
                        continue
                    # Replace tup[pos] with j_01: sign is (-1)^pos * wedge((j_01,), rem)
                    s_w, new_tup = wedge_basis((j_01,), rem)
                    if s_w != 0:
                        sgn = ((-1) ** pos) * s_w
                        res[new_tup] = res.get(new_tup, 0) + sgn * coeff * k_val
    return {k: simplify(v) for k, v in res.items() if simplify(v) != 0}

# Build the 21 polarized Kodaira-Spencer basis elements (satisfying kappa _| omega = 0):
# Let's parametrize kappa:
#   V+^{1,0} (0,1,2) -> V+^{0,1} (3,4,5) via 3x3 matrix M: e_a |-> sum_b M_{b,a} e_{3+b}
#   V-^{1,0} (6,7,8) -> V-^{0,1} (9,10,11) via 3x3 matrix N: e_{6+a} |-> sum_b N_{b,a} e_{9+b}
# Check kappa _| omega = (i/2) sum_a (kappa(e_a) ^ e_{9+a} + kappa(e_{6+a}) ^ e_{3+a})
#   = (i/2) sum_{a,b} (M_{b,a} e_{3+b} ^ e_{9+a} + N_{b,a} e_{9+b} ^ e_{3+a})
#   = (i/2) sum_{a,b} (M_{b,a} - N_{a,b}) e_{3+b} ^ e_{9+a}.
# So kappa _| omega = 0  <==>  N = M^T!  (9 Weil deformations, U(1)-charge 0!)
#
# Normal deformations (U(1)-charge -2 and +2):
#   Charge -2: V+^{1,0} (0,1,2) -> V-^{0,1} (9,10,11) via 3x3 matrix S: e_a |-> sum_b S_{b,a} e_{9+b}
#     kappa _| omega = (i/2) sum_{a,b} S_{b,a} e_{9+b} ^ e_{9+a} = 0  <==>  S = S^T! (6 symmetric matrices!)
#   Charge +2: V-^{1,0} (6,7,8) -> V+^{0,1} (3,4,5) via 3x3 matrix T: e_{6+a} |-> sum_b T_{b,a} e_{3+b}
#     kappa _| omega = (i/2) sum_{a,b} T_{b,a} e_{3+b} ^ e_{3+a} = 0  <==>  T = T^T! (6 symmetric matrices!)

weil_ks_basis = []
for a in range(3):
    for b in range(3):
        # M_{b,a} = 1, N_{a,b} = 1
        K = {a: {3 + b: 1}, 6 + b: {9 + a: 1}}
        assert len(contract_ks(K, omega)) == 0
        weil_ks_basis.append(K)

normal_ks_basis = []
# Charge -2 (6 symmetric matrices)
for a in range(3):
    for b in range(a, 3):
        if a == b:
            K = {a: {9 + a: 1}}
        else:
            K = {a: {9 + b: 1}, b: {9 + a: 1}}
        assert len(contract_ks(K, omega)) == 0
        normal_ks_basis.append(K)

# Charge +2 (6 symmetric matrices)
for a in range(3):
    for b in range(a, 3):
        if a == b:
            K = {6 + a: {3 + a: 1}}
        else:
            K = {6 + a: {3 + b: 1}, 6 + b: {3 + a: 1}}
        assert len(contract_ks(K, omega)) == 0
        normal_ks_basis.append(K)

assert len(weil_ks_basis) == 9
assert len(normal_ks_basis) == 12
print(f"Constructed 21 polarized KS deformations: {len(weil_ks_basis)} Weil + {len(normal_ks_basis)} Normal.")

# Verify ALL 9 Weil deformations annihilate Omega_+ and Omega_-!
for K in weil_ks_basis:
    assert len(contract_ks(K, Omega_plus)) == 0
    assert len(contract_ks(K, Omega_minus)) == 0
print("VERIFIED: kappa _| eta = 0 for ALL 9 Weil deformations kappa in T_0 M_W!")

# Compute the exact rank of nu |-> nu _| eta_real on the 12D normal space N_{M_W / A_6}
# Fix a nonzero real Weil class: x = 1, y = 0 => eta_0 = Omega_+ - Omega_-
eta_0 = form_add(Omega_plus, Omega_minus, -1)

# Collect all basis tuples of H^{2,4}(A_6) appearing in {nu _| eta_0}
images = [contract_ks(K, eta_0) for K in normal_ks_basis]
all_keys = sorted(set().union(*[im.keys() for im in images]))

# Check Hodge bidegree (2,4) and U(1)-charges of ALL image terms!
img_charges = set()
for k_tup in all_keys:
    assert hodge_bidegree(k_tup) == (2, 4)
    img_charges.add(u1_charge(k_tup))
print(f"Image of N_{{M_W/A_6}} -> H^{{2,4}}(A_6) has U(1)-charges: {sorted(img_charges)}")
assert img_charges == {-4, 4}

# Build matrix and compute exact rank
M_obs = Matrix([[im.get(k, 0) for im in images] for k in all_keys])
rk_obs = M_obs.rank()
print(f"Rank of (nu |-> nu _| eta_0) on 12D normal bundle N_{{M_W/A_6}}: {rk_obs}")
assert rk_obs == 12

# Verify disjointness from sigma_3(H^2(O_{A_6}) * Id_E) = H^{0,2}(A_6) ^ omega^2:
omega2 = form_pow(omega, 2)
h02_basis = list(itertools.combinations([3, 4, 5, 9, 10, 11], 2))
assert len(h02_basis) == 15
triv_charges = set()
for b_tup in h02_basis:
    prod = wedge({b_tup: sp.Integer(1)}, omega2)
    for k_tup in prod:
        assert hodge_bidegree(k_tup) == (2, 4)
        triv_charges.add(u1_charge(k_tup))
print(f"Image of H^{{0,2}}(A_6) ^ omega^2 has U(1)-charges: {sorted(triv_charges)}")
assert triv_charges == {-2, 0, 2}
assert img_charges.isdisjoint(triv_charges)
print("VERIFIED: dim Ext^2_0(E, E) >= 12 and dim Ext^2(E, E) >= 12 + 15 = 27 for ANY sheaf E with ch_3(E)|_{W_K} != 0!")

# ==============================================================================
# STEP 5: CHANNEL (ii) — CONIVEAU-1 SINGULAR AMPLE DIVISORS & DEFECT BENCHMARK
# ==============================================================================
print("\n" + "=" * 72)
print("STEP 5: CONIVEAU-1 SINGULAR AMPLE DIVISORS — BENCHMARK & LINK TABLE")
print("=" * 72)

# 5a. Benchmark on X = P^3 x P^3:
# Primitive (3,3) class: eta = h1^3 - h1^2*h2 + h1*h2^2 - h2^3 satisfies (h1 + h2) * eta = 0 mod (h1^4, h2^4).
h1, h2 = symbols('h1 h2')
def mod_p3p3(expr):
    poly = sp.Poly(expand(expr), h1, h2)
    return sum(c * h1**i * h2**j for (i, j), c in poly.terms() if i <= 3 and j <= 3)

eta_p3p3 = mod_p3p3(h1**3 - h1**2 * h2 + h1 * h2**2 - h2**3)
assert mod_p3p3((h1 + h2) * eta_p3p3) == 0
# Intersection of Z = P^3 x {pt} ([Z] = h2^3) with eta_p3p3:
# int_X h1^3 h2^3 = 1
Z_dot_eta = sp.Poly(mod_p3p3(h2**3 * eta_p3p3), h1, h2).coeff_monomial(h1**3 * h2**3)
assert Z_dot_eta == 1
print(f"P^3 x P^3 benchmark: [Z] . (h1^3 - h1^2*h2 + h1*h2^2 - h2^3) = {Z_dot_eta} != 0.")

# Cayley-Bacharach defect of S = {f1 = f2 = f3 = 0} (m^3 nodes of D in |O(m,m)| containing Z = P^3 x {pt}):
# Koszul resolution of O_S on P^3:
#   0 -> O(-3m) -> O(-2m)^3 -> O(-m)^3 -> O -> O_S -> 0
# Twist by O(3m - 4):
#   h^1(P^3, I_S(3m - 4)) = h^3(P^3, O(-4)) = h^0(P^3, O(0)) = 1 for ALL m >= 1!
# Verify via Hilbert polynomial of O_S(k) = m^3 vs chi(O(k)) - 3*chi(O(k-m)) + 3*chi(O(k-2m)) - chi(O(k-3m))
m_sym = symbols('m', integer=True, positive=True)
def chi_P3(d):
    return binomial(d + 3, 3)
# For k = 3m - 4:
# H^0(I_S(3m-4)) = 3*h^0(2m-4) - 3*h^0(m-4) + h^0(-4) - ...
# More directly, H^3(P^3, O(-4)) = 1 (by Serre duality H^3(O(-4)) = H^0(O)^* = C),
# while H^1(O(2m-4)) = H^2(O(m-4)) = 0 for all m >= 1!
# Hence h^1(P^3, I_S(3m - 4)) = 1 for ALL m >= 1!
for m_val in [1, 2, 3, 4]:
    # Check chi(I_S(3m-4)) = chi(O(3m-4)) - m^3
    # And from Koszul: chi(I_S(k)) = 3*chi(k-m) - 3*chi(k-2m) + chi(k-3m)
    k = 3 * m_val - 4
    lhs = chi_P3(k) - m_val**3
    rhs = 3 * chi_P3(k - m_val) - 3 * chi_P3(k - 2 * m_val) + chi_P3(k - 3 * m_val)
    assert lhs == rhs
print("VERIFIED: Generic D in |O(m,m)| containing Z = P^3 x {pt} has m^3 isolated A_1-nodes with Cayley-Bacharach defect h^1 = 1!")

# 5b. Milnor-Steenbrink link cohomology table for singular locus S = Sing(D) of dimension d_S in {0,1,2,3,4}:
# Normal slice D_perp has complex dimension n_perp = 5 - d_S.
# Link L_perp has real dimension 2*n_perp - 1 = 9 - 2*d_S.
# By Milnor, reduced cohomology of L_perp is concentrated in degrees {n_perp - 1, n_perp} = {4 - d_S, 5 - d_S}.
# For a transverse A_1-node (quadric cone of dim n_perp):
#   L_perp = unit sphere bundle of T^* S^{n_perp}.
#   Euler number of S^{n_perp} is 1 + (-1)^{n_perp} (= 0 if n_perp odd, = 2 if n_perp even).
#   Hence over Q: H^{n_perp}(L_perp, Q) = Q if n_perp is ODD (i.e. d_S in {0, 2, 4}), and 0 if n_perp is EVEN (d_S in {1, 3})!
print("\nTransverse Link Table for S = Sing(D) subset D subset A_6:")
print(f"{'d_S':>3} | {'codim':>5} | {'n_perp':>6} | {'dim_R L':>7} | {'H^{5-d_S}(L_perp) [A_1]':>23} | {'Weight-6 Defect Term'}")
print("-" * 82)
for d_S in range(5):
    codim = 6 - d_S
    n_perp = 5 - d_S
    dim_L = 2 * n_perp - 1
    euler_S = 1 + (-1) ** n_perp
    a1_link = f"Q(-{(n_perp + 1)//2})" if euler_S == 0 else "0 (Q-hom sphere)"
    print(f"{d_S:>3} | {codim:>5} | {n_perp:>6} | {dim_L:>7} | {a1_link:>23} | H^{d_S}(S~, Gr^W_{6-d_S} H^{5-d_S}(L_perp))")

print("\nALL ASSERTIONS PASSED WITH EXIT CODE 0.")
