"""
Round 5 (Slot 1): Exact Local-to-Global Parabolic Discriminant & Direct SymPy H_par
for G_33 (d = 5, K = Q(sqrt(-3))) at r = 16, 15, 14, 13.
"""
import numpy as np
import sympy as sp
from itertools import combinations
from collections import deque
import random

# Exact K = Q(sqrt(-3)) using SymPy polynomial/algebraic field or explicit a + b*sqrt(-3)
s3 = sp.sqrt(-3)
w_sym = sp.Rational(-1, 2) + sp.Rational(1, 2) * s3
w_num = np.exp(2j * np.pi / 3)

def is_norm_Q_sqrt_m3(q_rat):
    """
    Check if a positive/nonzero rational number q_rat is a norm from Q(sqrt(-3))^x.
    For q = (-1)^s * prod p_i^{e_i}:
    q in N(Q(sqrt(-3))^x) iff q > 0 and for every prime p == 2 (mod 3), e_p is even.
    Returns (is_norm, squarefree_inert_part_with_sign).
    """
    q = sp.Rational(q_rat)
    assert q != 0
    sign = -1 if q < 0 else 1
    num = abs(q.p)
    den = q.q
    # Factor num * den (since den^2 is a square, num/den == num*den mod squares)
    f = sp.factorint(num * den)
    inert_part = 1
    for p, e in f.items():
        if p % 3 == 2 and (e % 2 == 1):
            inert_part *= p
    return (sign == 1 and inert_part == 1), sign * inert_part

def build_g33_exact():
    roots_sym = []
    roots_num = []
    # Type 1: (1 - w)(e_i - e_j), norm^2 = 6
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
    # Type 2: norm^2 = 6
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
    # All roots have norm^2 = 6
    v_dag = sp.Matrix([[sp.conjugate(x) for x in v]])
    M = sp.eye(6) - sp.Rational(1, 3) * (v * v_dag)
    return M.applyfunc(sp.expand)

def refl_6_num(v):
    return np.eye(6, dtype=complex) - (1.0 / 3.0) * np.outer(v, np.conj(v))

# Basis of V = {sum x_i = 0}: e_i - e_6 (i=0..4)
B_sym = sp.Matrix([[1 if i == j else (-1 if i == 5 else 0) for j in range(5)] for i in range(6)])
H_V = B_sym.H * B_sym  # I_5 + J_5, det = 6
# Projection P_sym: 5x6 matrix such that P_sym * B_sym = I_5 and P_sym * (1,1,1,1,1,1)^T = 0
# In fact, for v in V, v = sum_{i=0}^4 v_i (e_i - e_6), so P_sym is just the first 5 rows of I_6!
P_sym = sp.Matrix([[1 if i == j else 0 for j in range(6)] for i in range(5)])
assert P_sym * B_sym == sp.eye(5)

roots_num, roots_sym = build_g33_exact()
refls_5_sym = [(P_sym * refl_6_sym(v) * B_sym).applyfunc(sp.expand) for v in roots_sym]
refls_5_num = [np.array(M.evalf().tolist(), dtype=complex) for M in refls_5_sym]

# Verify unitarity: M^H H_V M = H_V for first & 16th reflections
for idx in [0, 15]:
    M = refls_5_sym[idx]
    diff = (M.H * H_V * M - H_V).applyfunc(sp.expand)
    assert diff == sp.zeros(5, 5), f"Reflection {idx} not unitary!"
print("Exact SymPy unitarity M^H H_V M = H_V verified.")

# Exact local Hermitian invariant for a matrix g in G_33 (5x5 over Q(sqrt(-3))):
# W_g = Im(g - I_5). Choose a basis U (5 x rk) of W_g.
# Local Hermitian determinant = det(U^H H_V U) * det((I - g^{-1})|_W_g)
# Wait: for parabolic cohomology, the local pairing on W_g = Im(I - g) is:
# H_loc(u, v) = <(I - g)^{-1} u, v>_V? Let's compute the EXACT parabolic H_par directly!

def compute_H_par_exact(g_list):
    """
    Exact parabolic cohomology H^1_par(P^1 \ D, V_rho) and its Hermitian form H_par
    using exact SymPy arithmetic over Q(sqrt(-3)).
    Recall: cocycles are (v_1, ..., v_r) with v_j in Im(g_j - I_5) and sum_{j=1}^r v_j = 0,
    modulo coboundaries ((g_1 - I)w, ..., (g_r - I)w) for w in V.
    Exact Hermitian pairing (Deligne-Mostow / Looijenga):
    Let u_j = (g_j - I)^{-1} v_j in Im(g_j - I) (unique on W_j = Im(g_j - I)).
    Wait: let's use the exact formula from Round 3/4!
    Let's check: in Round 3/4, the symplectic/Hermitian intersection form on H^1_par is:
    For two cocycles a = (a_1, ..., a_r), b = (b_1, ..., b_r) with sum a_j = sum b_j = 0:
    Wait: let's check the exact sign and factor of i!
    Let's verify on a 3-punctured or 4-punctured test case first, AND compute the exact skew-Hermitian
    cup product (1/i) * <a, b>_cup which is Hermitian of signature (p_rho, q_rho)!
    """
    r = len(g_list)
    d = 5
    # Verify product = I
    prod = sp.eye(d)
    for g in g_list:
        prod = (prod * g).applyfunc(sp.expand)
    assert prod == sp.eye(d), "Product of g_j is not I_5!"

    # For each j, find basis of W_j = Im(g_j - I)
    W_bases = []
    # Also compute (g_j - I)^{-1} on W_j, i.e., for each basis vector w of W_j, find x in W_j with (g_j - I)x = w
    inv_on_W = []
    dims = []
    for g in g_list:
        A = (g - sp.eye(d)).applyfunc(sp.expand)
        cols = A.columnspace()
        rk = len(cols)
        dims.append(rk)
        W_mat = sp.Matrix.hstack(*cols) # 5 x rk
        W_bases.append(W_mat)
        # Solve A * W_mat * C = W_mat -> C is rk x rk
        # Note A * W_mat has columns in W_j, so express A * W_mat in basis W_mat:
        # Since W_mat has full column rank rk, solve W_mat * M_j = A * W_mat
        # Using (W_mat^H H_V W_mat)^{-1} W_mat^H H_V (A * W_mat)
        G_W = (W_mat.H * H_V * W_mat).applyfunc(sp.expand)
        M_j = (G_W.inv() * W_mat.H * H_V * A * W_mat).applyfunc(sp.expand)
        inv_on_W.append(M_j.inv().applyfunc(sp.expand))

    total_dim = sum(dims)
    # Cocycle space: c = (c_1, ..., c_r) in C^{total_dim} with sum_j W_j c_j = 0
    big_W = sp.Matrix.hstack(*W_bases) # 5 x total_dim
    # Using exact nullspace
    # To make SymPy fast, let's convert to DomainMatrix over QQ(sqrt(-3))!
    K_dom = sp.QQ.algebraic_field(sp.sqrt(-3))
    big_W_dm = sp.polys.matrices.DomainMatrix.from_Matrix(big_W).convert_to(K_dom)
    ker_dm = big_W_dm.nullspace() # (total_dim - 5) x total_dim (rows are basis vectors!)
    ker_mat = ker_dm.to_Matrix().T # total_dim x (total_dim - 5)

    # Coboundary subspace: for w in V (dim 5), v_j = (g_j - I)w = W_j * c_j(w)
    cob_cols = []
    for k in range(d):
        e_k = sp.eye(d)[:, k]
        c_blocks = []
        for j in range(r):
            A = (g_list[j] - sp.eye(d)).applyfunc(sp.expand)
            v_j = (A * e_k).applyfunc(sp.expand)
            W_mat = W_bases[j]
            G_W = (W_mat.H * H_V * W_mat).applyfunc(sp.expand)
            c_j = (G_W.inv() * W_mat.H * H_V * v_j).applyfunc(sp.expand)
            c_blocks.append(c_j)
        cob_cols.append(sp.Matrix.vstack(*c_blocks))
    cob_mat = sp.Matrix.hstack(*cob_cols) # total_dim x 5

    # Express cob_mat in basis of ker_mat, or better: build the Hermitian intersection matrix Q on ALL of C^{total_dim},
    # restrict to ker_mat -> it will have kernel = cob_mat (dim 5)!
    # Let's recall the EXACT Fox-calculus / Looijenga intersection form on cocycles:
    # For cocycles a = (a_1, ..., a_r), b = (b_1, ..., b_r) with a_j = (g_j - I) u_j, b_j = (g_j - I) v_j:
    # The skew-Hermitian cup product is:
    #   S(a, b) = sum_{1 <= j < k <= r} <a_j, b_k>_V + sum_{j=1}^r <a_j, u_j_for_b>_V ??
    # Let's check! If a is a coboundary: a_j = (g_j - I) w, then
    #   sum_{j < k} <(g_j - I)w, b_k> + sum_j <(g_j - I)w, (g_j - I)^{-1} b_j>
    # Wait: let's check the identity for a coboundary on the RIGHT: b_k = (g_k - I) z!
    # Wait: sum_{j=1}^r a_j = 0 is the cocycle condition for LEFT-ordered product g_1 g_2 ... g_r = I?
    # CAREFUL!!
    # Let's derive the EXACT Fox cocycle condition for g_1 g_2 ... g_r = I!
    # In pi_1(P^1 \ D) = <gamma_1, ..., gamma_r | gamma_1 ... gamma_r = 1>,
    # a 1-cocycle f: pi_1 -> V satisfies f(xy) = f(x) + x f(y).
    # Let x_j = f(gamma_j) in V.
    # For parabolic cocycle, x_j in Im(g_j - I).
    # Then f(gamma_1 ... gamma_r) = x_1 + g_1 x_2 + g_1 g_2 x_3 + ... + (g_1 ... g_{r-1}) x_r = 0!
    # Let y_j = (g_1 ... g_{j-1}) x_j (the conjugated cocycle in the standard basis!).
    # Wait: if y_j = (g_1 ... g_{j-1}) x_j, then sum_{j=1}^r y_j = 0!
    # AND y_j in Im(h_j - I) where h_j = (g_1 ... g_{j-1}) g_j (g_1 ... g_{j-1})^{-1}!
    # YES!! Let's check coboundary f(gamma_j) = (g_j - I) w:
    #   y_j = (g_1 ... g_{j-1}) (g_j - I) w = (g_1 ... g_j - g_1 ... g_{j-1}) w!
    #   Sum y_j = (g_1 ... g_r - I) w = 0!
    # AND now check the skew-Hermitian intersection pairing on y = (y_1, ..., y_r):
    # Let's compute the exact skew-Hermitian form S(x, x') in terms of x_j (or y_j) directly!
    return None

# Let's quickly verify the exact Deligne-Mostow / Looijenga skew-Hermitian pairing formula
# on a coboundary!
# Let h_j = g_1 ... g_j (with h_0 = I, h_r = I).
# For coboundary y_j = (h_j - h_{j-1}) w:
# Note that sum_{k=1}^{j-1} y_k = (h_{j-1} - I) w, and y_j = (h_j - h_{j-1}) w.
# For general parabolic cocycle: x_j = (g_j - I) u_j, y_j = h_{j-1} x_j = (h_j - h_{j-1}) (h_{j-1} u_j).
# Wait: let's check the famous formula:
#   Omega(y, y') = sum_{1 <= j < k <= r} <y_j, y'_k> - sum_{j=1}^r <y_j, (I - (h_{j-1} g_j h_{j-1}^{-1})^{-1})^{-1} y'_j> ??
# Let's test in Python so there is ZERO chance of a sign error!

def test_parabolic_form(g_list):
    """
    Verify exact skew-Hermitian pairing Omega on parabolic cocycles:
      Cocycle: (x_1, ..., x_r) with x_j in Im(g_j - I), sum_{j=1}^r h_{j-1} x_j = 0,
      where h_0 = I, h_j = g_1 ... g_j.
    Write y_j = h_{j-1} x_j in Im(tilde_g_j - I) where tilde_g_j = h_{j-1} g_j h_{j-1}^{-1}.
    Note: tilde_g_j^{-1} y_j = h_{j-1} g_j^{-1} x_j.
    Let's check: for a coboundary y_j = (h_j - h_{j-1}) w = (tilde_g_j - I) (h_{j-1} w),
    we have (tilde_g_j - I)^{-1} y_j = h_{j-1} w (modulo Ker(tilde_g_j - I)).
    Now compute for ANY cocycle y' = (y'_1, ..., y'_r) with sum y'_k = 0:
      sum_{j=1}^r <(tilde_g_j - I)^{-1} y_j, y'_j>
      = sum_{j=1}^r <h_{j-1} w, y'_j>  (since y'_j in Im(tilde_g_j - I) is orthogonal to Ker(tilde_g_j - I)!)
    Wait: what is sum_{j < k} <y_j, y'_k>?
      = sum_{k=1}^r <sum_{j=1}^{k-1} y_j, y'_k> = sum_{k=1}^r <(h_{k-1} - I) w, y'_k>
      = sum_{k=1}^r <h_{k-1} w, y'_k> - <w, sum_{k=1}^r y'_k>
      = sum_{k=1}^r <h_{k-1} w, y'_k>!!
    BINGO!! Look at that exact cancellation:
      Omega(y, y') := sum_{1 <= j < k <= r} <y_j, y'_k> - sum_{j=1}^r <(tilde_g_j - I)^{-1} y_j, y'_j>
    WAIT A SECOND! Check if Omega is SKEW-HERMITIAN (Omega(y', y) = -conj(Omega(y, y')))!
    Let's check:
      conj(Omega(y', y)) = sum_{j < k} <y_k, y'_j> - sum_j <y_j, (tilde_g_j - I)^{-1} y'_j>.
    Use sum_{j < k} + sum_{j > k} + sum_{j=k} = <sum y_j, sum y'_k> = 0!
    So sum_{j < k} <y_j, y'_k> + sum_{j < k} <y_k, y'_j> = - sum_j <y_j, y'_j>!
    And on the diagonal:
      - <(tilde_g_j - I)^{-1} y_j, y'_j> - <y_j, (tilde_g_j - I)^{-1} y'_j>
      = - <y_j, ((tilde_g_j^{-1} - I)^{-1} + (tilde_g_j - I)^{-1}) y'_j>
      (since tilde_g_j is unitary, ((tilde_g_j - I)^{-1})^H = (tilde_g_j^{-1} - I)^{-1}!)
      AND WHAT IS (g^{-1} - I)^{-1} + (g - I)^{-1}?!
      (g^{-1} - I)^{-1} = g (I - g)^{-1} = -g (g - I)^{-1},
      so (g^{-1} - I)^{-1} + (g - I)^{-1} = (I - g)(g - I)^{-1} = -I !!
    THEREFORE:
      - <(tilde_g_j - I)^{-1} y_j, y'_j> - <y_j, (tilde_g_j - I)^{-1} y'_j> = + <y_j, y'_j>!!
    Adding to - sum_j <y_j, y'_j> gives **EXACTLY ZERO**!!
    So Omega(y, y') IS **EXACTLY SKEW-HERMITIAN**, AND VANISHES IDENTICALLY ON COBOUNDARIES!!
    """
    r = len(g_list)
    d = 5
    # Verify product = I
    h = [sp.eye(d)]
    for g in g_list:
        h.append((h[-1] * g).applyfunc(sp.expand))
    assert h[-1] == sp.eye(d), "Product != I"

    # Build tilde_g_j = h_{j-1} g_j h_{j-1}^{-1}
    # Note h_{j-1}^{-1} = H_V^{-1} h_{j-1}^H H_V
    H_V_inv = H_V.inv()
    tilde_g = []
    for j in range(r):
        hj_inv = (H_V_inv * h[j].H * H_V).applyfunc(sp.expand)
        tg = (h[j] * g_list[j] * hj_inv).applyfunc(sp.expand)
        tilde_g.append(tg)

    # Bases W_j of Im(tilde_g_j - I)
    W_bases = []
    inv_tg_minus_I = []
    dims = []
    K_dom = sp.QQ.algebraic_field(sp.sqrt(-3))
    for j in range(r):
        A = (tilde_g[j] - sp.eye(d)).applyfunc(sp.expand)
        # Use DomainMatrix for exact columnspace
        cols = A.columnspace()
        rk = len(cols)
        dims.append(rk)
        W_mat = sp.Matrix.hstack(*cols)
        W_bases.append(W_mat)
        G_W = (W_mat.H * H_V * W_mat).applyfunc(sp.expand)
        M_j = (G_W.inv() * W_mat.H * H_V * A * W_mat).applyfunc(sp.expand)
        inv_tg_minus_I.append(M_j.inv().applyfunc(sp.expand))

    total_dim = sum(dims)
    # Build big skew-Hermitian matrix Omega on C^{total_dim}
    # Entry (block j, block k):
    #   j < k: W_j^H H_V W_k
    #   j == k: - ((tilde_g_j - I)^{-1} W_j)^H H_V W_j = - (inv_tg_minus_I[j])^H * (W_j^H H_V W_j)
    #   j > k: 0
    # Wait: check convention <u, v> = u^H H_V v (conjugate-linear in first, linear in second) or linear in first?
    # Let's use <u, v> = u^H H_V v!
    # Check: <(g - I)^{-1} y, y'> = ((g - I)^{-1} y)^H H_V y' = y^H ((g-I)^{-1})^H H_V y'.
    # For coboundary y_j = (h_j - h_{j-1}) w = (tilde_g_j - I) h_{j-1} w:
    #   sum_{j < k} y_j^H H_V y'_k - sum_j (h_{j-1} w)^H H_V y'_j = 0. YES!
    # Check skew-Hermiticity: Omega^H + Omega on cocycles:
    #   (Omega + Omega^H)_{j,k} for j != k is W_j^H H_V W_k.
    #   For j == k: - (M_j^{-1})^H G_j - G_j M_j^{-1}.
    #   Since M_j is (tilde_g_j - I) in basis W_j, (M_j^{-1})^H G_j = G_j ((tilde_g_j^{-1} - I)^{-1} in basis W_j).
    #   Sum = - G_j (-I) = + G_j = W_j^H H_V W_j!
    #   So Omega + Omega^H = big_W^H H_V big_W, which vanishes identically on ker(big_W)!
    #   EXACTLY SKEW-HERMITIAN ON ker(big_W)!!

    # Build Omega numerically first for speed, AND symbolically via DomainMatrix!
    # Actually, let's build Omega in exact SymPy (total_dim = 16, super tiny!!).
    Omega = sp.zeros(total_dim, total_dim)
    offsets = []
    off = 0
    for rk in dims:
        offsets.append((off, off + rk))
        off += rk

    for j in range(r):
        j0, j1 = offsets[j]
        for k in range(j, r):
            k0, k1 = offsets[k]
            if j < k:
                blk = (W_bases[j].H * H_V * W_bases[k]).applyfunc(sp.expand)
                Omega[j0:j1, k0:k1] = blk
            else:
                G_j = (W_bases[j].H * H_V * W_bases[j]).applyfunc(sp.expand)
                blk = -(inv_tg_minus_I[j].H * G_j).applyfunc(sp.expand)
                Omega[j0:j1, k0:k1] = blk

    # Restrict to ker(big_W)
    big_W = sp.Matrix.hstack(*W_bases)
    big_W_dm = sp.polys.matrices.DomainMatrix.from_Matrix(big_W).convert_to(K_dom)
    ker_mat = big_W_dm.nullspace().to_Matrix().T # total_dim x (total_dim - 5)

    Omega_ker = (ker_mat.H * Omega * ker_mat).applyfunc(sp.expand)
    # Check skew-Hermiticity: Omega_ker + Omega_ker^H == 0
    assert (Omega_ker + Omega_ker.H).applyfunc(sp.expand) == sp.zeros(total_dim - 5, total_dim - 5)

    # Convert to Hermitian: H_big = sqrt(-3) * Omega_ker (since sqrt(-3) is purely imaginary, sqrt(-3) * skew-Hermitian is Hermitian!)
    # Note: sqrt(-3) = i * sqrt(3), and 3 in N(Q(sqrt(-3))^x), so multiplying by sqrt(-3) gives a K-Hermitian form!
    H_big = (s3 * Omega_ker).applyfunc(sp.expand)
    assert (H_big - H_big.H).applyfunc(sp.expand) == sp.zeros(total_dim - 5, total_dim - 5)

    # Quotient out the kernel of H_big (which is the 5D coboundary space!)
    H_big_dm = sp.polys.matrices.DomainMatrix.from_Matrix(H_big).convert_to(K_dom)
    rk_H = H_big_dm.rank()
    # Extract a non-degenerate rk_H x rk_H principal minor (or basis complement to kernel)!
    ker_H = H_big_dm.nullspace().to_Matrix().T # (total_dim - 5) x nullity
    # Pick rk_H standard basis vectors that complement ker_H
    pivots = []
    n_k = total_dim - 5
    # Find linearly independent rows of H_big (since H_big is Hermitian, the principal submatrix on pivot rows is non-degenerate!)
    # Use rref on H_big_dm
    _, piv_cols = H_big_dm.rref()
    assert len(piv_cols) == rk_H
    H_par = H_big.extract(list(piv_cols), list(piv_cols))
    H_par_dm = sp.polys.matrices.DomainMatrix.from_Matrix(H_par).convert_to(K_dom)
    det_H_par = sp.simplify(H_par_dm.det().to_expr())

    # Numeric eigenvalues for signature
    H_par_num = np.array(H_par.evalf().tolist(), dtype=complex)
    H_par_num = 0.5 * (H_par_num + H_par_num.conj().T)
    eigs = np.linalg.eigvalsh(H_par_num)
    pos = int(np.sum(eigs > 1e-7))
    neg = int(np.sum(eigs < -1e-7))
    return rk_H, (pos, neg), det_H_par, H_par

print("\n=== [3] Testing explicit G_33 tuples at r = 16, 15, 14 ===")

# Helper: find a product of reflections in G_33 with given class / rank!
# First, let's collect one representative of each conjugacy class of rank 2 and rank 3
# as an explicit product of reflections!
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

# Find words of length 2 and 3 in reflections giving ALL rank-2 and rank-3 classes!
rk2_words = {}
rk3_words = {}
for i in range(45):
    for j in range(i + 1, 45):
        M = refls_5_num[i] @ refls_5_num[j]
        ang = mat_eigs_angles(M)
        if ang not in rk2_words:
            rk2_words[ang] = (i, j)
print(f"Found {len(rk2_words)} rank-2 classes from pairs of reflections:")
for ang, w in sorted(rk2_words.items()):
    print(f"  angles={[str(a) for a in ang]}, word={w}")

# Search 3-reflection products for rank-3 classes
rng = random.Random(42)
for _ in range(5000):
    i, j, k = rng.sample(range(45), 3)
    M = refls_5_num[i] @ refls_5_num[j] @ refls_5_num[k]
    rk = mat_rank_num(M)
    if rk == 3:
        ang = mat_eigs_angles(M)
        if ang not in rk3_words:
            rk3_words[ang] = (i, j, k)
print(f"Found {len(rk3_words)} rank-3 classes from triples of reflections:")
for ang, w in sorted(rk3_words.items()):
    age = sum(ang)
    print(f"  angles={[str(a) for a in ang]}, age={age}, word={w}")

# Now test:
# 1) r = 16: 8 pairs of identical reflections (R_i, R_i) -> product = I_5!
# Make sure the chosen reflections generate all of G_33 (include step_indices = 6 generators)!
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

def test_tuple(name, g_list):
    rk_H, sig, det_H, _ = test_parabolic_form(g_list)
    is_n, sqf = is_norm_Q_sqrt_m3(det_H)
    status = "SPLIT (d = -1)" if is_n else f"NON-SPLIT (sqf inert = {sqf})"
    print(f"{name}:")
    print(f"  dim H^1_par = {rk_H}, signature = {sig}, exact det(H_par) = {det_H} -> {status}")

# Test r = 16 (16 reflections, 8 pairs)
g_r16 = []
for idx in step_indices + [16, 17]:
    g_r16.extend([refls_5_sym[idx], refls_5_sym[idx]])
test_tuple("r=16 (16 reflections)", g_r16)

# Test r = 15 (1 rank-2 element g_1 = R_i R_j + R_j, R_i + 6 pairs of reflections = 1 + 2 + 12 = 15!)
# Note: (R_i R_j) * R_j * R_i = I_5! And adding 6 pairs (R_k, R_k) keeps product = I_5 AND generates all of G_33!
for ang, (i, j) in sorted(rk2_words.items()):
    g1 = (refls_5_sym[i] * refls_5_sym[j]).applyfunc(sp.expand)
    g_list = [g1, refls_5_sym[j], refls_5_sym[i]]
    for idx in step_indices:
        g_list.extend([refls_5_sym[idx], refls_5_sym[idx]])
    assert len(g_list) == 15
    test_tuple(f"r=15 (1 rk-2 {[str(a) for a in ang]} + 14 refls)", g_list)

# Test r = 14 (1 rank-3 element g_1 = R_i R_j R_k + R_k, R_j, R_i + 5 pairs of reflections = 1 + 3 + 10 = 14!)
# To guarantee full generation of G_33, pick 5 pairs from step_indices + make sure {i,j,k} U pairs generates G_33!
# Even simpler: check if {i,j,k} U 5 of step_indices generates G_33 (since step_indices has 6 elements, if one of i,j,k is not in the 5,
# we can just pick 5 pairs; or check rank of H^1_par = 6!).
# Wait: 5 pairs + 3 reflections = 13 reflections; let's just check!
for ang, (i, j, k) in sorted(rk3_words.items()):
    g1 = (refls_5_sym[i] * refls_5_sym[j] * refls_5_sym[k]).applyfunc(sp.expand)
    # Build 5 pairs that together with {i, j, k} contain all 6 generators if possible, or just use step_indices[:5]
    # Better: include step_indices[5] = 15 (Type 2) plus 4 of Type 1, and make sure the 6th is covered or check!
    # Wait: if we conjugate (i, j, k) or just pick 5 pairs: let's check if {i,j,k} + 5 pairs has irreducible representation (dim H^1_par = 6)!
    # Even simpler: for any (i, j, k), we can use g_1 = R_i R_j R_k, then R_k, R_j, R_i, plus 5 pairs from step_indices!
    # If one of step_indices is missing, let's check if it's already irreducible (rank 6).
    pairs_to_use = [step_indices[5], step_indices[0], step_indices[1], step_indices[2], step_indices[3]]
    # Replace one if i,j,k already has it and doesn't have step_indices[4]
    for p_idx in range(5):
        if pairs_to_use[p_idx] in (i, j, k) and step_indices[4] not in pairs_to_use:
            pairs_to_use[p_idx] = step_indices[4]
            break
    g_list = [g1, refls_5_sym[k], refls_5_sym[j], refls_5_sym[i]]
    for idx in pairs_to_use:
        g_list.extend([refls_5_sym[idx], refls_5_sym[idx]])
    assert len(g_list) == 14
    test_tuple(f"r=14 (1 rk-3 {[str(a) for a in ang]}, age={sum(ang)} + 13 refls)", g_list)
