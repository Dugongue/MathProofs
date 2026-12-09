"""
Audit of §4 (Weil Projector, Half-Degree Normalized S = U + U^{-1}, and Explicit CM Test).
Computes exact rational projectors P = f(T) = g(S) and exact intersection coefficients c_0,...,c_n
such that q(C) = (-1)^n * sum_{j=0}^n c_j * I_j for Weil fourfolds (n=2) and sixfolds (n=3).
"""
import sympy as sp
from sympy import Rational, I, sqrt, expand, simplify, Poly, Matrix

def build_weil_projector(n, a_val, name=""):
    """
    Build exact Weil projector P = f(T) (degree 2n) and P = g(S) (degree n)
    where T = a^*, U = T / |a|^(2n), S = U + U^{-1}.
    Returns dict with exact polynomials and intersection coefficients c_0..c_n.
    """
    x, y = sp.symbols('x y')
    a = a_val
    abar = sp.conjugate(a)
    N = sp.simplify(a * abar)  # norm |a|^2 in Q_{>0}

    # Eigenvalues of T on U_j = Lambda^j V \otimes Lambda^(2n-j) Vbar
    lam = [sp.expand(a**j * abar**(2*n - j)) for j in range(2*n + 1)]
    assert len(set(lam)) == 2*n + 1, "Eigenvalues not distinct!"

    # Lagrange interpolation f(lam_0) = f(lam_{2n}) = 1, others 0
    f = sp.Integer(0)
    for idx in [0, 2*n]:
        term = sp.Integer(1)
        for k in range(2*n + 1):
            if k != idx:
                term *= (x - lam[k]) / (lam[idx] - lam[k])
        f += term
    f = sp.expand(f)
    # Verify f has rational coefficients
    f_poly = Poly(f, x)
    for coeff in f_poly.all_coeffs():
        c_simp = sp.simplify(coeff)
        assert c_simp.is_rational, f"Non-rational coeff in f: {c_simp}"

    # Verify f on all lam_j
    for j, l in enumerate(lam):
        val = sp.simplify(f.subs(x, l))
        assert val == (1 if j in (0, 2*n) else 0), f"f failed at j={j}: {val}"

    # Half-degree normalized operator S = U + U^{-1}
    # On U_j, U acts by r^(j-n) where r = a/abar, so S acts by s_j = r^(j-n) + r^(n-j)
    r = sp.simplify(a / abar)
    s_vals = [sp.simplify(r**(j - n) + r**(n - j)) for j in range(n + 1)]
    assert len(set(s_vals)) == n + 1, "S eigenvalues not distinct!"
    for sv in s_vals:
        assert sv.is_rational, f"Non-rational S eigenvalue: {sv}"

    # Interpolate g(s_0) = 1, g(s_1) = ... = g(s_n) = 0
    g = sp.Integer(1)
    for k in range(1, n + 1):
        g *= (y - s_vals[k]) / (s_vals[0] - s_vals[k])
    g = sp.expand(g)
    g_poly = Poly(g, y)
    for coeff in g_poly.all_coeffs():
        assert coeff.is_rational, f"Non-rational coeff in g: {coeff}"

    # Verify g(S) agrees with f(T) on every U_j (j=0..2n)
    for j in range(2*n + 1):
        sj = sp.simplify(r**(j - n) + r**(n - j))
        val = sp.simplify(g.subs(y, sj))
        assert val == (1 if j in (0, 2*n) else 0), f"g failed at j={j}: {val}"

    # Expand g(u + u^{-1}) as a Laurent polynomial in u, then use symmetry I_{-m} = I_m
    # Since U^m = (a^m)^* / N^(n*m), we have:
    # int [C] . U^m [C] = I_m / N^(n*m), and int [C] . U^{-m} [C] = I_m / N^(n*m).
    u = sp.symbols('u')
    laurent = sp.expand(g.subs(y, u + 1/u))
    # Extract coefficients of u^m for m = -n..n
    # Combine m and -m (for m >= 1) since I_{-m} = I_m
    c_coeffs = {}
    for m in range(0, n + 1):
        cm_pos = laurent.coeff(u, m) if m > 0 else laurent.as_coefficients_dict().get(sp.Integer(1), sp.Integer(0))
        cm_neg = laurent.coeff(u, -m) if m > 0 else sp.Integer(0)
        assert sp.simplify(cm_pos - cm_neg) == 0 or m == 0
        total_u_coeff = sp.simplify(cm_pos + cm_neg)
        # Convert U^m -> (a^m)^* / N^(n*m)
        c_coeffs[m] = sp.simplify(total_u_coeff / (N**(n * m)))

    # Verify that on a single pure class in U_j (where I_m would be lambda_j^m * I_0? Wait:
    # For x = u_j + u_{2n-j} real, int x . (a^m)^* x = (lam_j^m + lam_{2n-j}^m) * int u_j . u_{2n-j}.
    # Check sum_{m=0}^n c_m * (lam_j^m + lam_{2n-j}^m)/2 == (1 if j in (0,2n) else 0)!
    for j in range(2*n + 1):
        test_val = sum(c_coeffs[m] * (lam[j]**m + lam[2*n - j]**m) / 2 for m in range(n + 1))
        test_val = sp.simplify(test_val)
        expected = 1 if j in (0, 2*n) else 0
        assert test_val == expected, f"c_coeffs test failed at j={j}: got {test_val}, expected {expected}"

    # Gram determinant factor: (Im(lam_{2n}))^2
    im_lam = sp.im(lam[2*n])
    gram_factor = sp.simplify(im_lam**2)

    print(f"=== {name} (2n={2*n}, a={a}) ===")
    print(f"  Norm |a|^2 = {N}")
    print(f"  lam_{2*n} = {lam[2*n]}, Gram det factor (Im lam)^2 = {gram_factor}")
    print(f"  S eigenvalues s_0..s_{n} = {s_vals}")
    print(f"  deg(f) = {f_poly.degree()}, deg(g) = {g_poly.degree()}")
    print(f"  g(S) = {g}")
    print(f"  Exact reduced intersection formula q(C) = (-1)^{n} * sum_{{m=0}}^{n} c_m * I_m:")
    for m in range(n + 1):
        print(f"    c_{m} = {c_coeffs[m]}")
    print()

    return {
        "f": f, "g": g, "lam": lam, "s_vals": s_vals,
        "c_coeffs": c_coeffs, "gram_factor": gram_factor, "N": N
    }

def test_explicit_split_cm_product():
    """
    Explicitly verify the Weil projector and q(C) > 0 on A = E^{2n} with CM by Q(i),
    for n=2 (fourfold) and n=3 (sixfold).
    Model H^1(A, C) = V \oplus Vbar, dim V = 2n, with basis e_1..e_{2n} of V and ebar_1..ebar_{2n} of Vbar.
    Let E have basis dz, dzbar with int_E (i/2) dz ^ dzbar = 1, so int_E dz ^ dzbar = -2i.
    Wait: for real orientation on E^{2n}, int_A prod_{k=1}^{2n} ((i/2) dz_k ^ dzbar_k) = 1.
    An algebraic n-cycle on E^{2n}:
    Take the diagonal-type subvariety Z = {(z_1, ..., z_n, z_1, ..., z_n)}?
    Wait: on E^{2n} with signature (n,n), K acts as +i on first n factors and -i on last n factors!
    So V = span(dz_1, ..., dz_n, dzbar_{n+1}, ..., dzbar_{2n}),
       Vbar = span(dzbar_1, ..., dzbar_n, dz_{n+1}, ..., dz_{2n}).
    Look at the graph of complex conjugation? No, complex conjugation is anti-holomorphic!
    Look at the graph of an isomorphism E^n -> E^n:
      Z = {(z_1, ..., z_n, z_1, ..., z_n) : z_k in E} (holomorphic subvariety of dim n!).
    Let's compute [Z] in H^{2n}(A, C) and its Weil projection P[Z] and q(Z)!
    """
    print("=== EXPLICIT CM PRODUCT TEST: A = E^{2n} (K = Q(i), signature (n,n)) ===")
    for n in [2, 3]:
        # On A = E^{2n}, factor k has coordinates z_k.
        # Holomorphic subvariety Z = {z_{n+k} = z_k for k=1..n}.
        # In H^2(E x E), the diagonal Delta = {z_{n+k} = z_k} has class:
        # [Delta_k] = omega_k + omega_{n+k} - (i/2)*(dz_k ^ dzbar_{n+k} + dzbar_k ^ dz_{n+k})
        # Wait: let's check sign! For alpha = dz_k, beta = dzbar_k on E:
        # int_E (i/2) dz ^ dzbar = 1.
        # On E_1 x E_2, [Delta] satisfies int_{E_1 x E_2} [Delta] ^ (dz_1 ^ dzbar_2) = int_E dz ^ dzbar = -2i.
        # Check: ((i/2) dzbar_1 ^ dz_2) ^ (dz_1 ^ dzbar_2) = (i/2) (-dz_1 ^ dzbar_1) ^ (dz_2 ^ dzbar_2)
        # = -(i/2) * (-2i) * (-2i) ... let's compute carefully!
        # Let o_k = (i/2) dz_k ^ dzbar_k be the unit volume form on factor k (int_{E_k} o_k = 1).
        # Then dz_k ^ dzbar_k = -2i * o_k.
        # We want [Delta_k] in H^2(E_k x E_{n+k}) such that for any 2-form eta on E_k x E_{n+k},
        # int_{E_k x E_{n+k}} [Delta_k] ^ eta = int_{E} Delta_k^*(eta).
        # Let [Delta_k] = o_k + o_{n+k} + c1*(dz_k ^ dzbar_{n+k}) + c2*(dzbar_k ^ dz_{n+k}).
        # Test with eta = dz_k ^ dzbar_{n+k}:
        #   Delta_k^*(eta) = dz ^ dzbar = -2i * o. So RHS = -2i.
        #   LHS = c2 * int (dzbar_k ^ dz_{n+k}) ^ (dz_k ^ dzbar_{n+k})
        #       = c2 * int (-dz_k ^ dzbar_k) ^ (dz_{n+k} ^ dzbar_{n+k})
        #       = c2 * (-(-2i)) * (-2i) = c2 * (-4).
        #   So -4*c2 = -2i => c2 = i/2!
        # Test with eta = dzbar_k ^ dz_{n+k}:
        #   Delta_k^*(eta) = dzbar ^ dz = +2i * o. So RHS = +2i.
        #   LHS = c1 * int (dz_k ^ dzbar_{n+k}) ^ (dzbar_k ^ dz_{n+k})
        #       = c1 * int (dz_k ^ dzbar_k) ^ (-dz_{n+k} ^ dzbar_{n+k})
        #       = c1 * (-2i) * (+2i) = 4*c1.
        #   So 4*c1 = 2i => c1 = i/2!
        # WAIT: Check [Delta_k]^2 = 2 o_k o_{n+k} + 2*(i/2)^2 * (-dz_k^dzbar_k) ^ (dz_{n+k}^dzbar_{n+k})
        #   Wait: (dz_k ^ dzbar_{n+k}) ^ (dzbar_k ^ dz_{n+k}) = -(dz_k ^ dzbar_k) ^ (dz_{n+k} ^ dzbar_{n+k}) = -(-2i)(-2i) o_k o_{n+k} = +4 o_k o_{n+k}.
        #   So 2*(i/2)^2 * (4) = -2! Thus [Delta_k]^2 = (2 - 2) o_k o_{n+k} = 0!
        #   EXACT! Self-intersection of diagonal on E x E is chi(E) = 0!
        #
        # NOW LOOK AT WHICH BLOCK EACH TERM OF [Delta_k] LIES IN!
        # Recall: K acts as +i on factor k (1<=k<=n) and -i on factor n+k.
        # So dz_k in V, dzbar_{n+k} in V  ==>  dz_k ^ dzbar_{n+k} in Lambda^2 V !!
        # And dzbar_k in Vbar, dz_{n+k} in Vbar  ==>  dzbar_k ^ dz_{n+k} in Lambda^2 Vbar !!
        # While o_k, o_{n+k} in V \otimes Vbar!
        #
        # Therefore, for Z = Delta_1 x ... x Delta_n:
        # [Z] = prod_{k=1}^n [Delta_k].
        # Its projection to U_{2n} = Lambda^{2n} V is:
        #   u_Z = prod_{k=1}^n ((i/2) dz_k ^ dzbar_{n+k})!
        # Its projection to U_0 = Lambda^{2n} Vbar is:
        #   ubar_Z = prod_{k=1}^n ((i/2) dzbar_k ^ dz_{n+k})!
        # Let's compute int_A u_Z ^ ubar_Z!
        # For each k: ((i/2) dz_k ^ dzbar_{n+k}) ^ ((i/2) dzbar_k ^ dz_{n+k})
        #   = -(1/4) * (dz_k ^ dzbar_{n+k} ^ dzbar_k ^ dz_{n+k})
        #   = -(1/4) * (-(dz_k ^ dzbar_k) ^ (dz_{n+k} ^ dzbar_{n+k}))
        #   = +(1/4) * (-2i) * (-2i) * o_k ^ o_{n+k}
        #   = -1 * o_k ^ o_{n+k}!
        # Taking the product over k=1..n (all 4-forms commute!):
        #   int_A u_Z ^ ubar_Z = (-1)^n!
        # Therefore:
        #   int_A P[Z] ^ P[Z] = 2 * int_A u_Z ^ ubar_Z = 2 * (-1)^n!
        # And the signed norm q(Z) = (-1)^n * int_A P[Z] ^ P[Z] = (-1)^n * 2 * (-1)^n = +2 > 0!
        #
        # Now let's ALSO compute I_m = int_A [Z] ^ (a^m)^*[Z] directly for a = 2 + i,
        # and verify that (-1)^n * sum_{m=0}^n c_m * I_m == 2!
        a = 2 + I
        abar = 2 - I
        # On factor k (1<=k<=n), a^* acts as a on dz_k and abar on dzbar_k, so as |a|^2 on o_k.
        # On factor n+k, a^* acts as abar on dz_{n+k} and a on dzbar_{n+k}, so as |a|^2 on o_{n+k}.
        # Therefore (a^m)^* acts on [Delta_k] = (o_k + o_{n+k}) + (i/2) dz_k^dzbar_{n+k} + (i/2) dzbar_k^dz_{n+k}
        # by:
        #   |a|^{2m} (o_k + o_{n+k}) + a^{2m} (i/2) dz_k^dzbar_{n+k} + abar^{2m} (i/2) dzbar_k^dz_{n+k}.
        # So the intersection int_{E_k x E_{n+k}} [Delta_k] ^ (a^m)^*[Delta_k] is:
        #   2 * |a|^{2m} + (-1) * a^{2m} + (-1) * abar^{2m} = 2|a|^{2m} - a^{2m} - abar^{2m} = |a^m - abar^m|^2!
        # Wait: check m=0: 2 - 1 - 1 = 0 = [Delta_k]^2!
        # Check m=1, a=2+i: 2*5 - (3+4i) - (3-4i) = 10 - 6 = 4 = |2i|^2!
        # Since Z = Delta_1 x ... x Delta_n, I_m = (int [Delta_k] ^ (a^m)^*[Delta_k])^n!
        proj = build_weil_projector(n, a, name=f"Gaussian {2*n}-fold check")
        I_vals = []
        for m in range(n + 1):
            factor_m = sp.simplify(2 * (a*abar)**m - a**(2*m) - abar**(2*m))
            I_m = sp.simplify(factor_m**n)
            I_vals.append(I_m)
        q_from_formula = sp.simplify((-1)**n * sum(proj["c_coeffs"][m] * I_vals[m] for m in range(n + 1)))
        print(f"  Explicit CM E^{2*n} test (Z = Delta^n): I_0..I_{n} = {I_vals}")
        print(f"  Computed q(Z) = (-1)^{n} * sum c_m I_m = {q_from_formula} (expected 2)")
        assert q_from_formula == 2, f"Mismatch: {q_from_formula}"
        print(f"  VERIFIED! Gram det = {proj['gram_factor']} * 2^2 = {proj['gram_factor'] * 4}\n")

if __name__ == "__main__":
    # 1. Verify exact projectors for key cases
    res_g6 = build_weil_projector(3, 2 + I, "Gaussian Sixfold K=Q(i)")
    # Cross-check against verify_projector.py
    x = sp.symbols('x')
    D_orig = 930187500000000000
    F_orig = (-68381*x**6 + 3626326*x**5 + 27598945*x**4 - 56707735500*x**3
              + 12564289203125*x**2 - 2073948378906250*x + 317131927490234375)
    assert sp.simplify(res_g6["f"] - F_orig / D_orig) == 0, "Mismatch with verify_projector.py!"
    print(">>> Exact match with HodgeArchive/code/verify_projector.py confirmed! <<<\n")

    build_weil_projector(2, 2 + I, "Gaussian Fourfold K=Q(i)")
    omega = (-1 + sqrt(-3)) / 2
    build_weil_projector(2, 2 + omega, "Eisenstein Fourfold K=Q(sqrt(-3))")
    build_weil_projector(3, 3 + omega, "Eisenstein Sixfold K=Q(sqrt(-3)) [a=3+omega, norm 7]")
    build_weil_projector(2, 1 + sqrt(-2), "Q(sqrt(-2)) Fourfold")

    # 2. Explicit CM product test
    test_explicit_split_cm_product()
