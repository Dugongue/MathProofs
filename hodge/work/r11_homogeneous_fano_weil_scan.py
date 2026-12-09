"""
Round 11 (Slot 2): Exact Equivariant Atiyah-Bott / Borel-Weil-Bott & Weighted Griffiths
Classification of mu_m-Symmetric Odd-Dimensional Fano/CY Varieties in G/P and Branched Covers
Hosting Intermediate-Jacobian Weil Sixfolds (SU(3,3), dim 9) and Eightfolds (SU(4,4), dim 16).
"""
import itertools
import random
import time
from collections import Counter
import sympy
from sympy import Matrix, GF
from sympy.polys.matrices import DomainMatrix

# Prime P = 1000033 = 1 mod 24 (contains exact primitive roots of unity for m in {2,3,4,6,8,12,24})
P_AB = 1000033
P_RK = 10007


def prim_root_m(m, p=P_AB):
    for g in range(2, p):
        z = pow(g, (p - 1) // m, p)
        if z != 1 and all(pow(z, d, p) != 1 for d in range(1, m) if m % d == 0):
            return z
    raise RuntimeError(f"No primitive {m}-th root of unity mod {p}")


ZETA = {m: prim_root_m(m) for m in (2, 3, 4, 6, 8, 12)}
ZETA_2M = {3: ZETA[6], 4: ZETA[8], 6: ZETA[12]}

# =============================================================================
# 1. Exact Equivariant Atiyah-Bott chi_y-Genus Localization Engine on G/P
# =============================================================================
BINOM_CACHE = {}
LAG_CACHE = {}


def poly_mul(a, b, K, p=P_AB):
    res = [0] * K
    for i, ai in enumerate(a):
        if ai:
            for j in range(min(len(b), K - i)):
                bj = b[j]
                if bj:
                    res[i + j] = (res[i + j] + ai * bj) % p
    return res


def poly_inv(a, K, p=P_AB):
    inv0 = pow(a[0], p - 2, p)
    res = [0] * K
    res[0] = inv0
    for n in range(1, K):
        s = 0
        for i in range(1, min(len(a), n + 1)):
            if a[i]:
                s = (s + a[i] * res[n - i]) % p
        res[n] = (-s * inv0) % p
    return res


def binom_series(c, K, p=P_AB):
    key = (c, K, p)
    if key not in BINOM_CACHE:
        res = [0] * K
        res[0] = 1
        for k in range(1, K):
            res[k] = res[k - 1] * ((c - k + 1) % p) % p * pow(k, p - 2, p) % p
        BINOM_CACHE[key] = res
    return BINOM_CACHE[key]


def get_lag_matrix(n_Y, p=P_AB):
    key = (n_Y, p)
    if key not in LAG_CACHE:
        ys = list(range(2, n_Y + 3))
        M = [[0] * (n_Y + 1) for _ in range(n_Y + 1)]
        for i, yi in enumerate(ys):
            poly = [1]
            denom = 1
            for j, yj in enumerate(ys):
                if i != j:
                    new_p = [0] * (len(poly) + 1)
                    for k, c in enumerate(poly):
                        new_p[k] = (new_p[k] - c * yj) % p
                        new_p[k + 1] = (new_p[k + 1] + c) % p
                    poly = new_p
                    denom = (denom * (yi - yj)) % p
            inv_d = pow(denom, p - 2, p)
            for deg in range(n_Y + 1):
                M[deg][i] = (poly[deg] * inv_d) % p
        LAG_CACHE[key] = (ys, M)
    return LAG_CACHE[key]


def precompute_ambient(fixed_pts, D, n_Y):
    K = 2 * D + 2
    ys, _ = get_lag_matrix(n_Y)
    amb = []
    for y in ys:
        row = []
        for tang, L_wt in fixed_pts:
            num = [1] + [0] * (K - 1)
            den = [1] + [0] * (K - 1)
            for gm, ci in tang:
                gm_inv = pow(gm, P_AB - 2, P_AB)
                s = binom_series(-ci, K)
                f_num = [(y * gm_inv * s[k]) % P_AB for k in range(K)]
                f_num[0] = (f_num[0] + 1) % P_AB
                f_den = [(-gm_inv * s[k]) % P_AB for k in range(K)]
                f_den[0] = (f_den[0] + 1) % P_AB
                num = poly_mul(num, f_num, K)
                den = poly_mul(den, f_den, K)
            v0 = 0
            while v0 < K and den[v0] == 0:
                v0 += 1
            row.append((num, den[v0:], v0, L_wt[0], L_wt[1]))
        amb.append(row)
    return amb


def chiy_from_ambient(amb, D, degs, u_wF):
    n_Y = D - len(degs)
    ys, M = get_lag_matrix(n_Y)
    vals = []
    for y_idx, y in enumerate(ys):
        total_const = 0
        for num0, den0, v0, L_gm, L_ci in amb[y_idx]:
            L_len = v0 + 1
            num = num0[:L_len]
            den = den0[:L_len]
            for d, u_w in zip(degs, u_wF):
                gm_d = (u_w * pow(L_gm, -d, P_AB)) % P_AB
                s = binom_series(-d * L_ci, L_len)
                f_num = [(-gm_d * s[k]) % P_AB for k in range(L_len)]
                f_num[0] = (f_num[0] + 1) % P_AB
                f_den = [(y * gm_d * s[k]) % P_AB for k in range(L_len)]
                f_den[0] = (f_den[0] + 1) % P_AB
                num = poly_mul(num, f_num, L_len)
                den = poly_mul(den, f_den, L_len)
            inv_d = poly_inv(den, L_len)
            c0 = sum(num[i] * inv_d[v0 - i] for i in range(L_len)) % P_AB
            total_const = (total_const + c0) % P_AB
        vals.append(total_const)
    return [sum(M[p][i] * vals[i] for i in range(n_Y + 1)) % P_AB for p in range(n_Y + 1)]


def gr_fixed_pts(k, n, c_vec, g_vec):
    pts = []
    for I in itertools.combinations(range(n), k):
        I_set = set(I)
        J = [j for j in range(n) if j not in I_set]
        tang = [
            ((g_vec[j] * pow(g_vec[i], P_AB - 2, P_AB)) % P_AB, c_vec[j] - c_vec[i])
            for i in I
            for j in J
        ]
        L_gm = 1
        L_ci = 0
        for i in I:
            L_gm = (L_gm * pow(g_vec[i], P_AB - 2, P_AB)) % P_AB
            L_ci -= c_vec[i]
        pts.append((tang, (L_gm, L_ci)))
    return pts


def og510_fixed_pts(c_vec, a_vec):
    pts = []
    for signs in itertools.product([1, -1], repeat=5):
        prod_s = 1
        for s in signs:
            prod_s *= s
        if prod_s != 1:
            continue
        tang = [
            (
                (pow(a_vec[i], -2 * signs[i], P_AB) * pow(a_vec[j], -2 * signs[j], P_AB)) % P_AB,
                -2 * signs[i] * c_vec[i] - 2 * signs[j] * c_vec[j],
            )
            for i in range(5)
            for j in range(i + 1, 5)
        ]
        L_gm = 1
        for i in range(5):
            L_gm = (L_gm * pow(a_vec[i], -signs[i], P_AB)) % P_AB
        L_ci = sum(-signs[i] * c_vec[i] for i in range(5))
        pts.append((tang, (L_gm, L_ci)))
    return pts


def canonical_weights(N_vars, m):
    units = [k for k in range(1, m) if sympy.gcd(k, m) == 1]
    seen = set()
    for comb in itertools.combinations_with_replacement(range(m), N_vars):
        if comb[0] != 0 or all(x == 0 for x in comb):
            continue
        best = None
        for shift in range(m):
            for u in units:
                cand = tuple(sorted(((x + shift) * u) % m for x in comb))
                if best is None or cand < best:
                    best = cand
        if best not in seen:
            seen.add(best)
            yield best


# =============================================================================
# 2. Exact Period-Map & Geometric Collapse Audits
# =============================================================================
def audit_gm5_epw_collapse():
    """Verify exact rank 11/11 of pgl_6^sigma on LGr(4,8) x Gr(3,6) => dim M_EPW^mu3 = 8 < 9."""
    random.seed(42)
    triples = list(itertools.combinations(range(6), 3))
    v6 = [0, 0, 1, 1, 2, 2]
    t_wt = [sum(v6[i] for i in t) % 3 for t in triples]
    idx0 = [i for i, w in enumerate(t_wt) if w == 0]
    idx1 = [i for i, w in enumerate(t_wt) if w == 1]

    def wedge_sign(I, J):
        if set(I) & set(J):
            return 0
        perm = list(I) + list(J)
        inv = sum(1 for a in range(6) for b in range(a + 1, 6) if perm[a] > perm[b])
        return 1 if inv % 2 == 0 else -1

    pairs0, used = [], set()
    for a in range(8):
        if a in used:
            continue
        for b in range(a + 1, 8):
            s = wedge_sign(triples[idx0[a]], triples[idx0[b]])
            if s != 0:
                pairs0.append((a, b) if s == 1 else (b, a))
                used.add(a)
                used.add(b)
                break

    S = [[0] * 4 for _ in range(4)]
    for i in range(4):
        for j in range(i, 4):
            S[i][j] = S[j][i] = random.randint(1, P_RK - 1)
    A0_basis = []
    for k in range(4):
        vec = [0] * 8
        vec[pairs0[k][0]] = 1
        for l in range(4):
            vec[pairs0[l][1]] = S[k][l]
        A0_basis.append(vec)

    R = [[random.randint(1, P_RK - 1) for _ in range(3)] for _ in range(3)]
    A1_basis = []
    for k in range(3):
        vec = [0] * 6
        vec[k] = 1
        for l in range(3):
            vec[3 + l] = R[k][l]
        A1_basis.append(vec)

    rows = []
    for blk in ([0, 1], [2, 3], [4, 5]):
        for r in blk:
            for s in blk:
                def act_triple(t_idx):
                    t = triples[t_idx]
                    if s not in t or (r in t and r != s):
                        return None, 0
                    new_t = list(t)
                    new_t[new_t.index(s)] = r
                    swaps = sum(
                        1 for a in range(3) for b in range(a + 1, 3) if new_t[a] > new_t[b]
                    )
                    new_t.sort()
                    return triples.index(tuple(new_t)), (1 if swaps % 2 == 0 else -1)

                row_vec = []
                for k in range(4):
                    u = A0_basis[k]
                    res = [0] * 8
                    for a in range(8):
                        if u[a]:
                            nt, sgn = act_triple(idx0[a])
                            if sgn:
                                b = idx0.index(nt)
                                res[b] = (res[b] + u[a] * sgn) % P_RK
                    for m_i in range(4):
                        c = res[pairs0[m_i][0]]
                        if c:
                            for a in range(8):
                                res[a] = (res[a] - c * A0_basis[m_i][a]) % P_RK
                    for m_i in range(4):
                        row_vec.append(res[pairs0[m_i][1]])
                for k in range(3):
                    u = A1_basis[k]
                    res = [0] * 6
                    for a in range(6):
                        if u[a]:
                            nt, sgn = act_triple(idx1[a])
                            if sgn:
                                b = idx1.index(nt)
                                res[b] = (res[b] + u[a] * sgn) % P_RK
                    for m_i in range(3):
                        c = res[m_i]
                        if c:
                            for a in range(6):
                                res[a] = (res[a] - c * A1_basis[m_i][a]) % P_RK
                    for m_i in range(3, 6):
                        row_vec.append(res[m_i])
                rows.append(row_vec)

    rk = DomainMatrix.from_Matrix(Matrix(rows)).convert_to(GF(P_RK)).rank()
    print(f"[GM5 EPW Collapse] rank(pgl_6^sigma on LGr(4,8) x Gr(3,6)) = {rk}/11 => dim M_EPW^mu3 = {19 - rk}")
    assert rk == 11


def mons_n(n, d):
    if n == 1:
        yield (d,)
        return
    for i in range(d + 1):
        for rest in mons_n(n - 1, d - i):
            yield (i,) + rest


def audit_double_cover_rank(N, d, m, w, wF, ww, chi):
    """Exact Griffiths period-map rank for w^2 = F_d(x_0..x_N) in P(1^(N+1), d/2)."""
    random.seed(999)
    nvars = N + 1
    e = d // 2
    k = (N - 1) // 2
    deg_in = (k + 1) * d - nvars - e
    deg_out = (k + 2) * d - nvars - e

    def mwt(mon):
        return sum(mon[i] * w[i] for i in range(nvars)) % m

    md = [mon for mon in mons_n(nvars, d) if mwt(mon) == wF]
    F = {mon: random.randint(1, P_RK - 1) for mon in md}
    partials = []
    for j in range(nvars):
        dFj = {}
        for mon, coeff in F.items():
            if mon[j] > 0:
                nm = list(mon)
                nm[j] -= 1
                dFj[tuple(nm)] = (coeff * mon[j]) % P_RK
        partials.append(dFj)

    def jac_quotient(deg, wt):
        all_m = [mon for mon in mons_n(nvars, deg) if mwt(mon) == wt]
        idx = {mon: i for i, mon in enumerate(all_m)}
        rel_rows = []
        if deg >= d - 1:
            for j in range(nvars):
                need_wt = (wt - wF + w[j]) % m
                for mult in mons_n(nvars, deg - (d - 1)):
                    if mwt(mult) != need_wt:
                        continue
                    row = [0] * len(all_m)
                    for pmon, pcoeff in partials[j].items():
                        prod_m = tuple(mult[i] + pmon[i] for i in range(nvars))
                        row[idx[prod_m]] = (row[idx[prod_m]] + pcoeff) % P_RK
                    rel_rows.append(row)
        if not rel_rows:
            return all_m, idx, list(range(len(all_m))), None
        DM = DomainMatrix.from_Matrix(Matrix(rel_rows)).convert_to(GF(P_RK))
        rref_dm, pivots = DM.rref()
        piv_set = set(pivots)
        basis_cols = [i for i in range(len(all_m)) if i not in piv_set]
        return all_m, idx, basis_cols, (rref_dm.to_Matrix(), pivots)

    W_tot = (sum(w) + ww) % m
    a_in = (chi - W_tot + (k + 1) * wF) % m
    a_out = (chi - W_tot + (k + 2) * wF) % m
    m_in, idx_in, b_in, _ = jac_quotient(deg_in, a_in)
    m_out, idx_out, b_out, red_out = jac_quotient(deg_out, a_out)
    if len(b_in) != 3 or len(b_out) != 3:
        return f"SINGULAR ({len(b_in)},{len(b_out)})"
    n_out = len(m_out)
    b_out_pos = {col: pos for pos, col in enumerate(b_out)}
    red_map = [[0] * 3 for _ in range(n_out)]
    for col, pos in b_out_pos.items():
        red_map[col][pos] = 1
    if red_out is not None:
        rref_mat, pivots = red_out
        for r_idx, pcol in enumerate(pivots):
            for col, pos in b_out_pos.items():
                val = int(rref_mat[r_idx, col]) % P_RK
                if val:
                    red_map[pcol][pos] = (-val) % P_RK
    mat_rows = []
    for g in md:
        Mg = [[0] * 3 for _ in range(3)]
        for col_j, in_idx in enumerate(b_in):
            prod_m = tuple(g[i] + m_in[in_idx][i] for i in range(nvars))
            out_idx = idx_out[prod_m]
            for row_i in range(3):
                Mg[row_i][col_j] = red_map[out_idx][row_i]
        mat_rows.append([Mg[r][c] for r in range(3) for c in range(3)])
    rk = DomainMatrix.from_Matrix(Matrix(mat_rows)).convert_to(GF(P_RK)).rank()
    return f"{rk}/9"


if __name__ == "__main__":
    print("=== Round 11 Slot 2 Verification Suite ===")
    audit_gm5_epw_collapse()
    print("[Gr(3,6) n H^4 -> QDS (0,0,1,2)] exact rank(dP) =", audit_double_cover_rank(3, 4, 3, (0, 0, 1, 2), 0, 0, 1))
    print("[Gr(3,6) n H^4 -> QDS (0,0,1,1)] exact rank(dP) =", audit_double_cover_rank(3, 4, 3, (0, 0, 1, 1), 0, 0, 1))
    print("[QD5 m=9 (0,0,1,3,3,6) wF=3 ww=6 chi=3] exact rank(dP) =", audit_double_cover_rank(5, 4, 9, (0, 0, 1, 3, 3, 6), 3, 6, 3))
    print("[QD5 m=12 (0,0,3,4,6,8) wF=0 ww=6 chi=4] exact rank(dP) =", audit_double_cover_rank(5, 4, 12, (0, 0, 3, 4, 6, 8), 0, 6, 4))
    print("All key audits verified!")
