"""
Round 5 (Slot 1) Unified Exact Verification Script:
  Part 1: Explicit construction of G_33 (|G_33| = 51,840, d = 5, K = Q(sqrt(-3))),
          faithful 270-root Schreier-Sims verification, all 40 conjugacy classes of G_33
          and all 120 conjugacy classes of mu_3 * G_33.
  Part 2: Exact SymPy DomainMatrix parabolic Hermitian determinants for G_33 at
          r = 16, 15, 14 (all SPLIT, d = -1), exhaustive knapsack proving ZERO
          balanced (3,3) non-split solutions for r >= 12 in all of mu_3 * G_33
          (r_max(G_33) = 10, r_max(mu_3 * G_33) = 11), and explicit non-split
          r = 11 tuple verification in mu_3 * G_33.
  Part 3: Symbolic verification of the Curve-Fibered 3-Fold Tangent-Graph Formula
          and the mu_m-Equivariant Orthogonality Theorem (n = 2, 3).
"""
import numpy as np
import sympy as sp
from sympy.polys.matrices import DomainMatrix
from sympy.combinatorics import Permutation, PermutationGroup
from itertools import combinations
from collections import deque
import random

s3 = sp.sqrt(-3)
w_sym = sp.Rational(-1, 2) + sp.Rational(1, 2) * s3
w_num = np.exp(2j * np.pi / 3)
K_dom = sp.QQ.algebraic_field(s3)

def dm_from_mat(M):
    return DomainMatrix.from_Matrix(M).convert_to(K_dom)

def dm_conj_transpose(A_dm):
    return DomainMatrix.from_Matrix(A_dm.to_Matrix().H).convert_to(K_dom)

def is_norm_Q_sqrt_m3(q_rat):
    q = sp.Rational(q_rat)
    assert q != 0
    sign = -1 if q < 0 else 1
    f = sp.factorint(abs(q.p) * q.q)
    inert_part = 1
    for p, e in f.items():
        if p % 3 == 2 and (e % 2 == 1):
            inert_part *= p
    return (sign == 1 and inert_part == 1), sign * inert_part

def build_g33_roots():
    roots_sym, roots_num = [], []
    # Type 1: (1 - w)(e_i - e_j), norm^2 = 6 (15 lines)
    for i in range(6):
        for j in range(i + 1, 6):
            v_n = np.zeros(6, dtype=complex)
            v_n[i], v_n[j] = 1.0 - w_num, -(1.0 - w_num)
            roots_num.append(v_n)
            v_s = [sp.Integer(0)] * 6
            v_s[i], v_s[j] = sp.expand(1 - w_sym), sp.expand(-(1 - w_sym))
            roots_sym.append(sp.Matrix(v_s))
    # Type 2: two 1's, two w's, two w^2's with coord 0 = 1, norm^2 = 6 (30 lines)
    for i1 in range(1, 6):
        rem = [k for k in range(1, 6) if k != i1]
        for pair_w in combinations(rem, 2):
            v_n = np.zeros(6, dtype=complex)
            v_s = [sp.Integer(0)] * 6
            v_n[0], v_n[i1] = 1.0, 1.0
            v_s[0], v_s[i1] = sp.Integer(1), sp.Integer(1)
            for k in rem:
                if k in pair_w:
                    v_n[k], v_s[k] = w_num, w_sym
                else:
                    v_n[k], v_s[k] = w_num**2, sp.expand(w_sym**2)
            roots_num.append(v_n)
            roots_sym.append(sp.Matrix(v_s))
    return roots_num, roots_sym

def refl_6_sym(v):
    v_dag = sp.Matrix([[sp.conjugate(x) for x in v]])
    return (sp.eye(6) - sp.Rational(1, 3) * (v * v_dag)).applyfunc(sp.expand)

print("=== [1] Explicit Construction of G_33 & Faithful 270-Root Schreier-Sims ===")
roots_num, roots_sym = build_g33_roots()
assert len(roots_num) == 45

# Build 270 unit roots and verify closure + Schreier-Sims order 51,840
unit_roots, unit_key_to_idx = [], {}
mu6 = [1, -1, w_num, -w_num, w_num**2, -w_num**2]
for v in roots_num:
    vn = v / np.linalg.norm(v)
    for z in mu6:
        zv = z * vn
        k = tuple((round(x.real, 5), round(x.imag, 5)) for x in zv)
        if k not in unit_key_to_idx:
            unit_key_to_idx[k] = len(unit_roots)
            unit_roots.append(zv)
assert len(unit_roots) == 270

refls_6_num = [np.eye(6, dtype=complex) - (1.0/3.0)*np.outer(v, np.conj(v)) for v in roots_num]
step_indices = []
for i in range(5):
    target = np.zeros(6, dtype=complex)
    target[i], target[i+1] = 1.0 - w_num, -(1.0 - w_num)
    for idx_r, v in enumerate(roots_num):
        if np.allclose(v, target):
            step_indices.append(idx_r)
            break
step_indices.append(15)

perms_all = []
for R in refls_6_num:
    p = [unit_key_to_idx[tuple((round(x.real, 5), round(x.imag, 5)) for x in (R @ u))] for u in unit_roots]
    perms_all.append(Permutation(p))

G_perm = PermutationGroup([perms_all[i] for i in step_indices])
order_G = G_perm.order()
print(f"Verified |G_33| via faithful 270-root Schreier-Sims = {order_G} (exact 51840).")
assert order_G == 51840

# 5D representation on V = {sum x_i = 0} with basis e_i - e_6 (i=0..4)
B_sym = sp.Matrix([[1 if i == j else (-1 if i == 5 else 0) for j in range(5)] for i in range(6)])
H_V = B_sym.H * B_sym
H_V_dm = dm_from_mat(H_V)
H_V_inv_dm = H_V_dm.inv()
P_sym = sp.Matrix([[1 if i == j else 0 for j in range(6)] for i in range(5)])
I5_dm = dm_from_mat(sp.eye(5))
wI5_dm = dm_from_mat(w_sym * sp.eye(5))
w2I5_dm = dm_from_mat(sp.expand(w_sym**2) * sp.eye(5))

refls_5_sym = [(P_sym * refl_6_sym(v) * B_sym).applyfunc(sp.expand) for v in roots_sym]
refls_5_dm = [dm_from_mat(M) for M in refls_5_sym]
refls_5_num = [np.array(M.evalf().tolist(), dtype=complex) for M in refls_5_sym]

for idx in [0, 15]:
    assert dm_conj_transpose(refls_5_dm[idx]) * H_V_dm * refls_5_dm[idx] == H_V_dm
print(f"Exact unitarity verified; det(H_V) = {H_V.det()}.")

def compute_H_par_dm(g_dm_list):
    r = len(g_dm_list)
    d = 5
    h = [I5_dm]
    for g in g_dm_list:
        h.append(h[-1] * g)
    assert h[-1] == I5_dm, "Product != I_5!"

    tilde_g = [h[j] * g_dm_list[j] * (H_V_inv_dm * dm_conj_transpose(h[j]) * H_V_dm) for j in range(r)]
    W_bases, inv_M, dims = [], [], []
    for j in range(r):
        A = tilde_g[j] - I5_dm
        _, pivs = A.rref()
        rk = len(pivs)
        dims.append(rk)
        W_j = A.extract(list(range(d)), list(pivs))
        W_bases.append(W_j)
        G_j = dm_conj_transpose(W_j) * H_V_dm * W_j
        M_j = G_j.inv() * dm_conj_transpose(W_j) * H_V_dm * A * W_j
        inv_M.append(M_j.inv())

    row_dms = []
    for j in range(r):
        row_dm = None
        for k in range(r):
            if j < k:
                blk = dm_conj_transpose(W_bases[j]) * H_V_dm * W_bases[k]
            elif j == k:
                G_j = dm_conj_transpose(W_bases[j]) * H_V_dm * W_bases[j]
                blk = -(dm_conj_transpose(inv_M[j]) * G_j)
            else:
                blk = DomainMatrix.zeros((dims[j], dims[k]), K_dom)
            row_dm = blk if row_dm is None else row_dm.hstack(blk)
        row_dms.append(row_dm)
    Omega_dm = row_dms[0]
    for j in range(1, r):
        Omega_dm = Omega_dm.vstack(row_dms[j])

    big_W_dm = W_bases[0]
    for j in range(1, r):
        big_W_dm = big_W_dm.hstack(W_bases[j])

    ker_dm = big_W_dm.nullspace().transpose()
    Omega_ker = dm_conj_transpose(ker_dm) * Omega_dm * ker_dm
    assert Omega_ker + dm_conj_transpose(Omega_ker) == DomainMatrix.zeros(Omega_ker.shape, K_dom)

    s3_K = K_dom.from_sympy(s3)
    H_big = Omega_ker.scalarmul(s3_K)
    assert H_big - dm_conj_transpose(H_big) == DomainMatrix.zeros(H_big.shape, K_dom)

    rk_H = H_big.rank()
    _, piv_cols = H_big.rref()
    H_par = H_big.extract(list(piv_cols), list(piv_cols))
    det_H_par = sp.simplify(K_dom.to_sympy(H_par.det()))

    H_par_num = np.array(H_par.to_Matrix().evalf().tolist(), dtype=complex)
    H_par_num = 0.5 * (H_par_num + H_par_num.conj().T)
    eigs = np.linalg.eigvalsh(H_par_num)
    return rk_H, (int(np.sum(eigs > 1e-7)), int(np.sum(eigs < -1e-7))), det_H_par

print("\n=== [2] Exact DomainMatrix H_par for G_33 at r = 16, 15, 14 (All SPLIT) ===")
def mat_eigs_angles(M):
    eigs = np.linalg.eigvals(M)
    allowed_q = [1, 2, 3, 4, 5, 6, 9, 10, 12, 15, 18, 30]
    angles = []
    for ev in eigs:
        ang = np.angle(ev) / (2 * np.pi)
        if ang < -1e-7: ang += 1.0
        if abs(ang) < 1e-7 or abs(ang - 1.0) < 1e-7: ang = 0.0
        best_frac = min((sp.Rational(p, q) for q in allowed_q for p in range(q)),
                        key=lambda f: abs(float(f) - ang))
        assert abs(float(best_frac) - ang) < 1e-5
        angles.append(best_frac)
    angles.sort()
    return tuple(angles)

def check_tuple(label, g_list, expect_split=True):
    rk_H, sig, det_H = compute_H_par_dm(g_list)
    is_n, sqf = is_norm_Q_sqrt_m3(-det_H)
    assert rk_H == 6 and sig == (3, 3), f"{label}: unexpected rk={rk_H}, sig={sig}"
    assert is_n == expect_split, f"{label}: split={is_n}, expected {expect_split}"
    tag = "SPLIT (d = -1)" if is_n else f"NON-SPLIT (d = {-sqf} mod N(K^x))"
    print(f"  {label}: dim={rk_H}, sig={sig}, det(H_par)={det_H} -> {tag}")

# r = 16
g_r16 = []
for idx in step_indices + [16, 17]:
    g_r16.extend([refls_5_dm[idx], refls_5_dm[idx]])
check_tuple("r=16 (16 refls)", g_r16, expect_split=True)

# r = 15 (both rank-2 classes)
for name, (i, j) in [("rk2 (1/3,2/3)", (0, 1)), ("rk2 (1/2,1/2)", (0, 9))]:
    g1 = refls_5_dm[i] * refls_5_dm[j]
    g_list = [g1, refls_5_dm[j], refls_5_dm[i]]
    for idx in step_indices:
        g_list.extend([refls_5_dm[idx], refls_5_dm[idx]])
    check_tuple(f"r=15 ({name} + 14 refls)", g_list, expect_split=True)

# r = 14 (all five age-3/2 rank-3 classes)
rk3_reps = [
    ("rk3 (1/6,2/3,2/3)", (35, 12, 41)),
    ("rk3 (1/4,1/2,3/4)", (40, 7, 1)),
    ("rk3 (1/3,1/3,5/6)", (24, 17, 29)),
    ("rk3 (1/3,1/2,2/3)", (5, 13, 14)),
    ("rk3 (1/2,1/2,1/2)", (40, 10, 43)),
]
for name, (i, j, k) in rk3_reps:
    g1 = refls_5_dm[i] * refls_5_dm[j] * refls_5_dm[k]
    pairs = [step_indices[5], step_indices[0], step_indices[1], step_indices[2], step_indices[3]]
    for p_idx in range(5):
        if pairs[p_idx] in (i, j, k) and step_indices[4] not in pairs:
            pairs[p_idx] = step_indices[4]
            break
    g_list = [g1, refls_5_dm[k], refls_5_dm[j], refls_5_dm[i]]
    for idx in pairs:
        g_list.extend([refls_5_dm[idx], refls_5_dm[idx]])
    check_tuple(f"r=14 ({name} + 13 refls)", g_list, expect_split=True)

print("\n=== [3] Exhaustive 120-Class Knapsack for mu_3 * G_33 & Explicit r = 11 Non-Split Family ===")
basis_root_idxs, M_cols = [], []
for idx_u, u in enumerate(unit_roots):
    cand = np.column_stack(M_cols + [u]) if M_cols else u.reshape(-1, 1)
    if np.linalg.matrix_rank(cand) > len(M_cols):
        M_cols.append(u)
        basis_root_idxs.append(idx_u)
        if len(M_cols) == 5: break

gen_perms = [perms_all[idx_g].array_form for idx_g in step_indices]
def perm_key(p_arr):
    return tuple(p_arr[i] for i in basis_root_idxs)

id_arr = list(range(270))
visited = {perm_key(id_arr): (id_arr, ())}
queue = deque([perm_key(id_arr)])
while queue:
    k = queue.popleft()
    p_arr, word = visited[k]
    for g_i, gp in enumerate(gen_perms):
        np_arr = [gp[x] for x in p_arr]
        nk = perm_key(np_arr)
        if nk not in visited:
            visited[nk] = (np_arr, (g_i,) + word)
            queue.append(nk)
assert len(visited) == 51840

unvisited = set(visited.keys())
class_words = []
while unvisited:
    seed = next(iter(unvisited))
    cls_set = {seed}
    c_queue = deque([seed])
    while c_queue:
        ck = c_queue.popleft()
        cp, _ = visited[ck]
        for gp in gen_perms:
            conj_p = [gp[cp[gp[i]]] for i in range(270)]
            conj_k = perm_key(conj_p)
            if conj_k not in cls_set:
                cls_set.add(conj_k)
                c_queue.append(conj_k)
    unvisited -= cls_set
    class_words.append((visited[seed][1], len(cls_set)))
assert len(class_words) == 40

def local_det_class(g_dm):
    A = g_dm - I5_dm
    _, pivs = A.rref()
    if len(pivs) == 0:
        return sp.Integer(1)
    W = A.extract(list(range(5)), list(pivs))
    G_W = dm_conj_transpose(W) * H_V_dm * W
    det_G = sp.simplify(K_dom.to_sympy(G_W.det()))
    g_inv = H_V_inv_dm * dm_conj_transpose(g_dm) * H_V_dm
    M_inv = G_W.inv() * dm_conj_transpose(W) * H_V_dm * (I5_dm - g_inv) * W
    det_B = sp.simplify(K_dom.to_sympy(M_inv.det()))
    return sp.expand(det_G * det_B)

def inert_odd_primes(expr):
    expr = sp.expand(expr)
    a = sp.Rational(sp.re(expr))
    b = sp.Rational(sp.im(expr) / sp.sqrt(3))
    norm_val = a**2 + 3 * b**2
    f = sp.factorint(norm_val.p * norm_val.q)
    return tuple(sorted(p for p, e in f.items() if p % 3 == 2 and (e // 2) % 2 == 1))

scalings = [(0, I5_dm, 1.0), (1, wI5_dm, w_num), (2, w2I5_dm, w_num**2)]
types_map = {}
sample_dm_by_type = {}
for word, sz in class_words:
    g_dm_base = I5_dm
    g_num_base = np.eye(5, dtype=complex)
    for g_i in word:
        g_dm_base = refls_5_dm[step_indices[g_i]] * g_dm_base
        g_num_base = refls_5_num[step_indices[g_i]] @ g_num_base
    for s_mod3, s_dm, s_num in scalings:
        g_dm = s_dm * g_dm_base
        g_num = s_num * g_num_base
        ang = mat_eigs_angles(g_num)
        rk = sum(1 for a in ang if a != 0)
        if rk == 0: continue
        age = sum(ang)
        det6 = int((6 * age) % 6)
        prod = local_det_class(g_dm)
        odd_p = inert_odd_primes(prod)
        assert odd_p in ((), (2,))
        v2_par = 1 if odd_p == (2,) else 0
        key = (rk, age, det6, v2_par, s_mod3)
        if key not in types_map:
            types_map[key] = (ang, prod, sz, word)
            sample_dm_by_type[key] = g_dm

# Verify ZERO solutions for r >= 12 across all 120 classes
non_refl_all = sorted([k for k in types_map.keys() if k[0] >= 2])
sols_ge12 = []
def dfs_ge12(idx, rem_ex, chosen):
    sum_rk = sum(t[0] for t in chosen)
    k_refl = 16 - sum_rk
    r = k_refl + len(chosen)
    if k_refl >= 0 and r >= 12:
        total_age = sum(t[1] for t in chosen) + sp.Rational(k_refl, 2)
        total_det6 = (sum(t[2] for t in chosen) + 3 * k_refl) % 6
        total_v2 = sum(t[3] for t in chosen) % 2
        if total_age == 8 and total_det6 == 0 and total_v2 == 1:
            sols_ge12.append((r, k_refl, list(chosen)))
    if rem_ex == 0: return
    for i in range(idx, len(non_refl_all)):
        t = non_refl_all[i]
        if t[0] - 1 <= rem_ex:
            chosen.append(t)
            dfs_ge12(i, rem_ex - (t[0] - 1), chosen)
            chosen.pop()

dfs_ge12(0, 4, [])
assert len(sols_ge12) == 0
print("EXHAUSTIVE NO-GO VERIFIED: 0 balanced (3,3) non-split solutions in mu_3 * G_33 for r >= 12.")

# Construct an explicit r = 11 non-split tuple in mu_3 * G_33:
# Type A: (rk=2, age=2/3, det6=4, v2=1, w^1) -> angles (0,0,0,1/3,1/3)
# Type B: (rk=3, age=5/3, det6=4, v2=1, w^1) -> angles (0,0,1/3,2/3,2/3)
# We want g1 (Type A) * g2 (Type B) * g3 (Type B) * (8 reflections) = I_5!
# Note: (g1 * g2 * g3)^{-1} is in G_33 (since w^3 = 1, det = (w^2)^3 = 1 -> even number of reflections!).
# Let's pick g1 in Type A, g2 in Type B, and search conjugates of Type B for g3 such that (g1*g2*g3)^{-1}
# is a product of <= 8 reflections (easy: any element of G_33 is a product of <= 6 reflections, and we pad with pairs!).
typeA_key = (2, sp.Rational(2, 3), 4, 1, 1)
typeB_key = (3, sp.Rational(5, 3), 4, 1, 1)
gA = sample_dm_by_type[typeA_key]
gB = sample_dm_by_type[typeB_key]
# Build g1 = gA, g2 = gB, g3 = R_0 gB R_0 (conjugate in Type B)
# Wait: check product g1 * g2 * g3 in G_33, find its shortest reflection word via BFS in visited!
g1_dm = gA
g2_dm = gB
B_num = np.array(B_sym.tolist(), dtype=complex)
P_orth_V = np.eye(6) - np.ones((6, 6)) / 6.0
word_inv = None
for idx_c in range(45):
    cand_g3 = refls_5_dm[idx_c] * gB * refls_5_dm[idx_c]
    prod3_dm = g1_dm * g2_dm * cand_g3
    inv_prod3_dm = H_V_inv_dm * dm_conj_transpose(prod3_dm) * H_V_dm
    inv_prod3_num5 = np.array(inv_prod3_dm.to_Matrix().evalf().tolist(), dtype=complex)
    inv_prod3_num6 = B_num @ inv_prod3_num5 @ P_orth_V[:5, :]
    target_key = tuple(unit_key_to_idx[tuple((round(x.real, 5), round(x.imag, 5)) for x in (inv_prod3_num6 @ unit_roots[idx]))] for idx in basis_root_idxs)
    if target_key in visited and len(visited[target_key][1]) <= 8:
        g3_dm = cand_g3
        _, word_inv = visited[target_key]
        break
assert word_inv is not None, "No short reflection word found!"
print(f"Found reflection factorization of (g1*g2*g3)^-1 of length {len(word_inv)} (word={word_inv}).")
assert len(word_inv) <= 8 and len(word_inv) % 2 == 0
# Pad to 8 reflections with pairs of generators (ensuring full generation!)
refl_list = [refls_5_dm[step_indices[g_i]] for g_i in word_inv]
pad_needed = (8 - len(word_inv)) // 2
for p_i in range(pad_needed):
    idx_pad = step_indices[(p_i + 2) % 6]
    refl_list.extend([refls_5_dm[idx_pad], refls_5_dm[idx_pad]])
g_r11 = [g1_dm, g2_dm, g3_dm] + refl_list
assert len(g_r11) == 11
check_tuple("r=11 in mu_3 * G_33 (SHARP MAX r, codim 1)", g_r11, expect_split=False)

print("\n=== [4] Symbolic Verification of Curve-Fibered 3-Fold Tangent-Graph & Equivariance Theorems ===")
# Verify: for W = Graph(L) subset V_+^* + V_-^* (dim 3 + 3),
# Omega_-(u_1, u_2, u_3) = det(L) * Omega_+(u_1, u_2, u_3).
L_entries = sp.symbols('l11 l12 l13 l21 l22 l23 l31 l32 l33')
L = sp.Matrix(3, 3, L_entries)
# Basis u_j = (e_j, L e_j) in C^6: columns of [I_3; L]
U = sp.Matrix.vstack(sp.eye(3), L)
# Pullback of Omega_+ = dx1 ^ dx2 ^ dx3 is det(top 3x3) = 1
# Pullback of Omega_- = dy1 ^ dy2 ^ dy3 is det(bottom 3x3) = det(L)
assert sp.simplify(U[:3, :].det() - 1) == 0
assert sp.simplify(U[3:, :].det() - L.det()) == 0
print("Verified: on W_x = Graph(L_x), phi^*(Omega_-) = det(L_x) * phi^*(Omega_+).")

# Verify mu_m-equivariance eigenvalue test for Weil 2n-folds:
# gamma^*(Omega_+) = zeta^n Omega_+, gamma^*(Omega_-) = conj(zeta)^n Omega_- = zeta^{-n} Omega_-.
# Orthogonality forced iff zeta^n != zeta^{-n} iff zeta^{2n} != 1!
for n_val in [2, 3]:
    for m_val, label in [(4, "Q(i), mu_4"), (6, "Q(sqrt(-3)), mu_6")]:
        z = sp.exp(2 * sp.pi * sp.I / m_val)
        same_eig = (sp.simplify(z**n_val - z**(-n_val)) == 0)
        print(f"  Weil {2*n_val}-fold (n={n_val}), {label}: zeta^n == conj(zeta)^n? {same_eig} -> {'SURVIVES' if same_eig else 'KILLED (orthogonal!)'}")
assert sp.simplify(sp.I**3 - (-sp.I)**3) != 0
assert sp.simplify((w_sym)**3 - (sp.conjugate(w_sym))**3) == 0
assert sp.simplify((-w_sym)**3 - (-sp.conjugate(w_sym))**3) == 0
print("\nALL ROUND 5 VERIFICATIONS PASSED WITH EXIT CODE 0.")
