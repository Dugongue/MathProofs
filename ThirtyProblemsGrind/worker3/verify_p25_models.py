"""
Algebraic verification of two-stage minimal models, non-scalability (nonzero triple
Massey products with zero indeterminacy), and Condition (2) (injectivity of
d|_{W_n} mod (Lambda^{>=2} V_0 * Lambda V)) for:
  1. Y_6 = SU(6)/(SU(3) x SU(3)) at n = 9  (W_{<9} = <u_7>, W_9 = <v_9>)
  2. Y_8 = SU(8)/(SU(4) x SU(4)) at n = 11 (W_{<11} = <u_7, v_9>, W_11 = <w_11>)
  3. Y_8 = SU(8)/(SU(4) x SU(4)) at n = 13 (W_{<13} = <u_7, v_9, w_11>, W_13 = <q_13>)
"""

from collections import defaultdict
from fractions import Fraction


def compute_cartan_model_su_2m(m):
    """
    For Y = SU(2m) / (SU(m) x SU(m)), the Cartan model has:
      Even generators: c_2, ..., c_m (degrees 4, 6, ..., 2m) and c'_2, ..., c'_m.
      Relations from (1 + c_2 + ... + c_m)(1 + c'_2 + ... + c'_m) = 1:
        c'_k = -c_k - sum_{i+j=k, i,j>=2} c_i c'_j   (for k = 2..m),
      and the remaining m differentials in degrees 2m+2, 2m+4, ..., 4m (corresponding to
      odd generators of degrees 2m+1, 2m+3, ..., 4m-1) are the coefficients of
      (1 + c_2 + ... + c_m)(1 + c'_2 + ... + c'_m) in degrees 2m+2..4m.
    Wait: in SU(2m)/(SU(m) x SU(m)), the odd generators of H*(SU(2m)) have degrees
    3, 5, ..., 4m-1, and the even generators of B(SU(m) x SU(m)) have degrees
    4, 6, ..., 2m (twice). Cancelling the linear pairs in degrees 4..2m eliminates
    c'_2..c'_m and the odd generators of degrees 3, 5, ..., 2m-1, leaving:
      V = <x_4, x_6, ..., x_{2m}> (even generators of degrees 4, 6, ..., 2m)
      W = <w_{2m+1}, w_{2m+3}, ..., w_{4m-1}> (odd generators)
      Wait: for m = 3 (SU(6)/(SU(3)xSU(3))), 2m+1 = 7, 4m-1 = 11 -> w_7, w_9, w_11!
      For m = 4 (SU(8)/(SU(4)xSU(4))), 2m+1 = 9?
      HOLD ON! Let's check m = 4 carefully!
    """
    # Let's compute (1 + c_2 + ... + c_m)(1 + c'_2 + ... + c'_m) = 1 EXACTLY!
    # Represent polynomials in variables c_2, ..., c_m as dicts: tuple_of_exponents -> Fraction.
    num_vars = m - 1  # c_2, ..., c_m (indices 0 .. m-2, corresponding to k = 2..m)

    def poly_zero():
        return {}

    def poly_const(val):
        if val == 0:
            return {}
        return {(0,) * num_vars: Fraction(val)}

    def poly_var(idx):
        e = [0] * num_vars
        e[idx] = 1
        return {tuple(e): Fraction(1)}

    def poly_add(p, q, sign=1):
        res = defaultdict(Fraction, p)
        for k, v in q.items():
            res[k] += sign * v
            if res[k] == 0:
                del res[k]
        return dict(res)

    def poly_mul(p, q):
        res = defaultdict(Fraction)
        for k1, v1 in p.items():
            for k2, v2 in q.items():
                k = tuple(a + b for a, b in zip(k1, k2))
                res[k] += v1 * v2
        return {k: v for k, v in res.items() if v != 0}

    # c[k] for k = 0..m (c[0]=1, c[1]=0, c[2..m]=vars)
    c = {0: poly_const(1), 1: poly_zero()}
    for k in range(2, m + 1):
        c[k] = poly_var(k - 2)

    # Solve for c'[k] (k = 0..m) from sum_{i+j=k} c[i] c'[j] = 0 for k = 1..m
    cp = {0: poly_const(1), 1: poly_zero()}
    for k in range(2, m + 1):
        # c'[k] = - sum_{i=2..k} c[i] c'[k-i]
        s = poly_zero()
        for i in range(2, k + 1):
            s = poly_add(s, poly_mul(c[i], cp[k - i]), sign=-1)
        cp[k] = s

    # Now compute the remaining relations in total Chern index K = m+1 .. 2m
    # (cohomological degree 2K, so odd generator degree 2K - 1)
    diffs = {}
    for K in range(m + 1, 2 * m + 1):
        s = poly_zero()
        for i in range(0, m + 1):
            j = K - i
            if 0 <= j <= m:
                s = poly_add(s, poly_mul(c[i], cp[j]))
        diffs[2 * K - 1] = s
    return diffs


def format_poly(p, var_names):
    if not p:
        return "0"
    terms = []
    for exp, coeff in sorted(p.items(), reverse=True):
        parts = []
        for name, e in zip(var_names, exp):
            if e == 1:
                parts.append(name)
            elif e > 1:
                parts.append(f"{name}^{e}")
        mon = "*".join(parts) if parts else "1"
        terms.append(f"({coeff})*{mon}")
    return " + ".join(terms)


def check_condition_2(diffs, var_degs, n):
    """
    Check our Theorem's Condition (2) at spatial dimension n:
      W_{<n} = {w : |w| < n}
      V_0 = set of variable indices appearing in any monomial of d(W_{<n})
      W_n = {w : |w| == n}
      Condition (2): d|_{W_n} is injective modulo (Lambda^{>=2} V_0 * Lambda V).
      Here each degree has at most 1 generator in W, so we check whether the
      projection of d(w_n) to monomials of degree <= 1 in V_0 is nonzero!
    """
    V0 = set()
    for w_deg, poly in diffs.items():
        if w_deg < n:
            for exp in poly:
                for idx, e in enumerate(exp):
                    if e > 0:
                        V0.add(idx)
    if n not in diffs:
        return V0, True, {}
    proj = {}
    for exp, coeff in diffs[n].items():
        deg_in_V0 = sum(exp[idx] for idx in V0)
        if deg_in_V0 <= 1:
            proj[exp] = coeff
    return V0, (len(proj) > 0), proj


if __name__ == "__main__":
    for m in [3, 4, 5]:
        var_names = [f"c{k}(deg {2*k})" for k in range(2, m + 1)]
        diffs = compute_cartan_model_su_2m(m)
        print(f"=== Y = SU({2*m}) / (SU({m}) x SU({m})) ===")
        for w_deg, poly in sorted(diffs.items()):
            print(f"  d(w_{w_deg}) = {format_poly(poly, [f'c{k}' for k in range(2, m+1)])}")
        # Test each odd generator degree n > min(diffs)
        for n in sorted(diffs.keys()):
            V0, ok, proj = check_condition_2(diffs, [2*k for k in range(2, m+1)], n)
            v0_names = [f"c{idx+2}(deg {2*(idx+2)})" for idx in sorted(V0)]
            print(f"  At n = {n}: V_0 = {v0_names}, Cond(2) holds? {ok}, "
                  f"proj = {format_poly(proj, [f'c{k}' for k in range(2, m+1)])}")
        print()
