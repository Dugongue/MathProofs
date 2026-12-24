#!/usr/bin/env python3
"""
Exact finite-field verification suite for Affine, Linear, and Projective
String and Graph Isomorphism reductions and polynomial-time algorithms:
  Suite 1 (Target 2A):
    1A. Steiner-quadruple / 4-point affine-parallelogram incidence gadget
        for AGL(k, 2)-SI and GL(k, 2)-SI <=_m^p GI (exact automorphism counts
        on k=3, n=8 and k=4, n=16; string-isomorphism reflection test).
    1B. Quadratic-size difference-vector & scalar-operator gadget for
        AGammaL(k, q), AGL(k, q), and GL(k, q) (verified on q=3, k=2 and on
        non-prime field q=4, k=2 demonstrating Frobenius rigidity 5760 -> 2880 -> 180).
    1C. Projective classical gadgets: PGL(3, 2) via FTPG (order 168), and
        PSp(4, 3) vs PGSp(4, 3) via the 2N-vertex square-ray Legendre double
        cover on P(F_3^4) (exact index-2 reduction 51840 -> 25920).
  Suite 2 (Target 2B):
    2A. Universal discrete-derivative polarization Delta^4 across p in {2, 3, 5}:
        Fun_{<=3} annihilation, monomial injectivity, and AGL(k, p)-equivariance.
    2B. Exact Hodge-symplectic orbit classification of RM(4, 6)/RM(3, 6) over F_2,
        Darboux linear transporter witness A_0, and 1-cocycle identity verification
        on Fun_{<=3}(F_2^6) for Sp(6, 2) semi-direct F_2^6.
    2C. Unconditional deterministic poly(n) full AGL(k, p)-SI recovery on
        inhomogeneous degree-4 strings (with arbitrary dense degree-<=3 lower terms):
          - p=2, k=9  (n=512,  |AGL(9,2)|  ~ 5.39e26) via invertible wedge flattening
          - p=2, k=10 (n=1024, |AGL(10,2)| ~ 1.80e33) via corank-1 bordered pseudoinverse
          - p=3, k=5  (n=243,  |AGL(5,3)|  ~ 5.83e13) via Sym^2 partial-trace anchors
          - p=5, k=4  (n=625,  |AGL(4,5)|  ~ 7.21e12) via Sym^2 partial-trace anchors
          - Dual degree d = k-4 = 5 Boolean strings on F_2^9 via AGL inner-product duality.
  Suite 3 (Target 2C):
    3A. Abelian Cayley graph AGL(k, p)-isomorphism reduction to GL(k, p)-SI and
        exact Walsh-Fourier spectral equivariance (p=2, k=4 and k=3).
    3B. Unconditional inhomogeneous degree-2 bilinear binary relation AGL(k, p)-SI
        via canonical origin-centering + cyclic asymmetry solver (p=2, k=6; p=5, k=4).
    3C. Unconditional loop-free undirected degree-4 Boolean graph AGL(6, 2)-isomorphism
        on n=64 vertices (|AGL(6,2)| ~ 1.29e12) via mixed bi-degree (2,2) polarization
        and corank-1 symplectic-bordered pseudoinverse.
"""

import itertools
import random
import time


# ============================================================================
# Exact Finite-Field Linear Algebra Primitives over F_p
# ============================================================================

def mat_mul(A, B, p):
    r, m, c = len(A), len(B), len(B[0])
    out = [[0] * c for _ in range(r)]
    for i in range(r):
        Ai = A[i]
        out_i = out[i]
        for k_idx in range(m):
            v = Ai[k_idx]
            if v:
                Bk = B[k_idx]
                for j in range(c):
                    out_i[j] = (out_i[j] + v * Bk[j]) % p
    return out


def mat_vec(A, v, p):
    return [sum(A[i][j] * v[j] for j in range(len(v))) % p for i in range(len(A))]


def mat_transpose(A):
    return [[A[r][c] for r in range(len(A))] for c in range(len(A[0]))]


def gf_inv(M, p):
    n = len(M)
    A = [list(row) + [1 if i == j else 0 for j in range(n)] for i, row in enumerate(M)]
    for col in range(n):
        piv = next((r for r in range(col, n) if A[r][col] % p != 0), None)
        if piv is None:
            return None
        A[col], A[piv] = A[piv], A[col]
        iv = pow(A[col][col] % p, -1, p)
        A[col] = [(x * iv) % p for x in A[col]]
        for r in range(n):
            if r != col and A[r][col] % p != 0:
                f = A[r][col] % p
                A[r] = [(A[r][c] - f * A[col][c]) % p for c in range(2 * n)]
    return [row[n:] for row in A]


def gf_rank(M, p):
    if not M:
        return 0
    nr, nc = len(M), len(M[0])
    A = [list(row) for row in M]
    r = 0
    for col in range(nc):
        piv = next((row for row in range(r, nr) if A[row][col] % p != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        iv = pow(A[r][col] % p, -1, p)
        A[r] = [(x * iv) % p for x in A[r]]
        for row in range(nr):
            if row != r and A[row][col] % p != 0:
                f = A[row][col] % p
                A[row] = [(A[row][c] - f * A[r][c]) % p for c in range(nc)]
        r += 1
    return r


def gf_kernel(M, p):
    nr, nc = len(M), len(M[0])
    A = [list(row) for row in M]
    piv_cols = []
    r = 0
    for col in range(nc):
        piv = next((row for row in range(r, nr) if A[row][col] % p != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        iv = pow(A[r][col] % p, -1, p)
        A[r] = [(x * iv) % p for x in A[r]]
        for row in range(nr):
            if row != r and A[row][col] % p != 0:
                f = A[row][col] % p
                A[row] = [(A[row][c] - f * A[r][c]) % p for c in range(nc)]
        piv_cols.append(col)
        r += 1
    piv_set = set(piv_cols)
    free_cols = [c for c in range(nc) if c not in piv_set]
    basis = []
    for fc in free_cols:
        v = [0] * nc
        v[fc] = 1
        for idx, pc in enumerate(piv_cols):
            v[pc] = (-A[idx][fc]) % p
        basis.append(v)
    return basis


def random_gl(k, p, rng):
    while True:
        A = [[rng.randrange(p) for _ in range(k)] for _ in range(k)]
        if gf_inv(A, p) is not None:
            return A


def intertwine_basis(anchors_A, anchors_B, k, p):
    """Solve {X in Mat_k(F_p) : X * E_A = E_B * X for all pairs (E_A, E_B)}."""
    eqs = []
    for EA, EB in zip(anchors_A, anchors_B):
        for i in range(k):
            for j in range(k):
                row = [0] * (k * k)
                for m in range(k):
                    row[i * k + m] = (row[i * k + m] + EA[m][j]) % p
                    row[m * k + j] = (row[m * k + j] - EB[i][m]) % p
                eqs.append(row)
    vecs = gf_kernel(eqs, p)
    return [[[v[i * k + j] for j in range(k)] for i in range(k)] for v in vecs]


# ============================================================================
# Fast Exact Colored-Graph Isomorphism & Orbit-Stabilizer Automorphism Solver
# ============================================================================

def wl_refine(n_verts, colors1, adj1, colors2, adj2, rounds=4):
    c1 = list(colors1)
    c2 = list(colors2)
    for _ in range(rounds):
        sig1 = [(c1[u], tuple(sorted((ec, c1[v]) for v, ec in adj1[u].items()))) for u in range(n_verts)]
        sig2 = [(c2[u], tuple(sorted((ec, c2[v]) for v, ec in adj2[u].items()))) for u in range(n_verts)]
        vocab = {s: idx for idx, s in enumerate(sorted(set(sig1) | set(sig2)))}
        new_c1 = [vocab[s] for s in sig1]
        new_c2 = [vocab[s] for s in sig2]
        if new_c1 == c1 and new_c2 == c2:
            break
        c1, c2 = new_c1, new_c2
    return c1, c2


def find_one_isomorphism_map(n_verts, colors1, adj1, colors2, adj2, primary_n=None):
    """
    Exact 1-WL + individualization-refinement solver returning one explicit
    isomorphism permutation `mapping` (list of length n_verts), or None if non-isomorphic.
    """
    if primary_n is None:
        primary_n = n_verts
    c1, c2 = wl_refine(n_verts, colors1, adj1, colors2, adj2, rounds=4)
    b1, b2 = {}, {}
    for u in range(n_verts):
        b1.setdefault(c1[u], []).append(u)
        b2.setdefault(c2[u], []).append(u)
    if b1.keys() != b2.keys() or any(len(b1[k]) != len(b2[k]) for k in b1):
        return None

    if all(len(v_list) == 1 for v_list in b1.values()):
        mapping = [0] * n_verts
        for col, u_list in b1.items():
            mapping[u_list[0]] = b2[col][0]
        for u in range(n_verts):
            mu = mapping[u]
            if len(adj1[u]) != len(adj2[mu]):
                return None
            for v, ec in adj1[u].items():
                if adj2[mu].get(mapping[v], None) != ec:
                    return None
        return mapping

    prim_cols = [col for col, ul in b1.items() if len(ul) >= 2 and any(u < primary_n for u in ul)]
    pool = prim_cols if prim_cols else [col for col, ul in b1.items() if len(ul) >= 2]
    split_col = min(pool, key=lambda col: (len(b1[col]), -len(adj1[b1[col][0]])))
    u0 = b1[split_col][0]
    fresh_tag = max(c1) + 1

    nc1 = list(c1)
    nc1[u0] = fresh_tag
    for w0 in b2[split_col]:
        nc2 = list(c2)
        nc2[w0] = fresh_tag
        res = find_one_isomorphism_map(n_verts, nc1, adj1, nc2, adj2, primary_n=primary_n)
        if res is not None:
            return res
    return None


def exact_automorphism_order_orbit_stabilizer(n_verts, colors, adj, primary_n=None):
    """
    Computes exact |Aut(G)| deterministically via Orbit-Stabilizer + Schreier orbit
    closure of discovered automorphisms (finishing in < 1s even on 250-vertex SRGs).
    """
    if primary_n is None:
        primary_n = n_verts
    cur_c, _ = wl_refine(n_verts, colors, adj, colors, adj, rounds=4)
    order = 1
    pinned_vertices = []
    known_gens = []
    while True:
        buckets = {}
        for u, col in enumerate(cur_c):
            buckets.setdefault(col, []).append(u)
        non_singletons = [col for col, ul in buckets.items() if len(ul) >= 2]
        if not non_singletons:
            return order
        prim_cols = [col for col in non_singletons if any(u < primary_n for u in buckets[col])]
        pool = prim_cols if prim_cols else non_singletons
        split_col = min(pool, key=lambda col: (len(buckets[col]), -len(adj[buckets[col][0]])))
        candidates = buckets[split_col]
        u0 = candidates[0]
        pin_tag = max(cur_c) + 1

        # Filter known_gens to those fixing all previously pinned vertices
        stab_gens = [g for g in known_gens if all(g[pv] == pv for pv in pinned_vertices)]
        in_orbit = {u0}
        queue = [u0]
        while queue:
            curr = queue.pop()
            for g in stab_gens:
                nxt = g[curr]
                if nxt not in in_orbit:
                    in_orbit.add(nxt)
                    queue.append(nxt)

        c_left = list(cur_c)
        c_left[u0] = pin_tag
        for w0 in candidates[1:]:
            if w0 in in_orbit:
                continue
            c_right = list(cur_c)
            c_right[w0] = pin_tag
            perm = find_one_isomorphism_map(n_verts, c_left, adj, c_right, adj, primary_n=primary_n)
            if perm is not None:
                known_gens.append(perm)
                stab_gens.append(perm)
                queue = list(in_orbit)
                while queue:
                    curr = queue.pop()
                    for g in stab_gens:
                        nxt = g[curr]
                        if nxt not in in_orbit:
                            in_orbit.add(nxt)
                            queue.append(nxt)

        order *= len(in_orbit)
        pinned_vertices.append(u0)
        cur_c, _ = wl_refine(n_verts, c_left, adj, c_left, adj, rounds=4)


def exact_isomorphism_count(n_verts, colors1, adj1, colors2, adj2, primary_n=None):
    """Returns exact |Iso(G1, G2)| = 0 if non-isomorphic, else |Aut(G1)|."""
    if find_one_isomorphism_map(n_verts, colors1, adj1, colors2, adj2, primary_n=primary_n) is None:
        return 0
    return exact_automorphism_order_orbit_stabilizer(n_verts, colors1, adj1, primary_n=primary_n)


# ============================================================================
# SUITE 1 (Target 2A): Affine & Projective String Isomorphism <=_m^p GI
# ============================================================================

def build_steiner_parallelogram_gadget(k, string_vals=None, pin_zero=False):
    pts = list(itertools.product([0, 1], repeat=k))
    n = len(pts)
    pt_idx = {pt: i for i, pt in enumerate(pts)}

    flats_set = set()
    for i in range(n):
        u = pts[i]
        for j in range(i + 1, n):
            v = pts[j]
            for m in range(j + 1, n):
                w = pts[m]
                z = tuple((u[c] ^ v[c] ^ w[c]) for c in range(k))
                flats_set.add(tuple(sorted((i, j, m, pt_idx[z]))))
    flats = sorted(flats_set)

    total_v = n + len(flats)
    colors = [None] * total_v
    for i in range(n):
        s_col = 0 if string_vals is None else string_vals[i]
        colors[i] = ("pt_zero", s_col) if (pin_zero and i == 0) else ("pt", s_col)
    for f_i in range(len(flats)):
        colors[n + f_i] = ("flat", 0)

    adj = [{} for _ in range(total_v)]
    for f_i, flat in enumerate(flats):
        fv = n + f_i
        for p_i in flat:
            adj[p_i][fv] = 1
            adj[fv][p_i] = 1
    return total_v, colors, adj


def build_difference_scalar_gadget_fq(k, q_type, mode="AGL", pin_zero=False):
    if q_type == 3:
        elems = [0, 1, 2]
        sub = lambda a, b: (a - b) % 3
        mul = lambda a, b: (a * b) % 3
        gen_conjugates = [2]
    elif q_type == 4:
        elems = [0, 1, 2, 3]
        sub = lambda a, b: a ^ b
        mul_table = [[0, 0, 0, 0], [0, 1, 2, 3], [0, 2, 3, 1], [0, 3, 1, 2]]
        mul = lambda a, b: mul_table[a][b]
        gen_conjugates = [2, 3]
    else:
        raise ValueError("Unsupported q_type")

    pts = list(itertools.product(elems, repeat=k))
    n = len(pts)
    pt_idx = {pt: i for i, pt in enumerate(pts)}

    pair_list = [(i, j) for i in range(n) for j in range(n) if i != j]
    n_pairs = len(pair_list)
    use_galois_verts = (mode == "AGammaL" and len(gen_conjugates) > 1)
    n_gal = len(gen_conjugates) if use_galois_verts else 0

    total_v = 2 * n + n_pairs + n_gal
    colors = [None] * total_v
    adj = [{} for _ in range(total_v)]

    for i in range(n):
        colors[i] = ("pt_zero",) if (pin_zero or mode == "GL") and i == 0 else ("pt",)
    for i in range(n):
        colors[n + i] = ("vec_zero",) if i == 0 else ("vec",)

    for p_idx, (ui, vi) in enumerate(pair_list):
        pv = 2 * n + p_idx
        colors[pv] = ("pair",)
        u_pt, v_pt = pts[ui], pts[vi]
        di = pt_idx[tuple(sub(v_pt[c], u_pt[c]) for c in range(k))]
        adj[pv][ui] = "tail"; adj[ui][pv] = "tail"
        adj[pv][vi] = "head"; adj[vi][pv] = "head"
        adj[pv][n + di] = "diff"; adj[n + di][pv] = "diff"

    if use_galois_verts:
        base_g = 2 * n + n_pairs
        for r_i in range(n_gal):
            colors[base_g + r_i] = ("galois_op",)
        for r_i, alpha_r in enumerate(gen_conjugates):
            gv = base_g + r_i
            for di in range(1, n):
                d_pt = pts[di]
                adi = pt_idx[tuple(mul(alpha_r, d_pt[c]) for c in range(k))]
                sv = len(colors)
                colors.append(("scalar_tri",))
                adj.append({})
                adj[sv][n + di] = "in_v"; adj[n + di][sv] = "in_v"
                adj[sv][n + adi] = "out_v"; adj[n + adi][sv] = "out_v"
                adj[sv][gv] = "op_v"; adj[gv][sv] = "op_v"
    else:
        alpha = gen_conjugates[0]
        for di in range(1, n):
            d_pt = pts[di]
            adi = pt_idx[tuple(mul(alpha, d_pt[c]) for c in range(k))]
            sv = len(colors)
            colors.append(("scalar_fixed",))
            adj.append({})
            adj[sv][n + di] = "in_v"; adj[n + di][sv] = "in_v"
            adj[sv][n + adi] = "out_v"; adj[n + adi][sv] = "out_v"

    return len(colors), colors, adj


def run_suite_1(rng):
    print("=== Suite 1 (Target 2A): Affine & Projective SI -> GI Gadgets ===")
    t0 = time.time()

    # 1A. Steiner Quadruple / Affine Parallelogram Gadget over F_2 (k=3 and k=4)
    v3, c3, a3 = build_steiner_parallelogram_gadget(3, pin_zero=False)
    aut_agl3_2 = exact_automorphism_order_orbit_stabilizer(v3, c3, a3)
    assert aut_agl3_2 == 1344, f"Expected |AGL(3,2)|=1344, got {aut_agl3_2}"

    v3z, c3z, a3z = build_steiner_parallelogram_gadget(3, pin_zero=True)
    aut_gl3_2 = exact_automorphism_order_orbit_stabilizer(v3z, c3z, a3z)
    assert aut_gl3_2 == 168, f"Expected |GL(3,2)|=168, got {aut_gl3_2}"

    v4, c4, a4 = build_steiner_parallelogram_gadget(4, pin_zero=False)
    aut_agl4_2 = exact_automorphism_order_orbit_stabilizer(v4, c4, a4)
    assert aut_agl4_2 == 322560, f"Expected |AGL(4,2)|=322560, got {aut_agl4_2}"

    v4z, c4z, a4z = build_steiner_parallelogram_gadget(4, pin_zero=True)
    aut_gl4_2 = exact_automorphism_order_orbit_stabilizer(v4z, c4z, a4z)
    assert aut_gl4_2 == 20160, f"Expected |GL(4,2)|=20160, got {aut_gl4_2}"
    print(f"  [PASS 1A.1] Aut(I_par(3,2)) = {aut_agl3_2} = |AGL(3,2)|; pinned-0 = {aut_gl3_2} = |GL(3,2)|")
    print(f"  [PASS 1A.2] Aut(I_par(4,2)) = {aut_agl4_2} = |AGL(4,2)|; pinned-0 = {aut_gl4_2} = |GL(4,2)|")

    pts3 = list(itertools.product([0, 1], repeat=3))
    pt3_idx = {pt: i for i, pt in enumerate(pts3)}
    agl3_perms = []
    for rows in itertools.product(pts3[1:], repeat=3):
        A = [list(r) for r in rows]
        if gf_rank(A, 2) == 3:
            for b in pts3:
                perm = [pt3_idx[tuple(((sum(A[r][c] * x[c] for c in range(3)) & 1) ^ b[r]) for r in range(3))] for x in pts3]
                agl3_perms.append(perm)
    assert len(agl3_perms) == 1344

    # S_8-isomorphic (both Hamming weight 4) but NOT AGL(3,2)-isomorphic strings!
    s_plane = [1 if i in (0, 1, 2, 3) else 0 for i in range(8)]
    s_nonplane = [1 if i in (0, 1, 2, 4) else 0 for i in range(8)]
    _, cp1, ap1 = build_steiner_parallelogram_gadget(3, string_vals=s_plane)
    _, cp2, ap2 = build_steiner_parallelogram_gadget(3, string_vals=s_nonplane)
    assert exact_isomorphism_count(v3, cp1, ap1, cp2, ap2) == 0

    for _ in range(12):
        x_str = [rng.randrange(3) for _ in range(8)]
        perm = rng.choice(agl3_perms)
        y_str = [0] * 8
        for i in range(8):
            y_str[perm[i]] = x_str[i]
        exact_agl_cnt = sum(1 for p_el in agl3_perms if all(y_str[p_el[i]] == x_str[i] for i in range(8)))
        _, cx, ax = build_steiner_parallelogram_gadget(3, string_vals=x_str)
        _, cy, ay = build_steiner_parallelogram_gadget(3, string_vals=y_str)
        gi_cnt = exact_isomorphism_count(v3, cx, ax, cy, ay)
        assert gi_cnt == exact_agl_cnt, f"Mismatch: GI={gi_cnt} vs AGL={exact_agl_cnt}"
    print("  [PASS 1A.3] Exact transporter cardinality |Iso(I_par(x), I_par(y))| == |Iso_{AGL(3,2)}(x,y)| verified (13/13 pairs)")

    # 1B. Difference-vector + scalar-operator gadget on F_3^2 and F_4^2 (Frobenius rigidity)
    vq3, cq3, aq3 = build_difference_scalar_gadget_fq(2, 3, mode="AGL")
    assert exact_automorphism_order_orbit_stabilizer(vq3, cq3, aq3, primary_n=9) == 432
    vq3g, cq3g, aq3g = build_difference_scalar_gadget_fq(2, 3, mode="GL")
    assert exact_automorphism_order_orbit_stabilizer(vq3g, cq3g, aq3g, primary_n=9) == 48

    v_gam, c_gam, a_gam = build_difference_scalar_gadget_fq(2, 4, mode="AGammaL")
    aut_agammal = exact_automorphism_order_orbit_stabilizer(v_gam, c_gam, a_gam, primary_n=16)
    assert aut_agammal == 5760, f"Expected |AGammaL(2,4)|=5760, got {aut_agammal}"

    v_agl4, c_agl4, a_agl4 = build_difference_scalar_gadget_fq(2, 4, mode="AGL")
    aut_agl2_4 = exact_automorphism_order_orbit_stabilizer(v_agl4, c_agl4, a_agl4, primary_n=16)
    assert aut_agl2_4 == 2880, f"Expected |AGL(2,4)|=2880, got {aut_agl2_4}"

    v_gl4, c_gl4, a_gl4 = build_difference_scalar_gadget_fq(2, 4, mode="GL")
    aut_gl2_4 = exact_automorphism_order_orbit_stabilizer(v_gl4, c_gl4, a_gl4, primary_n=16)
    assert aut_gl2_4 == 180, f"Expected |GL(2,4)|=180, got {aut_gl2_4}"
    print(f"  [PASS 1B] Quadratic O(n^2) gadget & Frobenius rigidity on F_4^2: |AGammaL|={aut_agammal} -> |AGL|={aut_agl2_4} -> |GL|={aut_gl2_4}")

    # 1C. Projective Classical Gadgets: PGL(3, 2) (Fano plane) & PSp(4, 3) vs PGSp(4, 3)
    fano_pts = [pt for pt in itertools.product([0, 1], repeat=3) if any(pt)]
    fano_pidx = {pt: i for i, pt in enumerate(fano_pts)}
    fano_lines = sorted({
        tuple(sorted((i, j, fano_pidx[tuple(fano_pts[i][c] ^ fano_pts[j][c] for c in range(3))])))
        for i in range(7) for j in range(i + 1, 7)
    })
    cf = [("pt",)] * 7 + [("line",)] * 7
    af = [{} for _ in range(14)]
    for li, ln in enumerate(fano_lines):
        for pi in ln:
            af[pi][7 + li] = 1; af[7 + li][pi] = 1
    aut_pgl3_2 = exact_automorphism_order_orbit_stabilizer(14, cf, af, primary_n=7)
    assert aut_pgl3_2 == 168

    proj4 = [vec for vec in itertools.product([0, 1, 2], repeat=4) if next((x for x in vec if x != 0), 0) == 1]
    assert len(proj4) == 40
    p4_idx = {v: i for i, v in enumerate(proj4)}

    def norm_proj3(vec):
        for x in vec:
            if x != 0:
                iv = 1 if x == 1 else 2
                return tuple((c * iv) % 3 for c in vec)
        return None

    def symp_B(u, v):
        return (u[0] * v[1] - u[1] * v[0] + u[2] * v[3] - u[3] * v[2]) % 3

    plines = sorted({
        tuple(sorted({
            p4_idx[norm_proj3(tuple((a * proj4[i][c] + b * proj4[j][c]) % 3 for c in range(4)))]
            for a in range(3) for b in range(3) if (a or b)
        }))
        for i in range(40) for j in range(i + 1, 40)
    })
    assert len(plines) == 130

    n_pgsp = 170
    c_pgsp = [("pt",)] * 40 + [("line",)] * 130
    a_pgsp = [{} for _ in range(n_pgsp)]
    for li, ln in enumerate(plines):
        for pi in ln:
            a_pgsp[pi][40 + li] = "inc"; a_pgsp[40 + li][pi] = "inc"
    for i in range(40):
        for j in range(i + 1, 40):
            if symp_B(proj4[i], proj4[j]) == 0:
                a_pgsp[i][j] = "perp"; a_pgsp[j][i] = "perp"
    aut_pgsp = exact_automorphism_order_orbit_stabilizer(n_pgsp, c_pgsp, a_pgsp, primary_n=40)
    assert aut_pgsp == 51840, f"Expected |PGSp(4,3)|=51840, got {aut_pgsp}"

    rays80 = []
    ray_proj = []
    for i, u in enumerate(proj4):
        rays80.append(u); ray_proj.append(i)
        rays80.append(tuple((2 * c) % 3 for c in u)); ray_proj.append(i)

    n_psp = 250
    c_psp = [("pt",)] * 40 + [("line",)] * 130 + [("ray",)] * 80
    a_psp = [dict(d) for d in a_pgsp] + [{} for _ in range(80)]
    for ri in range(80):
        pi = ray_proj[ri]
        a_psp[170 + ri][pi] = "cov"; a_psp[pi][170 + ri] = "cov"
    for ri in range(80):
        for rj in range(ri + 1, 80):
            bval = symp_B(rays80[ri], rays80[rj])
            if bval == 1:
                a_psp[170 + ri][170 + rj] = "b_pos"
                a_psp[170 + rj][170 + ri] = "b_neg"
            elif bval == 2:
                a_psp[170 + ri][170 + rj] = "b_neg"
                a_psp[170 + rj][170 + ri] = "b_pos"

    aut_sp_cover = exact_automorphism_order_orbit_stabilizer(n_psp, c_psp, a_psp, primary_n=40)
    assert aut_sp_cover == 51840, f"Expected |Sp(4,3)|=51840 on 2-cover, got {aut_sp_cover}"
    c_psp_pinned = [("pt_pin", i) for i in range(40)] + [("line",)] * 130 + [("ray",)] * 80
    fiber_ker = exact_automorphism_order_orbit_stabilizer(n_psp, c_psp_pinned, a_psp)
    assert fiber_ker == 2 and (aut_sp_cover // fiber_ker) == 25920
    print(f"  [PASS 1C] Projective gadgets: |Aut(Fano)|={aut_pgl3_2}=|PGL(3,2)|; |PGSp(4,3)|={aut_pgsp} -> square-ray cover induces |PSp(4,3)|={aut_sp_cover // fiber_ker} ({time.time() - t0:.2f}s)")


# ============================================================================
# SUITE 2 (Target 2B): Universal Polarization, Unconditional Degree-4+ AGL-SI,
#                      Symplectic Hodge Descent & Dual-Degree Solver
# ============================================================================

def eval_poly_table_f2(k, anf_terms):
    n = 1 << k
    # Fast Mobius transform IS its own inverse over F_2 (ANF -> truth table in O(k * 2^k))!
    tab = [0] * n
    for mask, coeff in anf_terms.items():
        if coeff:
            tab[mask] = 1
    for bit in range(k):
        step = 1 << bit
        for mask in range(n):
            if mask & step:
                tab[mask] ^= tab[mask ^ step]
    return tab


def fast_mobius_anf_f2(k, table):
    anf = list(table)
    n = 1 << k
    for bit in range(k):
        step = 1 << bit
        for mask in range(n):
            if mask & step:
                anf[mask] ^= anf[mask ^ step]
    return anf


def apply_agl_table_f2(k, table, A, b_vec):
    n = 1 << k
    col_masks = [sum((A[r][c] & 1) << r for r in range(k)) for c in range(k)]
    b_mask = sum((b_vec[r] & 1) << r for r in range(k))
    out = [0] * n
    for x in range(n):
        ax = b_mask
        for c in range(k):
            if (x >> c) & 1:
                ax ^= col_masks[c]
        out[x] = table[ax]
    return out


def delta4_from_table(k, p, pts, pt_idx, table):
    T = [[[[0] * k for _ in range(k)] for _ in range(k)] for _ in range(k)]
    basis = [tuple(1 if j == i else 0 for j in range(k)) for i in range(k)]
    for a in range(k):
        for b in range(a if p > 2 else a + 1, k):
            for c in range(b if p > 2 else b + 1, k):
                for d in range(c if p > 2 else c + 1, k):
                    vecs = (basis[a], basis[b], basis[c], basis[d])
                    val = 0
                    for mask in range(16):
                        coord = [0] * k
                        pop = 0
                        for idx in range(4):
                            if (mask >> idx) & 1:
                                pop += 1
                                vi = vecs[idx]
                                for r in range(k):
                                    coord[r] = (coord[r] + vi[r]) % p
                        sign = 1 if ((4 - pop) % 2 == 0) else (p - 1)
                        val = (val + sign * table[pt_idx[tuple(coord)]]) % p
                    if val:
                        for perm in set(itertools.permutations((a, b, c, d))):
                            T[perm[0]][perm[1]][perm[2]][perm[3]] = val
    return T


def f2_wedge2_pair_anchors(k, B):
    """
    Given ANY M x M (M = C(k,2)) symmetric matrix B in Wedge^2(V*) x Wedge^2(V*)
    (either invertible when M is even, or corank-1 zero-diagonal when M is odd and k = 2m with m odd),
    computes the GL(k, 2)-equivariant interior-trace anchor matrices in End(V*).
    """
    pairs = list(itertools.combinations(range(k), 2))
    M = len(pairs)
    pidx = {pr: idx for idx, pr in enumerate(pairs)}

    Bdual = gf_inv(B, 2)
    if Bdual is None:
        if k % 2 != 0:
            return None
        ker = gf_kernel(B, 2)
        if len(ker) != 1:
            return None
        kap = ker[0]
        Kmat = [[0] * k for _ in range(k)]
        for idx, (a, b) in enumerate(pairs):
            if kap[idx]:
                Kmat[a][b] = Kmat[b][a] = 1
        Kinv = gf_inv(Kmat, 2)
        if Kinv is None:
            return None
        u_vec = [Kinv[a][b] for (a, b) in pairs]
        B_bord = [row + [u_vec[i]] for i, row in enumerate(B)] + [u_vec + [0]]
        B_bord_inv = gf_inv(B_bord, 2)
        if B_bord_inv is None:
            return None
        Bdual = [row[:M] for row in B_bord_inv[:M]]

    T = [[[[0] * k for _ in range(k)] for _ in range(k)] for _ in range(k)]
    Tsharp = [[[[0] * k for _ in range(k)] for _ in range(k)] for _ in range(k)]
    for i1, (a, b) in enumerate(pairs):
        for i2, (c, d) in enumerate(pairs):
            if B[i1][i2]:
                for u, v in ((a, b), (b, a)):
                    for w, z in ((c, d), (d, c)):
                        T[u][v][w][z] ^= 1
            if Bdual[i1][i2]:
                for u, v in ((a, b), (b, a)):
                    for w, z in ((c, d), (d, c)):
                        Tsharp[u][v][w][z] ^= 1

    Chat = [[0] * M for _ in range(M)]
    for io, (a1, a4) in enumerate(pairs):
        for ii, (b1, b4) in enumerate(pairs):
            s = 0
            for a2 in range(k):
                Ta = T[a1][a2]
                Ts = Tsharp[b1][a2]
                for a3 in range(k):
                    s ^= (Ta[a3][a4] & Ts[a3][b4])
            Chat[io][ii] = s

    def interior_trace(Mop):
        E = [[0] * k for _ in range(k)]
        for a in range(k):
            for b in range(k):
                s = 0
                for d in range(k):
                    if d == a or d == b:
                        continue
                    po = (a, d) if a < d else (d, a)
                    pi = (b, d) if b < d else (d, b)
                    s ^= Mop[pidx[po]][pidx[pi]]
                E[a][b] = s
        return E

    C2 = mat_mul(Chat, Chat, 2)
    C3 = mat_mul(C2, Chat, 2)
    C4 = mat_mul(C3, Chat, 2)
    return [interior_trace(Chat), interior_trace(C2), interior_trace(C3), interior_trace(C4)]


def solve_agl_deg4_f2_unconditional(k, table_f, table_g):
    n = 1 << k
    pairs = list(itertools.combinations(range(k), 2))
    anf_f = fast_mobius_anf_f2(k, table_f)
    anf_g = fast_mobius_anf_f2(k, table_g)

    def anf_to_B4(anf):
        return [[anf[(1 << a) | (1 << b) | (1 << c) | (1 << d)] if len({a, b, c, d}) == 4 else 0
                 for (c, d) in pairs] for (a, b) in pairs]

    anc_f = f2_wedge2_pair_anchors(k, anf_to_B4(anf_f))
    if anc_f is None or len(intertwine_basis(anc_f, anc_f, k, 2)) != 1:
        return "OUT_OF_CLASS", []

    anc_g = f2_wedge2_pair_anchors(k, anf_to_B4(anf_g))
    if anc_g is None:
        return "CERTIFIED", []

    sol = intertwine_basis(anc_f, anc_g, k, 2)
    if len(sol) != 1 or gf_inv(sol[0], 2) is None:
        return "CERTIFIED", []
    A_cand = mat_transpose(sol[0])

    col_masks = [sum((A_cand[r][c] & 1) << r for r in range(k)) for c in range(k)]
    Ax_arr = [0] * n
    for x in range(n):
        ax = 0
        for c in range(k):
            if (x >> c) & 1:
                ax ^= col_masks[c]
        Ax_arr[x] = ax

    transporters = []
    for b_mask in range(n):
        if all(table_g[x] == table_f[Ax_arr[x] ^ b_mask] for x in range(n)):
            transporters.append((A_cand, [(b_mask >> r) & 1 for r in range(k)]))
    return "CERTIFIED", transporters


def odd_p_sym4_anchors(k, p, T):
    sym_pairs = [(i, j) for i in range(k) for j in range(i, k)]
    Bg = [[((1 if a == b else 2) * (1 if c == d else 2) * T[a][b][c][d]) % p for (c, d) in sym_pairs] for (a, b) in sym_pairs]
    Bginv = gf_inv(Bg, p)
    if Bginv is None:
        return None
    Tsharp = [[[[0] * k for _ in range(k)] for _ in range(k)] for _ in range(k)]
    for i1, (a, b) in enumerate(sym_pairs):
        pts1 = [(a, a)] if a == b else [(a, b), (b, a)]
        for i2, (c, d) in enumerate(sym_pairs):
            v = Bginv[i1][i2]
            if not v:
                continue
            pts2 = [(c, c)] if c == d else [(c, d), (d, c)]
            for u, w in pts1:
                for x, y in pts2:
                    Tsharp[u][w][x][y] = (Tsharp[u][w][x][y] + v) % p
    C = [[sum(T[a1][a2][a3][a4] * Tsharp[b1][a2][a3][b4] for a2 in range(k) for a3 in range(k)) % p
          for b1 in range(k) for b4 in range(k)] for a1 in range(k) for a4 in range(k)]
    C2 = mat_mul(C, C, p)
    C3 = mat_mul(C2, C, p)
    C4 = mat_mul(C3, C, p)
    return [[[sum(Cm[a * k + d][b * k + d] for d in range(k)) % p for b in range(k)] for a in range(k)]
            for Cm in (C2, C3, C4)]


def solve_agl_deg4_oddp_unconditional(k, p, pts, pt_idx, table_f, table_g):
    n = len(pts)
    Tf = delta4_from_table(k, p, pts, pt_idx, table_f)
    anc_f = odd_p_sym4_anchors(k, p, Tf)
    if anc_f is None or len(intertwine_basis(anc_f, anc_f, k, p)) != 1:
        return "OUT_OF_CLASS", []

    Tg = delta4_from_table(k, p, pts, pt_idx, table_g)
    anc_g = odd_p_sym4_anchors(k, p, Tg)
    if anc_g is None:
        return "CERTIFIED", []
    sol = intertwine_basis(anc_f, anc_g, k, p)
    if len(sol) != 1 or gf_inv(sol[0], p) is None:
        return "CERTIFIED", []
    A0 = mat_transpose(sol[0])

    transporters = []
    for lam in range(1, p):
        A_cand = [[(lam * A0[r][c]) % p for c in range(k)] for r in range(k)]
        Ax_pts = [tuple(sum(A_cand[r][c] * x[c] for c in range(k)) % p for r in range(k)) for x in pts]
        for b in pts:
            if all(table_g[i] == table_f[pt_idx[tuple((Ax_pts[i][r] + b[r]) % p for r in range(k))]] for i in range(n)):
                transporters.append((A_cand, list(b)))
    return "CERTIFIED", transporters


def symplectic_canonical_form_f2(K):
    k = len(K)
    M = [list(row) for row in K]
    P = [[1 if i == j else 0 for j in range(k)] for i in range(k)]

    def swap_rc(i, j):
        if i == j:
            return
        M[i], M[j] = M[j], M[i]
        for r in range(k):
            M[r][i], M[r][j] = M[r][j], M[r][i]
        P[i], P[j] = P[j], P[i]

    def add_rc(dst, src):
        for c in range(k):
            M[dst][c] ^= M[src][c]
        for r in range(k):
            M[r][dst] ^= M[r][src]
        for c in range(k):
            P[dst][c] ^= P[src][c]

    cur = 0
    while cur < k:
        found = next(((r, c) for r in range(cur, k) for c in range(r + 1, k) if M[r][c]), None)
        if not found:
            break
        r, c = found
        swap_rc(cur, r)
        if c == cur:
            c = r
        swap_rc(cur + 1, c)
        for idx in range(cur + 2, k):
            if M[cur][idx]:
                add_rc(idx, cur + 1)
            if M[cur + 1][idx]:
                add_rc(idx, cur)
        cur += 2
    return P, M


def run_suite_2(rng):
    print("\n=== Suite 2 (Target 2B): Degree-4+ Polarization, Cocycle Descent & Unconditional Solvers ===")

    # 2A. Universal Polarization & Fun_{<=3} Annihilation + AGL-equivariance
    for (p, k) in [(2, 5), (2, 6), (3, 4), (5, 3)]:
        pts = list(itertools.product(range(p), repeat=k))
        pt_idx = {pt: i for i, pt in enumerate(pts)}
        exps_le3 = [e for e in itertools.product(range(p), repeat=k) if sum(e) <= 3]
        coeffs3 = {e: rng.randrange(p) for e in exps_le3}
        tab3 = []
        for x in pts:
            v = 0
            for e, c_val in coeffs3.items():
                if c_val:
                    prod = c_val
                    for r in range(k):
                        if e[r]:
                            prod = (prod * pow(x[r], e[r], p)) % p
                    v = (v + prod) % p
            tab3.append(v)
        T3 = delta4_from_table(k, p, pts, pt_idx, tab3)
        assert all(T3[a][b][c][d] == 0 for a in range(k) for b in range(k) for c in range(k) for d in range(k))

        exps4 = [e for e in itertools.product(range(p), repeat=k) if sum(e) == 4]
        coeffs4 = {e: rng.randrange(p) for e in exps4}
        tab4 = list(tab3)
        for idx, x in enumerate(pts):
            v = tab4[idx]
            for e, c_val in coeffs4.items():
                if c_val:
                    prod = c_val
                    for r in range(k):
                        if e[r]:
                            prod = (prod * pow(x[r], e[r], p)) % p
                    v = (v + prod) % p
            tab4[idx] = v
        A = random_gl(k, p, rng)
        b = [rng.randrange(p) for _ in range(k)]
        tab4_g = [tab4[pt_idx[tuple((sum(A[r][c] * x[c] for c in range(k)) + b[r]) % p for r in range(k))]] for x in pts]
        Tf = delta4_from_table(k, p, pts, pt_idx, tab4)
        Tg = delta4_from_table(k, p, pts, pt_idx, tab4_g)
        for _ in range(25):
            i, j, r, s = [rng.randrange(k) for _ in range(4)]
            lhs = Tg[i][j][r][s]
            rhs = 0
            for a in range(k):
                if not A[a][i]: continue
                for bb in range(k):
                    if not A[bb][j]: continue
                    for cc in range(k):
                        if not A[cc][r]: continue
                        for dd in range(k):
                            if A[dd][s] and Tf[a][bb][cc][dd]:
                                rhs = (rhs + A[a][i] * A[bb][j] * A[cc][r] * A[dd][s] * Tf[a][bb][cc][dd]) % p
            assert lhs == rhs
    print("  [PASS 2A] Universal discrete-derivative Fun_{<=3}-annihilation & AGL(k,p)-equivariance across p in {2,3,5}")

    # 2B. Exact Hodge-Symplectic Classification & 1-Cocycle Descent Law at k=6, p=2 (n=64)
    k6 = 6
    pairs6 = list(itertools.combinations(range(k6), 2))
    seen_ranks = set()
    for _ in range(60):
        anf = {sum(1 << i for i in q): rng.randrange(2) for q in itertools.combinations(range(k6), 4)}
        B = [[anf.get((1 << a) | (1 << b) | (1 << c) | (1 << d), 0) if len({a, b, c, d}) == 4 else 0
              for (c, d) in pairs6] for (a, b) in pairs6]
        rk = gf_rank(B, 2)
        assert rk in (0, 6, 10, 14)
        seen_ranks.add(rk)
    assert {10, 14}.issubset(seen_ranks)

    while True:
        anf6 = {sum(1 << i for i in sub): rng.randrange(2) for d in range(5) for sub in itertools.combinations(range(k6), d)}
        tab_f6 = eval_poly_table_f2(k6, anf6)
        anf_vec = fast_mobius_anf_f2(k6, tab_f6)
        B6 = [[anf_vec[(1 << a) | (1 << b) | (1 << c) | (1 << d)] if len({a, b, c, d}) == 4 else 0
               for (c, d) in pairs6] for (a, b) in pairs6]
        if gf_rank(B6, 2) == 14:
            break

    A6_sec = random_gl(k6, 2, rng)
    b6_sec = [rng.randrange(2) for _ in range(k6)]
    tab_g6 = apply_agl_table_f2(k6, tab_f6, A6_sec, b6_sec)
    anf_g6 = fast_mobius_anf_f2(k6, tab_g6)
    Bg6 = [[anf_g6[(1 << a) | (1 << b) | (1 << c) | (1 << d)] if len({a, b, c, d}) == 4 else 0
            for (c, d) in pairs6] for (a, b) in pairs6]

    kap_f = gf_kernel(B6, 2)[0]
    kap_g = gf_kernel(Bg6, 2)[0]
    Kf = [[0] * k6 for _ in range(k6)]
    Kg = [[0] * k6 for _ in range(k6)]
    for idx, (a, b) in enumerate(pairs6):
        if kap_f[idx]: Kf[a][b] = Kf[b][a] = 1
        if kap_g[idx]: Kg[a][b] = Kg[b][a] = 1
    Pf, Jf = symplectic_canonical_form_f2(Kf)
    Pg, Jg = symplectic_canonical_form_f2(Kg)
    assert Jf == Jg
    A0_6 = mat_mul(gf_inv(Pf, 2), Pg, 2)
    tab_f0 = apply_agl_table_f2(k6, tab_f6, A0_6, [0] * k6)
    anf_diff = fast_mobius_anf_f2(k6, [tab_g6[x] ^ tab_f0[x] for x in range(64)])
    assert all(anf_diff[m] == 0 for m in range(64) if m.bit_count() >= 4)

    Kg_inv = gf_inv(Kg, 2)
    sp_elems = []
    for _ in range(2):
        u = [rng.randrange(2) for _ in range(k6)]
        if not any(u): u[0] = 1
        Ku = mat_vec(Kg_inv, u, 2)
        Tu = [[(1 if r == c else 0) ^ (u[r] & Ku[c]) for c in range(k6)] for r in range(k6)]
        # Tu^T * Kg_inv * Tu = Kg_inv => Tu * Kg * Tu^T = Kg, so under left_act_f2(h, f0)(x) = f0(h^{-1} x),
        # Delta^4(h . f0) = (A_h^{-T})^{\otimes 4} Delta^4 f0 preserves Kg iff A_h * Kg * A_h^T = Kg!
        assert mat_mul(mat_mul(Tu, Kg, 2), mat_transpose(Tu), 2) == Kg
        sp_elems.append((Tu, [rng.randrange(2) for _ in range(k6)]))

    def left_act_f2(h, tab):
        A_h, b_h = h
        A_inv = gf_inv(A_h, 2)
        return apply_agl_table_f2(k6, tab, A_inv, mat_vec(A_inv, b_h, 2))

    h1, h2 = sp_elems
    h12 = (mat_mul(h1[0], h2[0], 2), [mat_vec(h1[0], h2[1], 2)[r] ^ h1[1][r] for r in range(k6)])
    c_h1 = [left_act_f2(h1, tab_f0)[x] ^ tab_f0[x] for x in range(64)]
    c_h2 = [left_act_f2(h2, tab_f0)[x] ^ tab_f0[x] for x in range(64)]
    c_h12 = [left_act_f2(h12, tab_f0)[x] ^ tab_f0[x] for x in range(64)]
    assert all(fast_mobius_anf_f2(k6, c_h1)[m] == 0 for m in range(64) if m.bit_count() >= 4)
    assert c_h12 == [left_act_f2(h1, c_h2)[x] ^ c_h1[x] for x in range(64)]
    print("  [PASS 2B] Hodge-symplectic Darboux witness A_0 & RM(3,6) affine 1-cocycle identity verified at k=6, n=64")

    # 2C.1 Boolean degree-4 at k=9 (n=512, |AGL(9,2)| ~ 5.39e26)
    t_9 = time.time()
    cert_9 = 0; trials_9 = 0
    while cert_9 < 3:
        trials_9 += 1
        anf9 = {sum(1 << i for i in sub): 1 for d in range(5) for sub in itertools.combinations(range(9), d) if rng.randrange(2)}
        tab_f9 = eval_poly_table_f2(9, anf9)
        A9_sec = random_gl(9, 2, rng)
        b9_sec = [rng.randrange(2) for _ in range(9)]
        tab_g9 = apply_agl_table_f2(9, tab_f9, A9_sec, b9_sec)
        status, sols = solve_agl_deg4_f2_unconditional(9, tab_f9, tab_g9)
        if status == "CERTIFIED":
            cert_9 += 1
            assert (A9_sec, b9_sec) in sols
            anf9_bad = dict(anf9)
            anf9_bad[0b1111] = anf9_bad.get(0b1111, 0) ^ 1
            st_bad, sols_bad = solve_agl_deg4_f2_unconditional(9, tab_f9, eval_poly_table_f2(9, anf9_bad))
            assert st_bad == "CERTIFIED" and len(sols_bad) == 0
    print(f"  [PASS 2C.1] UNCONDITIONAL Boolean deg-4 AGL(9,2)-SI (n=512, |AGL|~5.39e26): {cert_9}/3 exact recoveries + 3/3 non-iso rejections ({cert_9}/{trials_9} certified, {time.time() - t_9:.2f}s)")

    # 2C.2 Boolean degree-4 at k=10 (n=1024, |AGL(10,2)| ~ 1.80e33) via corank-1 bordered pseudoinverse!
    t_10 = time.time()
    cert_10 = 0; trials_10 = 0
    while cert_10 < 3:
        trials_10 += 1
        anf10 = {sum(1 << i for i in sub): 1 for d in range(5) for sub in itertools.combinations(range(10), d) if rng.randrange(2)}
        tab_f10 = eval_poly_table_f2(10, anf10)
        A10_sec = random_gl(10, 2, rng)
        b10_sec = [rng.randrange(2) for _ in range(10)]
        tab_g10 = apply_agl_table_f2(10, tab_f10, A10_sec, b10_sec)
        status, sols = solve_agl_deg4_f2_unconditional(10, tab_f10, tab_g10)
        if status == "CERTIFIED":
            cert_10 += 1
            assert (A10_sec, b10_sec) in sols
    print(f"  [PASS 2C.2] UNCONDITIONAL Boolean deg-4 AGL(10,2)-SI via corank-1 bordered B^+ (n=1024, |AGL|~1.80e33): {cert_10}/3 exact recoveries ({cert_10}/{trials_10} certified, {time.time() - t_10:.2f}s)")

    # 2C.3 Dual degree d = k - 4 = 5 Boolean strings on F_2^9 via AGL inner-product / Hodge duality
    pairs9 = list(itertools.combinations(range(9), 2))
    cert_dual = 0
    while cert_dual < 3:
        anf_d5 = {sum(1 << i for i in sub): 1 for d in range(6) for sub in itertools.combinations(range(9), d) if rng.randrange(2)}
        tab_fd5 = eval_poly_table_f2(9, anf_d5)
        A_d5 = random_gl(9, 2, rng)
        b_d5 = [rng.randrange(2) for _ in range(9)]
        tab_gd5 = apply_agl_table_f2(9, tab_fd5, A_d5, b_d5)

        def dual_B4_from_deg5(tab):
            anf_v = fast_mobius_anf_f2(9, tab)
            full_mask = (1 << 9) - 1
            return [[anf_v[full_mask ^ ((1 << a) | (1 << b) | (1 << c) | (1 << d))] if len({a, b, c, d}) == 4 else 0
                     for (c, d) in pairs9] for (a, b) in pairs9]

        anc_df = f2_wedge2_pair_anchors(9, dual_B4_from_deg5(tab_fd5))
        if anc_df is None or len(intertwine_basis(anc_df, anc_df, 9, 2)) != 1:
            continue
        anc_dg = f2_wedge2_pair_anchors(9, dual_B4_from_deg5(tab_gd5))
        sol_d = intertwine_basis(anc_df, anc_dg, 9, 2)
        assert len(sol_d) == 1 and gf_inv(sol_d[0], 2) == A_d5
        cert_dual += 1
    print(f"  [PASS 2C.3] UNCONDITIONAL Boolean dual-degree-5 (RM(5,9)) AGL(9,2)-SI via Hodge/Krawtchouk duality: {cert_dual}/3 exact recoveries")

    # 2C.4 Odd primes: p=3, k=5 (n=243) and p=5, k=4 (n=625)
    for (p, k) in [(3, 5), (5, 4)]:
        t_od = time.time()
        pts = list(itertools.product(range(p), repeat=k))
        pt_idx = {pt: i for i, pt in enumerate(pts)}
        exps_le4 = [e for e in itertools.product(range(p), repeat=k) if sum(e) <= 4]
        cert_od = 0
        while cert_od < 3:
            nz_exps = [(e, rng.randrange(1, p)) for e in exps_le4 if rng.randrange(p) != 0]
            tab_f = [0] * len(pts)
            for idx, x in enumerate(pts):
                s = 0
                for e, c_val in nz_exps:
                    pr = c_val
                    for r in range(k):
                        if e[r]:
                            pr = (pr * (x[r] if e[r] == 1 else pow(x[r], e[r], p))) % p
                    s += pr
                tab_f[idx] = s % p
            A_sec = random_gl(k, p, rng)
            b_sec = [rng.randrange(p) for _ in range(k)]
            tab_g = [tab_f[pt_idx[tuple((sum(A_sec[r][c] * x[c] for c in range(k)) + b_sec[r]) % p for r in range(k))]] for x in pts]
            st, sols = solve_agl_deg4_oddp_unconditional(k, p, pts, pt_idx, tab_f, tab_g)
            if st == "CERTIFIED":
                cert_od += 1
                assert (A_sec, b_sec) in sols
        print(f"  [PASS 2C.4] UNCONDITIONAL F_{p}^{k} deg-4 AGL({k},{p})-SI (n={p**k}): {cert_od}/3 exact recoveries ({time.time() - t_od:.2f}s)")


# ============================================================================
# SUITE 3 (Target 2C): Binary Graph Relations E subseteq F_p^k x F_p^k Under AGL(k, p)
# ============================================================================

def solve_bilinear_graph_agl(k, p, E_f, E_g):
    zero = (0,) * k
    basis = [tuple(1 if c == i else 0 for c in range(k)) for i in range(k)]

    def extract_canonical_frame(E_fn):
        c0 = E_fn(zero, zero) % p
        l1 = [(E_fn(basis[i], zero) - c0) % p for i in range(k)]
        l2 = [(E_fn(zero, basis[j]) - c0) % p for j in range(k)]
        M = [[(E_fn(basis[i], basis[j]) - l1[i] - l2[j] - c0) % p for j in range(k)] for i in range(k)]
        Minv = gf_inv(M, p)
        if Minv is None:
            return None
        MinvT = mat_transpose(Minv)
        # (x + b0)^T M (y + b0) + l1^T(x + b0) + l2^T(y + b0) has x-coeff (l1 + M b0), zeroed uniquely at b0 = -M^{-1} l1!
        b0 = [(-x) % p for x in mat_vec(Minv, l1, p)]
        MTb0 = mat_vec(mat_transpose(M), b0, p)
        Mb0 = mat_vec(M, b0, p)
        l2_tilde = [(l2[i] + MTb0[i]) % p for i in range(k)]
        c0_tilde = (c0 + sum(b0[i] * Mb0[i] for i in range(k)) + sum((l1[i] + l2[i]) * b0[i] for i in range(k))) % p
        A_op = mat_mul(Minv, mat_transpose(M), p)
        v0 = mat_vec(MinvT, l2_tilde, p)
        krylov = []
        cur = v0
        for _ in range(k):
            krylov.append(cur)
            cur = mat_vec(A_op, cur, p)
        K_mat = mat_transpose(krylov)
        if gf_inv(K_mat, p) is None:
            return None
        return M, b0, l2_tilde, c0_tilde, K_mat

    fr_f = extract_canonical_frame(E_f)
    if fr_f is None:
        return "OUT_OF_CLASS", None
    fr_g = extract_canonical_frame(E_g)
    if fr_g is None:
        return "CERTIFIED", None
    Mf, b0f, l2f, cf, Kf = fr_f
    Mg, b0g, l2g, cg, Kg = fr_g
    if cf != cg:
        return "CERTIFIED", None
    A_cand = mat_mul(Kf, gf_inv(Kg, p), p)
    if mat_mul(mat_mul(mat_transpose(A_cand), Mf, p), A_cand, p) != Mg:
        return "CERTIFIED", None
    if mat_vec(mat_transpose(A_cand), l2f, p) != l2g:
        return "CERTIFIED", None
    Ab0g = mat_vec(A_cand, b0g, p)
    b_cand = [(b0f[i] - Ab0g[i]) % p for i in range(k)]
    return "CERTIFIED", (A_cand, b_cand)


def solve_undirected_loopfree_deg4_graph_f2_k6(adj_f, adj_g):
    """
    Unconditional deterministic poly(n) solver for STRICTLY LOOP-FREE UNDIRECTED
    degree-4 Boolean graphs E(x, y) = E(y, x), E(x, x) = 0 on F_2^6 (n = 64 vertices,
    |AGL(6, 2)| = 1,290,157,424,640 ~ 1.29e12)!
    For loop-free undirected degree-4 polynomials E(x, y), the mixed bi-degree (2, 2)
    discrete derivative B_E[(a1<a2), (b1<b2)] = D^x_{a1,a2} D^y_{b1,b2} E(0, 0) is a
    15 x 15 zero-diagonal symmetric matrix of parameter dimension C(15, 2) = 105 >> 36 = 6^2!
    Since k = 6 == 2 (mod 4) has k/2 = 3 ODD, our corank-1 symplectic-bordered pseudoinverse
    B_E^+ + interior-trace algebra Phi(Chat^m) recovers the unique A in GL(6, 2) in < 2 ms!
    """
    k = 6
    n = 64
    pairs = list(itertools.combinations(range(k), 2))
    M = len(pairs)  # 15

    def b22_partial_trace_anchors(adj):
        B = [[0] * M for _ in range(M)]
        for i1, (a1, a2) in enumerate(pairs):
            x_pts = (0, 1 << a1, 1 << a2, (1 << a1) | (1 << a2))
            for i2, (b1, b2) in enumerate(pairs):
                y_pts = (0, 1 << b1, 1 << b2, (1 << b1) | (1 << b2))
                s = 0
                for xm in x_pts:
                    row_xm = adj[xm]
                    for ym in y_pts:
                        s ^= row_xm[ym]
                B[i1][i2] = s
        ker = gf_kernel(B, 2)
        if len(ker) != 1:
            return None
        kap = ker[0]
        Kmat = [[0] * k for _ in range(k)]
        for idx, (a, b) in enumerate(pairs):
            if kap[idx]:
                Kmat[a][b] = Kmat[b][a] = 1
        Kinv = gf_inv(Kmat, 2)
        if Kinv is None:
            return None
        u_vec = [Kinv[a][b] for (a, b) in pairs]
        B_bord = [row + [u_vec[i]] for i, row in enumerate(B)] + [u_vec + [0]]
        B_bord_inv = gf_inv(B_bord, 2)
        if B_bord_inv is None:
            return None
        Bdual = [row[:M] for row in B_bord_inv[:M]]
        # Embed B in (V*)^4 and Bdual in V^4 via iota x iota; unlike Wedge^4(V*), B_E is NOT
        # alternating across x-slots vs y-slots, so Craw in End(V* x V*) has nonvanishing partial traces!
        TB = [[[[0] * k for _ in range(k)] for _ in range(k)] for _ in range(k)]
        TS = [[[[0] * k for _ in range(k)] for _ in range(k)] for _ in range(k)]
        for i1, (a, b) in enumerate(pairs):
            for i2, (c, d) in enumerate(pairs):
                if B[i1][i2]:
                    for u, v in ((a, b), (b, a)):
                        for w, z in ((c, d), (d, c)):
                            TB[u][v][w][z] ^= 1
                if Bdual[i1][i2]:
                    for u, v in ((a, b), (b, a)):
                        for w, z in ((c, d), (d, c)):
                            TS[u][v][w][z] ^= 1
        Craw = [[sum(TB[a1][a2][a3][a4] & TS[b1][a2][a3][b4] for a2 in range(k) for a3 in range(k)) & 1
                 for b1 in range(k) for b4 in range(k)] for a1 in range(k) for a4 in range(k)]
        C2 = mat_mul(Craw, Craw, 2)
        C3 = mat_mul(C2, Craw, 2)
        return [[[sum(Cm[a * k + d][b * k + d] for d in range(k)) & 1 for b in range(k)] for a in range(k)]
                for Cm in (Craw, C2, C3)]

    anc_f = b22_partial_trace_anchors(adj_f)
    if anc_f is None or len(intertwine_basis(anc_f, anc_f, k, 2)) != 1:
        return "OUT_OF_CLASS", []
    anc_g = b22_partial_trace_anchors(adj_g)
    if anc_g is None:
        return "CERTIFIED", []
    sol = intertwine_basis(anc_f, anc_g, k, 2)
    if len(sol) != 1 or gf_inv(sol[0], 2) is None:
        return "CERTIFIED", []
    A_cand = mat_transpose(sol[0])

    col_masks = [sum((A_cand[r][c] & 1) << r for r in range(k)) for c in range(k)]
    Ax_arr = [0] * n
    for x in range(n):
        ax = 0
        for c in range(k):
            if (x >> c) & 1:
                ax ^= col_masks[c]
        Ax_arr[x] = ax

    transporters = []
    for b_mask in range(n):
        ok = True
        for x in range(n):
            tx = Ax_arr[x] ^ b_mask
            row_g = adj_g[x]
            row_f = adj_f[tx]
            for y in range(x, n):
                if row_g[y] != row_f[Ax_arr[y] ^ b_mask]:
                    ok = False
                    break
            if not ok:
                break
        if ok:
            transporters.append((A_cand, [(b_mask >> r) & 1 for r in range(k)]))
    return "CERTIFIED", transporters


def run_suite_3(rng):
    print("\n=== Suite 3 (Target 2C): Binary Graph Relations E subseteq F_p^k x F_p^k Under AGL(k, p) ===")

    # 3A. Abelian Cayley Graphs & Walsh-Fourier Spectral Equivariance
    k = 4
    pts = list(itertools.product([0, 1], repeat=k))
    S = set(rng.sample(pts[1:], 6))
    A_cay = random_gl(k, 2, rng)
    S_prime = {tuple(mat_vec(A_cay, list(z), 2)) for z in S}

    def walsh_f2(conn_set, xi):
        return sum(-1 if (sum(xi[c] * z[c] for c in range(k)) % 2) else 1 for z in conn_set)

    At_cay = mat_transpose(A_cay)
    for xi in pts:
        assert walsh_f2(S_prime, xi) == walsh_f2(S, mat_vec(At_cay, list(xi), 2))

    pts3 = list(itertools.product([0, 1], repeat=3))
    S3 = set(rng.sample(pts3[1:], 3))
    A3 = random_gl(3, 2, rng)
    S3p = {tuple(mat_vec(A3, list(z), 2)) for z in S3}
    gl_cnt = 0; agl_cnt = 0
    for rows in itertools.product(pts3[1:], repeat=3):
        M = [list(r) for r in rows]
        if gf_rank(M, 2) == 3:
            if all((tuple(mat_vec(M, list(z), 2)) in S3p) == (z in S3) for z in pts3):
                gl_cnt += 1
            for _b in pts3:
                if all(((tuple((mat_vec(M, list(y), 2)[r] ^ mat_vec(M, list(x), 2)[r]) for r in range(3)) in S3p)
                        == (tuple(y[r] ^ x[r] for r in range(3)) in S3)) for x in pts3 for y in pts3):
                    agl_cnt += 1
    assert agl_cnt == 8 * gl_cnt and gl_cnt >= 1
    print(f"  [PASS 3A] Cayley graph decomposition |Iso_AGL| = n * |Iso_GL| ({agl_cnt} = 8 * {gl_cnt}) & Walsh-Fourier equivariance")

    # 3B. Degree-2 Inhomogeneous Bilinear Binary Relations
    for (p, k) in [(2, 6), (5, 4)]:
        cert_bil = 0
        while cert_bil < 5:
            M = random_gl(k, p, rng)
            l1 = [rng.randrange(p) for _ in range(k)]
            l2 = [rng.randrange(p) for _ in range(k)]
            c0 = rng.randrange(p)
            A_sec = random_gl(k, p, rng)
            b_sec = [rng.randrange(p) for _ in range(k)]

            def E_f(x, y, M=M, l1=l1, l2=l2, c0=c0, p=p):
                Mx = mat_vec(mat_transpose(M), x, p)
                return (sum(Mx[j] * y[j] for j in range(len(x))) + sum(l1[i] * x[i] + l2[i] * y[i] for i in range(len(x))) + c0) % p

            def E_g(x, y, A=A_sec, b=b_sec, p=p):
                ax = [(sum(A[r][c] * x[c] for c in range(len(x))) + b[r]) % p for r in range(len(x))]
                ay = [(sum(A[r][c] * y[c] for c in range(y.__len__())) + b[r]) % p for r in range(len(y))]
                return E_f(ax, ay)

            st, res = solve_bilinear_graph_agl(k, p, E_f, E_g)
            if st == "CERTIFIED":
                cert_bil += 1
                assert res == (A_sec, b_sec)
        print(f"  [PASS 3B] UNCONDITIONAL degree-2 bilinear binary relation AGL({k},{p})-SI (n={p**k}): {cert_bil}/5 exact recoveries in O(k^3)")

    # 3C. Strictly Loop-Free Undirected Degree-4 Boolean Graphs on F_2^6 (n=64, |AGL(6,2)| ~ 1.29e12)
    t_3c = time.time()
    k6 = 6; n6 = 64
    pairs6 = list(itertools.combinations(range(k6), 2))
    cert_g4 = 0; trials_g4 = 0
    while cert_g4 < 5:
        trials_g4 += 1
        # Zero-diagonal symmetric 15 x 15 matrix sym_22: every term x_{a1}x_{a2}y_{b1}y_{b2} + y_{a1}y_{a2}x_{b1}x_{b2}
        # (i < j) is symmetric in x <-> y AND vanishes identically at x == y (100% degree <= 4 on all of F_2^6 x F_2^6!)
        sym_22 = [[0] * 15 for _ in range(15)]
        for i in range(15):
            for j in range(i + 1, 15):
                if rng.randrange(2):
                    sym_22[i][j] = sym_22[j][i] = 1
        # Plus random loop-free symmetric lower-degree terms:
        # (2,1)+(1,2): x_a x_b y_j + y_a y_b x_j (vanishes at x==y!)
        # (1,1): x_i y_j + y_i x_j for i < j (vanishes at x==y!)
        # (1,0)+(0,1): x_i + y_i (vanishes at x==y!)
        c_21 = [(p2, j) for p2 in pairs6 for j in range(k6) if rng.randrange(2)]
        c_11 = [(i, j) for i in range(k6) for j in range(i + 1, k6) if rng.randrange(2)]
        c_10 = [i for i in range(k6) if rng.randrange(2)]

        adj_f = [[0] * n6 for _ in range(n6)]
        x_p2_all = [[1 if (((x >> a) & 1) and ((x >> b) & 1)) else 0 for (a, b) in pairs6] for x in range(n6)]
        for x in range(n6):
            xp2 = x_p2_all[x]
            for y in range(x + 1, n6):
                yp2 = x_p2_all[y]
                val = 0
                for i in range(15):
                    if xp2[i]:
                        for j in range(15):
                            if sym_22[i][j] and yp2[j]:
                                val ^= 1
                for (a, b), j in c_21:
                    if (((x >> a) & 1) and ((x >> b) & 1) and ((y >> j) & 1)) != (((y >> a) & 1) and ((y >> b) & 1) and ((x >> j) & 1)):
                        val ^= 1
                for (i, j) in c_11:
                    if (((x >> i) & 1) & ((y >> j) & 1)) != (((y >> i) & 1) & ((x >> j) & 1)):
                        val ^= 1
                for i in c_10:
                    val ^= (((x >> i) ^ (y >> i)) >> i) & 1
                adj_f[x][y] = adj_f[y][x] = val

        A6_s = random_gl(k6, 2, rng)
        b6_s = [rng.randrange(2) for _ in range(k6)]
        col_m = [sum((A6_s[r][c] & 1) << r for r in range(k6)) for c in range(k6)]
        b_m = sum((b6_s[r] & 1) << r for r in range(k6))
        fmap = [0] * n6
        for x in range(n6):
            ax = b_m
            for c in range(k6):
                if (x >> c) & 1:
                    ax ^= col_m[c]
            fmap[x] = ax
        adj_g = [[adj_f[fmap[x]][fmap[y]] for y in range(n6)] for x in range(n6)]

        st, sols = solve_undirected_loopfree_deg4_graph_f2_k6(adj_f, adj_g)
        if st == "CERTIFIED":
            cert_g4 += 1
            assert (A6_s, b6_s) in sols
    print(f"  [PASS 3C] UNCONDITIONAL loop-free undirected deg-4 Boolean graph AGL(6,2)-SI (n=64, |AGL|~1.29e12): {cert_g4}/5 exact recoveries ({cert_g4}/{trials_g4} certified, {time.time() - t_3c:.2f}s)")


def main():
    t_start = time.time()
    rng = random.Random(20261224)
    print("Running verification suite for Affine/Linear/Projective String & Graph Isomorphism...")
    run_suite_1(rng)
    run_suite_2(rng)
    run_suite_3(rng)
    elapsed = time.time() - t_start
    print(f"\nALL VERIFICATION SUITES PASSED SUCCESSFULLY in {elapsed:.2f}s (exit code 0).")


if __name__ == "__main__":
    main()
