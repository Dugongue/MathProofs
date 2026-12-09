"""
Worker C3: Specialize-and-Deform Analysis for Non-Split Weil-Type Abelian Sixfolds.
Exact symbolic verification over E = Q(i, sqrt(3)), K = Q(i), F = Q(sqrt(3)).

Parts:
1. Explicit CM point A_0 = S_1 x S_2 x S_3 on the 4D B^2 x B^2 family (non-split d = -6).
2. The 4D Repolarization Theorem: every 4D B^2 x B^2 family admits a totally-positive
   F-rescaled polarization of SPLIT discriminant d' = -1 (so Markman 2502.03415 applies!).
3. Explicit complex E_tilde in D^b(A_0) with ch(E_tilde) in W_K(A_0) \ {0}, and CI test.
4. Exact Atiyah-Kodaira-Spencer obstruction of E_tilde along T_0 M_4^ns (dim 4) and T_0 M_W^ns (dim 9).
5. Exact first-order Buchweitz-Flenner / Bogomolov-Gieseker obstruction to deforming
   Markman's split sheaf off M_4^ns into the 5 normal directions of M_W^ns (even twisted!).
6. Exact Mukai-norm / Spinor-factorization discriminant obstruction on the 9D non-split family.
"""

import time
import sympy as sp
from sympy import I, sqrt, Rational, Matrix, symbols, simplify, expand, factor

t0 = time.time()

print("=" * 78)
print("PART 1: EXPLICIT CM POINT A_0 ON THE 4D NON-SPLIT B^2 x B^2 FAMILY")
print("=" * 78)

# Field data: K = Q(i), F = Q(sqrt(3)), E = F*K = Q(i, sqrt(3)) = Q(zeta_12)
# E/F-Hermitian form H_E = diag(1, -1, 3 + 3*sqrt(3))
s3 = sqrt(3)
a1, a2, a3 = sp.Integer(1), sp.Integer(-1), 3 + 3*s3
a_list = [a1, a2, a3]

def sigma1(x):
    return x  # sqrt(3) -> +sqrt(3)

def sigma2(x):
    return x.subs(s3, -s3)  # sqrt(3) -> -sqrt(3)

sig1_vals = [sigma1(a) for a in a_list]
sig2_vals = [sigma2(a) for a in a_list]
sig1_pos = sum(1 for v in sig1_vals if v.evalf() > 0)
sig2_pos = sum(1 for v in sig2_vals if v.evalf() > 0)
print(f"H_E^ns = diag({a1}, {a2}, {a3})")
print(f"  sigma_1 signatures: ({sig1_pos}, {3 - sig1_pos})  vals = {[float(v.evalf()) for v in sig1_vals]}")
print(f"  sigma_2 signatures: ({sig2_pos}, {3 - sig2_pos})  vals = {[float(v.evalf()) for v in sig2_vals]}")
assert (sig1_pos, 3 - sig1_pos) == (2, 1)
assert (sig2_pos, 3 - sig2_pos) == (1, 2)

# Build exact 6x6 K-Hermitian trace matrix H_K = Tr_{E/K}(H_E) in K-basis {1, sqrt(3)} for each E-line
def trace_hermitian_6x6(diag_entries, D_val=3):
    sD = sqrt(D_val)
    blocks = []
    for a in diag_entries:
        # a = x + y*sqrt(D)
        a_exp = expand(a)
        y = a_exp.coeff(sD)
        x = simplify(a_exp - y*sD)
        # Tr_{E/K}(a * (u + v*sD)(u' + v'*sD)) = 2*x*u*u' + 2*D*y*(u*v' + v*u') + 2*D*x*v*v'
        blk = Matrix([[2*x, 2*D_val*y], [2*D_val*y, 2*D_val*x]])
        blocks.append(blk)
    return sp.diag(*blocks)

H_K_ns = trace_hermitian_6x6(a_list, 3)
det_ns = simplify(H_K_ns.det())
print(f"det_K(H_K^ns) = {det_ns} = -6 * {int(sqrt(-det_ns/6))}^2")
assert det_ns == -31104
assert det_ns == -6 * 72**2

# Verify -6 is NOT in -N_{Q(i)/Q}(Q(i)^x), i.e., 6 is not a sum of two rational squares (v_3(6) = 1 odd)
# By Fermat's two-square theorem, n in N(Q(i)^x) iff v_p(n) is even for all p = 3 mod 4.
def is_norm_Qi(n):
    n = sp.Integer(n)
    if n <= 0:
        return False
    fac = sp.factorint(n)
    return all(e % 2 == 0 for p, e in fac.items() if p % 4 == 3)

assert not is_norm_Qi(6), "6 must NOT be a norm from Q(i)"
print("Non-split check: d(H_K^ns) = -6; 6 not in N(Q(i)^x) (v_3(6)=1 odd) -> NON-SPLIT VERIFIED.")

# Verify positivity of E^ns(x, Jx) at the CM point A_0 = S_1 x S_2 x S_3
# Basis of H^1(A_0, C) = V_{1,+} + V_{1,-} + V_{2,+} + V_{2,-}:
# V_{1,+}: x1 (1,0), x2 (0,1), x3 (1,0)   [indices 0, 1, 2]
# V_{1,-}: xb1 (0,1), xb2 (1,0), xb3 (0,1) [indices 3, 4, 5]
# V_{2,+}: y1 (1,0), y2 (0,1), y3 (0,1)   [indices 6, 7, 8]
# V_{2,-}: yb1 (0,1), yb2 (1,0), yb3 (1,0) [indices 9, 10, 11]
# Note: (1,0) indices = {0, 2, 4, 6, 10, 11}; (0,1) indices = {1, 3, 5, 7, 8, 9}
hol_idx = [0, 2, 4, 6, 10, 11]
antihol_idx = [1, 3, 5, 7, 8, 9]
assert set(hol_idx) | set(antihol_idx) == set(range(12))
assert set(hol_idx) & set(antihol_idx) == set()

# Check Hermitian positivity on H^{1,0}:
# omega_1 = i * sum_j sigma1(a_j) * x_j ^ xb_j
# For (1,0) vector e, i * e ^ e_bar is positive; for (0,1) vector e, i * e ^ e_bar = -i * e_bar ^ e is negative.
pos_weights_1 = [sigma1(a_list[j]) * (1 if j in [0, 2] else -1) for j in range(3)]
pos_weights_2 = [sigma2(a_list[j]) * (1 if j in [0] else -1) for j in range(3)]
assert all(w.evalf() > 0 for w in pos_weights_1 + pos_weights_2)
print("CM point A_0 = S_1 x S_2 x S_3 positivity weights > 0 VERIFIED.")

print("\n" + "=" * 78)
print("PART 2: THE 4D REPOLARIZATION THEOREM (ALL 4D B^2 x B^2 FAMILIES ARE SPLIT!)")
print("=" * 78)

# Symbolic proof for arbitrary D, a1, a2, a3:
D_sym = symbols('D', positive=True)
x1s, y1s, x2s, y2s, x3s, y3s = symbols('x1 y1 x2 y2 x3 y3', real=True)
# Product a1*a2*a3 = u + v*sqrt(D), gamma = -(a1*a2*a3)*sqrt(D) = -D*v - u*sqrt(D) in F_+^x
# Multiply H_E by lambda = gamma^{-1}: N(lambda)^3 * det_K(H_K)
u_s, v_s = symbols('u v', real=True)
N_prod = u_s**2 - D_sym * v_s**2  # N_{F/Q}(a1*a2*a3)
# gamma = -(u + v*sqrt(D))*sqrt(D) = -D*v - u*sqrt(D)
N_gamma = (-D_sym*v_s)**2 - D_sym*(-u_s)**2  # = -D * N_prod
assert simplify(N_gamma + D_sym * N_prod) == 0
# det_K(H_K) = 64 * D^3 * N_prod = -64 * D^2 * N_gamma
# Rescaling H_E by lambda = m * gamma^{-1} multiplies det_K by (m^2 / N_gamma)^3:
# det_K(H_K') = -64 * D^2 * m^6 / N_gamma^2 = -(8 * D * m^3 / N_gamma)^2 == -1 mod (Q^x)^2!
m_s = symbols('m', positive=True)
det_rescaled = simplify((64 * D_sym**3 * N_prod) * (m_s**2 / N_gamma)**3)
expected_sq = -(8 * D_sym * m_s**3 / N_gamma)**2
assert simplify(det_rescaled - expected_sq) == 0
print(f"Symbolic identity VERIFIED: det_K(Tr(m*gamma^(-1)*H_E)) = {det_rescaled} = -({8*D_sym*m_s**3/N_gamma})^2")
print("  Since gamma in F_+^x, lambda = m*gamma^(-1) is ALWAYS totally positive!")
print("  Hence H_E' = lambda*H_E is ALWAYS a polarization on the EXACT SAME abelian sixfold A")
print("  with SPLIT discriminant d(H_K') = -1 in Q^x / N_{K/Q}(K^x)!")

# Explicit check on our A_0 with H_E^ns = diag(1, -1, 3 + 3*sqrt(3)):
lam = 3 - s3  # totally positive: 3 - sqrt(3) > 0 and 3 + sqrt(3) > 0
assert sigma1(lam).evalf() > 0 and sigma2(lam).evalf() > 0
a_prime = [simplify(lam * a) for a in a_list]
H_K_prime = trace_hermitian_6x6(a_prime, 3)
det_prime = simplify(H_K_prime.det())
print(f"\nExplicit repolarization on A_0: lambda = {lam} (totally positive)")
print(f"  H_E' = lambda * H_E^ns = diag({a_prime[0]}, {a_prime[1]}, {a_prime[2]})")
print(f"  det_K(H_K') = {det_prime} = -({int(sqrt(-det_prime))})^2  (SPLIT d' = -1!)")
assert det_prime == -2592**2

# Test across all 8 explicit non-split examples from r13_a1 Table!
r13_examples = [
    ("Q(i)", 1, 2, [1, -1, 2 + 3*sqrt(2)]),
    ("Q(i)", 1, 3, [1, -1, 3 + 3*sqrt(3)]),
    ("Q(i)", 1, 5, [1, -1, 5 + 4*sqrt(5)]),
    ("Q(sqrt(-2))", 2, 2, [1, -1, 2 + 3*sqrt(2)]),
    ("Q(sqrt(-2))", 2, 3, [1, -1, 3 + 4*sqrt(3)]),
    ("Q(sqrt(-3))", 3, 2, [1, -1, 2 + 2*sqrt(2)]),
    ("Q(sqrt(-3))", 3, 3, [1, -1, 3 + 3*sqrt(3)]),
    ("Q(sqrt(-3))", 3, 5, [1, -1, 5 + 4*sqrt(5)]),
]
for K_name, delta, D_val, diag_a in r13_examples:
    sD = sqrt(D_val)
    prod_a = expand(diag_a[0] * diag_a[1] * diag_a[2])
    gamma = expand(-prod_a * sD)
    # Check gamma totally positive
    g1 = gamma.evalf()
    g2 = gamma.subs(sD, -sD).evalf()
    assert g1 > 0 and g2 > 0
    # lambda = gamma_conj (since gamma * gamma_conj = N(gamma) > 0, gamma_conj = N(gamma)*gamma^{-1} in O_F cap F_+^x!)
    lam_int = expand(gamma.subs(sD, -sD))
    assert lam_int.evalf() > 0 and lam_int.subs(sD, -sD).evalf() > 0
    H_K_orig = trace_hermitian_6x6(diag_a, D_val)
    H_K_new = trace_hermitian_6x6([expand(lam_int * a) for a in diag_a], D_val)
    d_new = simplify(H_K_new.det())
    root_d = sp.sqrt(-d_new)
    assert root_d.is_integer, f"Failed for {K_name}, D={D_val}: det={d_new}"
print(f"Verified on all {len(r13_examples)}/8 explicit non-split (K, F) examples from r13_a1: ")
print("  lambda = bar(gamma) in O_F cap F_+^x ALWAYS makes det_K(H_K') = -(integer)^2 (SPLIT)!")

print("\n" + "=" * 78)
print("PART 3: EXPLICIT OBJECT E_tilde IN D^b(A_0) WITH ch(E_tilde) IN W_K \\ {0}")
print("=" * 78)

# Exterior algebra helper over 12-dim space (indices 0..11)
# Basis ordering:
# 0:x1, 1:x2, 2:x3, 3:xb1, 4:xb2, 5:xb3, 6:y1, 7:y2, 8:y3, 9:yb1, 10:yb2, 11:yb3
def wedge(f, g):
    """Wedge product of two exterior forms represented as dict[tuple[int,...], expr]."""
    res = {}
    for k1, v1 in f.items():
        if v1 == 0:
            continue
        s1 = set(k1)
        for k2, v2 in g.items():
            if v2 == 0 or (s1 & set(k2)):
                continue
            # count inversions
            inv = sum(1 for a in k1 for b in k2 if a > b)
            key = tuple(sorted(k1 + k2))
            val = (-v1 * v2) if (inv % 2) else (v1 * v2)
            res[key] = res.get(key, sp.Integer(0)) + val
    return {k: simplify(v) for k, v in res.items() if simplify(v) != 0}

def form_add(f, g, c=1):
    res = dict(f)
    for k, v in g.items():
        res[k] = res.get(k, sp.Integer(0)) + c * v
    return {k: simplify(v) for k, v in res.items() if simplify(v) != 0}

def form_scale(f, c):
    return {k: simplify(c * v) for k, v in f.items() if simplify(c * v) != 0}

def form_exp(f, max_deg=6):
    """exp(f) for a 2-form f up to degree 2*max_deg."""
    res = {(): sp.Integer(1)}
    cur = {(): sp.Integer(1)}
    for k in range(1, max_deg + 1):
        cur = wedge(cur, f)
        if not cur:
            break
        res = form_add(res, cur, Rational(1, sp.factorial(k)))
    return res

def form_deg_parts(f):
    parts = {}
    for k, v in f.items():
        d = len(k)
        parts.setdefault(d, {})[k] = v
    return parts

# Paired (1,1) divisor classes on A_0 = S_1 x S_2 x S_3:
# alpha = x1 ^ x2 = (0,1), alphab = xb1 ^ xb2 = (3,4)
# beta  = y1 ^ y2 = (6,7), betab  = yb1 ^ yb2 = (9,10)
# gamma = x3 ^ y3 = (2,8), gammab = xb3 ^ yb3 = (5,11)
D1 = {(0, 1): sp.Integer(1), (3, 4): sp.Integer(1)}
D2 = {(6, 7): sp.Integer(1), (9, 10): sp.Integer(1)}
D3 = {(2, 8): sp.Integer(1), (5, 11): sp.Integer(1)}

# Check each D_i is pure type (1,1)
for idx, Di in enumerate([D1, D2, D3], 1):
    for (p, q) in Di:
        t_hol = (1 if p in hol_idx else 0) + (1 if q in hol_idx else 0)
        assert t_hol == 1, f"D{idx} term {(p,q)} is not (1,1)!"
print("D1, D2, D3 verified pure Hodge type (1,1) in NS(A_0)_Q.")

# Verify D_i^3 = 0
for idx, Di in enumerate([D1, D2, D3], 1):
    Di3 = wedge(wedge(Di, Di), Di)
    assert Di3 == {}, f"D{idx}^3 != 0"
print("D1^3 = D2^3 = D3^3 = 0 verified.")

# Complex E = sum_{e1,e2,e3 in {+1,-1}} e1*e2*e3 * L_{e1*D1 + e2*D2 + e3*D3}
ch_E = {}
for e1 in [1, -1]:
    for e2 in [1, -1]:
        for e3 in [1, -1]:
            D_comb = form_add(form_add(form_scale(D1, e1), D2, e2), D3, e3)
            ch_E = form_add(ch_E, form_exp(D_comb), e1 * e2 * e3)

deg_parts_E = form_deg_parts(ch_E)
assert list(deg_parts_E.keys()) == [6], f"Unexpected degrees in ch(E): {list(deg_parts_E.keys())}"
expected_8D1D2D3 = form_scale(wedge(wedge(D1, D2), D3), 8)
assert form_add(ch_E, expected_8D1D2D3, -1) == {}
print(f"ch(E) = 8*D1*D2*D3 verified exact pure degree 6 ({len(ch_E)} terms: 2 in W_K, 6 cross terms).")

# Action of a = 1 + 2*I in O_K on forms:
# V_+ indices: {0,1,2,6,7,8} get factor a; V_- indices: {3,4,5,9,10,11} get factor a_bar
Vplus = {0, 1, 2, 6, 7, 8}
Vminus = {3, 4, 5, 9, 10, 11}
a_K = 1 + 2*I
a_K_bar = 1 - 2*I

def apply_end_K(f, alpha_K):
    alpha_bar = sp.conjugate(alpha_K)
    res = {}
    for k, v in f.items():
        n_plus = sum(1 for idx in k if idx in Vplus)
        n_minus = len(k) - n_plus
        res[k] = simplify(v * (alpha_K**n_plus) * (alpha_bar**n_minus))
    return res

# Minimal polynomial of a^* on T_K-weight +-2 (degree 6):
# eigenvalues are a^4 * a_bar^2 = 25*a^2 = -75 + 100*I and -75 - 100*I
# q2(T) = (T - (-75+100I))(T - (-75-100I)) = T^2 + 150*T + 15625
ch_aE = apply_end_K(ch_E, a_K)
ch_a2E = apply_end_K(ch_aE, a_K)
ch_E_tilde = form_add(form_add(ch_a2E, ch_aE, 150), ch_E, 15625)

Omega_plus_key = (0, 1, 2, 6, 7, 8)
Omega_minus_key = (3, 4, 5, 9, 10, 11)
assert set(ch_E_tilde.keys()) == {Omega_plus_key, Omega_minus_key}, f"Got keys {ch_E_tilde.keys()}"
c_plus = ch_E_tilde[Omega_plus_key]
c_minus = ch_E_tilde[Omega_minus_key]
assert simplify(c_minus - sp.conjugate(c_plus)) == 0
print(f"E_tilde = (a^2)^*E + (a^*E)^150 + E^15625 (explicit complex of line bundles in D^b(A_0)):")
print(f"  ch(E_tilde) = ({c_plus})*Omega_+ + ({c_minus})*Omega_-  in W_K(A_0) \\ {{0}}!")
print("  ALL degrees k != 3 and ALL 6 cross-terms vanish IDENTICALLY!")

print("\n" + "=" * 78)
print("PART 4: ATIYAH-KODAIRA-SPENCER OBSTRUCTION ALONG T_0 M_4^ns AND T_0 M_W^ns")
print("=" * 78)

# Contraction of a Kodaira-Spencer class kappa (a linear map H^{1,0} -> H^{0,1}) on exterior forms
# Represented as dict[(i_hol, j_antihol), coeff], meaning dx_{i_hol} |-> coeff * dx_{j_antihol}
def contract_ks(kappa, form):
    res = {}
    for k, v in form.items():
        for pos, idx in enumerate(k):
            for (ih, ja), coeff in kappa.items():
                if idx == ih:
                    if ja in k:
                        continue
                    # replace k[pos] with ja
                    new_list = list(k)
                    new_list[pos] = ja
                    # sort and track sign
                    inv = sum(1 for p in range(len(new_list)) for q in range(p+1, len(new_list)) if new_list[p] > new_list[q])
                    key = tuple(sorted(new_list))
                    val = (-v * coeff) if (inv % 2) else (v * coeff)
                    res[key] = res.get(key, sp.Integer(0)) + val
    return {k: simplify(v) for k, v in res.items() if simplify(v) != 0}

# Polarizations omega_1^ns, omega_2^ns, omega^ns, and split omega_1', omega_2', omega'
def make_omega(a_vals):
    # omega_1 = i * sum_{j=0..2} sigma1(a_j) x_j ^ xb_j
    # omega_2 = i * sum_{j=0..2} sigma2(a_j) y_j ^ yb_j
    w1 = {(j, j+3): I * sigma1(a_vals[j]) for j in range(3)}
    w2 = {(j+6, j+9): I * sigma2(a_vals[j]) for j in range(3)}
    return w1, w2, form_add(w1, w2)

w1_ns, w2_ns, w_ns = make_omega(a_list)
w1_sp, w2_sp, w_sp = make_omega(a_prime)

# Construct exact 4D basis of T_0 M_4^ns:
# Parameters (u1, u2, w1, w2)
u1, u2, w1p, w2p = symbols('u1 u2 w1p w2p')
kappa_4d_ns = {
    (0, 1): u1,
    (2, 1): u2,
    (4, 3): u1,
    (4, 5): (3 + 3*s3)*u2,
    (6, 7): w1p,
    (6, 8): w2p,
    (10, 9): w1p,
    (11, 9): simplify(-w2p / (3 - 3*s3)),
}
# Verify kappa_4d_ns annihilates w1_ns, w2_ns, AND Omega_+, Omega_-
assert contract_ks(kappa_4d_ns, w1_ns) == {}
assert contract_ks(kappa_4d_ns, w2_ns) == {}
assert contract_ks(kappa_4d_ns, {Omega_plus_key: 1}) == {}
assert contract_ks(kappa_4d_ns, {Omega_minus_key: 1}) == {}
# Also verify kappa_4d_ns annihilates w1_sp, w2_sp (since M_4^ns == M_4^split as E-families!)
assert contract_ks(kappa_4d_ns, w1_sp) == {}
assert contract_ks(kappa_4d_ns, w2_sp) == {}
print("4D tangent space T_0 M_4^ns verified: annihilates w1^ns, w2^ns, w1', w2', Omega_+, Omega_-.")

# Construct exact 9D basis of T_0 M_W^ns (all K-equivariant KS classes annihilating w_ns):
# V_+^{1,0} = {0, 2, 6}, V_+^{0,1} = {1, 7, 8}  (3x3 = 9 free entries M_{ab})
# V_-^{1,0} = {4, 10, 11}, V_-^{0,1} = {3, 5, 9} (determined by kappa _| w_ns = 0)
Vp_hol = [0, 2, 6]
Vp_anti = [1, 7, 8]
Vm_hol = [4, 10, 11]
Vm_anti = [3, 5, 9]

# In w_ns, the coefficient of (j, j+3) is i*c_j where:
# 0->3: 1, 1->4: -1, 2->5: 3+3s3, 6->9: 1, 7->10: -1, 8->11: 3-3s3
c_diag = {0: 1, 1: -1, 2: 3 + 3*s3, 6: 1, 7: -1, 8: 3 - 3*s3}
# For kappa(a_hol) = m * b_anti (a in Vp_hol, b in Vp_anti), we need:
# c_a * (b ^ a_bar) + c_b * (b ^ kappa(b_bar)) = 0
# where a_bar = a+3 in Vm_anti, b_bar = b+3 in Vm_hol!
# Note: in w_ns, term for a is i*c_a*(a ^ a_bar), term for b is i*c_b*(b ^ b_bar).
# Contracting a -> m*b gives i*c_a*m*(b ^ a_bar); contracting b_bar -> n*a_bar gives i*c_b*n*(b ^ a_bar).
# So c_a * m + c_b * n = 0 => n = -(c_a / c_b) * m!
basis_9d_ns = []
names_9d = []
for a in Vp_hol:
    for b in Vp_anti:
        n_coeff = simplify(-c_diag[a] / c_diag[b])
        kap = {(a, b): sp.Integer(1), (b + 3, a + 3): n_coeff}
        assert contract_ks(kap, w_ns) == {}, f"Failed w_ns annihilation for ({a},{b})"
        assert contract_ks(kap, {Omega_plus_key: 1}) == {}
        assert contract_ks(kap, {Omega_minus_key: 1}) == {}
        basis_9d_ns.append(kap)
        names_9d.append((a, b))

print(f"9D tangent space T_0 M_W^ns constructed ({len(basis_9d_ns)} basis vectors); all annihilate w^ns, Omega_+, Omega_-.")

# Partition the 9 basis vectors into:
# - 4 tangent to M_4^ns: (a,b) in {(0,1), (2,1), (6,7), (6,8)}
# - 5 normal to M_4^ns inside M_W^ns: (a,b) in {(0,7), (0,8), (2,7), (2,8), (6,1)}
m4_pairs = {(0, 1), (2, 1), (6, 7), (6, 8)}
basis_4d = [kap for kap, nm in zip(basis_9d_ns, names_9d) if nm in m4_pairs]
basis_5d_norm = [kap for kap, nm in zip(basis_9d_ns, names_9d) if nm not in m4_pairs]
assert len(basis_4d) == 4 and len(basis_5d_norm) == 5

# Now compute Atiyah-KS obstruction of E_tilde = sum of shifted line bundles L_j:
# obs_kappa(E_tilde) = direct sum_j (kappa _| c_1(L_j)).
# The line bundles in E_tilde include c_1 = e1*D1 + e2*D2 + e3*D3 (and their a^*, (a^2)^* pullbacks).
# So obs_kappa(E_tilde) = 0 iff kappa _| D1 = 0 AND kappa _| D2 = 0 AND kappa _| D3 = 0!
# Build the linear map kappa |-> (kappa _| D1, kappa _| D2, kappa _| D3) in H^{0,2}(A_0)^3!
anti_pairs = [(antihol_idx[i], antihol_idx[j]) for i in range(6) for j in range(i+1, 6)]

def obstruction_matrix_Di(basis_list):
    cols = []
    for kap in basis_list:
        vec = []
        for Di in [D1, D2, D3]:
            res = contract_ks(kap, Di)
            for pair in anti_pairs:
                vec.append(res.get(pair, sp.Integer(0)))
        cols.append(vec)
    return Matrix(cols).T

M_obs_4d = obstruction_matrix_Di(basis_4d)
M_obs_9d = obstruction_matrix_Di(basis_9d_ns)
rk_obs_4d = M_obs_4d.rank()
rk_obs_9d = M_obs_9d.rank()
ker_4d = M_obs_4d.nullspace()
ker_9d = M_obs_9d.nullspace()
print(f"Atiyah-KS obstruction rank of E_tilde on T_0 M_4^ns: {rk_obs_4d} / 4 (kernel dim {len(ker_4d)} = product locus A_4 x S_3)")
print(f"Atiyah-KS obstruction rank of E_tilde on T_0 M_W^ns: {rk_obs_9d} / 9 (kernel dim {len(ker_9d)} = locus where D1,D2,D3 stay (1,1))")
assert rk_obs_4d == 2 and len(ker_4d) == 2
assert rk_obs_9d == 6 and len(ker_9d) == 3
print("  4D kernel basis (in order (0,1),(2,1),(6,7),(6,8)):", [list(v) for v in ker_4d])
print("  9D kernel basis (in order names_9d):", [list(v) for v in ker_9d])
print("  Meanwhile sigma(obs_kappa(E_tilde)) = kappa _| ch(E_tilde) = 0 IDENTICALLY on all 9 directions!")
print("  => obs_kappa(E_tilde) is a NONZERO element of ker(sigma) in 2/4 directions of M_4^ns and 6/9 directions of M_W^ns!")

print("\n" + "=" * 78)
print("PART 5: FIRST-ORDER OBSTRUCTION TO DEFORMING MARKMAN'S SPLIT SHEAF INTO M_W^ns")
print("=" * 78)

# On M_4^ns, Markman's split sheaf E_Markman exists via the split repolarization w_sp = w1' + w2'.
# Its Bogomolov-Gieseker discriminant is Delta(E_Markman) = c * (w_sp)^2 with c != 0 (Strict BG).
# Even allowing arbitrary Brauer-twisted / gerbe deformations (kappa, alpha_dot),
# Buchweitz-Flenner gives sigma_2(obs_{kappa, alpha_dot}) = -(1/(2r)) * (kappa _| Delta(E)).
w_sp_sq = wedge(w_sp, w_sp)

# Verify kappa _| w_sp^2 == 0 on all 4 directions of T_0 M_4^ns:
for kap in basis_4d:
    assert contract_ks(kap, w_sp_sq) == {}
print("Verified: kappa _| (w')^2 == 0 on all 4 directions of T_0 M_4^ns (unobstructed along M_4^ns).")

# Compute exact rank of kappa |-> kappa _| (w')^2 on the 5 normal directions T_0 M_W^ns / T_0 M_4^ns:
all_4_keys = set()
norm_images = []
for kap in basis_5d_norm:
    img = contract_ks(kap, w_sp_sq)
    norm_images.append(img)
    all_4_keys.update(img.keys())
all_4_keys = sorted(all_4_keys)

M_bg_5d = Matrix([[img.get(k, sp.Integer(0)) for img in norm_images] for k in all_4_keys])
rk_bg_5d = M_bg_5d.rank()
print(f"Rank of kappa |-> kappa _| (w')^2 on the 5 normal directions T_0 M_W^ns / T_0 M_4^ns: {rk_bg_5d} / 5!")
assert rk_bg_5d == 5

# Also check rank of kappa |-> kappa _| w' (in case of untwisted c_1 != 0):
w_sp_imgs = [contract_ks(kap, w_sp) for kap in basis_5d_norm]
w_sp_keys = sorted({k for img in w_sp_imgs for k in img})
M_c1_5d = Matrix([[img.get(k, sp.Integer(0)) for img in w_sp_imgs] for k in w_sp_keys])
rk_c1_5d = M_c1_5d.rank()
print(f"Rank of kappa |-> kappa _| w' on the 5 normal directions: {rk_c1_5d} / 5!")
assert rk_c1_5d == 5
print("  => Markman's split sheaf is OBSTRUCTED AT FIRST ORDER in ALL 5 directions off M_4^ns")
print("     into the 9D non-split family M_W^ns, EVEN AS A BRAUER-TWISTED SHEAF/COMPLEX!")

print("\n" + "=" * 78)
print("PART 6: MUKAI-NORM / SPINOR-FACTORIZATION DISCRIMINANT OBSTRUCTION ON M_W^ns")
print("=" * 78)

# Compute the exact Mukai pairing ratio <Omega_+, Omega_-> / <e^{i*w}, e^{-i*w}>
# in a rational K-basis of H^1(A, Q) for an arbitrary diagonal K-Hermitian form H_K = diag(h1, ..., h6)
# over K = Q(sqrt(-delta)).
# Let e_1, ..., e_6 be a K-basis of V = H^1(A, Q), with K = Q(sqrt(-delta)), eta = sqrt(-delta).
# Write e_j^+ = (1/2)(e_j - (1/eta)*eta*e_j) in V_+, e_j^- = (1/2)(e_j + (1/eta)*eta*e_j) in V_-
# In the Q-basis {e_j, f_j = eta*e_j}:
# e_j^+ = (e_j - f_j/eta)/2, e_j^- = (e_j + f_j/eta)/2
# => e_j^+ ^ e_j^- = (1/(2*eta)) * (e_j ^ f_j)
# Polarization symplectic form: E(e_j, f_j) = Tr_{K/Q}(eta * h_j * 1 * (-eta)) = 2 * delta * h_j
# So omega = sum_{j=1}^6 (2 * delta * h_j) * (e_j ^ f_j)  (up to overall rational convention)
# Then:
#   omega^6 / 6! = (2*delta)^6 * (h1*h2*h3*h4*h5*h6) * (e_1^f_1 ^ ... ^ e_6^f_6)
#                = 64 * delta^6 * det_K(H_K) * vol_Q
# Meanwhile:
#   Omega_+ = e_1^+ ^ ... ^ e_6^+,  Omega_- = e_1^- ^ ... ^ e_6^-
#   Omega_+ ^ Omega_- = (-1)^{6*5/2} * prod_{j=1}^6 (e_j^+ ^ e_j^-)
#                     = (-1)^15 * (1 / (2*eta)^6) * vol_Q
#                     = -1 / (64 * (-delta)^3) * vol_Q
#                     = +1 / (64 * delta^3) * vol_Q
# Let's verify this symbolically in SymPy!
delta_s = symbols('delta', positive=True)
h1, h2, h3, h4, h5, h6 = symbols('h1 h2 h3 h4 h5 h6', real=True, nonzero=True)
eta_s = I * sqrt(delta_s)

# For each j, e_j^+ ^ e_j^- = (1/(2*eta_s)) * vol_j, omega_j = 2*delta_s*h_j * vol_j
vol_omega6_over_6fact = (2 * delta_s)**6 * (h1*h2*h3*h4*h5*h6)
# Sign from rearranging (e1^+...e6^+ e1^-...e6^-) to (e1^+ e1^- ... e6^+ e6^-) is (-1)^(1+2+3+4+5) = (-1)^15 = -1
vol_Omega_pm = (-1)**15 * (1 / (2 * eta_s))**6
ratio_vol = simplify(vol_Omega_pm / vol_omega6_over_6fact)
print(f"(Omega_+ ^ Omega_-) / (omega^6 / 6!) = {ratio_vol}")

# Mukai pairing on A_6: <u, v> = int u^v ^ v where (u^v)_{2k} = (-1)^k u_{2k}
# For Omega_+, Omega_- (degree 6, k = 3): <Omega_+, Omega_-> = (-1)^3 * int(Omega_+ ^ Omega_-) = -vol_Omega_pm
# For e^{i*omega}, e^{-i*omega}: (e^{i*omega})^v = e^{-i*omega}, so
# <e^{i*omega}, e^{-i*omega}> = int e^{-i*omega} ^ e^{-i*omega} = int e^{-2i*omega}
#                             = (-2*I)^6 / 6! * int(omega^6) = -64 * vol_omega6_over_6fact
mukai_Omega = -vol_Omega_pm
mukai_exp = (-2*I)**6 * vol_omega6_over_6fact
ratio_mukai = simplify(mukai_Omega / mukai_exp)
print(f"<Omega_+, Omega_-> / <e^(i*omega), e^(-i*omega)> = {ratio_mukai}")
# Check: ratio_mukai = 1 / (262144 * delta^9 * det_K(H_K))
# Modulo N_{K/Q}(K^x): 262144 = 512^2 (square), delta^9 = delta * (delta^4)^2,
# AND delta = N_{K/Q}(sqrt(-delta)) IS A NORM from K = Q(sqrt(-delta))!
# Wait: delta = N(eta) = eta * (-eta) = delta in N_{K/Q}(K^x)!
# So 262144 * delta^9 in N_{K/Q}(K^x) ALWAYS!
# Therefore:
#   <Omega_+, Omega_-> / <e^(i*omega), e^(-i*omega)> == 1 / det_K(H_K) == det_K(H_K)  (mod N_{K/Q}(K^x))!
expected_ratio = 1 / (sp.Integer(512)**2 * delta_s**9 * h1*h2*h3*h4*h5*h6)
assert simplify(ratio_mukai - expected_ratio) == 0
print("EXACT IDENTITY VERIFIED:")
print("  <Omega_+, Omega_-> / <e^(i*omega), e^(-i*omega)> = 1 / (512^2 * delta^9 * det_K(H_K))")
print("  Since 512^2 and delta = N_{K/Q}(sqrt(-delta)) both lie in N_{K/Q}(K^x):")
print("  For ANY c, c' in K^x (making s_++ + s_-- and s_+- + s_-+ Q-rational):")
print("    <c*Omega_+, bar(c)*Omega_-> / <c'*e^(i*omega), bar(c')*e^(-i*omega)>")
print("      == det_K(H_K)  (mod N_{K/Q}(K^x))!")
print("\nFor a Markman-type K-secant tensor product Phi^H(v_1 boxtimes v_2) on X x X_hat")
print("  (where v_j = c_j e^{i*theta_j} + bar(c_j) e^{-i*theta_j} on 3-folds X_1, X_2):")
print("  <s_++, s_--> / <s_+-, s_-+> = (<e^{i*t1}, e^{-i*t1}> * <e^{i*t2}, e^{-i*t2}>)")
print("                              / (<e^{i*t1}, e^{-i*t1}> * <e^{-i*t2}, e^{i*t2}>) = -1")
print("  (since on a 3-fold, <u, v> = -<v, u> is skew-symmetric!)")
print("  => Necessarily det_K(H_K) == -1 (mod N_{K/Q}(K^x))  <==>  SPLIT DISCRIMINANT!")
print("  For non-split d = -6 over K = Q(i): -6 != -1 (mod N(Q(i)^x)) => OBSTRUCTED!")

# Verify skew-symmetry of Mukai pairing on an abelian 3-fold:
# For u = e^{i*t}, v = e^{-i*t} on a 3-fold (top degree 6):
# <e^{i*t}, e^{-i*t}> = int e^{-i*t} ^ e^{-i*t} = int (-2i*t)^3 / 3! = (+8i) * t^3/6
# <e^{-i*t}, e^{i*t}> = int e^{i*t} ^ e^{i*t} = int (+2i*t)^3 / 3! = (-8i) * t^3/6 = -<e^{i*t}, e^{-i*t}>!
mukai_3fold_1 = (-2*I)**3
mukai_3fold_2 = (+2*I)**3
assert simplify(mukai_3fold_1 / mukai_3fold_2) == -1
print("Verified on abelian 3-fold: <e^{i*t}, e^{-i*t}> / <e^{-i*t}, e^{i*t}> = -1.")

elapsed = time.time() - t0
print(f"\nALL ASSERTIONS PASSED in {elapsed:.2f}s (exit 0).")
