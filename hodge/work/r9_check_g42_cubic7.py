"""
r9_check_g42_cubic7.py
Test exact smoothness and Griffiths period map rank (out of 16) for all
mu_4 x mu_2 Cubic 7-fold (P^8, d=3) signature-(4,4) candidates!
"""

import itertools
import numpy as np
import sympy as sp

from r9_verify_candidates import build_monomials, rref_mod_p


def mon_w42(exp, weights):
    a = sum(e * w[0] for e, w in zip(exp, weights)) % 4
    b = sum(e * w[1] for e, w in zip(exp, weights)) % 2
    return (a, b)


def jac_basis_g42(N, d, weights, w_F, F_dict, target_deg, target_w, p):
    num_vars = N + 1
    all_mons = [e for e in build_monomials(num_vars, target_deg)
                if mon_w42(e, weights) == target_w]
    mon_to_idx = {e: i for i, e in enumerate(all_mons)}
    dim_S = len(all_mons)

    partials = []
    for j in range(num_vars):
        dj = {}
        for exp, coeff in F_dict.items():
            if exp[j] > 0:
                ne = list(exp)
                ne[j] -= 1
                val = (coeff * exp[j]) % p
                if val:
                    dj[tuple(ne)] = val
        partials.append(dj)

    rel_deg = target_deg - (d - 1)
    rel_rows = []
    if rel_deg >= 0:
        for j in range(num_vars):
            req_w = ((target_w[0] - (w_F[0] - weights[j][0])) % 4,
                     (target_w[1] - (w_F[1] - weights[j][1])) % 2)
            mult_mons = [e for e in build_monomials(num_vars, rel_deg)
                         if mon_w42(e, weights) == req_w]
            for mm in mult_mons:
                row = np.zeros(dim_S, dtype=np.int64)
                for pexp, pcoeff in partials[j].items():
                    prod = tuple(a + b for a, b in zip(mm, pexp))
                    row[mon_to_idx[prod]] = (row[mon_to_idx[prod]] + pcoeff) % p
                rel_rows.append(row)

    if rel_rows:
        pivots, rref = rref_mod_p(np.array(rel_rows, dtype=np.int64), p)
    else:
        pivots, rref = [], np.zeros((0, dim_S), dtype=np.int64)

    piv_set = set(pivots)
    basis_cols = [c for c in range(dim_S) if c not in piv_set]
    basis_mons = [all_mons[c] for c in basis_cols]

    red_mat = np.zeros((dim_S, len(basis_cols)), dtype=np.int64)
    for k_idx, c in enumerate(basis_cols):
        red_mat[c, k_idx] = 1
    for row_i, piv in enumerate(pivots):
        for k_idx, c in enumerate(basis_cols):
            red_mat[piv, k_idx] = (-rref[row_i, c]) % p

    return all_mons, mon_to_idx, basis_mons, red_mat


def test_candidate(weights, chi, p=10007, seed=123):
    N, d = 8, 3
    w_F = (0, 0)
    rng = np.random.default_rng(seed)
    F_mons = [e for e in build_monomials(9, 3) if mon_w42(e, weights) == (0, 0)]
    F_dict = {e: int(rng.integers(1, p)) for e in F_mons}

    Wa = sum(w[0] for w in weights) % 4
    Wb = sum(w[1] for w in weights) % 2
    # k=3 (7-fold): deg_in = 4*3 - 9 = 3, deg_out = 5*3 - 9 = 6
    w_in = ((chi[0] - Wa) % 4, (chi[1] - Wb) % 2)
    w_out = w_in

    _, _, b_def, _ = jac_basis_g42(N, d, weights, w_F, F_dict, 3, (0, 0), p)
    _, _, b_in, _ = jac_basis_g42(N, d, weights, w_F, F_dict, 3, w_in, p)
    _, m2i_out, b_out, red_out = jac_basis_g42(N, d, weights, w_F, F_dict, 6, w_out, p)

    n_in, n_out = len(b_in), len(b_out)
    # Note: if F is SINGULAR, n_in or n_out will be LARGER than expected (4,4)!
    rows = []
    for g in b_def:
        M = np.zeros((n_in, n_out), dtype=np.int64)
        for i, inp in enumerate(b_in):
            prod = tuple(a + b for a, b in zip(g, inp))
            M[i] = red_out[m2i_out[prod]]
        rows.append(M.flatten())
    pivs, _ = rref_mod_p(np.array(rows, dtype=np.int64), p)
    rank = len(pivs)
    smooth_ind = "EXPECTED(4,4)" if (n_in == 4 and n_out == 4) else f"SINGULAR!({n_in},{n_out})"
    print(f"  w={weights} chi={chi} | {smooth_ind} | dim_def={len(b_def)} | rank(dP)={rank}/16")


if __name__ == "__main__":
    # Representative candidates from each equivalence class (by weight mults):
    cands = [
        (((0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 1), (1, 0), (2, 0), (3, 0)), (1, 0)),
        (((0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (1, 0), (2, 0), (2, 1), (3, 0)), (1, 0)),
        (((0, 0), (0, 0), (0, 0), (0, 0), (0, 1), (1, 0), (2, 0), (2, 0), (3, 0)), (1, 0)),
        (((0, 0), (0, 0), (0, 0), (0, 0), (1, 0), (2, 0), (2, 0), (2, 1), (3, 0)), (1, 0)),
        (((0, 0), (0, 0), (0, 0), (0, 0), (1, 0), (1, 1), (2, 0), (2, 0), (3, 0)), (1, 0)),
        (((0, 0), (0, 0), (0, 0), (0, 0), (1, 0), (1, 1), (2, 0), (2, 0), (3, 1)), (1, 1)),
        (((0, 0), (0, 0), (0, 0), (1, 0), (1, 1), (2, 0), (2, 0), (2, 0), (3, 0)), (1, 0)),
        (((0, 0), (0, 0), (0, 0), (1, 0), (1, 1), (2, 0), (2, 0), (2, 0), (3, 1)), (1, 1)),
    ]
    print("=== TESTING mu_4 x mu_2 CUBIC 7-FOLD (4,4) CANDIDATES ===")
    for w, chi in cands:
        test_candidate(w, chi)
