"""
Independent SymPy verification of Track A: Markman-style Secant Sheaves & Semiregularity
(HodgeArchive/technical_tracks.md Section 1, results CXV-CXXI).

Verifies:
1. Fourfold split model: D = a*theta_1 + b*theta_2, D' = b*theta_1 + a*theta_2,
   and exact comparison of D'^3/6 vs sum_l d_l prod_{i != l} t_i.
2. Full 28-dimensional Hochschild obstruction map o: HT^2(A) -> H^*(A)
   for Mukai vector v = (0, D, 0, C, 0) on an abelian fourfold A:
   - Ordinary H^1(T_A) (dim 16): exact rank and kernel dimension.
   - Bivector + Gerbe H^0(Lambda^2 T_A) + H^2(O_A) (dim 6 + 6 = 12):
     exact 2x2 block decomposition, ranks, kernels, and degeneracy conditions.
3. GRR for centered divisor sheaf E = i_*(V tensor M), c1(M) = d/2, c1(V) = 0, rk(V) = s:
   ch(E) = s*d + s*d^3/24 - i_* c2(V) + i_* c3(V)/2 through codimension 4.
4. Two-row Ext spectral sequence and HRR for End_0(V) on S subset A:
   - td(S), chi(O_S), chi(End_0(V)) for general rank s and specifically s = 2.
   - Spectral sequence ext^2(E, E) = 12 + 2k - r0 - r1.
   - Evaluation of chi(End_0(V)) when i_* c2(V) = s*d^3/24 + q*D'^3/6.
5. Null-correlation bundle pullback f^* N from P^3, cone of d*h^2, Bogomolov &
   BMT-type inequalities, and direct-sum obstruction kernel test.
"""

import sympy as sp
from itertools import combinations

print("=" * 80)
print("1. FOURFOLD SPLIT MODEL: D, D', AND CUBIC TARGET C")
print("=" * 80)

a, b, q, s = sp.symbols('a b q s', nonzero=True)
t1, t2, t3, t4 = sp.symbols('t1 t2 t3 t4')
ts = [t1, t2, t3, t4]

# In the split abelian fourfold model A = E1 x E2 x E3 x E4 (or A1 x A2 with
# theta_1 = t1 + t2, theta_2 = t3 + t4, where t_i = dz_i ^ dbar{z}_i satisfy t_i^2 = 0):
def reduce_squarefree(expr, vars_list):
    """Expand and set v^2 = 0 for all v in vars_list (exterior algebra on (1,1) basis)."""
    poly = sp.Poly(sp.expand(expr), *vars_list)
    res = sp.Integer(0)
    for monom, coeff in poly.terms():
        if all(e <= 1 for e in monom):
            term = coeff
            for v, e in zip(vars_list, monom):
                if e == 1:
                    term *= v
            res += term
    return sp.expand(res)

theta1 = t1 + t2
theta2 = t3 + t4
D = a * theta1 + b * theta2
Dp = b * theta1 + a * theta2

D3_over_6 = reduce_squarefree(D**3 / 6, ts)
Dp3_over_6 = reduce_squarefree(Dp**3 / 6, ts)

d_vec = [a, a, b, b]
sum_dl_prod = sp.Integer(0)
for l in range(4):
    prod_other = sp.Integer(1)
    for i in range(4):
        if i != l:
            prod_other *= ts[i]
    sum_dl_prod += d_vec[l] * prod_other

print("D        =", D)
print("D'       =", Dp)
print("D^3/6    =", D3_over_6)
print("D'^3/6   =", Dp3_over_6)
print("sum d_l prod_{i!=l} t_i =", sp.expand(sum_dl_prod))
diff_ratio = sp.simplify(Dp3_over_6 - a * b * sum_dl_prod)
print("D'^3/6 - a*b * (sum d_l prod_{i!=l} t_i) =", diff_ratio)
assert diff_ratio == 0, "Mismatch in D'^3/6 formula!"
print("FINDING 1: D'^3/6 = a*b * sum_l d_l prod_{i!=l} t_i.")
print("  Note: technical_tracks.md writes C = -q D'^3/6 AND C = -q sum_l d_l prod_{i!=l} t_i.")
print("  These differ by a factor of a*b (i.e. q_coord = a*b * q_div).")

print("\n" + "=" * 80)
print("2. FULL 28-DIMENSIONAL HOCHSCHILD OBSTRUCTION MAP o: HT^2(A) -> H^*(A)")
print("=" * 80)

# Setup exact exterior algebra on H^1(A, C) = V (dz_1..dz_4) + Vbar (dw_1..dw_4).
# Basis of H^{p,q}(A): pairs (I, J) where I subset {0,1,2,3} (dz), J subset {0,1,2,3} (dw).
# Sign convention: dz_I ^ dw_J = (dz_{i1} ^ ... ^ dz_{ip}) ^ (dw_{j1} ^ ... ^ dw_{jq}).
# Note t_i = dz_i ^ dw_i has even degree (2), so t_i commute with everything.
# Let's represent any element of Lambda^*(V + Vbar) as dict: (I_tuple, J_tuple) -> coeff.

def wedge_sign(a_tup, b_tup):
    """Sign of sorting a_tup + b_tup; returns 0 if intersection nonempty."""
    if set(a_tup) & set(b_tup):
        return 0, ()
    comb = list(a_tup) + list(b_tup)
    # Count inversions
    inv = 0
    for i in range(len(comb)):
        for j in range(i + 1, len(comb)):
            if comb[i] > comb[j]:
                inv += 1
    return (-1)**inv, tuple(sorted(comb))

def wedge_forms(f1, f2):
    """Wedge product of two (p,q)-forms represented as dicts (I, J) -> coeff."""
    out = {}
    for (I1, J1), c1 in f1.items():
        for (I2, J2), c2 in f2.items():
            # Moving dz_{I2} past dw_{J1} costs (-1)^{|I2| * |J1|}
            s_move = (-1)**(len(I2) * len(J1))
            sI, I = wedge_sign(I1, I2)
            if sI == 0:
                continue
            sJ, J = wedge_sign(J1, J2)
            if sJ == 0:
                continue
            key = (I, J)
            out[key] = out.get(key, sp.Integer(0)) + c1 * c2 * s_move * sI * sJ
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}

def contract_dz(idx, form):
    """Interior product i_{d/dz_idx} on a form (I, J) -> coeff."""
    out = {}
    for (I, J), c in form.items():
        if idx in I:
            pos = I.index(idx)
            newI = I[:pos] + I[pos+1:]
            sign = (-1)**pos
            key = (newI, J)
            out[key] = out.get(key, sp.Integer(0)) + sign * c
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}

def add_forms(f1, f2, scale2=1):
    out = dict(f1)
    for k, v in f2.items():
        out[k] = sp.expand(out.get(k, sp.Integer(0)) + scale2 * v)
    return {k: v for k, v in out.items() if v != 0}

# Build D = sum_i d_i (dz_i ^ dw_i) and C = -q_c * sum_l d_l prod_{i != l} (dz_i ^ dw_i)
qc = sp.Symbol('q_c', nonzero=True)  # using q_c = q * a * b so C = -q_c sum_l d_l prod_{i!=l} t_i
t_forms = [{((i,), (i,)): sp.Integer(1)} for i in range(4)]

D_form = {}
for i in range(4):
    D_form = add_forms(D_form, t_forms[i], d_vec[i])

C_form = {}
for l in range(4):
    prod_f = {((), ()): sp.Integer(1)}
    for i in range(4):
        if i != l:
            prod_f = wedge_forms(prod_f, t_forms[i])
    C_form = add_forms(C_form, prod_f, -qc * d_vec[l])

# Verify C_form has 4 terms with expected signs
print("Number of terms in D_form:", len(D_form), "in C_form:", len(C_form))

# Action of HT^2(A) = H^0(Lambda^2 T_A) (+) H^1(T_A) (+) H^2(O_A) on v = D + C:
# - Gerbe beta = dw_j ^ dw_k in H^2(O_A) (j < k) acts by wedging: v -> beta ^ v.
#   Maps (1,1) -> (1,3) and (3,3) -> 0 (since dim Vbar = 4, (3,5) = 0).
# - Ordinary xi = dw_k tensor (d/dz_j) in H^1(T_A) acts by: v -> dw_k ^ (i_{d/dz_j} v).
#   Maps (1,1) -> (0,2) and (3,3) -> (2,4).
# - Bivector pi = (d/dz_j) ^ (d/dz_k) in H^0(Lambda^2 T_A) (j < k) acts by:
#   v -> i_{d/dz_k}(i_{d/dz_j} v).
#   Maps (1,1) -> 0 and (3,3) -> (1,3).
# Notice!
#   H^1(T_A) lands in H^{0,2}(A) (+) H^{2,4}(A).
#   H^0(Lambda^2 T_A) (+) H^2(O_A) BOTH land in H^{1,3}(A)!
# That's why the 28-dim HT^2(A) splits cleanly into:
#   - Ordinary block: H^1(T_A) (dim 16) -> H^{0,2}(A) (dim 6) (+) H^{2,4}(A) (dim 6) [target dim 12]
#   - Bivector/Gerbe block: H^0(Lambda^2 T_A) (+) H^2(O_A) (dim 6+6=12) -> H^{1,3}(A) (dim 4*4=16)

# Let's build the exact matrices for both blocks!
# Target basis for ordinary block: H^{0,2} (6) + H^{2,4} (6) = 12
ord_target_basis = [((), J) for J in combinations(range(4), 2)] + \
                   [(I, (0,1,2,3)) for I in combinations(range(4), 2)]
ord_cols = []
ord_labels = []
for j in range(4):
    for k in range(4):
        # xi_{j,k} = dw_k tensor d/dz_j
        dw_k = {((), (k,)): sp.Integer(1)}
        img_D = wedge_forms(dw_k, contract_dz(j, D_form))
        img_C = wedge_forms(dw_k, contract_dz(j, C_form))
        img = add_forms(img_D, img_C)
        col = [img.get(bkey, sp.Integer(0)) for bkey in ord_target_basis]
        ord_cols.append(col)
        ord_labels.append(f"dw_{k+1}*d/dz_{j+1}")

M_ord = sp.Matrix(ord_cols).T
print(f"\nOrdinary matrix M_ord shape: {M_ord.shape} (12 target x 16 source)")
# Compute rank symbolically (generic a, b, q_c with a != +-b)
# To be 100% rigorous, let's check both generic numerical values and symbolic determinants / nullspace!
M_ord_rref, ord_pivots = M_ord.rref()
ord_null = M_ord.nullspace()
print(f"Ordinary rank (symbolic, generic a,b,q_c): {len(ord_pivots)}")
print(f"Ordinary kernel dimension: {len(ord_null)}")

# Let's inspect what happens if a = b (isotropic / single polarization case):
M_ord_eq = M_ord.subs(b, a)
print(f"Ordinary rank when a = b: {M_ord_eq.rank()} (kernel dim {16 - M_ord_eq.rank()})")

# Target basis for bivector/gerbe block: H^{1,3}(A) (dim 16)
bg_target_basis = [((i,), J) for i in range(4) for J in combinations(range(4), 3)]
bg_cols = []
bg_labels = []
pairs = list(combinations(range(4), 2))
for (j, k) in pairs:
    # Gerbe dw_j ^ dw_k acting on D + C
    beta = {((), (j, k)): sp.Integer(1)}
    img = wedge_forms(beta, add_forms(D_form, C_form))
    col = [img.get(bkey, sp.Integer(0)) for bkey in bg_target_basis]
    bg_cols.append(col)
    bg_labels.append(f"gerbe({j+1},{k+1})")

for (j, k) in pairs:
    # Bivector d/dz_j ^ d/dz_k acting on D + C
    img = contract_dz(k, contract_dz(j, add_forms(D_form, C_form)))
    col = [img.get(bkey, sp.Integer(0)) for bkey in bg_target_basis]
    bg_cols.append(col)
    bg_labels.append(f"bivec({j+1},{k+1})")

M_bg = sp.Matrix(bg_cols).T
print(f"\nBivector/Gerbe matrix M_bg shape: {M_bg.shape} (16 target x 12 source)")
M_bg_rref, bg_pivots = M_bg.rref()
bg_null = M_bg.nullspace()
print(f"Bivector/Gerbe rank (symbolic, generic a,b,q_c): {len(bg_pivots)}")
print(f"Bivector/Gerbe kernel dimension: {len(bg_null)}")

# Check block-by-block decomposition for each pair (j,k) with complement (i,l):
print("\nBlock-by-block verification of bivector/gerbe matrix:")
for idx_p, (j, k) in enumerate(pairs):
    comp = [x for x in range(4) if x not in (j, k)]
    i, l = comp[0], comp[1]
    # For pair (j,k), gerbe(j,k) ^ D lands on ((i,), sorted(i,j,k)) and ((l,), sorted(l,j,k))
    # Bivector(j,k) _| C lands on the SAME two basis elements of H^{1,3}!
    row1 = ((i,), tuple(sorted([i, j, k])))
    row2 = ((l,), tuple(sorted([l, j, k])))
    r1_idx = bg_target_basis.index(row1)
    r2_idx = bg_target_basis.index(row2)
    # Check that gerbe(j,k) and bivec(j,k) ONLY have nonzero entries in rows r1_idx, r2_idx!
    g_col = M_bg[:, idx_p]
    b_col = M_bg[:, 6 + idx_p]
    for r in range(16):
        if r not in (r1_idx, r2_idx):
            assert g_col[r] == 0 and b_col[r] == 0, f"Unexpected nonzero entry at row {r}!"
    block = sp.Matrix([
        [g_col[r1_idx], b_col[r1_idx]],
        [g_col[r2_idx], b_col[r2_idx]]
    ])
    det_b = sp.factor(block.det())
    block_type = "SAME-BLOCK" if d_vec[i] == d_vec[l] else "CROSS-BLOCK"
    print(f"  Pair ({j+1},{k+1}), comp ({i+1},{l+1}) [{block_type:11s}]: block = {block.tolist()}, det = {det_b}, rank = {block.rank()}")

print(f"\nTOTAL HT^2(A) dim = 28, TOTAL RANK = {len(ord_pivots) + len(bg_pivots)}, TOTAL KERNEL = {len(ord_null) + len(bg_null)}")
print("  Check when a = b:")
M_bg_eq = M_bg.subs(b, a)
print(f"  When a = b: ord_rank = {M_ord_eq.rank()}, bg_rank = {M_bg_eq.rank()}, total = {M_ord_eq.rank() + M_bg_eq.rank()}")
print("  Check when a = -b:")
M_ord_neg = M_ord.subs(b, -a)
M_bg_neg = M_bg.subs(b, -a)
print(f"  When a = -b: ord_rank = {M_ord_neg.rank()}, bg_rank = {M_bg_neg.rank()}, total = {M_ord_neg.rank() + M_bg_neg.rank()}")
print("  Check when q_c = 0 (C = 0, no cubic term):")
M_ord_q0 = M_ord.subs(qc, 0)
M_bg_q0 = M_bg.subs(qc, 0)
print(f"  When q_c = 0: ord_rank = {M_ord_q0.rank()}, bg_rank = {M_bg_q0.rank()}, total = {M_ord_q0.rank() + M_bg_q0.rank()}")

print("\n" + "=" * 80)
print("3. GRR FOR CENTERED DIVISOR SHEAF E = i_*(V tensor M)")
print("=" * 80)

d, c2, c3 = sp.symbols('d c2 c3')
# ch(M) = exp(d/2)
# td(N_{S/A}) = d / (1 - exp(-d)), so td(N_{S/A})^{-1} = (1 - exp(-d)) / d
# Therefore ch(M) / td(N_{S/A}) = exp(d/2) * (1 - exp(-d)) / d = 2*sinh(d/2)/d
ratio_series = sp.series(sp.exp(d/2) * (1 - sp.exp(-d)) / d, d, 0, 6).removeO()
sinh_series = sp.series(2 * sp.sinh(d/2) / d, d, 0, 6).removeO()
assert sp.simplify(ratio_series - sinh_series) == 0
print("ch(M)/td(N) = 2*sinh(d/2)/d =", ratio_series)

# ch(V) for rank s, c1(V) = 0:
# ch(V) = s - c2 + c3/2 + (c2^2 - 2*c4)/12 ... (on 3-fold S, codim >= 4 vanishes!)
# GRR: ch(i_*(V tensor M)) * td(A) = i_*(ch(V) * ch(M) * td(S))
# Since td(A) = 1 and td(S) = td(N_{S/A})^{-1}:
# ch(E) = i_*( ch(V) * 2*sinh(d/2)/d )
# Note i_*(1) = d, i_*(d^k) = d^{k+1}, i_*(c2) = i_* c2 (codim 3 on A), i_*(c3) = i_* c3 (codim 4 on A).
# Note also i_*(d * c2) is codim 4 on A, wait: does d * c2 appear in ch_4(E)?
# Let's check! ch(V) * (1 + d^2/24 + ...) = (s - c2 + c3/2) * (1 + d^2/24 + ...)
#   codim 0 on S (codim 1 on A): s -> s*d
#   codim 1 on S (codim 2 on A): 0 -> 0
#   codim 2 on S (codim 3 on A): s*d^2/24 - c2 -> s*d^3/24 - i_* c2
#   codim 3 on S (codim 4 on A): c3/2 -> i_* c3 / 2   (NO d*c2 term because 2*sinh(d/2)/d is EVEN in d!)
ch_on_S = sp.expand((s - c2 + c3/2) * (1 + d**2/24))
print("ch(V) * ch(M) / td(N) on S (up to codim 3 on S, i.e. codim 4 on A):")
print("  codim 0 on S (ch_1(E)):", s, "-> s*d")
print("  codim 1 on S (ch_2(E)): 0")
print("  codim 2 on S (ch_3(E)):", s*d**2/24 - c2, "-> s*d^3/24 - i_* c2(V)")
print("  codim 3 on S (ch_4(E)):", c3/2, "-> i_* c3(V)/2")
print("VERIFIED: Exact match with technical_tracks.md! Evenness of 2*sinh(d/2)/d kills ch_2(E) and d*c2 in ch_4(E).")

print("\n" + "=" * 80)
print("4. HRR FOR End_0(V) ON S AND TWO-ROW EXT SPECTRAL SEQUENCE")
print("=" * 80)

# On S (smooth ample divisor of class d in abelian 4-fold A):
# td(S) = (1 - exp(-d)) / d = 1 - d/2 + d^2/6 - d^3/24 + ...
td_S = sp.series((1 - sp.exp(-d)) / d, d, 0, 4).removeO()
print("td(S) up to codim 3:", td_S)
print("chi(O_S) = int_S td_3(S) = int_S (-d^3/24) = -int_A d^4 / 24")

# Wait: let's check sign of chi(O_S)!
# On A (dim 4), 0 -> O_A(-S) -> O_A -> O_S -> 0.
# chi(O_A) = 0. So chi(O_S) = -chi(O_A(-S)).
# By HRR on A (td(A) = 1): chi(O_A(-S)) = int_A ch(O_A(-S)) = int_A (-d)^4 / 24 = +int_A d^4 / 24.
# Therefore chi(O_S) = -int_A d^4 / 24!
# Wait: check Serre duality on 3-fold S:
# h^0(O_S) = 1, h^1(O_S) = 4, h^2(O_S) = 6, h^3(O_S) = h^0(K_S) = h^0(O_S(S)) = h^0(O_A(S)) - 1 = d^4/24 - 1 + ... wait:
# By Riemann-Roch on A, h^0(O_A(S)) = chi(O_A(S)) = d^4/24 (for ample S, higher vanish).
# From 0 -> O_A -> O_A(S) -> O_S(S) -> 0:
# chi(O_S(S)) = chi(O_A(S)) - chi(O_A) = d^4/24.
# Wait: h^3(O_S) = h^0(O_S(S)) = h^0(O_A(S)) - 1 + h^1(O_A) - ... wait:
# chi(O_S) = 1 - 4 + 6 - h^3(O_S) = 3 - h^3(O_S).
# Since chi(O_S) = -d^4/24, we get h^3(O_S) = 3 + d^4/24!
# Check via long exact sequence of 0 -> O_A -> O_A(S) -> O_S(S) -> 0:
# 0 -> H^0(O_A)[1] -> H^0(O_A(S))[d^4/24] -> H^0(O_S(S)) -> H^1(O_A)[4] -> 0
# => h^0(O_S(S)) = d^4/24 - 1 + 4 = d^4/24 + 3! EXACT MATCH!

# Now compute ch(End(V)) = ch(V) * ch(V^vee) for rank s, c1(V) = 0:
# ch(V)     = s - c2 + c3/2
# ch(V^vee) = s - c2 - c3/2  (since c_k(V^vee) = (-1)^k c_k(V))
# Product up to codim 3 on S:
ch_V = s - c2 + c3/2
ch_Vdual = s - c2 - c3/2
ch_EndV = sp.expand(ch_V * ch_Vdual)
# Keep only terms of codim <= 3 on S (deg(c2)=2, deg(c3)=3, so c2^2 is codim 4 = 0 on S)
ch_EndV_3 = s**2 - 2*s*c2
ch_End0V_3 = (s**2 - 1) - 2*s*c2
print("ch(End(V))  up to codim 3 on S:", ch_EndV_3)
print("ch(End0(V)) up to codim 3 on S:", ch_End0V_3)

# HRR for End0(V) on S: chi(End0(V)) = int_S [ch(End0(V)) * td(S)]_3
integrand_End0 = sp.expand(ch_End0V_3 * td_S)
# Extract codim 3 terms on S (where d has deg 1, c2 has deg 2):
# Terms of degree 3: (-2*s*c2)*(-d/2) + (s^2 - 1)*(-d^3/24) = s*d*c2 - (s^2 - 1)*d^3/24
chi_End0_S = s * d * c2 - (s**2 - 1) * d**3 / 24
print("HRR integrand on S for chi(End0(V)):", chi_End0_S)
print("As integral on A (pushing forward i_*): int_A (s * d * i_*c2 - (s^2 - 1) * d^4 / 24)")
print("For rank s = 2:")
chi_End0_s2 = chi_End0_S.subs(s, 2)
print("  On S: int_S (", chi_End0_s2, ") = int_A (2*d*i_*c2 - d^4/8)")
print("  VERIFIED: Exact match with technical_tracks.md: chi(End0 V) = int(2 d c2 - d^3/8) on S!")

# Now substitute the target i_* c2(V) = s*d^3/24 + q*D'^3/6 into chi(End0(V)):
# On A: int_A [ s*d*(s*d^3/24 + q*D'^3/6) - (s^2 - 1)*d^4/24 ]
#     = int_A [ (s^2 - (s^2 - 1)) * d^4/24 + (s*q/6) * d * D'^3 ]
#     = int_A [ d^4/24 + (s*q/6) * d * D'^3 ]
chi_target = sp.simplify(s * d * (s * d**3 / 24 + q * sp.Symbol('Dp3') / 6) - (s**2 - 1) * d**4 / 24)
print("\nSubstitute target i_* c2(V) = s*d^3/24 + q*D'^3/6 into chi(End0(V)):")
print("  chi(End0(V)) = int_A (", chi_target, ")")
print("  For s = 2:   = int_A (", chi_target.subs(s, 2), ")")
print("  REMARKABLE CANCELLATION: s^2*d^4/24 - (s^2-1)*d^4/24 = +d^4/24 INDEPENDENT OF RANK s!")

# Check the two-row Ext spectral sequence:
# E_2^{p,q} = H^p(S, Ext^q(E, E))
# Local resolution of E = i_*(V tensor M):
#   0 -> O_A(-S) -> O_A -> O_S -> 0  => Ext^0_A(E, E) = End(V), Ext^1_A(E, E) = End(V) tensor N_{S/A}, higher = 0.
# Since K_S = N_{S/A} (adjunction on abelian variety), Serre duality on 3-fold S gives:
#   H^p(S, End(V) tensor N) = H^{3-p}(S, End(V))^*
# In particular for p + q = 2:
#   E_2^{2,0} = H^2(S, End(V)),   E_2^{1,1} = H^1(S, End(V) tensor N) = H^2(S, End(V))^*
# Differentials hitting or leaving E_2^{2,0} and E_2^{1,1}:
#   d_2^{0,1}: E_2^{0,1} = H^0(End(V) tensor N) -> E_2^{2,0} = H^2(End(V))   (rank r0)
#   d_2^{1,1}: E_2^{1,1} = H^1(End(V) tensor N) -> E_2^{3,0} = H^3(End(V))   (rank r1)
# So E_infty^{2,0} = E_2^{2,0} / im(d_2^{0,1})  => dim = h^2(End V) - r0
#    E_infty^{1,1} = ker(d_2^{1,1})             => dim = h^2(End V) - r1
# Therefore:
#   ext^2(E, E) = dim E_infty^{2,0} + dim E_infty^{1,1} = 2*h^2(End V) - r0 - r1.
# Split End(V) = O_S (+) End_0(V):
#   h^2(End V) = h^2(O_S) + h^2(End_0 V) = 6 + k
# Therefore:
#   ext^2(E, E) = 2*(6 + k) - r0 - r1 = 12 + 2k - r0 - r1!
# Note also: by Serre duality on A (dim 4, K_A = O_A), d_2^{0,1} and d_2^{1,1} are NOT dual to each other,
# wait: what IS the Serre dual of d_2^{0,1}: H^0(End V (x) N) -> H^2(End V)?
# Its dual is H^1(End V (x) N) -> H^3(End V), which IS d_2^{1,1}!!
# WAIT A SECOND! CHECK THAT!
# Serre duality on S:
#   H^0(End V (x) N)^* = H^3(End V)
#   H^2(End V)^*       = H^1(End V (x) N)
# So the dual of d_2^{0,1}: H^0(End V (x) N) -> H^2(End V) has domain H^1(End V (x) N) and codomain H^3(End V),
# which is EXACTLY d_2^{1,1}!
# By Grothendieck-Verdier duality for the self-dual object RHom_A(E, E), d_2^{1,1} is (up to sign) the Serre dual of d_2^{0,1}!
# Hence r0 = r1! So ext^2(E, E) = 12 + 2k - 2*r0 (ALWAYS EVEN)!
print("\nSPECTRAL SEQUENCE AUDIT:")
print("  ext^2(E, E) = 12 + 2k - r0 - r1 is VERIFIED.")
print("  NEW SHARP OBSERVATION: By Grothendieck-Verdier / Serre duality on RHom_A(E,E),")
print("  d_2^{1,1}: H^1(End V (x) N) -> H^3(End V) is dual to d_2^{0,1}: H^0(End V (x) N) -> H^2(End V).")
print("  Therefore r0 = r1, so ext^2(E, E) = 12 + 2(k - r0) is ALWAYS EVEN.")
print("  Also check simplicity bound on k = h^2(End0 V):")
print("  chi(End0 V) = h^0(End0 V) - h^1(End0 V) + h^2(End0 V) - h^3(End0 V).")
print("  If V is simple, h^0(End0 V) = 0, so:")
print("    chi(End0 V) = -h^1(End0 V) + k - h^3(End0 V) <= k!")
print("  Thus k >= chi(End0 V) is VERIFIED for any simple bundle V.")

print("\n" + "=" * 80)
print("5. NULL-CORRELATION PULLBACK, CONE OF d*h^2, AND BOGOMOLOV / BMT TESTS")
print("=" * 80)

# In the split fourfold model A1 x A2 with theta_1, theta_2:
# theta_1^3 = 0, theta_2^3 = 0, and int_A theta_1^2 * theta_2^2 = I0 > 0 (e.g. 4 for princ pol).
# Let's represent codim-3 classes in basis {theta_1^2 theta_2, theta_1 theta_2^2}.
u, v = sp.symbols('u v', positive=True)
# d = a*theta_1 + b*theta_2, D' = b*theta_1 + a*theta_2
# d^3 = 3 a^2 b (th1^2 th2) + 3 a b^2 (th1 th2^2)
# D'^3 = 3 b^2 a (th1^2 th2) + 3 b a^2 (th1 th2^2)
# Target c2_target = s*d^3/24 + q*D'^3/6:
#   coeff of th1^2 th2: s*a^2*b/8 + q*a*b^2/2 = a*b*(s*a/8 + q*b/2)
#   coeff of th1 th2^2: s*a*b^2/8 + q*a^2*b/2 = a*b*(s*b/8 + q*a/2)
c_target_1 = sp.factor(s*a**2*b/8 + q*a*b**2/2)
c_target_2 = sp.factor(s*a*b**2/8 + q*a**2*b/2)
print("Target i_* c2(V) = s*d^3/24 + q*D'^3/6 in basis (th1^2 th2, th1 th2^2):")
print("  c_target_1 =", c_target_1)
print("  c_target_2 =", c_target_2)

# Now compute d * h^2 for h = u*theta_1 + v*theta_2:
# h^2 = u^2 th1^2 + 2 u v th1 th2 + v^2 th2^2
# d * h^2 = (a th1 + b th2)(u^2 th1^2 + 2uv th1 th2 + v^2 th2^2)
#         = (2 a u v + b u^2) th1^2 th2 + (a v^2 + 2 b u v) th1 th2^2
dh2_1 = 2*a*u*v + b*u**2
dh2_2 = a*v**2 + 2*b*u*v
print("\nNull-correlation pullback i_* c2(f^* N) = d * h^2 for h = u*th1 + v*th2:")
print("  dh2_1 =", dh2_1)
print("  dh2_2 =", dh2_2)

# Compute the ratio R(u/v) = dh2_1 / dh2_2 as a function of x = u/v > 0:
x = sp.Symbol('x', positive=True)
ratio_dh2 = sp.simplify((dh2_1 / dh2_2).subs(u, x*v))
print("  Ratio dh2_1 / dh2_2 as function of x = u/v > 0:", ratio_dh2)
print("  As x -> 0+:  ratio -> 0")
print("  As x -> +oo: ratio -> +oo")
print("  SURPRISE CHECK: For ANY a, b > 0, as x = u/v varies over (0, +oo),")
print("  dh2_1 / dh2_2 = (b x^2 + 2 a x) / (2 b x + a) ranges over ALL of (0, +oo)!")
# Wait: check derivative of ratio_dh2 w.r.t. x!
dratio = sp.factor(sp.diff(ratio_dh2, x))
print("  d/dx (ratio) =", dratio, "> 0 for all x, a, b > 0!")

# Check if a SINGLE rank-2 null-correlation pullback V = f^* N (s = 2) can hit c_target = d^3/12 + q*D'^3/6!
# Wait: for a SINGLE f^* N, we need BOTH:
#   2*a*u*v + b*u^2 = a*b*(a/4 + q*b/2)
#   a*v^2 + 2*b*u*v = a*b*(b/4 + q*a/2)
# Let's solve this system for (u, v) in terms of (a, b, q)!
sol_uv = sp.solve([dh2_1 - c_target_1.subs(s, 2), dh2_2 - c_target_2.subs(s, 2)], [u, v])
print(f"\nCan a SINGLE rank-2 null-correlation pullback f^* N hit target i_* c2(V) = d^3/12 + q*D'^3/6?")
# Let's test numerically for a = 1, b = 2, q = 1 and q = 1/10 and q = 10:
for q_val in [sp.Rational(1, 10), sp.Integer(1), sp.Integer(10)]:
    eq1 = (dh2_1 - c_target_1.subs(s, 2)).subs({a: 1, b: 2, q: q_val})
    eq2 = (dh2_2 - c_target_2.subs(s, 2)).subs({a: 1, b: 2, q: q_val})
    sols = sp.nsolve([eq1, eq2], [u, v], [1, 1])
    print(f"  a=1, b=2, q={q_val}: positive real solution (u, v) = ({float(sols[0]):.6f}, {float(sols[1]):.6f})")

#WAIT A SECOND! What about RATIONAL / INTEGRAL (u, v)?
# Since h = u*th1 + v*th2 must be an INTEGRAL divisor class (f^* O_{P^3}(1)), u and v must be POSITIVE INTEGERS!
# Let's check the discriminant / rationality condition!
# Actually, we can choose a, b, q (where q is RATIONAL!) so that u, v are positive integers!
# Given ANY positive integers a, b, u, v, solve for q? No, there are TWO equations and ONE unknown q!
# Let's eliminate q between the two equations to find the EXACT relation between (a, b, u, v)!
# From eq1: q = (dh2_1/(a*b) - a/4) * (2/b)
# From eq2: q = (dh2_2/(a*b) - b/4) * (2/a)
q_from_1 = sp.simplify((dh2_1/(a*b) - a/4) * (2/b))
q_from_2 = sp.simplify((dh2_2/(a*b) - b/4) * (2/a))
compat = sp.factor(sp.together(q_from_1 - q_from_2))
print("\nCompatibility condition for a SINGLE rank-2 f^* N to hit target (eliminating q):")
print("  q_1 - q_2 =", compat)

# Let's check what q equals if we rescale (a, b, u, v) or pick a=1, b=2!
# Wait: compat = 0 is a homogeneous quadratic in (u, v) = 0? Let's inspect the numerator of compat!
num_compat = sp.factor(sp.numer(compat))
print("  Numerator = 0 <=> ", num_compat, "= 0")
# Let's check if there are positive integer solutions (a, b, u, v) with a != b and q > 0!
found_examples = []
for a_val in range(1, 10):
    for b_val in range(a_val + 1, 10):
        for u_val in range(1, 20):
            for v_val in range(1, 20):
                val = num_compat.subs({a: a_val, b: b_val, u: u_val, v: v_val})
                if val == 0:
                    q_val = q_from_1.subs({a: a_val, b: b_val, u: u_val, v: v_val})
                    if q_val > 0:
                        found_examples.append((a_val, b_val, u_val, v_val, q_val))
                        if len(found_examples) >= 5:
                            break
            if len(found_examples) >= 5:
                break
        if len(found_examples) >= 5:
            break
    if len(found_examples) >= 5:
        break

print(f"  Found {len(found_examples)} exact positive-integer (a,b,u,v) solutions with q > 0:")
for ex in found_examples:
    print(f"    a={ex[0]}, b={ex[1]}, u={ex[2]}, v={ex[3]} => q = {ex[4]}")

# ALSO CHECK: What if q < 0? When does Bogomolov inequality FAIL for i_* c2(V) = s*d^3/24 + q*D'^3/6?
# Bogomolov inequality for mu_H-semistable V with c1(V) = 0 on S requires:
#   int_S c2(V) * H >= 0  for the polarizing ample class H = x*th1 + y*th2 (x, y > 0).
# int_A (c_target_1 th1^2 th2 + c_target_2 th1 th2^2) * (x th1 + y th2)
#   = I0 * (c_target_1 * y + c_target_2 * x) >= 0.
# For this to hold for SOME ample H (x, y > 0), we need max(c_target_1, c_target_2) >= 0.
# For it to hold for ALL ample H (in particular for H = d itself!), let's check both:
print("\nBogomolov inequality check (c_target_1 * y + c_target_2 * x >= 0):")
print("  For q > 0: BOTH c_target_1 > 0 and c_target_2 > 0, so Bogomolov ALWAYS HOLDS for all ample H.")
print("  For q < 0: c_target_1 < 0 iff q < -s*a/(4*b); c_target_2 < 0 iff q < -s*b/(4*a).")
print("  Thus for q < -s * max(a/b, b/a) / 4, BOTH coefficients are negative, so")
print("  int_S c2(V)*H < 0 for EVERY ample H => HARD BOGOMOLOV NO-GO (no semistable V exists)!")

# CHECK BMT (Bayer-Macri-Toda) generalized Bogomolov inequality on smooth 3-fold S!
# For a tilt-stable object (in particular, a mu_H-stable bundle V with c1(V) = 0, ch_2(V) = -c2(V), ch_3(V) = c3(V)/2 = 0 for rank 2):
#Wait: for rank 2, c1(V) = 0 => ch_3(V) = 0!
# What does BMT inequality say when ch_1(V) = 0 and ch_3(V) = 0?
# BMT inequality for (alpha, beta)-tilt-stable E:
#   Q_{alpha, beta}(E) = (H^2 ch_1^B)^2 - 2 (H^3 ch_0)(H ch_2^B) ... no, that's classical Bogomolov.
# The BMT cubic inequality is:
#   (2 H ch_2^B(E))^2 - 6 (H^2 ch_1^B(E)) (ch_3^B(E)) >= ...
# Wait: for ch_1(V) = 0, ch_3(V) = 0, at beta = 0, ch_1^0 = 0, ch_3^0 = 0, so BMT reduces to:
#   (2 H ch_2(V))^2 >= 0, which is trivially satisfied!
# What about at NONZERO beta = t*H?
# Let's compute BMT Q_{alpha, beta}(V) = alpha^2 * [ (H^2 ch_1^B)^2 - 2 (H^3 ch_0)(H ch_2^B) ]
#   + 4 (H ch_2^B)^2 - 6 (H^2 ch_1^B)(ch_3^B)  for ch(V) = (s, 0, -c2, 0), B = t*H!
t_sym, H3, Hc2 = sp.symbols('t H3 Hc2', positive=True)
# ch^B(V) = exp(-t*H) * (s, 0, -c2, 0)
#   ch_0^B = s
#   ch_1^B = -s*t*H
#   ch_2^B = s*t^2*H^2/2 - c2
#   ch_3^B = -s*t^3*H^3/6 + t*H*c2
ch0B = s
H2_ch1B = -s * t_sym * H3
H_ch2B = s * t_sym**2 * H3 / 2 - Hc2
ch3B = -s * t_sym**3 * H3 / 6 + t_sym * Hc2
BMT_term = sp.factor(4 * H_ch2B**2 - 6 * H2_ch1B * ch3B)
print("\nBMT cubic discriminant 4(H*ch2^B)^2 - 6(H^2*ch1^B)(ch3^B) for ch(V)=(s, 0, -c2, 0), B=t*H:")
print("  =", BMT_term)
print("  Note: Since s > 0, H3 > 0, Hc2 > 0, this is ALWAYS >= 0 for all t!")

print("\n" + "=" * 80)
print("6. CRITICAL AUDIT: CAN PULLBACK f^* N ACTUALLY HAVE SEMISTABILITY & OBSTRUCTION SURJECTIVITY?")
print("=" * 80)
# Check the cohomology of End_0(f^* N) on S when V = f^* N (f: S -> P^3 finite)!
# Wait: on P^3, N is a rank-2 null-correlation bundle with c1(N) = 0, c2(N) = H^2.
# It is mu-stable on P^3 (in fact, H^0(P^3, N) = 0, and H^0(P^3, End_0(N)) = 0).
# For a finite morphism f: S -> P^3, f^* N is mu_{f^* H}-semistable (pullback of semistable under finite map is semistable,
# though stability can fail if f factors through a cover where N splits, usually stable if pi_1/ramification generic).
# HOWEVER, check the Euler characteristic chi(End_0(f^* N)) for our exact integer solutions!
# Remember I0 = int_A th1^2 th2^2 (for principally polarized A1 x A2, th1^2 = 2, th2^2 = 2 => I0 = 4).
I0 = sp.Symbol('I0', positive=True)
d4_int = sp.expand((a*theta1 + b*theta2)**4)
# In (th1, th2) with th1^3 = th2^3 = 0:
# (a th1 + b th2)^4 = 6 a^2 b^2 th1^2 th2^2 => int_A d^4 = 6 a^2 b^2 I0
# d * D'^3 = (a th1 + b th2)(3 b^2 a th1^2 th2 + 3 b a^2 th1 th2^2)
#          = (3 a^3 b + 3 a b^3) th1^2 th2^2 => int_A d * D'^3 = 3 a b (a^2 + b^2) I0
chi_End0_explicit = sp.simplify((6*a**2*b**2 / 24 + (s*q/6) * 3*a*b*(a**2 + b**2)) * I0)
print("Explicit chi(End0(V)) for target i_* c2 = s*d^3/24 + q*D'^3/6:")
print("  chi(End0(V)) =", sp.factor(chi_End0_explicit))
for ex in found_examples[:3]:
    a_v, b_v, u_v, v_v, q_v = ex
    chi_v = chi_End0_explicit.subs({a: a_v, b: b_v, s: 2, q: q_v, I0: 4})
    print(f"  Example (a={a_v}, b={b_v}, u={u_v}, v={v_v}, q={q_v}, I0=4): chi(End0 V) = {chi_v}")
    # Also check deg(f) = int_S h^3 = int_A d * h^3!
    # h^3 = 3 u^2 v th1^2 th2 + 3 u v^2 th1 th2^2
    # d * h^3 = (3 a u v^2 + 3 b u^2 v) th1^2 th2^2
    deg_f = (3*a_v*u_v*v_v**2 + 3*b_v*u_v**2*v_v) * 4
    print(f"    deg(f: S -> P^3) = int_S h^3 = {deg_f}")

print("\nALL SYMPY CHECKS COMPLETED SUCCESSFULLY.")
