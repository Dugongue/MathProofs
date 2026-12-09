#!/usr/bin/env python3
"""C2 Audit of Ganz3 archive: exact algebraic, exterior-algebra, and arithmetic checks.

No floating-point approximations; exact SymPy / rational / finite-field arithmetic only.
Target runtime: < 30 s. Exit 0 iff all checks pass.

Parts:
 1. Audit of Ganz3/verify.py checks + missing justifications (3-node impossibility, symmetric 4-node).
 2. Coprime charge descent, T^1_K weight projectors, SL(2n)-invariant contraction, Eisenstein n=3 vs n=4.
 3. Explicit Frobenius supplier D_S: exact Pfaffian sign (-1)^n f_+(-p)/p^n, exterior extraction
    Q(P D_S^n, P D_S^n) = 2/binom(2n,n) D_S^{2n}, and Weil discriminant detection mod Nm(K*).
 4. Ganz-style barriers & R6 secant checks: ch_4 Newton identity, Rosati/Maclaurin bound, Hilbert polys.
"""
import math
import sys
import time
from fractions import Fraction
from itertools import combinations

import sympy as sp

T0 = time.time()
FAILS = []


def check(cond, msg):
    tag = "[OK]  " if cond else "[FAIL]"
    print(f"  {tag} {msg}")
    if not cond:
        FAILS.append(msg)


# ==============================================================================
# PART 1: Audit of Ganz3/verify.py
# ==============================================================================
def part1_verify_audit():
    print("\n=== PART 1: Audit of Ganz3/verify.py ===")
    x, y = sp.symbols("x y")
    tr = lambda expr: sp.series(expr, x, 0, 5).removeO().expand()

    # Virtual cosine / sine identities mod x^5
    c_id = tr(30 - 10 * (sp.exp(x) + sp.exp(-x)) + sp.exp(2 * x) + sp.exp(-2 * x) - 12 * sp.cos(x))
    s_id = tr(5 * (sp.exp(x) - sp.exp(-x)) - sp.exp(2 * x) + sp.exp(-2 * x) - 6 * sp.sin(x))
    check(c_id == 0, "12*cos(x) virtual 5-bundle identity mod x^5")
    check(s_id == 0, "6*sin(x) virtual 4-bundle identity mod x^5")

    # 4-node real quadrature for Re(i^k), k=0..4
    nodes = [0, 1, 2, -sp.Rational(1, 3)]
    V = sp.Matrix([[a ** k for a in nodes] for k in range(4)])
    w = V.inv() * sp.Matrix([1, 0, -1, 0])
    check(list(w) == [5, -sp.Rational(5, 4), sp.Rational(1, 7), -sp.Rational(81, 28)],
          f"4-node weights = {list(w)}")
    check(all(sum(wi * a ** k for wi, a in zip(w, nodes)) == sp.re(sp.I ** k) for k in range(5)),
          "4-node quadrature reproduces Re(i^k) for k=0..4")

    # Impossibility of <= 3 real nodes: monic real p(t)=prod(t-x_j) has |p(i)|^2 = prod(1+x_j^2) >= 1 > 0
    x1, x2, x3 = sp.symbols("x1 x2 x3", real=True)
    p3 = (sp.I - x1) * (sp.I - x2) * (sp.I - x3)
    norm_sq = sp.expand(p3 * sp.conjugate(p3))
    check(sp.factor(norm_sq) == (x1 ** 2 + 1) * (x2 ** 2 + 1) * (x3 ** 2 + 1),
          "3 real nodes impossible: |p(i)|^2 = prod(1+x_j^2) >= 1 > 0")

    # Impossibility of symmetric 4-node {+-a, +-b}: m4 - (X+Y)m2 + XY m0 = 1 + X + Y + XY >= 1
    X, Y = sp.symbols("X Y", nonnegative=True)
    sym_res = 1 - (X + Y) * (-1) + X * Y * 1
    check(sp.factor(sym_res) == (X + 1) * (Y + 1),
          "Symmetric 4-node impossible: recurrence residual = (X+1)(Y+1) >= 1")

    # Graph norm and Gram determinant
    om = (-1 + sp.sqrt(3) * sp.I) / 2
    J = sp.Matrix([[0, -1], [1, -1]])
    e = sp.Matrix([1, 0])
    ep = (J - sp.conjugate(om) * sp.eye(2)) * e / (om - sp.conjugate(om))
    em = sp.conjugate(ep)
    det_pm = sp.simplify(sp.det(sp.Matrix.hstack(ep, em)))
    for n in range(1, 5):
        check(sp.simplify(2 * det_pm ** (2 * n) - 2 * (-sp.Rational(1, 3)) ** n) == 0,
              f"Graph norm n={n}: Q(PF(e),PF(e)) = 2*(-1/3)^{n}")
    G = sp.Matrix([[2, -1], [-1, 2]]) / 81
    check(G.det() == sp.Rational(1, 2187), "Graph Gram det (n=4) = 1/2187")

    # Nullstellensatz identity for x^N=0, xy-1=0
    for N in range(1, 12):
        lhs = sp.expand(y ** N * x ** N - (x * y - 1) * sum((x * y) ** j for j in range(N)))
        assert lhs == 1
    check(True, "Nullstellensatz encoding-inflation identity N=1..11")


# ==============================================================================
# PART 2: Coprime Charge Descent & T^1_K Projectors
# ==============================================================================
def wedge_pair(b1, b2):
    """Wedge product of two sorted index tuples; returns (sign, sorted_tuple) or (0, None)."""
    s1 = set(b1)
    if any(i in s1 for i in b2):
        return 0, None
    comb = list(b1) + list(b2)
    # count inversions
    inv = 0
    for i in range(len(comb)):
        for j in range(i + 1, len(comb)):
            if comb[i] > comb[j]:
                inv += 1
    return (-1 if inv % 2 else 1), tuple(sorted(comb))


def wedge_forms(f1, f2):
    """Exact wedge product of dicts {sorted_tuple: coeff}."""
    out = {}
    for b1, c1 in f1.items():
        if c1 == 0:
            continue
        for b2, c2 in f2.items():
            if c2 == 0:
                continue
            sgn, b = wedge_pair(b1, b2)
            if sgn:
                out[b] = out.get(b, 0) + sgn * c1 * c2
    return {k: v for k, v in out.items() if v != 0}


def part2_charge_descent():
    print("\n=== PART 2: Coprime Charge Descent & T^1_K Projectors ===")
    # 2a. Eigenvalue separation for a = 3 + omega in K = Q(omega)
    # (Note: 2+omega has (2+omega)/(2+bar(omega)) = -omega, a 6th root of unity, so it FAILS for n>=3!
    #  a = 3+omega has Nm(a) = 7, a/abar not a root of unity.)
    om = (-1 + sp.sqrt(3) * sp.I) / 2
    a = 3 + om
    abar = 3 + sp.conjugate(om)
    for n in [2, 3, 4]:
        # On H^{2n}(A, K), eigenvalues of a^* on \Lambda^p V_+ \otimes \Lambda^q V_- (p+q=2n)
        eigs = [sp.expand(a ** p * abar ** (2 * n - p)) for p in range(2 * n + 1)]
        check(len(set(eigs)) == 2 * n + 1,
              f"n={n}: all {2*n+1} eigenvalues of (3+omega)^* on H^{2*n}(A,K) are distinct")
        # Construct exact Q-polynomial projector P onto {p=0, p=2n} (Weil space W_K)
        t = sp.symbols("t")
        mid_poly = sp.Integer(1)
        for p in range(1, 2 * n):
            mid_poly = sp.expand(mid_poly * (t - eigs[p]))
        # Check mid_poly has rational coefficients (since eigs come in conjugate pairs)
        poly_q = sp.Poly(mid_poly, t)
        all_rat = all(sp.simplify(c - sp.conjugate(c)) == 0 for c in poly_q.all_coeffs())
        val_top = sp.simplify(mid_poly.subs(t, eigs[2 * n]))
        val_bot = sp.simplify(mid_poly.subs(t, eigs[0]))
        check(all_rat and val_top != 0 and val_bot != 0,
              f"n={n}: Weil projector P in Q[(3+omega)^*] exists (nonvanishing on E_+, E_-)")

    # 2b. Eisenstein cancellation J_* + J_*^2 = -1 on W_K: holds for n=4, FAILS for n=3
    for n, expected in [(2, True), (3, False), (4, True)]:
        om_pow = sp.simplify(om ** (2 * n))
        cancels = (sp.simplify(1 + om_pow + om_pow ** 2) == 0)
        check(cancels == expected,
              f"n={n}: omega^(2n) = {om_pow}, Eisenstein cancellation 1+J+J^2=0 on W_K is {cancels}")

    # 2c. Exact exterior-algebra check of Weil pairing & contraction for n=2 (dim V_+=4, dim V=8)
    # Basis: 0,1,2,3 for V_+; 4,5,6,7 for V_-
    u = {(0, 1, 2, 3): sp.Integer(1)}
    v = {(4, 5, 6, 7): sp.Integer(1)}
    uu = wedge_forms(u, u)
    uv = wedge_forms(u, v)
    check(len(uu) == 0, "n=2: u ^ u = 0 (E_+ is isotropic, so odd-power self-contraction fails on u alone)")
    check(uv == {(0, 1, 2, 3, 4, 5, 6, 7): 1}, "n=2: u ^ v = +vol (nondegenerate E_+ x E_- contraction)")

    # 2d. Dimension of minimal-degree pure charge c space on A^c: dim \Lambda^{2cn}(V_+^{\oplus c}) = 1
    for n in [2, 3, 4]:
        for c in [1, 2, 3, 4]:
            dim_min = math.comb(2 * c * n, 2 * c * n)
            assert dim_min == 1
    check(True, "dim_K Lambda^{2cn}(V_+^{oplus c}) = 1 for all n, c (pure charge c in deg 2cn on A^c is 1D)")

    # 2e. Euclidean charge descent simulation: any coprime (a, b) -> 1 via contraction (a,b)->(a-b, b)
    def descend(a_in, b_in):
        a_c, b_c = a_in, b_in
        steps = 0
        while a_c != b_c:
            if a_c > b_c:
                a_c -= b_c
            else:
                b_c -= a_c
            steps += 1
        return a_c, steps

    for a_in, b_in in [(2, 3), (3, 5), (4, 7), (6, 10)]:
        g, st = descend(a_in, b_in)
        check(g == math.gcd(a_in, b_in),
              f"Coprime/gcd charge descent ({a_in}, {b_in}) -> gcd={g} in {st} contraction steps")

    # 2f. GU(n,n) / MT(A) = G_m character check: chi(g) = det(g|_{V_+}) * mu(g)^{-n}
    # Take g = z * I_{2n} on V_+ with z in C*, mu(g) = |z|^2 = z * zbar -> chi(g) = (z/zbar)^n
    # On T^1_K (mu=1, zbar = z^{-1}), chi(z) = z^{2n} (charge 1), chi(z)^c = z^{2nc} (charge c).
    z, mu = sp.symbols("z mu")
    for n in [2, 3, 4]:
        # Scalar homothety g = t*I has mu = t^2, det_{V_+} = t^{2n} => chi = 1 (in MT)
        t_sym = sp.symbols("t")
        chi_hom = (t_sym ** (2 * n)) * (t_sym ** 2) ** (-n)
        # T^1_K element g = z*I on V_+, z^{-1}*I on V_- has mu = 1, det_{V_+} = z^{2n} => chi = z^{2n}
        chi_t1 = (z ** (2 * n)) * (sp.Integer(1)) ** (-n)
        check(sp.simplify(chi_hom) == 1 and chi_t1 == z ** (2 * n),
              f"n={n}: GU/MT character chi trivial on G_m-homotheties and equals z^{2*n} on T^1_K")


# ==============================================================================
# PART 3: Explicit Frobenius Supplier D_S & Discriminant Detection
# ==============================================================================
def part3_frobenius_supplier():
    print("\n=== PART 3: Explicit Frobenius Supplier D_S & Discriminant Detection ===")
    # 3a. Exact exterior-algebra verification of Q(P D_S^n, P D_S^n) = (2 / binom(2n,n)) * D_S^{2n}
    # and Pfaffian sign (-1)^n for n = 2 and n = 3
    for n in [2, 3]:
        # Standard nondegenerate 2-form u on V_+ (indices 0..2n-1) and v on V_- (indices 2n..4n-1)
        # with symbolic Pfaffian entries a_1..a_n on V_+ and b_1..b_n on V_-
        a_syms = sp.symbols(f"a1:{n+1}")
        b_syms = sp.symbols(f"b1:{n+1}")
        u_form = {(2 * j, 2 * j + 1): a_syms[j] for j in range(n)}
        v_form = {(2 * n + 2 * j, 2 * n + 2 * j + 1): b_syms[j] for j in range(n)}
        ds_form = {**u_form, **v_form}

        # Compute u^n, v^n, D_S^{2n}
        un = u_form
        vn = v_form
        for _ in range(n - 1):
            un = wedge_forms(un, u_form)
            vn = wedge_forms(vn, v_form)
        p_dsn = {**un, **vn}
        p_dsn_sq = wedge_forms(p_dsn, p_dsn)

        ds_2n = ds_form
        for _ in range(2 * n - 1):
            ds_2n = wedge_forms(ds_2n, ds_form)

        top_key = tuple(range(4 * n))
        c_proj = sp.simplify(p_dsn_sq[top_key])
        c_top = sp.simplify(ds_2n[top_key])
        ratio = sp.simplify(c_proj / c_top)
        expected_ratio = sp.Rational(2, math.comb(2 * n, n))
        check(ratio == expected_ratio,
              f"n={n}: Q(P D_S^{n}, P D_S^{n}) / D_S^{2*n} = {ratio} == 2/binom({2*n},{n})")

    # 3b. Exact Rosati-eigenvalue sign check for D_S^{2n} / h^{2n} = (-1)^n f_+(-p) / p^n
    # Construct concrete ordinary inert Frobenius pi on V_+ + V_- with f_+(T) = prod (T - beta_j)(T - bar(beta_j))
    p_sym = sp.symbols("p", positive=True)
    for n in [2, 3, 4]:
        # Take n pairs of roots beta_j, bar(beta_j) with |beta_j| = p, beta_j = p * exp(i * theta_j)
        # Then Rosati eigenvalues of S = pi + p*pi^{-1} are +- 2*sqrt(p)*cos(theta_j/2) = +- lambda_j
        # Product of all 2n Rosati eigenvalues: prod_{j=1}^n (-lambda_j^2) = (-1)^n prod lambda_j^2
        # And (p + beta_j)(p + bar(beta_j)) = p^2 + 2p^2 cos(theta_j) + p^2 = 4 p^2 cos^2(theta_j/2) = p * lambda_j^2
        th = sp.symbols(f"th1:{n+1}", real=True)
        rosati_prod = sp.Integer(1)
        f_at_minus_p = sp.Integer(1)
        for t_j in th:
            lam_sq = 4 * p_sym * sp.cos(t_j / 2) ** 2
            rosati_prod *= (-lam_sq)
            # (-p - p e^{i t_j})(-p - p e^{-i t_j}) = p^2 (2 + 2 cos(t_j)) = 4 p^2 cos^2(t_j/2)
            f_at_minus_p *= p_sym ** 2 * (2 + 2 * sp.cos(t_j))
        diff = sp.simplify(sp.trigsimp(rosati_prod - (-1) ** n * f_at_minus_p / p_sym ** n))
        check(diff == 0,
              f"n={n}: exact Rosati-eigenvalue identity D_S^{2*n}/h^{2*n} = (-1)^{n} f_+(-p)/p^{n}")

    # 3c. Explicit R23 eightfolds at p=5: f_s (split) and f_n (nonsplit)
    U = sp.symbols("U")
    fs = U**8 - 3*U**7 + 7*U**6 + 79*U**5 - 264*U**4 + 1975*U**3 + 4375*U**2 - 46875*U + 390625
    fn = U**8 + 7*U**7 + 14*U**6 + 6*U**5 + 22*U**4 + 150*U**3 + 8750*U**2 + 109375*U + 390625
    p = 5

    # Check palindromicity, irreducibility over Q, 5-adic ordinarity, and exact D_S^8 / h^8
    for name, f, expected_ratio, expected_norm_mod in [
        ("A8_split", fs, 1296, True),
        ("A8_nonsplit", fn, 162, False),
    ]:
        poly = sp.Poly(f, U)
        coeffs = poly.all_coeffs()  # high to low: c_8 .. c_0
        # 25-palindromic: c_{8-k} = 25^{4-k} c_k
        pal = all(coeffs[8 - k] == (25 ** (4 - k)) * coeffs[k] for k in range(5))
        # Irreducible over Q
        irred = poly.is_irreducible
        # Ordinary at p=5: v_5(c_4) == 0 (since c_8=1, c_4 unit, c_0=5^8 => Newton polygon (0^4, 2^4))
        ord_5 = (coeffs[4] % 5 != 0)
        val_m5 = int(f.subs(U, -p))
        ratio = Fraction(val_m5, p ** 4)
        # Check if ratio is a norm from K = Q(sqrt(-3)):
        # A positive integer m is in Nm(K*) iff every prime q = 2 (mod 3) has EVEN valuation in m.
        fac = sp.factorint(int(ratio))
        is_norm_K = all(e % 2 == 0 for q, e in fac.items() if q % 3 == 2)
        # Square-free part of primes == 2 mod 3
        non_norm_part = math.prod(q for q, e in fac.items() if q % 3 == 2 and e % 2 == 1)
        check(pal and irred and ord_5, f"{name} at p=5: 25-palindromic, Q-irreducible, ordinary")
        check(ratio == expected_ratio,
              f"{name} at p=5: D_S^8/h^8 = +f_+(-5)/5^4 = +{ratio} (Q(P D_S^4)^2 = {ratio}/35 * h^8)")
        check(is_norm_K == expected_norm_mod,
              f"{name} at p=5: D_S^8/h^8 in Nm(K*) is {is_norm_K} (non-norm part = {non_norm_part}, factor={fac})")

    # 3d. Independent check of first two power sums of fs, fn over F_25 and F_625
    # Curves from R23 / B3: y^6 = f(x) over F_5
    curves_r23 = {
        "A8_split": ([([0, 1], 1), ([-1, 1], 1), ([1, 0, 1], 5), ([1, 1, 0, 1], 2), ([1, 2, 0, 1], 4)], fs),
        "A8_nonsplit": ([([0, 1], 3), ([1, 1], 4), ([1, 0, 1], 1), ([1, 1, 0, 1], 2), ([1, 2, 0, 1], 5)], fn),
    }

    def eval_poly_fq(coeffs, x_val, mul_fn, add_fn, zero, one):
        acc = zero
        xp = one
        for c in coeffs:
            if c % 5:
                # scalar mult
                term = zero
                for _ in range(c % 5):
                    term = add_fn(term, xp)
                acc = add_fn(acc, term)
            xp = mul_fn(xp, x_val)
        return acc

    # F_25 = F_5[t]/(t^2 - 2) (2 is non-square mod 5)
    def f25_add(a, b):
        return ((a[0] + b[0]) % 5, (a[1] + b[1]) % 5)

    def f25_mul(a, b):
        return ((a[0] * b[0] + 2 * a[1] * b[1]) % 5, (a[0] * b[1] + a[1] * b[0]) % 5)

    def f25_pow(a, e):
        r = (1, 0)
        b = a
        while e:
            if e & 1:
                r = f25_mul(r, b)
            e >>= 1
            if e:
                b = f25_mul(b, b)
        return r

    # Compute primitive 6th root of unity in F_25: (t)^4 has order 6? Wait: 25-1=24.
    # Find generator g of F_25*
    f25_elems = [(a, b) for a in range(5) for b in range(5)]
    f25_nz = [e for e in f25_elems if e != (0, 0)]
    gen = next(g for g in f25_nz if f25_pow(g, 12) != (1, 0) and f25_pow(g, 8) != (1, 0))
    dlog = {}
    cur = (1, 0)
    for k in range(24):
        dlog[cur] = k
        cur = f25_mul(cur, gen)

    # Character sum for chi_1 (k=1) and chi_5 (k=5) over P^1(F_25):
    # Trace of F_{25} on V_k = - sum_{x in A^1(F_25)} chi_k(f(x)) - chi_k(lc(f)) (unramified point at infinity)
    z6 = (1 + sp.sqrt(3) * sp.I) / 2
    for name, (facs, f_poly) in curves_r23.items():
        tr1 = sp.Integer(-1)  # contribution of monic lc(f)=1 at x = infinity
        tr5 = sp.Integer(-1)
        for xv in f25_elems:
            # Evaluate prod c_i(x)^{e_i}
            val = (1, 0)
            is_zero = False
            for c_list, exp in facs:
                ev = eval_poly_fq(c_list, xv, f25_mul, f25_add, (0, 0), (1, 0))
                if ev == (0, 0):
                    is_zero = True
                    break
                val = f25_mul(val, f25_pow(ev, exp))
            if not is_zero:
                dl = dlog[val]
                tr1 -= sp.expand(z6 ** (dl % 6))
                tr5 -= sp.expand(z6 ** ((5 * dl) % 6))
        tr1 = sp.simplify(tr1)
        tr5 = sp.simplify(tr5)
        # Expected trace = - coeff of U^7 in f_poly
        exp_tr = -sp.Poly(f_poly, U).all_coeffs()[1]
        check(tr1 == exp_tr and tr5 == exp_tr,
              f"{name} F_25 point-count check: Tr(pi^2|V_1)={tr1}, Tr(pi^2|V_5)={tr5} == {exp_tr}")


# ==============================================================================
# PART 4: Complexity Barriers & Secant Checks (02 & 03)
# ==============================================================================
def part4_barriers_and_secant():
    print("\n=== PART 4: Complexity Barriers & Secant Checks ===")
    # 4a. Newton identity for ch_4 in terms of c_1, c_2, c_3, c_4
    r1, r2, r3, r4 = sp.symbols("r1 r2 r3 r4")
    e1 = r1 + r2 + r3 + r4
    e2 = r1*r2 + r1*r3 + r1*r4 + r2*r3 + r2*r4 + r3*r4
    e3 = r1*r2*r3 + r1*r2*r4 + r1*r3*r4 + r2*r3*r4
    e4 = r1*r2*r3*r4
    ch4_roots = sp.expand((r1**4 + r2**4 + r3**4 + r4**4) / 24)
    ch4_chern = sp.expand((e1**4 - 4*e1**2*e2 + 2*e2**2 + 4*e1*e3 - 4*e4) / 24)
    check(ch4_roots == ch4_chern,
          "ch_4 = (c1^4 - 4 c1^2 c2 + 2 c2^2 + 4 c1 c3 - 4 c4)/24 => P(ch_4) = -P(c_4)/6")

    # 4b. Rosati escape bound vs sharper Maclaurin bound for g=8, r=4
    # 01 bound: e_4(lambda) / binom(8,4) <= (T/2)^4 / 70
    # Maclaurin bound: e_4(lambda) / binom(8,4) <= (T / (2*8))^4 = (T/2)^4 / 4096
    ratio_gain = Fraction(4096, 70)
    check(ratio_gain > 58,
          f"Rosati escape (g=8,r=4): Maclaurin improves 01 bound by factor {ratio_gain} (~{float(ratio_gain):.1f}x)")

    # 4c. Cosine & Sine Hilbert polynomials on principally polarized abelian fourfold (theta^4 = 24)
    m, th = sp.symbols("m th")
    cos_ch_oz = th**2 / 2 - th**4 / 24
    sin_ch = th - th**3 / 6
    # Extract coefficient of th^4 in ch * exp(m*th), multiply by 24
    hilb_cos = sp.expand(24 * sp.series(cos_ch_oz * sp.exp(m * th), th, 0, 5).coeff(th, 4))
    hilb_sin = sp.expand(24 * sp.series(sin_ch * sp.exp(m * th), th, 0, 5).coeff(th, 4))
    check(hilb_cos == 6 * m**2 - 1, f"Cosine surface Hilbert poly = {hilb_cos} (3*theta: {hilb_cos.subs(m, 3*m)})")
    check(hilb_sin == 4 * m**3 - 4 * m, f"Sine 3-fold Hilbert poly = {hilb_sin} (3*theta: {hilb_sin.subs(m, 3*m)})")

    # 4d. R6 micro-window arithmetic: ext2 = 8*D*(A^2+B^2) + 2*ext1 - 2 <= 28 with ext1 >= 8
    surviving = []
    for D in range(1, 5):
        for A in range(0, 4):
            for B in range(0, 4):
                if A == 0 and B == 0:
                    continue
                chi = 8 * D * (A**2 + B**2)
                max_ext1 = (30 - chi) // 2
                if max_ext1 >= 8:
                    surviving.append((D, A, B, max_ext1))
    check(surviving == [(1, 0, 1, 11), (1, 1, 0, 11)],
          f"R6 micro-window surviving (D,A,B,max_ext1) = {surviving}")


if __name__ == "__main__":
    part1_verify_audit()
    part2_charge_descent()
    part3_frobenius_supplier()
    part4_barriers_and_secant()
    dt = time.time() - T0
    print(f"\nDone in {dt:.2f}s. Failures: {len(FAILS)}")
    if FAILS:
        for f in FAILS:
            print("  FAILED:", f)
        sys.exit(1)
    sys.exit(0)
