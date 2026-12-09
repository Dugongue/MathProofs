"""
Round 5 (Slot 1): Exact DomainMatrix Parabolic Discriminant for G_33 (d = 5, K = Q(sqrt(-3)))
- Tests r = 16, 15, 14, and computes exact local determinant for ALL 40 conjugacy classes of G_33!
"""
import numpy as np
import sympy as sp
from sympy.polys.matrices import DomainMatrix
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
    """Exact conjugate transpose of a DomainMatrix over Q(sqrt(-3))."""
    M = A_dm.to_Matrix().H
    return DomainMatrix.from_Matrix(M).convert_to(K_dom)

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
    roots_sym = []
    roots_num = []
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
            v_n[0] = 1.0
            v_n[i1] = 1.0
            v_s[0] = sp.Integer(1)
            v_s[i1] = sp.Integer(1)
            for k in rem:
                if k in pair_w:
                    v_n[k] = w_num
                    v_s[k] = w_sym
                else:
                    v_n[k] = w_num**2
                    v_s[k] = sp.expand(w_sym**2)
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

roots_num, roots_sym = build_g33_exact()
refls_5_sym = [(P_sym * refl_6_sym(v) * B_sym).applyfunc(sp.expand) for v in roots_sym]
refls_5_dm = [dm_from_mat(M) for M in refls_5_sym]
refls_5_num = [np.array(M.evalf().tolist(), dtype=complex) for M in refls_5_sym]

I5_dm = dm_from_mat(sp.eye(5))

def compute_H_par_dm(g_dm_list):
    r = len(g_dm_list)
    d = 5
    h = [I5_dm]
    for g in g_dm_list:
        h.append(h[-1] * g)
    assert h[-1] == I5_dm, "Product != I_5!"

    tilde_g = []
    for j in range(r):
        hj_inv = H_V_inv_dm * dm_conj_transpose(h[j]) * H_V_dm
        tilde_g.append(h[j] * g_dm_list[j] * hj_inv)

    W_bases = []
    inv_M = []
    dims = []
    for j in range(r):
        A = tilde_g[j] - I5_dm
        # Columnspace via rref
        _, pivs = A.rref()
        rk = len(pivs)
        dims.append(rk)
        W_j = A.extract(list(range(d)), list(pivs))
        W_bases.append(W_j)
        G_j = dm_conj_transpose(W_j) * H_V_dm * W_j
        M_j = G_j.inv() * dm_conj_transpose(W_j) * H_V_dm * A * W_j
        inv_M.append(M_j.inv())

    total_dim = sum(dims)
    # Build Omega as a SymPy Matrix then convert to DomainMatrix
    Omega_blocks = [[None]*r for _ in range(r)]
    for j in range(r):
        for k in range(r):
            if j < k:
                blk = dm_conj_transpose(W_bases[j]) * H_V_dm * W_bases[k]
            elif j == k:
                G_j = dm_conj_transpose(W_bases[j]) * H_V_dm * W_bases[j]
                blk = -(dm_conj_transpose(inv_M[j]) * G_j)
            else:
                blk = DomainMatrix.zeros((dims[j], dims[k]), K_dom)
            Omega_blocks[j][k] = blk

    # Stack Omega
    row_dms = []
    for j in range(r):
        row_dm = Omega_blocks[j][0]
        for k in range(1, r):
            row_dm = row_dm.hstack(Omega_blocks[j][k])
        row_dms.append(row_dm)
    Omega_dm = row_dms[0]
    for j in range(1, r):
        Omega_dm = Omega_dm.vstack(row_dms[j])

    big_W_dm = W_bases[0]
    for j in range(1, r):
        big_W_dm = big_W_dm.hstack(W_bases[j])

    ker_dm = big_W_dm.nullspace().transpose() # total_dim x (total_dim - 5)
    Omega_ker = dm_conj_transpose(ker_dm) * Omega_dm * ker_dm
    assert Omega_ker + dm_conj_transpose(Omega_ker) == DomainMatrix.zeros(Omega_ker.shape, K_dom)

    s3_K = K_dom.from_sympy(s3)
    H_big = Omega_ker.scalarmul(s3_K)
    assert H_big - dm_conj_transpose(H_big) == DomainMatrix.zeros(H_big.shape, K_dom)

    rk_H = H_big.rank()
    _, piv_cols = H_big.rref()
    assert len(piv_cols) == rk_H
    H_par = H_big.extract(list(piv_cols), list(piv_cols))
    det_H_par = sp.simplify(K_dom.to_sympy(H_par.det()))

    H_par_num = np.array(H_par.to_Matrix().evalf().tolist(), dtype=complex)
    H_par_num = 0.5 * (H_par_num + H_par_num.conj().T)
    eigs = np.linalg.eigvalsh(H_par_num)
    pos = int(np.sum(eigs > 1e-7))
    neg = int(np.sum(eigs < -1e-7))
    return rk_H, (pos, neg), det_H_par

def local_det_class(g_dm):
    """
    Compute exact local Hermitian determinant for g in G_33:
    Let W = Im(g - I_5). Let G_W = W^H H_V W, M = (g - I_5)|_W.
    Note: the local diagonal block in H_par is -s3 * (M^{-1})^H G_W.
    Wait: det(G_W) * det(I - g^{-1}|_W) is the Master Local-to-Global factor!
    Wait: det(I - g^{-1}|_W) might lie in K = Q(sqrt(-3)) (not always Q!).
    Its norm or product over all j is in Q. Let's return exact (det(G_W), det(I - g^{-1}|_W), product).
    """
    A = g_dm - I5_dm
    _, pivs = A.rref()
    rk = len(pivs)
    if rk == 0:
        return sp.Integer(1), sp.Integer(1), sp.Integer(1)
    W = A.extract(list(range(5)), list(pivs))
    G_W = dm_conj_transpose(W) * H_V_dm * W
    det_G = sp.simplify(K_dom.to_sympy(G_W.det()))
    # g^{-1} = H_V^{-1} g^H H_V
    g_inv = H_V_inv_dm * dm_conj_transpose(g_dm) * H_V_dm
    B = I5_dm - g_inv
    M_inv = G_W.inv() * dm_conj_transpose(W) * H_V_dm * B * W
    det_B = sp.simplify(K_dom.to_sympy(M_inv.det()))
    return det_G, det_B, sp.expand(det_G * det_B)

# Find step_indices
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

def mat_rank_num(M):
    return int(np.sum(np.linalg.svd(M - np.eye(5), compute_uv=False) > 1e-6))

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

rk2_words = {}
for i in range(45):
    for j in range(i + 1, 45):
        M = refls_5_num[i] @ refls_5_num[j]
        ang = mat_eigs_angles(M)
        if ang not in rk2_words:
            rk2_words[ang] = (i, j)

rk3_words = {}
rng = random.Random(42)
for _ in range(5000):
    i, j, k = rng.sample(range(45), 3)
    M = refls_5_num[i] @ refls_5_num[j] @ refls_5_num[k]
    if mat_rank_num(M) == 3:
        ang = mat_eigs_angles(M)
        if ang not in rk3_words:
            rk3_words[ang] = (i, j, k)

def test_tuple(name, g_list):
    rk_H, sig, det_H = compute_H_par_dm(g_list)
    is_n, sqf = is_norm_Q_sqrt_m3(-det_H)
    status = "SPLIT (d = -1)" if is_n else f"NON-SPLIT (d = {-sqf} mod N(K^x))"
    print(f"{name}:")
    print(f"  dim H^1_par = {rk_H}, signature = {sig}, exact det(H_par) = {det_H} -> {status}")

print("=== [1] Testing r = 16, 15, 14 in G_33 ===")
g_r16 = []
for idx in step_indices + [16, 17]:
    g_r16.extend([refls_5_dm[idx], refls_5_dm[idx]])
test_tuple("r=16 (16 refls)", g_r16)

for ang, (i, j) in sorted(rk2_words.items()):
    g1 = refls_5_dm[i] * refls_5_dm[j]
    g_list = [g1, refls_5_dm[j], refls_5_dm[i]]
    for idx in step_indices:
        g_list.extend([refls_5_dm[idx], refls_5_dm[idx]])
    test_tuple(f"r=15 (rk2 {[str(a) for a in ang]} + 14 refls)", g_list)

for ang, (i, j, k) in sorted(rk3_words.items()):
    g1 = refls_5_dm[i] * refls_5_dm[j] * refls_5_dm[k]
    pairs_to_use = [step_indices[5], step_indices[0], step_indices[1], step_indices[2], step_indices[3]]
    for p_idx in range(5):
        if pairs_to_use[p_idx] in (i, j, k) and step_indices[4] not in pairs_to_use:
            pairs_to_use[p_idx] = step_indices[4]
            break
    g_list = [g1, refls_5_dm[k], refls_5_dm[j], refls_5_dm[i]]
    for idx in pairs_to_use:
        g_list.extend([refls_5_dm[idx], refls_5_dm[idx]])
    test_tuple(f"r=14 (rk3 {[str(a) for a in ang]}, age={sum(ang)} + 13 refls)", g_list)

print("\n=== [2] Checking ALL 40 conjugacy classes of G_33 for local determinant mod N(K^x) ===")
# Quick BFS using unit roots to get one word for each of the 40 classes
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

basis_root_idxs = []
M_cols = []
for idx_u, u in enumerate(unit_roots):
    cand = np.column_stack(M_cols + [u]) if M_cols else u.reshape(-1, 1)
    if np.linalg.matrix_rank(cand) > len(M_cols):
        M_cols.append(u)
        basis_root_idxs.append(idx_u)
        if len(M_cols) == 5:
            break

refls_6_num = [np.eye(6, dtype=complex) - (1.0/3.0)*np.outer(v, np.conj(v)) for v in roots_num]
gen_perms = []
for idx_g in step_indices:
    R = refls_6_num[idx_g]
    p = [unit_key_to_idx[tuple((round(x.real, 5), round(x.imag, 5)) for x in (R @ u))] for u in unit_roots]
    gen_perms.append(p)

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

print(f"Checking exact local determinant for all {len(class_words)} conjugacy classes:")
print("Rk | Age  | Size  | det(G_W) mod N | det(I-g^-1) | Norm(det_loc) inert part | Angles")
print("-" * 100)
non_norm_classes = []
for word, sz in class_words:
    g_dm = I5_dm
    g_num = np.eye(5, dtype=complex)
    for g_i in word:
        g_dm = refls_5_dm[step_indices[g_i]] * g_dm
        g_num = refls_5_num[step_indices[g_i]] @ g_num
    ang = mat_eigs_angles(g_num)
    rk = sum(1 for a in ang if a != 0)
    age = sum(ang)
    det_G, det_B, prod = local_det_class(g_dm)
    # Check norm of prod in Q(sqrt(-3)): if prod = a + b*sqrt(-3), N(prod) = a^2 + 3b^2 in N(K^x)!
    # Wait: what matters is prod itself as a class in K^x / N(K^x) (when real, check inert primes!).
    # Wait: if prod is NOT real (say prod = c * (-w) or c * sqrt(-3)), we can see its exact expression!
    is_real = (sp.im(prod) == 0)
    if is_real:
        is_n, sqf = is_norm_Q_sqrt_m3(prod)
        tag = f"REAL sqf={sqf}"
        if not is_n:
            non_norm_classes.append((rk, age, sz, prod, ang, word))
    else:
        # Factor out sqrt(-3) or w to see the rational inert part!
        # Compute prod / (prod_conj) or just check |prod|^2 = N(prod) is always a norm,
        # wait: if prod = q * u where u in K^x, wait: ANY element of K^x has u * conj(u) in N(K^x)!
        # Only REAL elements (or products of conjugate pairs!) give the global determinant in Q^x / N(K^x)!
        # Let's check prod * (1/sqrt(-3)) if purely imaginary, or just print prod!
        tag = f"COMPLEX: {prod}"
        non_norm_classes.append((rk, age, sz, prod, ang, word))
    if rk <= 3 or (is_real and not is_n) or (not is_real):
        print(f"{rk:2d} | {str(age):4s} | {sz:5d} | {str(det_G):14s} | {str(det_B):22s} | {tag:28s} | {[str(a) for a in ang]}")
