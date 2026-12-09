"""
Round 5 (Slot 1): Exhaustive 40-class scan of G_33 AND 120-class scan of mu_3 * G_33
for ALL possible non-split Weil sixfold tuples (r >= 12)!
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

def is_norm_Q_sqrt_m3(q_rat):
    q = sp.Rational(q_rat)
    assert q != 0
    sign = -1 if q < 0 else 1
    num = abs(q.p)
    den = q.q
    f = sp.factorint(num * den)
    inert_part = 1
    for p, e in f.items():
        if p % 3 == 2 and (e % 2 == 1):
            inert_part *= p
    return (sign == 1 and inert_part == 1), sign * inert_part

def build_g33_exact():
    roots_sym, roots_num = [], []
    for i in range(6):
        for j in range(i + 1, 6):
            v_n = np.zeros(6, dtype=complex)
            v_n[i] = 1.0 - w_num
            v_n[j] = -(1.0 - w_num)
            roots_num.append(v_n)
            v_s = [sp.Integer(0)] * 6
            v_s[i] = sp.expand(1 - w_sym)
            v_s[j] = sp.expand(-(1 - w_sym))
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
    target[i] = 1.0 - w_num
    target[i+1] = -(1.0 - w_num)
    for idx_r, v in enumerate(roots_num):
        if np.allclose(v, target):
            step_indices.append(idx_r)
            break
step_indices.append(15)

# BFS for 40 classes of G_33
unit_roots = []
unit_key_to_idx = {}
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
        if len(M_cols) == 5:
            break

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
    for ev in eigs:
        ang = np.angle(ev) / (2 * np.pi)
        if ang < -1e-7: ang += 1.0
        if abs(ang) < 1e-7 or abs(ang - 1.0) < 1e-7: ang = 0.0
        best_frac = min((sp.Rational(p, q) for q in range(1, 25) for p in range(q)),
                        key=lambda f: abs(float(f) - ang))
        angles.append(best_frac)
    angles.sort()
    return tuple(angles)

def local_det_class(g_dm):
    A = g_dm - I5_dm
    _, pivs = A.rref()
    rk = len(pivs)
    if rk == 0:
        return sp.Integer(1), sp.Integer(1), sp.Integer(1)
    W = A.extract(list(range(5)), list(pivs))
    G_W = dm_conj_transpose(W) * H_V_dm * W
    det_G = sp.simplify(K_dom.to_sympy(G_W.det()))
    g_inv = H_V_inv_dm * dm_conj_transpose(g_dm) * H_V_dm
    B = I5_dm - g_inv
    M_inv = G_W.inv() * dm_conj_transpose(W) * H_V_dm * B * W
    det_B = sp.simplify(K_dom.to_sympy(M_inv.det()))
    return det_G, det_B, sp.expand(det_G * det_B)

print("=== Scanning ALL 120 conjugacy classes of mu_3 * G_33 for non-norm inert primes ===")
# Check inert part of norm-like rational factor!
# For prod = a + b*sqrt(-3), factor out content (gcd of rational a, b)!
# Even better: prod = q * (u + v*sqrt(-3)) where gcd(u, v) = 1? No, check the exact valuation at every inert prime p == 2 (mod 3)!
# In Z[w], an inert prime p == 2 (mod 3) stays prime, so v_p(a + b*w) = min(v_p(a), v_p(b))!
# And a rational norm has EVEN v_p for every inert prime p == 2 (mod 3)!
# Wait: for prod in K^x, its class in K^x / (K^x)^2? No, in Q^x / N(K^x), the product of all local_det_class(g_j)
# is in Q^x (up to a power of sqrt(-3)), and v_p(prod_all) = sum_j v_p(local_det(g_j))!
# Because p is INERT in K = Q(sqrt(-3)), v_p(x * y) = v_p(x) + v_p(y) is ADDITIVE on ALL of K^x!!
# THAT'S AN EXACT ADDITIVE VALUATION v_p: K^x -> Z FOR EVERY INERT PRIME p == 2 (mod 3)!!

def inert_odd_primes(expr):
    """
    For expr = a + b*sqrt(-3) in K^x, compute all inert primes p == 2 (mod 3)
    with ODD p-adic valuation v_p(expr) = min(v_p(a), v_p(b)) (note: for p=2, Z[w] has (1+sqrt(-3))/2,
    so express in Z[w] basis: expr = c + d*w, where c = a + b, d = 2b; then v_p(c + d*w) = min(v_p(c), v_p(d))
    is EXACT for ALL inert primes including p = 2!).
    """
    expr = sp.expand(expr)
    a = sp.Rational(sp.re(expr))
    b = sp.Rational(sp.im(expr) / sp.sqrt(3))
    # expr = a + b*sqrt(-3) = (a + b) + 2*b*w
    c = a + b
    d = 2 * b
    # Compute N(expr) = a^2 + 3*b^2 = c^2 - c*d + d^2 in Q^x
    # Since p is inert, v_p(N(expr)) = 2 * v_p(expr)!
    # Wait: that's SO clean! v_p(expr) = (1/2) * v_p(a^2 + 3*b^2)!!
    norm_val = a**2 + 3 * b**2
    assert norm_val > 0
    num = norm_val.p
    den = norm_val.q
    f = sp.factorint(num * den)
    odd_inert = []
    for p, e in f.items():
        if p % 3 == 2:
            assert e % 2 == 0, f"Inert prime {p} has odd exponent {e} in norm {norm_val}!"
            vp = e // 2
            if vp % 2 == 1:
                odd_inert.append(p)
    return odd_inert

scalings = [(1, I5_dm, 1.0), ("w", wI5_dm, w_num), ("w^2", w2I5_dm, w_num**2)]
hits = []
for word, sz in class_words:
    g_dm_base = I5_dm
    g_num_base = np.eye(5, dtype=complex)
    for g_i in word:
        g_dm_base = refls_5_dm[step_indices[g_i]] * g_dm_base
        g_num_base = refls_5_num[step_indices[g_i]] @ g_num_base
    for s_name, s_dm, s_num in scalings:
        g_dm = s_dm * g_dm_base
        g_num = s_num * g_num_base
        ang = mat_eigs_angles(g_num)
        rk = sum(1 for a in ang if a != 0)
        age = sum(ang)
        det_G, det_B, prod = local_det_class(g_dm)
        odd_p = inert_odd_primes(prod)
        if odd_p:
            hits.append((s_name, rk, age, sz, odd_p, prod, ang, word))

print(f"Total classes in mu_3 * G_33 (out of 120) with ODD inert prime valuation: {len(hits)}")
print("Scale | Rk | Age  | Size  | Odd inert p | prod                  | Angles")
print("-" * 105)
for s_name, rk, age, sz, odd_p, prod, ang, word in sorted(hits, key=lambda x: (x[1], x[2], str(x[0]))):
    print(f"{str(s_name):5s} | {rk:2d} | {str(age):4s} | {sz:5d} | {str(odd_p):11s} | {str(prod):21s} | {[str(a) for a in ang]}")
