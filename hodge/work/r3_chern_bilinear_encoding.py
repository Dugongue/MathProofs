"""
Round 3 (Agent 4) Verification Script:
Ganz/Manin Bilinear Encoding of Chern-Character & Vector-Bundle Realizability.

Verifies:
  Part 1: Split rank-2 SL_2 bundle E = L_1 + L_1^{-1} squaring gate on X_m = (Bl_{p1,p2} P^2)^m.
  Part 2: Very ample complete-intersection c_2 = D_1 . D_2 multiplication gate on X_{2m} = S^{2m}
          via 2-cycle pairing Sigma_k = 2[S_{2k-1}] - [S_{2k}], plus Kleiman ampleness & boundedness
          of fixed-degree ample pairs.
  Part 3: Full-(c_1, c_2) decidability collapse on X_2 = S^2 via rank-1 Kunneth cross-term recovery.
  Part 4: Bogomolov discriminant on X_2 = S^2, Hodge Index Theorem obstruction against
          Lagrange-multiplier 3-fold cubics (M >= 2), and Schwarzenberger HRR congruence on P^3.
"""

import sympy as sp


def surface_dot(u, v):
    """Intersection pairing on S = Bl_{p1,p2} P^2 in basis (H, E1, E2) with diag(1, -1, -1)."""
    return u[0] * v[0] - u[1] * v[1] - u[2] * v[2]


def is_ample_S(D):
    """Kleiman ampleness on S = Bl_{p1,p2} P^2 for D = a*H + c1*E1 + c2*E2 (so b1=-c1, b2=-c2)."""
    a, c1, c2 = D
    b1, b2 = -c1, -c2
    return (b1 > 0) and (b2 > 0) and (a > b1 + b2)


def part1_split_rank2_squaring_gate():
    print("=" * 72)
    print("PART 1: Split Rank-2 Bundle E = L_1 (+) L_1^{-1} Squaring Gate on S^m")
    print("=" * 72)
    z, a = sp.symbols("z a", integer=True)
    # D1 on slice S_k in basis (H, E1, E2); D2 = -D1 so c1(E) = 0 (no parity constraint!)
    D1 = (z + 1, z - 1, 2 * a)
    D2 = (-D1[0], -D1[1], -D1[2])

    c1 = tuple(D1[i] + D2[i] for i in range(3))
    c2_slice = sp.expand(surface_dot(D1, D2))
    delta_slice = sp.expand(4 * c2_slice - surface_dot(c1, c1))

    assert c1 == (0, 0, 0), f"Expected c1=0, got {c1}"
    assert c2_slice == -4 * (z - a**2), f"Unexpected c2_slice: {c2_slice}"
    assert delta_slice == -16 * (z - a**2), f"Unexpected delta_slice: {delta_slice}"

    print(f"  D1_k = {D1},  D2_k = {D2}")
    print(f"  c1(E)_k = {c1}")
    print(f"  int_{{S_k}} c2(E)    = {c2_slice} = -4*(z - a^2)")
    print(f"  int_{{S_k}} Delta(E) = {delta_slice} (vanishes iff z = a^2; sits on Bogomolov wall!)")

    # Concrete check: encode w = x*y via 3 squaring gates s1=(x+y)^2, s2=x^2, s3=y^2, 2w = s1-s2-s3
    x_v, y_v = 5, 7
    s1, s2, s3 = (x_v + y_v) ** 2, x_v**2, y_v**2
    w_v = (s1 - s2 - s3) // 2
    for name, zv, av in [("s1=(x+y)^2", s1, x_v + y_v), ("s2=x^2", s2, x_v), ("s3=y^2", s3, y_v)]:
        val = int(c2_slice.subs({z: zv, a: av}))
        assert val == 0
    assert w_v == x_v * y_v == 35
    print(f"  Concrete 3-slice multiplication check: x={x_v}, y={y_v} -> w={w_v}, all slice c2 = 0. [OK]")


def part2_very_ample_complete_intersection():
    print("\n" + "=" * 72)
    print("PART 2: Very Ample Complete-Intersection c2 = D1 . D2 on X_{2m} = S^{2m}")
    print("=" * 72)
    x, y, z = sp.symbols("x y z", integer=True, positive=True)
    w = z + x + y

    # Slice 2k-1: D1 = (x+2)H - x E1 - E2, D2 = (y+2)H - E1 - y E2
    D1_a = (x + 2, -x, -1)
    D2_a = (y + 2, -1, -y)
    # Slice 2k:   D1 = (w+2)H - w E1 - E2, D2 = 3H - E1 - E2 = -K_S
    D1_b = (w + 2, -w, -1)
    D2_b = (3, -1, -1)

    c2_a = sp.expand(surface_dot(D1_a, D2_a))
    c2_b = sp.expand(surface_dot(D1_b, D2_b))
    # Pairing with algebraic 2-cycle Sigma_k = 2[S_{2k-1}] - [S_{2k}]
    sigma_pairing = sp.expand(2 * c2_a - c2_b)

    assert c2_a == x * y + x + y + 4
    assert c2_b == 2 * (z + x + y) + 5
    assert sigma_pairing == 2 * (x * y - z) + 3

    print(f"  int_{{S_{{2k-1}}}} D1.D2 = {c2_a}")
    print(f"  int_{{S_{{2k}}}}   D1.D2 = {c2_b}")
    print(f"  int_{{Sigma_k}}  D1.D2 = {sigma_pairing} = 2*(x*y - z) + 3")
    print("  => int_{Sigma_k} c2(E) = 3  <==>  x*y = z!")

    # Verify Kleiman ampleness for concrete positive integers (x,y,z) solving x*y=6, x+y=5
    sols = []
    for xv in range(1, 10):
        for yv in range(1, 10):
            zv = 6
            if xv + yv == 5:
                wv = zv + xv + yv
                d1a = (xv + 2, -xv, -1)
                d2a = (yv + 2, -1, -yv)
                d1b = (wv + 2, -wv, -1)
                d2b = (3, -1, -1)
                assert all(is_ample_S(d) for d in [d1a, d2a, d1b, d2b])
                pair_val = 2 * surface_dot(d1a, d2a) - surface_dot(d1b, d2b)
                if pair_val == 3:
                    sols.append((xv, yv))
    assert sols == [(2, 3), (3, 2)]
    print(f"  Concrete system (x*y=6, x+y=5) ample solutions: {sols} (all 4 slice divisors very ample). [OK]")

    # Verify finite-box boundedness for FIXED individual slice degree D1 . D2 = d_k with ample D1, D2
    B1, C1, p1, B2, C2, p2 = sp.symbols("B1 C1 p1 B2 C2 p2", integer=True, positive=True)
    D1_gen = (B1 + C1 + p1, -B1, -C1)
    D2_gen = (B2 + C2 + p2, -B2, -C2)
    dot_gen = sp.expand(surface_dot(D1_gen, D2_gen))
    # Every monomial has positive coefficient!
    poly = sp.Poly(dot_gen, B1, C1, p1, B2, C2, p2)
    assert all(c > 0 for c in poly.coeffs())
    print(f"  Ample fixed-degree identity: D1.D2 = {dot_gen}")
    print("  All coefficients strictly positive => fixed D1.D2 = d_k bounds every coordinate < d_k (FINITE!). [OK]")


def part3_full_c2_kunneth_collapse():
    print("\n" + "=" * 72)
    print("PART 3: Full (c1, c2) Collapse on X_2 = S^2 via Kunneth Cross-Term Matrix")
    print("=" * 72)
    # Take u = (u1, u2) on S^2 with u1, u2 nonzero
    u1_true = sp.Matrix([3, 1, 2])
    u2_true = sp.Matrix([5, 3, -4])
    d11 = int(surface_dot(u1_true, u1_true))
    d22 = int(surface_dot(u2_true, u2_true))
    M12 = 2 * (u1_true * u2_true.T)  # off-diagonal Kunneth block 2 u1 (x) u2

    assert M12.rank() == 1
    # Recover primitive vector in column space of M12/2
    half_M = M12 / 2
    # First nonzero column
    col = half_M[:, 0]
    g = sp.gcd(list(col))
    v1_prim = col / g
    # Any integer divisor d of all entries of half_M gives candidate u1 = +- d * v1_prim
    entry_gcd = sp.gcd(list(half_M))
    candidates = []
    for d in sp.divisors(int(entry_gcd)):
        for sgn in (1, -1):
            u1_cand = sgn * d * v1_prim
            # Solve u1_cand * u2_cand^T = half_M -> u2_cand = half_M^T * e_idx / u1_cand[idx]
            idx = next(i for i in range(3) if u1_cand[i] != 0)
            if all(half_M[idx, j] % u1_cand[idx] == 0 for j in range(3)):
                u2_cand = sp.Matrix([half_M[idx, j] // u1_cand[idx] for j in range(3)])
                if (
                    u1_cand * u2_cand.T == half_M
                    and int(surface_dot(u1_cand, u1_cand)) == d11
                    and int(surface_dot(u2_cand, u2_cand)) == d22
                ):
                    candidates.append((tuple(u1_cand), tuple(u2_cand)))
    expected = {(tuple(u1_true), tuple(u2_true)), (tuple(-u1_true), tuple(-u2_true))}
    assert set(candidates) == expected
    print(f"  M12 = 2 * u1 (x) u2 has rank {M12.rank()}; entry gcd(M12/2) = {entry_gcd}.")
    print(f"  Finite divisor search recovered exact solution pair +-u: {len(candidates)} solutions. [OK]")


def part4_bogomolov_hit_and_schwarzenberger():
    print("\n" + "=" * 72)
    print("PART 4: Bogomolov Discriminant, Hodge Index Obstruction & Schwarzenberger HRR")
    print("=" * 72)
    # 4A: Global Bogomolov integral on X_2 = S^2 for E = L1 (+) L1^{-1} with D1_k^2 = 0
    z1, a1, z2, a2 = sp.symbols("z1 a1 z2 a2", integer=True)
    D1_1 = (z1 + 1, z1 - 1, 2 * a1)
    D1_2 = (z2 + 1, z2 - 1, 2 * a2)
    K_minus = (3, -1, -1)  # ample -K_S on each factor
    # On X_2, H = (-K_{S1}) + (-K_{S2}), D1 = D1_1 + D1_2 with D1_k^2 = 0 (at z_k = a_k^2).
    # Delta(E) = -4 D1^2 = -8 D1_1 D1_2; H^2 = H1^2 + H2^2 + 2 H1 H2.
    # int_{X_2} Delta(E) . H^2 = -16 (D1_1 . H1)(D1_2 . H2)
    d1_dot_H1 = sp.expand(surface_dot(D1_1, K_minus))
    d2_dot_H2 = sp.expand(surface_dot(D1_2, K_minus))
    bogomolov_global = sp.expand(-16 * d1_dot_H1 * d2_dot_H2)
    print(f"  D1_1 . (-K_S) = {d1_dot_H1}")
    val_pos = int(bogomolov_global.subs({z1: 4, a1: 2, z2: 9, a2: 3}))
    assert val_pos < 0
    print(f"  Global Bogomolov int_{{X_2}} Delta(E).H^2 at (a1=2, a2=3): {val_pos} < 0 (unstable!). [OK]")

    # 4B: Hodge Index Theorem obstruction for 3-fold Lagrange-multiplier cubic F(y, lam) = sum lam_l Q_l(y)
    # Even for M = 2, n = 2: F = lam1*(y1^2 - y2^2) + lam2*(y1*y2)
    y1, y2, l1, l2 = sp.symbols("y1 y2 l1 l2", real=True)
    F = l1 * (y1**2 - y2**2) + l2 * (y1 * y2)
    H_F = sp.hessian(F, (y1, y2, l1, l2))
    # Evaluate at a generic point (y1=1, y2=2, l1=3, l2=1)
    H_num = H_F.subs({y1: 1, y2: 2, l1: 3, l2: 1})
    eigs = [complex(e).real for e in H_num.eigenvals().keys()]
    pos_eigs = sum(1 for e in eigs if e > 1e-9)
    neg_eigs = sum(1 for e in eigs if e < -1e-9)
    assert pos_eigs >= 2 and neg_eigs >= 2
    print(f"  Lagrange-multiplier cubic (M=2, n=2) Hessian signature: ({pos_eigs}, {neg_eigs}) != (1, 3)!")
    print("  => Violates Hodge Index Theorem (max isotropic dim <= 1 for signature (1, rho-1)). [OK]")

    # 4C: Schwarzenberger congruence on P^3 via Hirzebruch-Riemann-Roch for rank-2 bundle
    c1_s, c2_s = sp.symbols("c1 c2", integer=True)
    # chi(P^3, E) = int_{P^3} (2 + c1 h + (c1^2/2 - c2) h^2 + (c1^3 - 3 c1 c2)/6 h^3) * (1 + 2h + 11/6 h^2 + h^3)
    chi_P3 = sp.expand(
        (c1_s**3 - 3 * c1_s * c2_s) / 6
        + 2 * (c1_s**2 / 2 - c2_s)
        + sp.Rational(11, 6) * c1_s
        + 2
    )
    # Check chi_P3 in Z iff c1*c2 is even over all residues mod 6
    for r1 in range(6):
        for r2 in range(6):
            val = chi_P3.subs({c1_s: r1, c2_s: r2})
            is_int = val.is_integer
            assert is_int == ((r1 * r2) % 2 == 0)
    print(f"  HRR on P^3: chi(E) = {chi_P3}")
    print("  Verified over all (c1, c2) mod 6: chi(E) in Z <==> c1*c2 = 0 (mod 2). [OK]")


if __name__ == "__main__":
    part1_split_rank2_squaring_gate()
    part2_very_ample_complete_intersection()
    part3_full_c2_kunneth_collapse()
    part4_bogomolov_hit_and_schwarzenberger()
    print("\nALL VERIFICATIONS PASSED SUCCESSFULLY.")
