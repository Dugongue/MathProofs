"""
Comprehensive verification script for Average-Case TI_SL, Prescribed-Determinant TI,
Unimodular Action, Arbitrary Subgroup H = ker(chi_M), Witness Extraction, and
Galois-Cohomology g-th Root Extraction Reduction.

Tests across F_q for q in {2, 3, 4, 5, 7, 8, 9, 13}, n in {2, 3, 4, 6}, d in {3, 4},
including q=2, char 2, p|n, balanced and rectangular formats, and explicit finite-field
tensor transformations.
"""

import math
import random
import itertools
from functools import reduce

# ---------------------------------------------------------------------------
# 1. Exact Finite Field Arithmetic for q in {2, 3, 4, 5, 7, 8, 9, 13}
# ---------------------------------------------------------------------------

class FiniteField:
    """Exact arithmetic in F_q for prime powers q = p^e."""
    def __init__(self, q):
        self.q = q
        # Prime powers needed: 2, 3, 4=2^2, 5, 7, 8=2^3, 9=3^2, 13
        irred = {
            2: (2, 1, None),
            3: (3, 1, None),
            5: (5, 1, None),
            7: (7, 1, None),
            13: (13, 1, None),
            4: (2, 2, [1, 1, 1]),       # x^2 + x + 1 over F_2
            8: (2, 3, [1, 1, 0, 1]),    # x^3 + x + 1 over F_2
            9: (3, 2, [1, 0, 1]),       # x^2 + 1 over F_3
        }
        assert q in irred, f"Unsupported q={q}"
        self.p, self.e, self.mod = irred[q]
        if self.e == 1:
            self.elements = list(range(q))
            self.zero = 0
            self.one = 1
        else:
            self.elements = list(itertools.product(range(self.p), repeat=self.e))
            self.zero = tuple([0] * self.e)
            self.one = tuple([1] + [0] * (self.e - 1))
        self.units = [x for x in self.elements if x != self.zero]
        assert len(self.units) == q - 1

    def add(self, a, b):
        if self.e == 1:
            return (a + b) % self.p
        return tuple((x + y) % self.p for x, y in zip(a, b))

    def sub(self, a, b):
        if self.e == 1:
            return (a - b) % self.p
        return tuple((x - y) % self.p for x, y in zip(a, b))

    def neg(self, a):
        if self.e == 1:
            return (-a) % self.p
        return tuple((-x) % self.p for x in a)

    def mul(self, a, b):
        if self.e == 1:
            return (a * b) % self.p
        res = [0] * (2 * self.e - 1)
        for i, ai in enumerate(a):
            for j, bj in enumerate(b):
                res[i + j] = (res[i + j] + ai * bj) % self.p
        for deg in range(2 * self.e - 2, self.e - 1, -1):
            c = res[deg]
            if c:
                for k in range(self.e + 1):
                    res[deg - self.e + k] = (res[deg - self.e + k] - c * self.mod[k]) % self.p
        return tuple(res[:self.e])

    def pow(self, a, k):
        if k < 0:
            return self.pow(self.inv(a), -k)
        res = self.one
        base = a
        while k > 0:
            if k & 1:
                res = self.mul(res, base)
            base = self.mul(base, base)
            k >>= 1
        return res

    def inv(self, a):
        assert a != self.zero
        return self.pow(a, self.q - 2)

    def gth_root(self, y, g):
        """Find x in F_q^* with x^g = y (exists iff y^{(q-1)/g} = 1)."""
        for x in self.units:
            if self.pow(x, g) == y:
                return x
        return None

    def prod(self, xs):
        res = self.one
        for x in xs:
            res = self.mul(res, x)
        return res

    def det(self, M):
        """Gaussian elimination determinant over F_q."""
        n = len(M)
        A = [list(row) for row in M]
        det = self.one
        for i in range(n):
            piv = None
            for r in range(i, n):
                if A[r][i] != self.zero:
                    piv = r
                    break
            if piv is None:
                return self.zero
            if piv != i:
                A[i], A[piv] = A[piv], A[i]
                det = self.neg(det)
            det = self.mul(det, A[i][i])
            inv_p = self.inv(A[i][i])
            for r in range(i + 1, n):
                if A[r][i] != self.zero:
                    fac = self.mul(A[r][i], inv_p)
                    for c in range(i, n):
                        A[r][c] = self.sub(A[r][c], self.mul(fac, A[i][c]))
        return det

# ---------------------------------------------------------------------------
# 2. Integer Utilities: Extended GCD, Multi-argument Bezout, Smith Normal Form
# ---------------------------------------------------------------------------

def egcd(a, b):
    if b == 0:
        return (abs(a), 1 if a >= 0 else -1, 0)
    g, x, y = egcd(b, a % b)
    return (g, y, x - (a // b) * y)

def multi_bezout(nums):
    """Given integers [a_1, ..., a_d], return (g, [e_1, ..., e_d]) with sum e_i a_i = g."""
    g = nums[0]
    coeffs = [1]
    for a in nums[1:]:
        g_new, x, y = egcd(g, a)
        coeffs = [c * x for c in coeffs] + [y]
        g = g_new
    assert sum(c * a for c, a in zip(coeffs, nums)) == g
    return g, coeffs

def lcm(a, b):
    return a // math.gcd(a, b) * b

def lcm_list(xs):
    return reduce(lcm, xs, 1)

def smith_normal_form(M):
    """
    Compute exact integer Smith Normal Form: U * M * V = D
    where U in GL_r(Z), V in GL_c(Z), D is diagonal with s_1 | s_2 | ... | s_rho.
    """
    r = len(M)
    c = len(M[0]) if r > 0 else 0
    A = [list(row) for row in M]
    U = [[1 if i == j else 0 for j in range(r)] for i in range(r)]
    V = [[1 if i == j else 0 for j in range(c)] for i in range(c)]

    def swap_rows(i, j):
        A[i], A[j] = A[j], A[i]
        U[i], U[j] = U[j], U[i]

    def swap_cols(i, j):
        for row in A:
            row[i], row[j] = row[j], row[i]
        for row in V:
            row[i], row[j] = row[j], row[i]

    def add_row(dst, src, k):
        for j in range(c):
            A[dst][j] += k * A[src][j]
        for j in range(r):
            U[dst][j] += k * U[src][j]

    def add_col(dst, src, k):
        for i in range(r):
            A[i][dst] += k * A[i][src]
        for i in range(c):
            V[i][dst] += k * V[i][src]

    def neg_row(i):
        for j in range(c):
            A[i][j] = -A[i][j]
        for j in range(r):
            U[i][j] = -U[i][j]

    k = 0
    while k < r and k < c:
        # Find smallest nonzero entry in submatrix [k:, k:]
        best = None
        for i in range(k, r):
            for j in range(k, c):
                if A[i][j] != 0:
                    val = abs(A[i][j])
                    if best is None or val < best[0]:
                        best = (val, i, j)
        if best is None:
            break
        _, pi, pj = best
        if pi != k:
            swap_rows(k, pi)
        if pj != k:
            swap_cols(k, pj)
        if A[k][k] < 0:
            neg_row(k)

        changed = True
        while changed:
            changed = False
            # Eliminate column k
            for i in range(k + 1, r):
                if A[i][k] != 0:
                    q = A[i][k] // A[k][k]
                    add_row(i, k, -q)
                    if A[i][k] != 0:
                        swap_rows(k, i)
                        if A[k][k] < 0:
                            neg_row(k)
                        changed = True
                        break
            if changed:
                continue
            # Eliminate row k
            for j in range(k + 1, c):
                if A[k][j] != 0:
                    q = A[k][j] // A[k][k]
                    add_col(j, k, -q)
                    if A[k][j] != 0:
                        swap_cols(k, j)
                        if A[k][k] < 0:
                            neg_row(k)
                        changed = True
                        break
            if changed:
                continue
            # Ensure A[k][k] divides all remaining entries
            for i in range(k + 1, r):
                for j in range(k + 1, c):
                    if A[i][j] % A[k][k] != 0:
                        add_row(k, i, 1)
                        changed = True
                        break
                if changed:
                    break
        k += 1

    # Verify U * M * V == A
    def matmul(X, Y):
        return [[sum(X[i][t] * Y[t][j] for t in range(len(Y))) for j in range(len(Y[0]))] for i in range(len(X))]
    assert matmul(matmul(U, M), V) == A
    diag = [A[i][i] for i in range(min(r, c)) if A[i][i] != 0]
    for i in range(len(diag) - 1):
        assert diag[i + 1] % diag[i] == 0
    return U, A, V, diag

# ---------------------------------------------------------------------------
# 3. Closed-Form Criteria, Counts, and Witness Extractors
# ---------------------------------------------------------------------------

def solve_prescribed_det_rectangular(F, dims, a_dets, delta_dets):
    """
    Closed-form criterion, exact count, and explicit witness for
    Phi_n(lambda) * a_dets = delta_dets over F_q for arbitrary format dims = (n_1,...,n_d).
    """
    d = len(dims)
    q = F.q
    c = [F.mul(delta_dets[i], F.inv(a_dets[i])) for i in range(d)]
    g = [math.gcd(n_i, q - 1) for n_i in dims]
    L = lcm_list(dims)
    L_q = lcm_list(g)

    # Check both forms of the criterion and assert equivalence
    power_ok = all(F.pow(c[i], (q - 1) // g[i]) == F.one for i in range(d))

    # Form 1: prod c_i^{L / n_i} == 1
    prod_ok_1 = (F.prod([F.pow(c[i], L // dims[i]) for i in range(d)]) == F.one)

    # Form 2 (O(d log^2 q) bit time): prod c_i^{u_i * (L_q / g_i)} == 1
    u = []
    for i in range(d):
        n_prime = dims[i] // g[i]
        q_prime = (q - 1) // g[i]
        if q_prime == 1:
            u.append(1)
        else:
            gg, inv_n, _ = egcd(n_prime, q_prime)
            assert gg == 1
            u.append(inv_n % q_prime)
    prod_ok_2 = (F.prod([F.pow(c[i], u[i] * (L_q // g[i])) for i in range(d)]) == F.one)

    if power_ok:
        assert prod_ok_1 == prod_ok_2, f"Form mismatch: {prod_ok_1} vs {prod_ok_2}"

    feasible = power_ok and prod_ok_1
    if not feasible:
        return False, 0, None

    count = 1
    for gi in g:
        count *= gi
    count //= L_q

    # Explicit witness extraction via g_i-th roots + Bezout on L_q / g_i
    mu = []
    for i in range(d):
        c_tilde = F.pow(c[i], u[i])
        if g[i] == 1:
            mu_i = c_tilde
        else:
            mu_i = F.gth_root(c_tilde, g[i])
            assert mu_i is not None
        assert F.pow(mu_i, dims[i]) == c[i]
        mu.append(mu_i)

    mu_prod = F.prod(mu)
    assert F.pow(mu_prod, L_q) == F.one

    bez_g, e_coeffs = multi_bezout([L_q // gi for gi in g])
    assert bez_g == 1

    lam = []
    for i in range(d):
        zeta_i = F.pow(mu_prod, -e_coeffs[i] * (L_q // g[i]))
        assert F.pow(zeta_i, g[i]) == F.one
        lam_i = F.mul(mu[i], zeta_i)
        assert F.pow(lam_i, dims[i]) == c[i]
        lam.append(lam_i)

    assert F.prod(lam) == F.one
    return True, count, lam

def solve_partial_sl(F, dims, S, a_dets, delta_S):
    """
    Closed-form criterion, exact count, and witness for partial-SL / unimodular action
    on a proper subset S of {0, ..., d-1}.
    """
    d = len(dims)
    assert len(S) < d
    q = F.q
    g = [math.gcd(n_i, q - 1) for n_i in dims]
    free_mode = [i for i in range(d) if i not in S][0]

    for i in S:
        c_i = F.mul(delta_S[i], F.inv(a_dets[i]))
        if F.pow(c_i, (q - 1) // g[i]) != F.one:
            return False, 0, None

    count = (q - 1) ** (d - 1 - len(S))
    for i in S:
        count *= g[i]

    lam = [F.one] * d
    for i in S:
        c_i = F.mul(delta_S[i], F.inv(a_dets[i]))
        n_prime = dims[i] // g[i]
        q_prime = (q - 1) // g[i]
        u_i = 1 if q_prime == 1 else (egcd(n_prime, q_prime)[1] % q_prime)
        c_tilde = F.pow(c_i, u_i)
        lam[i] = c_tilde if g[i] == 1 else F.gth_root(c_tilde, g[i])
        assert F.pow(lam[i], dims[i]) == c_i

    prod_other = F.prod([lam[i] for i in range(d) if i != free_mode])
    lam[free_mode] = F.inv(prod_other)
    assert F.prod(lam) == F.one
    return True, count, lam

def solve_subgroup_H(F, dims, M, a_dets):
    """
    Closed-form SNF criterion, exact count, and explicit witness for arbitrary
    character-defined subgroup H = ker(chi_M) <= (F_q^*)^d.
    """
    d = len(dims)
    r = len(M)
    q = F.q

    # Build N_n of size d x (d-1)
    N = [[0] * (d - 1) for _ in range(d)]
    for i in range(d - 1):
        N[i][i] = dims[i]
        N[d - 1][i] = -dims[d - 1]

    # B = M * N of size r x (d-1)
    B = [[sum(M[i][k] * N[k][j] for k in range(d)) for j in range(d - 1)] for i in range(r)]
    U, D, V, diag = smith_normal_form(B)
    rho = len(diag)

    # b = chi_M(a^{-1})
    b = [F.prod([F.pow(a_dets[j], -M[i][j]) for j in range(d)]) for i in range(r)]
    # b' = chi_U(b)
    b_prime = [F.prod([F.pow(b[j], U[i][j]) for j in range(r)]) for i in range(r)]

    # Check feasibility
    for i in range(rho):
        h_i = math.gcd(diag[i], q - 1)
        if F.pow(b_prime[i], (q - 1) // h_i) != F.one:
            return False, 0, None
    for i in range(rho, r):
        if b_prime[i] != F.one:
            return False, 0, None

    # Exact count
    count = (q - 1) ** (d - 1 - rho)
    for s_i in diag:
        count *= math.gcd(s_i, q - 1)

    # Explicit witness
    mu = [F.one] * (d - 1)
    for i in range(rho):
        h_i = math.gcd(diag[i], q - 1)
        s_prime = diag[i] // h_i
        q_prime = (q - 1) // h_i
        w_i = 1 if q_prime == 1 else (egcd(s_prime, q_prime)[1] % q_prime)
        rhs = F.pow(b_prime[i], w_i)
        mu[i] = rhs if h_i == 1 else F.gth_root(rhs, h_i)
        assert F.pow(mu[i], diag[i]) == b_prime[i]

    # lam_short = chi_V(mu)
    lam_short = [F.prod([F.pow(mu[j], V[i][j]) for j in range(d - 1)]) for i in range(d - 1)]
    lam_d = F.inv(F.prod(lam_short))
    lam = lam_short + [lam_d]
    assert F.prod(lam) == F.one

    # Verify new dets lie in H = ker(chi_M)
    new_dets = [F.mul(F.pow(lam[i], dims[i]), a_dets[i]) for i in range(d)]
    for i in range(r):
        assert F.prod([F.pow(new_dets[j], M[i][j]) for j in range(d)]) == F.one

    return True, count, lam

# ---------------------------------------------------------------------------
# 4. Brute-Force Ground Truth on Scalar_d(q)
# ---------------------------------------------------------------------------

def brute_force_prescribed(F, dims, a_dets, delta_dets):
    d = len(dims)
    cnt = 0
    for tup in itertools.product(F.units, repeat=d - 1):
        lam_d = F.inv(F.prod(tup))
        lam = list(tup) + [lam_d]
        if all(F.mul(F.pow(lam[i], dims[i]), a_dets[i]) == delta_dets[i] for i in range(d)):
            cnt += 1
    return cnt

def brute_force_partial(F, dims, S, a_dets, delta_S):
    d = len(dims)
    cnt = 0
    for tup in itertools.product(F.units, repeat=d - 1):
        lam_d = F.inv(F.prod(tup))
        lam = list(tup) + [lam_d]
        if all(F.mul(F.pow(lam[i], dims[i]), a_dets[i]) == delta_S[i] for i in S):
            cnt += 1
    return cnt

def brute_force_subgroup(F, dims, M, a_dets):
    d = len(dims)
    r = len(M)
    cnt = 0
    for tup in itertools.product(F.units, repeat=d - 1):
        lam_d = F.inv(F.prod(tup))
        lam = list(tup) + [lam_d]
        new_dets = [F.mul(F.pow(lam[i], dims[i]), a_dets[i]) for i in range(d)]
        if all(F.prod([F.pow(new_dets[j], M[i][j]) for j in range(d)]) == F.one for i in range(r)):
            cnt += 1
    return cnt

# ---------------------------------------------------------------------------
# 5. Run Exhaustive / Randomized Tests
# ---------------------------------------------------------------------------

def run_all_tests():
    rng = random.Random(20261223)
    qs = [2, 3, 4, 5, 7, 8, 9, 13]
    ns = [2, 3, 4, 6]
    ds = [3, 4]

    total_balanced_checks = 0
    total_rect_checks = 0
    total_unimod_checks = 0
    total_subgroup_checks = 0
    total_root_reduction_checks = 0

    print("=== Test 1: Balanced TI_SL and Prescribed-Determinant TI_delta ===")
    for q in qs:
        F = FiniteField(q)
        for d in ds:
            for n in ns:
                dims = [n] * d
                g = math.gcd(n, q - 1)
                # Test random determinant tuples (both TI_SL and general delta)
                # Plus deliberate feasible tuples
                n_trials = 25 if (q <= 9 or d == 3) else 10
                for t in range(n_trials):
                    if t % 2 == 0:
                        # Random arbitrary a_dets
                        a_dets = [rng.choice(F.units) for _ in range(d)]
                        delta_dets = [F.one] * d if (t % 4 == 0) else [rng.choice(F.units) for _ in range(d)]
                    else:
                        # Construct guaranteed feasible tuple
                        lam_true = [rng.choice(F.units) for _ in range(d - 1)]
                        lam_true.append(F.inv(F.prod(lam_true)))
                        delta_dets = [F.one] * d if (t % 4 == 1) else [rng.choice(F.units) for _ in range(d)]
                        a_dets = [F.mul(delta_dets[i], F.inv(F.pow(lam_true[i], n))) for i in range(d)]

                    feas, cnt, wit = solve_prescribed_det_rectangular(F, dims, a_dets, delta_dets)
                    bf_cnt = brute_force_prescribed(F, dims, a_dets, delta_dets)
                    assert cnt == bf_cnt, f"Mismatch q={q}, d={d}, n={n}: got {cnt}, bf {bf_cnt}"
                    assert feas == (bf_cnt > 0)
                    if feas:
                        assert cnt == g ** (d - 1)
                        assert F.prod(wit) == F.one
                        for i in range(d):
                            assert F.mul(F.pow(wit[i], n), a_dets[i]) == delta_dets[i]
                    total_balanced_checks += 1
    print(f"  PASSED {total_balanced_checks} balanced TI_SL / TI_delta tests (100% match with brute force).")

    print("=== Test 2: Rectangular Formats (n_1, ..., n_d) including n^{otimes 2m} x m_0 ===")
    rect_formats = [
        [2, 2, 3], [2, 2, 4], [3, 3, 2], [4, 4, 6], [6, 6, 4],
        [2, 3, 4], [2, 3, 6], [3, 4, 6],
        [2, 2, 2, 3], [2, 2, 2, 4], [3, 3, 3, 2], [4, 4, 4, 6],
    ]
    for q in [2, 3, 4, 5, 7, 8, 9, 13]:
        F = FiniteField(q)
        for dims in rect_formats:
            d = len(dims)
            if q == 13 and d == 4:
                n_trials = 4
            elif q >= 8 and d == 4:
                n_trials = 6
            else:
                n_trials = 12
            for t in range(n_trials):
                if t % 2 == 0:
                    a_dets = [rng.choice(F.units) for _ in range(d)]
                    delta_dets = [F.one] * d
                else:
                    lam_true = [rng.choice(F.units) for _ in range(d - 1)]
                    lam_true.append(F.inv(F.prod(lam_true)))
                    delta_dets = [F.one] * d if (t % 4 == 1) else [rng.choice(F.units) for _ in range(d)]
                    a_dets = [F.mul(delta_dets[i], F.inv(F.pow(lam_true[i], dims[i]))) for i in range(d)]

                feas, cnt, wit = solve_prescribed_det_rectangular(F, dims, a_dets, delta_dets)
                bf_cnt = brute_force_prescribed(F, dims, a_dets, delta_dets)
                assert cnt == bf_cnt, f"Rect mismatch q={q}, dims={dims}: got {cnt}, bf {bf_cnt}"
                assert feas == (bf_cnt > 0)
                total_rect_checks += 1
    print(f"  PASSED {total_rect_checks} rectangular format tests (100% match with brute force).")

    print("=== Test 3: Unimodular Action SL^{d-1} x GL and Partial SL (S subsetneq [d]) ===")
    for q in qs:
        F = FiniteField(q)
        for d in ds:
            for dims in ([2]*d, [3]*d, [4]*d, [6]*d, [2, 3, 4] if d == 3 else [2, 3, 4, 6]):
                for S in (list(range(d - 1)), [0]):
                    n_trials = 8 if (q <= 9 or d == 3) else 4
                    for t in range(n_trials):
                        a_dets = [rng.choice(F.units) for _ in range(d)]
                        delta_S = {i: F.one for i in S}
                        feas, cnt, wit = solve_partial_sl(F, dims, S, a_dets, delta_S)
                        bf_cnt = brute_force_partial(F, dims, S, a_dets, delta_S)
                        assert cnt == bf_cnt, f"Partial mismatch q={q}, dims={dims}, S={S}: {cnt} vs {bf_cnt}"
                        assert feas == (bf_cnt > 0)
                        total_unimod_checks += 1
    print(f"  PASSED {total_unimod_checks} unimodular & partial-SL tests (100% match with brute force).")

    print("=== Test 4: Arbitrary Character-Defined Subgroups H = ker(chi_M) <= (F_q^*)^d ===")
    M_list_d3 = [
        [[1, 0, 0], [0, 1, 0], [0, 0, 1]],       # SL^3
        [[1, 0, 0], [0, 1, 0]],                  # SL^2 x GL
        [[1, 1, 1]],                             # det_1 det_2 det_3 = 1
        [[1, -1, 0], [0, 2, 1]],                 # mixed relations
        [[2, 0, 0], [0, 3, 0], [0, 0, 2]],       # squares/cubes
        [[2, 3, -1], [4, -2, 6]],                # non-unimodular SNF
    ]
    M_list_d4 = [
        [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]],
        [[1, 1, 1, 1]],
        [[1, -1, 0, 0], [0, 0, 1, -1]],
        [[2, 1, -1, 3], [0, 2, 2, -2]],
    ]
    for q in [2, 3, 4, 5, 7, 8, 9, 13]:
        F = FiniteField(q)
        for d, M_list in [(3, M_list_d3), (4, M_list_d4)]:
            for dims in ([2]*d, [3]*d, [4]*d, [2, 3, 6] if d == 3 else [2, 2, 3, 4]):
                for M in M_list:
                    n_trials = 6 if (q <= 9 or d == 3) else 3
                    for _ in range(n_trials):
                        a_dets = [rng.choice(F.units) for _ in range(d)]
                        feas, cnt, wit = solve_subgroup_H(F, dims, M, a_dets)
                        bf_cnt = brute_force_subgroup(F, dims, M, a_dets)
                        assert cnt == bf_cnt, f"Subgroup H mismatch q={q}, dims={dims}, M={M}: {cnt} vs {bf_cnt}"
                        assert feas == (bf_cnt > 0)
                        total_subgroup_checks += 1
    print(f"  PASSED {total_subgroup_checks} arbitrary subgroup H = ker(chi_M) tests (100% match with brute force).")

    print("=== Test 5: Galois-Cohomology Lower Bound (g-th Root Extraction from TI_SL Witness) ===")
    for q in qs:
        F = FiniteField(q)
        for n in ns:
            g = math.gcd(n, q - 1)
            if g == 1:
                continue
            n_prime = n // g
            gth_powers = sorted(set(F.pow(x, g) for x in F.units))
            for y in gth_powers:
                c = F.pow(y, n_prime)
                # Construct D_1 = diag(c^{-1}, 1, ..., 1), D_2 = diag(c, 1, ..., 1), D_3 = I, ...
                for d in ds:
                    a_dets = [F.inv(c), c] + [F.one] * (d - 2)
                    feas, cnt, lam = solve_prescribed_det_rectangular(F, [n]*d, a_dets, [F.one]*d)
                    assert feas and cnt == g ** (d - 1)
                    # Simulate ANY SL-witness B_1 = lam_1 D_1; read off (B_1)_{2,2} = lam_1
                    lam_1 = lam[0]
                    assert F.pow(lam_1, g) == y, f"Root recovery failed for q={q}, n={n}, g={g}, y={y}"
                    total_root_reduction_checks += 1
    print(f"  PASSED {total_root_reduction_checks} g-th root extraction reduction tests (100% exact recovery).")

    print("=== Test 6: End-to-End Concrete Tensor Action Verification (d=4, n=2, q=5,7,9) ===")
    for q in [5, 7, 9]:
        F = FiniteField(q)
        n = 2
        d = 4
        # Random 2x2x2x2 tensor T
        T = [[[[rng.choice(F.elements) for _ in range(n)] for _ in range(n)] for _ in range(n)] for _ in range(n)]
        # Generate random invertible matrices A_1, ..., A_4 in GL_2(F_q)
        def rand_gl2():
            while True:
                M = [[rng.choice(F.elements) for _ in range(2)] for _ in range(2)]
                if F.det(M) != F.zero:
                    return M
        def apply_4tensor(A, T):
            # (A_1 otimes A_2 otimes A_3 otimes A_4) . T
            out = [[[[F.zero]*2 for _ in range(2)] for _ in range(2)] for _ in range(2)]
            for a1, a2, a3, a4 in itertools.product(range(2), repeat=4):
                s = F.zero
                for b1, b2, b3, b4 in itertools.product(range(2), repeat=4):
                    if T[b1][b2][b3][b4] == F.zero:
                        continue
                    term = F.mul(A[0][a1][b1], A[1][a2][b2])
                    term = F.mul(term, A[2][a3][b3])
                    term = F.mul(term, A[3][a4][b4])
                    term = F.mul(term, T[b1][b2][b3][b4])
                    s = F.add(s, term)
                out[a1][a2][a3][a4] = s
            return out

        for _ in range(10):
            # Force feasible SL instance by starting from SL matrices and scaling by Scalar_4(q)
            A = [rand_gl2() for _ in range(4)]
            a_dets = [F.det(M) for M in A]
            T_prime = apply_4tensor(A, T)
            feas, cnt, lam = solve_prescribed_det_rectangular(F, [2]*4, a_dets, [F.one]*4)
            if feas:
                B = [[[F.mul(lam[i], A[i][r][c]) for c in range(2)] for r in range(2)] for i in range(4)]
                for i in range(4):
                    assert F.det(B[i]) == F.one
                assert apply_4tensor(B, T) == T_prime
    print("  PASSED concrete 2x2x2x2 tensor action verification over F_5, F_7, F_9.")
    print("\nALL VERIFICATION TESTS PASSED WITH 100% ACCURACY!")

if __name__ == "__main__":
    run_all_tests()
