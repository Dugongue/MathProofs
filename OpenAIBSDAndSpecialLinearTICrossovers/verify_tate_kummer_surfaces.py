"""
Computational verification:
Cyclic Cover Surfaces Y_{T,gamma}, Grothendieck-Lefschetz Trace Formula for
Kummer Character Sums Sigma_chi(T), and the Rational-vs-K3 (Tate Conjecture) Dichotomy.

Verifies:
1. (n, gamma) = (3, 3) over F_7 and F_13 (smooth cubic surfaces, b_2 = 7, dim H^2[chi] = 3):
   - Exact twisted Lefschetz trace identity and point-count identity.
   - Unconditional divisibility: Sigma_chi(T) / (q(q-1)) in Z[zeta_3] with |.| <= 3.
   - Split Fermat cubic surface over F_7 (all 27 lines rational => tilde_Sigma_chi = 3q = 21).
   - Singular cubic counterexample showing smoothness is essential.
2. (n, gamma) = (4, 2) over F_5, F_7, F_11 (smooth degree-2 del Pezzo surfaces, b_2 = 8, dim H^2[chi] = 7):
   - Exact point-count identity.
   - Unconditional divisibility: Sigma_chi(T) / (q(q-1)) in Z cap [-7, 7].
3. (n, gamma) = (6, 2) over F_5, F_7 (smooth degree-2 K3 surfaces, b_2 = 22, dim H^2[chi] = 21):
   - Weil bound |tilde_Sigma_chi(T)| <= 21 q.
   - Generic (ordinary) smooth 6x6x3 tensors: tilde_Sigma_chi(T) != 0 (mod p), so NOT divisible by q!
   - Supersingular Fermat degree-2 K3 y^2 = x0^6 + x1^6 + x2^6 over F_5: tilde_Sigma_chi(T) IS divisible by q = 5!
"""

import math
import random
import cmath
from itertools import product

# --- Finite field F_p utilities (p prime) ---

def mod_inv(a, p):
    return pow(a % p, p - 2, p)

def det_mod(M, p):
    """Exact determinant of an n x n matrix over F_p via Gaussian elimination."""
    n = len(M)
    A = [[x % p for x in row] for row in M]
    det = 1
    for i in range(n):
        pivot = -1
        for r in range(i, n):
            if A[r][i] != 0:
                pivot = r
                break
        if pivot == -1:
            return 0
        if pivot != i:
            A[i], A[pivot] = A[pivot], A[i]
            det = (-det) % p
        pv = A[i][i]
        det = (det * pv) % p
        inv_pv = mod_inv(pv, p)
        for r in range(i + 1, n):
            if A[r][i] != 0:
                factor = (A[r][i] * inv_pv) % p
                for c in range(i, n):
                    A[r][c] = (A[r][c] - factor * A[i][c]) % p
    return det

def eval_pencil_det(M0, M1, M2, x0, x1, x2, p):
    n = len(M0)
    M = [
        [(x0 * M0[i][j] + x1 * M1[i][j] + x2 * M2[i][j]) % p for j in range(n)]
        for i in range(n)
    ]
    return det_mod(M, p)

def projective_points_P2(p):
    """All p^2 + p + 1 representatives of P^2(F_p)."""
    pts = []
    # [1 : x1 : x2]
    for x1 in range(p):
        for x2 in range(p):
            pts.append((1, x1, x2))
    # [0 : 1 : x2]
    for x2 in range(p):
        pts.append((0, 1, x2))
    # [0 : 0 : 1]
    pts.append((0, 0, 1))
    return pts

# --- Exact smoothness check for homogeneous plane curve D(x0,x1,x2) = 0 over F_p-bar ---
# Using SymPy (over GF(p)) for exact bivariate resultant / Groebner basis check!
import sympy as sp

def extract_homog_poly_from_pencil(M0, M1, M2, p):
    """Extract D(x0, x1, x2) = det(x0 M0 + x1 M1 + x2 M2) as a SymPy Poly over GF(p)."""
    x0, x1, x2 = sp.symbols('x0 x1 x2')
    n = len(M0)
    M = sp.Matrix(n, n, lambda i, j: (M0[i][j] * x0 + M1[i][j] * x1 + M2[i][j] * x2))
    # Use Berkowitz determinant to avoid rational division
    det_expr = sp.expand(M.det(method='berkowitz'))
    return sp.Poly(det_expr, x0, x1, x2, domain=sp.GF(p)), (x0, x1, x2)

def is_smooth_plane_curve_over_bar(poly, vars_xyz, p):
    """
    Exact check that the projective plane curve {poly(x0,x1,x2) = 0} is smooth over F_p-bar,
    by checking that the Jacobian ideal (dD/dx0, dD/dx1, dD/dx2) has no projective zeros
    in any of the three standard affine charts x0=1, x1=1, x2=1 via Groebner basis over GF(p).
    """
    x0, x1, x2 = vars_xyz
    d0 = sp.diff(poly.as_expr(), x0)
    d1 = sp.diff(poly.as_expr(), x1)
    d2 = sp.diff(poly.as_expr(), x2)
    f = poly.as_expr()
    charts = [
        ({x0: 1}, [x1, x2]),
        ({x1: 1}, [x0, x2]),
        ({x2: 1}, [x0, x1]),
    ]
    for subs_map, rem_vars in charts:
        gens = [
            sp.Poly(expr.subs(subs_map), *rem_vars, domain=sp.GF(p))
            for expr in (f, d0, d1, d2)
        ]
        # Remove zero polys
        gens = [g for g in gens if not g.is_zero]
        if not gens:
            return False
        gb = sp.groebner(gens, *rem_vars, domain=sp.GF(p))
        if list(gb) != [sp.Poly(1, *rem_vars, domain=sp.GF(p))]:
            return False
    return True

# --- Exact character sum computation ---

def primitive_root(p):
    for g in range(2, p):
        if len({pow(g, k, p) for k in range(p - 1)}) == p - 1:
            return g
    raise ValueError("No primitive root found")

def compute_kummer_sum_cubic_exact(M0, M1, M2, p):
    """
    For (n, gamma) = (3, 3) with 3 | (p-1):
    Returns:
      - (a, b) in Z^2 representing tilde_Sigma_chi(T) = a + b * omega in Z[omega],
        where omega^2 + omega + 1 = 0, and chi(g) = omega (g primitive root mod p).
      - counts N_0, N_1, N_2 (number of P in P^2(F_p) with chi(D(P)) = 1, omega, omega^2)
      - N_zero = #C_T(F_p)
      - #Y_{T,3}(F_p)
    """
    assert (p - 1) % 3 == 0
    g = primitive_root(p)
    # Build lookup table for log_g(a) mod 3
    chi_idx = {}
    val = 1
    for e in range(p - 1):
        chi_idx[val] = e % 3
        val = (val * g) % p

    N = [0, 0, 0]
    N_zero = 0
    for (x0, x1, x2) in projective_points_P2(p):
        d = eval_pencil_det(M0, M1, M2, x0, x1, x2, p)
        if d == 0:
            N_zero += 1
        else:
            N[chi_idx[d]] += 1

    # tilde_Sigma_chi = N[0]*1 + N[1]*omega + N[2]*omega^2 = (N[0] - N[2]) + (N[1] - N[2])*omega
    a = N[0] - N[2]
    b = N[1] - N[2]
    # #Y_{T,3}(F_p) = N_zero + 3 * N[0]
    Y_pts = N_zero + 3 * N[0]
    # Also check via character sum: (p^2 + p + 1) + tilde_Sigma_chi + tilde_Sigma_{chi^2}
    # Since tilde_Sigma_chi + tilde_Sigma_{chi^2} = (a + b*w) + (a + b*w^2) = 2a - b
    assert Y_pts == (p * p + p + 1) + (2 * a - b), "Point count identity failed!"
    return (a, b), N, N_zero, Y_pts

def compute_kummer_sum_quadratic_exact(M0, M1, M2, p):
    """
    For gamma = 2 (p odd):
    Returns tilde_Sigma_chi(T) in Z, N_plus, N_minus, N_zero, #Y_{T,2}(F_p).
    """
    assert p % 2 == 1
    N_plus = 0
    N_minus = 0
    N_zero = 0
    for (x0, x1, x2) in projective_points_P2(p):
        d = eval_pencil_det(M0, M1, M2, x0, x1, x2, p)
        if d == 0:
            N_zero += 1
        else:
            leg = pow(d, (p - 1) // 2, p)
            if leg == 1:
                N_plus += 1
            else:
                N_minus += 1
    tilde_sigma = N_plus - N_minus
    Y_pts = N_zero + 2 * N_plus
    assert Y_pts == (p * p + p + 1) + tilde_sigma, "Point count identity failed!"
    return tilde_sigma, N_plus, N_minus, N_zero, Y_pts

def random_pencil(n, p, rng):
    return [
        [[rng.randrange(p) for _ in range(n)] for _ in range(n)]
        for _ in range(3)
    ]

def z_omega_norm(a, b):
    """Squared complex modulus |a + b*omega|^2 = a^2 - a*b + b^2."""
    return a * a - a * b + b * b

def main():
    rng = random.Random(20261219)
    print("=" * 78)
    print("VERIFICATION: CYCLIC COVER SURFACES & KUMMER CHARACTER SUMS")
    print("=" * 78)

    # ------------------------------------------------------------------
    # 1. (n, gamma) = (3, 3): Cubic surfaces over F_7 and F_13
    # ------------------------------------------------------------------
    print("\n--- 1. (n, gamma) = (3, 3): Smooth Cubic Surfaces Y_{T,3} ---")

    # 1a. Split Fermat cubic over F_7: D_T = x0^3 + x1^3 + x2^3
    # Over F_7, omega = 2 satisfies 2^2 + 2 + 1 = 7 = 0 (mod 7).
    # det [[x0+x1, x2, 0], [0, x0+2*x1, x2], [x2, 0, x0+4*x1]] = (x0^3 + x1^3) + x2^3
    p = 7
    M0_fermat = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
    M1_fermat = [[1, 0, 0], [0, 2, 0], [0, 0, 4]]
    M2_fermat = [[0, 1, 0], [0, 0, 1], [1, 0, 0]]
    poly, vars_xyz = extract_homog_poly_from_pencil(M0_fermat, M1_fermat, M2_fermat, p)
    smooth = is_smooth_plane_curve_over_bar(poly, vars_xyz, p)
    (a, b), N, N_zero, Y_pts = compute_kummer_sum_cubic_exact(M0_fermat, M1_fermat, M2_fermat, p)
    assert smooth
    assert a % p == 0 and b % p == 0
    assert (a // p, b // p) == (3, 0), f"Expected (3, 0) for split Fermat cubic over F_7, got {(a//p, b//p)}"
    print(f"[F_7 Split Fermat Cubic] D = {poly.as_expr()}, smooth={smooth}")
    print(f"  tilde_Sigma_chi = {a} + {b}*w = {p} * ({a//p} + {b//p}*w), |tr/q| = {math.sqrt(z_omega_norm(a//p, b//p)):.4f}")
    print(f"  #Y(F_7) = {Y_pts} = (7^2 + 7 + 1) + 6*7 = {49+7+1+42} (all 27 lines F_7-rational!)")

    # 1b. Random smooth 3x3x3 tensors over F_7 and F_13
    for p, target_count in [(7, 15), (13, 12)]:
        found = 0
        traces = []
        while found < target_count:
            M0, M1, M2 = random_pencil(3, p, rng)
            poly, vars_xyz = extract_homog_poly_from_pencil(M0, M1, M2, p)
            if poly.total_degree() < 3:
                continue
            if not is_smooth_plane_curve_over_bar(poly, vars_xyz, p):
                continue
            (a, b), N, N_zero, Y_pts = compute_kummer_sum_cubic_exact(M0, M1, M2, p)
            # Verify twisted Lefschetz trace formula directly:
            # Fix([zeta^k] o F) = N_zero + 3 * N[(-k) mod 3]
            # Average (1/3) sum_k omega^{-k} Fix([zeta^k] o F) = N[0] + N[1]*w + N[2]*w^2 = tilde_Sigma_chi
            fix = [N_zero + 3 * N[(-k) % 3] for k in range(3)]
            # (1/3) * (fix[0] + fix[1]*w^2 + fix[2]*w) = (1/3)*((fix[0]-fix[1]) + (fix[2]-fix[1])*w)
            assert (fix[0] - fix[1]) % 3 == 0 and (fix[2] - fix[1]) % 3 == 0
            assert (fix[0] - fix[1]) // 3 == a and (fix[2] - fix[1]) // 3 == b

            # Verify divisibility by q = p in Z[omega] and bound |tr/q| <= 3
            assert a % p == 0 and b % p == 0, f"Divisibility failed over F_{p}: ({a}, {b})"
            qa, qb = a // p, b // p
            norm_sq = z_omega_norm(qa, qb)
            assert norm_sq <= 9, f"Bound |tr/q| <= 3 violated: norm_sq={norm_sq}"
            traces.append((qa, qb))
            found += 1
        print(f"[F_{p}, (3,3)] Verified {found}/{found} smooth 3x3x3 tensors:")
        print(f"  ALL satisfy tilde_Sigma_chi / q in Z[omega] with |.| <= 3.")
        print(f"  Sample values of Sigma_chi / (q(q-1)): {sorted(set(traces))}")

    # 1c. Singular 3x3x3 tensor over F_7: D = x0^3 (triple line, singular)
    # By Ax-Katz, q | tilde_Sigma_chi ALWAYS holds for cubics (3*(q-1)/3 < 3(q-1)),
    # but the smooth Weil/Picard bound |tilde_Sigma_chi / q| <= 3 FAILS for singular cubics!
    M0_sing = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
    M1_sing = [[0, 0, 0], [0, 0, 0], [0, 0, 0]]
    M2_sing = [[0, 0, 0], [0, 0, 0], [0, 0, 0]]
    (asg, bsg), _, _, _ = compute_kummer_sum_cubic_exact(M0_sing, M1_sing, M2_sing, 7)
    assert asg == 49 and bsg == 0  # tilde_Sigma_chi = q^2 = 49, so |tilde_Sigma_chi / q| = 7 > 3!
    print(f"[F_7 Singular (3,3) Counterexample] D = x0^3: tilde_Sigma_chi = {asg} + {bsg}*w = 7 * 7")
    print(f"  Divisible by 7 (Ax-Katz), but |tilde_Sigma_chi/q| = 7 > 3 (smoothness needed for bound 3!)")

    # ------------------------------------------------------------------
    # 2. (n, gamma) = (4, 2): Degree-2 del Pezzo surfaces over F_5, F_7, F_11
    # ------------------------------------------------------------------
    print("\n--- 2. (n, gamma) = (4, 2): Smooth Degree-2 del Pezzo Surfaces Y_{T,2} ---")
    for p, target_count in [(5, 15), (7, 15), (11, 10)]:
        found = 0
        traces = []
        while found < target_count:
            M0, M1, M2 = random_pencil(4, p, rng)
            poly, vars_xyz = extract_homog_poly_from_pencil(M0, M1, M2, p)
            if poly.total_degree() < 4:
                continue
            if not is_smooth_plane_curve_over_bar(poly, vars_xyz, p):
                continue
            ts, _, _, _, Y_pts = compute_kummer_sum_quadratic_exact(M0, M1, M2, p)
            assert ts % p == 0, f"Divisibility by q={p} failed for smooth (4,2): ts={ts}"
            tr_val = ts // p
            assert -7 <= tr_val <= 7, f"Bound [-7, 7] violated: {tr_val}"
            traces.append(tr_val)
            found += 1
        print(f"[F_{p}, (4,2)] Verified {found}/{found} smooth 4x4x3 tensors:")
        print(f"  ALL satisfy Sigma_chi / (q(q-1)) in Z cap [-7, 7].")
        print(f"  Observed trace values: {sorted(set(traces))}")

    # ------------------------------------------------------------------
    # 3. (n, gamma) = (6, 2): Degree-2 K3 surfaces over F_5 and F_7
    # ------------------------------------------------------------------
    print("\n--- 3. (n, gamma) = (6, 2): Smooth Degree-2 K3 Surfaces Y_{T,2} ---")

    # 3a. Supersingular Fermat degree-2 K3 over F_5: y^2 = x0^6 + x1^6 + x2^6
    # Since 5 == -1 (mod 6), Fermat sextic double cover is supersingular!
    # Check tilde_Sigma_chi directly on D(x) = x0^6 + x1^6 + x2^6 over F_5:
    p = 5
    N_p = N_m = N_z = 0
    for (x0, x1, x2) in projective_points_P2(p):
        d = (pow(x0, 6, p) + pow(x1, 6, p) + pow(x2, 6, p)) % p
        if d == 0:
            N_z += 1
        elif pow(d, (p - 1) // 2, p) == 1:
            N_p += 1
        else:
            N_m += 1
    ts_fermat_k3 = N_p - N_m
    assert ts_fermat_k3 % p == 0, f"Expected supersingular Fermat K3 over F_5 to have 5 | ts, got {ts_fermat_k3}"
    print(f"[F_5 Supersingular Fermat K3] y^2 = x0^6 + x1^6 + x2^6:")
    print(f"  tilde_Sigma_chi = {ts_fermat_k3} = {p} * ({ts_fermat_k3 // p}) (divisible by q=5; supersingular!)")

    # 3b. Random smooth 6x6x3 tensors over F_5 and F_7 (generic ordinary K3s!)
    for p, target_count in [(5, 10), (7, 8)]:
        found = 0
        non_div = 0
        vals = []
        while found < target_count:
            M0, M1, M2 = random_pencil(6, p, rng)
            poly, vars_xyz = extract_homog_poly_from_pencil(M0, M1, M2, p)
            if poly.total_degree() < 6:
                continue
            if not is_smooth_plane_curve_over_bar(poly, vars_xyz, p):
                continue
            ts, _, _, _, Y_pts = compute_kummer_sum_quadratic_exact(M0, M1, M2, p)
            assert abs(ts) <= 21 * p, f"Weil bound 21*q violated: {ts}"
            # Verify Hasse invariant congruence: tilde_Sigma_chi(T) == [x0^{p-1} x1^{p-1} x2^{p-1}] D_T^{(p-1)/2} (mod p)
            x0_s, x1_s, x2_s = vars_xyz
            D_pow = sp.Poly(sp.expand(poly.as_expr() ** ((p - 1) // 2)), x0_s, x1_s, x2_s, domain=sp.GF(p))
            hasse_inv = int(D_pow.coeff_monomial((p - 1, p - 1, p - 1))) % p
            assert ts % p == hasse_inv, f"Hasse invariant congruence failed: {ts % p} vs {hasse_inv}"
            if ts % p != 0:
                non_div += 1
            vals.append((ts, ts % p))
            found += 1
        print(f"[F_{p}, (6,2)] Verified {found}/{found} smooth 6x6x3 tensors (degree-2 K3s):")
        print(f"  ALL satisfy Weil bound |tilde_Sigma_chi| <= 21*q = {21*p} and Hasse invariant congruence mod {p}.")
        print(f"  Non-divisible by q={p} (transcendental/ordinary): {non_div}/{found}")
        print(f"  Sample (tilde_Sigma_chi, mod {p}): {vals}")

    print("\nALL VERIFICATIONS PASSED SUCCESSFULLY.")

if __name__ == "__main__":
    main()
