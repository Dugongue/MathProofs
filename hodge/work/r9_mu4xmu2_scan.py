"""
r9_mu4xmu2_scan.py
Exact equivariant Griffiths-residue scan for non-cyclic G = mu_4 x mu_2
acting diagonally on odd-dimensional hypersurfaces:
- Quartic 3-fold (P^4, d=4)
- Cubic 5-fold (P^6, d=3)
- Cubic 7-fold (P^8, d=3)
Checks for balanced (3,3) [dim >= 9] and (4,4) [dim >= 16] level-1 eigenspaces!
"""

import itertools
import numpy as np


def hypersurface_hodge_g42(N, d, weights, w_F):
    """
    G = Z/4Z x Z/2Z (8 elements indexed by 2*a + b, a in 0..3, b in 0..1).
    weights: tuple of (a_j, b_j) pairs of length N+1.
    w_F: (a_F, b_F).
    """
    max_deg = max(N * d - (N + 1), d)
    # poly shape: (max_deg + 1, 4, 2)
    poly = np.zeros((max_deg + 1, 4, 2), dtype=np.int64)
    poly[0, 0, 0] = 1

    for wa, wb in weights:
        for deg in range(1, max_deg + 1):
            poly[deg] += np.roll(np.roll(poly[deg - 1], wa, axis=0), wb, axis=1)

    step = d - 1
    fa, fb = w_F
    for wa, wb in weights:
        sa = (fa - wa) % 4
        sb = (fb - wb) % 2
        for deg in range(max_deg, step - 1, -1):
            poly[deg] -= np.roll(np.roll(poly[deg - step], sa, axis=0), sb, axis=1)

    Wa = sum(w[0] for w in weights) % 4
    Wb = sum(w[1] for w in weights) % 2
    hodge = {}
    for q in range(N):
        deg_P = (q + 1) * d - (N + 1)
        if 0 <= deg_P <= max_deg:
            sa = (Wa - (q + 1) * fa) % 4
            sb = (Wb - (q + 1) * fb) % 2
            hodge[q] = np.roll(np.roll(poly[deg_P], sa, axis=0), sb, axis=1)
        else:
            hodge[q] = np.zeros((4, 2), dtype=np.int64)

    dim_M = int(poly[d, fa % 4, fb % 2])
    return hodge, dim_M


def nec_smooth_g42(N, d, weights, w_F):
    counts = np.zeros((4, 2), dtype=np.int64)
    for wa, wb in weights:
        counts[wa, wb] += 1
    fa, fb = w_F
    for a in range(4):
        for b in range(2):
            if counts[a, b] == 0:
                continue
            if (d * a) % 4 != fa or (d * b) % 2 != fb:
                ba = (fa - (d - 1) * a) % 4
                bb = (fb - (d - 1) * b) % 2
                if counts[ba, bb] < counts[a, b]:
                    return False
    return True


def scan_g42(N, d, name):
    n_Y = N - 1
    k = (n_Y - 1) // 2
    # Enumerate sorted tuples of weights in Z/4 x Z/2 (8 elements) with w_0 = (0,0)
    elems = [(a, b) for a in range(4) for b in range(2)]
    hits = []
    n_checked = 0
    n_smooth = 0

    # To keep it super fast, we fix w_0 = (0,0) and require both a-coords not all even
    # and b-coords not all 0 (so G acts faithfully or at least non-trivially on both factors).
    # For d=3 (odd), shifting (a,b) by (ca, cb) shifts w_F by (3ca, cb) = (-ca, cb),
    # which hits EVERY (fa, fb) in Z/4 x Z/2! So for d=3 we can fix w_F = (0, 0) WITHOUT LOSS OF GENERALITY!
    # For d=4 (even), shifting (a,b) does NOT change w_F, so we check all w_F in Z/4 x Z/2 (up to a -> -a, so fa in {0,1,2}, fb in {0,1}).
    wF_list = [(0, 0)] if (d % 2 == 1) else [(fa, fb) for fa in (0, 1, 2) for fb in (0, 1)]

    for w_idx in itertools.combinations_with_replacement(range(8), N + 1):
        if w_idx[0] != 0:
            continue
        weights = tuple(elems[i] for i in w_idx)
        # Check non-trivial mu_4 (at least one odd a) and non-trivial mu_2 (at least one b=1)
        if not any(w[0] % 2 == 1 for w in weights):
            continue
        if not any(w[1] == 1 for w in weights):
            continue
        for w_F in wF_list:
            n_checked += 1
            if not nec_smooth_g42(N, d, weights, w_F):
                continue
            n_smooth += 1
            hodge, dim_M = hypersurface_hodge_g42(N, d, weights, w_F)
            # Check non-negativity and Hodge symmetry
            ok = True
            for q in range(n_Y + 1):
                if np.any(hodge[q] < 0):
                    ok = False
                    break
                for a in range(4):
                    for b in range(2):
                        if hodge[q][a, b] != hodge[n_Y - q][(-a) % 4, b]:
                            ok = False
                            break
                    if not ok:
                        break
                if not ok:
                    break
            if not ok:
                continue
            # Check non-real characters: a = 1, b in {0, 1} (conjugate is a = 3, b)
            for b in (0, 1):
                outside = sum(int(hodge[q][1, b]) for q in range(n_Y + 1) if q not in (k, k + 1))
                if outside != 0:
                    continue
                p_val = int(hodge[k][1, b])
                q_val = int(hodge[k + 1][1, b])
                if p_val == q_val and p_val in (3, 4):
                    if dim_M >= p_val * p_val:
                        hits.append((name, N, d, weights, w_F, (1, b), p_val, dim_M))
    print(f"  {name} (mu_4 x mu_2): {n_checked} checked, {n_smooth} pass nec-smooth, {len(hits)} dominant candidates")
    # Deduplicate by (p_val, dim_M, weights)
    for h in sorted(hits, key=lambda x: (-x[6], -x[7]))[:15]:
        print(f"    [DOM_CAND] sig=({h[6]},{h[6]}) dim_M={h[7]} w={h[3]} wF={h[4]} chi={h[5]}")
    return hits


if __name__ == "__main__":
    print("=== NON-CYCLIC mu_4 x mu_2 SCAN ===")
    h1 = scan_g42(4, 4, "Quartic 3-fold (P^4, d=4)")
    h2 = scan_g42(6, 3, "Cubic 5-fold (P^6, d=3)")
    h3 = scan_g42(8, 3, "Cubic 7-fold (P^8, d=3)")
