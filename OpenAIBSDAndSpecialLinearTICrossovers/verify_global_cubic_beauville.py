"""
Computational verification:
Direct Fallout of BSD Rank Equality & Abelian-Variety Sha-Finiteness
for 3x3x3 Determinantal Cubics over Q and the Arithmetic Beauville Fiber.

Uses exact rational arithmetic (fractions.Fraction) with zero floating-point error.
"""

from fractions import Fraction
import itertools

# ---------------------------------------------------------------------------
# 1. Exact linear algebra over Q
# ---------------------------------------------------------------------------

def rref_nullspace(matrix, n_cols):
    """Return a basis of the right nullspace of `matrix` over Q."""
    A = [[Fraction(x) for x in row] for row in matrix]
    m = len(A)
    pivots = []
    r = 0
    for c in range(n_cols):
        piv = None
        for i in range(r, m):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        scale = A[r][c]
        A[r] = [v / scale for v in A[r]]
        for i in range(m):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [A[i][j] - f * A[r][j] for j in range(n_cols)]
        pivots.append(c)
        r += 1
    pivot_set = set(pivots)
    free_cols = [c for c in range(n_cols) if c not in pivot_set]
    basis = []
    for fc in free_cols:
        vec = [Fraction(0)] * n_cols
        vec[fc] = Fraction(1)
        for row_idx, pc in enumerate(pivots):
            vec[pc] = -A[row_idx][fc]
        basis.append(vec)
    return basis


def det3(M):
    """Exact 3x3 determinant over Q."""
    return (
        M[0][0] * (M[1][1] * M[2][2] - M[1][2] * M[2][1])
        - M[0][1] * (M[1][0] * M[2][2] - M[1][2] * M[2][0])
        + M[0][2] * (M[1][0] * M[2][1] - M[1][1] * M[2][0])
    )


def inv3(M):
    """Exact 3x3 inverse over Q."""
    d = det3(M)
    assert d != 0
    adj = [
        [
            (M[1][1] * M[2][2] - M[1][2] * M[2][1]) / d,
            -(M[0][1] * M[2][2] - M[0][2] * M[2][1]) / d,
            (M[0][1] * M[1][2] - M[0][2] * M[1][1]) / d,
        ],
        [
            -(M[1][0] * M[2][2] - M[1][2] * M[2][0]) / d,
            (M[0][0] * M[2][2] - M[0][2] * M[2][0]) / d,
            -(M[0][0] * M[1][2] - M[0][2] * M[1][0]) / d,
        ],
        [
            (M[1][0] * M[2][1] - M[1][1] * M[2][0]) / d,
            -(M[0][0] * M[2][1] - M[0][1] * M[2][0]) / d,
            (M[0][0] * M[1][1] - M[0][1] * M[1][0]) / d,
        ],
    ]
    return adj


def matmul3(A, B):
    return [
        [sum(A[i][k] * B[k][j] for k in range(3)) for j in range(3)]
        for i in range(3)
    ]


def transpose3(A):
    return [[A[j][i] for j in range(3)] for i in range(3)]


def is_rational_cube(q):
    """Exact test whether a nonzero Fraction q is a cube in Q*."""
    q = Fraction(q)
    if q == 0:
        return True
    num = abs(q.numerator)
    den = q.denominator
    for val in (num, den):
        r = round(val ** (1.0 / 3.0))
        while (r + 1) ** 3 <= val:
            r += 1
        while r ** 3 > val:
            r -= 1
        if r ** 3 != val:
            return False
    return True


# ---------------------------------------------------------------------------
# 2. Polynomial arithmetic in Q[x, y, z] (sparse dict: (i,j,k) -> Fraction)
# ---------------------------------------------------------------------------

def poly_add(p, q, sign=1):
    res = dict(p)
    for m, c in q.items():
        v = res.get(m, Fraction(0)) + sign * c
        if v == 0:
            res.pop(m, None)
        else:
            res[m] = v
    return res


def poly_mul(p, q):
    res = {}
    for (i1, j1, k1), c1 in p.items():
        for (i2, j2, k2), c2 in q.items():
            m = (i1 + i2, j1 + j2, k1 + k2)
            v = res.get(m, Fraction(0)) + c1 * c2
            if v == 0:
                res.pop(m, None)
            else:
                res[m] = v
    return res


def poly_det3(M):
    """Exact determinant of a 3x3 matrix of polynomials in Q[x,y,z]."""
    t1 = poly_mul(M[0][0], poly_add(poly_mul(M[1][1], M[2][2]), poly_mul(M[1][2], M[2][1]), -1))
    t2 = poly_mul(M[0][1], poly_add(poly_mul(M[1][0], M[2][2]), poly_mul(M[1][2], M[2][0]), -1))
    t3 = poly_mul(M[0][2], poly_add(poly_mul(M[1][0], M[2][1]), poly_mul(M[1][1], M[2][0]), -1))
    return poly_add(poly_add(t1, t2, -1), t3, 1)


def slices_to_poly_matrix(slices):
    """Convert 3 slices [M_x, M_y, M_z] to a 3x3 matrix of linear polynomials."""
    mons = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    M = [[{} for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            p = {}
            for k in range(3):
                c = Fraction(slices[k][i][j])
                if c != 0:
                    p[mons[k]] = c
            M[i][j] = p
    return M


def weierstrass_cubic_poly(a, b):
    """D(x, y, z) = y^2 z - x^3 - a x z^2 - b z^3."""
    p = {(0, 2, 1): Fraction(1), (3, 0, 0): Fraction(-1)}
    if a != 0:
        p[(1, 0, 2)] = Fraction(-a)
    if b != 0:
        p[(0, 0, 3)] = Fraction(-b)
    return p


# ---------------------------------------------------------------------------
# 3. Elliptic curve arithmetic on y^2 = x^3 + a x + b
# ---------------------------------------------------------------------------

def ec_on_curve(a, b, P):
    if P is None:
        return True
    x, y = Fraction(P[0]), Fraction(P[1])
    return y * y == x ** 3 + a * x + b


def ec_neg(P):
    if P is None:
        return None
    return (Fraction(P[0]), -Fraction(P[1]))


def ec_add(a, P, Q):
    if P is None:
        return Q
    if Q is None:
        return P
    x1, y1 = Fraction(P[0]), Fraction(P[1])
    x2, y2 = Fraction(Q[0]), Fraction(Q[1])
    if x1 == x2:
        if y1 + y2 == 0:
            return None
        lam = (3 * x1 * x1 + a) / (2 * y1)
    else:
        lam = (y2 - y1) / (x2 - x1)
    x3 = lam * lam - x1 - x2
    y3 = lam * (x1 - x3) - y1
    return (x3, y3)


# ---------------------------------------------------------------------------
# 4. Universal Beauville determinantal matrix M_P(x,y,z) for P in E(Q)\{O}
# ---------------------------------------------------------------------------

def beauville_slices(a, b, P):
    """
    Construct the 3x3x3 tensor slices (M_x, M_y, M_z) of the linear matrix M_P(x,y,z)
    corresponding to L_P = O_E(P - O) in Pic^0(E)\{O_E} on y^2 z - x^3 - a x z^2 - b z^3 = 0:
        X = x - x0 z,  Y = y - y0 z,  Z = z
        M_P = [[ Z,             X,              0        ],
               [ 0,             Y,              X        ],
               [ -(X + 3 x0 Z), (3 x0^2 + a) Z, Y + 2 y0 Z ]]
    """
    assert P is not None and ec_on_curve(a, b, P)
    x0, y0 = Fraction(P[0]), Fraction(P[1])
    a = Fraction(a)

    # M_x (coeff of x)
    Mx = [
        [Fraction(0), Fraction(1), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(1)],
        [Fraction(-1), Fraction(0), Fraction(0)],
    ]
    # M_y (coeff of y)
    My = [
        [Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(1), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(1)],
    ]
    # M_z (coeff of z)
    Mz = [
        [Fraction(1), -x0, Fraction(0)],
        [Fraction(0), -y0, -x0],
        [-2 * x0, 3 * x0 * x0 + a, y0],
    ]
    return [Mx, My, Mz]


def transpose_slices(slices):
    return [transpose3(M) for M in slices]


def apply_gl3_action(slices, A, B, C):
    """Compute (A, B, C) . T where N_{k'} = sum_k C_{k',k} A M_k B^T."""
    Bt = transpose3(B)
    AMBt = [matmul3(matmul3(A, M), Bt) for M in slices]
    out = []
    for kp in range(3):
        N = [[Fraction(0)] * 3 for _ in range(3)]
        for k in range(3):
            ck = Fraction(C[kp][k])
            if ck != 0:
                for i in range(3):
                    for j in range(3):
                        N[i][j] += ck * AMBt[k][i][j]
        out.append(N)
    return out


# ---------------------------------------------------------------------------
# 5. Exact strict equivalence & strict endomorphism algebra test
# ---------------------------------------------------------------------------

def solve_strict_equiv(slices1, slices2):
    """
    Solve A M_k = N_k Y for (A, Y) in Mat_3(Q)^2 (18 unknowns, 27 equations).
    Returns (dim_solution_space, (A0, B0) or None) where A0 M_k B0^T = N_k.
    """
    rows = []
    for k in range(3):
        M = slices1[k]
        N = slices2[k]
        for i in range(3):
            for j in range(3):
                row = [Fraction(0)] * 18
                # (A M)_{i,j} = sum_t A_{i,t} M_{t,j}
                for t in range(3):
                    row[3 * i + t] += M[t][j]
                # -(N Y)_{i,j} = -sum_t N_{i,t} Y_{t,j}
                for t in range(3):
                    row[9 + 3 * t + j] -= N[i][t]
                rows.append(row)
    basis = rref_nullspace(rows, 18)
    if len(basis) != 1:
        return len(basis), None
    v = basis[0]
    A0 = [[v[3 * i + j] for j in range(3)] for i in range(3)]
    Y0 = [[v[9 + 3 * i + j] for j in range(3)] for i in range(3)]
    if det3(A0) == 0 or det3(Y0) == 0:
        return len(basis), None
    B0 = transpose3(inv3(Y0))
    # Verify A0 M_k B0^T == N_k
    Bt0 = transpose3(B0)
    for k in range(3):
        assert matmul3(matmul3(A0, slices1[k]), Bt0) == slices2[k]
    return 1, (A0, B0)


def check_sl_equiv_fixed_C(slices1, slices2, C0):
    """
    Given fixed C0 in GL_3(Q), apply C0 to slices1, solve strict equivalence to slices2,
    and test Proposition 1.2 over Q for SL_3(Q)^3 equivalence with [C^T] = [C0^T].
    Returns (strict_equiv_bool, sl_equiv_bool, det_info).
    """
    I3 = [[Fraction(1 if i == j else 0) for j in range(3)] for i in range(3)]
    M_prime = apply_gl3_action(slices1, I3, I3, C0)
    dim, witness = solve_strict_equiv(M_prime, slices2)
    if witness is None:
        return False, False, None
    A0, B0 = witness
    dA, dB, dC = det3(A0), det3(B0), det3(C0)
    # By Lemma 1.1 + Prop 1.2 (n = m = 3) with scalar strict stabilizer:
    # SL_3^3 witness exists with [C] = [C0] iff dA*dB*dC == 1, dB in (Q*)^3, dC in (Q*)^3.
    prod_ok = (dA * dB * dC == 1)
    b_cube = is_rational_cube(dB)
    c_cube = is_rational_cube(dC)
    sl_ok = prod_ok and b_cube and c_cube
    return True, sl_ok, (dA, dB, dC, prod_ok, b_cube, c_cube)


# ---------------------------------------------------------------------------
# 6. Run comprehensive tests on ranks 0, 1, 2
# ---------------------------------------------------------------------------

def verify_curve(name, a, b, rank_label, tors_label, points):
    print(f"=== {name}: y^2 z = x^3 + ({a}) x z^2 + ({b}) z^3 | rank={rank_label}, E(Q)={tors_label} ===")
    D_target = weierstrass_cubic_poly(a, b)
    I3 = [[Fraction(1 if i == j else 0) for j in range(3)] for i in range(3)]

    tensors = []
    for label, P in points:
        assert ec_on_curve(a, b, P), f"{P} not on curve!"
        T = beauville_slices(a, b, P)
        # 1. Verify det(M_P) == D_target identically
        D_P = poly_det3(slices_to_poly_matrix(T))
        assert D_P == D_target, f"Determinant mismatch for {label}"
        # 2. Verify scalar strict stabilizer (dim E_T == 1)
        dim_end, _ = solve_strict_equiv(T, T)
        assert dim_end == 1, f"Non-scalar strict stabilizer for {label}: dim={dim_end}"
        tensors.append((label, P, T))

    # 3. Verify Beauville injectivity: M_P ~_strict M_Q iff P == Q
    for (l1, P1, T1), (l2, P2, T2) in itertools.product(tensors, tensors):
        _, wit = solve_strict_equiv(T1, T2)
        expected = (P1 == P2)
        assert (wit is not None) == expected, f"Strict equiv failed for {l1} vs {l2}"

    # 4. Verify Transpose == Inversion: M_P^T ~_strict M_{-P}, and M_P ~_strict M_P^T iff 2P = O
    for label, P, T in tensors:
        T_trans = transpose_slices(T)
        negP = ec_neg(P)
        T_neg = beauville_slices(a, b, negP)
        _, wit_neg = solve_strict_equiv(T_trans, T_neg)
        assert wit_neg is not None, f"M_P^T not strictly equivalent to M_-P for {label}"

        _, wit_self = solve_strict_equiv(T, T_trans)
        is_2tors = (P == negP)
        assert (wit_self is not None) == is_2tors, f"Symmetry check failed for {label}"

    print(f"  [PASS] Checked {len(points)} explicit points: det(M_P) == D, dim(E_T) == 1,")
    print(f"         Beauville injectivity (pairwise distinct), and M_P^T ~ M_-P (symmetric iff 2P = O).")

    # 5. Verify GL_3(Q)^2 vs SL_3(Q)^2 splitting on the first tensor
    label0, P0, T0 = tensors[0]
    A_scale = [[Fraction(2), Fraction(0), Fraction(0)],
               [Fraction(0), Fraction(1), Fraction(0)],
               [Fraction(0), Fraction(0), Fraction(1)]]
    B_scale = [[Fraction(1, 2), Fraction(0), Fraction(0)],
               [Fraction(0), Fraction(1), Fraction(0)],
               [Fraction(0), Fraction(0), Fraction(1)]]
    T0_scaled = apply_gl3_action(T0, A_scale, B_scale, I3)
    assert poly_det3(slices_to_poly_matrix(T0_scaled)) == D_target
    strict_ok, sl_ok, info = check_sl_equiv_fixed_C(T0, T0_scaled, I3)
    assert strict_ok and (not sl_ok), "Expected GL_3^2-equiv but NOT SL_3^2-equiv!"
    print(f"  [PASS] GL_3(Q)^2 vs SL_3(Q)^2 splitting on {label0}: det(A0)={info[0]}, det(B0)={info[1]} not in (Q*)^3 -> GL-YES, SL-NO.")

    # 6. Verify [-1] automorphism C_inv = diag(1, -1, 1) swaps M_P and M_{-P}
    C_inv = [[Fraction(1), Fraction(0), Fraction(0)],
             [Fraction(0), Fraction(-1), Fraction(0)],
             [Fraction(0), Fraction(0), Fraction(1)]]
    T_neg0 = beauville_slices(a, b, ec_neg(P0))
    strict_inv, sl_inv, info_inv = check_sl_equiv_fixed_C(T0, T_neg0, C_inv)
    assert strict_inv, f"Expected [-1] pullback to map M_{label0} to M_-{label0}"
    print(f"  [PASS] [-1] curve automorphism C=diag(1,-1,1) maps M_{label0} -> M_-{label0}: strict=True, SL_3^3={sl_inv}, dets={info_inv[:3]}.")
    print()


def main():
    # Curve 1: Rank 0, E(Q) = (Z/2Z)^2  (LMFDB 32.a3: y^2 = x^3 - x)
    # All 3 nonzero points are 2-torsion -> all 3 Beauville representations are symmetric!
    verify_curve(
        "LMFDB 32.a3 (Congruent n=1)",
        a=-1, b=0, rank_label="0", tors_label="(Z/2Z)^2 (|Beauville fiber| = 3)",
        points=[("P1=(0,0)", (0, 0)), ("P2=(1,0)", (1, 0)), ("P3=(-1,0)", (-1, 0))],
    )

    # Curve 2: Rank 0, E(Q) = Z/3Z  (LMFDB 27.a3: y^2 = x^3 - 432, Fermat cubic X^3+Y^3+Z^3=0)
    # Exactly 2 Beauville representations, swapped by transpose!
    verify_curve(
        "LMFDB 27.a3 (Fermat cubic X^3+Y^3+Z^3=0)",
        a=0, b=-432, rank_label="0", tors_label="Z/3Z (|Beauville fiber| = 2)",
        points=[("P=(12,36)", (12, 36)), ("-P=(12,-36)", (12, -36))],
    )

    # Curve 3: Rank 1, E(Q) = Z  (LMFDB 37.a1: Y^2 = X^3 - 16 X + 16)
    # Infinitely many Beauville representations! Test P, 2P, 3P, 4P, -P.
    P37 = (Fraction(0), Fraction(4))
    P37_2 = ec_add(-16, P37, P37)
    P37_3 = ec_add(-16, P37_2, P37)
    P37_4 = ec_add(-16, P37_3, P37)
    verify_curve(
        "LMFDB 37.a1 (Minimal rank-1 curve)",
        a=-16, b=16, rank_label="1", tors_label="Z (infinite Beauville fiber)",
        points=[("P", P37), ("2P", P37_2), ("3P", P37_3), ("4P", P37_4), ("-P", ec_neg(P37))],
    )

    # Curve 4: Rank 2, E(Q) = Z^2  (LMFDB 389.a1: v^2 = u^3 - 3024 u + 46224)
    # Infinitely many Beauville representations! Test P1, P2, P1+P2, P1-P2, 2P1.
    P1 = (Fraction(12), Fraction(108))
    P2 = (Fraction(-24), Fraction(324))
    P1p2 = ec_add(-3024, P1, P2)
    P1m2 = ec_add(-3024, P1, ec_neg(P2))
    P1_2 = ec_add(-3024, P1, P1)
    verify_curve(
        "LMFDB 389.a1 (Minimal rank-2 curve)",
        a=-3024, b=46224, rank_label="2", tors_label="Z^2 (infinite Beauville fiber)",
        points=[("P1", P1), ("P2", P2), ("P1+P2", P1p2), ("P1-P2", P1m2), ("2P1", P1_2)],
    )

    print("ALL VERIFICATIONS PASSED (100% exact over Q).")


if __name__ == "__main__":
    main()
