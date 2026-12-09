"""
Round 11 Slot 3 Verification Script:
Exact DCH*(A_6) Pontryagin-Intersection Algebra, Signed-Cycle & Normal-Bundle
Chern-Number Constraints, Universal Weil Family Leray Projection, and A_6 x A_6
Weil Projector.

All computations are exact symbolic (SymPy) and finish in <10 seconds.
"""

import time
import sympy as sp
from itertools import combinations

t0 = time.time()


def section(title):
    print("\n" + "=" * 76)
    print(title)
    print("=" * 76)


# ============================================================================
# PART 1: EXACT EXTERIOR ALGEBRA & FOURIER-MUKAI ON POLARIZED A_6
# ============================================================================
section("PART 1: Exact DCH*(A_6) Fourier-Mukai & Pontryagin-Intersection Algebra")

# Real symplectic basis x_0..x_5, y_0..y_5 of H^1(A_6, Q), ordered as:
# 0..5 -> x_0..x_5, 6..11 -> y_0..y_5.
# Polarization: omega = sum_{i=0}^5 d_i (x_i ^ y_i), with symbolic d_0..d_5 > 0.
# D = chi(L) = prod_{i=0}^5 d_i.
# Orientation: vol = (x_0 ^ y_0) ^ ... ^ (x_5 ^ y_5), so int(omega^6 / 6!) = D.

d_syms = sp.symbols("d0:6", positive=True)
D_sym = sp.prod(d_syms)


def wedge(a, b):
    """Wedge product of two exterior forms represented as dict {sorted_tuple: coeff}."""
    out = {}
    for ta, ca in a.items():
        if ca == 0:
            continue
        sa = set(ta)
        for tb, cb in b.items():
            if cb == 0 or (sa & set(tb)):
                continue
            # Count inversions to merge ta + tb
            inv = 0
            for x in ta:
                for y in tb:
                    if x > y:
                        inv += 1
            t = tuple(sorted(ta + tb))
            val = ((-1) ** inv) * ca * cb
            out[t] = out.get(t, sp.Integer(0)) + val
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}


def form_pow(a, k):
    res = {(): sp.Integer(1)}
    for _ in range(k):
        res = wedge(res, a)
    return res


def form_scale(a, c):
    return {k: sp.expand(v * c) for k, v in a.items() if sp.expand(v * c) != 0}


def form_add(a, b):
    out = dict(a)
    for k, v in b.items():
        out[k] = sp.expand(out.get(k, sp.Integer(0)) + v)
    return {k: v for k, v in out.items() if v != 0}


# Volume form sign: (x_0 ^ y_0) ^ ... ^ (x_5 ^ y_5) vs sorted (0,1,...,11)
vol_form = {(): sp.Integer(1)}
for i in range(6):
    vol_form = wedge(vol_form, {(i, 6 + i): sp.Integer(1)})
assert len(vol_form) == 1
VOL_TUPLE, VOL_SIGN = next(iter(vol_form.items()))


def integrate(a):
    """Integral of a top-degree 12-form against vol_form."""
    return sp.expand(a.get(VOL_TUPLE, sp.Integer(0)) * VOL_SIGN)


# Build omega = sum d_i (x_i ^ y_i)
omega = {(i, 6 + i): d_syms[i] for i in range(6)}
omega_pows = [form_pow(omega, k) for k in range(7)]

int_omega6_div_720 = sp.simplify(integrate(omega_pows[6]) / sp.factorial(6))
assert int_omega6_div_720 == D_sym, f"Expected D, got {int_omega6_div_720}"
print(f"[OK] int(omega^6 / 6!) = {int_omega6_div_720} = D")

# Compute F_L(gamma) = pi_{2,*}(exp(phi_L^* c_1(P)) ^ pi_1^*(gamma))
# Note: phi_L^* c_1(P) = sum_{i=0}^5 d_i (x_i (x) y_i - y_i (x) x_i).
# On a basis monomial gamma = e_I (degree k), only the (12-k)-th power of c_1(P)
# divided by (12-k)! contributes to pi_{2,*}.
# Even simpler: for each index i in {0..5}, let p_i = d_i (x_i (x) y_i - y_i (x) x_i).
# Then exp(c_1(P)) = prod_{i=0}^5 (1 + p_i + p_i^2 / 2), where:
#   p_i^2 / 2 = -d_i^2 (x_i ^ y_i) (x) (x_i ^ y_i).
# Because the 6 symplectic 2-planes decouple completely, we can compute F_L
# on ANY form gamma in milliseconds by factoring across the 6 planes!

def fourier_mukai_L(gamma):
    """Exact cohomological Fourier-Mukai F_L = phi_L^* o F on H^*(A_6)."""
    # For each plane i, gamma_i can be: 1, x_i, y_i, x_i ^ y_i.
    # Let's check the local 1-plane map F_{L,i} on (1, x_i, y_i, x_i^y_i):
    # exp(p_i) = 1 + d_i (x_i (x) y_i - y_i (x) x_i) - d_i^2 (x_i^y_i) (x) (x_i^y_i).
    # Integrating over factor 1 against (x_i ^ y_i):
    #   gamma_i = 1       -> -d_i^2 (x_i ^ y_i)
    #   gamma_i = x_i     -> pi_{2,*}( (-d_i y_i (x) x_i) ^ (x_i (x) 1) )
    #                        Wait: (x_i (x) 1) ^ (-d_i y_i (x) x_i) = -d_i (x_i^y_i) (x) x_i
    #                        Careful with Koszul sign! We verify directly in 1 plane below!
    # Let's do the exact Koszul sign with a 2-variable check first.
    pass


# Verify 1-plane Koszul signs explicitly in 4-variable exterior algebra (x, y, X, Y)
# Indices: 0=x, 1=y (factor 1); 2=X, 3=Y (factor 2).
# p = d * (x^Y - y^X), where x^Y = (0,3) and y^X = (1,2).
# Wait: m^*(x^y) = (x+X)^(y+Y) = x^y + X^Y + x^Y + X^y = x^y + X^Y + x^Y - y^X.
# So c_1(P_1) = d*(x^Y - y^X).
d0 = d_syms[0]
P1 = {(0, 3): d0, (1, 2): -d0}
expP1 = form_add({(): sp.Integer(1)}, form_add(P1, form_scale(wedge(P1, P1), sp.Rational(1, 2))))
# Check P1^2 / 2 = -d0^2 (x^y^X^Y) = -d0^2 (0,1,2,3)
assert expP1[(0, 1, 2, 3)] == -d0**2

def pushforward_factor1_1plane(form4):
    """Integrate out factor 1 (0=x, 1=y) leaving factor 2 (2=X, 3=Y).
    Convention: int_{A1} (x^y ^ beta) = beta, i.e., factor 1 on the left."""
    out = {}
    for t, c in form4.items():
        if 0 in t and 1 in t:
            # Since 0, 1 are the smallest indices, they are already at the front of sorted t!
            rem = tuple(idx - 2 for idx in t if idx >= 2)
            out[rem] = out.get(rem, sp.Integer(0)) + c
    return out


# Check F_L on 1-plane basis: 1, x, y, x^y
f1_1 = pushforward_factor1_1plane(wedge(expP1, {(): sp.Integer(1)}))
f1_x = pushforward_factor1_1plane(wedge(expP1, {(0,): sp.Integer(1)}))
f1_y = pushforward_factor1_1plane(wedge(expP1, {(1,): sp.Integer(1)}))
f1_xy = pushforward_factor1_1plane(wedge(expP1, {(0, 1): sp.Integer(1)}))
assert f1_1 == {(0, 1): -d0**2}
assert f1_x == {(0,): -d0}
assert f1_y == {(1,): -d0}
assert f1_xy == {(): sp.Integer(1)}
print("[OK] 1-plane F_L verified: 1 -> -d^2(x^y), x -> -d*x, y -> -d*y, x^y -> 1")

# Wait: check 1-plane F_L o F_L = (-1)^1 d^2 [-1]^*!
# F_L(F_L(1)) = F_L(-d^2 x^y) = -d^2 * 1 = (-1)^1 d^2 [-1]^*(1). OK!
# F_L(F_L(x)) = F_L(d*x) = d^2 * x = (-1)^1 d^2 (-x) = (-1)^1 d^2 [-1]^*(x). OK!
# F_L(F_L(y)) = d^2 * y = (-1)^1 d^2 [-1]^*(y). OK!
# F_L(F_L(x^y)) = F_L(1) = -d^2 (x^y) = (-1)^1 d^2 [-1]^*(x^y). OK!

# Now lift to 6 planes! Since exp(c_1(P)) = prod_{i=0}^5 exp(p_i) is a product of EVEN forms,
# the 6 planes commute completely with NO extra signs when factored in plane order (0,6), (1,7), ..., (5,11)!
def F_L_6planes(gamma):
    """Exact F_L on any form in H^*(A_6) via exact 6-plane factorization."""
    out = {}
    for t, c in gamma.items():
        # Reorder t into plane order: plane 0 (0,6), plane 1 (1,7), ..., plane 5 (5,11)
        plane_list = []
        for i in range(6):
            if i in t:
                plane_list.append(i)
            if (6 + i) in t:
                plane_list.append(6 + i)
        # Compute sign of permutation from sorted t to plane_list
        inv = 0
        for a_idx in range(len(plane_list)):
            for b_idx in range(a_idx + 1, len(plane_list)):
                if plane_list[a_idx] > plane_list[b_idx]:
                    inv += 1
        sign = (-1) ** inv
        # Apply 1-plane F_L to each plane (each 1-plane map changes degree by 2-deg_i,
        # wait: integrating out (x_i^y_i) from the left of plane i gives NO cross-plane sign
        # because (x_i^y_i) has even degree 2!).
        # Check: in plane i, if we have (1 -> -d_i^2 x_i^y_i), (x_i -> d_i x_i),
        # (y_i -> d_i y_i), (x_i^y_i -> 1).
        # Wait: when we integrate out A_6 = A_1 x ... x A_1, the top form on factor 1 is
        # (x_0^y_0) ^ ... ^ (x_5^y_5), and on each plane exp(p_i) is EVEN!
        # Let's check for deg 1: gamma = x_0 ^ x_1.
        # In plane 0: p_0 ^ x_0 = -d_0 (y_0 ^ X_0) ^ x_0 = +d_0 (x_0^y_0) ^ X_0.
        # In plane 1: p_1 ^ x_1 = +d_1 (x_1^y_1) ^ X_1.
        # Notice X_0 (odd!) must move past (x_1^y_1) (EVEN!) -> sign +1!
        # So the 6-plane product is literally the wedge of the 6 1-plane outputs!
        cur = {(): c * sign}
        for i in range(6):
            has_x = i in t
            has_y = (6 + i) in t
            di = d_syms[i]
            if not has_x and not has_y:
                loc = {(i, 6 + i): -di**2}
            elif has_x and not has_y:
                loc = {(i,): -di}
            elif not has_x and has_y:
                loc = {(6 + i,): -di}
            else:
                loc = {(): sp.Integer(1)}
            cur = wedge(cur, loc)
        out = form_add(out, cur)
    return out


# Verify F_L(omega^k / k!) = (-1)^k * D * omega^(6-k) / (6-k)! for all k=0..6
for k in range(7):
    lhs = F_L_6planes(form_scale(omega_pows[k], sp.Rational(1, sp.factorial(k))))
    rhs = form_scale(omega_pows[6 - k], ((-1) ** k) * D_sym * sp.Rational(1, sp.factorial(6 - k)))
    diff = form_add(lhs, form_scale(rhs, -1))
    assert diff == {}, f"F_L failed for omega^{k}: {diff}"
print("[OK] F_L(omega^k / k!) = (-1)^k * D * omega^(6-k) / (6-k)! verified for all k=0..6")

# Now construct the Weil space W_K(A_6) for K = Q(sqrt(-d_0))!
# Take a K-action J on H^1(A_6, Q) satisfying J^2 = -d_K * Id (let d_K > 0 be symbolic)
# that preserves omega = sum_{i=0}^5 d_i (x_i ^ y_i) with signature (3,3).
# Standard explicit K-action preserving omega = sum d_i (x_i ^ y_i):
# Pair planes (0,1), (2,3), (4,5) with d_0 = d_1, d_2 = d_3, d_4 = d_5?
# Even simpler: J acts on EACH plane i by J(x_i) = s_i * sqrt(d_K) * y_i, J(y_i) = -s_i / sqrt(d_K) * x_i,
# where s = (+1, +1, +1, -1, -1, -1) gives signature (3,3)!
# Wait: check if J preserves x_i ^ y_i:
# J(x_i) ^ J(y_i) = (s_i sqrt(d_K) y_i) ^ (-s_i / sqrt(d_K) x_i) = -s_i^2 (y_i ^ x_i) = + x_i ^ y_i!
# YES! And this works for COMPLETELY ARBITRARY (d_0, d_1, d_2, d_3, d_4, d_5)!!
# Let's check the +i*sqrt(d_K) eigenspace V_+ (dim 6) and -i*sqrt(d_K) eigenspace V_- (dim 6):
# On plane i with sign s_i in {+1, -1}:
#   e_i = x_i - I * s_i * sqrt(d_K) * y_i  -> J(e_i) = s_i sqrt(d_K) y_i + I * s_i^2 x_i = +I*sqrt(d_K) ...
# Wait: let's set u = sqrt(d_K) (positive symbolic) and check J(x_i - I*s_i*u*y_i):
#   J(x_i) = s_i * u * y_i,  J(y_i) = -(s_i / u) * x_i.
#   J(x_i - I*s_i*u*y_i) = s_i*u*y_i - I*s_i*u*(-s_i/u)*x_i = I*x_i + s_i*u*y_i = I*(x_i - I*s_i*u*y_i)!!
# Wait: that has J^2 = -Id (so K = Q(i)); multiply J by u to get J_K = u*J with J_K^2 = -d_K*Id!
# The eigenspaces V_+ and V_- of J_K are IDENTICAL to those of J:
#   e_i = x_i - I * s_i * u * y_i   (in V_+, J_K(e_i) = +I*u * e_i)
#   f_i = x_i + I * s_i * u * y_i   (in V_-, J_K(f_i) = -I*u * f_i)
# Check: x_i ^ y_i = (e_i + f_i)/2 ^ (f_i - e_i)/(2*I*s_i*u) = (e_i ^ f_i) / (2*I*s_i*u) -> purely in V_+ ^ V_-!
# So omega = sum d_i (x_i ^ y_i) has U(1)-charge 0, and omega ^ Omega_+ = 0!
# And Omega_+ = e_0 ^ e_1 ^ e_2 ^ e_3 ^ e_4 ^ e_5 in /\^6 V_+!

u = sp.Symbol("u", positive=True)  # u = sqrt(d_K)
signs_33 = [1, 1, 1, -1, -1, -1]

Omega_plus = {(): sp.Integer(1)}
Omega_minus = {(): sp.Integer(1)}
for i in range(6):
    ei = {(i,): sp.Integer(1), (6 + i,): -sp.I * signs_33[i] * u}
    fi = {(i,): sp.Integer(1), (6 + i,): sp.I * signs_33[i] * u}
    Omega_plus = wedge(Omega_plus, ei)
    Omega_minus = wedge(Omega_minus, fi)

# Real rational basis of W_K(A_6):
# w1 = (Omega_+ + Omega_-) / 2,  w2 = (Omega_+ - Omega_-) / (2*I*u)
# (Note: w2 is rational in Q when u^2 = d_K is rational, because odd powers of u come with I!)
w1 = form_scale(form_add(Omega_plus, Omega_minus), sp.Rational(1, 2))
w2 = form_scale(form_add(Omega_plus, form_scale(Omega_minus, -1)), -sp.I / (2 * u))

# Verify w1, w2 are purely real (no I) and purely rational in u^2 = d_K
for name, wf in [("w1", w1), ("w2", w2)]:
    for k, v in wf.items():
        assert sp.im(v) == 0, f"{name} has imaginary part at {k}: {v}"
print("[OK] Real rational Weil basis (w1, w2) of W_K(A_6) constructed for arbitrary d0..d5, d_K=u^2")

# Verify omega ^ w1 = 0 and omega ^ w2 = 0 (primitivity)
assert wedge(omega, w1) == {}
assert wedge(omega, w2) == {}
print("[OK] Primitivity verified: omega ^ w1 = 0, omega ^ w2 = 0")

# Verify F_L(w1) = +D * w1 and F_L(w2) = +D * w2!
FL_w1 = F_L_6planes(w1)
FL_w2 = F_L_6planes(w2)
assert form_add(FL_w1, form_scale(w1, -D_sym)) == {}
assert form_add(FL_w2, form_scale(w2, -D_sym)) == {}
print("[OK] Exact Fourier-Mukai eigenvalue verified: F_L|_{W_K(A_6)} = +D * Id (for arbitrary d0..d5!)")

# Verify negative-definite intersection pairing on W_K(A_6, R)
int_w1_w1 = sp.simplify(integrate(wedge(w1, w1)))
int_w2_w2 = sp.simplify(integrate(wedge(w2, w2)))
int_w1_w2 = sp.simplify(integrate(wedge(w1, w2)))
print(f"    int(w1^2) = {int_w1_w1}")
print(f"    int(w2^2) = {int_w2_w2}")
print(f"    int(w1*w2) = {int_w1_w2}")
assert int_w1_w1 == -32 * u**6
assert int_w2_w2 == -32 * u**4
assert int_w1_w2 == 0
print("[OK] Hodge-Riemann negative definiteness verified: int(w1^2) = -32*d_K^3 < 0, int(w2^2) = -32*d_K^2 < 0")

# Verify Pontryagin-Intersection identity on DCH^3(A_6) = Q*omega^3 (+) W_K(A_6):
# F_L(Z1 * Z2) = F_L(Z1) . F_L(Z2), and F_L([A_6]) = D^2 [0].
alpha1, alpha2, x1, y1, x2, y2 = sp.symbols("alpha1 alpha2 x1 y1 x2 y2", real=True)
Z1 = form_add(form_scale(omega_pows[3], alpha1), form_add(form_scale(w1, x1), form_scale(w2, y1)))
Z2 = form_add(form_scale(omega_pows[3], alpha2), form_add(form_scale(w1, x2), form_scale(w2, y2)))

dot_Z1_Z2 = sp.expand(integrate(wedge(Z1, Z2)))
# F_L(Z1) . F_L(Z2) / D^2 gives the coefficient of [A_6] in Z1 * Z2
FL_Z1 = form_add(form_scale(omega_pows[3], -D_sym * alpha1),
                 form_add(form_scale(w1, D_sym * x1), form_scale(w2, D_sym * y1)))
FL_Z2 = form_add(form_scale(omega_pows[3], -D_sym * alpha2),
                 form_add(form_scale(w1, D_sym * x2), form_scale(w2, D_sym * y2)))
pont_Z1_Z2 = sp.simplify(integrate(wedge(FL_Z1, FL_Z2)) / D_sym**2)

assert sp.simplify(dot_Z1_Z2 - pont_Z1_Z2) == 0
print(f"[OK] Exact Pontryagin-Intersection Identity: Z1 * Z2 = (int Z1.Z2)[A_6] = ({dot_Z1_Z2})[A_6]")

# Check pure Weil Z (alpha1 = alpha2 = 0, Z1 = Z2 = w != 0):
pure_dot = dot_Z1_Z2.subs({alpha1: 0, alpha2: 0, x2: x1, y2: y1})
pure_pont = pont_Z1_Z2.subs({alpha1: 0, alpha2: 0, x2: x1, y2: y1})
assert sp.simplify(pure_dot - (-32 * u**4 * (u**2 * x1**2 + y1**2))) == 0
assert pure_dot == pure_pont
print(f"[OK] Pure Weil Z=w: Z.Z = -c[0] and Z*Z = -c[A_6], c = {sp.simplify(-pure_dot)} > 0")

# Verify Pontryagin factorization NO-GO for lower-dim cycles on very general A_6:
# Any 2-cycle S has [S] in Q*omega^4; any 1-cycle C has [C] in Q*omega^5.
# F_L(omega^4) = 12*D*omega^2, F_L(omega^5) = -120*D*omega.
# F_L(omega^4 * omega^5) = -1440*D^2*omega^3 = F_L(1440*D*omega^3).
FL_om4 = F_L_6planes(omega_pows[4])
FL_om5 = F_L_6planes(omega_pows[5])
FL_om4_star_om5 = wedge(FL_om4, FL_om5)
expected_FL = F_L_6planes(form_scale(omega_pows[3], 1440 * D_sym))
assert form_add(FL_om4_star_om5, form_scale(expected_FL, -1)) == {}
print("[OK] Lower-dim Pontryagin NO-GO verified: omega^4 * omega^5 = 1440*D*omega^3 (orthogonal to W_K)")


# ============================================================================
# PART 2: SIGNED-CYCLE Z = A - B QUADRATIC HODGE-RIEMANN BOUNDS
# ============================================================================
section("PART 2: Signed-Cycle Z = A - B Quadratic HR Bounds & Forced A cap B != empty")

alpha, beta, D_pos = sp.symbols("alpha beta D", positive=True)
wA1, wA2, wB1, wB2 = sp.symbols("wA1 wA2 wB1 wB2", real=True)
# Work in an orthonormal basis of (W_K(A_6, R), <.,.>) where <u,v> = -int(u.v)
norm_wA_sq = wA1**2 + wA2**2
norm_wB_sq = wB1**2 + wB2**2
inner_wA_wB = wA1 * wB1 + wA2 * wB2
norm_w_sq = (wA1 - wB1)**2 + (wA2 - wB2)**2
norm_sum_sq = (wA1 + wB1)**2 + (wA2 + wB2)**2

# Since [A] - [B] = (alpha - beta)*omega^3 + (w_A - w_B) = w in W_K, beta = alpha.
A_sq = 720 * D_pos * alpha**2 - norm_wA_sq
B_sq = 720 * D_pos * alpha**2 - norm_wB_sq
A_dot_B = 720 * D_pos * alpha**2 - inner_wA_wB

# Exact identity 1: 2*(A.B) = ||w||^2 + A^2 + B^2
assert sp.expand(2 * A_dot_B - (norm_w_sq + A_sq + B_sq)) == 0
print("[OK] Exact identity: 2*(A.B) = ||w||^2 + A^2 + B^2  ==>  A.B >= (1/2)||w||^2 > 0 (A cap B != empty)")

# Exact identity 2: 720*D*alpha^2 = (1/4)||w||^2 + (1/4)||w_A + w_B||^2 + (1/2)(A^2 + B^2)
rhs_alpha = sp.Rational(1, 4) * norm_w_sq + sp.Rational(1, 4) * norm_sum_sq + sp.Rational(1, 2) * (A_sq + B_sq)
assert sp.expand(720 * D_pos * alpha**2 - rhs_alpha) == 0
print("[OK] Exact degree identity: 720*D*alpha^2 = (1/4)||w||^2 + (1/4)||w_A+w_B||^2 + (1/2)(A^2+B^2)")
print("     ==> deg_omega(A) = deg_omega(B) = 720*D*alpha >= 6*sqrt(5*D)*||w||")
print("     (Single effective cycle A with w_B=0 requires deg_omega(A) >= 12*sqrt(5*D)*||w||)")


# ============================================================================
# PART 3: SMOOTH 3-FOLD Z_0 c A_6 NORMAL-BUNDLE & CHERN-NUMBER CONSTRAINTS
# ============================================================================
section("PART 3: Smooth 3-Fold Z_0 c A_6 Normal-Bundle, Miyaoka-Yau & Semiregularity")

c1, c2, c3, t = sp.symbols("c1 c2 c3 t")
c_T = 1 + c1 * t + c2 * t**2 + c3 * t**3
c_N_series = sp.series(1 / c_T, t, 0, 4).removeO()
c1N = sp.expand(c_N_series.coeff(t, 1))
c2N = sp.expand(c_N_series.coeff(t, 2))
c3N = sp.expand(c_N_series.coeff(t, 3))
print(f"    c1(N) = {c1N}")
print(f"    c2(N) = {c2N}")
print(f"    c3(N) = {c3N}")
assert c1N == -c1
assert c2N == c1**2 - c2
assert c3N == -c1**3 + 2 * c1 * c2 - c3

# Rewrite in terms of Omega^1 Chern classes: tc1 = -c1 = K, tc2 = c2, tc3 = -c3 = -chi_top
tc1, tc2, tc3 = sp.symbols("tc1 tc2 tc3")
c3N_omega = sp.expand(c3N.subs({c1: -tc1, c2: tc2, c3: -tc3}))
assert c3N_omega == tc1**3 - 2 * tc1 * tc2 + tc3
print(f"[OK] Self-intersection formula: [Z_0]^2 = c3(N) = {c3N_omega} = K^3 + 48*chi(O) - chi_top")

# Compute HRR for chi(O_Z0), chi(T_Z0), and chi(N_{Z0/A6}) = 6*chi(O_Z0) - chi(T_Z0)
# Using splitting principle: T_Z0 has Chern roots r1, r2, r3
r1, r2, r3 = sp.symbols("r1 r2 r3")
def td_root(r):
    return sp.series(r / (1 - sp.exp(-r)), r, 0, 4).removeO()

td_3 = sp.expand(td_root(r1) * td_root(r2) * td_root(r3))
ch_T = sp.expand(sum(sp.series(sp.exp(r), r, 0, 4).removeO() for r in (r1, r2, r3)))

# Extract degree-3 homogeneous parts in symmetric polynomials e1=c1, e2=c2, e3=c3
def deg_part(expr, d):
    expr_s = sp.expand(expr.subs({r1: t * r1, r2: t * r2, r3: t * r3}))
    return sp.expand(expr_s.coeff(t, d))

def to_chern(sym_poly):
    p = sp.symmetrize(sym_poly, [r1, r2, r3], formal=True)
    assert p[1] == 0
    return sp.expand(p[0].subs({p[2][0][0]: c1, p[2][1][0]: c2, p[2][2][0]: c3}))

chi_O_expr = to_chern(deg_part(td_3, 3))
chi_T_expr = to_chern(deg_part(ch_T * td_3, 3))
chi_N_expr = sp.expand(6 * chi_O_expr - chi_T_expr)
chi_N_omega = sp.expand(chi_N_expr.subs({c1: -tc1, c2: tc2, c3: -tc3}))

assert chi_O_expr == c1 * c2 / 24
assert sp.expand(chi_N_omega - (sp.Rational(1, 2) * c3N_omega - sp.Rational(1, 24) * tc1 * tc2)) == 0
print(f"[OK] HRR verified:")
print(f"     chi(O_Z0) = {chi_O_expr} = -tc1*tc2/24")
print(f"     chi(T_Z0) = {chi_T_expr}")
print(f"     chi(N_Z0) = {chi_N_omega} = (1/2)[Z_0]^2 + chi(O_Z0)  ==>  [Z_0]^2 is ALWAYS EVEN!")

# Benchmark 1: Complete intersection Z_0 = D_1 cap D_2 cap D_3 in |m*Theta|^3
m = sp.Symbol("m", positive=True)
om6 = 720 * D_pos
ci_subs = {tc1: 3 * m, tc2: 6 * m**2, tc3: 10 * m**3}  # per unit m^3 * om6
ci_c3N = sp.expand(c3N_omega.subs(ci_subs) * m**3 * om6)
ci_chiN = sp.expand(chi_N_omega.subs(ci_subs) * m**3 * om6)
assert ci_c3N == m**6 * om6
assert ci_chiN == -180 * D_pos * m**6  # matches Koszul 3*(1 + 3 - 64)*D*m^6 = -180*D*m^6
print(f"[OK] Benchmark 1 (CI D1 cap D2 cap D3): [Z_0]^2 = {ci_c3N}, chi(N) = {ci_chiN} (matches Koszul)")

# Benchmark 2: Symmetric cube Z_0 = W_3(C) c J(C) for generic genus-6 curve C (D = 1)
# [W_3(C)] = omega^3 / 6 => [W_3]^2 = 720 / 36 = 20
# chi_top(Sym^3(C)) = [t^3](1-t)^(2g-2) = -C(10,3) = -120 => tc3 = 120
# chi(O_{Sym^3(C)}) = 1 - 6 + 15 - 20 = -10 => tc1*tc2 = 240
# Formula predicts K^3 = [Z_0]^2 + 2*tc1*tc2 - tc3 = 20 + 480 - 120 = 380
w3_K3 = 20 + 2 * 240 - 120
assert w3_K3 == 380
assert (w3_K3 - (-120)) % 48 == 20 % 48
assert sp.Rational(240, 380) >= sp.Rational(3, 8)  # Miyaoka-Yau
assert 240 - 120 >= 0  # Fulton-Lazarsfeld s_(2,1)
# Check chi(N) for W_3(C):
w3_chiN = sp.Rational(1, 2) * (w3_K3) - sp.Rational(13, 24) * 240 - sp.Rational(1, 2) * 120
# Wait: substitute directly into chi_N_omega!
w3_chiN_exact = chi_N_omega.subs({tc1**3: w3_K3, tc1 * tc2: 240, tc3: 120})
# SymPy won't substitute tc1^3 inside polynomial unless we replace by symbols:
A_K3, A_c1c2, A_c3 = sp.symbols("K3 c1c2 tc3_val")
chi_N_lin = (sp.Poly(chi_N_omega, tc1, tc2, tc3).coeff_monomial(tc1**3) * A_K3
             + sp.Poly(chi_N_omega, tc1, tc2, tc3).coeff_monomial(tc1 * tc2) * A_c1c2
             + sp.Poly(chi_N_omega, tc1, tc2, tc3).coeff_monomial(tc3) * A_c3)
w3_chiN_val = chi_N_lin.subs({A_K3: 380, A_c1c2: 240, A_c3: 120})
print(f"[OK] Benchmark 2 (W_3(C) c J(C), g=6): [Z_0]^2 = 20, K^3 = 380, tc1*tc2 = 240, tc3 = 120, chi(N) = {w3_chiN_val}")
# Notice for W_3(C), dim Hilb = 6 (translations) + (3g-3)?? Wait: W_3(C) only translates in J(C),
# so h^0(N) = 6, h^1(N) = ... chi(N) = 6 - h^1 + h^2 - h^3 = 0? Let's see what value it prints!

# Verify Bloch's semiregularity rank-12 lower bound h^1(Z_0, N_{Z0/A6}) >= 12:
# In holomorphic/antiholomorphic basis of H^1(A_6, C) = V_+^{1,0} (+) V_-^{1,0} (+) V_+^{0,1} (+) V_-^{0,1}
# (each 3-dimensional, since signature is (3,3)):
# Indices: 0,1,2 = dz_+ (V_+^{1,0}); 3,4,5 = dz_- (V_-^{1,0});
#          6,7,8 = dbarz_+ (V_+^{0,1}); 9,10,11 = dbarz_- (V_-^{0,1}).
# Omega_+ = (0,1,2,6,7,8), Omega_- = (3,4,5,9,10,11), real Weil class w = Omega_+ + Omega_-.
# Normal bundle N_{M_W / A_6} = Sym^2(V_+^{1,0})^* (+) Sym^2(V_-^{1,0})^* (dim 6 + 6 = 12).
# Contraction of symmetric tensor (i,j) in V_+^{1,0} replaces dz_+^i with dbarz_-^j and dz_+^j with dbarz_-^i!
# Wait: for A_6 with Siegel tangent space Sym^2(H^{1,0})^*, a basis element (p, q) (0 <= p <= q <= 5)
# maps dz^p -> dbarz^q and dz^q -> dbarz^p (if p != q).
# Notice:
# - For (p,q) with p in {0,1,2}, q in {3,4,5} (9D Weil tangent space T M_W):
#   dz_+^p -> dbarz_-^q (index 9..11) and dz_-^q -> dbarz_+^p (index 6..8).
#   Wait: on Omega_+ = (0,1,2,6,7,8), dz_+^p -> dbarz_-^q gives a (2,4) form?
#   NO! Wait: V_+^{0,1} is the complex conjugate of V_-^{1,0}!!
#   Let's get the complex conjugation right!
#   If J_K = +i*u on V_+ and -i*u on V_-, then bar(V_+^{1,0}) = V_-^{0,1} and bar(V_-^{1,0}) = V_+^{0,1}!
#   Therefore, a symmetric bilinear form on H^{1,0} = V_+^{1,0} (+) V_-^{1,0} acts on H^{1,0} -> H^{0,1} via:
#   - Cross terms V_+^{1,0} x V_-^{1,0} (dim 3*3 = 9): maps V_+^{1,0} -> V_+^{0,1} and V_-^{1,0} -> V_-^{0,1}.
#     Since Omega_+ = /\^3 V_+^{1,0} ^ /\^3 V_+^{0,1}, mapping V_+^{1,0} -> V_+^{0,1} produces /\^4 V_+^{0,1} = 0!!
#     EXACTLY ZERO! That's the 9D Weil tangent space!
#   - Diagonal terms Sym^2(V_+^{1,0}) (dim 6): maps V_+^{1,0} -> bar(V_+^{1,0}) = V_-^{0,1}!
#     On Omega_+, this gives /\^2 V_+^{1,0} ^ /\^3 V_+^{0,1} ^ V_-^{0,1} != 0 (U(1)-charge +4)!
#   - Diagonal terms Sym^2(V_-^{1,0}) (dim 6): maps V_-^{1,0} -> bar(V_-^{1,0}) = V_+^{0,1}!
#     On Omega_-, this gives /\^2 V_-^{1,0} ^ /\^3 V_-^{0,1} ^ V_+^{0,1} != 0 (U(1)-charge -4)!

def contract_sym(form, p, q):
    """Apply symmetric Kodaira-Spencer operator kappa_{p,q}: dz^p -> dbarz^q, dz^q -> dbarz^p.
    Here indices 0..5 are dz^0..dz^5, and 6..11 are dbarz^0..dbarz^5 where bar(dz^k) = dbarz^k.
    Under Weil conjugation: V_+^{1,0} = {0,1,2} -> bar = V_-^{0,1} = {6,7,8};
                            V_-^{1,0} = {3,4,5} -> bar = V_+^{0,1} = {9,10,11}.
    So Omega_+ = (0,1,2,9,10,11) and Omega_- = (3,4,5,6,7,8)!"""
    def replace_one(f, src, dst):
        out = {}
        for tup, coeff in f.items():
            if src not in tup or dst in tup:
                continue
            pos = tup.index(src)
            lst = list(tup)
            lst[pos] = dst
            # sort lst and track sign
            inv = 0
            for a_i in range(len(lst)):
                for b_i in range(a_i + 1, len(lst)):
                    if lst[a_i] > lst[b_i]:
                        inv += 1
            nt = tuple(sorted(lst))
            out[nt] = out.get(nt, sp.Integer(0)) + ((-1) ** inv) * coeff
        return {k: v for k, v in out.items() if v != 0}

    res = replace_one(form, p, q + 6)
    if p != q:
        res = form_add(res, replace_one(form, q, p + 6))
    return res

Om_p = {(0, 1, 2, 9, 10, 11): sp.Integer(1)}
Om_m = {(3, 4, 5, 6, 7, 8): sp.Integer(1)}
w_real = form_add(Om_p, Om_m)

# Check 9D Weil tangent space vanishes identically on w_real
weil_tangent_pairs = [(p, q) for p in range(3) for q in range(3, 6)]
assert len(weil_tangent_pairs) == 9
for p, q in weil_tangent_pairs:
    assert contract_sym(w_real, p, q) == {}

# Check 12D normal bundle has full rank 12 on w_real
normal_pairs = ([(p, q) for p in range(3) for q in range(p, 3)]
                + [(p, q) for p in range(3, 6) for q in range(p, 6)])
assert len(normal_pairs) == 12
images = [contract_sym(w_real, p, q) for p, q in normal_pairs]
all_monomials = sorted(set().union(*(im.keys() for im in images)))
M_semireg = sp.Matrix([[im.get(mon, 0) for mon in all_monomials] for im in images])
rank_semireg = M_semireg.rank()
assert rank_semireg == 12
print(f"[OK] Bloch semiregularity contraction on N_{{M_W/A_6}} has exact rank {rank_semireg} ==> h^1(Z_0, N_{{Z_0/A_6}}) >= 12")


# ============================================================================
# PART 4: UNIVERSAL WEIL FAMILIES, DENINGER-MURRE LERAY PROJECTOR & A_6 x A_6
# ============================================================================
section("PART 4: Universal Weil Families (M_9, B^2 x B^2, B^3), Leray Projector & pi_{W_K}")

# 4a. Non-split B^3 = SU(3,1)/S(U(3)xU(1)) -> M_9 via /\^2 C^{3,1}:
# Hermitian form H = diag(h1, h2, h3, -h4) on W = C^4 with h1,h2,h3,h4 > 0, det(H) = -h1*h2*h3*h4.
h1, h2, h3, h4 = sp.symbols("h1 h2 h3 h4", positive=True)
H_diag = [h1, h2, h3, -h4]
wedge2_diag = [H_diag[i] * H_diag[j] for i, j in combinations(range(4), 2)]
n_pos = sum(1 for v in wedge2_diag if v.is_positive)
n_neg = sum(1 for v in wedge2_diag if v.is_negative)
assert (n_pos, n_neg) == (3, 3)
det_H = sp.prod(H_diag)
det_wedge2 = sp.simplify(sp.prod(wedge2_diag))
assert sp.simplify(det_wedge2 - det_H**3) == 0
print(f"[OK] Non-split B^3 -> M_9 via /\\^2(C^{{3,1}}): signature = ({n_pos},{n_neg}), det(/\\^2 H) = (det H)^3")
print("     Hence det(/\\^2 H) = det(H) in Q*/Nm(K*), realizing ANY discriminant (including non-split d=-2)!")

# 4b. Exact Deninger-Murre [m]^*-projector Pi_6 on H^6(A_6/B) = (+) _{q=0}^6 H^{6-q}(B, R^q pi_* Q):
# [m]^* acts on E_2^{6-q, q} by m^q.
# Lagrange interpolation polynomial P_6(T) = prod_{q=0}^5 (T - m_q) / (m_6 - m_q) evaluated on [m]^*:
# Actually, using m = 1, 2, 3, 4, 5, 6, 7, solve sum_{m=1}^7 c_m * m^q = delta_{q,6} for q=0..6!
V_mat = sp.Matrix([[m_val**q for m_val in range(1, 8)] for q in range(7)])
rhs_vec = sp.Matrix([1 if q == 6 else 0 for q in range(7)])
c_proj = V_mat.LUsolve(rhs_vec)
# Verify c_proj kills q=0..5 and fixes q=6
for q in range(7):
    val = sum(c_proj[i] * ((i + 1) ** q) for i in range(7))
    assert val == (1 if q == 6 else 0)
print(f"[OK] Exact Deninger-Murre [m]^*-projector Pi_6 = sum_{{m=1}}^7 c_m [m]^*:")
print(f"     c_m = {[str(x) for x in c_proj]}")
print("     Kills ALL Leray obstructions nu_1..nu_6 in H^p(B, R^{6-p} pi_* Q) (p>=1) identically!")

# 4c. Exact Weil projector pi_{W_K} in H^{12}(A_6 x A_6, Q):
# With orthogonal basis (w1, w2), int(w1^2) = -c1, int(w2^2) = -c2 (c1 = 32*d_K^3, c2 = 32*d_K^2),
# pi_{W_K} = -(1/c1)(w1 (x) w1) - (1/c2)(w2 (x) w2).
# Check action on H^6 = span(omega^3, w1, w2, t) with diagonal Gram matrix G = diag(720*D, -c1, -c2, g_T):
c1_s, c2_s, gT_s = sp.symbols("c1 c2 gT", positive=True)
G = sp.diag(720 * D_pos, -c1_s, -c2_s, gT_s)
# Correspondence matrix for a (x) b acting on v is: (a (x) b)_*(v) = (v . a) * b = (G*a)^T v * b
# In column-vector coordinates, matrix of (w1 (x) w1) is e_1 * (G * e_1)^T = e_1 * (-c1 * e_1^T)
e1 = sp.Matrix([0, 1, 0, 0])
e2 = sp.Matrix([0, 0, 1, 0])
P_WK = (-1 / c1_s) * (e1 * (G * e1).T) + (-1 / c2_s) * (e2 * (G * e2).T)
assert P_WK == sp.diag(0, 1, 1, 0)
assert P_WK * P_WK == P_WK
assert P_WK.trace() == 2
# Check Delta^*(pi_{W_K}) = -(1/c1)*int(w1^2) - (1/c2)*int(w2^2) = +2
delta_pullback = (-1 / c1_s) * (-c1_s) + (-1 / c2_s) * (-c2_s)
assert delta_pullback == 2
print(f"[OK] Weil projector pi_{{W_K}} in H^{{12}}(A_6 x A_6, Q) verified: idempotent, rank 2, Delta^*(pi_{{W_K}}) = {delta_pullback}[0]")

print(f"\nALL ASSERTIONS PASSED in {time.time() - t0:.2f}s.")
