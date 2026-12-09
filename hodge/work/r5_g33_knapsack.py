"""
Round 5 (Slot 1): Exhaustive Knapsack over ALL 120 conjugacy classes of mu_3 * G_33
for balanced (3, 3) NON-SPLIT Weil sixfolds with r >= 12 (targeting r = 14, 15)!
"""
import numpy as np
import sympy as sp
from sympy.polys.matrices import DomainMatrix
from itertools import combinations
from collections import deque

s3 = sp.sqrt(-3)
w_sym = sp.Rational(-1, 2) + sp.Rational(1, 2) * s3
w_num = np.exp(2j * np.pi / 3)
K_dom = sp.QQ.algebraic_field(s3)

def dm_from_mat(M):
    return DomainMatrix.from_Matrix(M).convert_to(K_dom)

def dm_conj_transpose(A_dm):
    return DomainMatrix.from_Matrix(A_dm.to_Matrix().H).convert_to(K_dom)

def build_g33_exact():
    roots_sym, roots_num = [], []
    for i in range(6):
        for j in range(i + 1, 6):
            v_n = np.zeros(6, dtype=complex)
            v_n[i], v_n[j] = 1.0 - w_num, -(1.0 - w_num)
            roots_num.append(v_n)
            v_s = [sp.Integer(0)] * 6
            v_s[i], v_s[j] = sp.expand(1 - w_sym), sp.expand(-(1 - w_sym))
            roots_sym.append(sp.Matrix(v_s))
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

B_sym = sp.Matrix([[1 if i == j else (-1 if i == 5 else 0) for j in range(5)] for i in range(6)])
H_V = B_sym.H * B_sym
H_V_dm = dm_from_mat(H_V)
H_V_inv_dm = H_V_dm.inv()
P_sym = sp.Matrix([[1 if i == j else 0 for j in range(6)] for i in range(5)])
I5_dm = dm_from_mat(sp.eye(5))
wI5_dm = dm_from_mat(w_sym * sp.eye(5))
w2I5_dm = dm_from_mat(sp.expand(w_sym**2) * sp.eye(5))

roots_num, roots_sym = build_g33_exact()
refls_5_sym = [(P_sym * refl_6_sym(v) * B_sym).applyfunc(sp.expand) for v in roots_sym]
refls_5_dm = [dm_from_mat(M) for M in refls_5_sym]
refls_5_num = [np.array(M.evalf().tolist(), dtype=complex) for M in refls_5_sym]

step_indices = []
for i in range(5):
    target = np.zeros(6, dtype=complex)
    target[i], target[i+1] = 1.0 - w_num, -(1.0 - w_num)
    for idx_r, v in enumerate(roots_num):
        if np.allclose(v, target):
            step_indices.append(idx_r)
            break
step_indices.append(15)

# BFS for 40 classes of G_33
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

basis_root_idxs, M_cols = [], []
for idx_u, u in enumerate(unit_roots):
    cand = np.column_stack(M_cols + [u]) if M_cols else u.reshape(-1, 1)
    if np.linalg.matrix_rank(cand) > len(M_cols):
        M_cols.append(u)
        basis_root_idxs.append(idx_u)
        if len(M_cols) == 5: break

refls_6_num = [np.eye(6, dtype=complex) - (1.0/3.0)*np.outer(v, np.conj(v)) for v in roots_num]
gen_perms = [[unit_key_to_idx[tuple((round(x.real, 5), round(x.imag, 5)) for x in (refls_6_num[idx_g] @ u))] for u in unit_roots] for idx_g in step_indices]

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

def mat_eigs_angles(M):
    eigs = np.linalg.eigvals(M)
    angles = []
    # Exact denominators of orders in mu_3 * G_33 divide 360 (1,2,3,4,5,6,9,10,12,15,18,30)
    allowed_q = [1, 2, 3, 4, 5, 6, 9, 10, 12, 15, 18, 30]
    for ev in eigs:
        ang = np.angle(ev) / (2 * np.pi)
        if ang < -1e-7: ang += 1.0
        if abs(ang) < 1e-7 or abs(ang - 1.0) < 1e-7: ang = 0.0
        best_frac = min((sp.Rational(p, q) for q in allowed_q for p in range(q)),
                        key=lambda f: abs(float(f) - ang))
        assert abs(float(best_frac) - ang) < 1e-5, f"Unrecognized angle {ang}"
        angles.append(best_frac)
    angles.sort()
    return tuple(angles)

def local_det_class(g_dm):
    A = g_dm - I5_dm
    _, pivs = A.rref()
    if len(pivs) == 0:
        return sp.Integer(1)
    W = A.extract(list(range(5)), list(pivs))
    G_W = dm_conj_transpose(W) * H_V_dm * W
    det_G = sp.simplify(K_dom.to_sympy(G_W.det()))
    g_inv = H_V_inv_dm * dm_conj_transpose(g_dm) * H_V_dm
    B = I5_dm - g_inv
    M_inv = G_W.inv() * dm_conj_transpose(W) * H_V_dm * B * W
    det_B = sp.simplify(K_dom.to_sympy(M_inv.det()))
    return sp.expand(det_G * det_B)

def inert_odd_primes(expr):
    expr = sp.expand(expr)
    a = sp.Rational(sp.re(expr))
    b = sp.Rational(sp.im(expr) / sp.sqrt(3))
    norm_val = a**2 + 3 * b**2
    f = sp.factorint(norm_val.p * norm_val.q)
    return tuple(sorted(p for p, e in f.items() if p % 3 == 2 and (e // 2) % 2 == 1))

# Collect all 119 non-identity classes of mu_3 * G_33
# Each class record: (scale_mod3, rk, age, det_mod6, odd_inert, angles, word)
# Note det(g) = exp(2*pi*i * sum(angles)) = exp(2*pi*i * (age mod 1))!
# Since det(g) is in mu_6, 6 * age (mod 6) is exact det_mod6!
scalings = [(0, I5_dm, 1.0), (1, wI5_dm, w_num), (2, w2I5_dm, w_num**2)]
# Deduplicate by (scale_mod3, rk, age, odd_inert) for knapsack!
types_map = {}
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
        # Check if any odd_p != () and != (2,)
        assert odd_p in ((), (2,)), f"Unexpected inert prime {odd_p}!"
        v2_par = 1 if odd_p == (2,) else 0
        key = (rk, age, det6, v2_par, s_mod3)
        if key not in types_map:
            types_map[key] = (ang, prod, sz)

print("=== ALL distinct (rk, age, det6, v2_par, scale) types with rk <= 4 ===")
for k, (ang, prod, sz) in sorted(types_map.items()):
    if k[0] <= 4:
        print(f"  rk={k[0]}, age={str(k[1]):4s}, det6={k[2]}, v2_par={k[3]}, scale=w^{k[4]} | ex: {[str(a) for a in ang]}")

# Knapsack for r >= 12!
# Notice the ONLY rk=1 element is the reflection (rk=1, age=1/2, det6=3, v2_par=0, scale=0)!
# Let k_refl be the number of reflections, and let the remaining (r - k_refl) elements have rk >= 2.
# Total rank = k_refl + sum_{non-refl} rk_i = 16.
# Since each non-refl has rk_i >= 2, sum_{non-refl} (rk_i - 1) = 16 - r <= 4 (for r >= 12)!
# So we just choose a multiset of non-refl types with sum (rk_i - 1) <= 4!
non_refl_types = sorted([k for k in types_map.keys() if k[0] >= 2])

solutions = []
def dfs(idx, rem_excess, chosen):
    # Check if current chosen + k_refl reflections is a valid non-split balanced tuple!
    sum_rk = sum(t[0] for t in chosen)
    k_refl = 16 - sum_rk
    r = k_refl + len(chosen)
    if k_refl >= 0 and r >= 12:
        total_age = sum(t[1] for t in chosen) + sp.Rational(k_refl, 2)
        total_det6 = (sum(t[2] for t in chosen) + 3 * k_refl) % 6
        total_v2 = sum(t[3] for t in chosen) % 2
        if total_age == 8 and total_det6 == 0 and total_v2 == 1:
            solutions.append((r, k_refl, list(chosen)))
    if rem_excess == 0:
        return
    for i in range(idx, len(non_refl_types)):
        t = non_refl_types[i]
        ex = t[0] - 1
        if ex <= rem_excess:
            chosen.append(t)
            dfs(i, rem_excess - ex, chosen)
            chosen.pop()

dfs(0, 4, [])
print(f"\n=== EXHAUSTIVE KNAPSACK RESULT FOR mu_3 * G_33 (r >= 12, balanced (3,3), NON-SPLIT) ===")
print(f"Total solutions found: {len(solutions)}")
for r, k_refl, chosen in sorted(solutions, key=lambda x: -x[0]):
    print(f"  r = {r} (dim M_{{0,{r}}} = {r-3}, fiber dim = {r-12}), k_refl = {k_refl}:")
    for t in chosen:
        ang, prod, _ = types_map[t]
        print(f"    rk={t[0]}, age={t[1]}, det6={t[2]}, v2={t[3]}, scale=w^{t[4]} | {[str(a) for a in ang]}")
