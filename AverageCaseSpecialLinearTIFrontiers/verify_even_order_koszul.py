"""
Verification script:
Even-Order Lifting, Tensor Powers, and Sub-Koszul Flattenings
(Bridging GenericOrdinaryFourTI and 3-TI_SL).

Verifies:
1. Balanced 3|3 flattening ranks of T^{\otimes 2} and its S_2-isotypic components
   T^{+++} and T^{+--} for n = 3, 4, 5.
2. Koszul flattening K_k(T) shapes, ranks, determinants, and GL_n^3-equivariance
   for odd n = 3, 5 and even n = 4, 6.
3. Koszul-syzygy rank deficiency of the sub-exponential symmetric flattening
   Sym^2 V_1 x Sym^2 V_2 x V_3* -> Sym^3 V_1 x Sym^3 V_2 for n = 4 (400x400, rank 308).
4. Quadratic double-Koszul map Q_m(T) for even n = 2 (2x2, rank 2, Cayley hyperdet)
   and n = 4 (64x64, rank 36 = C(4,2)^2).
5. Even-n square Schur flattening L_{(2,1)->(2,2)}(T) for n = 4 (80x80):
   full rank 80/80 in char 2 (GF(256)), p = 5, 7, 1009;
   exact modular obstruction rank 68/80 in char 3 (GF(9));
   exact GL_4^3-semi-invariant law det L(gT) = (det g1 det g2 det g3)^20 det L(T).
6. Dimension ratios and minimal square single-mode Schur transitions for even n = 4, 6, 8, 10.
"""

import numpy as np
from itertools import combinations, combinations_with_replacement
from fractions import Fraction


def mod_rank(M, p):
    M = M.copy() % p
    rows, cols = M.shape
    r = 0
    for c in range(cols):
        piv = -1
        for i in range(r, rows):
            if M[i, c] != 0:
                piv = i
                break
        if piv == -1:
            continue
        if piv != r:
            M[[r, piv]] = M[[piv, r]]
        inv = pow(int(M[r, c]), p - 2, p)
        M[r, c:] = (M[r, c:] * inv) % p
        for i in range(rows):
            if i != r and M[i, c] != 0:
                fac = int(M[i, c])
                M[i, c:] = (M[i, c:] - fac * M[r, c:]) % p
        r += 1
    return r


def mod_det(M, p):
    M = M.copy() % p
    n = M.shape[0]
    det = 1
    for c in range(n):
        piv = -1
        for i in range(c, n):
            if M[i, c] != 0:
                piv = i
                break
        if piv == -1:
            return 0
        if piv != c:
            M[[c, piv]] = M[[piv, c]]
            det = (-det) % p
        det = (det * int(M[c, c])) % p
        inv = pow(int(M[c, c]), p - 2, p)
        for i in range(c + 1, n):
            if M[i, c] != 0:
                fac = (int(M[i, c]) * inv) % p
                M[i, c:] = (M[i, c:] - fac * M[c, c:]) % p
    return det


def nullspace_mod(M, p):
    M = M.copy() % p
    rows, cols = M.shape
    piv_cols = []
    r = 0
    for c in range(cols):
        piv = -1
        for i in range(r, rows):
            if M[i, c] != 0:
                piv = i
                break
        if piv == -1:
            continue
        if piv != r:
            M[[r, piv]] = M[[piv, r]]
        inv = pow(int(M[r, c]), p - 2, p)
        M[r, c:] = (M[r, c:] * inv) % p
        for i in range(rows):
            if i != r and M[i, c] != 0:
                fac = int(M[i, c])
                M[i, c:] = (M[i, c:] - fac * M[r, c:]) % p
        piv_cols.append(c)
        r += 1
    free_cols = [c for c in range(cols) if c not in piv_cols]
    basis = []
    for fc in free_cols:
        v = np.zeros(cols, dtype=np.int64)
        v[fc] = 1
        for idx, pc in enumerate(piv_cols):
            v[pc] = (-M[idx, fc]) % p
        basis.append(v)
    return np.array(basis, dtype=np.int64)


# ---------------------------------------------------------------------------
# 1. Tensor squares T^{\otimes 2}, T^{+++}, T^{+--}
# ---------------------------------------------------------------------------
def verify_tensor_squares():
    print("=" * 72)
    print("1. BALANCED 3|3 FLATTENING RANKS OF T^{\\otimes 2}, T^{+++}, T^{+--}")
    print("=" * 72)
    p = 1009
    rng = np.random.default_rng(7)
    cuts = [
        ("(1,2,3)|(1',2',3')", (0, 1, 2, 3, 4, 5)),
        ("(1,2,3')|(3,1',2')", (0, 1, 5, 2, 3, 4)),
        ("(1,2,1')|(3,2',3')", (0, 1, 3, 2, 4, 5)),
        ("(1,3,1')|(2,2',3')", (0, 2, 3, 1, 4, 5)),
    ]
    for n in [3, 4, 5]:
        T = rng.integers(0, p, size=(n, n, n))
        T2 = np.einsum("ijk,abc->ijkabc", T, T) % p
        S0 = T2
        S1 = np.transpose(T2, (3, 1, 2, 0, 4, 5))
        S2 = np.transpose(T2, (0, 4, 2, 3, 1, 5))
        S3 = np.transpose(T2, (0, 1, 5, 3, 4, 2))
        T_ppp = (S0 + S1 + S2 + S3) % p
        T_pmm = (S0 + S1 - S2 - S3) % p
        print(f"n = {n} (matrix size n^3 = {n**3}, 3n^2 - 2 = {3*n**2 - 2}, n^2 = {n**2}):")
        for label, ten in [("T^otimes 2", T2), ("T+++", T_ppp), ("T+--", T_pmm)]:
            parts = []
            for cname, perm in cuts:
                M = np.transpose(ten, perm).reshape(n**3, n**3)
                rk = mod_rank(M, p)
                parts.append(f"{cname}: {rk}")
            print(f"  {label:10s} | " + " | ".join(parts))
        # Assertions
        assert mod_rank(T2.reshape(n**3, n**3), p) == 1
        assert mod_rank(np.transpose(T2, (0, 1, 5, 2, 3, 4)).reshape(n**3, n**3), p) == n**2
        assert mod_rank(T_ppp.reshape(n**3, n**3), p) == 3 * n**2 - 2
        assert mod_rank(T_pmm.reshape(n**3, n**3), p) == 3 * n**2 - 2
        assert mod_rank(np.transpose(T_ppp, (0, 1, 3, 2, 4, 5)).reshape(n**3, n**3), p) == n**2
        assert mod_rank(np.transpose(T_pmm, (0, 1, 3, 2, 4, 5)).reshape(n**3, n**3), p) == n**2


# ---------------------------------------------------------------------------
# 2. Koszul flattenings K_k(T) for n = 3, 4, 5, 6
# ---------------------------------------------------------------------------
def build_koszul(T, k, p):
    n = T.shape[0]
    lam_k = list(combinations(range(n), k))
    lam_k1 = list(combinations(range(n), k + 1))
    idx_k1 = {t: idx for idx, t in enumerate(lam_k1)}
    rows = len(lam_k1) * n
    cols = len(lam_k) * n
    M = np.zeros((rows, cols), dtype=np.int64)
    for col_I, I in enumerate(lam_k):
        I_set = set(I)
        for i in range(n):
            if i in I_set:
                continue
            # sign of i ^ I: number of elements in I smaller than i
            pos = sum(1 for x in I if x < i)
            sgn = -1 if (pos % 2 == 1) else 1
            J = tuple(sorted(I + (i,)))
            row_J = idx_k1[J]
            # Block (row_J, col_I) gets sgn * T[i, :, :].T (maps V2* -> V3)
            # T[i, j, l]: col is j in V2*, row is l in V3
            M[row_J * n : (row_J + 1) * n, col_I * n : (col_I + 1) * n] = (
                M[row_J * n : (row_J + 1) * n, col_I * n : (col_I + 1) * n]
                + sgn * T[i].T
            ) % p
    return M


def verify_koszul_flattenings():
    print("\n" + "=" * 72)
    print("2. KOSZUL FLATTENINGS K_k(T) FOR n = 3, 4, 5, 6")
    print("=" * 72)
    p = 1009
    rng = np.random.default_rng(123)
    for n in [3, 4, 5, 6]:
        T = rng.integers(0, p, size=(n, n, n))
        if n % 2 == 1:
            k = (n - 1) // 2
            K = build_koszul(T, k, p)
            rk = mod_rank(K, p)
            detT = mod_det(K, p)
            w = K.shape[0] // n
            # Equivariance check
            g1 = rng.integers(0, p, size=(n, n))
            g2 = rng.integers(0, p, size=(n, n))
            g3 = rng.integers(0, p, size=(n, n))
            S = np.einsum("ia,jb,kc,abc->ijk", g1, g2, g3, T) % p
            detS = mod_det(build_koszul(S, k, p), p)
            dg = (mod_det(g1, p) * mod_det(g2, p) * mod_det(g3, p)) % p
            pred = (pow(dg, w, p) * detT) % p
            print(
                f"  n={n} (odd),  k={k}: shape {K.shape[0]}x{K.shape[1]}, "
                f"rank={rk}, det={detT}, weight w={w}, equiv_match={detS == pred}"
            )
            assert rk == K.shape[0] and detT != 0 and detS == pred
        else:
            m = n // 2
            for k in [m - 1, m]:
                K = build_koszul(T, k, p)
                rk = mod_rank(K, p)
                print(
                    f"  n={n} (even), k={k}: shape {K.shape[0]}x{K.shape[1]} (rectangular), "
                    f"rank={rk} / min({K.shape[0]},{K.shape[1]})={min(K.shape)}"
                )
                assert rk == min(K.shape) and K.shape[0] != K.shape[1]


# ---------------------------------------------------------------------------
# 3. Sub-exponential multi-mode symmetric flattening for n = 4
# ---------------------------------------------------------------------------
def verify_sym2_syzygy():
    print("\n" + "=" * 72)
    print("3. SYMMETRIC-POWER FLATTENING SYZYGY OBSTRUCTION (n = 4)")
    print("=" * 72)
    n = 4
    p = 1009
    rng = np.random.default_rng(42)
    T = rng.integers(0, p, size=(n, n, n))
    s2 = list(combinations_with_replacement(range(n), 2))
    s3 = list(combinations_with_replacement(range(n), 3))
    s3_idx = {t: i for i, t in enumerate(s3)}
    rows = len(s3) * len(s3)
    cols = len(s2) * len(s2) * n
    M = np.zeros((rows, cols), dtype=np.int64)
    for idx_a, a in enumerate(s2):
        for idx_b, b in enumerate(s2):
            for k in range(n):
                col = (idx_a * len(s2) + idx_b) * n + k
                for i in range(n):
                    ia2 = s3_idx[tuple(sorted(a + (i,)))]
                    for j in range(n):
                        ib2 = s3_idx[tuple(sorted(b + (j,)))]
                        row = ia2 * len(s3) + ib2
                        M[row, col] = (M[row, col] + T[i, j, k]) % p
    rk = mod_rank(M, p)
    expected_corank = (n * (n - 1) // 2) * (n * n) - (n * (n - 1) * (n - 2) // 6)
    print(
        f"  Sym^2 V1 x Sym^2 V2 x V3* -> Sym^3 V1 x Sym^3 V2: "
        f"shape {rows}x{cols}, rank={rk}, corank={rows - rk}, "
        f"Koszul-syzygy formula C(4,2)*4^2 - C(4,3) = {expected_corank}"
    )
    assert rows == 400 and cols == 400 and rk == 400 - expected_corank == 308


# ---------------------------------------------------------------------------
# 4. Quadratic double-Koszul map Q_m(T) for even n = 2, 4
# ---------------------------------------------------------------------------
def verify_double_koszul():
    print("\n" + "=" * 72)
    print("4. QUADRATIC DOUBLE-KOSZUL MAP Q_m(T) FOR EVEN n = 2, 4")
    print("=" * 72)
    p = 1009
    rng = np.random.default_rng(42)

    # n = 2 (m = 1): Lambda^0 V1 x V2* x Lambda^0 V3 -> Lambda^2 V1 x V2 x Lambda^2 V3 (2x2)
    T2 = rng.integers(0, p, size=(2, 2, 2))
    Q1 = np.zeros((2, 2), dtype=np.int64)
    for j1 in range(2):
        for j2 in range(2):
            Q1[j2, j1] = (
                T2[0, j1, 0] * T2[1, j2, 1]
                - T2[1, j1, 0] * T2[0, j2, 1]
                - T2[0, j1, 1] * T2[1, j2, 0]
                + T2[1, j1, 1] * T2[0, j2, 0]
            ) % p
    rk1, det1 = mod_rank(Q1, p), mod_det(Q1, p)
    print(f"  n=2 (m=1): shape 2x2, rank={rk1}/2, det={det1} (Cayley hyperdeterminant)")
    assert rk1 == 2 and det1 != 0

    # n = 4 (m = 2): Lambda^1 V1 x V2* x Lambda^1 V3 -> Lambda^3 V1 x V2 x Lambda^3 V3 (64x64)
    n = 4
    T4 = rng.integers(0, p, size=(n, n, n))
    lam3 = list(combinations(range(n), 3))
    lam3_idx = {t: idx for idx, t in enumerate(lam3)}

    def wedge_1_2(a, b, c):
        if a == b or a == c or b == c:
            return None, 0
        lst = [a, b, c]
        sgn = 1
        for x in range(3):
            for y in range(x + 1, 3):
                if lst[x] > lst[y]:
                    sgn = -sgn
        return lam3_idx[tuple(sorted(lst))], sgn

    Q2 = np.zeros((64, 64), dtype=np.int64)
    for a in range(n):
        for j1 in range(n):
            for c in range(n):
                col = (a * n + j1) * n + c
                for i1 in range(n):
                    for i2 in range(i1 + 1, n):
                        ri, si = wedge_1_2(a, i1, i2)
                        if si == 0:
                            continue
                        for k1 in range(n):
                            for k2 in range(k1 + 1, n):
                                rk, sk = wedge_1_2(c, k1, k2)
                                if sk == 0:
                                    continue
                                for j2 in range(n):
                                    val = (
                                        T4[i1, j1, k1] * T4[i2, j2, k2]
                                        - T4[i2, j1, k1] * T4[i1, j2, k2]
                                        - T4[i1, j1, k2] * T4[i2, j2, k1]
                                        + T4[i2, j1, k2] * T4[i1, j2, k1]
                                    ) % p
                                    row = (ri * n + j2) * n + rk
                                    Q2[row, col] = (Q2[row, col] + si * sk * val) % p
    rk2 = mod_rank(Q2, p)
    print(f"  n=4 (m=2): shape 64x64, rank={rk2}/64 (exact intermediate dim C(4,2)^2 = 36)")
    assert rk2 == 36


# ---------------------------------------------------------------------------
# 5. Even-n = 4 square Schur flattening L_{(2,1)->(2,2)}(T) (80x80)
# ---------------------------------------------------------------------------
def build_n4_schur_operators(p):
    n = 4
    lam2 = list(combinations(range(n), 2))
    lam2_idx = {t: i for i, t in enumerate(lam2)}
    lam3 = list(combinations(range(n), 3))
    lam3_idx = {t: i for i, t in enumerate(lam3)}

    W21 = np.zeros((len(lam3), len(lam2) * n), dtype=np.int64)
    for ia, (a, b) in enumerate(lam2):
        for c in range(n):
            if c == a or c == b:
                continue
            lst = [a, b, c]
            sgn = 1
            for x in range(3):
                for y in range(x + 1, 3):
                    if lst[x] > lst[y]:
                        sgn = -sgn
            W21[lam3_idx[tuple(sorted(lst))], ia * n + c] = sgn % p
    B21 = nullspace_mod(W21, p)  # (20, 24)

    s2lam2 = [(i, j) for i in range(len(lam2)) for j in range(i, len(lam2))]
    s2lam2_idx = {t: k for k, t in enumerate(s2lam2)}
    drop_idx = s2lam2_idx[(lam2_idx[(0, 1)], lam2_idx[(2, 3)])]
    keep_rows = [r for r in range(len(s2lam2)) if r != drop_idx]

    act = np.zeros((n, 20, 20), dtype=np.int64)
    for v in range(n):
        full = np.zeros((21, 20), dtype=np.int64)
        for b_idx in range(20):
            vec = B21[b_idx]
            for ia in range(len(lam2)):
                for c in range(n):
                    coeff = int(vec[ia * n + c])
                    if coeff == 0 or v == c:
                        continue
                    ib = lam2_idx[(min(v, c), max(v, c))]
                    sgn = 1 if v < c else -1
                    pair = (ia, ib) if ia <= ib else (ib, ia)
                    row = s2lam2_idx[pair]
                    full[row, b_idx] = (full[row, b_idx] + coeff * sgn) % p
        p1 = s2lam2_idx[(lam2_idx[(0, 1)], lam2_idx[(2, 3)])]
        p2 = s2lam2_idx[(lam2_idx[(0, 2)], lam2_idx[(1, 3)])]
        p3 = s2lam2_idx[(lam2_idx[(0, 3)], lam2_idx[(1, 2)])]
        assert np.all((full[p1] - full[p2] + full[p3]) % p == 0)
        act[v] = full[keep_rows, :]
    return act


def build_n4_L(T, act, p):
    n = 4
    M = np.zeros((80, 80), dtype=np.int64)
    for b_idx in range(20):
        for j in range(n):
            col = b_idx * n + j
            for i in range(n):
                for k in range(n):
                    val = int(T[i, j, k])
                    if val == 0:
                        continue
                    M[k * 20 : (k + 1) * 20, col] = (
                        M[k * 20 : (k + 1) * 20, col] + val * act[i, :, b_idx]
                    ) % p
    return M


def verify_n4_schur_flattening():
    print("\n" + "=" * 72)
    print("5. EVEN n = 4 SQUARE SCHUR FLATTENING S_(2,1) V1 x V2* -> S_(2,2) V1 x V3")
    print("=" * 72)
    # Prime fields p = 5, 7, 1009
    for p in [5, 7, 1009]:
        act = build_n4_schur_operators(p)
        rng = np.random.default_rng(100 + p)
        rk, detT = 0, 0
        for trial in range(10):
            T = rng.integers(0, p, size=(4, 4, 4))
            M = build_n4_L(T, act, p)
            rk = mod_rank(M, p)
            if rk == 80:
                detT = mod_det(M, p)
                break
        print(f"  GF({p:4d}): rank = {rk}/80, det = {detT} (found on trial {trial + 1})")
        assert rk == 80 and detT != 0

    # Equivariance check at p = 1009
    p = 1009
    act = build_n4_schur_operators(p)
    rng = np.random.default_rng(2025)
    T = rng.integers(0, p, size=(4, 4, 4))
    detT = mod_det(build_n4_L(T, act, p), p)
    g1 = rng.integers(0, p, size=(4, 4))
    g2 = rng.integers(0, p, size=(4, 4))
    g3 = rng.integers(0, p, size=(4, 4))
    S = np.einsum("ia,jb,kc,abc->ijk", g1, g2, g3, T) % p
    detS = mod_det(build_n4_L(S, act, p), p)
    dg = (mod_det(g1, p) * mod_det(g2, p) * mod_det(g3, p)) % p
    pred = (pow(dg, 20, p) * detT) % p
    print(f"  GL_4^3 equivariance over GF(1009): det(gT)={detS}, (det g1 g2 g3)^20 det(T)={pred}, match={detS == pred}")
    assert detS == pred

    # Characteristic 2 over GF(256)
    def gf256_mul(a, b):
        res = 0
        while b:
            if b & 1:
                res ^= a
            a <<= 1
            if a & 0x100:
                a ^= 0x11B
            b >>= 1
        return res

    inv256 = [0] * 256
    for a in range(1, 256):
        x, r, e = a, 1, 254
        while e:
            if e & 1:
                r = gf256_mul(r, x)
            x = gf256_mul(x, x)
            e >>= 1
        inv256[a] = r

    act2 = build_n4_schur_operators(2)
    rng = np.random.default_rng(77)
    T2 = rng.integers(0, 256, size=(4, 4, 4))
    M2 = np.zeros((80, 80), dtype=np.int64)
    for b_idx in range(20):
        for j in range(4):
            col = b_idx * 4 + j
            for i in range(4):
                for k in range(4):
                    val = int(T2[i, j, k])
                    if not val:
                        continue
                    for r in range(20):
                        if act2[i, r, b_idx]:
                            M2[k * 20 + r, col] ^= val
    # Rank over GF(256)
    r = 0
    for c in range(80):
        piv = -1
        for i in range(r, 80):
            if M2[i, c] != 0:
                piv = i
                break
        if piv == -1:
            continue
        M2[[r, piv]] = M2[[piv, r]]
        inv = inv256[int(M2[r, c])]
        for j in range(c, 80):
            M2[r, j] = gf256_mul(int(M2[r, j]), inv)
        for i in range(80):
            if i != r and M2[i, c] != 0:
                fac = int(M2[i, c])
                for j in range(c, 80):
                    M2[i, j] ^= gf256_mul(fac, int(M2[r, j]))
        r += 1
    print(f"  GF(256) (char 2): rank = {r}/80 (NONZERO IN CHAR 2!)")
    assert r == 80

    # Characteristic 3 over GF(9)
    def gf9_mul(x, y):
        a, b = x % 3, x // 3
        c, d = y % 3, y // 3
        return ((a * c - b * d) % 3) + 3 * ((a * d + b * c) % 3)

    def gf9_add(x, y):
        return ((x % 3 + y % 3) % 3) + 3 * ((x // 3 + y // 3) % 3)

    def gf9_sub(x, y):
        return ((x % 3 - y % 3) % 3) + 3 * ((x // 3 - y // 3) % 3)

    inv9 = [0] * 9
    for a in range(1, 9):
        for b in range(1, 9):
            if gf9_mul(a, b) == 1:
                inv9[a] = b

    act3 = build_n4_schur_operators(3)
    T9 = rng.integers(0, 9, size=(4, 4, 4))
    M9 = np.zeros((80, 80), dtype=np.int64)
    for b_idx in range(20):
        for j in range(4):
            col = b_idx * 4 + j
            for i in range(4):
                for k in range(4):
                    val = int(T9[i, j, k])
                    if not val:
                        continue
                    for row_r in range(20):
                        a_val = int(act3[i, row_r, b_idx])
                        if a_val:
                            M9[k * 20 + row_r, col] = gf9_add(
                                int(M9[k * 20 + row_r, col]), gf9_mul(val, a_val)
                            )
    r3 = 0
    for c in range(80):
        piv = -1
        for i in range(r3, 80):
            if M9[i, c] != 0:
                piv = i
                break
        if piv == -1:
            continue
        M9[[r3, piv]] = M9[[piv, r3]]
        inv = inv9[int(M9[r3, c])]
        for j in range(c, 80):
            M9[r3, j] = gf9_mul(int(M9[r3, j]), inv)
        for i in range(80):
            if i != r3 and M9[i, c] != 0:
                fac = int(M9[i, c])
                for j in range(c, 80):
                    M9[i, j] = gf9_sub(int(M9[i, j]), gf9_mul(fac, int(M9[r3, j])))
        r3 += 1
    print(f"  GF(9)   (char 3): rank = {r3}/80 (modular obstruction: corank 12 = 16 - 4)")
    assert r3 == 68


# ---------------------------------------------------------------------------
# 6. Square single-mode Schur families for even n = 4, 6, 8, 10
# ---------------------------------------------------------------------------
def schur_dim(lam, n):
    lam = list(lam) + [0] * (n - len(lam))
    h = [lam[i] + n - 1 - i for i in range(n)]
    num = 1
    den = 1
    for i in range(n):
        for j in range(i + 1, n):
            num *= h[i] - h[j]
            den *= j - i
    return num // den


def verify_even_n_schur_families():
    print("\n" + "=" * 72)
    print("6. SQUARE SINGLE-MODE SCHUR FAMILIES FOR EVEN n = 4, 6, 8, 10")
    print("=" * 72)
    for n in [4, 6, 8, 10]:
        # Universal 2-row family: (n-2, n-3, 0^{n-2}) -> (n-2, n-2, 0^{n-2})
        lam = (n - 2, n - 3) + (0,) * (n - 2)
        lam2 = (n - 2, n - 2) + (0,) * (n - 2)
        d1, d2 = schur_dim(lam, n), schur_dim(lam2, n)
        print(f"  n={n:2d} universal 2-row: {lam[:2]} -> {lam2[:2]}, dim={d1} (matrix {d1*n}x{d1*n})")
        assert d1 == d2

    # Rectangle-minus-1 family (c^p, c-1, 0^{cp}) -> (c^{p+1}, 0^{cp}) for n - 1 = (c+1)p
    for n, c, p in [(4, 2, 1), (10, 2, 3), (16, 2, 5)]:
        lam = (c,) * p + (c - 1,) + (0,) * (c * p)
        lam2 = (c,) * (p + 1) + (0,) * (c * p)
        d1, d2 = schur_dim(lam, n), schur_dim(lam2, n)
        print(f"  n={n:2d} rect-minus-1 (c={c},p={p}): dim={d1} (matrix {d1*n}x{d1*n})")
        assert d1 == d2 and len(lam) == n

    # 2-column family (2^p, 1^q, 0^r) -> (2^p, 1^{q+1}, 0^{r-1}) when (2q+3) | (n+2)
    for n, q in [(4, 0), (8, 1), (10, 0), (12, 2)]:
        d = 2 * q + 3
        assert (n + 2) % d == 0
        r = (q + 1) * (n + 2) // d
        p = n - q - r
        lam = (2,) * p + (1,) * q + (0,) * r
        lam2 = (2,) * p + (1,) * (q + 1) + (0,) * (r - 1)
        d1, d2 = schur_dim(lam, n), schur_dim(lam2, n)
        print(f"  n={n:2d} 2-col (p={p},q={q},r={r}): dim={d1} (matrix {d1*n}x{d1*n})")
        assert d1 == d2


if __name__ == "__main__":
    verify_tensor_squares()
    verify_koszul_flattenings()
    verify_sym2_syzygy()
    verify_double_koszul()
    verify_n4_schur_flattening()
    verify_even_n_schur_families()
    print("\nALL VERIFICATIONS PASSED!")
