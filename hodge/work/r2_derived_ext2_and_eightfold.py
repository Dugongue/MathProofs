"""
Round 2 (Slot 2): Beyond Centered Divisors — Derived / Fourier-Mukai /
Higher-Codimension Sheaves on Split Weil Eightfolds & Non-Split Sixfolds.

Exact symbolic computations in SymPy:
1. Semiregularity & Hochschild dimension budgets on abelian g-folds (g = 2, 3, 4, 6, 8).
2. Universal Generic-Weil Euler characteristic chi(E, E) for arbitrary objects E in D^b(A_{2n})
   and rank-r locally free bundles (normalized Chern character kappa(E) = ch(E) exp(-c1/r)).
3. Exact GRR, centered twist, and chi(E, E) for codimension-2 sheaves E = i_* V on
   S^2 subset A_4, Z^4 subset A_6, and Z^6 subset A_8 (complete intersections & general).
4. Exact Hochschild obstruction ranks o: HT^2(A_{2n}) -> sum H^{k,k+2}(A_{2n})
   on Weil 2n-folds for n = 2 (A_4), n = 3 (A_6), n = 4 (A_8).
5. Gaussian eightfold (n = 4, a = 2 + i) 5-term Weil certificate verification,
   contamination analysis for chi(E, (a^m)^* E), and exact 6-term Derived Weil Certificate
   Q_der(E) = sum_{m=0}^5 c_tilde_m chi(E, (a^m)^* E) = q(ch_4(E)).
"""

import sympy as sp
from sympy import Rational, Matrix, symbols, binomial, factorial, expand, simplify, I, re, im, sinh, exp


def section_1_budgets_and_generic_weil_chi():
    print("=" * 78)
    print("SECTION 1: DIMENSION BUDGETS & UNIVERSAL GENERIC-WEIL CHI(E, E)")
    print("=" * 78)

    print("\n1.1 Hochschild HT^2(A_g) vs Semiregularity Codomain sum_{p=0}^{g-2} H^{p,p+2}(A_g):")
    print(f"{'g':>3} | {'dim HT^2 = C(2g,2)':>20} | {'dim codom(sigma) = C(2g,g-2)':>30} | {'ratio codom/HT^2':>18}")
    print("-" * 80)
    for g in [2, 3, 4, 5, 6, 8]:
        ht2 = int(binomial(g, 2) + g**2 + binomial(g, 2))
        assert ht2 == int(binomial(2 * g, 2))
        codom = sum(int(binomial(g, p) * binomial(g, p + 2)) for p in range(g - 1))
        assert codom == int(binomial(2 * g, g - 2))
        print(f"{g:>3} | {ht2:>20} | {codom:>30} | {float(codom)/ht2:>18.4f}")

    print("\n1.2 Universal Generic-Weil chi(E, E) = D * sum (-1)^k C(2n, k) a_k a_{2n-k} + q(w):")
    D, qw = symbols("D q_w")
    for n in [2, 3, 4]:
        g = 2 * n
        a = symbols(f"a0:{g+1}")
        chi_poly = D * sum((-1)**k * binomial(g, k) * a[k] * a[g - k] for k in range(g + 1)) + qw
        print(f"  n={n} (A_{g}): chi(E,E) = {expand(chi_poly)}")
        # Check normalized kappa (a_1 = 0, a_0 = r)
        r = symbols("r")
        kappas = [r, 0] + list(symbols(f"k2:{g+1}"))
        chi_kappa = D * sum((-1)**k * binomial(g, k) * kappas[k] * kappas[g - k] for k in range(g + 1)) + qw
        print(f"    Normalized (a0=r, a1=0): chi(E,E) = {expand(chi_kappa)}")
        # Check codimension 2 (a_0 = a_1 = 0)
        chi_cod2 = chi_poly.subs({a[0]: 0, a[1]: 0})
        print(f"    Codim-2 (a0=a1=0):       chi(E,E) = {expand(chi_cod2)}")


def section_2_codim2_grr_and_ext2():
    print("\n" + "=" * 78)
    print("SECTION 2: CODIMENSION-2 SHEAVES E = i_* V ON Z^{g-2} SUBSET A_g")
    print("=" * 78)

    # Normal bundle N of rank 2 with Chern roots alpha, beta; n1 = alpha + beta, n2 = alpha*beta
    al, be = symbols("alpha beta")
    n1, n2 = symbols("n1 n2")
    t = symbols("t")

    # Series expansion of td(N)^(-1) = ((1 - e^{-al})/al) * ((1 - e^{-be})/be)
    z = symbols("z")

    def inv_td_1(x, order=7):
        s_z = sp.series((1 - exp(-z)) / z, z, 0, order).removeO()
        return s_z.subs(z, x)

    def centered_1(x, order=7):
        s_z = sp.series(2 * sinh(z / 2) / z, z, 0, order).removeO()
        return s_z.subs(z, x)

    inv_td_2 = expand(inv_td_1(al * t, 7) * inv_td_1(be * t, 7))
    cent_2 = expand(centered_1(al * t, 7) * centered_1(be * t, 7))

    def to_elem_sym(expr_ab, deg):
        # Express homogeneous symmetric polynomial of degree deg in (al, be) in terms of (n1, n2)
        p = sp.Poly(expr_ab, al, be)
        # Use SymPy's symmetrize
        sym_expr, rem = sp.symmetrize(expr_ab, [al, be], formal=True)
        assert simplify(rem) == 0, f"Non-symmetric remainder: {rem}"
        # formal=True returns (expr in s1, s2, rem, mapping)
        # Wait: let's handle SymPy's return tuple safely
        return sym_expr

    print("\n2.1 Exact expansion of td(N_{Z/A})^{-1} (rank-2 normal bundle, n1=c1(N), n2=c2(N)):")
    for deg in range(7):
        coeff = expand(inv_td_2.coeff(t, deg))
        sym_res = sp.symmetrize(coeff, [al, be], formal=True)
        expr_n = sym_res[0].subs({sym_res[2][0][0]: n1, sym_res[2][1][0]: n2})
        print(f"  deg {deg}: {sp.factor(expr_n)}")

    print("\n2.2 Exact expansion of centered factor e^{n1/2} * td(N)^{-1}:")
    for deg in range(7):
        coeff = expand(cent_2.coeff(t, deg))
        if coeff == 0:
            print(f"  deg {deg}: 0  (EXACT VANISHING — even function!)")
        else:
            sym_res = sp.symmetrize(coeff, [al, be], formal=True)
            expr_n = sym_res[0].subs({sym_res[2][0][0]: n1, sym_res[2][1][0]: n2})
            print(f"  deg {deg}: {sp.factor(expr_n)}")

    # 2.3 Verify chi(i_* V, i_* V) on A_4, A_6, A_8 via local-to-global spectral sequence:
    # chi_A(i_* V, i_* V) = chi_Z(End(V) tensor (O_Z - N + det N))
    # Since ch(O_Z - N + det N) = (1 - e^al)(1 - e^be) and td(Z) = td(N)^{-1},
    # the integrand on Z is ch(End(V)) * (1 - e^al)(1 - e^be) * ((1-e^{-al})/al) * ((1-e^{-be})/be)
    # = ch(End(V)) * (2*sinh(al/2))^2 / al * (2*sinh(be/2))^2 / be * ... wait:
    # (1 - e^al)(1 - e^{-al}) = 2 - e^al - e^{-al} = -(2*sinh(al/2))^2!
    # So the product is:
    # (1 - e^al)(1 - e^{-al})/al * (1 - e^be)(1 - e^{-be})/be = (4 sinh^2(al/2)/al) * (4 sinh^2(be/2)/be)
    # Wait: signs! (1 - e^al)(1 - e^{-al}) = -4 sinh^2(al/2), so product of TWO is +16 sinh^2(al/2) sinh^2(be/2) / (al*be)!
    print("\n2.3 Exact local-to-global integrand K(N) = ch(O - N + det N) * td(N)^{-1} on Z:")
    K_series = expand(
        sp.series((1 - exp(al * t)) * (1 - exp(-al * t)) / (al * t), t, 0, 7).removeO()
        * sp.series((1 - exp(be * t)) * (1 - exp(-be * t)) / (be * t), t, 0, 7).removeO()
    )
    # Notice: al*t in denominator, so multiply by t^2 to align degrees:
    # Actually (1-e^x)(1-e^{-x})/x = -x - x^3/12 - x^5/360 - ...
    # Product of two gives +al*be * t^2 + ...
    for deg in range(2, 7):
        coeff = expand(K_series.coeff(t, deg))
        if coeff == 0:
            print(f"  deg {deg}: 0")
        else:
            sym_res = sp.symmetrize(coeff, [al, be], formal=True)
            expr_n = sym_res[0].subs({sym_res[2][0][0]: n1, sym_res[2][1][0]: n2})
            print(f"  deg {deg}: {sp.factor(expr_n)}")

    # Verify against GRR formula int_A ch(i_* V)^v * ch(i_* V) on A_4, A_6, A_8!
    # For centered V = V_0 tensor K_Z^{1/2} with rank s, c1(V_0) = 0, ch(V_0) = s - c2 + c3/2 + (c2^2 - 2c4)/...
    # Better: use ch_k(End(V_0)) = ch(V_0)^v * ch(V_0):
    # ch(V_0) = s + v2 + v3 + v4 + v5 + v6 (where v_k = ch_k(V_0))
    s, v2, v3, v4, v5, v6 = symbols("s v2 v3 v4 v5 v6")
    ch_V0 = s + v2 * t**2 + v3 * t**3 + v4 * t**4 + v5 * t**5 + v6 * t**6
    ch_V0_dual = s + v2 * t**2 - v3 * t**3 + v4 * t**4 - v5 * t**5 + v6 * t**6
    ch_EndV0 = expand(ch_V0_dual * ch_V0)

    # Integrand on Z (codim 2 in A_g, so dim Z = g - 2):
    integrand_Z = expand(ch_EndV0 * K_series)
    print("\n2.4 Exact chi_A(i_* V, i_* V) = int_Z [ch(End V_0) * K(N)]_{g-2} for codim-2 Z subset A_g:")
    for g in [4, 6, 8]:
        dimZ = g - 2
        coeff = expand(integrand_Z.coeff(t, dimZ))
        # Replace symmetric polynomials in al, be with n1, n2 term by term
        # Collect in s, v2, v3, v4, v5, v6
        poly_v = sp.Poly(coeff, s, v2, v3, v4, v5, v6)
        terms = []
        for monom, c_ab in poly_v.terms():
            sym_res = sp.symmetrize(c_ab, [al, be], formal=True)
            expr_n = sp.factor(sym_res[0].subs({sym_res[2][0][0]: n1, sym_res[2][1][0]: n2}))
            var_part = s**monom[0] * v2**monom[1] * v3**monom[2] * v4**monom[3] * v5**monom[4] * v6**monom[5]
            terms.append(expr_n * var_part)
        total = sum(terms)
        print(f"  A_{g} (dim Z = {dimZ}):")
        print(f"    chi(E, E) = int_Z [ {total} ]")
        # Also evaluate for trace part (s=1, v2=v3=v4=v5=v6=0) and traceless part (End_0(V_0))
        trace_part = total.subs({s: 1, v2: 0, v3: 0, v4: 0, v5: 0, v6: 0})
        traceless_part = expand(total - s**2 * trace_part)
        print(f"    chi(i_* O_Z, i_* O_Z) = int_Z [ {sp.factor(trace_part)} ]")
        print(f"    chi_0(E, E) = chi(E,E) - s^2*chi(i_* O_Z) = int_Z [ {traceless_part} ]")

    # 2.5 Check complete intersection Z = D1 cap D2 subset A_8 with D1 = D2 = d (ample class d):
    # Then n1 = 2d, n2 = d^2, [Z] = d^2, so n1^2 - 2*n2 = 2*d^2, n2*(n1^2 - 2*n2) = 2*d^4!
    # Wait: for A_8, what is chi(i_* O_Z, i_* O_Z) for Z = D1 cap D2 with D1 = m1*w, D2 = m2*w?
    d1, d2 = symbols("d1 d2")
    print("\n2.5 Complete intersection Z = D1 cap D2 (n1 = d1+d2, n2 = d1*d2, [Z] = d1*d2):")
    for g in [4, 6, 8]:
        dimZ = g - 2
        coeff = expand(K_series.coeff(t, dimZ))
        ci_val = sp.factor(coeff.subs({al: d1, be: d2}) * d1 * d2)
        print(f"  A_{g}: chi(i_* O_Z, i_* O_Z) = int_A [ {ci_val} ]")

    print("\n2.6 Unconditional Trace-Obstruction Lower Bound on ext^2_A(i_* O_Z, i_* O_Z)")
    print("    for smooth ample complete intersections Z = (m1*Theta) cap (m2*Theta) subset A_g (D=1):")
    print(f"  {'g':>2} | {'(m1,m2)':>7} | {'h0(K_Z)':>10} | {'h1(N)':>6} | {'h2(N)':>8} | {'LB ext^2(O_Z)':>14} | {'codom(sigma)':>12} | {'Blowup?':>8}")
    print("  " + "-" * 84)
    for g in [4, 6, 8]:
        codom = int(binomial(2 * g, g - 2))
        for (m1, m2) in [(1, 2), (2, 2), (2, 3), (3, 3)]:
            # h^0(Z, O_Z(m1 + m2)) from Koszul resolution
            h0_KZ = (m1 + m2)**g - m1**g - m2**g + 1 - g + int(binomial(g, 2))
            if m1 == m2:
                h1_N = 2 * 2 * int(binomial(g, 2))
                if g >= 5:
                    h2_N = 2 * 2 * int(binomial(g, 3))
                else:
                    # g = 4 (surface Z): h^2(Z, O_Z(m)) = h^0(Z, O_Z(m)) = m^4 - 2 + 2*g
                    h2_N = 2 * (m1**4 - 2 + 2 * g)
            else:
                # m1 < m2
                h1_N = 2 * int(binomial(g, 2))
                if g >= 5:
                    h2_N = 2 * int(binomial(g, 3))
                else:
                    # g = 4: h^2(O_Z(m1)) = h^0(O_Z(m2)), h^2(O_Z(m2)) = h^0(O_Z(m1))
                    h0_m1 = m1**4 - 1 + g
                    h0_m2 = m2**4 - (m2 - m1)**4 - 1 + g
                    h2_N = h0_m1 + h0_m2
            # Unconditional spectral sequence lower bound:
            # E_inf^{0,2} >= max(0, h^0(K_Z) - h^2(N)), E_inf^{1,1} = h^1(N)
            lb_ext2 = max(0, h0_KZ - h2_N) + h1_N
            blowup = "NO-GO" if lb_ext2 > codom else "survives"
            print(f"  {g:>2} | ({m1},{m2})   | {h0_KZ:>10} | {h1_N:>6} | {h2_N:>8} | {lb_ext2:>14} | {codom:>12} | {blowup:>8}")


def section_3_hochschild_obstruction_ranks():
    print("\n" + "=" * 78)
    print("SECTION 3: HOCHSCHILD OBSTRUCTION RANKS ON WEIL 2n-FOLDS (n = 2, 3, 4)")
    print("=" * 78)
    # On A_{2n}, H^{1,0} = V = V1 + V2 (dim n + n), H^{0,1} = Vbar = V1bar + V2bar.
    # Let's compute the exact rank of the action of:
    #   HT^2(A_{2n}) = Lambda^2(V) + (V tensor Vbar) + Lambda^2(Vbar)
    # on v = exp(omega) + q * w, where:
    #   omega = sum_{i=1}^n (e_i ^ f_i - e_{n+i} ^ f_{n+i})  (signature (n, n) K-compatible)
    #   w = u + ubar,  u = (e_1^...^e_n) ^ (f_{n+1}^...^f_{2n}), ubar = (e_{n+1}^...^e_{2n}) ^ (f_1^...^f_n)
    # Wait: let's verify that we can compute the exact rank of:
    # (a) Ordinary block H^1(T_A) acting on (omega, w) -> H^{0,2} + H^{n-1,n+1}
    # (b) Bivector + Gerbe block H^0(Lambda^2 T_A) + H^2(O_A) acting on (1, omega, ..., omega^{2n-2}, w)
    #     into sum_{p=0}^{2n-2} H^{p,p+2}.
    # Even better: we can work directly in the representation of u(n,n) / gl(n) x gl(n),
    # or explicitly construct the matrices for n = 2 (A_4), n = 3 (A_6), and n = 4 (A_8)!

    # Let's build the exact action on (omega, w) and on the full exp(omega) + q*w!
    # Wait: for a semi-homogeneous base exp(omega), what is the action of HT^2(A) on exp(omega)?
    # Recall:
    #   - A gerbe beta in Lambda^2(Vbar) acts by wedging: beta ^ exp(omega).
    #   - A Kodaira-Spencer xi in V tensor Vbar acts by contraction + wedge: (xi _| omega) ^ exp(omega),
    #     where xi _| omega in Lambda^2(Vbar) = H^{0,2}!
    #   - A bivector pi in Lambda^2(V) acts by double contraction: (pi _| (omega^2 / 2)) ^ exp(omega),
    #     wait: pi _| exp(omega) = (pi _| omega^2 / 2) ^ exp(omega) = (pi _| omega^2 / 2) in Lambda^2(Vbar)!
    #     Wait: pi has 2 V-legs; contracting 2 V-legs into omega^2 / 2 gives a (0,2)-form!
    #     So ALL THREE pieces of HT^2(A) map exp(omega) into H^{0,2}(A) ^ exp(omega)!
    #     Specifically, for any eta = (pi, xi, beta) in HT^2(A):
    #       eta . exp(omega) = (pi _| (omega^2/2) + xi _| omega + beta) ^ exp(omega)!!
    #     That's a SINGLE H^{0,2}(A)-valued linear map of rank binom(2n, 2) (surjective onto H^{0,2})!
    #     Because beta alone sweeps all of H^{0,2}(A) = Lambda^2(Vbar)!
    #
    # Now add the Weil class w = u + ubar in H^{n,n}(A):
    #   v = exp(omega) + q * w.
    # Then:
    #   eta . v = (eta . exp(omega)) + q * (eta . w),
    # where:
    #   - eta . exp(omega) lies in H^{0,2} * exp(omega), which has components in H^{p, p+2} proportional to omega^p ^ H^{0,2}!
    #   - eta . w has THREE pieces in DIFFERENT bidegrees:
    #       1. pi _| w   in H^{n-2, n}(A)  (wait: contracting 2 V-legs from H^{n,n} gives H^{n-2, n}!)
    #       2. xi _| w   in H^{n-1, n+1}(A) (contracting 1 V-leg, wedging 1 Vbar-leg!)
    #       3. beta ^ w  in H^{n, n+2}(A)  (wedging 2 Vbar-legs!)
    #
    # WAIT A SECOND! Look at the bidegrees of pi _| w, xi _| w, beta ^ w:
    #   - pi _| w   in H^{n-2, n}
    #   - xi _| w   in H^{n-1, n+1}
    #   - beta ^ w  in H^{n, n+2}
    # AND compare with omega^p ^ H^{0,2} in H^{p, p+2}:
    #   Since omega ^ w = 0 and w is primitive of type U_0 + U_{2n}, let's check if ANY
    #   component of eta . w can cancel against omega^p ^ H^{0,2}!
    #   Wait: let's check the K-weight (U_j decomposition, where U_j has j V-legs and (2n-j) Vbar-legs?
    #   No, let's check V1, V2, V1bar, V2bar degrees!):
    #   - omega = sum_{i=1}^n (e_i ^ f_i - e_{n+i} ^ f_{n+i}) has (V1, V2, V1bar, V2bar) degrees:
    #     (1, 0, 1, 0) and (0, 1, 0, 1). So omega has (#V1 - #V1bar) = 0 and (#V2 - #V2bar) = 0!
    #   - u = (e_1..e_n)(f_{n+1}..f_{2n}) has degrees (n, 0, 0, n)!
    #     So (#V1 - #V1bar) = +n, (#V2 - #V2bar) = -n!
    #   - ubar has degrees (0, n, n, 0), so (#V1 - #V1bar) = -n, (#V2 - #V2bar) = +n!
    #   - For ANY beta in H^{0,2}, (#V1 - #V1bar) in {0, -1, -2} and (#V2 - #V2bar) in {0, -1, -2}.
    #   - For n = 2 (A_4): u has (+2, -2), so pi _| u in H^{0,2} has (0, -2) — IT OVERLAPS WITH H^{0,2}!
    #   - For n = 3 (A_6): u has (+3, -3), so:
    #       pi _| u in H^{1,3} has (+1, -3), (+2, -2)? Wait: pi contracts 2 V-legs from V1, so it gives (1, 0, 0, 3) -> (#V1-#V1bar, #V2-#V2bar) = (+1, -3)!
    #       Can omega ^ beta have (+1, -3)? omega has (0,0), beta has at most (0, -2), NEVER (+1, -3)!
    #   - For n = 4 (A_8): u has (+4, -4), so pi _| u has (+2, -4), NEVER overlapping with omega^p ^ H^{0,2}!

    # Let's verify this EXACTLY by explicit matrix rank computation for n = 2, 3, 4!
    for n in [2, 3, 4]:
        g = 2 * n
        # Basis of V: 0..n-1 (V1), n..2n-1 (V2).
        # Basis of Vbar: 0..n-1 (V1bar), n..2n-1 (V2bar).
        # Let's compute the exact kernel of eta = (pi, xi, beta) in HT^2(A_{2n}) acting on
        # v = exp(omega) + q * w (for generic q != 0).
        #
        # Step A: Action on exp(omega) -> H^{0,2} = Lambda^2(Vbar):
        #   phi(pi, xi, beta) = pi _| (omega^2 / 2) + xi _| omega + beta in Lambda^2(Vbar).
        #   Here omega = sum_{i=0}^{n-1} e_i ^ f_i - sum_{i=n}^{2n-1} e_i ^ f_i = sum_{a=0}^{2n-1} s_a e_a ^ f_a
        #   where s_a = +1 for a < n, -1 for a >= n.
        #   Let's check:
        #   - beta = sum_{a<b} B_{ab} f_a ^ f_b
        #   - xi = sum_{a,b} X_{ab} e_a^* tensor f_b:
        #       xi _| omega = sum_{a,b} X_{ab} s_a f_a ^ f_b = sum_{a<b} (s_a X_{ab} - s_b X_{ba}) f_a ^ f_b
        #   - pi = sum_{a<b} P_{ab} (e_a^* ^ e_b^*):
        #       pi _| (omega^2 / 2) = sum_{a<b} P_{ab} s_a s_b f_a ^ f_b (up to a global sign)
        #   Wait: let's check the exact sign of (e_a^* ^ e_b^*) _| ((s_a e_a^f_a) ^ (s_b e_b^f_b)):
        #     (e_a^f_a)^(e_b^f_b) = - e_a^e_b^f_a^f_b, so contracting e_b^* then e_a^* gives + s_a s_b f_a^f_b.
        #
        # Step B: Action on w = u + ubar:
        #   u = (e_0^...^e_{n-1}) ^ (f_n^...^f_{2n-1})
        #   ubar = (e_n^...^e_{2n-1}) ^ (f_0^...^f_{n-1})
        #   1) pi _| u: nonzero iff BOTH indices of pi are in V1 = {0..n-1}!
        #      There are binom(n, 2) such pairs P_{ab} (0 <= a < b < n), and they map to DISTINCT
        #      basis elements of Lambda^{n-2}(V1) ^ Lambda^n(V2bar) subset H^{n-2, n}!
        #      Similarly, pi _| ubar: nonzero iff BOTH indices are in V2 = {n..2n-1} (binom(n,2) pairs),
        #      mapping to DISTINCT basis elements of Lambda^{n-2}(V2) ^ Lambda^n(V1bar) subset H^{n-2, n}!
        #      Cross pairs (a in V1, b in V2) give pi _| w = 0!
        #      Wait: for n = 2, Lambda^0(V1) ^ Lambda^2(V2bar) IS just f_2 ^ f_3 in H^{0,2}!
        #      And Lambda^0(V2) ^ Lambda^2(V1bar) IS just f_0 ^ f_1 in H^{0,2}!
        #      For n >= 3, H^{n-2, n} has (V1,V2,V1bar,V2bar) degree (n-2,0,0,n) and (0,n-2,n,0),
        #      which is COMPLETELY DISJOINT from omega^{n-2} ^ H^{0,2}!
        #   2) xi _| u: nonzero iff a in V1 and b in V1bar! (n^2 entries X_{ab}, 0 <= a,b < n)
        #      They map to DISTINCT basis elements of Lambda^{n-1}(V1) ^ (V1bar ^ Lambda^n(V2bar)) subset H^{n-1, n+1}!
        #      Similarly, xi _| ubar: nonzero iff a in V2 and b in V2bar! (n^2 entries X_{ab}, n <= a,b < 2n).
        #      For n >= 2, can xi _| w overlap with omega^{n-1} ^ H^{0,2}?
        #      Check degrees: xi _| u has (n-1, 0, 1, n), so (#V1 - #V1bar, #V2 - #V2bar) = (n-2, -n).
        #      omega^{n-1} ^ beta has (#V1 - #V1bar, #V2 - #V2bar) in {0,-1,-2} x {0,-1,-2} with sum = -2!
        #      For n = 2: (0, -2) CAN overlap! (Wait: for n=2, omega ^ (f_2^f_3) = (e_0^f_0 + e_1^f_1)^f_2^f_3!
        #      THAT'S (e_0^f_0 + e_1^f_1)^f_2^f_3, which IS the trace sum_{a=0}^1 (xi_{aa} -> e_a^* f_a _| u)!)
        #      For n >= 3: (n-2, -n) has |#V2 - #V2bar| = n >= 3 > 2, so ZERO OVERLAP!
        #   3) beta ^ u: nonzero iff BOTH indices of beta are in V1bar = {0..n-1} (binom(n,2) pairs)!
        #      Maps to Lambda^n(V1) ^ (Lambda^2(V1bar) ^ Lambda^n(V2bar)) subset H^{n, n+2}.
        #      Similarly, beta ^ ubar: nonzero iff BOTH indices are in V2bar = {n..2n-1} (binom(n,2) pairs)!
        #      Check overlap with omega^n ^ H^{0,2}:
        #      beta ^ u has (n, 0, 2, n) -> (#V1-#V1bar, #V2-#V2bar) = (n-2, -n).
        #      For n = 2: (0, -2) CAN overlap with omega^2 ^ (f_2^f_3) = 2 e_0^f_0^e_1^f_1^f_2^f_3!
        #      For n >= 3: |#V2 - #V2bar| = n >= 3 > 2, so ZERO OVERLAP!

        # Let's verify this EXACTLY for n = 2, 3, 4 by computing the kernel dimension
        # of eta = (pi, xi, beta) acting on v = exp(omega) + q * w!
        # Parameters:
        #   P_{ab} (0 <= a < b < 2n): binom(2n, 2)
        #   X_{ab} (0 <= a, b < 2n): 4n^2
        #   B_{ab} (0 <= a < b < 2n): binom(2n, 2)
        n_P = int(binomial(g, 2))
        n_X = g * g
        n_B = int(binomial(g, 2))
        dim_HT2 = n_P + n_X + n_B

        # Index maps
        pair_idx = {}
        idx = 0
        for a in range(g):
            for b in range(a + 1, g):
                pair_idx[(a, b)] = idx
                idx += 1

        def col_P(a, b):
            return pair_idx[(a, b)]

        def col_X(a, b):
            return n_P + a * g + b

        def col_B(a, b):
            return n_P + n_X + pair_idx[(a, b)]

        s_sign = [1 if a < n else -1 for a in range(g)]
        q = Rational(7, 3)  # generic nonzero rational q

        rows = []

        if n >= 3:
            # All 4 blocks (H^{0,2} from exp(omega), pi_|w, xi_|w, beta^w) have DISJOINT bidegrees / weights!
            # 1) phi(pi, xi, beta) = 0 in H^{0,2}: binom(2n, 2) equations
            for a in range(g):
                for b in range(a + 1, g):
                    row = [0] * dim_HT2
                    row[col_P(a, b)] = s_sign[a] * s_sign[b]
                    row[col_X(a, b)] = s_sign[a]
                    row[col_X(b, a)] = -s_sign[b]
                    row[col_B(a, b)] = 1
                    rows.append(row)
            # 2) pi _| w = 0: P_{ab} = 0 for (a,b) both in V1 or both in V2
            for a in range(n):
                for b in range(a + 1, n):
                    row = [0] * dim_HT2
                    row[col_P(a, b)] = q
                    rows.append(row)
            for a in range(n, g):
                for b in range(a + 1, g):
                    row = [0] * dim_HT2
                    row[col_P(a, b)] = q
                    rows.append(row)
            # 3) xi _| w = 0: X_{ab} = 0 for (a,b) both in V1 or both in V2
            for a in range(n):
                for b in range(n):
                    row = [0] * dim_HT2
                    row[col_X(a, b)] = q
                    rows.append(row)
            for a in range(n, g):
                for b in range(n, g):
                    row = [0] * dim_HT2
                    row[col_X(a, b)] = q
                    rows.append(row)
            # 4) beta ^ w = 0: B_{ab} = 0 for (a,b) both in V1bar or both in V2bar
            for a in range(n):
                for b in range(a + 1, n):
                    row = [0] * dim_HT2
                    row[col_B(a, b)] = q
                    rows.append(row)
            for a in range(n, g):
                for b in range(a + 1, g):
                    row = [0] * dim_HT2
                    row[col_B(a, b)] = q
                    rows.append(row)
        else:
            # n = 2 (A_4): carefully include the EXACT overlaps between exp(omega) and w!
            # H^{0,2}: phi_{ab} + q * (pi _| w)_{ab} = 0
            #   (e_0^*^e_1^*) _| (e_0^e_1^f_2^f_3) = + f_2^f_3 (so P_{01} adds to (2,3)!)
            #   (e_2^*^e_3^*) _| (e_2^e_3^f_0^f_1) = + f_0^f_1 (so P_{23} adds to (0,1)!)
            for a in range(g):
                for b in range(a + 1, g):
                    row = [0] * dim_HT2
                    row[col_P(a, b)] = s_sign[a] * s_sign[b]
                    row[col_X(a, b)] = s_sign[a]
                    row[col_X(b, a)] = -s_sign[b]
                    row[col_B(a, b)] = 1
                    if (a, b) == (2, 3):
                        row[col_P(0, 1)] += q
                    if (a, b) == (0, 1):
                        row[col_P(2, 3)] += q
                    rows.append(row)
            # H^{1,3}: omega ^ phi + q * (xi _| w) = 0
            #   For (a,b) in V1 x V1 (0 <= a,b < 2):
            #     xi_{ab} (e_a^* f_b) _| (e_0^e_1^f_2^f_3) gives:
            #       a=0, b=0: + e_1^f_0^f_2^f_3 (Wait: e_0^* _| (e_0^e_1) = +e_1, then f_0^f_2^f_3 -> +e_1^f_0^f_2^f_3? No: e_0^*->f_0 in e_0^e_1^f_2^f_3 is f_0^e_1^f_2^f_3 = -e_1^f_0^f_2^f_3)
            #       a=1, b=1: e_0^f_1^f_2^f_3
            #     Wait: omega ^ (phi_{23} f_2^f_3) = (e_0^f_0 + e_1^f_1) ^ (phi_{23} f_2^f_3)!
            #     So the diagonal terms a=b in V1 get +phi_{23} (while off-diagonal a!=b get 0)!
            #     Wait: in H^{1,3}, e_0^f_0^f_2^f_3 gets +phi_{23} from omega^phi AND +q*X_{10}? No, e_0 stays when a=1!
            #     Let's be exact:
            #       (e_a^* tensor f_b) acts on e_0^e_1^f_2^f_3:
            #       - a=0, b=0: f_0 ^ e_1 ^ f_2 ^ f_3 = - e_1 ^ f_0 ^ f_2 ^ f_3
            #       - a=0, b=1: f_1 ^ e_1 ^ f_2 ^ f_3 = - e_1 ^ f_1 ^ f_2 ^ f_3
            #       - a=1, b=0: e_0 ^ f_0 ^ f_2 ^ f_3
            #       - a=1, b=1: e_0 ^ f_1 ^ f_2 ^ f_3
            #     Compare with omega ^ (phi_{23} f_2^f_3) = phi_{23} (e_0^f_0^f_2^f_3 + e_1^f_1^f_2^f_3):
            #       Coeff of e_0^f_0^f_2^f_3: phi_{23} + q * X_{10} = 0
            #       Coeff of e_1^f_1^f_2^f_3: phi_{23} - q * X_{01} = 0
            #       Coeff of e_1^f_0^f_2^f_3: -q * X_{00} = 0
            #       Coeff of e_0^f_1^f_2^f_3: +q * X_{11} = 0
            #     And since phi_{23} = P_{23} - X_{23} + X_{32} + B_{23}:
            def add_phi_row(row, a, b, coeff):
                row[col_P(a, b)] += coeff * s_sign[a] * s_sign[b]
                row[col_X(a, b)] += coeff * s_sign[a]
                row[col_X(b, a)] += coeff * (-s_sign[b])
                row[col_B(a, b)] += coeff

            # V1 x V1 (4 eqs)
            r1 = [0] * dim_HT2; add_phi_row(r1, 2, 3, 1); r1[col_X(1, 0)] += q; rows.append(r1)
            r2 = [0] * dim_HT2; add_phi_row(r2, 2, 3, 1); r2[col_X(0, 1)] -= q; rows.append(r2)
            r3 = [0] * dim_HT2; r3[col_X(0, 0)] -= q; rows.append(r3)
            r4 = [0] * dim_HT2; r4[col_X(1, 1)] += q; rows.append(r4)
            # V2 x V2 (4 eqs): omega ^ (phi_{01} f_0^f_1) = -phi_{01} (e_2^f_2^f_0^f_1 + e_3^f_3^f_0^f_1)
            r5 = [0] * dim_HT2; add_phi_row(r5, 0, 1, -1); r5[col_X(3, 2)] += q; rows.append(r5)
            r6 = [0] * dim_HT2; add_phi_row(r6, 0, 1, -1); r6[col_X(2, 3)] -= q; rows.append(r6)
            r7 = [0] * dim_HT2; r7[col_X(2, 2)] -= q; rows.append(r7)
            r8 = [0] * dim_HT2; r8[col_X(3, 3)] += q; rows.append(r8)
            # H^{2,4}: (omega^2 / 2) ^ phi + q * (beta ^ w) = 0
            #   (omega^2/2) ^ (phi_{23} f_2^f_3) = (e_0^f_0^e_1^f_1) ^ (phi_{23} f_2^f_3) = -phi_{23} e_0^e_1^f_0^f_1^f_2^f_3
            #   (B_{01} f_0^f_1) ^ (e_0^e_1^f_2^f_3) = +B_{01} e_0^e_1^f_0^f_1^f_2^f_3
            r9 = [0] * dim_HT2; add_phi_row(r9, 2, 3, -1); r9[col_B(0, 1)] += q; rows.append(r9)
            r10 = [0] * dim_HT2; add_phi_row(r10, 0, 1, -1); r10[col_B(2, 3)] += q; rows.append(r10)
            # Also remaining phi_{ab} in H^{1,3} / H^{2,4} (cross pairs (a in V1, b in V2) where w has 0 contribution):
            for a in range(n):
                for b in range(n, g):
                    r = [0] * dim_HT2; add_phi_row(r, a, b, 1); rows.append(r)

        M = Matrix(rows)
        rk = M.rank()
        ker = dim_HT2 - rk
        # Also compute the ordinary (classical) kernel: P = 0, B = 0
        M_ord = M[:, n_P:n_P + n_X]
        rk_ord = M_ord.rank()
        ker_ord = n_X - rk_ord
        print(f"  n={n} (A_{g}): dim HT^2 = {dim_HT2}, rank(o) = {rk}, dim ker(o) = {ker}")
        print(f"    Classical H^1(T_A)={n_X}: rank(o_ord) = {rk_ord}, dim ker(o_ord) = {ker_ord} (Weil moduli dim n^2 = {n**2})")
        print(f"    Noncommutative (bivector/gerbe) extra kernel = {ker - ker_ord}")


def section_4_eightfold_weil_certificate():
    print("\n" + "=" * 78)
    print("SECTION 4: GAUSSIAN EIGHTFOLD (n=4, a=2+i) WEIL & DERIVED CERTIFICATES")
    print("=" * 78)

    a = 2 + I
    abar = 2 - I
    norm_a = int(a * abar)  # 5
    n = 4
    g = 2 * n  # 8

    # 4.1 Re-derive and verify the exact 5-term half-degree Weil certificate
    r = a / abar
    s_vals = [simplify(r**(j - n) + r**(n - j)) for j in range(n + 1)]
    print(f"\n4.1 Eigenvalues s_j = 2 Re(r^(j-4)) of S = U + U^(-1) for n=4, a=2+i:")
    for j, sj in enumerate(s_vals):
        print(f"  s_{j} = {sj}")

    # Lagrange polynomial g(y) with g(s_0) = 1 and g(s_1) = g(s_2) = g(s_3) = g(s_4) = 0
    y, u = symbols("y u")
    g_poly = Rational(1)
    for j in range(1, n + 1):
        g_poly *= (y - s_vals[j]) / (s_vals[0] - s_vals[j])
    g_u = expand(g_poly.subs(y, u + 1 / u))

    # Extract coefficients c_m: q(C) = (-1)^n sum_{m=0}^n c_m I_m
    c_5term = []
    for m in range(n + 1):
        alpha_m = g_u.coeff(u, m)
        if m == 0:
            cm = (-1)**n * alpha_m
        else:
            cm = (-1)**n * 2 * alpha_m / (norm_a**(n * m))
        c_5term.append(simplify(cm))

    expected = [
        Rational(9765625, 142737408),
        Rational(-15625, 60960768),
        Rational(125, 162562048),
        Rational(5, 1767862272),
        Rational(-1, 169714778112),
    ]
    print("\n4.2 Verified 5-term Gaussian Eightfold Certificate c_m (m = 0..4):")
    for m, (cm, exp_cm) in enumerate(zip(c_5term, expected)):
        assert cm == exp_cm, f"Mismatch at m={m}: {cm} != {exp_cm}"
        print(f"  c_{m} = {cm}   [EXACT MATCH]")

    # Test on Delta^4 subset (E x E)^4:
    # I_m(Delta^4) = (2 * |a|^{2m} - a^{2m} - abar^{2m})^4
    I_delta = [int(simplify((2 * norm_a**m - a**(2 * m) - abar**(2 * m))**4)) for m in range(5)]
    q_delta = sum(c_5term[m] * I_delta[m] for m in range(5))
    print(f"\n4.3 Test on Delta^4 subset (E x E)^4:")
    print(f"  I_0..I_4 = {I_delta}")
    print(f"  q(Delta^4) = {q_delta}  (expected 2)")
    assert q_delta == 2

    # 4.4 Contamination test for chi_m = chi(E, (a^m)^* E) on a generic Weil eightfold!
    # For E in D^b(A_8) with ch(E) = sum_{k=0}^8 a_k omega^k/k! + w:
    #   chi_m = D * sum_{k=0}^8 (-1)^k C(8, k) a_k a_{8-k} * 5^{(8-k)m} + Re(a^{8m}) * q_w
    # Group symmetric pairs r = 0, 1, 2, 3, 4:
    #   beta_0 = 70 D a_4^2                    (scales as 5^{4m})
    #   beta_1 = -56 D a_3 a_5                 (scales as 5^{3m} + 5^{5m})
    #   beta_2 = 28 D a_2 a_6                  (scales as 5^{2m} + 5^{6m})
    #   beta_3 = -8 D a_1 a_7                  (scales as 5^{1m} + 5^{7m})
    #   beta_4 = D a_0 a_8                     (scales as 5^{0m} + 5^{8m})
    b0, b1, b2, b3, b4, qw = symbols("beta_0 beta_1 beta_2 beta_3 beta_4 q_w")

    def chi_m_generic(m):
        return (
            b0 * (norm_a**(4 * m))
            + b1 * (norm_a**(3 * m) + norm_a**(5 * m))
            + b2 * (norm_a**(2 * m) + norm_a**(6 * m))
            + b3 * (norm_a**(1 * m) + norm_a**(7 * m))
            + b4 * (norm_a**(0 * m) + norm_a**(8 * m))
            + simplify(re(a**(8 * m))) * qw
        )

    contam = simplify(sum(c_5term[m] * chi_m_generic(m) for m in range(5)))
    print("\n4.4 Plugging chi_m = chi(E, (a^m)^* E) into the 5-term certificate gives:")
    print(f"  sum_{{m=0}}^4 c_m chi_m = {expand(contam)}")
    print("  Coefficients of beta_0..beta_4 and q_w:")
    for var in [qw, b0, b1, b2, b3, b4]:
        print(f"    coeff({var}) = {expand(contam).coeff(var)}")

    # 4.5 Derive the EXACT 6-term Derived Weil Certificate Q_der(E) = sum_{m=0}^5 c_tilde_m chi_m = q_w!
    # Solve the 6x6 linear system for c_tilde_0..c_tilde_5:
    #   sum_{m=0}^5 c_tilde_m * [mode_j(m)] = delta_{j, Weil}
    modes = [
        [norm_a**(4 * m) for m in range(6)],                          # beta_0 (k=4)
        [norm_a**(3 * m) + norm_a**(5 * m) for m in range(6)],        # beta_1 (k=3,5)
        [norm_a**(2 * m) + norm_a**(6 * m) for m in range(6)],        # beta_2 (k=2,6)
        [norm_a**(1 * m) + norm_a**(7 * m) for m in range(6)],        # beta_3 (k=1,7)
        [norm_a**(0 * m) + norm_a**(8 * m) for m in range(6)],        # beta_4 (k=0,8)
        [int(simplify(re(a**(8 * m)))) for m in range(6)],            # q_w (Weil)
    ]
    M_der = Matrix(modes)
    rhs = Matrix([0, 0, 0, 0, 0, 1])
    c_der = M_der.LUsolve(rhs)
    print("\n4.5 EXACT 6-TERM DERIVED WEIL CERTIFICATE for ANY E in D^b(A_8) (generic Weil eightfold):")
    print("  Q_der(E) = sum_{m=0}^5 c_tilde_m * chi(E, (a^m)^* E) = q(ch_4(E))")
    for m in range(6):
        print(f"  c_tilde_{m} = {c_der[m]}")

    # Verify symbolically that Q_der(E) == q_w for ALL (b0, b1, b2, b3, b4, qw)!
    check_der = simplify(sum(c_der[m] * chi_m_generic(m) for m in range(6)))
    assert check_der == qw, f"Derived certificate failed: {check_der}"
    print(f"  Symbolic verification: Q_der(E) = {check_der}  [EXACT MATCH!]")

    # 4.6 Concrete Candidate Mukai Vector Tests on A_8 (D = 1, principal polarization)
    print("\n4.6 Concrete Candidate Mukai Vectors on A_8 (D = 1):")

    # Candidate A: Minimal spinorial / modular bundle v = r + w + a_8 * omega^8/8! with chi(E,E) = 0
    # Take r = 4, q_w = 2 -> 2 * 4 * a_8 + 2 = 0 -> a_8 = -1/4 (so beta_4 = r * a_8 = -1, beta_0=b1=b2=b3=0)
    print("\n  Candidate A: Minimal spinorial bundle v = 4 + w - (1/4)(omega^8/8!), q(w) = 2, chi(E,E) = 0:")
    sub_A = {b0: 0, b1: 0, b2: 0, b3: 0, b4: Rational(-1), qw: Rational(2)}
    chi_A = [simplify(chi_m_generic(m).subs(sub_A)) for m in range(6)]
    q5_A = simplify(sum(c_5term[m] * chi_A[m] for m in range(5)))
    q6_A = simplify(sum(c_der[m] * chi_A[m] for m in range(6)))
    print(f"    chi(E, (a^m)^* E) for m=0..5: {chi_A}")
    print(f"    Naive 5-term on chi_m (CONTAMINATED!): {q5_A} = {float(q5_A):.6f}")
    print(f"    Exact 6-term Derived Certificate Q_der: {q6_A}  (true q(w) = 2)")

    # Candidate B: Twisted exponential bundle v = r * exp(omega) + w + delta * omega^8/8! with chi(E,E) = 0
    # Here a_k = r for k=0..7, a_8 = r + delta.
    # chi(E,E) = sum_{k=0}^8 (-1)^k C(8,k) a_k a_{8-k} + q_w = 2*r*delta + q_w (since (1-1)^8 = 0!)
    # Take r = 2, q_w = 2 -> delta = -1/2 -> a_0..a_7 = 2, a_8 = 3/2.
    print("\n  Candidate B: Exponentially twisted bundle v = 2*exp(omega) + w - (1/2)(omega^8/8!), q(w) = 2, chi(E,E) = 0:")
    a_B = [Rational(2)] * 8 + [Rational(3, 2)]
    sub_B = {
        b0: 70 * a_B[4]**2,
        b1: -56 * a_B[3] * a_B[5],
        b2: 28 * a_B[2] * a_B[6],
        b3: -8 * a_B[1] * a_B[7],
        b4: a_B[0] * a_B[8],
        qw: Rational(2),
    }
    chi_B = [simplify(chi_m_generic(m).subs(sub_B)) for m in range(6)]
    q5_B = simplify(sum(c_5term[m] * chi_B[m] for m in range(5)))
    q6_B = simplify(sum(c_der[m] * chi_B[m] for m in range(6)))
    print(f"    chi(E, (a^m)^* E) for m=0..5: {chi_B}")
    print(f"    Naive 5-term on chi_m (CONTAMINATED!): {q5_B} = {float(q5_B):.6f}")
    print(f"    Exact 6-term Derived Certificate Q_der: {q6_B}  (true q(w) = 2)")

    # Candidate C: Codimension-2 sheaf E = i_* V on Z^6 subset A_8 (a_0 = a_1 = 0, a_2 = 1, a_3 = 0, a_4 = 1/6, a_5 = 0, a_6 = -1/20, q_w = 2)
    print("\n  Candidate C: Centered codim-2 sheaf E = i_* V on Z^6 subset A_8 (a_0=a_1=a_3=a_5=0, a_2=1, a_4=1/6, q_w=2):")
    # Choose a_6 so chi(E,E) = 0: 56 * a_2 * a_6 + 70 * a_4^2 + q_w = 0
    a2_C, a4_C = Rational(1), Rational(1, 6)
    a6_C = -(70 * a4_C**2 + 2) / (56 * a2_C)
    sub_C = {b0: 70 * a4_C**2, b1: 0, b2: 28 * a2_C * a6_C, b3: 0, b4: 0, qw: Rational(2)}
    chi_C = [simplify(chi_m_generic(m).subs(sub_C)) for m in range(6)]
    q5_C = simplify(sum(c_5term[m] * chi_C[m] for m in range(5)))
    q6_C = simplify(sum(c_der[m] * chi_C[m] for m in range(6)))
    print(f"    a_6 for chi(E,E)=0: {a6_C}")
    print(f"    chi(E, (a^m)^* E) for m=0..5: {chi_C}")
    print(f"    Naive 5-term on chi_m (CONTAMINATED!): {q5_C} = {float(q5_C):.6f}")
    print(f"    Exact 6-term Derived Certificate Q_der: {q6_C}  (true q(w) = 2)")


if __name__ == "__main__":
    section_1_budgets_and_generic_weil_chi()
    section_2_codim2_grr_and_ext2()
    section_3_hochschild_obstruction_ranks()
    section_4_eightfold_weil_certificate()
    print("\nALL SYMBOLIC ASSERTIONS PASSED SUCCESSFULLY.")
