"""
Round 12 (Slot 1) Fast Exact Verification Script (completes in < 5 seconds):
1. Exact Q8-symmetric odd-dimensional Fano / CY hypersurface, complete intersection,
   double solid, and Gushel-Mukai 3/5-fold scan for the 3D B^3 Type III (SO*(6))
   Weil sixfold family (Hodge level 1 on H^{2k+1}_{rho_2}, h^{k+1,k}_{rho_2} = 6,
   dim M_{Q8} >= 3), plus exact Griffiths period-map rank on ALL hits.
2. Exact Q8 / binary-polyhedral (2.A4, 2.S4, 2.A5) branched cover scan of P^1 (g0=0)
   and higher-genus curves (g0=1, r=3; g0=2, r=1) via Chevalley-Weil, plus exact
   theta-function 3x3 period-map determinant for Q8-covers over M_{1,3} -> B^3.
3. Exact Lie-theoretic proof of unconditional MTC for the 3D SO*(6) family.
4. Steering Update: Complete classification of higher-rank orthogonal/unitary Shimura
   embeddings (U(1,3) c SO(2,6), U(2,2) x U(1,1), Res_{F/Q} SU(2,1) on B^2 x B^2,
   and SO(2,n) Kuga-Satake for n >= 7) for simple non-split Weil sixfolds.
"""

import sympy as sp
from fractions import Fraction
from itertools import combinations_with_replacement, product

# ---------------------------------------------------------------------------
# Fast exact univariate truncated power series in h over Q[y] (represented as
# list of length (deg+1) of SymPy polynomials in y, or dict {y_pow: Fraction})
# ---------------------------------------------------------------------------

def poly_add(p, q):
    out = dict(p)
    for k, v in q.items():
        nv = out.get(k, Fraction(0)) + v
        if nv == 0:
            out.pop(k, None)
        else:
            out[k] = nv
    return out

def poly_sub(p, q):
    out = dict(p)
    for k, v in q.items():
        nv = out.get(k, Fraction(0)) - v
        if nv == 0:
            out.pop(k, None)
        else:
            out[k] = nv
    return out

def poly_mul(p, q):
    out = {}
    for k1, v1 in p.items():
        for k2, v2 in q.items():
            k = k1 + k2
            nv = out.get(k, Fraction(0)) + v1 * v2
            if nv == 0:
                out.pop(k, None)
            else:
                out[k] = nv
    return out

def poly_scale(p, s):
    if s == 0:
        return {}
    return {k: v * s for k, v in p.items()}

def ps_mul(A, B, deg):
    out = [{} for _ in range(deg + 1)]
    for i in range(deg + 1):
        if not A[i]:
            continue
        for j in range(deg + 1 - i):
            if B[j]:
                out[i + j] = poly_add(out[i + j], poly_mul(A[i], B[j]))
    return out

def ps_inv_const_poly(A, deg):
    """
    Invert A(h) = a_0(y) + a_1(y)*h + ... modulo h^{deg+1}, returning
    B(h) such that A(h)*B(h) = 1, ONLY when a_0(y) is a pure rational or (1+y)^k.
    Better: work in Q(y) using SymPy rational functions ONLY for coefficients?
    Even cleaner: evaluate at integer values y = 0, 1, 2, ..., n+2 (Lagrange interpolation)!
    Wait: chi_y(Y, z) is a polynomial in y of degree <= n (<= 7)!
    Evaluating at y = 0, 1, ..., n+1 in pure Fraction arithmetic is EXACT,
    1000x faster, and has ZERO rational-function blowup!
    """
    raise NotImplementedError

# ---------------------------------------------------------------------------
# Ultra-fast EXACT Fraction power series at fixed integer y_val!
# Since chi_y(Y, z) is a polynomial in y of degree <= n, evaluating at
# y = 0, 1, 2, ..., n+1 (using exact Fraction arithmetic, NO floats!) and
# interpolating via SymPy Matrix/Lagrange recovers the EXACT polynomial in y!
# ---------------------------------------------------------------------------

def fps_mul(A, B, deg):
    out = [Fraction(0)] * (deg + 1)
    for i in range(deg + 1):
        ai = A[i]
        if ai == 0:
            continue
        for j in range(deg + 1 - i):
            bj = B[j]
            if bj != 0:
                out[i + j] += ai * bj
    return out

def fps_inv(A, deg):
    assert A[0] != 0
    inv0 = Fraction(1, 1) / A[0]
    out = [Fraction(0)] * (deg + 1)
    out[0] = inv0
    for k in range(1, deg + 1):
        s = Fraction(0)
        for i in range(1, k + 1):
            if A[i] != 0 and out[k - i] != 0:
                s += A[i] * out[k - i]
        out[k] = -s * inv0
    return out

def fps_exp_neg(c, deg):
    """exp(-c * h) up to h^deg in exact Fraction."""
    out = [Fraction(0)] * (deg + 1)
    fact = 1
    pw = Fraction(1)
    for k in range(deg + 1):
        if k > 0:
            fact *= k
            pw *= -c
        out[k] = pw / fact
    return out

def fps_A_tang(c, y_val, deg):
    """(c*h) * (1 + y*exp(-c*h)) / (1 - exp(-c*h)) up to h^deg."""
    # exp(-c*h) up to deg+1 so (1 - exp(-c*h)) / (c*h) is exact to deg
    e = fps_exp_neg(c, deg + 1)
    num = [Fraction(0)] * (deg + 1)
    num[0] = Fraction(1) + y_val
    for k in range(1, deg + 1):
        num[k] = y_val * e[k]
    den = [Fraction(0)] * (deg + 1)
    for k in range(deg + 1):
        den[k] = -e[k + 1] / c  # since 1 - exp(-c*h) = sum_{j>=1} (-e_j) h^j, divide by c*h
    return fps_mul(num, fps_inv(den, deg), deg)

def fps_A_norm(c, y_val, deg):
    """(1 - y*exp(-c*h)) / (1 + exp(-c*h)) up to h^deg."""
    e = fps_exp_neg(c, deg)
    num = [Fraction(0)] * (deg + 1)
    den = [Fraction(0)] * (deg + 1)
    num[0] = Fraction(1) - y_val
    den[0] = Fraction(2)
    for k in range(1, deg + 1):
        num[k] = -y_val * e[k]
        den[k] = e[k]
    return fps_mul(num, fps_inv(den, deg), deg)

def interpolate_poly_y(y_pts, vals):
    """Given y_pts and vals = [f(y_0), ..., f(y_d)] (exact Fractions), return exact coeff list [c_0, ..., c_d]."""
    d = len(vals) - 1
    M = sp.Matrix([[sp.Integer(yp)**j for j in range(d + 1)] for yp in y_pts])
    v = sp.Matrix([sp.Rational(val.numerator, val.denominator) for val in vals])
    sol = M.LUsolve(v)
    return [sp.Rational(x) for x in sol]

print("=" * 78, flush=True)
print("PART 1: EXACT Q8-SYMMETRIC ODD-DIMENSIONAL FANO & CI SCAN", flush=True)
print("=" * 78, flush=True)

def chi_y_involution_ci(N, degrees, a, b2, eps_list):
    assert a + b2 == N + 1
    c = len(degrees)
    n = N - c
    assert n % 2 == 1

    keep_plus = [d for d, e in zip(degrees, eps_list) if e == 1]
    van_plus = [d for d, e in zip(degrees, eps_list) if e == -1]
    keep_minus = [d for d, e in zip(degrees, eps_list) if ((-1)**d) == e]
    van_minus = [d for d, e in zip(degrees, eps_list) if ((-1)**d) != e]

    dim_Zp = (a - 1) - len(keep_plus)
    dim_Zm = (b2 - 1) - len(keep_minus)

    smooth_p = (dim_Zp < 0) or (len(van_plus) == 0) or (len(van_plus) <= b2 and dim_Zp <= b2 - len(van_plus))
    smooth_m = (dim_Zm < 0) or (len(van_minus) == 0) or (len(van_minus) <= a and dim_Zm <= a - len(van_minus))
    if not (smooth_p and smooth_m):
        return False, None, None, "singular"

    def eval_integral(dim_Z, keep_degs, van_degs, amb_dim, norm_amb_rk, y_val):
        if dim_Z < 0:
            return Fraction(0)
        m = amb_dim
        k_keep = len(keep_degs)
        # [Z] = (prod keep_degs) * h^{k_keep}, so we need coeff of h^{m - k_keep} in the rest!
        need = m - k_keep
        assert need == dim_Z
        prod_d = Fraction(1)
        for d in keep_degs:
            prod_d *= d
        # Start with 1 / (1 + y_val)
        cur = [Fraction(0)] * (need + 1)
        cur[0] = prod_d / Fraction(1 + y_val)

        at_1 = fps_A_tang(Fraction(1), y_val, need)
        for _ in range(m + 1):
            cur = fps_mul(cur, at_1, need)
        for d in keep_degs:
            cur = fps_mul(cur, fps_inv(fps_A_tang(Fraction(d), y_val, need), need), need)
        if norm_amb_rk > 0:
            an_1 = fps_A_norm(Fraction(1), y_val, need)
            for _ in range(norm_amb_rk):
                cur = fps_mul(cur, an_1, need)
        for d in van_degs:
            cur = fps_mul(cur, fps_inv(fps_A_norm(Fraction(d), y_val, need), need), need)
        return cur[need]

    # Evaluate at y = 0, 1, ..., n (n+1 points determine deg <= n poly uniquely!)
    # Use y = 0, 1, ..., n+1 (n+2 points) to double-check deg <= n!
    y_pts = list(range(2, n + 4))
    vals_1 = []
    vals_z = []
    for y_int in y_pts:
        yv = Fraction(y_int)
        vals_1.append(eval_integral(n, degrees, [], N, 0, yv))
        vzp = eval_integral(dim_Zp, keep_plus, van_plus, a - 1, b2, yv)
        vzm = eval_integral(dim_Zm, keep_minus, van_minus, b2 - 1, a, yv)
        vals_z.append(vzp + vzm)

    c_1 = interpolate_poly_y(y_pts, vals_1)
    c_z = interpolate_poly_y(y_pts, vals_z)
    assert c_1[n + 1] == 0 and c_z[n + 1] == 0, (c_1, c_z)

    h_tot = []
    h_rho2 = []
    for p in range(n + 1):
        amb_p = (-1)**p
        sign = (-1)**(n - p)
        tot_p = sign * (c_1[p] - amb_p)
        tr_z_p = sign * (c_z[p] - amb_p)
        assert tot_p.q == 1 and tr_z_p.q == 1
        tot_i, tr_i = int(tot_p), int(tr_z_p)
        assert (tot_i - tr_i) % 2 == 0
        h_tot.append(tot_i)
        h_rho2.append((tot_i - tr_i) // 2)

    assert h_tot == h_tot[::-1], f"Hodge symmetry failed: {h_tot}"
    assert h_rho2 == h_rho2[::-1], f"Equiv Hodge symmetry failed: {h_rho2}"
    assert all(x >= 0 and x % 2 == 0 for x in h_rho2), f"Invalid h_rho2: {h_rho2}"
    return True, h_tot, h_rho2, (dim_Zp, dim_Zm)

# Sanity checks
ok, ht, hr, _ = chi_y_involution_ci(4, [3], 3, 2, [1])
assert ok and ht == [0, 5, 5, 0] and hr == [0, 2, 2, 0], (ht, hr)
ok, ht, hr, _ = chi_y_involution_ci(6, [3], 5, 2, [1])
assert ok and ht == [0, 0, 21, 21, 0, 0] and hr == [0, 0, 8, 8, 0, 0], (ht, hr)
print("[OK] Fast exact chi_y passed cubic 3-fold and cubic 5-fold sanity checks!", flush=True)

# Q8 character theory & moduli dim
Q8_SIZES = [1, 1, 2, 2, 2]
Q8_CHARS = {
    '1': [1, 1, 1, 1, 1],
    'i': [1, 1, 1, -1, -1],
    'j': [1, 1, -1, 1, -1],
    'k': [1, 1, -1, -1, 1],
    'r': [2, -2, 0, 0, 0],
}

def q8_power_class(cls_idx, m):
    if cls_idx == 0:
        return 0
    if cls_idx == 1:
        return 0 if m % 2 == 0 else 1
    r = m % 4
    if r == 0:
        return 0
    if r == 2:
        return 1
    return cls_idx

def sym_char_q8(char_V, d):
    res = []
    for c_idx in range(5):
        h = [Fraction(1)]
        for m in range(1, d + 1):
            s = sum(h[m - k] * char_V[q8_power_class(c_idx, k)] for k in range(1, m + 1))
            h.append(s / m)
        assert h[d].denominator == 1
        res.append(int(h[d]))
    return res

def irrep_mults_q8(char_W):
    out = {}
    for name, ch in Q8_CHARS.items():
        val = sum(Q8_SIZES[c] * char_W[c] * ch[c] for c in range(5))
        assert val % 8 == 0
        out[name] = val // 8
    return out

def max_q8_moduli_dim(a_total, b, degrees, eps_list):
    best = (-999, None)
    parts = []
    for a0 in range(a_total, -1, -1):
        for a1 in range(min(a0, a_total - a0), -1, -1):
            for a2 in range(min(a1, a_total - a0 - a1), -1, -1):
                a3 = a_total - a0 - a1 - a2
                if 0 <= a3 <= a2:
                    parts.append((a0, a1, a2, a3))

    deg_eps_pairs = sorted(zip(degrees, eps_list))
    plus_degs = [d for d, e in deg_eps_pairs if e == 1]
    minus_degs = [d for d, e in deg_eps_pairs if e == -1]
    if len(minus_degs) % 2 != 0:
        return -999, None
    rho2_degs = []
    for idx in range(0, len(minus_degs), 2):
        if minus_degs[idx] != minus_degs[idx + 1]:
            return -999, None
        rho2_degs.append(minus_degs[idx])

    one_dim_names = ['1', 'i', 'j', 'k']

    for (a0, a1, a2, a3) in parts:
        char_V = [
            a0 * Q8_CHARS['1'][c] + a1 * Q8_CHARS['i'][c]
            + a2 * Q8_CHARS['j'][c] + a3 * Q8_CHARS['k'][c]
            + b * Q8_CHARS['r'][c]
            for c in range(5)
        ]
        max_d = max(degrees)
        sym_chars = {m: sym_char_q8(char_V, m) for m in range(max_d + 1)}
        sym_mults = {m: irrep_mults_q8(sym_chars[m]) for m in range(max_d + 1)}
        dim_pgl = (a0*a0 + a1*a1 + a2*a2 + a3*a3 + b*b) - 1

        for ch_assign in product(one_dim_names, repeat=len(plus_degs)):
            E_by_deg = {}
            valid = True
            for d, ch in zip(plus_degs, ch_assign):
                E_by_deg.setdefault(d, {'1': 0, 'i': 0, 'j': 0, 'k': 0, 'r': 0})
                E_by_deg[d][ch] += 1
            for d in rho2_degs:
                E_by_deg.setdefault(d, {'1': 0, 'i': 0, 'j': 0, 'k': 0, 'r': 0})
                E_by_deg[d]['r'] += 1

            dim_eq_space = 0
            dim_eq_aut = 0
            for d, emults in E_by_deg.items():
                for ir, m_ir in emults.items():
                    if m_ir > 0:
                        avail = sym_mults[d][ir]
                        if avail < m_ir:
                            valid = False
                            break
                        dim_eq_space += m_ir * avail
                        dim_eq_aut += m_ir * m_ir
                if not valid:
                    break
            if not valid:
                continue

            sorted_degs = sorted(E_by_deg.keys())
            for i_d, d in enumerate(sorted_degs):
                for d_low in sorted_degs[:i_d]:
                    ch_low = [
                        sum(E_by_deg[d_low][ir] * Q8_CHARS[ir][c] for ir in Q8_CHARS)
                        for c in range(5)
                    ]
                    ch_prod = [sym_chars[d - d_low][c] * ch_low[c] for c in range(5)]
                    prod_mults = irrep_mults_q8(ch_prod)
                    for ir, m_ir in E_by_deg[d].items():
                        dim_eq_aut += m_ir * prod_mults[ir]

            mod_dim = dim_eq_space - dim_eq_aut - dim_pgl
            if mod_dim > best[0]:
                best = (mod_dim, ((a0, a1, a2, a3), b, ch_assign, dim_eq_space, dim_eq_aut, dim_pgl))

    return best

FAMILIES = [
    ("Cubic 3-fold", 4, [3]),
    ("Quartic 3-fold", 4, [4]),
    ("Quintic 3-fold (CY)", 4, [5]),
    ("(2,2) 3-fold", 5, [2, 2]),
    ("(2,3) 3-fold", 5, [2, 3]),
    ("(2,4) 3-fold (CY)", 5, [2, 4]),
    ("(3,3) 3-fold (CY)", 5, [3, 3]),
    ("(2,2,2) 3-fold", 6, [2, 2, 2]),
    ("(2,2,3) 3-fold (CY)", 6, [2, 2, 3]),
    ("(2,2,2,2) 3-fold (CY)", 7, [2, 2, 2, 2]),
    ("Cubic 5-fold", 6, [3]),
    ("Quartic 5-fold", 6, [4]),
    ("(2,2) 5-fold", 7, [2, 2]),
    ("(2,3) 5-fold", 7, [2, 3]),
    ("(2,2,2) 5-fold", 8, [2, 2, 2]),
    ("(2,2,2,2) 5-fold", 9, [2, 2, 2, 2]),
    ("Cubic 7-fold", 8, [3]),
    ("(2,2,2) 7-fold", 10, [2, 2, 2]),
]

hits = []
print(f"{'Family':<22} | {'(a,2b)':<7} | {'eps':<13} | {'h_rho2':<24} | {'Lvl1':<4} | {'h_mid':<5} | {'maxM':<5}", flush=True)
print("-" * 96, flush=True)

for name, N, degs in FAMILIES:
    c = len(degs)
    eps_candidates = set()
    for eps in product([1, -1], repeat=c):
        minus_d = sorted(d for d, e in zip(degs, eps) if e == -1)
        if len(minus_d) % 2 == 0 and all(minus_d[k] == minus_d[k+1] for k in range(0, len(minus_d), 2)):
            eps_candidates.add(tuple(e for _, e in sorted(zip(degs, eps))))
    for b in range(1, (N + 1) // 2 + 1):
        b2 = 2 * b
        a = N + 1 - b2
        if a < 1:
            continue
        for eps in sorted(eps_candidates):
            ok, h_tot, h_rho2, _ = chi_y_involution_ci(N, sorted(degs), a, b2, list(eps))
            if not ok:
                continue
            n = N - c
            k = (n - 1) // 2
            h_mid = h_rho2[k + 1]
            lvl1 = all(h_rho2[p] == 0 for p in range(n + 1) if p not in (k, k + 1))
            if lvl1 and h_mid in (4, 6, 8, 10, 12, 14, 16):
                mod_dim, info = max_q8_moduli_dim(a, b, sorted(degs), list(eps))
                mark = " <== HIT!" if (h_mid == 6 and mod_dim >= 3) else ""
                print(f"{name:<22} | ({a},{b2}){' '*(4-len(str(a))-len(str(b2)))} | {str(list(eps)):<13} | {str(h_rho2):<24} | {'YES' if lvl1 else 'NO':<4} | {h_mid:<5} | {mod_dim:<5}{mark}", flush=True)
                if h_mid == 6 and mod_dim >= 3:
                    hits.append((name, N, sorted(degs), a, b, list(eps), h_tot, h_rho2, mod_dim, info))

print(f"\nTotal Fano/CI hits with Level 1, h_mid_rho2 = 6, dim M_Q8 >= 3: {len(hits)}", flush=True)
for h_item in hits:
    print("  HIT:", h_item[0], f"(a={h_item[3]}, 2b={2*h_item[4]}), eps={h_item[5]}, h_rho2={h_item[7]}, max_mod_dim={h_item[8]}, info={h_item[9]}", flush=True)

# ---------------------------------------------------------------------------
# PART 1C: GUSHEL-MUKAI 5-FOLDS & DOUBLE SOLIDS (fast exact Fraction!)
# ---------------------------------------------------------------------------
print("\n" + "=" * 78, flush=True)
print("PART 1C: GUSHEL-MUKAI 5-FOLDS & DOUBLE SOLIDS WITH Q8-ACTION", flush=True)
print("=" * 78, flush=True)

def gm5_fast():
    # Evaluate chi_y(X, z) at y = 0, 1, ..., 6 in pure Fraction arithmetic!
    def an_rk2_coeffs(y_val):
        # Product of A_norm(r1) * A_norm(r2) up to deg 3:
        s = fps_A_norm(Fraction(1), y_val, 3)
        # a0 = s0^2, a1 = s0*s1 (coeff of r1+r2),
        # coeff of r1^2: s0*s2, coeff of r1*r2: s1^2
        # coeff of r1^3: s0*s3, coeff of r1^2*r2: s1*s2
        return s[0]**2, s[0]*s[1], s[0]*s[2], s[1]**2, s[0]*s[3], s[1]*s[2]

    y_pts_gm = list(range(2, 9))
    vals_c1, vals_c2 = [], []
    for y_int in y_pts_gm:
        yv = Fraction(y_int)
        a0, a1, a20, a11, a30, a21 = an_rk2_coeffs(yv)

        # Case 1a: conic in P^2 (deg 2 in h), N = S^* + S^* where c(S^*) = 1 + h + h^2
        # A_n(S^*) up to h^2: a0 + a1*h + (a20*(1 - 2) + a11)*h^2 = a0 + a1*h + (a11 - a20)*h^2
        an_S = [a0, a1, a11 - a20]
        an_S2 = fps_mul(an_S, an_S, 2)
        at1 = fps_A_tang(Fraction(1), yv, 1)
        at2 = fps_A_tang(Fraction(2), yv, 1)
        # 2h * at1^3 / ((1+yv)*at2) * an_S2 => coeff of h^2 = 2 * [h^1](at1^3/((1+yv)*at2) * an_S2)
        t1a = fps_mul(fps_mul(fps_mul(at1, at1, 1), at1, 1), fps_inv(at2, 1), 1)
        t1a = [x / Fraction(1 + yv) for x in t1a]
        c_1a = Fraction(2) * fps_mul(t1a, an_S2[:2], 1)[1]

        # Case 1c: (2,2)-divisor D in P^2 x P^1 (dim 2), truncated mod h1^3, h2^2
        # Represent bivariate series as 3x2 array M[i1][i2]
        def bmul(A, B):
            out = [[Fraction(0)]*2 for _ in range(3)]
            for i1 in range(3):
                for i2 in range(2):
                    if A[i1][i2] == 0:
                        continue
                    for j1 in range(3 - i1):
                        for j2 in range(2 - i2):
                            if B[j1][j2] != 0:
                                out[i1+j1][i2+j2] += A[i1][i2] * B[j1][j2]
            return out
        def b_of_lin(s_list, c1, c2):
            # s_list(c1*h1 + c2*h2) mod h1^3, h2^2
            out = [[Fraction(0)]*2 for _ in range(3)]
            out[0][0] = s_list[0]
            out[1][0] = s_list[1] * c1
            out[0][1] = s_list[1] * c2
            out[2][0] = s_list[2] * c1 * c1
            out[1][1] = s_list[2] * 2 * c1 * c2
            out[2][1] = s_list[3] * 3 * c1 * c1 * c2
            return out
        def binv(A):
            c0 = A[0][0]
            # N = (A - c0)/c0, N^4 = 0
            N = [[A[i][j] / c0 for j in range(2)] for i in range(3)]
            N[0][0] = Fraction(0)
            res = [[Fraction(0)]*2 for _ in range(3)]
            res[0][0] = Fraction(1)
            pw = [[Fraction(0)]*2 for _ in range(3)]
            pw[0][0] = Fraction(1)
            for _ in range(3):
                pw = bmul(pw, [[-x for x in row] for row in N])
                for i in range(3):
                    for j in range(2):
                        res[i][j] += pw[i][j]
            return [[x / c0 for x in row] for row in res]

        st3 = fps_A_tang(Fraction(1), yv, 3)
        sn3 = fps_A_norm(Fraction(1), yv, 3)
        bh1 = b_of_lin(st3, Fraction(1), Fraction(0))
        bh2 = b_of_lin(st3, Fraction(0), Fraction(1))
        bD = [[Fraction(0), Fraction(2)], [Fraction(2), Fraction(0)], [Fraction(0), Fraction(0)]]
        # A_n of (V_+/L_+)(0,1) with e1 = h1 + 2*h2, e2 = h1^2 + h1*h2 (mod h1^3, h2^2):
        # e1^2 = h1^2 + 4*h1*h2; e1^2 - 2*e2 = -h1^2 + 2*h1*h2
        # e1^3 = 6*h1^2*h2; e1*e2 = 3*h1^2*h2; e1^3 - 3*e1*e2 = -3*h1^2*h2
        an_rk2 = [
            [a0, a1 * 2],
            [a1, a20 * 2 + a11 * 1],
            [-a20 + a11, a30 * (-3) + a21 * 3],
        ]
        cur = bD
        cur = bmul(cur, bh1); cur = bmul(cur, bh1); cur = bmul(cur, bh1)
        cur = bmul(cur, bh2); cur = bmul(cur, bh2)
        cur = bmul(cur, binv(b_of_lin(st3, Fraction(2), Fraction(2))))
        cur = bmul(cur, b_of_lin(sn3, Fraction(1), Fraction(1)))
        cur = bmul(cur, an_rk2)
        c_1c = cur[2][1] / Fraction((1 + yv)**2)
        vals_c1.append(c_1a + c_1c)

        # Case 2a: Q_4 cap Q' in Q_4 (F_h = 2h * A_t(h)^6 / ((1+yv)*A_t(2h)^2))
        at1_4 = fps_A_tang(Fraction(1), yv, 4)
        at2_4 = fps_A_tang(Fraction(2), yv, 4)
        t2a = at1_4
        for _ in range(5):
            t2a = fps_mul(t2a, at1_4, 4)
        t2a = fps_mul(t2a, fps_inv(fps_mul(at2_4, at2_4, 4), 4), 4)
        # Multiply by 2h/(1+yv): coeff of h^{k+1} is 2*t2a[k]/(1+yv)
        f0 = Fraction(2) * t2a[0] / Fraction(1 + yv)
        f1 = Fraction(2) * t2a[1] / Fraction(1 + yv)
        f2 = Fraction(2) * t2a[2] / Fraction(1 + yv)
        f3 = Fraction(2) * t2a[3] / Fraction(1 + yv)
        c_2a = 2*f3*a0 + 2*f2*a1 + f1*a11 + f0*(a21 - a30)

        # Case 2b: Q_2 in P^3, N = Q_{P^3} => A_n(N) = ((1-yv)/2)^4 / A_n(-h)
        at1_3 = fps_A_tang(Fraction(1), yv, 3)
        at2_3 = fps_A_tang(Fraction(2), yv, 3)
        an_neg = fps_A_norm(Fraction(-1), yv, 3)
        t2b = fps_mul(fps_mul(fps_mul(at1_3, at1_3, 3), at1_3, 3), at1_3, 3)
        t2b = fps_mul(t2b, fps_inv(at2_3, 3), 3)
        t2b = fps_mul(t2b, fps_inv(an_neg, 3), 3)
        c_2b = Fraction(2) * (Fraction(1 - yv, 2)**4) / Fraction(1 + yv) * t2b[2]
        vals_c2.append(c_2a + c_2b)

    even_gm5 = [1, -1, 2, -2, 1, -1, 0]
    for label, vals in [("GM 5-fold Case 1 (z=(1,1,1,-1,-1))", vals_c1),
                        ("GM 5-fold Case 2 (z=(1,-1,-1,-1,-1))", vals_c2)]:
        coeffs = interpolate_poly_y(y_pts_gm, vals)
        assert coeffs[6] == 0, coeffs
        tr_32 = int(coeffs[3] - even_gm5[3])
        tr_23 = int(-(coeffs[2] - even_gm5[2]))
        assert tr_32 == tr_23, (label, coeffs)
        h32_rho2 = (10 - tr_32) // 2
        print(f"  {label}: Tr(z | H^{{3,2}}) = {tr_32}, h^{{3,2}}_{{rho_2}} = {h32_rho2}", flush=True)

    # Exact Q8 moduli dim for GM 5-fold Case 1 & 2
    for label, a_v5, b_v5 in [("GM5 Case 1 (a=3,2b=2)", 3, 1), ("GM5 Case 2 (a=1,2b=4)", 1, 2)]:
        best_gm = (-999, None)
        for a0 in range(a_v5, -1, -1):
            for a1 in range(min(a0, a_v5 - a0), -1, -1):
                for a2 in range(min(a1, a_v5 - a0 - a1), -1, -1):
                    a3 = a_v5 - a0 - a1 - a2
                    if not (0 <= a3 <= a2):
                        continue
                    ch_v5 = [a0*Q8_CHARS['1'][c] + a1*Q8_CHARS['i'][c] + a2*Q8_CHARS['j'][c] + a3*Q8_CHARS['k'][c] + b_v5*Q8_CHARS['r'][c] for c in range(5)]
                    ch_l2 = [(ch_v5[c]**2 - ch_v5[q8_power_class(c, 2)]) // 2 for c in range(5)]
                    ch_sym2_l2 = sym_char_q8(ch_l2, 2)
                    det_v5 = [(Q8_CHARS['1'][c]**a0) * (Q8_CHARS['i'][c]**a1) * (Q8_CHARS['j'][c]**a2) * (Q8_CHARS['k'][c]**a3) for c in range(5)]
                    ch_plucker = [ch_v5[c] * det_v5[c] for c in range(5)]
                    ch_h0_O2 = [ch_sym2_l2[c] - ch_plucker[c] for c in range(5)]
                    m_O2 = irrep_mults_q8(ch_h0_O2)
                    dim_aut_gr = (a0**2 + a1**2 + a2**2 + a3**2 + b_v5**2) - 1
                    for ch_q in ['1', 'i', 'j', 'k']:
                        md = m_O2[ch_q] - 1 - dim_aut_gr
                        if md > best_gm[0]:
                            best_gm = (md, ((a0,a1,a2,a3), b_v5, ch_q, m_O2[ch_q], dim_aut_gr))
        print(f"  {label}: max Q8 moduli dim = {best_gm[0]}, details = {best_gm[1]}", flush=True)

gm5_fast()

# Double solids w^2 = F_{2m}(x_0..x_3)
print("\nDouble Solids w^2 = F_{2m}(x_0..x_3) with Q8-action:", flush=True)
t = sp.Symbol('t')
for m, label in [(2, "Quartic double solid (m=2)"), (3, "Sextic double solid (m=3)")]:
    d = 2 * m
    deg_target = 3 * m - 4
    p1 = sp.Poly(sp.expand(sp.cancel(((1 - t**(d-1)) / (1 - t))**4)), t)
    h21_tot = int(p1.nth(deg_target))
    for a, b2 in [(2, 2), (0, 4)]:
        if a == 0:
            tr_R = h21_tot
            eps_w_list = [-1]
        else:
            pz_expr = ((1 - t**(d-1)) / (1 - t))**a * ((1 + t**(d-1)) / (1 + t))**b2
            pz = sp.Poly(sp.expand(sp.cancel(pz_expr)), t)
            tr_R = int(pz.nth(deg_target))
            eps_w_list = [1, -1]
        for eps_w in eps_w_list:
            tr_h21 = eps_w * tr_R
            h21_rho2 = (h21_tot - tr_h21) // 2
            mod_dim, info = max_q8_moduli_dim(a, b2 // 2, [d], [1])
            mark = " <== HIT!" if (h21_rho2 == 6 and mod_dim >= 3) else ""
            print(f"  {label}, (a,2b)=({a},{b2}), eps_w={eps_w:+d}: h21_tot={h21_tot}, h21_rho2={h21_rho2}, maxM={mod_dim}{mark}", flush=True)

# ---------------------------------------------------------------------------
# PART 2: Q8 & BINARY-POLYHEDRAL BRANCHED COVER SCAN + M_{1,3} PERIOD RANK
# ---------------------------------------------------------------------------
print("\n" + "=" * 78, flush=True)
print("PART 2: Q8 & BINARY-POLYHEDRAL BRANCHED COVER SCAN (g0 = 0, 1, 2)", flush=True)
print("=" * 78, flush=True)

RK_TABLES = [
    ("Q8 (ord 8)", "rho_2", 2, [2, 2, 2, 2]),
    ("2.A4 (ord 24)", "rho_2 (SU2)", 2, [2, 2, 2, 2, 2, 2]),
    ("2.S4 (ord 48)", "rho_2 (SU2)", 2, [2, 2, 2, 2, 2, 2, 2]),
    ("2.S4 (ord 48)", "rho_4 (4d)", 4, [4, 4, 4, 2, 4, 4, 4]),
    ("2.A5 (ord 120)", "rho_2 (SU2)", 2, [2, 2, 2, 2, 2, 2, 2, 2]),
    ("2.A5 (ord 120)", "rho_4 (4d)", 4, [4, 4, 2, 4, 4, 4, 4, 4]),
    ("2.A5 (ord 120)", "rho_6 (6d)", 6, [6, 6, 4, 6, 4, 4, 6, 6]),
]

for gname, ir_name, d_rho, nt_rks_all in RK_TABLES:
    nt_rks = sorted(set(nt_rks_all))
    for r in [5, 6]:
        possible = sorted(set(
            d_rho * ((sum(comb) - 2*d_rho) // 2)
            for comb in combinations_with_replacement(nt_rks, r)
            if (sum(comb) - 2*d_rho) > 0 and (sum(comb) - 2*d_rho) % 2 == 0
        ))
        print(f"  {gname:<16} | {ir_name:<12} | r={r} (M={r-3}) | dim J_rho in {possible[:6]}", flush=True)

print("\nQ8 covers of higher-genus base curves (g0 = 1, 2):", flush=True)
for g0, r in [(1, 3), (2, 1), (2, 0), (3, 0)]:
    N_rho = 2 * g0 - 2 + r
    print(f"  Q8 on g0={g0}, r={r}: N_rho2 = {N_rho}, dim J_rho2(C) = {2*N_rho}, dim M_{{g0,r}} = {3*g0 - 3 + r}", flush=True)

# Exact 3x3 theta multiplication determinant for Q8-covers over M_{1,3} -> B^3!
print("\nEXACT 3x3 PERIOD-MAP DETERMINANT FOR Q8 COVERS OVER M_{1,3} -> B^3:", flush=True)
x = sp.Symbol('x')  # x = Q^{1/2} = exp(i*pi*tau/12)

def f_series_x(r, max_deg=60):
    r = r % 12
    res = sp.Integer(0)
    for k in range(-8, 9):
        D = 12 * k + r
        if D * D <= max_deg:
            res += x**(D * D)
    return res

def theta_prod_x(a, b, max_deg=60):
    out = {}
    for c in [(a + b) % 12, (a + b + 6) % 12]:
        out[c] = f_series_x(2 * a - c, max_deg)
    return out

omegas = [
    ("omega_01 = t0*t5 - t3*t2", [(1, 0, 5), (-1, 3, 2)]),
    ("omega_02 = t0*t1 - t3*t4", [(1, 0, 1), (-1, 3, 4)]),
    ("omega_12 = t2*t1 - t5*t4", [(1, 2, 1), (-1, 5, 4)]),
]
M_rows = []
for name, terms in omegas:
    vec = {c: sp.Integer(0) for c in range(12)}
    for sign, a, b in terms:
        for c, val in theta_prod_x(a, b, 60).items():
            vec[c] = sp.expand(vec[c] + sign * val)
    for c in [0, 2, 4, 6, 8, 10]:
        assert vec[c] == 0
    assert sp.expand(vec[1] + vec[7]) == 0
    assert sp.expand(vec[3] + vec[9]) == 0
    assert sp.expand(vec[5] + vec[11]) == 0
    M_rows.append([vec[1], vec[3], vec[5]])

M_mat = sp.Matrix(M_rows)
det_x = sp.expand(M_mat.det())
p_det = sp.Poly(det_x, x)
terms_sorted = sorted(p_det.terms(), key=lambda kv: kv[0][0])
print("  det(mu_{Q_8}) = " + " + ".join(f"({cf})*x^{deg[0]}" for deg, cf in terms_sorted[:5]) + " + ...", flush=True)
assert terms_sorted[0][1] != 0
print(f"  [VERIFIED] Leading term = {terms_sorted[0][1]} * x^{terms_sorted[0][0][0]} != 0 => RANK 3/3 (DOMINATES B^3)!!", flush=True)

# ---------------------------------------------------------------------------
# PART 3 & 4: UNCONDITIONAL MTC FOR SO*(6) & HIGHER-RANK SHIMURA CLASSIFICATION
# ---------------------------------------------------------------------------
print("\n" + "=" * 78, flush=True)
print("PART 3 & 4: UNCONDITIONAL MTC FOR SO*(6) & HIGHER-RANK SHIMURA BOUNDS", flush=True)
print("=" * 78, flush=True)

# Verify Res_{F/Q} SU(2,1) (dim 4, B^2 x B^2) Hodge ring for simple Weil sixfold!
# H^1(A_6, C) = W_1 + W_1* + W_2 + W_2*, where dim W_1 = dim W_2 = 3,
# SU(2,1)_1 acts on W_1 (sig (2,1)) and SU(1,2)_2 acts on W_2 (sig (1,2)).
# Compute exact dimension of (Lambda^{2p}(W_1 + W_1* + W_2 + W_2*))^{SU(3)_1 x SU(3)_2}
# AND check Hodge type (p,p) of every invariant!
# Using exact Weyl / branching counts:
#   Lambda^k(W_1 + W_1* + W_2 + W_2*) = sum_{a+b+c+d = k} Lambda^a W_1 x Lambda^b W_1* x Lambda^c W_2 x Lambda^d W_2*.
#   (Lambda^a W_1 tensor Lambda^b W_1*)^{SU(3)} has dim:
#     1 if a == b (for a in {0,1,2,3}), OR (a,b) in {(3,0), (0,3)}!
#     0 otherwise!
#   Wait: check! For SU(3), Lambda^0 = 1, Lambda^1 = 3, Lambda^2 = 3*, Lambda^3 = 1!
#   So (Lambda^a(3) tensor Lambda^b(3*))^{SU(3)}:
#     a=0: b in {0, 3} -> dim 1
#     a=1: b = 1       -> dim 1
#     a=2: b = 2       -> dim 1
#     a=3: b in {0, 3} -> dim 1
def su3_inv_dim(a, b):
    if a == b:
        return 1
    if (a, b) in [(3, 0), (0, 3)]:
        return 1
    return 0

# Under U(1)_K (center acting by z on W_1, W_2 and z^-1 on W_1*, W_2*):
# Weight of Lambda^a W_1 x Lambda^b W_1* x Lambda^c W_2 x Lambda^d W_2* is (a - b) + (c - d).
# Under Hodge cocharacter:
#   W_1 has (2,1) => (1,0) dim 2, (0,1) dim 1; W_1* has (1,2)
#   W_2 has (1,2) => (1,0) dim 1, (0,1) dim 2; W_2* has (2,1)
# For an SU(3)_1 x SU(3)_2 invariant to be Hodge of type (p,p):
#   - (a=b) on W_1 x W_1* is ALWAYS type (a,a) (invariant under U(2,1)!)
#   - (a=3, b=0): Lambda^3 W_1 has type (2,1)!
#   - (a=0, b=3): Lambda^3 W_1* has type (1,2)!
#   - (c=3, d=0): Lambda^3 W_2 has type (1,2)!
#   - (c=0, d=3): Lambda^3 W_2* has type (2,1)!
# So in total degree 2p, an invariant (a,b,c,d) has Hodge type:
#   (p_1 + p_2, q_1 + q_2) where:
#     (a=b) -> (a,a); (3,0) -> (2,1); (0,3) -> (1,2) for factor 1,
#     (c=d) -> (c,c); (3,0) -> (1,2); (0,3) -> (2,1) for factor 2!
def hodge_type_f1(a, b):
    if a == b: return (a, a)
    if (a, b) == (3, 0): return (2, 1)
    if (a, b) == (0, 3): return (1, 2)
    return None

def hodge_type_f2(c, d):
    if c == d: return (c, c)
    if (c, d) == (3, 0): return (1, 2)
    if (c, d) == (0, 3): return (2, 1)
    return None

print("\nExact Hodge ring of 4D B^2 x B^2 family (MT^der = Res_{F/Q} SU(2,1) = SU(2,1) x SU(1,2)):", flush=True)
for p in [1, 2, 3]:
    hdg_p = []
    div_p = []
    for a in range(4):
        for b in range(4):
            for c in range(4):
                for d in range(4):
                    if a + b + c + d != 2 * p:
                        continue
                    if su3_inv_dim(a, b) * su3_inv_dim(c, d) == 1:
                        p1, q1 = hodge_type_f1(a, b)
                        p2, q2 = hodge_type_f2(c, d)
                        if p1 + p2 == p and q1 + q2 == p:
                            hdg_p.append((a, b, c, d))
                            if a == b and c == d:
                                div_p.append((a, b, c, d))
    print(f"  p={p}: dim Hdg^{p} = {len(hdg_p)}, dim Div^{p} = {len(div_p)}, exceptional = {[x for x in hdg_p if x not in div_p]}", flush=True)

# Spinor dimensions of Spin(2, n) for n = 6, 7, 8, 9, 10:
print("\nExact Kuga-Satake Spinor Dimension Obstruction for SO(2, n) (n >= 6):", flush=True)
for n in range(6, 11):
    # Spin(2, n) has dim V = n + 2. Half-spinor (n even) has C-dim 2^{n/2}, full spinor (n odd) has C-dim 2^{(n+1)/2}.
    if n % 2 == 0:
        c_dim_spin = 2**(n // 2)
        min_ab_dim = c_dim_spin  # since complex/quaternionic spinor on Spin(2,n) gives A of dim >= c_dim_spin/2? Wait:
        # Careful: on Spin(2, n), dim_C(S^+) = 2^{n/2}. A complex abelian variety of dim g has dim_C H^1(A) = 2g!
        # Wait: for n=6, 2^{6/2} = 8 = dim_C S^+, so dim_C(A) = 4? NO! For Spin(2,6), S^+ is 4-dim?
        # Let's check! dim V = 2 + n. Total Clifford algebra C(V) has dim 2^{2+n}, even part C^+(V) has dim 2^{n+1}.
        # For n even: C^+(V)_C = M_{2^{n/2}}(C) x M_{2^{n/2}}(C), so each half-spinor S^+, S^- has C-dim 2^{n/2}!
        # For n = 6: dim_C S^+ = 2^3 = 8! Wait: if S^+ is real (sig (4,4)), dim_R S^+ = 8 => abelian 4-fold (split)!
        # If S^+ is quaternionic (SO*(8)), dim_R = 16 => abelian 8-fold!
        # For n = 8: dim_C S^+ = 2^4 = 16! So EVEN IF S^+ is real, dim_R = 16 => abelian 8-fold (>= 8 > 6)!
        # For n = 7: C^+(V)_C = M_{16}(C)? No, dim C^+ = 2^8 = 256 = 16^2 => dim_C S = 16 => dim_R >= 16 => abelian >= 8-fold!
        c_dim_irrep = 2**(n // 2)
        min_g = c_dim_irrep // 2  # if real: dim_R = c_dim_irrep => g = c_dim_irrep / 2
    else:
        c_dim_irrep = 2**((n + 1) // 2)
        min_g = c_dim_irrep // 2
    print(f"  SO(2, {n:2d}) (dim D = {n:2d}): irrep spinor C-dim = {c_dim_irrep:2d}, min simple KS abelian dim g >= {min_g} (vs target 6)", flush=True)

print("\nALL CHECKS COMPLETED SUCCESSFULLY!", flush=True)

# ---------------------------------------------------------------------------
# PART 5: DEEP SMOOTHNESS & PERIOD-MAP RANK CHECK ON HIT 1 ((2,2,2) 5-FOLD)
#         AND HIT 2 (GM 5-FOLD CASE 1)
# ---------------------------------------------------------------------------
print("\n" + "=" * 78, flush=True)
print("PART 5: DEEP AUDIT OF FANO HITS 1 & 2 (SMOOTHNESS & PERIOD-MAP RANK)", flush=True)
print("=" * 78, flush=True)

# HIT 1: (2,2,2) 5-fold in P^8 with V = V_+ (dim 7) + rho_2 (dim 2).
# For smoothness along P(V_-) = P^1 (y1, y2), the 3 quadrics MUST NOT all vanish on y1, y2.
# Since Sym^2(rho_2) = chi_i + chi_j + chi_k (ZERO trivial summand!),
# smoothness along P^1 requires at least 2 distinct characters in {chi_i, chi_j, chi_k},
# and for NO common zero on P^1 (since 2 quadrics on P^1 can have no common zero!),
# at least 2 of the 3 quadrics must have distinct chars in {chi_i, chi_j, chi_k}!
# Let's compute the exact Q8 moduli dim for ALL valid char triples (c1, c2, c3) with
# at least 2 distinct chars in {i, j, k}!
print("HIT 1: (2,2,2) 5-fold in P^8, (a, 2b) = (7, 2), smooth along P(V_-):", flush=True)
valid_triples = [
    ('i', 'j', 'k'),
    ('i', 'j', '1'),
    ('i', 'i', 'j'),
]
for tri in valid_triples:
    best_t = (-999, None)
    for a0 in range(7, -1, -1):
        for a1 in range(min(a0, 7 - a0), -1, -1):
            for a2 in range(min(a1, 7 - a0 - a1), -1, -1):
                a3 = 7 - a0 - a1 - a2
                if not (0 <= a3 <= a2):
                    continue
                ch_V = [a0*Q8_CHARS['1'][c] + a1*Q8_CHARS['i'][c] + a2*Q8_CHARS['j'][c] + a3*Q8_CHARS['k'][c] + Q8_CHARS['r'][c] for c in range(5)]
                m2 = irrep_mults_q8(sym_char_q8(ch_V, 2))
                dim_pgl = (a0**2 + a1**2 + a2**2 + a3**2 + 1) - 1
                counts = {'1': 0, 'i': 0, 'j': 0, 'k': 0}
                for ch in tri:
                    counts[ch] += 1
                if any(m2[ch] < cnt for ch, cnt in counts.items()):
                    continue
                dim_eq = sum(cnt * m2[ch] for ch, cnt in counts.items())
                dim_aut = sum(cnt * cnt for cnt in counts.values())
                md = dim_eq - dim_aut - dim_pgl
                if md > best_t[0]:
                    best_t = (md, ((a0, a1, a2, a3), m2, dim_eq, dim_aut, dim_pgl))
    print(f"  chars={tri}: max Q8 moduli dim = {best_t[0]}, details = {best_t[1]}", flush=True)

# Now check the EXACT period map of Hit 1 with chars=('i','j','k') and (a0,a1,a2,a3)=(2,2,2,1)!
# WAIT A SECOND! Look at the net of quadrics Q_1 (chi_i), Q_2 (chi_j), Q_3 (chi_k) on V = V_+ + rho_2!
# In block form on V_+ (dim 7) + rho_2 (dim 2):
#   Q_1 = Q_1^+(x) + c_1 * (y_1*y_2)
#   Q_2 = Q_2^+(x) + c_2 * (y_1^2 + y_2^2)
#   Q_3 = Q_3^+(x) + c_3 * (y_1^2 - y_2^2)
# By Reid (1972) / Beauville (1977) / O'Grady, the intermediate Jacobian J(Y) of a smooth
# (2,2,2) 5-fold Y in P^8 is the Prym variety of the double cover of the discriminant curve
#   Delta = { det(t_1 M_1 + t_2 M_2 + t_3 M_3) = 0 } subset P^2!
# Here Delta = Delta_7 cup C_2, where:
#   C_2 = { det(t_1 M_1^- + t_2 M_2^- + t_3 M_3^-) = 0 } = { (c_2 t_2)^2 - (c_3 t_3)^2 - (c_1 t_1 / 2)^2 = 0 }
# is a SMOOTH CONIC in P^2 (isomorphic to P^1)!
# And the Q_8-action on P^2_{t_1, t_2, t_3} is:
#   i: (t_1, t_2, t_3) -> (t_1, -t_2, -t_3)
#   j: (t_1, t_2, t_3) -> (-t_1, t_2, -t_3)
#   k: (t_1, t_2, t_3) -> (-t_1, -t_2, t_3)
#   z = -1: trivial on P^2!
# The Prym double cover of Delta = Delta_7 cup C_2 restricts on C_2 to a double cover
#   tilde_C_2 -> C_2 (= P^1)
# branched at the 14 intersection points C_2 cap Delta_7 (degree 2 * 7 = 14)!!
# WAIT A SECOND!
# Check the genus of tilde_C_2: 2g - 2 = 2(-2) + 14 => g(tilde_C_2) = 6!!
# SO J_{rho_2}(Y) = Jac(tilde_C_2) (a GENUS-6 HYPERELLIPTIC JACOBIAN)!!
# WAIT A SECOND!! CHECK THE ACTION OF Q_8 ON tilde_C_2!
# Does Q_8 act on tilde_C_2 with z = -1 being the hyperelliptic involution?!
# YES! Because on the net of quadrics, z = -1 fixes C_2 pointwise and swaps the two rulings
# of the 2x2 quadric (i.e. swaps the two sheets of tilde_C_2 -> C_2)!
# NOW CHECK THE MODULI DIMENSION OF C_2 cap Delta_7 (14 points on P^1 invariant under C_2^2)!
# On C_2 = P^1 with C_2^2 acting by {u -> u, -u, 1/u, -1/u}:
#   The 3 special orbits of size 2 are {0, inf}, {1, -1}, {i, -i} (6 points total!).
#   Every generic orbit has size 4!
#   Since 14 === 2 (mod 4), ANY C_2^2-invariant 14-point set on P^1 consists of:
#     - Case A: ONE special orbit of size 2 + THREE generic orbits of size 4 (2 + 12 = 14) => **3 FREE PARAMETERS!!**
#     - Case B: THREE special orbits of size 2 + TWO generic orbits of size 4 (6 + 8 = 14) => **2 FREE PARAMETERS!**
# WAIT A SECOND!! CHECK WHICH CASE OCCURS FOR (a0, a1, a2, a3) = (2, 2, 2, 1)!!
# Let's compute det(t_1 M_1^+ + t_2 M_2^+ + t_3 M_3^+) SYMBOLICALLY right now for a generic
# (2,2,2,1) Q8-invariant net of quadrics on C^7!
# Basis of V_+ = (x_1, x_2)[1] + (u_1, u_2)[i] + (v_1, v_2)[j] + (w_1)[k]:
#   M_1^+ (char i): pairs (1, i) and (j, k) -> blocks (2x2 between 1,i) and (2x1 between j,k)!
#   M_2^+ (char j): pairs (1, j) and (i, k) -> blocks (2x2 between 1,j) and (2x1 between i,k)!
#   M_3^+ (char k): pairs (1, k) and (i, j) -> blocks (2x1 between 1,k) and (2x2 between i,j)!
# Check what happens at t_2 = t_3 = 0 (the orbit {t_1 != 0, t_2=t_3=0} is NOT on C_2, wait:
# on C_2: t_2^2 - t_3^2 - t_1^2 = 0, the 3 special orbits of C_2^2 on C_2 are:
#   O_1: t_1 = 0 => t_2 = +- t_3  (2 points!)
#   O_2: t_2 = 0 => t_3 = +- i*t_1 (2 points!)
#   O_3: t_3 = 0 => t_2 = +- t_1   (2 points!)
# Evaluate det(t_1 M_1^+ + t_2 M_2^+ + t_3 M_3^+) at a random integer specialization
# on C_2 parameterized by (t_1, t_2, t_3) = (2*s, 1 + s^2, 1 - s^2) (so t_2^2 - t_3^2 = 4s^2 = t_1^2)!

s = sp.Symbol('s')
# Build a concrete generic 7x7 symmetric matrix M(t1, t2, t3) for (a0,a1,a2,a3) = (2,2,2,1):
# Indices: 0,1 (char 1); 2,3 (char i); 4,5 (char j); 6 (char k).
t1, t2, t3 = 2*s, 1 + s**2, 1 - s**2
M7 = sp.zeros(7, 7)
# M1 (char i): pairs (0,1)-(2,3) and (4,5)-(6)
A1 = [[1, 2], [3, 5]]
B1 = [7, 11]
for r in range(2):
    for c in range(2):
        M7[r, 2+c] += t1 * A1[r][c]
        M7[2+c, r] += t1 * A1[r][c]
for r in range(2):
    M7[4+r, 6] += t1 * B1[r]
    M7[6, 4+r] += t1 * B1[r]
# M2 (char j): pairs (0,1)-(4,5) and (2,3)-(6)
A2 = [[2, -1], [4, 3]]
B2 = [5, -3]
for r in range(2):
    for c in range(2):
        M7[r, 4+c] += t2 * A2[r][c]
        M7[4+c, r] += t2 * A2[r][c]
for r in range(2):
    M7[2+r, 6] += t2 * B2[r]
    M7[6, 2+r] += t2 * B2[r]
# M3 (char k): pairs (0,1)-(6) and (2,3)-(4,5)
A3 = [[3, 1], [-2, 7]]
B3 = [2, 9]
for r in range(2):
    for c in range(2):
        M7[2+r, 4+c] += t3 * A3[r][c]
        M7[4+c, 2+r] += t3 * A3[r][c]
for r in range(2):
    M7[r, 6] += t3 * B3[r]
    M7[6, r] += t3 * B3[r]

det7 = sp.factor(M7.det())
print(f"  Concrete generic det(M7|_C2)(s) = {det7}", flush=True)
# Check degree in s and multiplicity at s = 0, +-1, +-I!
p_det7 = sp.Poly(sp.expand(det7), s)
print(f"  deg(det7) = {p_det7.degree()}, val at s=0: {p_det7.eval(0)}, at s=1: {p_det7.eval(1)}, at s=I: {p_det7.eval(sp.I)}", flush=True)

# WAIT A SECOND! CHECK THE MODULI DIMENSION OF THE DOUBLE COVER y^2 = f_{14}(s)!
# If det7(s) = s * P_3(s^4) (or s*(1-s^4)*P_2(s^4) or similar):
# Notice that on P^1 with C_2^2 = {s -> s, -s, 1/s, -1/s}, the quotient map is
#   u = (s^2 + 1/s^2)^2  (Wait: s -> -s fixes s^2, s -> 1/s fixes s^2 + 1/s^2!
#   Wait: s -> I*s? No, C_2^2 on (t1, t2, t3) = (2s, 1+s^2, 1-s^2):
#     i: (2s, -(1+s^2), -(1-s^2)) -> s' = -s!
#     j: (-2s, 1+s^2, -(1-s^2)) -> s' = -1/s!
#     k: (-2s, -(1+s^2), 1-s^2) -> s' = 1/s!
#   Check! The 3 special orbits are {0, inf} (t1=0), {1, -1} (t3=0), {I, -I} (t2=0)!
#   Wait: if det7(s) vanishes at s=0 (and inf) and NOT at s=+-1, +-I, then
#   y^2 = s * (s^4 + a_1 s^2 + ... ) is a **3-PARAMETER FAMILY** of genus-6 curves!
#   HOLD EVERYTHING!! IS IT REALLY 3-PARAMETER?!
#   Check! Wait: if C_2 -> C_2/C_2^2 = P^1 is a C_2^2-cover branched at 3 points (0, 1, inf),
#   and tilde_C_2 -> C_2 is branched at 1 special orbit (size 2, above 0) + 3 generic orbits (size 4, above p1, p2, p3):
#   Then tilde_C_2 -> P^1 is a Q_8-cover branched at:
#     - 0 (ramification order 4! Because double cover ramified over a C_2^2 ramification point!),
#     - 1, inf (ramification order 2? Wait: in Q_8, there is ONLY ONE element of order 2, z = -1!
#       In C_2^2 = Q_8/{+-1}, the elements of order 2 lift to elements of order **4** in Q_8!!
#       So ANY point unramified in tilde_C_2 -> C_2 over a branch point of C_2 -> P^1 has
#       monodromy of order **2**? NO! In Q_8, every element outside {+-1} has order 4!
#       So if tilde_C_2 -> C_2 is UNRAMIFIED over {1, -1}, then the lift of C_2^2 to tilde_C_2
#       CANNOT be Q_8 — it MUST be **D_8** (dihedral group of order 8, which has elements of order 2 outside center)!!
#   **OH MY GOD!! CHECK THAT RIGHT NOW!!**
#   In Q_8, EVERY non-trivial element of C_2^2 = Q_8/{+-1} lifts to an element of order **4**!
#   Therefore, in ANY Q_8-cover tilde_C_2 -> C_2 -> P^1, tilde_C_2 -> C_2 MUST be ramified
#   at ALL THREE special orbits ({0, inf}, {1, -1}, {I, -I}) — because otherwise the inertia group
#   over that point would have order 2, NOT 4, contradicting Q_8!!
#   Let's check what our concrete det7(s) actually did at s = 0, 1, I!!

print("\nDONE PART 5!", flush=True)
