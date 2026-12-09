"""
r9_complete_audit.py
1. Benchmark our Griffiths period map rank code on (2,2) Weil fourfolds (dim 4)
   to verify it detects TRUE SU(2,2) dominance (rank 4/4, NOT symmetric!).
2. Check whether the rank-6/9 and rank-10/25 period map images of Cubic 5-fold,
   Quartic 3-fold, and Cubic 7-fold satisfy a bilinear symmetry S * M_g = M_g^T * S
   (proving they land in Sym^2(C^n) = tangent space to A_n, i.e., real-split A x_Z O_K!).
3. Run the expanded scan:
   - m=6 on CIs (2,2), (2,3), (2,4), (3,3), (2,2,2), (2,2,3) in P^5, P^6, P^7
   - m=3,4 on CI (2,2,2,2) in P^7, (2,4) in P^7, (3,3) in P^7, (2,2,3) in P^8,
     Quintic 5-fold (P^6, d=5), Quartic 7-fold (P^8, d=4)
   - non-cyclic mu_4 x mu_2 on Cubic 5-fold, Quartic 3-fold, Cubic 7-fold, CI (2,3) in P^5
"""

import itertools
import math
import numpy as np
import sympy as sp

from r9_griffiths_weil_scan import (
    hypersurface_hodge_jacobian,
    ci_hodge_chiy,
    ci_moduli_dim,
    necessary_smooth_hypersurface,
    necessary_smooth_ci,
    canonical_weight_configs,
    check_weil_eigenspaces,
)
from r9_verify_candidates import (
    build_monomials,
    mon_weight,
    rref_mod_p,
    jacobian_ring_quotient_basis,
)


def inspect_period_map_structure(name, N, d, m, weights, w_F, chi, p=10007, seed=123):
    """
    Compute exact Griffiths period map matrices M_g (n x n) over F_p,
    their rank, AND test whether there exists an invertible n x n matrix S
    such that (S M_g)^T = S M_g for all g (i.e. image lies in Sym^2(C^n)!).
    """
    rng = np.random.default_rng(seed)
    num_vars = N + 1
    n_Y = N - 1
    k = (n_Y - 1) // 2
    W = sum(weights) % m

    F_mons = [e for e in build_monomials(num_vars, d) if mon_weight(e, weights, m) == w_F % m]
    F_dict = {e: int(rng.integers(1, p)) for e in F_mons}

    deg_in = (k + 1) * d - (N + 1)
    deg_out = (k + 2) * d - (N + 1)
    w_in = (chi - W + (k + 1) * w_F) % m
    w_out = (chi - W + (k + 2) * w_F) % m

    _, _, basis_def, _ = jacobian_ring_quotient_basis(N, d, m, weights, w_F, F_dict, d, w_F, p)
    _, _, basis_in, _ = jacobian_ring_quotient_basis(N, d, m, weights, w_F, F_dict, deg_in, w_in, p)
    _, mon_to_idx_out, basis_out, red_out = jacobian_ring_quotient_basis(
        N, d, m, weights, w_F, F_dict, deg_out, w_out, p
    )

    n = len(basis_in)
    assert n == len(basis_out), f"Not balanced: {n} vs {len(basis_out)}"

    mats = []
    rows = []
    for g_exp in basis_def:
        M_g = np.zeros((n, n), dtype=np.int64)
        for i_idx, in_exp in enumerate(basis_in):
            prod_exp = tuple(a + b for a, b in zip(g_exp, in_exp))
            col_idx = mon_to_idx_out[prod_exp]
            M_g[i_idx] = red_out[col_idx]
        mats.append(M_g)
        rows.append(M_g.flatten())

    period_mat = np.array(rows, dtype=np.int64)
    pivots, _ = rref_mod_p(period_mat, p)
    rank = len(pivots)

    # Test existence of nonzero n x n matrix S such that M_g @ S = (M_g @ S)^T for all g
    # Wait: M_g is (dim_in x dim_out), where M_g[i, j] is coeff of out_j in g * in_i.
    # A bilinear pairing between in and out is an n x n matrix S; symmetry is (M_g @ S) symmetric
    # i.e. (M_g @ S)[a, b] == (M_g @ S)[b, a] for all 0 <= a < b < n and all g!
    eq_rows = []
    for M_g in mats:
        for a in range(n):
            for b in range(a + 1, n):
                # sum_k M_g[a, k] S[k, b] - sum_k M_g[b, k] S[k, a] == 0
                row = np.zeros(n * n, dtype=np.int64)
                for kk in range(n):
                    row[kk * n + b] = (row[kk * n + b] + M_g[a, kk]) % p
                    row[kk * n + a] = (row[kk * n + a] - M_g[b, kk]) % p
                eq_rows.append(row)
    eq_mat = np.array(eq_rows, dtype=np.int64)
    s_pivots, s_rref = rref_mod_p(eq_mat, p)
    null_dim = n * n - len(s_pivots)

    # Also check if there is an INVERTIBLE S in the nullspace
    inv_S_exists = False
    if null_dim > 0:
        free_cols = [c for c in range(n * n) if c not in set(s_pivots)]
        # Build a random combination of nullspace basis vectors
        vec = np.zeros(n * n, dtype=np.int64)
        for fc in free_cols:
            c_rand = int(rng.integers(1, p))
            vec[fc] = c_rand
            for row_i, piv in enumerate(s_pivots):
                vec[piv] = (vec[piv] - c_rand * s_rref[row_i, fc]) % p
        S = vec.reshape((n, n))
        # Check det(S) mod p using sympy Matrix
        det_S = int(sp.Matrix(S.tolist()).det()) % p
        inv_S_exists = (det_S != 0)

    sym_dim = n * (n + 1) // 2
    print(f"  {name} | m={m} w={weights} wF={w_F} chi={chi} | sig=({n},{n})")
    print(f"    dim_def={len(basis_def)}, rank(dP)={rank}/{n*n} (Sym^2 dim={sym_dim}), "
          f"dim{{S : M_g S sym}}={null_dim}, invertible S? {inv_S_exists}")
    return rank, null_dim, inv_S_exists


def run_part1_and_2():
    print("=== PART 1: BENCHMARK ON (2,2) WEIL FOURFOLDS (Shimura dim = 4) ===")
    inspect_period_map_structure("Cubic 3-fold", 4, 3, 3, (0, 0, 1, 1, 2), 0, chi=1)
    inspect_period_map_structure("Cubic 5-fold", 6, 3, 6, (0, 0, 0, 2, 2, 3, 4), 0, chi=2)
    inspect_period_map_structure("Cubic 5-fold", 6, 3, 6, (0, 0, 0, 2, 3, 3, 4), 0, chi=1)
    inspect_period_map_structure("Cubic 5-fold", 6, 3, 6, (0, 0, 1, 2, 2, 4, 4), 0, chi=2)

    print("\n=== PART 2: SYMMETRY / REAL-SPLIT DIAGNOSTIC ON (3,3) AND (5,5) CANDIDATES ===")
    inspect_period_map_structure("Cubic 5-fold (3,3)", 6, 3, 6, (0, 0, 0, 2, 3, 3, 4), 0, chi=2)
    inspect_period_map_structure("Quartic 3-fold (3,3)", 4, 4, 6, (0, 0, 2, 3, 4), 0, chi=2)
    inspect_period_map_structure("Cubic 7-fold (5,5)", 8, 3, 6, (0, 0, 0, 0, 0, 0, 2, 3, 4), 0, chi=2)


def run_part3_expanded_scan():
    print("\n=== PART 3: EXPANDED SCAN (Additional Hypersurfaces & CIs, m=3,4,6) ===")
    extra_hyp = [
        (6, 5, "Quintic 5-fold (P^6, d=5)", (3, 4, 6)),
        (8, 4, "Quartic 7-fold (P^8, d=4)", (3, 4)),
    ]
    extra_ci = [
        (5, (2, 2), "CI (2,2) 3-fold in P^5", (6,)),
        (5, (2, 3), "CI (2,3) 3-fold in P^5", (6,)),
        (5, (2, 4), "CI (2,4) 3-fold in P^5", (6,)),
        (5, (3, 3), "CI (3,3) 3-fold in P^5", (6,)),
        (6, (2, 2, 2), "CI (2,2,2) 3-fold in P^6", (6,)),
        (6, (2, 2, 3), "CI (2,2,3) 3-fold in P^6", (6,)),
        (7, (2, 2, 2, 2), "CI (2,2,2,2) 3-fold in P^7", (3, 4)),
        (7, (2, 4), "CI (2,4) 5-fold in P^7", (3, 4)),
        (7, (3, 3), "CI (3,3) 5-fold in P^7", (3, 4)),
        (8, (2, 2, 3), "CI (2,2,3) 5-fold in P^8", (3, 4)),
    ]

    hits = []
    for N, d, name, ms in extra_hyp:
        n_Y = N - 1
        for m in ms:
            configs = canonical_weight_configs(N, (d,), m)
            n_ns = 0
            for weights, (w_F,) in configs:
                if not necessary_smooth_hypersurface(N, d, m, weights, w_F):
                    continue
                n_ns += 1
                hodge, dim_M = hypersurface_hodge_jacobian(N, d, m, weights, w_F)
                for h in check_weil_eigenspaces(hodge, n_Y, m):
                    if h['balanced'] and h['n'] in (3, 4):
                        hits.append((name, N, (d,), m, weights, (w_F,), h['chi'], h['n'], dim_M))
            print(f"  {name}, m={m}: {len(configs)} configs, {n_ns} pass nec-smooth")

    for N, degs, name, ms in extra_ci:
        n_Y = N - len(degs)
        for m in ms:
            configs = canonical_weight_configs(N, degs, m)
            n_ns = 0
            for weights, w_Fs in configs:
                if not necessary_smooth_ci(N, degs, m, weights, w_Fs):
                    continue
                n_ns += 1
                hodge = ci_hodge_chiy(N, degs, m, weights, w_Fs)
                for h in check_weil_eigenspaces(hodge, n_Y, m):
                    if h['balanced'] and h['n'] in (3, 4):
                        dim_M = ci_moduli_dim(N, degs, m, weights, w_Fs)
                        hits.append((name, N, degs, m, weights, w_Fs, h['chi'], h['n'], dim_M))
            print(f"  {name}, m={m}: {len(configs)} configs, {n_ns} pass nec-smooth")

    print("\n--- EXPANDED SCAN HITS FOR (3,3) AND (4,4) ---")
    for target_n in (3, 4):
        target_dim = target_n ** 2
        hn = [x for x in hits if x[7] == target_n]
        hn.sort(key=lambda x: -x[8])
        print(f"  Signature ({target_n},{target_n}) [target dim {target_dim}]: {len(hn)} hits")
        for x in hn[:20]:
            name, N, degs, m, w, wF, chi, n, dim_M = x
            tag = "DOMINANT_CANDIDATE" if dim_M >= target_dim else f"deficit={target_dim - dim_M}"
            print(f"    [{tag}] {name} | m={m} w={w} wF={wF} chi={chi} | dim_M={dim_M}")


if __name__ == "__main__":
    run_part1_and_2()
    run_part3_expanded_scan()
