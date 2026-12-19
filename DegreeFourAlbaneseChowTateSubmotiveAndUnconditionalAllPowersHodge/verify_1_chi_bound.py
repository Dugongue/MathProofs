"""
Check the exact contribution of the 6,560-dimensional summand \bigoplus_{\chi != 0} 1_\chi
inside \bigoplus_{\chi != 0} End^0(W_-^*)_\chi to tr(B_{2,2})!
Also test the exact algebraic (2,2) dimension lower bound!
"""

import math
from fractions import Fraction
from itertools import product
import numpy as np

pts = list(product(range(3), repeat=4))
pt_idx = {p: i for i, p in enumerate(pts)}
dirs = [p for p in pts if any(c != 0 for c in p) and next(c for c in p if c != 0) == 1]
assert len(dirs) == 40
omega = np.exp(2j * np.pi / 3)

def add_pt(a, b): return tuple((x + y) % 3 for x, y in zip(a, b))
def sub_pt(a, b): return tuple((x - y) % 3 for x, y in zip(a, b))
def dot(a, b): return sum(x * y for x, y in zip(a, b)) % 3

zd_pairs = np.zeros((40, 81, 2), dtype=int)
for d_idx, d in enumerate(dirs):
    for z_idx, z in enumerate(pts):
        zd_pairs[d_idx, z_idx, 0] = pt_idx[add_pt(z, d)]
        zd_pairs[d_idx, z_idx, 1] = pt_idx[sub_pt(z, d)]

# Build M_PT9
d_dim = 9
pairs9 = [(i, j) for i in range(d_dim) for j in range(i + 1, d_dim)]
n2 = len(pairs9)
pair9_idx = {p: idx for idx, p in enumerate(pairs9)}
L11 = np.zeros((n2 * n2, d_dim * d_dim))
for a in range(d_dim):
    for b in range(d_dim):
        col = a * d_dim + b
        for k in range(d_dim):
            if k == a or k == b:
                continue
            s1 = 1 if a < k else -1
            p1 = (a, k) if a < k else (k, a)
            s2 = 1 if b < k else -1
            p2 = (b, k) if b < k else (k, b)
            row = pair9_idx[p1] * n2 + pair9_idx[p2]
            L11[row, col] += -s1 * s2
Q_L, _ = np.linalg.qr(L11)
P_LH11 = Q_L @ Q_L.T
w2 = L11 @ np.eye(d_dim).reshape(-1)
w2_hat = w2 / np.linalg.norm(w2)
P_L2H00 = np.outer(w2_hat, w2_hat)
P_LP11 = P_LH11 - P_L2H00
P_P22 = np.eye(n2 * n2) - P_LH11
M_PT9 = P_P22 - 6.0 * P_LP11 + 21.0 * P_L2H00

# For a pure clock chi = (a, 0) (80 nonzero a in F_3^4):
# The unit vector u_{triv, chi} in C * (omega_A ^ e_chi) is:
#   (1 / (9 * sqrt(40))) * sum_{z, d} omega^{<a, z>} p_{z, d} \otimes \bar{p}_{z, d}
# The unit vector u_{1, chi} in 1_chi \subset End^0(W_-^*)_chi is:
#   (1 / (9 * sqrt(40*13*27))) * sum_{z, d} omega^{<a, z>} c_a(d) p_{z, d} \otimes \bar{p}_{z, d}
# where c_a(d) = +27 if <a, d> == 0 else -13!
# Notice that <u_{triv, chi}, u_{1, chi}> = 0 because 13*27 - 27*13 = 0,
# and ||u_{1, chi}||^2 = (1 / (40*13*27)) * (13 * 27^2 + 27 * 13^2) = (13*27*(27+13))/(40*13*27) = 1!

def eval_pure_clocks(U, name):
    v = np.zeros((40, 81, n2), dtype=complex)
    for p_idx, (i, j) in enumerate(pairs9):
        ix = zd_pairs[:, :, 0]
        iy = zd_pairs[:, :, 1]
        v[:, :, p_idx] = U[i, ix] * U[j, iy] - U[j, ix] * U[i, iy]
    # Precompute W_d[d, z, a, b] = v[d, z, a] * conj(v[d, z, b]) -> shape (40, 81, 1296)
    # Wait: for each d, sum_z omega^{<a, z>} v[d, z, p] conj(v[d, z, q])!
    # We only need 80 values of a in F_3^4 \ {0}.
    # Let's compute for all 80 nonzero a:
    norm_triv = 9.0 * math.sqrt(40.0)
    norm_1 = 9.0 * math.sqrt(40.0 * 13.0 * 27.0)
    vals_triv = []
    vals_1 = []
    normsq_1 = []
    # Precompute for each d, the matrix V_d[z, flat_ab] = v[d, z, a] * conj(v[d, z, b])
    # Better: compute Fourier transform in z first? There are 81 z's and 81 a's!
    # F[a_idx, z_idx] = omega^{<a, z>}
    F = np.zeros((81, 81), dtype=complex)
    for a_idx, a in enumerate(pts):
        for z_idx, z in enumerate(pts):
            F[a_idx, z_idx] = omega ** dot(a, z)
    # Also C_mat[a_idx, d_idx] = +27 if <a, d> == 0 else -13
    C_mat = np.zeros((81, 40), dtype=float)
    for a_idx, a in enumerate(pts):
        for d_idx, d in enumerate(dirs):
            C_mat[a_idx, d_idx] = 27.0 if dot(a, d) == 0 else -13.0

    # For each d, compute F @ (v[d, :, p] * conj(v[d, :, q])) -> (81, 1296), accumulate into X_triv and X_1!
    X_triv_all = np.zeros((81, n2 * n2), dtype=complex)
    X_1_all = np.zeros((81, n2 * n2), dtype=complex)
    for d_idx in range(40):
        # outer product along last two axes: (81, 36, 36) -> (81, 1296)
        V_d = np.einsum('za,zb->zab', v[d_idx], v[d_idx].conj()).reshape(81, n2 * n2)
        FV_d = F @ V_d  # (81, 1296)
        X_triv_all += FV_d
        X_1_all += C_mat[:, d_idx:d_idx+1] * FV_d

    X_triv_all /= norm_triv
    X_1_all /= norm_1

    # Skip a_idx = 0 (which is a = (0,0,0,0))
    for a_idx in range(1, 81):
        xt = X_triv_all[a_idx]
        x1 = X_1_all[a_idx]
        vals_triv.append(np.real(xt.conj() @ (M_PT9 @ xt)))
        vals_1.append(np.real(x1.conj() @ (M_PT9 @ x1)))
        normsq_1.append(np.real(np.vdot(x1, x1)))

    mean_triv = np.mean(vals_triv)
    mean_1 = np.mean(vals_1)
    mean_normsq_1 = np.mean(normsq_1)
    print(f"{name:26s}: 6560*mean(triv)={6560*mean_triv:+8.4f}, 6560*mean(1_chi)={6560*mean_1:+8.4f}, 6560*mean(||x1||^2)={6560*mean_normsq_1:8.4f}")

# Test 1: Affine 2-plane
U_plane = np.zeros((9, 81), dtype=complex)
for r_idx, p in enumerate([(a, b, 0, 0) for a in range(3) for b in range(3)]):
    U_plane[r_idx, pt_idx[p]] = 1.0
eval_pure_clocks(U_plane, "Affine 2-plane")

# Test 2: 9-cap
cap = []
for p in pts:
    if all(tuple((-(cap[i][c] + cap[j][c])) % 3 for c in range(4)) != p
           for i in range(len(cap)) for j in range(i + 1, len(cap))):
        cap.append(p)
U_cap = np.zeros((9, 81), dtype=complex)
for r_idx, p in enumerate(cap[:9]):
    U_cap[r_idx, pt_idx[p]] = 1.0
eval_pure_clocks(U_cap, "9-cap")

# Test 3: Random unitary 9-planes
rng = np.random.default_rng(123)
for t in range(3):
    Z = rng.standard_normal((9, 81)) + 1j * rng.standard_normal((9, 81))
    Q_rand, _ = np.linalg.qr(Z.T)
    eval_pure_clocks(Q_rand.T, f"Random unitary #{t+1}")
