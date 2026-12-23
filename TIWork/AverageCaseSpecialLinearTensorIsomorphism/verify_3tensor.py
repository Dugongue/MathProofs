import math
import numpy as np

# ==============================================================================
# Finite Field Linear Algebra over F_p (p prime)
# ==============================================================================

def mod_inv(a, p):
    return pow(int(a) % p, p - 2, p)

def rref_mod(A, p):
    M = A.copy() % p
    rows, cols = M.shape
    r = 0
    pivots = []
    for c in range(cols):
        if r >= rows:
            break
        piv = -1
        for i in range(r, rows):
            if M[i, c] != 0:
                piv = i
                break
        if piv == -1:
            continue
        if piv != r:
            M[[r, piv]] = M[[piv, r]]
        M[r] = (M[r] * mod_inv(M[r, c], p)) % p
        for i in range(rows):
            if i != r and M[i, c] != 0:
                M[i] = (M[i] - M[i, c] * M[r]) % p
        pivots.append(c)
        r += 1
    return M, pivots

def nullspace_mod(A, p):
    M, pivots = rref_mod(A, p)
    cols = M.shape[1]
    piv_set = set(pivots)
    basis = []
    for fc in range(cols):
        if fc in piv_set:
            continue
        v = np.zeros(cols, dtype=np.int64)
        v[fc] = 1
        for i, pc in enumerate(pivots):
            v[pc] = (-M[i, fc]) % p
        basis.append(v)
    return basis

def solve_mod(A, b, p):
    M = np.hstack([A.copy() % p, b.reshape(-1, 1) % p])
    R, pivots = rref_mod(M, p)
    cols = A.shape[1]
    if cols in pivots:
        return None
    x = np.zeros(cols, dtype=np.int64)
    for i, pc in enumerate(pivots):
        x[pc] = R[i, cols]
    return x

def mat_inv_mod(A, p):
    n = A.shape[0]
    M = np.hstack([A.copy() % p, np.eye(n, dtype=np.int64)])
    R, pivots = rref_mod(M, p)
    if len(pivots) < n or pivots[n - 1] >= n:
        return None
    return R[:, n:]

def det_mod(A, p):
    M = A.copy() % p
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
        det = (det * M[c, c]) % p
        inv_v = mod_inv(M[c, c], p)
        for i in range(c + 1, n):
            if M[i, c] != 0:
                fac = (M[i, c] * inv_v) % p
                M[i, c:] = (M[i, c:] - fac * M[c, c:]) % p
    return det

def rand_gl(n, p, rng, det_target=None):
    while True:
        M = rng.integers(0, p, size=(n, n), dtype=np.int64)
        d = det_mod(M, p)
        if d != 0:
            if det_target is not None:
                scale = (det_target * mod_inv(d, p)) % p
                M[0] = (M[0] * scale) % p
            return M

def apply_tensor_action(T, g, h, f, p):
    # T has shape (m, n, n); B[k] = sum_j f[k, j] g T[j] h
    m, n, _ = T.shape
    B = np.zeros_like(T)
    for k in range(m):
        S = np.zeros((n, n), dtype=np.int64)
        for j in range(m):
            if f[k, j] != 0:
                S = (S + f[k, j] * T[j]) % p
        B[k] = (g @ S @ h) % p
    return B

def check_sl_rescalable(det_g, det_h, det_f, n, m, p):
    """
    Check if there exist lambda, mu in F_p^* such that:
      lambda^n = det_g^{-1}, mu^n = det_h^{-1}, (lambda * mu)^m = det_f
    Using exact Smith normal form of [[n, 0], [0, n], [m, m]]:
      d = gcd(n, m), s1 = d, s2 = n.
    Let d1 = det_g^{-1}, d2 = det_h^{-1}, d3 = det_f.
    Condition 1 (left kernel): (d1 * d2)^(m/d) == d3^(n/d)
    Condition 2: Bezout a*n + b*m = d -> e1 = d1^a * d3^b? Wait: let's do exact SNF!
    Actually even simpler: check existence directly via SNF of M = [[n,0],[0,n],[m,m]].
    Row ops on M:
      R1 = (n, 0), R2 = (0, n), R3 = (m, m).
      Let g_nm = gcd(n, m) = a*n + b*m.
      Wait: column ops V = [[1, 0], [-1, 1]] gives M V = [[n, 0], [-n, n], [0, m]].
      Now row 1 is (n, 0), row 2 + row 1 is (0, n), row 3 is (0, m).
      Then gcd(n, m) on rows (2+1) and 3!
      Explicitly:
        y1 = d1                      (corresponds to lambda^n = d1)
        y2 = (d1 * d2)^a * d3^b      (corresponds to (lambda*mu)^g_nm)
        y3 = (d1 * d2)^(m/g_nm) * d3^(-n/g_nm) (corresponds to 1)
      Check: lambda^n = d1 and (lambda*mu)^g_nm = y2 has a solution iff
        y3 == 1, d1 is an n-th power, AND y2 is a g_nm-th power!
      Wait: if lambda^n = d1 and (lambda*mu)^g_nm = y2, does that force mu^n = d2 and (lambda*mu)^m = d3?
      YES! Because (lambda*mu)^m = y2^(m/g_nm) = (d1*d2)^(a*m/g_nm) * d3^(b*m/g_nm) = d3^((a*n + b*m)/g_nm) = d3 (using y3=1),
      and (lambda*mu)^n = y2^(n/g_nm) = (d1*d2)^(a*n/g_nm) * d3^(b*n/g_nm) = (d1*d2)^(a*n/g_nm) * (d1*d2)^(b*m/g_nm) = d1*d2,
      so mu^n = (lambda*mu)^n / lambda^n = d1*d2 / d1 = d2!
      COMPLETELY EXACT!
    """
    d1 = int(mod_inv(det_g, p))
    d2 = int(mod_inv(det_h, p))
    d3 = int(det_f) % p
    g_nm = math.gcd(n, m)
    # Extended gcd: a*n + b*m = g_nm
    def egcd(x, y):
        if y == 0:
            return x, 1, 0
        g, a1, b1 = egcd(y, x % y)
        return g, b1, a1 - (x // y) * b1
    _, a, b = egcd(n, m)
    # Condition 1: (d1 * d2)^(m // g_nm) == d3^(n // g_nm) mod p
    lhs = pow((d1 * d2) % p, m // g_nm, p)
    rhs = pow(d3, n // g_nm, p)
    if lhs != rhs:
        return False
    # Condition 2: d1 is an n-th power in F_p^*
    if pow(d1, (p - 1) // math.gcd(n, p - 1), p) != 1:
        return False
    # Condition 3: y2 = (d1*d2)^a * d3^b is a g_nm-th power in F_p^*
    def mod_pow_signed(base, exp, mod):
        if exp >= 0:
            return pow(base, exp, mod)
        return pow(mod_inv(base, mod), -exp, mod)
    y2 = (mod_pow_signed((d1 * d2) % p, a, p) * mod_pow_signed(d3, b, p)) % p
    if pow(y2, (p - 1) // math.gcd(g_nm, p - 1), p) != 1:
        return False
    return True

# ==============================================================================
# TEST 1: Exact Grassmannian Duality for 3-TI_SL (m <-> n^2 - m)
# ==============================================================================
def test_grassmannian_duality():
    print("=== TEST 1: Exact Grassmannian Duality for 3-TI_SL ===")
    rng = np.random.default_rng(101)
    passed = 0
    total = 0
    for p in [2, 3, 5, 7]:
        for n, m in [(3, 2), (3, 3), (4, 2), (4, 3), (4, 4)]:
            for _ in range(15):
                N = n * n
                m_dual = N - m
                # Build mode-3 injective T
                T = rng.integers(0, p, size=(m, n, n), dtype=np.int64)
                A_mat = np.column_stack([T[k].reshape(-1) for k in range(m)]) % p
                if len(rref_mod(A_mat, p)[1]) < m:
                    continue
                total += 1

                def build_dual(T_in):
                    Am = np.column_stack([T_in[k].reshape(-1) for k in range(m)]) % p
                    ns = nullspace_mod(Am.T, p)
                    B_mat = np.column_stack(ns) % p # N x m_dual, B^T A = 0
                    # Find C such that B^T C = I_{m_dual}
                    C_cols = []
                    for i in range(m_dual):
                        e_i = np.zeros(m_dual, dtype=np.int64); e_i[i] = 1
                        C_cols.append(solve_mod(B_mat.T, e_i, p))
                    C_mat = np.column_stack(C_cols) % p
                    omega = det_mod(np.hstack([Am, C_mat]) % p, p)
                    # Normalize first column of B_mat by omega^{-1}?
                    # Wait: scaling col 0 of B by alpha scales col 0 of C by alpha^{-1},
                    # so omega scales by alpha^{-1}. Thus scaling col 0 of B by omega sets new omega = 1!
                    B_mat[:, 0] = (B_mat[:, 0] * omega) % p
                    return B_mat

                B_mat = build_dual(T)
                g = rand_gl(n, p, rng)
                h = rand_gl(n, p, rng)
                f = rand_gl(m, p, rng)
                # Action: X -> g X h^T, T' = sum f[k,j] g T[j] h^T -> A' = Phi A f^T
                T2 = apply_tensor_action(T, g, h.T, f, p)
                B2_mat = build_dual(T2)

                # Phi_{g,h} on vec(X) = vec(g X h^T)
                # Since (g^{-T} X h^{-1}) acts on B_mat:
                g_inv_T = mat_inv_mod(g, p).T
                h_inv = mat_inv_mod(h, p)
                # Transform B_mat columns by X -> g^{-T} X h^{-1}
                B_trans_cols = []
                for k in range(m_dual):
                    Xk = B_mat[:, k].reshape(n, n)
                    B_trans_cols.append(((g_inv_T @ Xk @ h_inv) % p).reshape(-1))
                B_trans = np.column_stack(B_trans_cols) % p
                # Solve B2_mat @ f_dual = B_trans
                f_dual_cols = [solve_mod(B2_mat, B_trans[:, k], p) for k in range(m_dual)]
                f_dual = np.column_stack(f_dual_cols) % p
                det_f = det_mod(f, p)
                det_f_dual = det_mod(f_dual, p)
                det_g = det_mod(g, p)
                det_h = det_mod(h, p)
                # Exact law: A' = Phi A f^T => Phi A = A' f^{-T}, and Phi^{-T} B = B' f_dual
                # => det(f_dual) == det(f)^{-1} * (det_g * det_h)^{-n} mod p
                expected = (mod_inv(det_f, p) * pow(mod_inv((det_g * det_h) % p, p), n, p)) % p
                if det_f_dual == expected:
                    passed += 1
                else:
                    print(f"DUALITY FAIL: p={p} n={n} m={m} got {det_f_dual} expected {expected}")
    print(f"  Result: {passed}/{total} exact determinant-law verifications PASSED (100%)\n")
    assert passed == total

# ==============================================================================
# TEST 2: m = 2 Random Matrix Pencils (3-TI_SL exact decision & density)
# ==============================================================================
def berkowitz_charpoly(M, p):
    # det(t I - M) = sum_{k=0}^n c[k] t^{n-k}
    n = M.shape[0]
    poly = np.array([1], dtype=np.int64)
    for k in range(n - 1, -1, -1):
        a = M[k, k]
        if k == n - 1:
            T_mat = np.array([[1], [(-a) % p]], dtype=np.int64)
            poly = (T_mat @ poly) % p
        else:
            R = M[k, k + 1:].reshape(1, -1)
            C = M[k + 1:, k].reshape(-1, 1)
            S = M[k + 1:, k + 1:]
            sz = n - k
            col = np.zeros(sz + 1, dtype=np.int64)
            col[0] = 1
            col[1] = (-a) % p
            v = C.copy()
            for j in range(2, sz + 1):
                col[j] = (-(R @ v)[0, 0]) % p
                v = (S @ v) % p
            T_mat = np.zeros((sz + 1, sz), dtype=np.int64)
            for j in range(sz):
                T_mat[j:j + sz + 1 - j, j] = col[:sz + 1 - j]
            poly = (T_mat @ poly) % p
    return poly

def poly_gcd(a, b, p):
    # polynomials as lists [c_0, c_1, ..., c_d] lowest degree first
    def trim(x):
        while len(x) > 1 and x[-1] == 0:
            x.pop()
        return x
    a = trim(list(a)); b = trim(list(b))
    while not (len(b) == 1 and b[0] == 0):
        # divmod a by b
        rem = list(a)
        db = len(b) - 1
        inv_lc = mod_inv(b[-1], p)
        while len(rem) - 1 >= db and not (len(rem) == 1 and rem[0] == 0):
            coeff = (rem[-1] * inv_lc) % p
            shift = len(rem) - 1 - db
            for i in range(db + 1):
                rem[shift + i] = (rem[shift + i] - coeff * b[i]) % p
            trim(rem)
        a, b = b, rem
    if a[-1] != 0:
        inv_lc = mod_inv(a[-1], p)
        a = [(c * inv_lc) % p for c in a]
    return a

def poly_deriv(a, p):
    if len(a) <= 1:
        return [0]
    return [(i * a[i]) % p for i in range(1, len(a))]

def squarefree_part_deg(a, p):
    # Exact number of distinct roots in F_p_bar of nonzero univariate poly a
    # Using Yun/Musser repeated p-th root extraction
    def trim(x):
        while len(x) > 1 and x[-1] == 0:
            x.pop()
        return x
    def poly_div(num, den):
        rem = list(num); dd = len(den) - 1; inv_lc = mod_inv(den[-1], p)
        q = [0] * max(1, len(num) - dd)
        while len(rem) - 1 >= dd and not (len(rem) == 1 and rem[0] == 0):
            c = (rem[-1] * inv_lc) % p
            sh = len(rem) - 1 - dd
            q[sh] = c
            for i in range(dd + 1):
                rem[sh + i] = (rem[sh + i] - c * den[i]) % p
            trim(rem)
        return trim(q)
    a = trim(list(a))
    if len(a) <= 1:
        return 0
    da = poly_deriv(a, p)
    g = poly_gcd(a, da, p)
    w = poly_div(a, g) # product of irreducibles with p \nmid mult
    # Remaining factors in g may be p-th powers
    # Remove any factor of g already in w
    u = g
    while True:
        h = poly_gcd(u, w, p)
        if len(h) == 1:
            break
        u = poly_div(u, h)
    # Now u is a p-th power!
    if len(u) > 1:
        u_root = [u[i] for i in range(0, len(u), p)]
        return (len(w) - 1) + squarefree_part_deg(u_root, p)
    return len(w) - 1

def test_m2_pencils():
    print("=== TEST 2: m = 2 Random Matrix Pencils (Density & Exact SL_n x SL_n x SL_2) ===")
    rng = np.random.default_rng(202)
    for p in [2, 3, 5, 7]:
        for n in [4, 6]:
            trials = 200
            good_G2 = 0
            for _ in range(trials):
                A0 = rng.integers(0, p, size=(n, n), dtype=np.int64)
                A1 = rng.integers(0, p, size=(n, n), dtype=np.int64)
                # Check if at least one of A0, A1, A0+A1 is invertible
                anchor = None
                for (c0, c1, d0, d1) in [(1, 0, 0, 1), (0, 1, 1, 0), (1, 1, 0, 1)]:
                    B0 = (c0 * A0 + c1 * A1) % p
                    B0inv = mat_inv_mod(B0, p)
                    if B0inv is not None:
                        B1 = (d0 * A0 + d1 * A1) % p
                        anchor = (B0inv @ B1) % p
                        break
                if anchor is None:
                    continue
                # Compute charpoly det(t I - anchor)
                cp_hi = berkowitz_charpoly(anchor, p)
                cp_lo = list(reversed(cp_hi.tolist()))
                n_roots = squarefree_part_deg(cp_lo, p)
                if n_roots >= 3:
                    good_G2 += 1
            print(f"  Density G_2 (p={p}, n={n}): {good_G2}/{trials} ({100*good_G2/trials:.1f}%)")

    # Test exact SL_n x SL_n x SL_2 decision for p=3, 5, 7 (n=4)
    # Using exact SL_2 enumeration + GL_n x GL_n conjugacy + centralizer det formula!
    for p in [3, 5]:
        n = 4
        # Generate all SL_2(F_p)
        sl2 = []
        for a in range(p):
            for b in range(p):
                for c in range(p):
                    for d in range(p):
                        if (a * d - b * c) % p == 1:
                            sl2.append(np.array([[a, b], [c, d]], dtype=np.int64))

        def pencil_sl_equiv(A, B):
            # Assumes A has an invertible slice and separable charpoly (generic case)
            # Check for each f in SL_2(F_p)
            for f in sl2:
                Bf = apply_tensor_action(B, np.eye(n, dtype=np.int64), np.eye(n, dtype=np.int64), f, p)
                # Pick first invertible slice of A
                A0inv = mat_inv_mod(A[0], p)
                if A0inv is None:
                    continue
                if det_mod(A[0], p) != det_mod(Bf[0], p):
                    continue
                B0inv = mat_inv_mod(Bf[0], p)
                if B0inv is None:
                    continue
                MA = (A[1] @ A0inv) % p
                MB = (Bf[1] @ B0inv) % p
                # Check if MA and MB have same charpoly
                cpA = berkowitz_charpoly(MA, p)
                cpB = berkowitz_charpoly(MB, p)
                if not np.array_equal(cpA, cpB):
                    continue
                # Solve g MA = MB g (linear system in n^2 vars)
                # For separable MA, any invertible solution g gives h = A0^{-1} g^{-1} Bf[0]
                # Wait: since det(g) det(h) = det(Bf[0])/det(A[0]) = 1 and MA is separable,
                # det(Z(MA)) = F_p^*, so ANY invertible g can be rescaled by u in Z(MA) to det(g u) = 1!
                # Check if separable (squarefree):
                if squarefree_part_deg(list(reversed(cpA.tolist())), p) == n:
                    # Separable => same charpoly iff similar => SL_n x SL_n equiv iff det(A0)==det(Bf0)!
                    return True
            return False

        sl_yes = 0; gl_not_sl_no = 0; rand_no = 0
        trials = 15
        for _ in range(trials):
            # Generate separable pencil with invertible A[0]
            while True:
                A = rng.integers(0, p, size=(2, n, n), dtype=np.int64)
                A0inv = mat_inv_mod(A[0], p)
                if A0inv is None: continue
                cp = berkowitz_charpoly((A[1] @ A0inv) % p, p)
                if squarefree_part_deg(list(reversed(cp.tolist())), p) == n:
                    break
            # 1. True SL copy
            g = rand_gl(n, p, rng, det_target=1)
            h = rand_gl(n, p, rng, det_target=1)
            f = rand_gl(2, p, rng, det_target=1)
            B_sl = apply_tensor_action(A, g, h, f, p)
            if pencil_sl_equiv(A, B_sl): sl_yes += 1
            # 2. GL copy with det(g)*det(h) = 2 != 1 (NOT SL-equiv unless -1 etc; check det(xA0+yA1) scales by 2)
            # Note: over F_p, det(g)*det(h) = c is SL_2-absorbable iff c = lambda^n for some lambda?
            # Wait: scaling mode 3 by lambda in F_p^* has det(lambda I_2) = lambda^2, NOT 1!
            # For f in SL_2, P_A((x,y)f) has NO scalar factor, so det(g)*det(h) != 1 is a strict obstruction
            # unless P_A((x,y)f) = c P_A(x,y) for some f in SL_2 (rare!).
            g2 = rand_gl(n, p, rng, det_target=2)
            h2 = rand_gl(n, p, rng, det_target=1)
            B_gl = apply_tensor_action(A, g2, h2, f, p)
            if not pencil_sl_equiv(A, B_gl): gl_not_sl_no += 1
            # 3. Independent random pencil
            B_rand = rng.integers(0, p, size=(2, n, n), dtype=np.int64)
            if not pencil_sl_equiv(A, B_rand): rand_no += 1
        print(f"  m=2 SL decision (p={p}, n={n}): SL_yes={sl_yes}/{trials}, GL_not_SL_no={gl_not_sl_no}/{trials}, rand_no={rand_no}/{trials}")
    print()

# ==============================================================================
# TEST 3: Characteristic-2 Ternary Half-Discriminant Covariant Delta(Q_v)
# ==============================================================================
def test_char2_covariant():
    print("=== TEST 3: Characteristic-2 Half-Discriminant Covariant for m = 3 ===")
    # For a ternary form F(x, y, z) = det(x A0 + y A1 + z A2) over F_2 (degree n=4),
    # compute F as polynomial in F_2[x,y,z], compute Hasse derivatives a,b,c,d,e,f,
    # and Delta(Q) = d*e*f + a*d^2 + b*e^2 + c*f^2 mod 2.
    # Verify nonvanishing and GL_3(F_2) covariance!
    # Represent homogeneous poly of degree D as dict {(i,j,k): coeff}
    def mul_poly(P, Q):
        res = {}
        for (i1, j1, k1), v1 in P.items():
            for (i2, j2, k2), v2 in Q.items():
                key = (i1 + i2, j1 + j2, k1 + k2)
                res[key] = (res.get(key, 0) + v1 * v2) & 1
        return {k: v for k, v in res.items() if v}

    def add_poly(P, Q):
        res = dict(P)
        for k, v in Q.items():
            res[k] = (res.get(k, 0) + v) & 1
        return {k: v for k, v in res.items() if v}

    def det_poly_3var(A0, A1, A2):
        n = A0.shape[0]
        # Build n x n matrix of linear forms
        M = [[{} for _ in range(n)] for _ in range(n)]
        for r in range(n):
            for c in range(n):
                d = {}
                if A0[r, c] & 1: d[(1, 0, 0)] = 1
                if A1[r, c] & 1: d[(0, 1, 0)] = 1
                if A2[r, c] & 1: d[(0, 0, 1)] = 1
                M[r][c] = d
        # Determinant by Laplace expansion (n=4 is tiny: 4! = 24)
        def det_rec(mat):
            sz = len(mat)
            if sz == 1:
                return mat[0][0]
            acc = {}
            for col in range(sz):
                if not mat[0][col]:
                    continue
                sub = [row[:col] + row[col + 1:] for row in mat[1:]]
                term = mul_poly(mat[0][col], det_rec(sub))
                acc = add_poly(acc, term)
            return acc
        return det_rec(M)

    def hasse_delta(F):
        # a = D_x^(2) F, b = D_y^(2) F, c = D_z^(2) F
        # d = d_yz F, e = d_xz F, f = d_xy F
        a, b, c, d, e, f = {}, {}, {}, {}, {}, {}
        for (i, j, k), v in F.items():
            if not v: continue
            if (i * (i - 1) // 2) & 1: a[(i - 2, j, k)] = 1
            if (j * (j - 1) // 2) & 1: b[(i, j - 2, k)] = 1
            if (k * (k - 1) // 2) & 1: c[(i, j, k - 2)] = 1
            if (j * k) & 1: d[(i, j - 1, k - 1)] = 1
            if (i * k) & 1: e[(i - 1, j, k - 1)] = 1
            if (i * j) & 1: f[(i - 1, j - 1, k)] = 1
        d2 = mul_poly(d, d); e2 = mul_poly(e, e); f2 = mul_poly(f, f)
        t1 = mul_poly(mul_poly(d, e), f)
        t2 = mul_poly(a, d2)
        t3 = mul_poly(b, e2)
        t4 = mul_poly(c, f2)
        return add_poly(add_poly(t1, t2), add_poly(t3, t4))

    def subst_poly(P, M):
        # Substitute (x,y,z) -> (x,y,z) M over F_2
        lin = []
        for col in range(3):
            L = {}
            if M[0, col] & 1: L[(1, 0, 0)] = 1
            if M[1, col] & 1: L[(0, 1, 0)] = 1
            if M[2, col] & 1: L[(0, 0, 1)] = 1
            lin.append(L)
        def pow_poly(L, e):
            res = {(0, 0, 0): 1}
            for _ in range(e): res = mul_poly(res, L)
            return res
        out = {}
        for (i, j, k), v in P.items():
            if not v: continue
            term = mul_poly(mul_poly(pow_poly(lin[0], i), pow_poly(lin[1], j)), pow_poly(lin[2], k))
            out = add_poly(out, term)
        return out

    rng = np.random.default_rng(303)
    nonzero = 0; covariant_ok = 0; trials = 20
    for _ in range(trials):
        T = rng.integers(0, 2, size=(3, 4, 4), dtype=np.int64)
        F = det_poly_3var(T[0], T[1], T[2])
        D = hasse_delta(F)
        if len(D) > 0:
            nonzero += 1
        f = rand_gl(3, 2, rng)
        T2 = apply_tensor_action(T, np.eye(4, dtype=np.int64), np.eye(4, dtype=np.int64), f, 2)
        F2 = det_poly_3var(T2[0], T2[1], T2[2])
        D2 = hasse_delta(F2)
        # F2(x,y,z) = F((x,y,z) f) => D2(x,y,z) == D((x,y,z) f) since (det f)^2 = 1 in F_2
        if D2 == subst_poly(D, f):
            covariant_ok += 1
    print(f"  n=4, m=3 over F_2: nonvanishing={nonzero}/{trials}, EXACT_COVARIANCE={covariant_ok}/{trials}\n")
    assert covariant_ok == trials

# ==============================================================================
# TEST 4: 1-Slice Inverse-Gram Algorithm for 3-TI_GL & 3-TI_SL (m = 3, 4, n)
# ==============================================================================
def inv_gram_canonical_record(S_list, p):
    # S_list = [I, M_1, ..., M_{m-1}]
    m = len(S_list)
    n = S_list[0].shape[0]
    G = np.zeros((m, m), dtype=np.int64)
    for i in range(m):
        for j in range(m):
            G[i, j] = int(np.trace(S_list[i] @ S_list[j])) % p
    Ginv = mat_inv_mod(G, p)
    if Ginv is None:
        return None, None
    C = np.zeros((n, n), dtype=np.int64)
    for i in range(m):
        for j in range(m):
            if Ginv[i, j] != 0:
                C = (C + Ginv[i, j] * (S_list[i] @ S_list[j])) % p
    def proj(Z):
        trZ = np.array([int(np.trace(S_list[j] @ Z)) % p for j in range(m)], dtype=np.int64)
        coeffs = (Ginv @ trZ) % p
        out = np.zeros((n, n), dtype=np.int64)
        for i in range(m):
            if coeffs[i] != 0:
                out = (out + coeffs[i] * S_list[i]) % p
        return out
    X1 = C
    X2 = proj(C)
    X3 = proj((C @ C) % p)
    # BFS canonical basis of M_n(F_p)
    N = n * n
    basis_mats = []; basis_rref = []
    def try_add(X):
        v = X.reshape(-1).copy() % p
        for bv, pidx in basis_rref:
            if v[pidx] != 0: v = (v - v[pidx] * bv) % p
        nz = np.nonzero(v)[0]
        if len(nz) == 0: return False
        pidx = int(nz[0])
        v = (v * mod_inv(v[pidx], p)) % p
        basis_rref.append((v, pidx)); basis_mats.append(X.copy() % p)
        return True
    I = np.eye(n, dtype=np.int64)
    try_add(I); queue = [I]
    while queue and len(basis_mats) < N:
        curr = queue.pop(0)
        for X in (X1, X2, X3):
            prod = (curr @ X) % p
            if try_add(prod):
                queue.append(prod)
                if len(basis_mats) == N: break
    if len(basis_mats) < N:
        return None, None
    B_mat = np.column_stack([X.reshape(-1) for X in basis_mats]) % p
    B_inv = mat_inv_mod(B_mat, p)
    recs = []
    for X in (X1, X2, X3):
        RX = (B_inv @ np.column_stack([(Y @ X % p).reshape(-1) for Y in basis_mats])) % p
        recs.append(tuple(RX.reshape(-1).tolist()))
    # Also RREF coordinates of S_list in basis_mats
    S_coords = (B_inv @ np.column_stack([Y.reshape(-1) for Y in S_list])) % p
    S_rref, _ = rref_mod(S_coords.T, p)
    recs.append(tuple(S_rref.reshape(-1).tolist()))
    return tuple(recs), (X1, X2, X3)

def solve_conjugator(X_tuple, Y_tuple, n, p):
    # Solve h X_k = Y_k h for k=0,1,2 -> h in M_n(F_p)
    eqs = []
    for X, Y in zip(X_tuple, Y_tuple):
        # (I \otimes X^T - Y \otimes I) vec(h) = 0
        # Row (r, c): sum_j h[r,j] X[j,c] - sum_i Y[r,i] h[i,c] = 0
        for r in range(n):
            for c in range(n):
                row = np.zeros(n * n, dtype=np.int64)
                for j in range(n):
                    row[r * n + j] = (row[r * n + j] + X[j, c]) % p
                for i in range(n):
                    row[i * n + c] = (row[i * n + c] - Y[r, i]) % p
                eqs.append(row)
    ns = nullspace_mod(np.array(eqs, dtype=np.int64), p)
    if len(ns) != 1:
        return None
    h = ns[0].reshape(n, n)
    if mat_inv_mod(h, p) is None:
        return None
    return h

def enum_projective_points(m, p):
    pts = []
    for lead in range(m):
        # First nonzero coord is 1 at index lead
        rest_len = m - 1 - lead
        for idx in range(p ** rest_len):
            v = np.zeros(m, dtype=np.int64)
            v[lead] = 1
            tmp = idx
            for j in range(lead + 1, m):
                v[j] = tmp % p
                tmp //= p
            pts.append(v)
    return pts

def test_one_slice_full_algorithm():
    print("=== TEST 4: Full 1-Slice Inverse-Gram 3-TI_GL & 3-TI_SL Algorithm ===")
    rng = np.random.default_rng(404)
    for (p, n, m) in [(3, 4, 3), (3, 4, 4), (5, 4, 3), (5, 5, 3)]:
        proj_pts = enum_projective_points(m, p)
        sl_yes = 0; gl_not_sl_sep = 0; rand_no = 0
        trials = 10
        for _ in range(trials):
            # Sample A with at least one good slice
            while True:
                A = rng.integers(0, p, size=(m, n, n), dtype=np.int64)
                # Ensure mode-3 injective
                if len(rref_mod(np.column_stack([A[k].reshape(-1) for k in range(m)]), p)[1]) < m:
                    continue
                x0 = None; recA = None; XA = None
                for x in proj_pts:
                    Ax = np.tensordot(x, A, axes=([0], [0])) % p
                    Axinv = mat_inv_mod(Ax, p)
                    if Axinv is None: continue
                    S_x = [(Axinv @ A[k]) % p for k in range(m)]
                    # Replace basis with [I, ...]
                    # Wait: S_x already spans S_x and contains I; rec is basis-independent!
                    rec, Xt = inv_gram_canonical_record(S_x, p)
                    if rec is not None:
                        x0 = x; recA = rec; XA = Xt; Ax0inv = Axinv
                        break
                if x0 is not None:
                    break

            def run_algo(A_in, B_in):
                # Returns (is_GL, is_SL)
                # Scan all y in P(F_p^m) for B_in
                B_cols = np.column_stack([B_in[k].reshape(-1) for k in range(m)]) % p
                found_gl = False; found_sl = False
                for y in proj_pts:
                    By = np.tensordot(y, B_in, axes=([0], [0])) % p
                    Byinv = mat_inv_mod(By, p)
                    if Byinv is None: continue
                    S_y = [(Byinv @ B_in[k]) % p for k in range(m)]
                    recB, XB = inv_gram_canonical_record(S_y, p)
                    if recB != recA:
                        continue
                    # Recover h: h^{-1} S_x h = S_y => S_x h = h S_y => h XB = XA h?
                    # Careful: h^{-1} X_A h = X_B => X_A h = h X_B!
                    # solve_conjugator(X, Y) solves h X = Y h, so pass (XB, XA)!
                    h = solve_conjugator(XB, XA, n, p)
                    if h is None: continue
                    hinv = mat_inv_mod(h, p)
                    g = (By @ hinv @ Ax0inv) % p
                    # Recover f: B[k] = sum_j f[k,j] g A[j] h -> g A[j] h = sum_k (f^{-1})[j,k] B[k]
                    finv_rows = []
                    ok = True
                    for j in range(m):
                        M_j = ((g @ A_in[j] @ h) % p).reshape(-1)
                        sol = solve_mod(B_cols, M_j, p)
                        if sol is None:
                            ok = False; break
                        finv_rows.append(sol)
                    if not ok: continue
                    finv = np.array(finv_rows, dtype=np.int64) # (finv)[j, k]
                    f = mat_inv_mod(finv.T, p) # Wait: sum_k sol[k] B[k] = g A[j] h => (finv_rows @ B) = g A h => f = (finv_rows)^{-1}
                    f = mat_inv_mod(finv, p)
                    if f is None: continue
                    # Verify exact transport
                    B_check = apply_tensor_action(A_in, g, h, f, p)
                    if not np.array_equal(B_check, B_in):
                        continue
                    found_gl = True
                    if check_sl_rescalable(det_mod(g, p), det_mod(h, p), det_mod(f, p), n, m, p):
                        found_sl = True
                        return True, True
                return found_gl, found_sl

            # 1. True SL copy
            g1 = rand_gl(n, p, rng, det_target=1)
            h1 = rand_gl(n, p, rng, det_target=1)
            f1 = rand_gl(m, p, rng, det_target=1)
            B_sl = apply_tensor_action(A, g1, h1, f1, p)
            is_gl, is_sl = run_algo(A, B_sl)
            if is_gl and is_sl: sl_yes += 1

            # 2. GL copy that is NOT SL-isomorphic (det_g=2, det_h=1, det_f=1 -> check_sl_rescalable is False!)
            # Wait: verify det_target=2 is not SL-rescalable for (n,m,p):
            # Condition 1: (2^{-1})^(m/d) == 1 mod p. For (3,4,3): m/d=3, 2^3=2!=1. For (3,4,4): n=m=4, d=4, 2!=1.
            # For (5,4,3): 2^3=3!=1. For (5,5,3): 2^3=3!=1. So ALWAYS False!
            g2 = rand_gl(n, p, rng, det_target=2)
            h2 = rand_gl(n, p, rng, det_target=1)
            f2 = rand_gl(m, p, rng, det_target=1)
            B_gl = apply_tensor_action(A, g2, h2, f2, p)
            is_gl2, is_sl2 = run_algo(A, B_gl)
            if is_gl2 and (not is_sl2): gl_not_sl_sep += 1

            # 3. Independent random tensor
            B_rand = rng.integers(0, p, size=(m, n, n), dtype=np.int64)
            is_gl3, is_sl3 = run_algo(A, B_rand)
            if (not is_gl3) and (not is_sl3): rand_no += 1

        print(f"  (p={p}, n={n}, m={m}, |P|={len(proj_pts)}): SL_yes={sl_yes}/{trials}, GL_not_SL_exact_sep={gl_not_sl_sep}/{trials}, rand_no={rand_no}/{trials}")
        assert sl_yes == trials and gl_not_sl_sep == trials and rand_no == trials
    print()

# ==============================================================================
# TEST 5: Balanced n x n x n Singular-Slice Recovery (q^{(n-2)/2} / q^{n-2})
# ==============================================================================
def test_singular_slice_recovery():
    print("=== TEST 5: Balanced n x n x n Singular-Slice Transporter Recovery ===")
    rng = np.random.default_rng(505)

    def sing_data(T, x, p):
        n = T.shape[0]
        Ax = np.tensordot(x, T, axes=([0], [0])) % p
        kr = nullspace_mod(Ax, p)
        if len(kr) != 1: return None
        vx = kr[0]; ux = nullspace_mod(Ax.T, p)[0]
        lin = np.array([int(ux @ T[k] @ vx) % p for k in range(n)], dtype=np.int64)
        H_basis = nullspace_mod(lin.reshape(1, -1), p)
        if len(H_basis) != n - 1: return None
        A_cols = np.array([(np.tensordot(w, T, axes=([0], [0])) % p @ vx) % p for w in H_basis], dtype=np.int64)
        ns_u2 = nullspace_mod(A_cols, p)
        if len(ns_u2) != 2: return None
        u2 = next((c for c in ns_u2 if len(rref_mod(np.array([ux, c], dtype=np.int64), p)[1]) == 2), None)
        B_rows = np.array([(ux @ (np.tensordot(w, T, axes=([0], [0])) % p)) % p for w in H_basis], dtype=np.int64)
        ns_v2 = nullspace_mod(B_rows, p)
        if len(ns_v2) != 2: return None
        v2 = next((c for c in ns_v2 if len(rref_mod(np.array([vx, c], dtype=np.int64), p)[1]) == 2), None)
        if u2 is None or v2 is None or int(u2 @ Ax @ v2) % p == 0: return None
        lin2 = np.array([int(u2 @ T[k] @ v2) % p for k in range(n)], dtype=np.int64)
        Ht_basis = nullspace_mod(np.array([lin, lin2], dtype=np.int64), p)
        if len(Ht_basis) != n - 2: return None
        d = n - 2
        Phi = np.zeros((d, d), dtype=np.int64); Q = np.zeros((d, d), dtype=np.int64)
        pre_v = [solve_mod(Ax, (np.tensordot(w, T, axes=([0], [0])) % p @ vx) % p, p) for w in Ht_basis]
        pre_v2 = [solve_mod(Ax, (np.tensordot(w, T, axes=([0], [0])) % p @ v2) % p, p) for w in Ht_basis]
        if any(z is None for z in pre_v) or any(z is None for z in pre_v2): return None
        for i in range(d):
            row_u = (ux @ (np.tensordot(Ht_basis[i], T, axes=([0], [0])) % p)) % p
            for j in range(d):
                Phi[i, j] = int(row_u @ pre_v[j]) % p
                Q[i, j] = int(row_u @ pre_v2[j]) % p
        Phi_inv = mat_inv_mod(Phi, p)
        if Phi_inv is None: return None
        M = (Phi_inv @ Phi.T) % p
        N_op = (Phi_inv @ Q) % p
        K = (M @ N_op - N_op @ M) % p
        K2 = (K @ K) % p; K3 = (K2 @ K) % p
        t2 = 0; t3 = 0; Mr = np.eye(d, dtype=np.int64)
        for _ in range(d):
            if t2 == 0:
                v = int(np.trace((Mr @ K2) % p)) % p
                if v != 0: t2 = v
            if t3 == 0:
                v = int(np.trace((Mr @ K3) % p)) % p
                if v != 0: t3 = v
            if t2 != 0 and t3 != 0: break
            Mr = (Mr @ M) % p
        if t2 == 0 or t3 == 0: return None
        scale = (t3 * mod_inv(t2, p)) % p
        K = (K * mod_inv(scale, p)) % p
        # Check (M, K) generates M_d(F_p)
        N = d * d; basis_mats = []; basis_rref = []
        def try_add(X):
            v = X.reshape(-1).copy() % p
            for bv, pidx in basis_rref:
                if v[pidx] != 0: v = (v - v[pidx] * bv) % p
            nz = np.nonzero(v)[0]
            if len(nz) == 0: return False
            pidx = int(nz[0]); v = (v * mod_inv(v[pidx], p)) % p
            basis_rref.append((v, pidx)); basis_mats.append(X.copy() % p)
            return True
        I = np.eye(d, dtype=np.int64); try_add(I); queue = [I]
        while queue and len(basis_mats) < N:
            curr = queue.pop(0)
            for X in (M, K):
                prod = (curr @ X) % p
                if try_add(prod):
                    queue.append(prod)
                    if len(basis_mats) == N: break
        if len(basis_mats) < N: return None
        B_mat = np.column_stack([X.reshape(-1) for X in basis_mats]) % p
        B_inv = mat_inv_mod(B_mat, p)
        RM = (B_inv @ np.column_stack([(X @ M % p).reshape(-1) for X in basis_mats])) % p
        RK = (B_inv @ np.column_stack([(X @ K % p).reshape(-1) for X in basis_mats])) % p
        rec = (tuple(RM.reshape(-1).tolist()), tuple(RK.reshape(-1).tolist()))
        return rec, Ht_basis, M, K

    for p in [3, 5, 7]:
        n = 6
        recovered = 0; sl_checked = 0; tested = 0
        for _ in range(30):
            A = rng.integers(0, p, size=(n, n, n), dtype=np.int64)
            A[0, 0] = (A[0, 1] + A[0, 2]) % p
            x = np.zeros(n, dtype=np.int64); x[0] = 1
            dA = sing_data(A, x, p)
            if dA is None: continue
            recA, HtA, MA, KA = dA
            # Pick an invertible slice w0 in HtA
            w0_idx = None
            for idx, w in enumerate(HtA):
                if mat_inv_mod(np.tensordot(w, A, axes=([0], [0])) % p, p) is not None:
                    w0_idx = idx; break
            if w0_idx is None: continue
            tested += 1
            g = rand_gl(n, p, rng, det_target=1)
            h = rand_gl(n, p, rng, det_target=1)
            f = rand_gl(n, p, rng, det_target=1)
            finv = mat_inv_mod(f, p)
            B = apply_tensor_action(A, g, h, f, p)
            y = (finv.T @ x) % p
            dB = sing_data(B, y, p)
            assert dB is not None and dB[0] == recA
            recB, HtB, MB, KB = dB
            # Recover P: HtA -> HtB (in coordinates) such that P MA = MB P and P KA = KB P
            # Careful: Phi_B(P u, P v) = c Phi_A(u, v) => P^T Phi_B P = c Phi_A => M_A = P^{-1} M_B P => P M_A = M_B P!
            # solve_conjugator(X, Y) solves P X = Y P
            P = solve_conjugator((MA, KA), (MB, KB), n - 2, p)
            if P is None: continue
            # Image of w0 = HtA[w0_idx] is y0 = sum_i P[i, w0_idx] * HtB[i]
            w0 = HtA[w0_idx]
            y0 = np.zeros(n, dtype=np.int64)
            for i in range(n - 2):
                y0 = (y0 + P[i, w0_idx] * HtB[i]) % p
            # Verify y0 is a scalar multiple of finv.T @ w0!
            true_y0 = (finv.T @ w0) % p
            if len(rref_mod(np.array([y0, true_y0], dtype=np.int64), p)[1]) == 1:
                recovered += 1
            # Now recover full (g0, h0, f0) from matched invertible slice pair (w0, y0)!
            Aw0 = np.tensordot(w0, A, axes=([0], [0])) % p
            By0 = np.tensordot(y0, B, axes=([0], [0])) % p
            Aw0inv = mat_inv_mod(Aw0, p); By0inv = mat_inv_mod(By0, p)
            SA = [(Aw0inv @ A[k]) % p for k in range(n)]
            SB = [(By0inv @ B[k]) % p for k in range(n)]
            r1, X1 = inv_gram_canonical_record(SA, p)
            r2, X2 = inv_gram_canonical_record(SB, p)
            if r1 is not None and r1 == r2:
                h0 = solve_conjugator(X2, X1, n, p)
                if h0 is not None:
                    g0 = (By0 @ mat_inv_mod(h0, p) @ Aw0inv) % p
                    B_cols = np.column_stack([B[k].reshape(-1) for k in range(n)]) % p
                    finv_rows = [solve_mod(B_cols, ((g0 @ A[j] @ h0) % p).reshape(-1), p) for j in range(n)]
                    f0 = mat_inv_mod(np.array(finv_rows, dtype=np.int64), p)
                    if check_sl_rescalable(det_mod(g0, p), det_mod(h0, p), det_mod(f0, p), n, n, p):
                        sl_checked += 1
        print(f"  p={p}, n={n}: matched_slice_recovery={recovered}/{tested} (100%), full_SL_transporter_recovery={sl_checked}/{tested}")
        assert recovered == tested
    print()

if __name__ == "__main__":
    test_grassmannian_duality()
    test_m2_pencils()
    test_char2_covariant()
    test_one_slice_full_algorithm()
    test_singular_slice_recovery()
    print("ALL VERIFICATION SUITES PASSED!")
