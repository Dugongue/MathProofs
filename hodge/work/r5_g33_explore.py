"""
Round 5 (Slot 1): Explicit Construction of G_33 (|G_33| = 51,840, d = 5, K = Q(sqrt(-3)))
and Exhaustive Search for Non-Split Weil Sixfold Families (r = 12..16).
"""
import numpy as np
from collections import deque
import sympy as sp
from sympy.combinatorics import Permutation, PermutationGroup

# Exact algebraic setup over K = Q(sqrt(-3))
# Let w = exp(2*pi*i/3) = (-1 + sqrt(-3))/2
w_sym = sp.Rational(-1, 2) + sp.Rational(1, 2) * sp.sqrt(-3)
w_num = np.exp(2j * np.pi / 3)

def build_g33_roots():
    """
    Build the 45 root lines of G_33 in V = {sum x_i = 0} subset C^6,
    with standard Hermitian form I_6 restricted to V.
    Type 1: e_i - e_j (1 <= i < j <= 6), norm^2 = 2 (15 lines)
    Type 2: vectors with two 1's, two w's, two w^2's, norm^2 = 6 (30 lines up to {1, w, w^2})
    """
    roots_num = []
    roots_sym = []
    # Type 1: (1 - w)(e_i - e_j), norm^2 = 6 (15 lines)
    for i in range(6):
        for j in range(i + 1, 6):
            v_n = np.zeros(6, dtype=complex)
            v_n[i] = 1.0 - w_num
            v_n[j] = -(1.0 - w_num)
            roots_num.append(v_n)
            v_s = [sp.Integer(0)] * 6
            v_s[i] = sp.simplify(1 - w_sym)
            v_s[j] = sp.simplify(-(1 - w_sym))
            roots_sym.append(sp.Matrix(v_s))
    # Type 2: fix coord 0 to be 1 (kills the {1, w, w^2} scaling!)
    # Remaining 5 coords: one 1, two w's, two w^2's -> 5 * C(4,2) = 30 vectors!
    for i1 in range(1, 6):
        rem = [k for k in range(1, 6) if k != i1]
        from itertools import combinations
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
                    v_s[k] = sp.simplify(w_sym**2)
            roots_num.append(v_n)
            roots_sym.append(sp.Matrix(v_s))
    return roots_num, roots_sym

def reflection_num(v):
    """Order-2 unitary reflection R_v(x) = x - 2 <x, v>/<v, v> v."""
    norm2 = np.vdot(v, v).real
    return np.eye(6, dtype=complex) - 2.0 * np.outer(v, np.conj(v)) / norm2

def reflection_sym(v):
    """Exact SymPy reflection matrix on C^6."""
    norm2 = sum(sp.simplify(x * sp.conjugate(x)) for x in v)
    v_dag = sp.Matrix([[sp.conjugate(x) for x in v]])
    return sp.eye(6) - sp.Rational(2) / norm2 * (v * v_dag)

def canonical_line_key(v):
    """Canonical key for a projective line C*v (numeric, rounded)."""
    idx = np.argmax(np.abs(v) > 1e-6)
    u = v / v[idx]
    return tuple((round(x.real, 5), round(x.imag, 5)) for x in u)

def canonical_vec_key(v):
    """Canonical key for a vector v (numeric, rounded)."""
    return tuple((round(x.real, 5), round(x.imag, 5)) for x in v)

print("=== [1] Constructing G_33 and verifying order 51,840 ===")
roots_num, roots_sym = build_g33_roots()
print(f"Number of root lines constructed: {len(roots_num)}")

# Normalize roots to unit norm for checking closure of the 270 roots (45 lines * 6 units)
unit_roots = []
unit_key_to_idx = {}
mu6 = [1, -1, w_num, -w_num, w_num**2, -w_num**2]
for v in roots_num:
    vn = v / np.linalg.norm(v)
    for z in mu6:
        zv = z * vn
        k = canonical_vec_key(zv)
        if k not in unit_key_to_idx:
            unit_key_to_idx[k] = len(unit_roots)
            unit_roots.append(zv)
print(f"Number of unit roots (45 * 6 = 270): {len(unit_roots)}")

# Build reflections and verify they preserve the 270 unit roots!
refls_num = [reflection_num(v) for v in roots_num]
perms = []
for idx_r, R in enumerate(refls_num):
    p = []
    for u in unit_roots:
        Ru = R @ u
        k = canonical_vec_key(Ru)
        assert k in unit_key_to_idx, f"Reflection {idx_r} does not preserve root system!"
        p.append(unit_key_to_idx[k])
    perms.append(Permutation(p))

# Check group order via SymPy Schreier-Sims
# Pick a generating set: e_1-e_2, e_2-e_3, e_3-e_4, e_4-e_5, e_5-e_6, and first Type-2 root
gen_indices = [0, 5, 9, 12, 14, 15]  # let's check which indices are e_i - e_{i+1}
# Better: find exact indices of e_i - e_{i+1}
step_indices = []
for i in range(5):
    target = np.zeros(6, dtype=complex)
    target[i] = 1.0 - w_num
    target[i+1] = -(1.0 - w_num)
    for idx_r, v in enumerate(roots_num):
        if np.allclose(v, target):
            step_indices.append(idx_r)
            break
step_indices.append(15) # first Type 2 root

G_perm = PermutationGroup([perms[i] for i in step_indices])
order_G = G_perm.order()
print(f"Verified |G_33| via faithful 270-root Schreier-Sims = {order_G} (expected 51840)")
assert order_G == 51840

# Check if all 45 reflections are in G_perm
for idx_r, p in enumerate(perms):
    assert G_perm.contains(p), f"Reflection {idx_r} not in G_perm!"
print("All 45 reflections confirmed inside G_33.")

# Check center and traces!
# Let's enumerate all 51,840 elements? Even faster: use SymPy's conjugacy_classes() on G_perm?
# Wait: 51,840 is small enough that BFS with 5x5 matrices takes ~1-2 seconds, OR we can map permutations <-> matrices!
# Let's check how fast BFS on 51,840 matrices or conjugacy classes via SymPy is!
# Actually, let's build a 5x5 basis of V = {sum x_i = 0} and do BFS or conjugacy_classes_representatives!
print("\n=== [2] Computing all conjugacy classes of G_33 ===")
# Project from C^6 to V (dim 5) using an orthonormal basis B_orth (6x5) for fast numeric eigenvalues,
# and also exact basis B_sym (6x5) for exact SymPy invariants.
B_sym = sp.Matrix([[1 if i == j else (-1 if i == 5 else 0) for j in range(5)] for i in range(6)])
# Gram matrix H_V = B_sym^H B_sym = I_5 + J_5
H_V = B_sym.H * B_sym
print(f"det(H_V) = {H_V.det()} (in Q(sqrt(-3)): 6 = 2*3, non-norm!)")

# Orthonormal basis of V (numeric)
Q_orth, _ = np.linalg.qr(np.array(B_sym.tolist(), dtype=complex))
refls_5 = [Q_orth.conj().T @ R @ Q_orth for R in refls_num]

# Map perm -> 5x5 matrix by BFS from generators? Wait: 51,840 is only ~50k elements!
# Let's do a fast BFS on the 270-element permutations (or just use G_perm.conjugacy_classes_representatives()!)
# Wait: SymPy's conjugacy_classes_representatives() on a degree-270 group of order 51840 might be slow.
# Let's check BFS on 5x5 matrices (using a hash of the first 2 columns of the 270-root permutation, or matrix hash)!
# Even faster: a matrix in G_33 is UNIQUELY determined by its action on a basis of 5 roots!
# Pick 5 linearly independent unit roots
basis_root_idxs = []
M_cols = []
for idx_u, u in enumerate(unit_roots):
    cand = np.column_stack(M_cols + [u]) if M_cols else u.reshape(-1, 1)
    if np.linalg.matrix_rank(cand) > len(M_cols):
        M_cols.append(u)
        basis_root_idxs.append(idx_u)
        if len(M_cols) == 5:
            break

# Precompute generator permutations on 270 roots
gen_perms_list = [perms[i].array_form for i in step_indices]
gen_mats_5 = [refls_5[i] for i in step_indices]

def perm_key(p_arr):
    return tuple(p_arr[i] for i in basis_root_idxs)

# BFS over all 51,840 elements using compact permutation arrays!
id_arr = list(range(270))
visited = {perm_key(id_arr): (id_arr, np.eye(5, dtype=complex))}
queue = deque([perm_key(id_arr)])

while queue:
    k = queue.popleft()
    p_arr, M = visited[k]
    for gp, gM in zip(gen_perms_list, gen_mats_5):
        # compose: new_p[i] = gp[p_arr[i]]
        np_arr = [gp[x] for x in p_arr]
        nk = perm_key(np_arr)
        if nk not in visited:
            visited[nk] = (np_arr, gM @ M)
            queue.append(nk)

print(f"BFS enumerated {len(visited)} elements (expected 51840).")
assert len(visited) == 51840

# Group by conjugacy class! First bucket by (order, sorted eigenvalues) -> very fine invariant!
# Even better: compute exact conjugacy classes by conjugating each unvisited element by generators!
unvisited = set(visited.keys())
classes = []
while unvisited:
    seed = next(iter(unvisited))
    # BFS of conjugacy class of seed
    cls_set = {seed}
    c_queue = deque([seed])
    while c_queue:
        ck = c_queue.popleft()
        cp, _ = visited[ck]
        for gp in gen_perms_list:
            # Since each generator is an involution (order 2), gp^{-1} = gp!
            # conj[i] = gp[cp[gp[i]]]
            conj_p = [gp[cp[gp[i]]] for i in range(270)]
            conj_k = perm_key(conj_p)
            if conj_k not in cls_set:
                cls_set.add(conj_k)
                c_queue.append(conj_k)
    unvisited -= cls_set
    classes.append((seed, len(cls_set)))

print(f"Total conjugacy classes of G_33: {len(classes)}")

# Analyze every conjugacy class!
def eigs_info(M):
    eigs = np.linalg.eigvals(M)
    # convert to angles in [0, 1)
    angles = []
    for ev in eigs:
        ang = np.angle(ev) / (2 * np.pi)
        if ang < -1e-7:
            ang += 1.0
        if abs(ang) < 1e-7 or abs(ang - 1.0) < 1e-7:
            ang = 0.0
        # snap to fraction with denom <= 24
        best_frac = min((sp.Rational(p, q) for q in range(1, 25) for p in range(q)),
                        key=lambda f: abs(float(f) - ang))
        assert abs(float(best_frac) - ang) < 1e-5, f"Unrecognized angle {ang}"
        angles.append(best_frac)
    angles.sort()
    rk = sum(1 for a in angles if a != 0)
    age = sum(angles)
    age_inv = sum((1 - a) if a != 0 else 0 for a in angles)
    tr = np.trace(M)
    det = np.linalg.det(M)
    # order = lcm of denominators
    order = sp.ilcm(*[a.q for a in angles]) if angles else 1
    return order, rk, age, age_inv, angles, tr, det

print("\nClass | Size  | Ord | Rk | Age  | Age^-1 | Trace (approx)        | Eigenvalue angles")
print("-" * 95)
non_real_count = 0
class_records = []
for idx_c, (seed, sz) in enumerate(sorted(classes, key=lambda x: (eigs_info(visited[x[0]][1])[1], eigs_info(visited[x[0]][1])[0], x[1]))):
    M = visited[seed][1]
    order, rk, age, age_inv, angles, tr, det = eigs_info(M)
    is_real_tr = abs(tr.imag) < 1e-5
    if not is_real_tr:
        non_real_count += 1
    class_records.append((idx_c, seed, sz, order, rk, age, age_inv, angles, tr, det))
    print(f"{idx_c:5d} | {sz:5d} | {order:3d} | {rk:2d} | {str(age):4s} | {str(age_inv):6s} | {tr.real:+.3f}{tr.imag:+.3f}i | {[str(a) for a in angles]}")

print(f"\nNumber of conjugacy classes with non-real trace: {non_real_count}")
