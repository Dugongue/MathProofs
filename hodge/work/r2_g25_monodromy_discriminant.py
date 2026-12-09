"""
Round 2 - Slot 1: Explicit Monodromy, Parabolic Cohomology Hermitian Form,
Discriminant Class, and Period Map Analysis for Complex Reflection Group Covers
(G_4, G_25, G_26, G_31, G_32).

Uses exact arithmetic in Q(omega) (omega^2 + omega + 1 = 0) with fractions.Fraction
for fast group generation & linear algebra, plus SymPy cross-verification of
exact determinants and Hermitian forms.
"""
import random
from collections import Counter
from fractions import Fraction
import numpy as np
import sympy as sp
from sympy import Matrix, Rational, sqrt, expand, factorint

# --- Exact arithmetic in K = Q(omega), omega = (-1 + sqrt(-3))/2 ---
class Qw:
    """Exact element a + b*w in Q(sqrt(-3)), where w^2 = -1 - w, conj(w) = -1 - w."""
    __slots__ = ("a", "b")

    def __init__(self, a, b=0):
        self.a = a if isinstance(a, Fraction) else Fraction(a)
        self.b = b if isinstance(b, Fraction) else Fraction(b)

    def __add__(self, o):
        if not isinstance(o, Qw): o = Qw(o)
        return Qw(self.a + o.a, self.b + o.b)

    def __sub__(self, o):
        if not isinstance(o, Qw): o = Qw(o)
        return Qw(self.a - o.a, self.b - o.b)

    def __neg__(self):
        return Qw(-self.a, -self.b)

    def __mul__(self, o):
        if not isinstance(o, Qw): o = Qw(o)
        # (a + bw)(c + dw) = ac + (ad+bc)w + bd(-1-w) = (ac-bd) + (ad+bc-bd)w
        return Qw(self.a * o.a - self.b * o.b,
                  self.a * o.b + self.b * o.a - self.b * o.b)

    def conj(self):
        # conj(a + bw) = a + b(-1-w) = (a-b) - bw
        return Qw(self.a - self.b, -self.b)

    def norm(self):
        # a^2 - ab + b^2 in Q
        return self.a * self.a - self.a * self.b + self.b * self.b

    def inv(self):
        n = self.norm()
        assert n != 0, "Division by zero in Q(w)"
        c = self.conj()
        return Qw(c.a / n, c.b / n)

    def __truediv__(self, o):
        if not isinstance(o, Qw): o = Qw(o)
        return self * o.inv()

    def __eq__(self, o):
        if not isinstance(o, Qw): o = Qw(o)
        return self.a == o.a and self.b == o.b

    def __hash__(self):
        return hash((self.a, self.b))

    def is_zero(self):
        return self.a == 0 and self.b == 0

    def to_complex(self):
        return float(self.a) + float(self.b) * complex(-0.5, 0.5 * (3 ** 0.5))

    def to_sympy(self):
        w_sp = (-1 + sqrt(-3)) / 2
        return Rational(self.a.numerator, self.a.denominator) + Rational(self.b.numerator, self.b.denominator) * w_sp

    def __repr__(self):
        if self.b == 0:
            return str(self.a)
        return f"({self.a}+{self.b}*w)"


ZERO = Qw(0)
ONE = Qw(1)
W = Qw(0, 1)
W2 = Qw(-1, -1)
SQRT_M3 = Qw(1, 2)  # 1 + 2w = sqrt(-3)


def mat_eye(d):
    return tuple(tuple(ONE if i == j else ZERO for j in range(d)) for i in range(d))


def mat_mul(A, B):
    m, k, n = len(A), len(B), len(B[0])
    out = []
    for i in range(m):
        row = []
        Ai = A[i]
        for j in range(n):
            s = ZERO
            for t in range(k):
                if not Ai[t].is_zero() and not B[t][j].is_zero():
                    s = s + Ai[t] * B[t][j]
            row.append(s)
        out.append(tuple(row))
    return tuple(out)


def mat_add(A, B):
    return tuple(tuple(A[i][j] + B[i][j] for j in range(len(A[0]))) for i in range(len(A)))


def mat_sub(A, B):
    return tuple(tuple(A[i][j] - B[i][j] for j in range(len(A[0]))) for i in range(len(A)))


def mat_dagger(A):
    m, n = len(A), len(A[0])
    return tuple(tuple(A[i][j].conj() for i in range(m)) for j in range(n))


def mat_scale(c, A):
    return tuple(tuple(c * x for x in row) for row in A)


def mat_rref(A):
    """Exact RREF over Q(w). Returns (R, pivots)."""
    m, n = len(A), len(A[0])
    M = [list(row) for row in A]
    pivots = []
    row = 0
    for col in range(n):
        piv = None
        for r in range(row, m):
            if not M[r][col].is_zero():
                piv = r
                break
        if piv is None:
            continue
        M[row], M[piv] = M[piv], M[row]
        inv_p = M[row][col].inv()
        M[row] = [x * inv_p for x in M[row]]
        for r in range(m):
            if r != row and not M[r][col].is_zero():
                f = M[r][col]
                M[r] = [M[r][j] - f * M[row][j] for j in range(n)]
        pivots.append(col)
        row += 1
        if row == m:
            break
    return tuple(tuple(r) for r in M), pivots


def mat_nullspace(A):
    """Exact nullspace basis (list of column tuples) over Q(w)."""
    R, pivots = mat_rref(A)
    n = len(A[0])
    piv_set = set(pivots)
    free_cols = [c for c in range(n) if c not in piv_set]
    basis = []
    for fc in free_cols:
        vec = [ZERO] * n
        vec[fc] = ONE
        for r_idx, pc in enumerate(pivots):
            vec[pc] = -R[r_idx][fc]
        basis.append(tuple(vec))
    return basis


def mat_det(A):
    """Exact determinant over Q(w) via Gaussian elimination."""
    n = len(A)
    M = [list(row) for row in A]
    det = ONE
    for col in range(n):
        piv = None
        for r in range(col, n):
            if not M[r][col].is_zero():
                piv = r
                break
        if piv is None:
            return ZERO
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
            det = -det
        p = M[col][col]
        det = det * p
        inv_p = p.inv()
        for r in range(col + 1, n):
            if not M[r][col].is_zero():
                f = M[r][col] * inv_p
                for j in range(col, n):
                    M[r][j] = M[r][j] - f * M[col][j]
    return det


def mat_inv(A):
    n = len(A)
    I_n = mat_eye(n)
    aug = tuple(A[i] + I_n[i] for i in range(n))
    R, pivs = mat_rref(aug)
    assert len(pivs) == n
    return tuple(R[i][n:] for i in range(n))


def refl_matrix(v_list, lam):
    """Complex reflection R_{v, lam} unitary for H_V = I_d."""
    d = len(v_list)
    v = tuple((x,) for x in v_list)
    v_dag = mat_dagger(v)
    norm2 = mat_mul(v_dag, v)[0][0]
    coeff = (ONE - lam) / norm2
    vv = mat_mul(v, v_dag)
    return mat_sub(mat_eye(d), mat_scale(coeff, vv))


def generate_group(gens, limit=2000):
    d = len(gens[0])
    I_d = mat_eye(d)
    # Deduplicate generators and drop identity
    uniq_gens = []
    seen_g = {I_d}
    for g in gens:
        if g not in seen_g:
            seen_g.add(g)
            uniq_gens.append(g)
    seen = {I_d}
    queue = [I_d]
    idx = 0
    while idx < len(queue):
        curr = queue[idx]
        idx += 1
        for g in uniq_gens:
            nxt = mat_mul(curr, g)
            if nxt not in seen:
                seen.add(nxt)
                queue.append(nxt)
                if len(seen) > limit:
                    raise RuntimeError(f"Group exceeded {limit}")
    return list(seen)


def generates_full_group(cand, target_size):
    """Fast check whether cand generates a group of size target_size."""
    uniq = list(dict.fromkeys(cand))
    # First test with first 4 unique generators (usually already enough!)
    if len(uniq) > 4:
        sub = generate_group(uniq[:4], limit=target_size + 10)
        if len(sub) == target_size:
            return True
    sub = generate_group(uniq, limit=target_size + 10)
    return len(sub) == target_size


def norm_class_Q_sqrt_m3(q_frac):
    """Squarefree representative modulo N_{K/Q}(K^*) for K = Q(sqrt(-3))."""
    assert q_frac != 0
    sign = 1 if q_frac > 0 else -1
    exps = Counter(factorint(abs(q_frac.numerator)))
    for p, e in factorint(abs(q_frac.denominator)).items():
        exps[p] -= e
    inert_odd = 1
    for p, e in sorted(exps.items()):
        if p % 3 == 2 and (e % 2 != 0):
            inert_odd *= p
    return sign, inert_odd, dict(sorted(exps.items()))


def compute_parabolic_hermitian(tuple_g, H_V=None, verify_sympy=False):
    r = len(tuple_g)
    d = len(tuple_g[0])
    if H_V is None:
        H_V = mat_eye(d)

    P = [mat_eye(d)]
    for g in tuple_g:
        P.append(mat_mul(P[-1], g))
    assert P[-1] == mat_eye(d), "Product != I"

    I_d = mat_eye(d)
    im_bases = []
    preimages = []
    col_offsets = []
    total_im_dim = 0
    for g in tuple_g:
        M = mat_sub(g, I_d)
        _, pivs = mat_rref(M)
        basis_j = [tuple(M[i][c] for i in range(d)) for c in pivs]
        pre_j = [tuple(ONE if i == c else ZERO for i in range(d)) for c in pivs]
        im_bases.append(basis_j)
        preimages.append(pre_j)
        col_offsets.append(total_im_dim)
        total_im_dim += len(basis_j)

    # Cocycle constraint matrix C (d x total_im_dim)
    C_cols = []
    for j in range(r):
        Pj = P[j]
        for b_vec in im_bases[j]:
            col = tuple(sum((Pj[i][k] * b_vec[k] for k in range(d)), ZERO) for i in range(d))
            C_cols.append(col)
    C = tuple(tuple(C_cols[c][i] for c in range(total_im_dim)) for i in range(d))
    Z_basis = mat_nullspace(C)

    # Coboundary vectors
    B_vecs = []
    for a in range(d):
        coords = []
        for j in range(r):
            M = mat_sub(tuple_g[j], I_d)
            u_j = tuple(M[i][a] for i in range(d))
            k_j = len(im_bases[j])
            if k_j == 0:
                continue
            # Solve sum_t c_t im_bases[j][t] = u_j
            aug = tuple(tuple(im_bases[j][t][i] for t in range(k_j)) + (u_j[i],) for i in range(d))
            R_aug, _ = mat_rref(aug)
            coords.extend([R_aug[t][k_j] for t in range(k_j)])
        B_vecs.append(tuple(coords))

    # Select quotient basis H^1_par = Z^1_par / B^1
    all_cols = B_vecs + Z_basis
    M_all = tuple(tuple(all_cols[c][i] for c in range(len(all_cols))) for i in range(total_im_dim))
    _, pivs = mat_rref(M_all)
    b_dim = len([p for p in pivs if p < len(B_vecs)])
    H_basis = [Z_basis[p - len(B_vecs)] for p in pivs if p >= len(B_vecs)]

    def vec_H(x, y):
        # x^* H_V y
        s = ZERO
        for i in range(d):
            if x[i].is_zero(): continue
            xc = x[i].conj()
            for j in range(d):
                if not H_V[i][j].is_zero() and not y[j].is_zero():
                    s = s + xc * H_V[i][j] * y[j]
        return s

    def unpack(c_vec):
        u_list, w_list = [], []
        for j in range(r):
            off = col_offsets[j]
            k_j = len(im_bases[j])
            u_j = [ZERO] * d
            w_j = [ZERO] * d
            for t in range(k_j):
                coeff = c_vec[off + t]
                if coeff.is_zero(): continue
                for i in range(d):
                    u_j[i] = u_j[i] + coeff * im_bases[j][t][i]
                    w_j[i] = w_j[i] + coeff * preimages[j][t][i]
            u_list.append(tuple(u_j))
            w_list.append(tuple(w_j))
        return u_list, w_list

    def E_pair(c1, c2):
        u_list, w_list = unpack(c1)
        v_list, _ = unpack(c2)
        U_prev = [ZERO] * d
        val = ZERO
        for j in range(r):
            Pj = P[j]
            Pv_j = tuple(sum((Pj[i][k] * v_list[j][k] for k in range(d)), ZERO) for i in range(d))
            val = val + vec_H(U_prev, Pv_j) - vec_H(w_list[j], v_list[j])
            Pu_j = tuple(sum((Pj[i][k] * u_list[j][k] for k in range(d)), ZERO) for i in range(d))
            U_prev = [U_prev[i] + Pu_j[i] for i in range(d)]
        return val

    # Verify E vanishes on coboundaries
    for bv in B_vecs[:b_dim]:
        for hv in H_basis:
            assert E_pair(bv, hv).is_zero(), "E != 0 on coboundary!"

    m = len(H_basis)
    E_mat = tuple(tuple(E_pair(H_basis[i], H_basis[j]) for j in range(m)) for i in range(m))
    # Verify skew-Hermitian
    assert mat_add(mat_dagger(E_mat), E_mat) == tuple(tuple(ZERO for _ in range(m)) for _ in range(m))

    H_par = mat_scale(SQRT_M3, E_mat)
    assert mat_sub(mat_dagger(H_par), H_par) == tuple(tuple(ZERO for _ in range(m)) for _ in range(m))

    det_H = mat_det(H_par)
    assert det_H.b == 0, f"det(H_par) not rational! {det_H}"

    if verify_sympy:
        from sympy.polys.domains import QQ
        H_sp = Matrix(m, m, lambda i, j: H_par[i][j].to_sympy())
        K_dom = QQ.algebraic_field(sqrt(-3))
        det_sp = expand(K_dom.to_sympy(H_sp.to_DM(K_dom).det()))
        assert det_sp == Rational(det_H.a.numerator, det_H.a.denominator), f"SymPy mismatch: {det_sp} vs {det_H.a}"

    H_num = np.array([[H_par[i][j].to_complex() for j in range(m)] for i in range(m)], dtype=np.complex128)
    eigs = np.linalg.eigvalsh(H_num)
    pos = int(np.sum(eigs > 1e-8))
    neg = int(np.sum(eigs < -1e-8))
    assert pos + neg == m, f"Degenerate H_par! eigs={eigs}"

    return {
        "dim_Z": len(Z_basis),
        "dim_B": b_dim,
        "dim_H": m,
        "H_par": H_par,
        "det_H": det_H.a,
        "signature": (pos, neg),
    }


def main():
    print("=" * 74)
    print("1. SHEPHARD-TODD G_25 (d=3, K=Q(sqrt(-3)), |G_25|=648)")
    print("=" * 74)
    s1 = refl_matrix([ONE, ZERO, ZERO], W)
    s2 = refl_matrix([ONE, ONE, ONE], W)
    s3 = refl_matrix([ZERO, ONE, ZERO], W)
    I3 = mat_eye(3)

    assert mat_mul(mat_mul(s1, s1), s1) == I3
    assert mat_mul(mat_mul(s2, s2), s2) == I3
    assert mat_mul(mat_mul(s3, s3), s3) == I3
    assert mat_mul(mat_mul(s1, s2), s1) == mat_mul(mat_mul(s2, s1), s2)
    assert mat_mul(mat_mul(s2, s3), s2) == mat_mul(mat_mul(s3, s2), s3)
    assert mat_mul(s1, s3) == mat_mul(s3, s1)

    G25 = generate_group([s1, s2, s3], limit=1000)
    print(f"Verified |G_25| = {len(G25)} (expected 648).")
    assert len(G25) == 648

    refl_w = []
    refl_w2 = []
    for g in G25:
        _, pivs = mat_rref(mat_sub(g, I3))
        if len(pivs) == 1:
            dg = mat_det(g)
            if dg == W:
                refl_w.append(g)
            elif dg == W2:
                refl_w2.append(g)
    print(f"Reflections in G_25: {len(refl_w)} of det(w), {len(refl_w2)} of det(w^2).")
    assert len(refl_w) == 12 and len(refl_w2) == 12

    print("\n" + "=" * 74)
    print("2. PARABOLIC COHOMOLOGY HERMITIAN FORM & DISCRIMINANT FOR G_25 (r=12)")
    print("=" * 74)
    s1i, s2i, s3i = mat_dagger(s1), mat_dagger(s2), mat_dagger(s3)
    tuple_A = [s1, s2, s3, s3i, s2i, s1i, s1, s2, s3, s3i, s2i, s1i]
    res_A = compute_parabolic_hermitian(tuple_A, verify_sympy=True)
    sgn_A, inert_A, fac_A = norm_class_Q_sqrt_m3(res_A["det_H"])
    print(f"[G_25 Tuple A - paired, SymPy verified]")
    print(f"  dim Z^1_par={res_A['dim_Z']}, dim B^1={res_A['dim_B']}, dim H^1_par={res_A['dim_H']}, sig={res_A['signature']}")
    print(f"  det(H_par) = {res_A['det_H']}  (fac={fac_A})")
    print(f"  class in Q^*/N(K^*): {sgn_A * inert_A} --> {'SPLIT (d=-1)' if (sgn_A == -1 and inert_A == 1) else 'NON-SPLIT!'}")

    # Search 25 diverse random generating 12-tuples (6 det w, 6 det w^2) in G_25
    rng = random.Random(42)
    refl_w2_set = set(refl_w2)
    found_tuples = []
    attempts = 0
    while len(found_tuples) < 12 and attempts < 10000:
        attempts += 1
        seq = [rng.choice(refl_w) for _ in range(6)] + [rng.choice(refl_w2) for _ in range(5)]
        rng.shuffle(seq)
        prod = I3
        for g in seq:
            prod = mat_mul(prod, g)
        inv_prod = mat_dagger(prod)
        if inv_prod in refl_w2_set:
            cand = seq + [inv_prod]
            if generates_full_group(cand, 648):
                found_tuples.append(cand)

    print(f"\nFound {len(found_tuples)} random generating 12-tuples in {attempts} attempts:")
    classes_g25 = Counter()
    for idx, tup in enumerate(found_tuples):
        res = compute_parabolic_hermitian(tup, verify_sympy=(idx < 3))
        sgn, inert, fac = norm_class_Q_sqrt_m3(res["det_H"])
        classes_g25[(res["signature"], sgn * inert)] += 1
        if idx < 8:
            verdict = "SPLIT (d=-1)" if (sgn == -1 and inert == 1) else f"NON-SPLIT (class {sgn*inert})!"
            print(f"  [G_25 rand #{idx+1:2d}] sig={res['signature']}, det={res['det_H']} (fac={fac}) --> {verdict}")
    print(f"Summary across all {len(found_tuples)} G_25 tuples: {dict(classes_g25)}")

    # Also test G_25 with 9 det w + 3 det w^2? (Wait: p = -3 + 9(1/3)+3(2/3) = 2, q = -3 + 9(2/3)+3(1/3) = 4 -> sig (2,4), NOT Weil!)
    # Let's check what happens to det(H_par) for sig (2,4) just to verify our formula distinguishes signatures!
    print("\n[Sanity check: G_25 with 9 det w + 3 det w^2 -> expected sig (2,4)]")
    for _ in range(3000):
        seq = [rng.choice(refl_w) for _ in range(9)] + [rng.choice(refl_w2) for _ in range(2)]
        rng.shuffle(seq)
        prod = I3
        for g in seq:
            prod = mat_mul(prod, g)
        inv_prod = mat_dagger(prod)
        if inv_prod in refl_w2_set:
            cand = seq + [inv_prod]
            if len(generate_group(cand, limit=700)) == 648:
                res = compute_parabolic_hermitian(cand, verify_sympy=True)
                sgn, inert, fac = norm_class_Q_sqrt_m3(res["det_H"])
                print(f"  [G_25 9+3] sig={res['signature']}, det={res['det_H']} (fac={fac}), class={sgn*inert}")
                break

    print("\n" + "=" * 74)
    print("3. SHEPHARD-TODD G_26 (d=3, |G_26|=1296): MIXED ORDER-2 & ORDER-3 REFLECTIONS")
    print("=" * 74)
    r0 = refl_matrix([ONE, -ONE, ZERO], -ONE)
    assert mat_mul(r0, r0) == I3
    G26 = generate_group([s1, s2, s3, r0], limit=2000)
    print(f"Verified |G_26| = {len(G26)} (expected 1296).")
    assert len(G26) == 1296
    g26_r2 = []
    for g in G26:
        _, pivs = mat_rref(mat_sub(g, I3))
        if len(pivs) == 1 and mat_det(g) == -ONE:
            g26_r2.append(g)
    print(f"Order-2 reflections in G_26: {len(g26_r2)} (expected 9).")

    for k_ord2 in [1, 2, 3, 4, 5]:
        n2 = 2 * k_ord2
        n3 = 6 - k_ord2
        found_26 = []
        for _ in range(4000):
            seq = ([rng.choice(g26_r2) for _ in range(n2)] +
                   [rng.choice(refl_w) for _ in range(n3)] +
                   [rng.choice(refl_w2) for _ in range(n3 - 1)])
            rng.shuffle(seq)
            prod = I3
            for g in seq:
                prod = mat_mul(prod, g)
            inv_prod = mat_dagger(prod)
            if inv_prod in refl_w2_set:
                cand = seq + [inv_prod]
                if generates_full_group(cand, 1296):
                    found_26.append(cand)
                    if len(found_26) >= 3:
                        break
        classes_26 = Counter()
        print(f"\n[G_26 mixed: {n2} ord-2, {n3} det w, {n3} det w^2] found {len(found_26)} tuples:")
        for idx, tup in enumerate(found_26):
            res = compute_parabolic_hermitian(tup, verify_sympy=(idx == 0))
            sgn, inert, fac = norm_class_Q_sqrt_m3(res["det_H"])
            classes_26[(res["signature"], sgn * inert)] += 1
            if idx < 3:
                verdict = "SPLIT (d=-1)" if (sgn == -1 and inert == 1) else f"NON-SPLIT (class {sgn*inert})!"
                print(f"  [G_26 k={k_ord2} #{idx+1}] sig={res['signature']}, det={res['det_H']} (fac={fac}) --> {verdict}")
        print(f"  Summary k={k_ord2}: {dict(classes_26)}")

    print("\n" + "=" * 74)
    print("4. SHEPHARD-TODD G_4 (d=2, |G_4|=24, WEIL FOURFOLDS, r=8)")
    print("=" * 74)
    s_g4 = ((ONE, ZERO), (ZERO, W))
    t_g4 = (
        (Qw(Fraction(1, 3), Fraction(2, 3)), Qw(Fraction(-1, 3), Fraction(1, 3))),
        (Qw(Fraction(-2, 3), Fraction(2, 3)), Qw(Fraction(2, 3), Fraction(1, 3))),
    )
    H_g4 = ((Qw(2), ZERO), (ZERO, ONE))
    G4 = generate_group([s_g4, t_g4], limit=50)
    assert len(G4) == 24
    g4_rw = [g for g in G4 if len(mat_rref(mat_sub(g, mat_eye(2)))[1]) == 1 and mat_det(g) == W]
    g4_rw2 = [g for g in G4 if len(mat_rref(mat_sub(g, mat_eye(2)))[1]) == 1 and mat_det(g) == W2]
    g4_rw2_set = set(g4_rw2)
    classes_g4 = Counter()
    found_g4 = []
    for _ in range(3000):
        seq = [rng.choice(g4_rw) for _ in range(4)] + [rng.choice(g4_rw2) for _ in range(3)]
        rng.shuffle(seq)
        prod = mat_eye(2)
        for g in seq:
            prod = mat_mul(prod, g)
        inv_prod = mat_inv(prod)
        if inv_prod in g4_rw2_set:
            cand = seq + [inv_prod]
            if len(generate_group(cand, limit=50)) == 24:
                found_g4.append(cand)
                if len(found_g4) >= 10:
                    break
    for idx, tup in enumerate(found_g4):
        res = compute_parabolic_hermitian(tup, H_V=H_g4, verify_sympy=(idx == 0))
        sgn, inert, fac = norm_class_Q_sqrt_m3(res["det_H"])
        classes_g4[(res["signature"], sgn * inert)] += 1
        if idx < 3:
            verdict = "SPLIT (d=+1)" if (sgn == 1 and inert == 1) else f"NON-SPLIT (class {sgn*inert})!"
            print(f"  [G_4 #{idx+1}] sig={res['signature']}, det={res['det_H']} (fac={fac}) --> {verdict}")
    print(f"Summary across {len(found_g4)} G_4 tuples: {dict(classes_g4)}")


if __name__ == "__main__":
    main()
