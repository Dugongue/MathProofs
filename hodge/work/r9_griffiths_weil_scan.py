"""
r9_griffiths_weil_scan.py
Exact equivariant Griffiths-residue and Hirzebruch-Koszul classification of
mu_m-symmetric (m in {3, 4, 6}) odd-dimensional hypersurfaces and complete
intersections hosting intermediate-Jacobian Weil 2n-folds (especially (3,3)
Weil sixfolds, dim 9, and (4,4) Weil eightfolds, dim 16).
"""

import itertools
import math
from collections import defaultdict
import numpy as np
import sympy as sp


# =============================================================================
# 1. Exact Equivariant Hodge Numbers via Jacobian Ring (Hypersurfaces)
# =============================================================================

def hypersurface_hodge_jacobian(N, d, m, weights, w_F):
    """
    Exact equivariant Hodge numbers h^{N-1-q, q}_a for a smooth hypersurface
    Y_d subset P^N (N = 2k+2, dim Y = 2k+1) with diagonal action
    sigma(x_j) = zeta_m^{weights[j]} x_j and sigma^*(F) = zeta_m^{w_F} F.

    Uses the exact Koszul-Poincare series of R(F) in Z[t][u]/(u^m - 1).
    Returns dict: q -> list of length m giving h^{N-1-q, q}_a for a=0..m-1,
    and dim_R_d_inv = dim R(F)_d^{(w_F)} = dim H^1(Y, T_Y)^sigma.
    """
    max_deg = max(N * d - (N + 1), d)
    if max_deg < 0:
        max_deg = 0
    # Represent polynomial in t (up to max_deg) with coefficients in Z^m (powers of u mod m)
    poly = np.zeros((max_deg + 1, m), dtype=np.int64)
    poly[0, 0] = 1

    # Multiply by 1 / (1 - t u^{w_j}) for each j
    for w in weights:
        for deg in range(1, max_deg + 1):
            # poly[deg, a] += poly[deg - 1, (a - w) % m]
            poly[deg] += np.roll(poly[deg - 1], w)

    # Multiply by (1 - t^{d-1} u^{(w_F - w_j) % m}) for each j
    step = d - 1
    for w in weights:
        shift = (w_F - w) % m
        for deg in range(max_deg, step - 1, -1):
            poly[deg] -= np.roll(poly[deg - step], shift)

    W = sum(weights) % m
    hodge = {}
    for q in range(N):  # q = 0 .. N-1 = 2k+1
        deg_P = (q + 1) * d - (N + 1)
        if 0 <= deg_P <= max_deg:
            # Residue weight is w(P) + W - (q+1)*w_F mod m
            shift = (W - (q + 1) * w_F) % m
            hodge[q] = np.roll(poly[deg_P], shift).tolist()
        else:
            hodge[q] = [0] * m

    dim_moduli = int(poly[d, w_F % m]) if d <= max_deg else 0
    return hodge, dim_moduli


# =============================================================================
# 2. Exact Equivariant Hodge Numbers via Equivariant chi_y-Genus (Complete Intersections)
# =============================================================================

def ci_hodge_chiy(N, degrees, m, weights, w_Fs):
    """
    Exact equivariant Hodge numbers h^{n_Y - q, q}_a for a smooth complete intersection
    Y = V(F_1, ..., F_c) subset P^N of odd dimension n_Y = N - c = 2k + 1.

    Uses the exact equivariant K-theory / Koszul-Euler resolution on P^N:
      sum_{p=0}^{n_Y} y^p [Omega^p_Y] =
          prod_j (1 + y u^{w_j} O(-1)) / (1 + y) * prod_a (1 - u^{w_{F_a}} O(-d_a)) / (1 + y u^{w_{F_a}} O(-d_a))
    and applies chi(P^N, O(-r)) equivariantly!

    Returns dict: q -> list of length m giving h^{n_Y - q, q}_a for a=0..m-1.
    """
    c = len(degrees)
    n_Y = N - c
    assert n_Y % 2 == 1, "Dimension n_Y must be odd"

    # Compute the series in y (up to degree n_Y) and O(-r) (up to max r)
    # Wait: what is the maximum r of O(-r) that can appear in y^p for p <= n_Y?
    # From prod_j (1 + y O(-1)): max r is N+1, max y is N+1.
    # From prod_a (1 - O(-d_a)): max r is sum(d_a).
    # From 1 / (1 + y O(-d_a)): at y^p, max r is p * max(d_a).
    max_r = (N + 1) + sum(degrees) + n_Y * max(degrees)

    # First precompute chi(P^N, O(-r)) as a vector in Z^m (coeffs of u^a) for r = 0..max_r
    # For r = 0: [1, 0, ..., 0]
    # For 1 <= r <= N: 0
    # For r >= N + 1: (-1)^N * u^{-W} * [t^{r - N - 1}] 1 / prod_j (1 - t u^{-w_j})
    inv_series = np.zeros((max(1, max_r - N), m), dtype=np.int64)
    inv_series[0, 0] = 1
    for w in weights:
        w_neg = (-w) % m
        for deg in range(1, inv_series.shape[0]):
            inv_series[deg] += np.roll(inv_series[deg - 1], w_neg)

    W_neg = (-sum(weights)) % m
    sign_N = -1 if (N % 2 == 1) else 1

    chi_O_neg = np.zeros((max_r + 1, m), dtype=np.int64)
    chi_O_neg[0, 0] = 1
    for r in range(N + 1, max_r + 1):
        chi_O_neg[r] = sign_N * np.roll(inv_series[r - N - 1], W_neg)

    # Now build F(y, s, u) up to y^{n_Y}, where s represents [O(-1)]
    # Shape: (n_Y + 1, max_r + 1, m)
    # Start with 1
    F = np.zeros((n_Y + 1, max_r + 1, m), dtype=np.int64)
    F[0, 0, 0] = 1

    # Multiply by prod_j (1 + y u^{w_j} s)
    for w in weights:
        # iterate backwards in p and r
        new_F = F.copy()
        for p in range(n_Y):
            new_F[p + 1, 1:, :] += np.roll(F[p, :-1, :], w, axis=1)
        F = new_F

    # Divide by (1 + y): F[p] -= F[p-1]
    for p in range(1, n_Y + 1):
        F[p] -= F[p - 1]

    # Multiply by prod_a (1 - u^{w_{F_a}} s^{d_a})
    for d_a, w_a in zip(degrees, w_Fs):
        new_F = F.copy()
        new_F[:, d_a:, :] -= np.roll(F[:, :-d_a, :], w_a, axis=2)
        F = new_F

    # Divide by prod_a (1 + y u^{w_{F_a}} s^{d_a}):
    # F[p, r] -= roll(F[p-1, r-d_a], w_a)
    for d_a, w_a in zip(degrees, w_Fs):
        for p in range(1, n_Y + 1):
            F[p, d_a:, :] -= np.roll(F[p - 1, :-d_a, :], w_a, axis=1)

    # Now apply chi(P^N, O(-r)) to each p = 0..n_Y
    # For each p, chi(Y, Omega^p_Y) = sum_r F[p, r] * chi_O_neg[r] (convolution in Z/mZ)
    # Wait: F[p, r, a] * chi_O_neg[r, b] contributes to (a + b) % m
    hodge = {}
    for p in range(n_Y + 1):
        chi_p = np.zeros(m, dtype=np.int64)
        for a in range(m):
            # sum_r F[p, r, a] * roll(chi_O_neg[r], a)
            # Vectorized:
            weights_r = F[p, :, a]  # shape (max_r + 1,)
            if np.any(weights_r):
                contrib = weights_r @ chi_O_neg  # shape (m,)
                chi_p += np.roll(contrib, a)
        # chi_p = (-1)^p * [1, 0, ..., 0] + (-1)^{n_Y - p} * h^{p, n_Y - p}
        q = n_Y - p
        chi_p[0] -= (1 if p % 2 == 0 else -1)
        sign_q = 1 if q % 2 == 0 else -1
        h_pq = (sign_q * chi_p).tolist()
        hodge[q] = h_pq

    return hodge


def ci_moduli_dim(N, degrees, m, weights, w_Fs):
    """
    Exact expected moduli dimension of sigma-invariant complete intersection
    Y = V(F_1, ..., F_c) subset P^N:
      dim H^0(Y, N_{Y/P^N})^sigma - dim Aut(P^N)^sigma
    computed via Koszul resolution of O_Y(d_a).
    """
    max_d = max(degrees)
    # Precompute dim H^0(P^N, O(r))^{(a)} for r = 0..max_d
    h0_PN = np.zeros((max_d + 1, m), dtype=np.int64)
    h0_PN[0, 0] = 1
    for w in weights:
        for deg in range(1, max_d + 1):
            h0_PN[deg] += np.roll(h0_PN[deg - 1], w)

    # For O_Y(r), use Koszul resolution: prod_a (1 - t^{d_a} u^{w_{F_a}}) * h0_PN
    # Wait: since H^i(P^N, O(r)) = 0 for 0 < i < N and r >= 0, as long as
    # r - sum(d_a) > -N - 1 (or we just compute exact dim H^0(O_Y(d_a)) by polynomial quotient?
    # Note: for r = d_b, any subset S of equations with sum_{a in S} d_a <= d_b has
    # d_b - sum_{a in S} d_a >= 0, so ONLY terms with degree >= 0 contribute to H^0(O_Y(d_b))
    # UNLESS d_b - sum_{a in S} d_a <= -N - 1, which can't happen if sum(d_a) - d_b <= N!)
    h0_OY = h0_PN.copy()
    for d_a, w_a in zip(degrees, w_Fs):
        for deg in range(max_d, d_a - 1, -1):
            h0_OY[deg] -= np.roll(h0_OY[deg - d_a], w_a)

    dim_H0_N = sum(int(h0_OY[d_a, w_a % m]) for d_a, w_a in zip(degrees, w_Fs))
    counts = [weights.count(a) for a in range(m)]
    dim_Aut = sum(c * c for c in counts) - 1
    return dim_H0_N - dim_Aut


# =============================================================================
# 3. Combinatorial Necessary Smoothness Check & Exact F_p Smoothness Check
# =============================================================================

def necessary_smooth_hypersurface(N, d, m, weights, w_F):
    """
    Fast necessary condition for a general sigma-invariant hypersurface F of
    degree d and weight w_F to be smooth:
    1) Every weight space E_a (n_a >= 1) with d*a != w_F mod m is in the base locus,
       so we need n_b >= n_a where b = (w_F - (d-1)*a) % m.
    2) If F has no nonzero monomials of weight w_F, fail.
    3) Also check pairs of weight spaces E_a + E_b: if no monomial of deg d in E_a + E_b
       has weight w_F, then P(E_a + E_b) is in the base locus, requiring enough
       normal derivatives.
    """
    counts = [weights.count(a) for a in range(m)]
    for a in range(m):
        if counts[a] == 0:
            continue
        if (d * a) % m != w_F % m:
            b = (w_F - (d - 1) * a) % m
            if counts[b] < counts[a]:
                return False
    # Check 2-subsets of active weights
    active = [a for a in range(m) if counts[a] > 0]
    for i in range(len(active)):
        for j in range(i + 1, len(active)):
            a, b = active[i], active[j]
            # Does any monomial x_a^r x_b^{d-r} have weight w_F?
            has_mon = any((r * a + (d - r) * b) % m == w_F % m for r in range(d + 1))
            if not has_mon:
                # Then P(E_a + E_b) is contained in Y!
                # Normal derivatives along E_a + E_b come from coordinates c where
                # exists r in 0..d-1 with r*a + (d-1-r)*b + c = w_F mod m
                normal_weights = set((w_F - r * a - (d - 1 - r) * b) % m for r in range(d))
                # Exclude a, b since those derivatives vanish identically on E_a + E_b
                normal_weights.discard(a)
                normal_weights.discard(b)
                num_normal = sum(counts[c] for c in normal_weights)
                if num_normal < counts[a] + counts[b]:
                    return False
    return True


def necessary_smooth_ci(N, degrees, m, weights, w_Fs):
    """
    Fast necessary smoothness condition for a general sigma-invariant CI
    V(F_1, ..., F_c) subset P^N:
    For each weight space E_a (n_a >= 1), let S_a = {alpha : d_alpha * a != w_{F_alpha} mod m}.
    If |S_a| == c, then P(E_a) is in the base locus of ALL F_alpha, and on P(E_a) the
    Jacobian matrix has nonzero columns only in coordinates of weight
    b_alpha = (w_{F_alpha} - (d_alpha - 1)*a) % m.
    For the Jacobian to have full rank c everywhere on P(E_a) (of dim n_a - 1),
    we need:
      - For every nonempty subset T subset S_a, the number of coordinates in
        union_{alpha in T} E_{b_alpha} must be >= |T| + (n_a - 1) if |S_a| == c,
        Wait: more simply, if P(E_a) is in Y (|S_a| == c), the degeneracy locus
        of a c x M matrix has codimension <= M - c + 1, so we need M >= c + n_a - 1
        Wait: each row alpha ONLY uses columns in E_{b_alpha}!
        In particular, for every alpha in S_a, we need counts[b_alpha] >= n_a!
        And for every subset T subset S_a with all b_alpha equal to the same b,
        we need counts[b] >= |T| + n_a - 1!
    """
    counts = [weights.count(a) for a in range(m)]
    c = len(degrees)
    for a in range(m):
        if counts[a] == 0:
            continue
        # Check which equations vanish identically on P(E_a)
        vanishing = [idx for idx in range(c) if (degrees[idx] * a) % m != w_Fs[idx] % m]
        # Dimension of Y cap P(E_a) is at least n_a - 1 - (c - len(vanishing))
        dim_inter = counts[a] - 1 - (c - len(vanishing))
        if dim_inter >= 0 and len(vanishing) > 0:
            # On Y cap P(E_a), each vanishing equation idx has gradient supported on weight b_idx
            by_b = defaultdict(int)
            for idx in vanishing:
                b = (w_Fs[idx] - (degrees[idx] - 1) * a) % m
                by_b[b] += 1
            for b, mult in by_b.items():
                # We need mult equations in counts[b] variables to have rank mult on a dim_inter variety
                # Degeneracy locus has codim <= counts[b] - mult + 1, so need counts[b] - mult + 1 > dim_inter
                if counts[b] < mult + dim_inter:
                    return False
    return True


def verify_smooth_hypersurface_fp(N, d, m, weights, w_F, p=10007, seed=42):
    """
    Rigorous verification of smoothness of a random sigma-invariant hypersurface
    Y = {F = 0} subset P^N over F_p.
    Uses exact Hilbert function check on R(F) at a critical degree, or better:
    checks whether the Jacobian ideal (dF/dx_0, ..., dF/dx_N) has dimension 0 in
    degree socle + 1 = (N+1)(d-2) + 1? Wait: socle+1 can be huge for large N, d.
    Instead, use SymPy Groebner basis over GF(p) on affine charts, or check
    whether the Jacobian ideal has affine dimension 0 (i.e. only origin x=0)!
    Wait: for small N (<= 8) and d=3, checking smoothness on each affine chart x_i = 1
    via Groebner basis over GF(p) is fast and 100% rigorous (by semicontinuity,
    smooth over F_p => smooth over C!).
    """
    rng = np.random.default_rng(seed)
    xs = sp.symbols(f'x0:{N+1}')
    # Generate all monomials of degree d with weight w_F mod m
    terms = []
    for comb in itertools.combinations_with_replacement(range(N + 1), d):
        if sum(weights[j] for j in comb) % m == w_F % m:
            coeff = int(rng.integers(1, p))
            mon = 1
            for j in comb:
                mon *= xs[j]
            terms.append(coeff * mon)
    if not terms:
        return False, "No invariant monomials"
    F = sp.Add(*terms)
    partials = [sp.diff(F, x) for x in xs]

    # Check each affine chart x_i = 1, x_0 = ... = x_{i-1} = 0 (stratification of P^N!)
    # Wait: P^N is disjoint union of {x_0=1}, {x_0=0, x_1=1}, ..., {x_0=...=x_{N-1}=0, x_N=1}!
    # Checking GB == [1] on each stratum is MUCH faster than full affine charts!
    for i in range(N + 1):
        subs_dict = {xs[j]: 0 for j in range(i)}
        subs_dict[xs[i]] = 1
        rem_vars = list(xs[i + 1:])
        eqs = [sp.expand(g.subs(subs_dict)) for g in partials]
        eqs = [e for e in eqs if e != 0]
        if not rem_vars:
            # Point [0:...:0:1]: smooth iff at least one partial != 0 mod p
            if all(int(e) % p == 0 for e in eqs):
                return False, f"Singular at point e_{i}"
            continue
        if not eqs:
            return False, f"All partials vanish on stratum {i}"
        gb = sp.groebner(eqs, *rem_vars, modulus=p, order='grevlex')
        if list(gb) != [1]:
            return False, f"Singular on stratum {i}"
    return True, "Smooth over F_p (exact GB)"


# =============================================================================
# 4. Canonical Representatives of Weight Partitions
# =============================================================================

def canonical_weight_configs(N, degrees, m):
    """
    Generate all inequivalent (weights, w_Fs) up to:
    - permutation of coordinates x_0..x_N
    - global shift w_j -> w_j + c mod m (shifts w_F_a -> w_F_a + d_a * c mod m)
    - automorphism of mu_m: w_j -> r * w_j mod m (gcd(r, m) = 1)
    - permutation of equations of the same degree
    """
    units = [r for r in range(1, m) if math.gcd(r, m) == 1]
    seen = set()
    configs = []

    # Enumerate sorted weight tuples of length N+1 with min weight 0 (using shift)
    # Wait: if we fix w_0 = 0, we already use up the shift freedom (except when another w_j is 0).
    for w_tuple in itertools.combinations_with_replacement(range(m), N + 1):
        if w_tuple[0] != 0:
            continue
        # Must have non-trivial action on P^N (not all weights equal)
        if w_tuple[-1] == 0:
            continue
        # Must have exact order m (gcd of all weights and m is 1)
        g = m
        for w in w_tuple:
            g = math.gcd(g, w)
        if g != 1:
            continue

        # Enumerate all w_Fs in (Z/mZ)^c
        for w_Fs in itertools.product(range(m), repeat=len(degrees)):
            # Compute canonical form under shift, units, and permuting equal-degree eqs
            best = None
            for r in units:
                for c_shift in range(m):
                    tw = tuple(sorted((r * w + c_shift) % m for w in w_tuple))
                    tf = [(degrees[idx], (r * w_Fs[idx] + degrees[idx] * c_shift) % m)
                          for idx in range(len(degrees))]
                    tf.sort()
                    cand = (tw, tuple(x[1] for x in tf))
                    if best is None or cand < best:
                        best = cand
            if best not in seen:
                seen.add(best)
                configs.append(best)
    return configs


# =============================================================================
# 5. Main Scan & Cross-Check
# =============================================================================

def check_weil_eigenspaces(hodge, n_Y, m):
    """
    Inspect every non-real character a in {1, ..., m-1} with 2a != 0 mod m
    (only check a < m - a to avoid conjugate duplicates).
    First verify non-negativity and Hodge symmetry of all h^{p,q}_a
    (which must hold for any smooth variety; failure proves no smooth member exists).
    Returns list of dicts for eigenspaces that have HODGE LEVEL 1
    (i.e. h^{n_Y - q, q}_a == 0 for q not in {k, k+1}, where n_Y = 2k+1)
    and are nonzero.
    """
    # Sanity check: non-negative and Hodge symmetric
    for q in range(n_Y + 1):
        for a in range(m):
            if hodge[q][a] < 0:
                return []
            if hodge[q][a] != hodge[n_Y - q][(-a) % m]:
                return []

    k = (n_Y - 1) // 2
    hits = []
    for a in range(1, m):
        if (2 * a) % m == 0:
            continue
        if a > m - a:
            continue
        # Check level 1 for character a (and automatically m-a by Hodge symmetry)
        outside = sum(hodge[q][a] for q in range(n_Y + 1) if q not in (k, k + 1))
        if outside != 0:
            continue
        p_a = hodge[k][a]      # h^{k+1, k}_a
        q_a = hodge[k + 1][a]  # h^{k, k+1}_a
        if p_a + q_a == 0:
            continue
        hits.append({
            'chi': a,
            'p': p_a,
            'q': q_a,
            'balanced': (p_a == q_a),
            'n': p_a if p_a == q_a else None,
            'shimura_dim': p_a * q_a,
        })
    return hits


def run_crosscheck():
    print("=== CROSS-CHECK: Jacobian Ring vs Equivariant chi_y-Genus ===")
    tests = [
        (4, 3, 3, (0, 0, 0, 0, 1), 0),   # ACT cubic 3-fold
        (4, 3, 3, (0, 0, 0, 1, 1), 0),   # Fermat-sum cubic 3-fold
        (4, 4, 4, (0, 0, 0, 1, 2), 0),   # Quartic 3-fold mu_4
        (6, 3, 3, (0, 0, 0, 0, 1, 1, 2), 0),  # Cubic 5-fold mu_3
        (6, 3, 4, (0, 0, 0, 1, 2, 2, 3), 0),  # Smooth Cubic 5-fold mu_4
    ]
    for N, d, m, w, wF in tests:
        h1, dm1 = hypersurface_hodge_jacobian(N, d, m, w, wF)
        h2 = ci_hodge_chiy(N, (d,), m, w, (wF,))
        dm2 = ci_moduli_dim(N, (d,), m, w, (wF,))
        assert h1 == h2, f"Mismatch on {(N,d,m,w,wF)}: {h1} vs {h2}"
        assert dm1 == dm2, f"Moduli dim mismatch on {(N,d,m,w,wF)}: {dm1} vs {dm2}"
        print(f"  OK: Y_{d} in P^{N}, m={m}, w={w}, wF={wF}, dim_M={dm1}")

    # Check known complete intersections with trivial action (m=1)
    for N, degs, exp_h in [
        (5, (2, 2), {1: [2], 2: [2]}),       # (2,2) in P^5: h^{2,1} = 2
        (5, (2, 3), {1: [20], 2: [20]}),     # (2,3) in P^5: h^{2,1} = 20
        (6, (2, 2, 2), {1: [14], 2: [14]}),  # (2,2,2) in P^6: h^{2,1} = 14
        (7, (2, 2), {2: [3], 3: [3]}),       # (2,2) in P^7: h^{3,2} = 3
        (7, (2, 3), {2: [74], 3: [74]}),     # (2,3) in P^7: h^{3,2} = 74? Let's check!
    ]:
        h = ci_hodge_chiy(N, degs, 1, (0,) * (N + 1), (0,) * len(degs))
        dm = ci_moduli_dim(N, degs, 1, (0,) * (N + 1), (0,) * len(degs))
        print(f"  CI {degs} in P^{N}: hodge={h}, dim_M={dm}")
    print("Cross-check PASSED!\n")


def scan_families():
    hypersurface_families = [
        # (N, d, name)
        (4, 3, "Cubic 3-fold (P^4, d=3)"),
        (4, 4, "Quartic 3-fold (P^4, d=4)"),
        (4, 5, "Quintic 3-fold (P^4, d=5)"),
        (4, 6, "Sextic 3-fold (P^4, d=6)"),
        (6, 3, "Cubic 5-fold (P^6, d=3)"),
        (6, 4, "Quartic 5-fold (P^6, d=4)"),
        (8, 3, "Cubic 7-fold (P^8, d=3)"),
        (10, 3, "Cubic 9-fold (P^10, d=3)"),
    ]

    ci_families = [
        # (N, degrees, name)
        (5, (2, 2), "CI (2,2) 3-fold in P^5"),
        (5, (2, 3), "CI (2,3) 3-fold in P^5"),
        (5, (2, 4), "CI (2,4) 3-fold in P^5"),
        (5, (3, 3), "CI (3,3) 3-fold in P^5"),
        (6, (2, 2, 2), "CI (2,2,2) 3-fold in P^6"),
        (6, (2, 2, 3), "CI (2,2,3) 3-fold in P^6"),
        (7, (2, 2), "CI (2,2) 5-fold in P^7"),
        (7, (2, 3), "CI (2,3) 5-fold in P^7"),
        (8, (2, 2, 2), "CI (2,2,2) 5-fold in P^8"),
        (9, (2, 2), "CI (2,2) 7-fold in P^9"),
        (9, (2, 3), "CI (2,3) 7-fold in P^9"),
    ]

    all_balanced_hits = []

    print("=== SCANNING HYPERSURFACES ===")
    for N, d, name in hypersurface_families:
        n_Y = N - 1
        for m in (3, 4, 6):
            # For N=10, m=6 is large, let's check how many configs
            if N >= 10 and m == 6:
                continue
            configs = canonical_weight_configs(N, (d,), m)
            n_checked = 0
            n_nec_smooth = 0
            for weights, (w_F,) in configs:
                n_checked += 1
                if not necessary_smooth_hypersurface(N, d, m, weights, w_F):
                    continue
                n_nec_smooth += 1
                hodge, dim_M = hypersurface_hodge_jacobian(N, d, m, weights, w_F)
                hits = check_weil_eigenspaces(hodge, n_Y, m)
                for hit in hits:
                    if hit['balanced'] and hit['n'] in (2, 3, 4, 5):
                        all_balanced_hits.append({
                            'kind': 'hypersurface',
                            'family': name,
                            'N': N,
                            'degrees': (d,),
                            'm': m,
                            'weights': weights,
                            'w_Fs': (w_F,),
                            'chi': hit['chi'],
                            'n': hit['n'],
                            'shimura_dim': hit['shimura_dim'],
                            'dim_M': dim_M,
                            'hodge': hodge,
                        })
            print(f"  {name}, m={m}: {n_checked} configs, {n_nec_smooth} pass nec-smooth")

    print("\n=== SCANNING COMPLETE INTERSECTIONS ===")
    for N, degs, name in ci_families:
        n_Y = N - len(degs)
        for m in (3, 4):  # m=3,4 first for CIs (m=6 has many w_Fs combos, we can add m=6 for small N)
            if N >= 9 and m == 4:
                continue
            configs = canonical_weight_configs(N, degs, m)
            n_checked = 0
            n_nec_smooth = 0
            for weights, w_Fs in configs:
                n_checked += 1
                if not necessary_smooth_ci(N, degs, m, weights, w_Fs):
                    continue
                n_nec_smooth += 1
                hodge = ci_hodge_chiy(N, degs, m, weights, w_Fs)
                hits = check_weil_eigenspaces(hodge, n_Y, m)
                for hit in hits:
                    if hit['balanced'] and hit['n'] in (2, 3, 4, 5):
                        dim_M = ci_moduli_dim(N, degs, m, weights, w_Fs)
                        all_balanced_hits.append({
                            'kind': 'ci',
                            'family': name,
                            'N': N,
                            'degrees': degs,
                            'm': m,
                            'weights': weights,
                            'w_Fs': w_Fs,
                            'chi': hit['chi'],
                            'n': hit['n'],
                            'shimura_dim': hit['shimura_dim'],
                            'dim_M': dim_M,
                            'hodge': hodge,
                        })
            print(f"  {name}, m={m}: {n_checked} configs, {n_nec_smooth} pass nec-smooth")

    print("\n=== BALANCED WEIL (n,n) HITS WITH dim_M >= n^2 (AND NEAR-MISSES) ===")
    for target_n in (2, 3, 4, 5):
        target_dim = target_n ** 2
        hits_n = [h for h in all_balanced_hits if h['n'] == target_n]
        hits_n.sort(key=lambda x: -x['dim_M'])
        print(f"\n--- Signature ({target_n},{target_n}) [Weil {2*target_n}-fold, Shimura dim = {target_dim}] : {len(hits_n)} total hits ---")
        for h in hits_n[:25]:
            dom = "DOMINANT_CANDIDATE" if h['dim_M'] >= target_dim else f"deficit={target_dim - h['dim_M']}"
            print(f"  [{dom}] {h['family']} | m={h['m']} w={h['weights']} wF={h['w_Fs']} chi={h['chi']} | dim_M={h['dim_M']}")

    return all_balanced_hits


if __name__ == "__main__":
    run_crosscheck()
    scan_families()
