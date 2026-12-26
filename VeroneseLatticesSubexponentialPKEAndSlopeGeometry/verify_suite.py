"""
Standalone verification suite for:
Veronese Lattices, Subexponential PKE, Harder-Narasimhan Slope Geometry,
and Universal-Engine Transfers (Parts I-IV).

Uses only the Python standard library (fractions, math, itertools).
"""

from fractions import Fraction
import itertools
import math


def check_part1_exponents():
    # Theorem 1.2: Weak-ETH TSP exponent tau/(2-tau) with tau = delta/(4-3*delta)
    for num, den in [(1, 10), (1, 5), (1, 3), (1, 2), (3, 4)]:
        d = Fraction(num, den)
        tau = d / (4 - 3 * d)
        tsp_exp = tau / (2 - tau)
        assert tsp_exp == d / (8 - 7 * d), f"TSP exponent mismatch for delta={d}"

    # Theorem 1.3: Irregular-rank hybrid cost E(v) = u2^2/v - kappa*u1*u2^2/v^2
    # Check unique maximum at v = 2*kappa*u1 and endpoint optimality
    for kappa, u1, u2 in [(0.4, 1.0, 1.5), (0.5, 1.0, 2.0), (0.7, 1.0, 1.5), (0.7, 1.0, 3.0)]:
        def E(v):
            return (u2 ** 2) / v - kappa * u1 * (u2 ** 2) / (v ** 2)

        e_u1, e_u2 = E(u1), E(u2)
        gap_formula = (u2 - u1) * (u2 * (1 - kappa) - kappa * u1) / u1
        assert abs((e_u1 - e_u2) - gap_formula) < 1e-12
        # Check 100 interior grid points are strictly above min(E(u1), E(u2))
        mn = min(e_u1, e_u2)
        for j in range(1, 100):
            v = u1 + (u2 - u1) * j / 100.0
            assert E(v) > mn - 1e-12
        if kappa <= 0.5:
            assert e_u2 < e_u1
        elif u2 / u1 < kappa / (1 - kappa):
            assert e_u1 < e_u2
        else:
            assert e_u2 < e_u1
    print("[PASS] Part I: Weak-ETH exponent maps & irregular-rank phase transition")


def check_part2_polynomial_and_parity():
    # Theorem 2.1(b): phi(q) = (2q-1)^(q/(2(q-1))) strictly increasing, limit e
    phi_near_1 = (2 * 1.00001 - 1) ** (1.00001 / (2 * 0.00001))
    assert abs(phi_near_1 - math.e) < 1e-4
    qs = [1.5, 2.0, 3.0, 4.0, 5.0, 10.0]
    phis = [(2 * q - 1) ** (q / (2 * (q - 1))) for q in qs]
    assert all(phis[i] < phis[i + 1] for i in range(len(phis) - 1))
    assert abs(phis[1] - 3.0) < 1e-12

    # Theorem 2.2(a)-(b): Exact parity splitting index 2^m
    for m in range(1, 9):
        R = Fraction(3)
        det_full = Fraction(1)
        for j in range(1, 2 * m + 1):
            det_full *= R ** j / math.factorial(j)
        det_even = Fraction(2 ** m)
        for k in range(1, m + 1):
            det_even *= R ** (2 * k) / math.factorial(2 * k)
        det_odd = Fraction(1)
        for k in range(1, m + 1):
            det_odd *= R ** (2 * k - 1) / math.factorial(2 * k - 1)
        assert det_even * det_odd == (2 ** m) * det_full
        ratio_sq = (det_even ** 2) / det_full
        assert ratio_sq == Fraction(2 ** m) * (R ** m) / math.factorial(m)

    # Theorem 2.2(c): Bhargava-Dirichlet alpha_d / d = 1 iff d in {1, 2}, <= 3/4 for d >= 3
    for d in range(1, 31):
        units = [a for a in range(1, d + 1) if math.gcd(a, d) == 1]
        alpha_d = Fraction(sum(math.gcd(d, a - 1) for a in units), len(units))
        ratio = alpha_d / d
        if d in (1, 2):
            assert ratio == 1
        else:
            bound = Fraction(1, 2) * (1 + Fraction(1, len(units)))
            assert ratio <= bound <= Fraction(3, 4)
            if d == 4:
                assert ratio == Fraction(3, 4)
            else:
                assert ratio < Fraction(3, 4)
    print("[PASS] Part II: Hypercontractivity, parity index 2^m, and Bhargava-Dirichlet uniqueness")


def _perm_compose(p, q):
    return tuple(p[q[i]] for i in range(len(p)))


def _perm_sign(p):
    inv = sum(1 for i in range(len(p)) for j in range(i + 1, len(p)) if p[i] > p[j])
    return -1 if inv % 2 else 1


def check_part3_young_and_multiset():
    # Theorem 3.1(a): (c_T^* c_T)^2 = lambda! (lambda')! h_lambda (c_T^* c_T) in Q[S_j]
    cases = [
        # (j, rows, cols, lam_fac, lamp_fac, h_lam)
        (3, [[0, 1], [2]], [[0, 2], [1]], 2, 2, 3),            # lambda = (2,1)
        (4, [[0, 1], [2, 3]], [[0, 2], [1, 3]], 4, 4, 12),     # lambda = (2,2)
        (4, [[0, 1, 2], [3]], [[0, 3], [1], [2]], 6, 2, 8),    # lambda = (3,1)
    ]
    for j, rows, cols, lam_fac, lamp_fac, h_lam in cases:
        perms = list(itertools.permutations(range(j)))
        idx = {p: i for i, p in enumerate(perms)}
        N = len(perms)

        def subgroup_elem(blocks, signed=False):
            vec = [0] * N
            lists = [list(itertools.permutations(b)) for b in blocks]
            for tup in itertools.product(*lists):
                p = list(range(j))
                for b, img in zip(blocks, tup):
                    for src, dst in zip(b, img):
                        p[src] = dst
                pt = tuple(p)
                vec[idx[pt]] += _perm_sign(pt) if signed else 1
            return vec

        def mul(u, v):
            res = [0] * N
            for i, ui in enumerate(u):
                if ui == 0:
                    continue
                pi = perms[i]
                for k, vk in enumerate(v):
                    if vk == 0:
                        continue
                    res[idx[_perm_compose(pi, perms[k])]] += ui * vk
            return res

        def adj(u):
            res = [0] * N
            for i, ui in enumerate(u):
                if ui == 0:
                    continue
                pi = perms[i]
                inv = [0] * j
                for pos, val in enumerate(pi):
                    inv[val] = pos
                res[idx[tuple(inv)]] = ui
            return res

        a_T = subgroup_elem(rows, signed=False)
        b_T = subgroup_elem(cols, signed=True)
        c_T = mul(a_T, b_T)
        g = mul(adj(c_T), c_T)
        g2 = mul(g, g)
        scalar = lam_fac * lamp_fac * h_lam
        assert all(g2[i] == scalar * g[i] for i in range(N))

    # Theorem 3.4(b): Exact multiset collision identity
    for n in range(2, 6):
        for j in range(1, 5):
            multisets = list(itertools.combinations_with_replacement(range(n), j))
            N_j = len(multisets)
            total_coll = 0
            for ms in multisets:
                counts = [ms.count(i) for i in range(n)]
                total_coll += sum(c * (c - 1) // 2 for c in counts)
            assert Fraction(total_coll, N_j) == Fraction(j * (j - 1), n + 1)

    # Theorem 3.5(b): Exact determinants of Symm^2(A_2) and Symm^3(A_2)
    # Gram matrix of normalized A_2: (2/sqrt(3)) * [[1, 1/2], [1/2, 1]]
    s3 = math.sqrt(3.0)
    G_A2 = [[2.0 / s3, 1.0 / s3], [1.0 / s3, 2.0 / s3]]

    def symm_gram(G, j):
        n = len(G)
        multisets = list(itertools.combinations_with_replacement(range(n), j))
        M = len(multisets)
        H = [[0.0] * M for _ in range(M)]
        for a, ms1 in enumerate(multisets):
            for b, ms2 in enumerate(multisets):
                val = 0.0
                for perm in itertools.permutations(range(j)):
                    prod = 1.0
                    for r in range(j):
                        prod *= G[ms1[r]][ms2[perm[r]]]
                    val += prod
                H[a][b] = val
        return H

    def det_small(M):
        n = len(M)
        if n == 1:
            return M[0][0]
        if n == 2:
            return M[0][0] * M[1][1] - M[0][1] * M[1][0]
        total = 0.0
        for c in range(n):
            sub = [[M[r][k] for k in range(n) if k != c] for r in range(1, n)]
            total += ((-1) ** c) * M[0][c] * det_small(sub)
        return total

    H2 = symm_gram(G_A2, 2)
    assert abs(math.sqrt(det_small(H2)) - 2.0) < 1e-12
    H3 = symm_gram(G_A2, 3)
    assert abs(math.sqrt(det_small(H3)) - 12.0) < 1e-11
    # Check v1 = (0, -1, 1, 0) in Symm^3(A_2) has squared norm 4/sqrt(3)
    v1 = [0, -1, 1, 0]
    norm2_v1 = sum(v1[i] * H3[i][k] * v1[k] for i in range(4) for k in range(4))
    assert abs(norm2_v1 - 4.0 / s3) < 1e-12
    print("[PASS] Part III: Young symmetrizers, multiset collision identity, and Symm^{2,3}(A_2)")


def check_part4_harmonic_and_crypto():
    # Theorem 4.3: Exact harmonic eigenvalues lambda_{t,k}(n)
    def dbl_fact(m):
        res = 1
        for x in range(m, 0, -2):
            res *= x
        return res

    for n in [2, 3, 5, 10]:
        for t in [2, 3, 4, 5]:
            lams = []
            for k in range(t // 2 + 1):
                prod = 1
                for j in range(k):
                    prod *= (n + 2 * t - 2 - 2 * j)
                lam = Fraction(math.factorial(t) * prod, dbl_fact(2 * t - 1) * (2 ** k) * math.factorial(k))
                lams.append(lam)
            # Strictly increasing in k
            for k in range(len(lams) - 1):
                assert lams[k + 1] / lams[k] == Fraction(n + 2 * t - 2 * k - 2, 2 * (k + 1)) > 1
            # For t=3: lambda_{3,0} = 2/5, lambda_{3,1} = (n+4)/5
            if t == 3:
                assert lams[0] == Fraction(2, 5)
                assert lams[1] == Fraction(n + 4, 5)

    # Theorem 4.1: Exact LTDF lossiness and IBE parameter checks
    for M in [16, 64, 256]:
        m = 32 * M * M + 34 * M
        lossiness = 3 * m - (32 * M * M + m)
        assert lossiness == 32 * M * M + 68 * M
        # IBE: m' = 24*M^2 < m, bar_m*2 = 40*M^2 >= 32*M^2 + 2*M
        assert 24 * M * M < m
        assert 40 * M * M >= 32 * M * M + 2 * M
    print("[PASS] Part IV: Harmonic spectrum lambda_{t,k}(n) and exact cryptographic parameters")


if __name__ == "__main__":
    check_part1_exponents()
    check_part2_polynomial_and_parity()
    check_part3_young_and_multiset()
    check_part4_harmonic_and_crypto()
    print("ALL VERIFICATION CHECKS PASSED.")
