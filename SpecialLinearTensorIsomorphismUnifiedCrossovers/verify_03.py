"""
Computational verification suite for TI vs TI_SL crossover theorems and audit checks.
Verifies:
  1. Triple-Pfaffian orientation identities, radical property, F3 sign behavior, and exact rank probability.
  2. Formal polynomial degree <= n+1 semi-invariant obstruction over odd characteristic.
  3. Universal linear-envelope collapse of the scalar torus over F_q (q > 2) and SL_n span.
  4. Constant-size normal-syndrome determining probes stabilizer rigidity.
  5. Local-width vs determinant-active flag separation (Jordan block).
  6. Character-active width collapse, binary residual F=(B+L)/L, and attribute-algebra SAT reduction.
  7. Exact character-interface cut rank over multiple fields and SVD Frobenius lower bound.
  8. Exact synchronization (abelian + exhaustive nonabelian S_4), simultaneous gluing,
     exact charged simultaneous gluing (with charge-cancelling separation example), and
     multi-fibre linear kernel certificate (with single-fibre counterexample).
"""

import itertools
import math
import random
from fractions import Fraction


# ---------------------------------------------------------------------------
# Basic finite-field and linear algebra helpers
# ---------------------------------------------------------------------------

def mat_mul_mod(A, B, p):
    n, m, k = len(A), len(B[0]), len(B)
    return [[sum(A[i][t] * B[t][j] for t in range(k)) % p for j in range(m)] for i in range(n)]


def mat_transpose(A):
    return [list(row) for row in zip(*A)]


def det_mod(M, p):
    n = len(M)
    A = [row[:] for row in M]
    det = 1
    for col in range(n):
        piv = None
        for r in range(col, n):
            if A[r][col] % p != 0:
                piv = r
                break
        if piv is None:
            return 0
        if piv != col:
            A[col], A[piv] = A[piv], A[col]
            det = (-det) % p
        val = A[col][col] % p
        det = (det * val) % p
        inv = pow(val, p - 2, p)
        for r in range(col + 1, n):
            factor = (A[r][col] * inv) % p
            if factor:
                for c in range(col, n):
                    A[r][c] = (A[r][c] - factor * A[col][c]) % p
    return det % p


def mat_inv_mod(M, p):
    n = len(M)
    A = [row[:] + [1 if i == j else 0 for j in range(n)] for i, row in enumerate(M)]
    for col in range(n):
        piv = None
        for r in range(col, n):
            if A[r][col] % p != 0:
                piv = r
                break
        if piv is None:
            raise ValueError("Singular matrix")
        if piv != col:
            A[col], A[piv] = A[piv], A[col]
        inv = pow(A[col][col] % p, p - 2, p)
        A[col] = [(x * inv) % p for x in A[col]]
        for r in range(n):
            if r != col and A[r][col] % p != 0:
                factor = A[r][col] % p
                A[r] = [(A[r][c] - factor * A[col][c]) % p for c in range(2 * n)]
    return [row[n:] for row in A]


def rank_mod(M, p):
    if not M or not M[0]:
        return 0
    A = [[x % p for x in row] for row in M]
    rows, cols = len(A), len(A[0])
    r = 0
    for c in range(cols):
        piv = None
        for i in range(r, rows):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = pow(A[r][c], p - 2, p)
        A[r] = [(x * inv) % p for x in A[r]]
        for i in range(rows):
            if i != r and A[i][c] != 0:
                factor = A[i][c]
                A[i] = [(A[i][j] - factor * A[r][j]) % p for j in range(cols)]
        r += 1
    return r


def rank_rational(M):
    if not M or not M[0]:
        return 0
    A = [[Fraction(x) for x in row] for row in M]
    rows, cols = len(A), len(A[0])
    r = 0
    for c in range(cols):
        piv = None
        for i in range(r, rows):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = 1 / A[r][c]
        A[r] = [x * inv for x in A[r]]
        for i in range(rows):
            if i != r and A[i][c] != 0:
                factor = A[i][c]
                A[i] = [A[i][j] - factor * A[r][j] for j in range(cols)]
        r += 1
    return r


def pfaffian_mod(J, p):
    """Exact Pfaffian of an even-sized skew-symmetric matrix over F_p."""
    n = len(J)
    if n == 0:
        return 1
    if n % 2 == 1:
        return 0
    if n == 2:
        return J[0][1] % p
    total = 0
    for j in range(1, n):
        entry = J[0][j] % p
        if entry == 0:
            continue
        sub = [
            [J[r][c] for c in range(1, n) if c != j]
            for r in range(1, n) if r != j
        ]
        sign = 1 if (j - 1) % 2 == 0 else -1
        total = (total + sign * entry * pfaffian_mod(sub, p)) % p
    return total % p


def pfaffian_cofactor_vec(J, p):
    """For odd n, p_i(J) = (-1)^i Pf(J with row/col i deleted) (0-indexed)."""
    n = len(J)
    assert n % 2 == 1
    vec = []
    for i in range(n):
        sub = [
            [J[r][c] for c in range(n) if c != i]
            for r in range(n) if r != i
        ]
        sign = 1 if i % 2 == 0 else -1
        vec.append((sign * pfaffian_mod(sub, p)) % p)
    return vec


# ---------------------------------------------------------------------------
# 1. Triple-Pfaffian orientation
# ---------------------------------------------------------------------------

def test_triple_pfaffian():
    rng = random.Random(42)
    for p in (3, 5):
        for n in (3, 5):
            m = (n - 1) // 2
            for _ in range(15):
                # Random skew-symmetric J
                J = [[0] * n for _ in range(n)]
                for i in range(n):
                    for j in range(i + 1, n):
                        v = rng.randrange(p)
                        J[i][j] = v
                        J[j][i] = (-v) % p
                pv = pfaffian_cofactor_vec(J, p)
                # Radical property: J * p(J) == 0
                Jp = [sum(J[i][j] * pv[j] for j in range(n)) % p for i in range(n)]
                assert all(x == 0 for x in Jp), "p(J) must lie in radical of J"
                # Nonzero iff rank == n - 1
                rk = rank_mod(J, p)
                assert (any(x != 0 for x in pv)) == (rk == n - 1), "Nonzero iff maximal rank"
                # Congruence identity: p(A J A^T) == det(A) A^{-T} p(J)
                while True:
                    A = [[rng.randrange(p) for _ in range(n)] for _ in range(n)]
                    d = det_mod(A, p)
                    if d != 0:
                        break
                AJA = mat_mul_mod(mat_mul_mod(A, J, p), mat_transpose(A), p)
                lhs = pfaffian_cofactor_vec(AJA, p)
                AinvT = mat_transpose(mat_inv_mod(A, p))
                rhs = [(d * sum(AinvT[i][j] * pv[j] for j in range(n))) % p for i in range(n)]
                assert lhs == rhs, f"Pfaffian congruence failed for p={p}, n={n}"
                # Projective scaling: p(lam * J) == lam^m * p(J)
                lam = p - 1  # -1 mod p
                lamJ = [[(lam * x) % p for x in row] for row in J]
                plam = pfaffian_cofactor_vec(lamJ, p)
                expected = [(pow(lam, m, p) * x) % p for x in pv]
                assert plam == expected, "Projective scaling mismatch"
                if p == 3 and n == 5:
                    assert plam == pv, "Over F_3, n=5=1 mod 4 must be sign-invariant"
                if p == 3 and n == 3 and any(x != 0 for x in pv):
                    assert plam == [(-x) % 3 for x in pv] and plam != pv

    # Exact maximal-rank probability check by exhaustive enumeration
    for q, n in [(2, 3), (3, 3), (2, 5)]:
        m = (n - 1) // 2
        num_vars = n * (n - 1) // 2
        total = q ** num_vars
        max_rk_count = 0
        for vals in itertools.product(range(q), repeat=num_vars):
            J = [[0] * n for _ in range(n)]
            idx = 0
            for i in range(n):
                for j in range(i + 1, n):
                    v = vals[idx]
                    idx += 1
                    J[i][j] = v
                    J[j][i] = (-v) % q
            if rank_mod(J, q) == n - 1:
                max_rk_count += 1
        exact_prob = Fraction(max_rk_count, total)
        formula = Fraction(1, 1)
        for j in range(1, m + 1):
            formula *= (1 - Fraction(1, q ** (2 * j + 1)))
        assert exact_prob == formula, f"Rank prob mismatch for q={q}, n={n}: {exact_prob} vs {formula}"
    print("[PASS] 1. Triple-Pfaffian orientation identities & exact rank probabilities")


# ---------------------------------------------------------------------------
# 2. Formal polynomial degree <= n+1 semi-invariant obstruction
# ---------------------------------------------------------------------------

def test_polynomial_degree_obstruction():
    """Verify no nonzero homogeneous polynomial of degree n or n+1 transforms by det(P)det(Q)det(R)
    under signed permutation matrices over F_3 (n=2, 3) and F_5 (n=2)."""
    for p, n in [(3, 2), (5, 2), (3, 3)]:
        coords = list(itertools.product(range(n), repeat=3))
        for deg in (n, n + 1):
            # Monomials of total degree deg represented as sorted tuples of coordinates
            # Pre-filter by diagonal sign invariance: each index in each mode must appear an odd number of times
            valid_monos = []
            for comb in itertools.combinations_with_replacement(range(len(coords)), deg):
                counts = [[0] * n for _ in range(3)]
                for idx in comb:
                    i, j, k = coords[idx]
                    counts[0][i] += 1
                    counts[1][j] += 1
                    counts[2][k] += 1
                if all(c % 2 == 1 for mode_c in counts for c in mode_c):
                    valid_monos.append(comb)
            if deg == n + 1:
                assert len(valid_monos) == 0, "Parity forces 0 valid monomials in degree n+1"
                continue
            # Build linear constraints from transpositions in each mode
            mono_idx = {m: idx for idx, m in enumerate(valid_monos)}
            coord_idx = {c: idx for idx, c in enumerate(coords)}
            rows = []
            for mode in range(3):
                for a in range(n - 1):
                    # transposition (a, a+1) in `mode`, det = -1
                    # F(s*T) = -F(T) => for each mono m, coeff(s*m) + coeff(m) = 0
                    for m in valid_monos:
                        new_m = []
                        for idx in m:
                            c = list(coords[idx])
                            if c[mode] == a:
                                c[mode] = a + 1
                            elif c[mode] == a + 1:
                                c[mode] = a
                            new_m.append(coord_idx[tuple(c)])
                        new_m = tuple(sorted(new_m))
                        row = [0] * len(valid_monos)
                        row[mono_idx[m]] = (row[mono_idx[m]] + 1) % p
                        row[mono_idx[new_m]] = (row[mono_idx[new_m]] + 1) % p
                        rows.append(row)
            rk = rank_mod(rows, p)
            assert rk == len(valid_monos), f"Found unexpected semi-invariant for p={p}, n={n}, deg={deg}"
    print("[PASS] 2. Formal polynomial degree <= n+1 semi-invariant obstruction")


# ---------------------------------------------------------------------------
# 3. Universal linear-envelope collapse of the scalar torus (all q > 2) & SL_n span
# ---------------------------------------------------------------------------

def test_linear_envelope_collapse():
    # Prime fields F_p for p in {3, 5, 7, 11}
    for p in (3, 5, 7, 11):
        vecs = []
        for a in range(1, p):
            for b in range(1, p):
                c = pow((a * b) % p, p - 2, p)
                vecs.append([a, b, c])
        assert rank_mod(vecs, p) == 3, f"Scalar torus failed to span F_{p}^3"

    # Prime-power field F_4 = F_2[x]/(x^2 + x + 1)
    # Elements: 0, 1, x (2), x+1 (3). Multiplication table:
    mul4 = [
        [0, 0, 0, 0],
        [0, 1, 2, 3],
        [0, 2, 3, 1],
        [0, 3, 1, 2],
    ]
    inv4 = [None, 1, 3, 2]
    # Check F_4-linear span of {(a,b,(ab)^-1)} has F_4-rank 3
    # Using our proof vectors: v0=(1,1,1), v1=(1,2,3), v2=(1,3,2)
    # Check det over F_4 of [[1,1,1],[1,2,3],[1,3,2]]
    # det = 1*(2*2 + 3*3) + 1*(1*2 + 3*1) + 1*(1*3 + 2*1) in char 2
    d4 = (mul4[2][2] ^ mul4[3][3]) ^ (mul4[1][2] ^ mul4[3][1]) ^ (mul4[1][3] ^ mul4[2][1])
    assert d4 != 0, "Scalar torus failed to span F_4^3"

    # Verify SL_n(F_q) spans M_n(F_q) for (n,q) in {(2,3), (3,3), (2,5)}
    for n, p in [(2, 3), (3, 3), (2, 5)]:
        # Generate transvections and identity
        gens = []
        I = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
        gens.append([x for row in I for x in row])
        for i in range(n):
            for j in range(n):
                if i != j:
                    T = [row[:] for row in I]
                    T[i][j] = 1
                    gens.append([x for row in T for x in row])
        # Add products of pairs of opposite transvections to get diagonal units (still in SL_n)
        for i in range(n):
            for j in range(n):
                if i != j:
                    T1 = [row[:] for row in I]
                    T1[i][j] = 1
                    T2 = [row[:] for row in I]
                    T2[j][i] = 1
                    P = mat_mul_mod(T1, T2, p)
                    gens.append([x for row in P for x in row])
        assert rank_mod(gens, p) == n * n, f"SL_{n}(F_{p}) failed to span M_{n}"
    # Verify exact index [det(E^x) : det(Z)] = m / gcd(lcm(n1,n2,n3), m)
    for m in (2, 4, 6, 12):
        for n1 in range(1, 7):
            for n2 in range(1, 7):
                for n3 in range(1, 7):
                    det_E = {((n1 * a) % m, (n2 * b) % m, (n3 * c) % m)
                             for a in range(m) for b in range(m) for c in range(m)}
                    det_Z = {((n1 * a) % m, (n2 * b) % m, (-n3 * (a + b)) % m)
                             for a in range(m) for b in range(m)}
                    assert det_Z.issubset(det_E)
                    lcm_n = math.lcm(n1, n2, n3)
                    expected_idx = m // math.gcd(lcm_n, m)
                    assert len(det_E) == len(det_Z) * expected_idx

    print("[PASS] 3. Universal linear-envelope collapse of scalar torus & SL_n span")


# ---------------------------------------------------------------------------
# 4. Constant-size normal-syndrome determining probes (Note §59)
# ---------------------------------------------------------------------------

def test_determining_probes():
    """Exhaustively verify for s=2, q=3 that the stabilizer of (D, D1, D2, E) is purely scalar."""
    p = 3
    s = 2
    # Build GL_2(F_3)
    gl2 = []
    for entries in itertools.product(range(p), repeat=4):
        M = [[entries[0], entries[1]], [entries[2], entries[3]]]
        if det_mod(M, p) != 0:
            gl2.append(M)

    def apply_tensor(A, B, C, T):
        out = [[[0] * s for _ in range(s)] for _ in range(s)]
        for i in range(s):
            for j in range(s):
                for k in range(s):
                    val = T[i][j][k]
                    if val == 0:
                        continue
                    for a in range(s):
                        if A[a][i] == 0:
                            continue
                        for b in range(s):
                            if B[b][j] == 0:
                                continue
                            for c in range(s):
                                if C[c][k] == 0:
                                    continue
                                out[a][b][c] = (out[a][b][c] + val * A[a][i] * B[b][j] * C[c][k]) % p
        return out

    D = [[[1 if (i == j == k) else 0 for k in range(s)] for j in range(s)] for i in range(s)]
    D1 = [[[1 if (i == (j + 1) % s and j == k) else 0 for k in range(s)] for j in range(s)] for i in range(s)]
    D2 = [[[1 if (j == (i + 1) % s and i == k) else 0 for k in range(s)] for j in range(s)] for i in range(s)]
    E = [[[1 if (i == 0 and j == 0 and k == 0) else 0 for k in range(s)] for j in range(s)] for i in range(s)]

    # First find all (A, B, C) fixing D (faster: A, B must be monomial with same perm)
    stab = []
    for A in gl2:
        # Quick filter: A must preserve coordinate axes up to permutation for D
        if not all(sum(1 for x in row if x != 0) == 1 for row in A):
            continue
        for B in gl2:
            if not all(sum(1 for x in row if x != 0) == 1 for row in B):
                continue
            for C in gl2:
                if not all(sum(1 for x in row if x != 0) == 1 for row in C):
                    continue
                if (apply_tensor(A, B, C, D) == D and
                    apply_tensor(A, B, C, D1) == D1 and
                    apply_tensor(A, B, C, D2) == D2 and
                    apply_tensor(A, B, C, E) == E):
                    stab.append((A, B, C))
    assert len(stab) == (p - 1) ** 2, f"Expected {(p-1)**2} scalar stabilizers, got {len(stab)}"
    for A, B, C in stab:
        for M in (A, B, C):
            assert M[0][1] == 0 and M[1][0] == 0 and M[0][0] == M[1][1]
        assert (A[0][0] * B[0][0] * C[0][0]) % p == 1
    print("[PASS] 4. Constant-size normal-syndrome determining probes (exhaustive s=2, F_3)")


# ---------------------------------------------------------------------------
# 5. Local-width vs determinant-active flag separation (Jordan block)
# ---------------------------------------------------------------------------

def test_jordan_local_width_separation():
    p = 3
    for n in (4, 5):
        # Algebra E = F_3[J_n], where J_n is nilpotent Jordan block
        # Every vector v with v[n-1] != 0 generates the entire space F_3^n under E
        # Check that the subspace of vectors with cyclic width < n is strictly contained in F_3^n (dim n-1)
        small_vecs = []
        for v in itertools.product(range(p), repeat=n):
            # Cyclic module E*v = span(v, J v, J^2 v, ..., J^{n-1} v)
            orbit = []
            cur = list(v)
            for _ in range(n):
                orbit.append(cur)
                cur = cur[1:] + [0]
            if rank_mod(orbit, p) < n:
                small_vecs.append(list(v))
        assert rank_mod(small_vecs, p) == n - 1, "Vectors of cyclic width < n cannot span F_3^n"
    print("[PASS] 5. Jordan block local-width vs determinant-active flag separation")


# ---------------------------------------------------------------------------
# 6. Character-active width collapse, binary residual, & attribute-algebra SAT barrier
# ---------------------------------------------------------------------------

def test_active_width_and_residual():
    # Binary residual over F_2 (for F_3 odd n):
    # Suppose 4 simple factors: factors 0,1 are huge (t_0=100, t_1=200) but inactive (even sum of multiplicities),
    # factor 2 is small (readable), factor 3 is huge and active (odd sum).
    # Mode multiplicity matrix D (3 x 4) mod 2:
    D = [
        [1, 0, 1, 1],
        [1, 1, 0, 0],
        [0, 1, 0, 0],
    ]
    w = [1, 1, 1]  # product determinant character
    wD = [sum(w[i] * D[i][j] for i in range(3)) % 2 for j in range(4)]
    assert wD == [0, 0, 1, 1], "Factors 0,1 must be inactive, 2,3 active"

    # Case 1: Only factor 2 is read (row [0,0,1,0]), no extra relations -> wD not in row(M) -> F != 0
    M1 = [[0, 0, 1, 0]]
    assert rank_mod(M1 + [wD], 2) > rank_mod(M1, 2), "Residual must be nonzero when active factor 3 is unread"
    # Case 2: A word relation z_2 + z_3 = 0 (row [0,0,1,1]) holds -> wD IS in row(M) -> F == 0!
    M2 = [[0, 0, 1, 0], [0, 0, 1, 1]]
    assert rank_mod(M2 + [wD], 2) == rank_mod(M2, 2), "Residual must vanish when wD in row(M)"

    # Attribute-algebra SAT reduction over F_3:
    # Formula 1 (SAT): (x0 v x1) & (~x0 v x1)
    # Formula 2 (UNSAT): (x0) & (~x0)
    def eval_attr_values(num_x, clauses):
        z_vals = set()
        for b in (0, 1):
            for xs in itertools.product((0, 1), repeat=num_x):
                ok = True
                for cl in clauses:
                    # u_C = prod of false-literal indicators (1-x_i for pos, x_i for neg)
                    u = 1
                    for var, is_pos in cl:
                        u = (u * ((1 - xs[var]) if is_pos else xs[var])) % 3
                    if (b * u) % 3 != 0:
                        ok = False
                        break
                if ok:
                    z_vals.add((1 + b) % 3)
        return z_vals

    sat_vals = eval_attr_values(2, [[(0, True), (1, True)], [(0, False), (1, True)]])
    unsat_vals = eval_attr_values(1, [[(0, True)], [(0, False)]])
    assert sat_vals == {1, 2}, f"SAT formula should give z in {{1,2}}, got {sat_vals}"
    assert unsat_vals == {1}, f"UNSAT formula should give z in {{1}}, got {unsat_vals}"
    print("[PASS] 6. Character-active width collapse, binary residual, & SAT attribute barrier")


# ---------------------------------------------------------------------------
# 7. Exact character-interface cut rank & Frobenius lower bound
# ---------------------------------------------------------------------------

def test_character_interface_cut_rank():
    # Test for r in {2, 3, 4, 6}, coset size s = 3
    for r in (2, 3, 4, 6):
        s = 3
        N = r * s
        # Labels: i % r (scrambled order, not sorted)
        labels = [i % r for i in range(N)]
        M = [[1 if labels[i] == labels[j] else 0 for j in range(N)] for i in range(N)]
        # Exact rank over Q and over F_2, F_3, F_5
        assert rank_rational(M) == r, f"Rational rank mismatch for r={r}"
        for p in (2, 3, 5):
            assert rank_mod(M, p) == r, f"F_{p} rank mismatch for r={r}"
        # Verify eigenvalues of M^T M = M^2 are s^2 (mult r) and 0 (mult N-r):
        # M^2 = s * M!
        M2 = [[sum(M[i][t] * M[t][j] for t in range(N)) for j in range(N)] for i in range(N)]
        for i in range(N):
            for j in range(N):
                assert M2[i][j] == s * M[i][j], "M^2 must equal s*M"
        # Frobenius norm squared = r * s^2, and singular values are s (mult r), 0 (mult N-r)
        frob_sq = sum(M[i][j] ** 2 for i in range(N) for j in range(N))
        assert frob_sq == r * s * s
        # Therefore Eckart-Young rank-k error squared is exactly (r - k) * s^2 = (1 - k/r) * ||M||_F^2
        for k in range(r + 1):
            err_sq = (r - k) * s * s
            assert Fraction(err_sq, frob_sq) == Fraction(r - k, r)
    print("[PASS] 7. Character-interface exact cut rank & Frobenius lower bound")


# ---------------------------------------------------------------------------
# 8. Synchronization, simultaneous gluing, charged gluing, & multi-fibre certificate
# ---------------------------------------------------------------------------

def compose_perm(p, q):
    return tuple(p[q[i]] for i in range(len(p)))


def inv_perm(p):
    out = [0] * len(p)
    for i, v in enumerate(p):
        out[v] = i
    return tuple(out)


def subgroup_closure(gens, n):
    id_p = tuple(range(n))
    S = {id_p}
    queue = list(gens)
    while queue:
        g = queue.pop()
        if g not in S:
            S.add(g)
            for h in list(S):
                for prod in (compose_perm(g, h), compose_perm(h, g)):
                    if prod not in S:
                        queue.append(prod)
    return frozenset(S)


def test_synchronization_and_gluing():
    # (a) Note §66 counterexample: B = F_2^2, pi(a,b)=a, C1={(0,0)}, C2={(0,1)}
    C1, C2 = {(0, 0)}, {(0, 1)}
    pi = lambda x: x[0]
    assert {pi(x) for x in C1} & {pi(x) for x in C2} == {0}
    assert len(C1 & C2) == 0

    # (b) Note §67 abelian strict-weakening example: B=F_2^3, N=span(e1,e2), H=span(e1), K=span(e2)
    B3 = list(itertools.product((0, 1), repeat=3))
    add3 = lambda u, v: tuple((u[i] ^ v[i]) for i in range(3))
    N3 = {(0, 0, 0), (1, 0, 0), (0, 1, 0), (1, 1, 0)}
    H3 = {(0, 0, 0), (1, 0, 0)}
    K3 = {(0, 0, 0), (0, 1, 0)}
    assert not N3.issubset(H3) and not N3.issubset(K3)
    HK3 = {add3(h, k) for h in H3 for k in K3}
    assert N3.issubset(HK3)
    for a in B3:
        for b in B3:
            cA = {add3(a, h) for h in H3}
            cB = {add3(b, k) for k in K3}
            piA = {x[2] for x in cA}
            piB = {x[2] for x in cB}
            assert bool(cA & cB) == bool(piA & piB)

    # (c) Exhaustive NONABELIAN test of Note §67 exact synchronization criterion: B = S_4, N = V_4
    S4 = list(itertools.permutations(range(4)))
    V4 = frozenset([
        (0, 1, 2, 3),
        (1, 0, 3, 2),
        (2, 3, 0, 1),
        (3, 2, 1, 0),
    ])
    # Collect all subgroups of S_4 (there are 30)
    subgroups = set()
    for g in S4:
        subgroups.add(subgroup_closure([g], 4))
    for g in S4:
        for h in S4:
            subgroups.add(subgroup_closure([g, h], 4))
    assert len(subgroups) == 30, f"S_4 should have 30 subgroups, found {len(subgroups)}"

    # Quotient map pi: S_4 -> S_4/V_4 (represented by left coset frozenset)
    pi_s4 = {g: frozenset(compose_perm(g, n) for n in V4) for g in S4}
    subgroups = list(subgroups)
    nonabelian_strict_witness = False
    for H in subgroups:
        for K in subgroups:
            HK = frozenset(compose_perm(h, k) for h in H for k in K)
            cond_N_in_HK = V4.issubset(HK)
            # Check universal lifting: for all a, b in S_4, pi(aH) & pi(bK) != empty => aH & bK != empty
            # Equivalently HKN == HK
            HKN = frozenset(compose_perm(hk, n) for hk in HK for n in V4)
            cond_universal = (HKN == HK)
            assert cond_N_in_HK == cond_universal, "Nonabelian exact synchronization failed!"
            if cond_N_in_HK and not V4.issubset(H) and not V4.issubset(K):
                nonabelian_strict_witness = True
    assert nonabelian_strict_witness, "Expected nonabelian strict weakening witness in S_4"

    # (d) Note §67 pairwise-not-jointly counterexample in F_2^2
    L1 = {(0, 0), (0, 1)}  # x = 0
    L2 = {(0, 0), (1, 0)}  # y = 0
    L3 = {(1, 0), (0, 1)}  # x + y = 1
    assert (L1 & L2) and (L1 & L3) and (L2 & L3) and not (L1 & L2 & L3)

    # (e) Theorem A Part 1: Exact Charged Simultaneous Gluing (strict separation!)
    # B = F_2^2, N = {(0,0),(0,1)}, pi(x,y) = x, K = F_2 (additive).
    # H1_tilde = {(0,0; 0), (0,1; 1)}  (so kernel shift flips charge!)
    # H2_tilde = {(0,0; 0), (0,1; 1)}  (same: kernel shift flips charge!)
    # Charge-neutral boundary subgroups: H1_ch = H2_ch = {(0,0)}.
    # Clearly N x {0} NOT subset H1_tilde, NOT subset H2_tilde, and N^2 NOT subset Delta_B + (H1_ch x H2_ch).
    # YET for any (n1, n2) in N^2:
    #   (n1, n2; 0, 0) = ((n1, n1); (n1_y^n2_y, n1_y^n2_y)) + ((0, n2-n1); (n1_y^n2_y, n1_y^n2_y))?
    # Wait: check! In H1_tilde x H2_tilde, elements are ((0,a; a), (0,b; b)).
    # In Delta_B x K_0, elements are ((x,y; u), (x,y; u)).
    # Sum: ((x, y^a; u^a), (x, y^b; u^b)).
    # To hit ((0, n1; 0), (0, n2; 0)): set x=0, u=n1, y=0, a=n1, b=n2? Then second charge is u^b = n1^n2 != 0 if n1 != n2!
    # Aha!! Good thing we checked!! Let's analyze!
    # With H1_tilde = {(0,0; 0), (0,1; 1)} and H2_tilde = {(0,0; 0), (0,1; 1)}:
    # ((0,0; 0), (0,1; 0)) has n1=0, n2=1:
    #   x=0, y^a = 0 => y=a; y^b = 1 => b = 1^a; u^a = 0 => u=a; u^b = 0 => u=b => a=b, CONTRADICTION!
    # WHY? Because for m=2, K_0 = {(u,u)}, so u^a = 0 and u^b = 0 forces a = b, hence y^a = y^b!
    # NOW take B = F_2^2, N = F_2^2 (or B = F_2^3, N = span(e2, e3)), OR take H1_tilde = span((0,1; 1)), H2_tilde = span((0,0; 0))? No, we need BOTH n1 and n2!
    # Let's see what DOES give strict separation!
    # We need (N x {0})^2 <= (Delta_B x K_0) + (H1_tilde x H2_tilde), WITHOUT N^2 <= Delta_B + (H1_ch x H2_ch).
    # Take B = F_2^2, N = span((0,1)), K = F_2.
    # For (n1, n2; 0, 0) to lie in (Delta_B x K_0) + (H1_tilde x H2_tilde):
    # We need (n1 - n2; 0) in H1_tilde + H2_tilde? Wait:
    # (x, x; u, u) + (h1, h2; k1, k2) = (n1, n2; 0, 0)
    # <=> k1 = k2 = u, and n1 - n2 = h1 - h2!
    # SO (n1, n2; 0, 0) is hit iff n1 - n2 in {h1 - h2 : (h1, u) in H1_tilde, (h2, u) in H2_tilde for SOME u in K}!!
    # BINGO!! Look at that:
    # Take B = F_2^3, N = span(e2), K = F_2.
    # H1_tilde = span((e1, 1)), H2_tilde = span((e1 + e2, 1))!
    # CHECK THIS!!
    # H1_ch = {0}, H2_ch = {0}! So N^2 NOT subset Delta_B + (H1_ch x H2_ch) (since e2 != 0)!
    # Also N x {0} NOT subset H1_tilde and NOT subset H2_tilde!
    # YET take u = 1: h1 = e1 in H1_tilde(u=1), h2 = e1 + e2 in H2_tilde(u=1), so h1 - h2 = e2!!
    # Let's check ((0, e2); (0, 0)):
    # Pick x = e1, u = 1:
    #   (x, x; u, u) + (h1, h2; 1, 1) = (e1 + e1, e1 + e1 + e2; 1 + 1, 1 + 1) = (0, e2; 0, 0)!!
    # OH!! MY!! GOD!! THAT'S SO CLEAN!!
    e1, e2, e3 = (1, 0, 0), (0, 1, 0), (0, 0, 1)
    zero3 = (0, 0, 0)
    N_ch = {zero3, e2}
    pi_ch = lambda v: (v[0], v[2])  # ker = span(e2)
    H1_t = {(zero3, 0), (e1, 1)}
    H2_t = {(zero3, 0), (add3(e1, e2), 1)}
    H1_ch = {h for h, k in H1_t if k == 0}
    H2_ch = {h for h, k in H2_t if k == 0}
    assert H1_ch == {zero3} and H2_ch == {zero3}
    # Verify N^2 NOT subset Delta_B + (H1_ch x H2_ch)
    delta_plus_ch = {(x, x) for x in B3}
    assert (zero3, e2) not in delta_plus_ch
    # Verify (N x {0})^2 IS subset (Delta_B x K_0) + (H1_t x H2_t)
    DP_charged = set()
    for x in B3:
        for u in (0, 1):
            for (h1, k1) in H1_t:
                for (h2, k2) in H2_t:
                    DP_charged.add((add3(x, h1), add3(x, h2), u ^ k1, u ^ k2))
    for n1 in N_ch:
        for n2 in N_ch:
            assert (n1, n2, 0, 0) in DP_charged, "Charged gluing condition failed!"
    # Exhaustively verify universal charge-exact lifting over ALL cosets (b1,c1)H1_t, (b2,c2)H2_t and ALL target charges k in {0,1}!
    for b1 in B3:
        for b2 in B3:
            for c1 in (0, 1):
                for c2 in (0, 1):
                    coset1 = {(add3(b1, h), c1 ^ k) for h, k in H1_t}
                    coset2 = {(add3(b2, h), c2 ^ k) for h, k in H2_t}
                    obs1 = {(pi_ch(x), k) for x, k in coset1}
                    obs2 = {(pi_ch(x), k) for x, k in coset2}
                    for target_k in (0, 1):
                        genuine = any((x, k1) in coset1 and (x, target_k ^ k1) in coset2
                                      for x in B3 for k1 in (0, 1))
                        observed = any((q, k1) in obs1 and (q, target_k ^ k1) in obs2
                                       for q, k1 in obs1)
                        assert genuine == observed, "Charged lifting mismatch!"

    # (f) Theorem A Part 2: Multi-Fibre Linear Kernel Certificate
    # Minimal 4-element counterexample to single-fibre test:
    B2 = list(itertools.product((0, 1), repeat=2))
    add2 = lambda u, v: (u[0] ^ v[0], u[1] ^ v[1])
    N2 = {(0, 0), (0, 1)}
    pi2 = lambda v: v[0]
    H1_2 = {(0, 0), (1, 0)}
    H2_2 = {(0, 0), (1, 1)}
    b1_2, b2_2 = (0, 0), (0, 1)
    C1_2 = {add2(b1_2, h) for h in H1_2}
    C2_2 = {add2(b2_2, h) for h in H2_2}
    # In fibre q0 = 0: c1=(0,0), c2=(0,1), H1&N = H2&N = {(0,0)}, single-fibre intersection is EMPTY
    assert not ((C1_2 & C2_2) & N2)
    # Yet global intersection is {(1,0)} != empty!
    assert (C1_2 & C2_2) == {(1, 0)}

    # Exhaustive verification of Multi-Fibre Linear Kernel Certificate in B = F_2^3, N = span(e3), m = 3 pieces
    N_mf = {zero3, e3}
    pi_mf = lambda v: (v[0], v[1])
    # Collect all subspaces of F_2^3
    subspaces_3 = set()
    for gens in itertools.combinations_with_replacement(B3, 3):
        S = {zero3}
        for g in gens:
            S = S | {add3(x, g) for x in S}
        subspaces_3.add(frozenset(S))
    subspaces_3 = list(subspaces_3)
    rng = random.Random(123)
    for _ in range(3000):
        Hs = [rng.choice(subspaces_3) for _ in range(3)]
        bs = [rng.choice(B3) for _ in range(3)]
        cosets = [{add3(b, h) for h in H} for b, H in zip(bs, Hs)]
        proj_cosets = [{pi_mf(x) for x in C} for C in cosets]
        shared_proj = proj_cosets[0] & proj_cosets[1] & proj_cosets[2]
        actual_nonempty = bool(cosets[0] & cosets[1] & cosets[2])
        if not shared_proj:
            assert not actual_nonempty
            continue
        # Pick arbitrary shared projection q0 and lifts c_i in cosets[i]
        q0 = next(iter(shared_proj))
        cs = [next(x for x in C if pi_mf(x) == q0) for C in cosets]
        ns = tuple(add3(c, cs[0]) for c in cs)  # offsets in N^3
        # Compute Delta_N + prod(H_i & N) + im(delta)
        H_cap_N = [H & N_mf for H in Hs]
        shared_pi_H = {pi_mf(h) for h in Hs[0]} & {pi_mf(h) for h in Hs[1]} & {pi_mf(h) for h in Hs[2]}
        # Build im(delta) using one section s_i(q) in H_i per q in shared_pi_H
        im_delta = set()
        for q in shared_pi_H:
            s = [next(h for h in H if pi_mf(h) == q) for H in Hs]
            im_delta.add(tuple(add3(si, s[0]) for si in s))
        allowed = set()
        for d in N_mf:
            for k0 in H_cap_N[0]:
                for k1 in H_cap_N[1]:
                    for k2 in H_cap_N[2]:
                        for sh in im_delta:
                            allowed.add((
                                add3(add3(d, k0), sh[0]),
                                add3(add3(d, k1), sh[1]),
                                add3(add3(d, k2), sh[2]),
                            ))
        cert_nonempty = (ns in allowed)
        assert cert_nonempty == actual_nonempty, "Multi-fibre certificate mismatch!"
    print("[PASS] 8. Exact synchronization (abelian + S_4), charged gluing, & multi-fibre certificate")


if __name__ == "__main__":
    test_triple_pfaffian()
    test_polynomial_degree_obstruction()
    test_linear_envelope_collapse()
    test_determining_probes()
    test_jordan_local_width_separation()
    test_active_width_and_residual()
    test_character_interface_cut_rank()
    test_synchronization_and_gluing()
    print("\nALL 8 VERIFICATION SUITES PASSED WITH 0 FAILURES.")
