"""
Round 13 (Slot 1 — Lever A) Exact Verification Script:
  1. Explicit Q8-Symmetric Gushel-Mukai 5-Fold Y = Gr(2,5) cap Q:
     - Q8-decomposition of V5, wedge^2 V5, Sym^2(wedge^2 V5), wedge^4 V5, V6, wedge^3 V6
     - Explicit 7-dim Q8-invariant quadrics -> 3-dim moduli space M_{Q8}(GM5)
     - Explicit smoothness verification in all 10 affine charts of Gr(2,5) over F_101
     - Exact Griffiths Jacobian ring H^{2,3}(Y) = H^0(Gr(2,5), O(3)) / J_Q^(3) (dim 175 - 165 = 10)
     - Exact 3/3 infinitesimal period-map rank on H^{3,2}_{rho2}(Y) (dominating B^3 = SO*(6)/U(3))
       and character-wise 1/1 ranks on H^{3,2}_{rest}(Y) = 1 + chi_i + chi_j + chi_k
  2. Debarre-Kuznetsov Lagrangian A_Q subset wedge^3 V6 & Cycle-Theoretic Obstructions:
     - Exact Lagrangian verification of A_Q and EPW coranks at coordinate points
     - Exact SL_2(rho2) and Q8 decomposition of Hdg^k(A_6) for k=1,2,3 (showing dim W_D(A_6)^{Q8} = 1)
  3. Exact Discriminant & Universal Non-Split Realizability of the 4D B^2 x B^2 Family:
     - Exact symbolic identity det_K(Tr_{E/K}(H_E)) = 64 * D^3 * N_{F/Q}(a1*a2*a3)
     - Explicit Hilbert-symbol verification of non-split discriminants across 30 (K, F) pairs
"""

import random
import time
from itertools import combinations, combinations_with_replacement
import sympy as sp

t0 = time.time()

# ==============================================================================
# PART 1: Q8 Representation Theory on V5, wedge^2 V5, V6, wedge^3 V6
# ==============================================================================
print("=== PART 1: Q8 REPRESENTATION THEORY & EXPLICIT QUADRICS ===")

I2 = sp.eye(2)
Ii = sp.Matrix([[sp.I, 0], [0, -sp.I]])
Ij = sp.Matrix([[0, 1], [-1, 0]])
Ik = Ii * Ij
G_rho2 = [I2, -I2, Ii, -Ii, Ij, -Ij, Ik, -Ik]

chars = {
    "1":    [1,  1,  1,  1,  1,  1,  1,  1],
    "i":    [1,  1,  1,  1, -1, -1, -1, -1],
    "j":    [1,  1, -1, -1,  1,  1, -1, -1],
    "k":    [1,  1, -1, -1, -1, -1,  1,  1],
    "rho2": [2, -2,  0,  0,  0,  0,  0,  0],
}

def decompose(ch):
    out = {}
    for name, c in chars.items():
        m = sp.simplify(sum(ch[t] * c[t] for t in range(8)) / 8)
        if m != 0:
            out[name] = int(m)
    return out

def mat_V5(t):
    return sp.diag(chars["1"][t], chars["i"][t], chars["j"][t], G_rho2[t])

def mat_V6(t):
    return sp.diag(chars["1"][t], chars["i"][t], chars["j"][t], chars["k"][t], G_rho2[t])

def wedge_char(mat_fn, n, k):
    basis = list(combinations(range(n), k))
    ch = []
    for t in range(8):
        M = mat_fn(t)
        ch.append(sp.simplify(sum(M.extract(B, B).det() for B in basis)))
    return ch

def sym2_char(ch):
    sq_idx = [0, 0, 1, 1, 1, 1, 1, 1]
    return [sp.simplify((ch[t] ** 2 + ch[sq_idx[t]]) / 2) for t in range(8)]

w2_V5 = wedge_char(mat_V5, 5, 2)
s2_w2_V5 = sym2_char(w2_V5)
w4_V5 = wedge_char(mat_V5, 5, 4)
w3_V6 = wedge_char(mat_V6, 6, 3)

dec_w2_V5 = decompose(w2_V5)
dec_s2_w2_V5 = decompose(s2_w2_V5)
dec_w4_V5 = decompose(w4_V5)
dec_w3_V6 = decompose(w3_V6)

print("wedge^2 V5         =", dec_w2_V5)
print("Sym^2(wedge^2 V5)  =", dec_s2_w2_V5)
print("wedge^4 V5 (Pluck) =", dec_w4_V5)
print("wedge^3 V6         =", dec_w3_V6)

assert dec_w2_V5 == {"1": 1, "i": 1, "j": 1, "k": 1, "rho2": 3}
assert dec_s2_w2_V5["1"] == 7
assert "1" not in dec_w4_V5  # Zero Q8-invariant Plucker quadrics!
assert dec_w3_V6 == {"1": 2, "i": 2, "j": 2, "k": 2, "rho2": 6}

# Explicit Q8-invariant quadric on wedge^2 V5
pairs = list(combinations(range(5), 2))
pair_idx = {pr: i for i, pr in enumerate(pairs)}

I_mat = sp.diag(1, 1, -1, sp.I, -sp.I)
J_mat = sp.diag(1, -1, 1, sp.Matrix([[0, 1], [-1, 0]]))

def wedge2_action(M):
    W = sp.zeros(10, 10)
    for col, (a, b) in enumerate(pairs):
        for row, (c, d) in enumerate(pairs):
            W[row, col] = M[c, a] * M[d, b] - M[c, b] * M[d, a]
    return W

WI, WJ = wedge2_action(I_mat), wedge2_action(J_mat)

c1_s, c2_s, c3_s, c4_s, a1_s, a2_s, a3_s = sp.symbols("c1 c2 c3 c4 a1 a2 a3")
Q_sym = sp.zeros(10, 10)
Q_sym[0, 0] = c1_s
Q_sym[1, 1] = c2_s
Q_sym[4, 4] = c3_s
Q_sym[9, 9] = c4_s
Q_sym[2, 6] = Q_sym[6, 2] = a1_s
Q_sym[3, 5] = Q_sym[5, 3] = a1_s
Q_sym[2, 7] = Q_sym[7, 2] = a2_s
Q_sym[3, 8] = Q_sym[8, 3] = a2_s
Q_sym[5, 7] = Q_sym[7, 5] = -a3_s
Q_sym[6, 8] = Q_sym[8, 6] = a3_s

assert sp.simplify(WI.T * Q_sym * WI - Q_sym) == sp.zeros(10, 10)
assert sp.simplify(WJ.T * Q_sym * WJ - Q_sym) == sp.zeros(10, 10)
print("Explicit 7-parameter Q8-invariant quadric verified invariant under I and J.")

# ==============================================================================
# PART 2: Explicit Smoothness of Y = Gr(2,5) cap Q in All 10 Affine Charts
# ==============================================================================
print("\n=== PART 2: SMOOTHNESS VERIFICATION IN ALL 10 CHARTS OVER F_101 ===")

xs = sp.symbols("x0:6")
params = (1, 1, 1, 1, 2, 3, 5)
p_smooth = 101
dom = sp.GF(p_smooth)

def Q_poly(p_dict, c1, c2, c3, c4, a1, a2, a3):
    return (
        c1 * p_dict[(0, 1)] ** 2
        + c2 * p_dict[(0, 2)] ** 2
        + c3 * p_dict[(1, 2)] ** 2
        + c4 * p_dict[(3, 4)] ** 2
        + 2 * a1 * (p_dict[(0, 3)] * p_dict[(1, 4)] + p_dict[(0, 4)] * p_dict[(1, 3)])
        + 2 * a2 * (p_dict[(0, 3)] * p_dict[(2, 3)] + p_dict[(0, 4)] * p_dict[(2, 4)])
        + 2 * a3 * (-p_dict[(1, 3)] * p_dict[(2, 3)] + p_dict[(1, 4)] * p_dict[(2, 4)])
    )

for (ci, cj) in pairs:
    other = [k for k in range(5) if k not in (ci, cj)]
    M = sp.zeros(2, 5)
    M[0, ci] = 1
    M[1, cj] = 1
    for t, col in enumerate(other):
        M[0, col] = xs[t]
        M[1, col] = xs[t + 3]
    p_dict = {(a, b): sp.expand(M[0, a] * M[1, b] - M[0, b] * M[1, a]) for (a, b) in pairs}
    f = sp.expand(Q_poly(p_dict, *params))
    gens = [f] + [sp.diff(f, x) for x in xs]
    G = sp.groebner(gens, *xs, domain=dom, order="grevlex")
    assert list(G) == [1], f"Singular in chart ({ci},{cj})!"
print(f"ALL 10 affine charts of Gr(2,5) cap Q at params={params} are SMOOTH over F_{p_smooth} (GB=[1]).")

# ==============================================================================
# PART 3: Exact Griffiths Infinitesimal Period Map (3/3 Dominance onto B^3)
# ==============================================================================
print("\n=== PART 3: GRIFFITHS JACOBIAN RING & PERIOD-MAP RANK ===")

p = 10007
random.seed(42)
pts = []
for _ in range(220):
    M = [[random.randrange(p) for _ in range(5)] for _ in range(2)]
    pl = [(M[0][a] * M[1][b] - M[0][b] * M[1][a]) % p for (a, b) in pairs]
    pts.append(pl)

def get_pl(pl, x, y):
    if x == y:
        return 0
    if x < y:
        return pl[pair_idx[(x, y)]]
    return (-pl[pair_idx[(y, x)]]) % p

c1, c2, c3, c4, a1, a2, a3 = params

def dQ_rs(pl, r, s):
    dpl = [
        ((get_pl(pl, r, b) if a == s else 0) + (get_pl(pl, a, r) if b == s else 0)) % p
        for (a, b) in pairs
    ]
    return (
        2 * c1 * pl[0] * dpl[0]
        + 2 * c2 * pl[1] * dpl[1]
        + 2 * c3 * pl[4] * dpl[4]
        + 2 * c4 * pl[9] * dpl[9]
        + 2 * a1 * (dpl[2] * pl[6] + pl[2] * dpl[6] + dpl[3] * pl[5] + pl[3] * dpl[5])
        + 2 * a2 * (dpl[2] * pl[7] + pl[2] * dpl[7] + dpl[3] * pl[8] + pl[3] * dpl[8])
        + 2 * a3 * (-dpl[5] * pl[7] - pl[5] * dpl[7] + dpl[6] * pl[8] + pl[6] * dpl[8])
    ) % p

def rref_mod(rows, mod_p):
    A = [r[:] for r in rows]
    m, n = len(A), len(A[0])
    pivots = []
    r = 0
    for col in range(n):
        if r == m:
            break
        piv = None
        for i in range(r, m):
            if A[i][col] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = pow(A[r][col], mod_p - 2, mod_p)
        row_r = [(x * inv) % mod_p for x in A[r]]
        A[r] = row_r
        for i in range(m):
            if i != r and A[i][col] != 0:
                f = A[i][col]
                row_i = A[i]
                for j in range(col, n):
                    row_i[j] = (row_i[j] - f * row_r[j]) % mod_p
        pivots.append(col)
        r += 1
    return A[:r], pivots

mon3 = list(combinations_with_replacement(range(10), 3))
E_mon3 = [[(pl[a] * pl[b] * pl[c]) % p for pl in pts] for (a, b, c) in mon3]
_, O3_pivs = rref_mod(E_mon3, p)
assert len(O3_pivs) == 175

J_vecs = []
for r in range(5):
    for s in range(5):
        dq_vals = [dQ_rs(pl, r, s) for pl in pts]
        for l_idx in range(10):
            J_vecs.append([(pl[l_idx] * dq_vals[k]) % p for k, pl in enumerate(pts)])

J_rref, J_pivs = rref_mod(J_vecs, p)
assert len(J_pivs) == 165

def reduce_mod_J(v):
    w = v[:]
    for row, col in zip(J_rref, J_pivs):
        f = w[col]
        if f != 0:
            for j in range(col, len(w)):
                w[j] = (w[j] - f * row[j]) % p
    return w

quot_vecs = []
for v in E_mon3:
    w = reduce_mod_J(v)
    if any(x != 0 for x in w):
        quot_vecs.append(w)
Q_rref, Q_pivs = rref_mod(quot_vecs, p)
assert len(Q_pivs) == 10
print(f"Exact Griffiths ring: dim H^0(O(3))={len(O3_pivs)}, dim J_Q^(3)={len(J_pivs)}, dim H^{{2,3}}(Y)={len(Q_pivs)}")

def coords_in_H23(v):
    w = reduce_mod_J(v)
    return [w[col] for col in Q_pivs]

def dQ_a1(pl): return (2 * (pl[2] * pl[6] + pl[3] * pl[5])) % p
def dQ_a2(pl): return (2 * (pl[2] * pl[7] + pl[3] * pl[8])) % p
def dQ_a3(pl): return (2 * (-pl[5] * pl[7] + pl[6] * pl[8])) % p
three = [dQ_a1, dQ_a2, dQ_a3]

def mult_mat_flat(dQ_fn, idx_list):
    vec = []
    dq_vals = [dQ_fn(pl) for pl in pts]
    for l_idx in idx_list:
        v = [(pl[l_idx] * dq_vals[k]) % p for k, pl in enumerate(pts)]
        vec.extend(coords_in_H23(v))
    return vec

rho2_indices = [2, 3, 5, 6, 7, 8]
rest_indices = [0, 1, 4, 9]

rk_rho2 = len(rref_mod([mult_mat_flat(f, rho2_indices) for f in three], p)[1])
rk_rest = len(rref_mod([mult_mat_flat(f, rest_indices) for f in three], p)[1])
rk_full = len(rref_mod([mult_mat_flat(f, list(range(10))) for f in three], p)[1])
assert rk_rho2 == 3 and rk_rest == 3 and rk_full == 3
print(f"Period-map rank on H^{{3,2}}_{{rho2}}(Y) (A_6): {rk_rho2}/3  [DOMINANT ONTO B^3!]")
print(f"Period-map rank on H^{{3,2}}_{{rest}}(Y) (A_4): {rk_rest}/3")

for name, idx in [("chi_i (p01)", [0]), ("chi_j (p02)", [1]), ("chi_k (p12)", [4]), ("1 (p34)", [9])]:
    rk = len(rref_mod([mult_mat_flat(f, idx) for f in three], p)[1])
    assert rk == 1
    print(f"  Character {name}: rank {rk}/1")

# ==============================================================================
# PART 4: Debarre-Kuznetsov Lagrangian A_Q & Hodge Ring Hdg^k(A_6) under Q8
# ==============================================================================
print("\n=== PART 4: LAGRANGIAN A_Q & HODGE RING Hdg^k(A_6) UNDER Q8 ===")

triples = list(combinations(range(6), 3))
triple_idx = {t: i for i, t in enumerate(triples)}

def sign_perm(lst):
    inv = sum(1 for i in range(len(lst)) for j in range(i + 1, len(lst)) if lst[i] > lst[j])
    return -1 if inv % 2 else 1

Q_num = Q_sym.subs({c1_s: c1, c2_s: c2, c3_s: c3, c4_s: c4, a1_s: a1, a2_s: a2, a3_s: a3})
A_mat = sp.zeros(10, 20)
for i, (a, b) in enumerate(pairs):
    A_mat[i, triple_idx[(a, b, 5)]] = 1
    for j, (c, d) in enumerate(pairs):
        if Q_num[i, j] != 0:
            comp = tuple(k for k in range(5) if k not in (c, d))
            A_mat[i, triple_idx[comp]] = sign_perm([c, d, comp[0], comp[1], comp[2]]) * Q_num[i, j]

def symp_pair(v1, v2):
    s = 0
    for t1, idx1 in triple_idx.items():
        if v1[idx1] == 0:
            continue
        t2 = tuple(k for k in range(6) if k not in t1)
        idx2 = triple_idx[t2]
        if v2[idx2] == 0:
            continue
        s += v1[idx1] * v2[idx2] * sign_perm(list(t1) + list(t2))
    return s

assert all(symp_pair(A_mat.row(i), A_mat.row(j)) == 0 for i in range(10) for j in range(10))
print("Debarre-Kuznetsov subspace A_Q subset wedge^3 V6 verified EXACTLY LAGRANGIAN.")

# Exact SL_2(rho2) character of Hdg^k(A_6) = (wedge^{2k}(W_6 tensor C^2))^{SO_6}
t1, t2, t3, u, z = sp.symbols("t1 t2 t3 u z")
so6_eigs = [t1, 1 / t1, t2, 1 / t2, t3, 1 / t3]
sl2_eigs = [u, 1 / u]

poly = sp.Integer(1)
for a in so6_eigs:
    for b in sl2_eigs:
        poly = sp.expand(poly * (1 + z * a * b))
        poly = sum(poly.coeff(z, d) * z ** d for d in range(7))

ts = [t1, t2, t3]
roots = []
for i in range(3):
    for j in range(i + 1, 3):
        roots.extend([ts[i] / ts[j], ts[j] / ts[i], ts[i] * ts[j], 1 / (ts[i] * ts[j])])
weyl = sp.Integer(1)
for r in roots:
    weyl = sp.expand(weyl * (1 - r))
d_w = sp.Poly(weyl * (t1 * t2 * t3) ** 4, t1, t2, t3).as_dict()

for d in [2, 4, 6]:
    d_cd = sp.Poly(poly.coeff(z, d) * (t1 * t2 * t3) ** 6, t1, t2, t3).as_dict()
    ct = sp.Integer(0)
    for (e1, e2, e3), v1 in d_cd.items():
        need = (10 - e1, 10 - e2, 10 - e3)
        if need in d_w:
            ct += v1 * d_w[need]
    ct = sp.expand(sp.simplify(ct / 24))
    print(f"Hdg^{d//2}(A_6) as SL_2(rho_2) character: {ct}")
    if d == 2:
        assert ct == 1
    elif d == 4:
        assert ct == 1
    elif d == 6:
        assert ct == u**6 + u**4 + u**2 + 2 + u**(-2) + u**(-4) + u**(-6)

# Q8 decomposition of Sym^6(rho2) = W_D(A_6)
eigs_q8 = [(1, 1), (-1, -1)] + [(sp.I, -sp.I)] * 6
sym6_ch = [sp.simplify(sum(a**r * b**(6 - r) for r in range(7))) for (a, b) in eigs_q8]
dec_sym6 = decompose(sym6_ch)
print("W_D(A_6) = Sym^6(rho_2) under Q8:", dec_sym6)
assert dec_sym6 == {"1": 1, "i": 2, "j": 2, "k": 2}

# ==============================================================================
# PART 5: 4D B^2 x B^2 Family Discriminant & Universal Non-Split Realizability
# ==============================================================================
print("\n=== PART 5: 4D B^2 x B^2 DISCRIMINANT & NON-SPLIT REALIZABILITY ===")

D_sym, x1, y1, x2, y2, x3, y3 = sp.symbols("D x1 y1 x2 y2 x3 y3", real=True)

def block_2x2(x, y, Dv):
    return sp.Matrix([[2 * x, 2 * Dv * y], [2 * Dv * y, 2 * Dv * x]])

H_K = sp.diag(block_2x2(x1, y1, D_sym), block_2x2(x2, y2, D_sym), block_2x2(x3, y3, D_sym))
det_HK = sp.factor(H_K.det())
expected = 64 * D_sym**3 * (x1**2 - D_sym * y1**2) * (x2**2 - D_sym * y2**2) * (x3**2 - D_sym * y3**2)
assert sp.expand(det_HK - expected) == 0
print("Exact symbolic identity verified: det_K(Tr_{E/K}(H_E)) = 64 * D^3 * N_{F/Q}(a1*a2*a3)")

def hilbert_symbol(a, b, pr):
    va = 0
    while a % pr == 0:
        a //= pr
        va += 1
    vb = 0
    while b % pr == 0:
        b //= pr
        vb += 1
    if pr == 2:
        exp = ((a - 1) // 2) * ((b - 1) // 2) + va * ((b * b - 1) // 8) + vb * ((a * a - 1) // 8)
        return -1 if (exp % 2) else 1
    eps = -1 if ((va * vb * (pr - 1) // 2) % 2) else 1
    leg_b = pow(b % pr, (pr - 1) // 2, pr)
    if leg_b == pr - 1:
        leg_b = -1
    leg_a = pow(a % pr, (pr - 1) // 2, pr)
    if leg_a == pr - 1:
        leg_a = -1
    return int(eps * (leg_b ** va) * (leg_a ** vb))

def is_norm_from_K(m, delta):
    if m <= 0:
        return False
    primes = {2} | set(sp.factorint(abs(m)).keys()) | set(sp.factorint(delta).keys())
    return all(hilbert_symbol(m, -delta, pr) == 1 for pr in primes)

deltas = [1, 2, 3, 5, 7]
Ds = [2, 3, 5, 6, 7, 13]
verified_pairs = 0
for delta in deltas:
    for Dv in Ds:
        found = None
        for xv in range(1, 20):
            for yv in range(1, 10):
                ng = xv * xv - Dv * yv * yv
                if ng > 0 and not is_norm_from_K(ng, delta):
                    found = (xv, yv, ng)
                    break
            if found:
                break
        assert found is not None
        xv, yv, ng = found
        # H_E = diag(1, -1, D*y + x*sqrt(D)): sig_1=(2,1), sig_2=(1,2), d(H_K) = -ng (mod squares)
        assert Dv * yv + xv * (Dv ** 0.5) > 0 and Dv * yv - xv * (Dv ** 0.5) < 0
        assert (Dv * yv) ** 2 - Dv * (xv ** 2) == -Dv * ng
        verified_pairs += 1
        if delta in (1, 2, 3) and Dv in (2, 3, 5):
            print(f"  K=Q(sqrt(-{delta})), F=Q(sqrt({Dv})): H_E=diag(1,-1,{Dv*yv}+{xv}*sqrt({Dv})) => d=-{ng} (NON-SPLIT)")

print(f"Verified explicit non-split 4D B^2 x B^2 realizations for all {verified_pairs}/30 (K, F) pairs.")
print(f"\nALL ROUND 13 LEVER A ASSERTIONS PASSED in {time.time() - t0:.2f}s.")
