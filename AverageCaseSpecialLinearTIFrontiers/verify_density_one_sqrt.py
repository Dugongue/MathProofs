"""
Verification suite:
- Nondegenerate trace-Gram density (odd & even characteristic, odd & even n)
- Casimir / intrinsic-contraction pointed canonical records (E_L and <D1, D2> and pi_D)
- Conjugacy invariance, exact witness reconstruction, and SL_n^3 determinant correction
- End-to-end oracle-free birthday matching on YES, GL-twin NO, and random NO instances
- Exact per-tensor slice density concentration (exhaustive over P^{n-1}(F_q) for n=4, q=3)
"""

import math
import random
from collections import Counter


# ---------------------------------------------------------------------------
# Basic F_q linear algebra (prime fields q)
# ---------------------------------------------------------------------------

def mat_zero(n):
    return [[0] * n for _ in range(n)]

def mat_eye(n):
    return [[1 if i == j else 0 for j in range(n)] for i in range(n)]

def mat_add(A, B, q):
    n = len(A)
    return [[(A[i][j] + B[i][j]) % q for j in range(n)] for i in range(n)]

def mat_sub(A, B, q):
    n = len(A)
    return [[(A[i][j] - B[i][j]) % q for j in range(n)] for i in range(n)]

def mat_scale(c, A, q):
    n = len(A)
    c %= q
    return [[(c * A[i][j]) % q for j in range(n)] for i in range(n)]

def mat_mul(A, B, q):
    n = len(A)
    m = len(B[0])
    k = len(B)
    res = [[0] * m for _ in range(n)]
    for i in range(n):
        Ai = A[i]
        ri = res[i]
        for t in range(k):
            a = Ai[t]
            if a:
                Bt = B[t]
                for j in range(m):
                    ri[j] = (ri[j] + a * Bt[j]) % q
    return res

def mat_tr(A, q):
    return sum(A[i][i] for i in range(len(A))) % q

def mat_det(A, q):
    n = len(A)
    M = [row[:] for row in A]
    det = 1
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] % q != 0:
                piv = r
                break
        if piv is None:
            return 0
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
            det = (-det) % q
        val = M[col][col] % q
        det = (det * val) % q
        inv = pow(val, q - 2, q)
        for r in range(col + 1, n):
            if M[r][col] != 0:
                f = (M[r][col] * inv) % q
                for c in range(col, n):
                    M[r][c] = (M[r][c] - f * M[col][c]) % q
    return det % q

def mat_inv(A, q):
    n = len(A)
    M = [row[:] + [1 if i == j else 0 for j in range(n)] for i, row in enumerate(A)]
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] % q != 0:
                piv = r
                break
        if piv is None:
            return None
        M[col], M[piv] = M[piv], M[col]
        inv = pow(M[col][col], q - 2, q)
        M[col] = [(x * inv) % q for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] != 0:
                f = M[r][col]
                M[r] = [(M[r][c] - f * M[col][c]) % q for c in range(2 * n)]
    return [row[n:] for row in M]

def flat(A):
    return [x for row in A for x in row]

def unflat(v, n):
    return [v[i * n:(i + 1) * n] for i in range(n)]

def rref_rows(rows, q):
    """Return RREF of a list of row vectors over F_q (as tuple of tuples, nonzero rows only)."""
    if not rows:
        return ()
    m = len(rows[0])
    M = [r[:] for r in rows]
    r = 0
    for c in range(m):
        piv = None
        for i in range(r, len(M)):
            if M[i][c] % q != 0:
                piv = i
                break
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        inv = pow(M[r][c], q - 2, q)
        M[r] = [(x * inv) % q for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [(M[i][j] - f * M[r][j]) % q for j in range(m)]
        r += 1
        if r == len(M):
            break
    return tuple(tuple(row) for row in M[:r])

def solve_linear_coords(basis_vecs, target_vec, q):
    """Solve sum c_i basis_vecs[i] = target_vec; basis_vecs is square invertible list of rows."""
    m = len(basis_vecs)
    # Build m x (m+1) matrix with basis_vecs as columns
    M = [[basis_vecs[j][i] for j in range(m)] + [target_vec[i]] for i in range(m)]
    for col in range(m):
        piv = None
        for r in range(col, m):
            if M[r][col] % q != 0:
                piv = r
                break
        if piv is None:
            return None
        M[col], M[piv] = M[piv], M[col]
        inv = pow(M[col][col], q - 2, q)
        M[col] = [(x * inv) % q for x in M[col]]
        for r in range(m):
            if r != col and M[r][col] != 0:
                f = M[r][col]
                M[r] = [(M[r][c] - f * M[col][c]) % q for c in range(m + 1)]
    return [M[i][m] for i in range(m)]

def random_gl(n, q, rng):
    while True:
        A = [[rng.randrange(q) for _ in range(n)] for _ in range(n)]
        if mat_det(A, q) != 0:
            return A

def random_sl(n, q, rng):
    A = random_gl(n, q, rng)
    d = mat_det(A, q)
    inv_d = pow(d, q - 2, q)
    A[0] = [(x * inv_d) % q for x in A[0]]
    return A

def random_tensor(n, q, rng):
    """Tensor as list of n slices A_0, ..., A_{n-1} in Mat_n(F_q)."""
    return [[[rng.randrange(q) for _ in range(n)] for _ in range(n)] for _ in range(n)]

def eval_pencil(T, w, q):
    n = len(T)
    res = mat_zero(n)
    for k, wk in enumerate(w):
        if wk % q != 0:
            Tk = T[k]
            for i in range(n):
                for j in range(n):
                    res[i][j] = (res[i][j] + wk * Tk[i][j]) % q
    return res

def apply_transporter(T, P, Q, h, q):
    """
    Convention: P A(w) = B(h w) Q  <=>  B(u) = P A(h^{-1} u) Q^{-1}.
    """
    n = len(T)
    h_inv = mat_inv(h, q)
    Q_inv = mat_inv(Q, q)
    B = []
    for col in range(n):
        # u = e_col, so h^{-1} u is column `col` of h_inv
        v = [h_inv[r][col] for r in range(n)]
        Av = eval_pencil(T, v, q)
        B.append(mat_mul(mat_mul(P, Av, q), Q_inv, q))
    return B

def verify_transporter(A, B, P, Q, h, q):
    """Check P A(e_k) == B(h e_k) Q for all k = 0..n-1."""
    n = len(A)
    for k in range(n):
        lhs = mat_mul(P, A[k], q)
        he_k = [h[r][k] for r in range(n)]
        rhs = mat_mul(eval_pencil(B, he_k, q), Q, q)
        if lhs != rhs:
            return False
    return True

# ---------------------------------------------------------------------------
# Polynomial utilities over F_q for charpoly / squarefree test
# ---------------------------------------------------------------------------

def poly_trim(p):
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p

def poly_gcd(a, b, q):
    a = poly_trim(a[:])
    b = poly_trim(b[:])
    while not (len(b) == 1 and b[0] == 0):
        # remainder of a / b
        while len(a) >= len(b) and not (len(a) == 1 and a[0] == 0):
            f = (a[-1] * pow(b[-1], q - 2, q)) % q
            shift = len(a) - len(b)
            for i in range(len(b)):
                a[shift + i] = (a[shift + i] - f * b[i]) % q
            poly_trim(a)
        a, b = b, a
    if a[-1] != 0:
        inv = pow(a[-1], q - 2, q)
        a = [(x * inv) % q for x in a]
    return a

def charpoly(A, q):
    """Compute det(t I - A) over F_q via Frobenius / Faddeev-LeVerrier or interpolation?
    Use Hessenberg / Berkowitz-free exact determinant via polynomial matrix elimination!
    Wait: for small n <= 6, exact Berkowitz or interpolation over F_q doesn't work if q <= n.
    Let's use polynomial-entry Gaussian-free Berkowitz / direct cofactor or Krylov!
    Actually, direct Leibniz for n <= 5 or Danilevsky / Hessenberg over F_q is tiny and exact!
    """
    n = len(A)
    # Build tI - A as matrix of polynomials (lists of coeffs, low to high)
    # Use Samuelson-Berkowitz algorithm (division-free, works in ALL characteristics!)
    def poly_mul(p, r):
        res = [0] * (len(p) + len(r) - 1)
        for i, pi in enumerate(p):
            if pi:
                for j, rj in enumerate(r):
                    res[i + j] = (res[i + j] + pi * rj) % q
        return poly_trim(res)

    def poly_add(p, r):
        m = max(len(p), len(r))
        res = [((p[i] if i < len(p) else 0) + (r[i] if i < len(r) else 0)) % q for i in range(m)]
        return poly_trim(res)

    # Berkowitz recursion
    # p(t) = det(tI - A)
    # Start from bottom-right 1x1
    # Vector of coefficients of det(tI - A) from degree n down to 0
    # Easier: Berkowitz Toeplitz matrices C_k
    v = [1]  # coeff vector high-to-low
    for k in range(n - 1, -1, -1):
        # Submatrix starting at index k
        m = n - k  # size of current submatrix
        a = A[k][k]
        # R = row k, cols k+1..n-1 (1 x (m-1))
        # S = col k, rows k+1..n-1 ((m-1) x 1)
        # M = submatrix rows/cols k+1..n-1 ((m-1) x (m-1))
        R = [A[k][j] for j in range(k + 1, n)]
        S = [A[i][k] for i in range(k + 1, n)]
        # Compute c_0 = 1, c_1 = -a, c_j = - R M^{j-2} S for j = 2..m
        c = [1, (-a) % q]
        if m >= 2:
            cur = S[:]  # M^0 S
            for j in range(2, m + 1):
                val = sum(R[idx] * cur[idx] for idx in range(m - 1)) % q
                c.append((-val) % q)
                if j < m:
                    nxt = [0] * (m - 1)
                    for r_idx in range(m - 1):
                        s_val = 0
                        for c_idx in range(m - 1):
                            s_val = (s_val + A[k + 1 + r_idx][k + 1 + c_idx] * cur[c_idx]) % q
                        nxt[r_idx] = s_val
                    cur = nxt
        # Multiply (m+1) x m lower-triangular Toeplitz matrix of c by v (length m)
        new_v = [0] * (m + 1)
        for i in range(m + 1):
            s_val = 0
            for j in range(min(i + 1, len(v))):
                s_val = (s_val + c[i - j] * v[j]) % q
            new_v[i] = s_val
        v = new_v
    # v is high-to-low; return low-to-high
    return list(reversed(v))

def is_squarefree(p, q):
    dp = [(i * p[i]) % q for i in range(1, len(p))]
    if not dp:
        return False
    poly_trim(dp)
    if len(dp) == 1 and dp[0] == 0:
        return False
    g = poly_gcd(p, dp, q)
    return len(g) == 1 and g[0] == 1


# ---------------------------------------------------------------------------
# Pointed Slice Normalization and Casimir / E_L Canonical Record
# ---------------------------------------------------------------------------

def normalize_slice(T, x, q):
    """Return (Ax_inv, L_basis) where L_basis is list of n matrices spanning S_x = A(x)^{-1} A(W),
    or None if A(x) is singular or pencil is not injective."""
    n = len(T)
    Ax = eval_pencil(T, x, q)
    Ax_inv = mat_inv(Ax, q)
    if Ax_inv is None:
        return None
    L = [mat_mul(Ax_inv, T[k], q) for k in range(n)]
    if len(rref_rows([flat(U) for U in L], q)) < n:
        return None
    return Ax_inv, L

def trace_gram_and_inv(L, q):
    n = len(L)
    G = [[mat_tr(mat_mul(L[i], L[j], q), q) for j in range(n)] for i in range(n)]
    Ginv = mat_inv(G, q)
    return G, Ginv

def make_C_L(L, Ginv, q):
    n = len(L)
    def C_L(X):
        res = mat_zero(n)
        for i in range(n):
            LiX = mat_mul(L[i], X, q)
            for j in range(n):
                c = Ginv[i][j]
                if c:
                    P = mat_mul(LiX, L[j], q)
                    for r in range(n):
                        for col in range(n):
                            res[r][col] = (res[r][col] + c * P[r][col]) % q
        return res
    return C_L

def make_P_L(L, Ginv, q):
    n = len(L)
    def P_L(X):
        trs = [mat_tr(mat_mul(L[i], X, q), q) for i in range(n)]
        res = mat_zero(n)
        for j in range(n):
            coeff = sum(Ginv[i][j] * trs[i] for i in range(n)) % q
            if coeff:
                Lj = L[j]
                for r in range(n):
                    for col in range(n):
                        res[r][col] = (res[r][col] + coeff * Lj[r][col]) % q
        return res
    return P_L

def canonical_EL_record(L, q, use_full_EL=True):
    """
    Build the deterministic conjugacy-invariant canonical pointed record for L = S_x.
    Returns (record_tuple, basis_mats) if acceptable, or None if not acceptable.
    If use_full_EL=False, only uses the two-generator Casimir algebra <D1, D2>.
    """
    n = len(L)
    _, Ginv = trace_gram_and_inv(L, q)
    if Ginv is None:
        return None
    C_L = make_C_L(L, Ginv, q)
    P_L = make_P_L(L, Ginv, q) if use_full_EL else None

    I = mat_eye(n)
    D1 = C_L(I)
    D2 = C_L(D1)

    # Maintain basis of subalgebra via Gaussian elimination
    basis_mats = []
    echelon = []
    pivs = []
    recipes = []  # deterministic generation recipe

    def try_add(M, recipe):
        w = flat(M)
        for b, p in zip(echelon, pivs):
            if w[p] != 0:
                f = w[p]
                w = [(w[c] - f * b[c]) % q for c in range(n * n)]
        piv = next((c for c in range(n * n) if w[c] != 0), None)
        if piv is not None:
            inv = pow(w[piv], q - 2, q)
            w = [(x * inv) % q for x in w]
            echelon.append(w)
            pivs.append(piv)
            basis_mats.append(M)
            recipes.append(recipe)
            return True
        return False

    try_add(I, ('I',))

    if not use_full_EL:
        gens = [D1, D2]
        idx = 0
        while idx < len(basis_mats) and len(basis_mats) < n * n:
            M = basis_mats[idx]
            idx += 1
            for g_idx, Gmat in enumerate(gens):
                try_add(mat_mul(M, Gmat, q), ('R', idx - 1, g_idx))
                if len(basis_mats) == n * n:
                    break
        if len(basis_mats) < n * n:
            return None
        # Compute coordinates of M * Gmat for each M in basis_mats and Gmat in gens, plus RREF of L
        basis_vecs = [flat(M) for M in basis_mats]
        # Invert basis_vecs matrix once!
        B_cols = [[basis_vecs[j][i] for j in range(n * n)] for i in range(n * n)]
        B_inv = mat_inv(B_cols, q)
        def coords(M):
            v = flat(M)
            return tuple(sum(B_inv[i][j] * v[j] for j in range(n * n)) % q for i in range(n * n))

        rmul = tuple(tuple(coords(mat_mul(M, Gmat, q)) for M in basis_mats) for Gmat in gens)
        L_coords = [list(coords(U)) for U in L]
        L_rref = rref_rows(L_coords, q)
        record = (tuple(recipes), rmul, L_rref)
        return record, basis_mats
    else:
        # Full E_L: BFS closing under C_L, P_L, and right/left multiplication
        # First try D1, D2 right-multiplication for speed; if not full, close under C_L, P_L, mul
        idx = 0
        while idx < len(basis_mats) and len(basis_mats) < n * n:
            M = basis_mats[idx]
            try_add(C_L(M), ('C', idx))
            if len(basis_mats) == n * n:
                break
            try_add(P_L(M), ('P', idx))
            if len(basis_mats) == n * n:
                break
            for j in range(idx + 1):
                try_add(mat_mul(M, basis_mats[j], q), ('M', idx, j))
                if len(basis_mats) == n * n:
                    break
                if j != idx:
                    try_add(mat_mul(basis_mats[j], M, q), ('M', j, idx))
                    if len(basis_mats) == n * n:
                        break
            idx += 1
        if len(basis_mats) < n * n:
            return None
        basis_vecs = [flat(M) for M in basis_mats]
        B_cols = [[basis_vecs[j][i] for j in range(n * n)] for i in range(n * n)]
        B_inv = mat_inv(B_cols, q)
        def coords(M):
            v = flat(M)
            return tuple(sum(B_inv[i][j] * v[j] for j in range(n * n)) % q for i in range(n * n))
        # Record: recipes, multiplication table of all basis elements?
        # Even smaller: record coords of B_i * B_j for all i, j? For n <= 5, n^2 <= 25,
        # or better: just record coords of C_L(B_i), P_L(B_i), and B_i * B_j for all i, j
        # Actually, for soundness we ONLY need the full multiplication table (B_i * B_j) + RREF of L!
        # Even smaller: find the minimal subset of generators among basis_mats that generate Mat_n,
        # or just store the full mult table (n^6 field elems, tiny for n<=5, and poly(n) in general!).
        # To keep hash keys fast in Python, store mult table of B_i * B_j for j in the generator set
        # used in recipes (or all j if needed). For 100% soundness without tracking generators,
        # store right-multiplication by all B_k that appear in any ('M', *, k) OR if we just store
        # all (B_i * B_j) for all i, j: guaranteed algebra isomorphism!
        # Fast compromise: store full mult table as nested tuple.
        mult_tbl = tuple(tuple(coords(mat_mul(basis_mats[i], basis_mats[j], q))
                               for j in range(n * n))
                         for i in range(n * n))
        L_coords = [list(coords(U)) for U in L]
        L_rref = rref_rows(L_coords, q)
        record = (tuple(recipes), mult_tbl, L_rref)
        return record, basis_mats


def reconstruct_conjugator_from_bases(B_src, B_tgt, n, q):
    """
    Given ordered bases B_src, B_tgt of Mat_n(F_q) such that phi(B_src[k]) = B_tgt[k]
    is an algebra isomorphism, reconstruct Q in GL_n(F_q) such that
    phi(M) = Q M Q^{-1} (so Q B_src[k] Q^{-1} = B_tgt[k]).
    Uses standard matrix units E_{i,0}:
    Write E_{i,0} in basis B_src, map to E'_{i,0} = phi(E_{i,0}), pick v in im(E'_{0,0}),
    columns of Q are E'_{i,0} v.
    """
    # Invert B_src matrix
    B_cols = [[flat(B_src[j])[i] for j in range(n * n)] for i in range(n * n)]
    B_inv = mat_inv(B_cols, q)
    if B_inv is None:
        return None

    def phi_of(M):
        v = flat(M)
        c = [sum(B_inv[i][j] * v[j] for j in range(n * n)) % q for i in range(n * n)]
        res = mat_zero(n)
        for k, ck in enumerate(c):
            if ck:
                Bk = B_tgt[k]
                for r in range(n):
                    for col in range(n):
                        res[r][col] = (res[r][col] + ck * Bk[r][col]) % q
        return res

    E_primes = []
    for i in range(n):
        E_i0 = mat_zero(n)
        E_i0[i][0] = 1
        E_primes.append(phi_of(E_i0))

    # Pick a nonzero column of E'_00 as v
    v = None
    for col in range(n):
        cand = [E_primes[0][r][col] for r in range(n)]
        if any(cand):
            v = cand
            break
    if v is None:
        return None

    # Columns of Q are E'_{i,0} v
    Q = mat_zero(n)
    for i in range(n):
        col_i = [sum(E_primes[i][r][c] * v[c] for c in range(n)) % q for r in range(n)]
        for r in range(n):
            Q[r][i] = col_i[r]
    if mat_det(Q, q) == 0:
        return None
    return Q


def reconstruct_transporter(A, x, B_src, B, y, B_tgt, q):
    """
    Given matched acceptable slices (A, x) and (B, y) with equal canonical records,
    reconstruct an ordinary transporter (P, Q, h) satisfying P A(w) = B(h w) Q.
    """
    n = len(A)
    Q = reconstruct_conjugator_from_bases(B_src, B_tgt, n, q)
    if Q is None:
        return None
    # Q S_x Q^{-1} = S_y, where S_x = A(x)^{-1} A(W) and S_y = B(y)^{-1} B(W).
    # Set P = B(y) Q A(x)^{-1}. Then P A(w) Q^{-1} = B(y) Q A(x)^{-1} A(w) Q^{-1} in B(W).
    Ax = eval_pencil(A, x, q)
    By = eval_pencil(B, y, q)
    Ax_inv = mat_inv(Ax, q)
    Q_inv = mat_inv(Q, q)
    P = mat_mul(mat_mul(By, Q, q), Ax_inv, q)

    # Solve B(h e_k) = P A(e_k) Q^{-1} for each k = 0..n-1
    # Columns of h are the coordinate vectors in basis B[0], ..., B[n-1]
    B_vecs = [flat(B[j]) for j in range(n)]
    # Find n pivot coordinates of B_vecs
    h = mat_zero(n)
    # Build linear system: sum_r h[r][k] B[r] = P A[k] Q^{-1}
    # Use least-rows exact Gaussian elimination on B_vecs^T (n^2 x n)
    # Find n independent rows of B_vecs^T
    piv_rows = []
    ech = []
    piv_cols = []
    for row_idx in range(n * n):
        w = [B_vecs[j][row_idx] for j in range(n)]
        orig = w[:]
        for b, p in zip(ech, piv_cols):
            if w[p] != 0:
                f = w[p]
                w = [(w[c] - f * b[c]) % q for c in range(n)]
        piv = next((c for c in range(n) if w[c] != 0), None)
        if piv is not None:
            inv = pow(w[piv], q - 2, q)
            w = [(val * inv) % q for val in w]
            ech.append(w)
            piv_cols.append(piv)
            piv_rows.append(row_idx)
            if len(piv_rows) == n:
                break
    if len(piv_rows) < n:
        return None
    B_sub = [[B_vecs[j][r] for j in range(n)] for r in piv_rows]
    B_sub_inv = mat_inv(B_sub, q)
    for k in range(n):
        M = mat_mul(mat_mul(P, A[k], q), Q_inv, q)
        Mf = flat(M)
        rhs = [Mf[r] for r in piv_rows]
        col_k = [sum(B_sub_inv[r][c] * rhs[c] for c in range(n)) % q for r in range(n)]
        for r in range(n):
            h[r][k] = col_k[r]

    if not verify_transporter(A, B, P, Q, h, q):
        return None
    if mat_det(h, q) == 0:
        return None
    return P, Q, h


def can_adjust_to_sl(P, Q, h, q):
    """
    Convention: P A(w) = B(h w) Q.
    Scalar stabilizer triples: (a I, b I, c I) such that (a P) A(w) = B(c h w) (b Q),
    which holds iff a = b * c (so P' = a P, Q' = b Q, h' = c h with a = b c).
    Determinants transform as:
      det(P') = a^n det(P),  det(Q') = b^n det(Q),  det(h') = c^n det(h).
    Since a = b c, det(P') / (det(Q') det(h')) = det(P) / (det(Q) det(h)) is INVARIANT!
    So an SL_n^3 correction exists iff:
      1) det(P) == det(Q) * det(h) (mod q), AND
      2) det(Q) in (F_q^*)^n  AND  det(h) in (F_q^*)^n.
    """
    n = len(P)
    dP = mat_det(P, q)
    dQ = mat_det(Q, q)
    dh = mat_det(h, q)
    if dP % q != (dQ * dh) % q:
        return False, None
    g = math.gcd(n, q - 1)
    exp = (q - 1) // g
    if pow(dQ, exp, q) != 1 or pow(dh, exp, q) != 1:
        return False, None
    # Find explicit b, c in F_q^* with b^n = dQ^{-1}, c^n = dh^{-1}, a = b c
    inv_dQ = pow(dQ, q - 2, q)
    inv_dh = pow(dh, q - 2, q)
    b = next(x for x in range(1, q) if pow(x, n, q) == inv_dQ)
    c = next(x for x in range(1, q) if pow(x, n, q) == inv_dh)
    a = (b * c) % q
    P_sl = mat_scale(a, P, q)
    Q_sl = mat_scale(b, Q, q)
    h_sl = mat_scale(c, h, q)
    assert mat_det(P_sl, q) == 1 and mat_det(Q_sl, q) == 1 and mat_det(h_sl, q) == 1
    return True, (P_sl, Q_sl, h_sl)


def test_regular_casimir(L, q):
    """Test whether trace Gram is nondeg, D_L has squarefree charpoly, and pi_D|_L is an isomorphism."""
    n = len(L)
    _, Ginv = trace_gram_and_inv(L, q)
    if Ginv is None:
        return False, False
    C_L = make_C_L(L, Ginv, q)
    D = C_L(mat_eye(n))
    cp = charpoly(D, q)
    if not is_squarefree(cp, q):
        return False, False
    # Check pi_D|_L is iso: equivalent to tr(D^j U_i) matrix being invertible!
    # Because Mat_n = k[D] (+) im(ad_D) is trace-orthogonal (tr(D^j (DX - XD)) = 0),
    # pi_D|_L is an isomorphism iff L cap (k[D])^perp = {0} iff the n x n matrix (tr(D^j L_i)) is invertible!
    Dpows = [mat_eye(n)]
    for _ in range(1, n):
        Dpows.append(mat_mul(Dpows[-1], D, q))
    M = [[mat_tr(mat_mul(Dpows[j], L[i], q), q) for j in range(n)] for i in range(n)]
    return True, (mat_det(M, q) != 0)


# ---------------------------------------------------------------------------
# Theoretical density formulas
# ---------------------------------------------------------------------------

def gamma_qn(q, n):
    p = 1.0
    for i in range(1, n + 1):
        p *= (1.0 - q ** (-i))
    return p

def theoretical_gram_nondeg_given_inv(q, n):
    """Exact asymptotic probability that a uniform n-subspace S ni I has nondegenerate trace Gram."""
    if q % 2 == 1:
        s = (n - 1) if (n % q != 0) else (n - 2)
        p = 1.0
        for j in range(1, (s + 1) // 2 + 1):
            p *= (1.0 - q ** (-(2 * j - 1)))
        if n % q == 0:
            p *= (1.0 - q ** (-(n - 1)))
        return p
    else:
        if n % 2 == 1:
            s = (n - 1) // 2
            p = 1.0
            for j in range(1, s + 1):
                p *= (1.0 - q ** (-(2 * j - 1)))
            return p
        else:
            s = (n - 2) // 2
            p = (1.0 - q ** (-(n - 1)))
            for j in range(1, s + 1):
                p *= (1.0 - q ** (-(2 * j - 1)))
            return p


# ---------------------------------------------------------------------------
# Run experiments
# ---------------------------------------------------------------------------

def main():
    rng = random.Random(2026)

    print("=== 1. Pointed Slice Acceptance Rates (conditional on A(x) invertible) ===")
    print(f"{'q':>2} {'n':>2} | {'Gram(emp)':>9} {'Gram(th)':>8} | {'<D1,D2>':>8} | {'Full E_L':>8} | {'D sqfree':>8} {'pi_D iso':>8}")
    print("-" * 74)
    for q in [2, 3, 5, 7]:
        for n in [3, 4, 5]:
            trials = 200 if n <= 4 else 120
            gram_ok = 0
            d1d2_ok = 0
            el_ok = 0
            sqf_ok = 0
            pid_ok = 0
            for _ in range(trials):
                I = mat_eye(n)
                L = [I] + [[[rng.randrange(q) for _ in range(n)] for _ in range(n)] for _ in range(n - 1)]
                if len(rref_rows([flat(U) for U in L], q)) < n:
                    continue
                _, Ginv = trace_gram_and_inv(L, q)
                if Ginv is None:
                    continue
                gram_ok += 1
                if canonical_EL_record(L, q, use_full_EL=False) is not None:
                    d1d2_ok += 1
                if canonical_EL_record(L, q, use_full_EL=True) is not None:
                    el_ok += 1
                sqf, pid = test_regular_casimir(L, q)
                if sqf:
                    sqf_ok += 1
                if pid:
                    pid_ok += 1
            th = theoretical_gram_nondeg_given_inv(q, n)
            print(f"{q:>2} {n:>2} | {gram_ok/trials:>9.3f} {th:>8.3f} | {d1d2_ok/trials:>8.3f} | {el_ok/trials:>8.3f} | {sqf_ok/trials:>8.3f} {pid_ok/trials:>8.3f}")

    print("\n=== 2. Exact Conjugacy Invariance, Witness Recovery & SL_n^3 Correction ===")
    for q, n in [(2, 4), (3, 4), (5, 4), (3, 5), (5, 5)]:
        ok_yes = 0
        ok_twin = 0
        tested = 0
        while tested < 10:
            A = random_tensor(n, q, rng)
            x = [1] + [0] * (n - 1)
            normA = normalize_slice(A, x, q)
            if normA is None:
                continue
            recA = canonical_EL_record(normA[1], q, use_full_EL=True)
            if recA is None:
                continue
            tested += 1
            # YES instance via SL_n^3
            P = random_sl(n, q, rng)
            Q = random_sl(n, q, rng)
            h = random_sl(n, q, rng)
            B = apply_transporter(A, P, Q, h, q)
            y = [h[r][0] for r in range(n)]
            normB = normalize_slice(B, y, q)
            recB = canonical_EL_record(normB[1], q, use_full_EL=True)
            assert recB is not None and recA[0] == recB[0], "Canonical record mismatch!"
            trans = reconstruct_transporter(A, x, recA[1], B, y, recB[1], q)
            assert trans is not None, "Witness reconstruction failed!"
            is_sl, sl_w = can_adjust_to_sl(*trans, q)
            assert is_sl and verify_transporter(A, B, *sl_w, q), "SL adjustment failed!"
            ok_yes += 1

            # NO ordinary twin (for q > 2): scale P by diag(g, 1, ..., 1) with g != 1
            if q > 2:
                P_bad = [row[:] for row in P]
                P_bad[0] = [(2 * val) % q for val in P_bad[0]]  # det(P_bad) = 2 != 1
                B_bad = apply_transporter(A, P_bad, Q, h, q)
                normB2 = normalize_slice(B_bad, y, q)
                recB2 = canonical_EL_record(normB2[1], q, use_full_EL=True)
                assert recB2 is not None and recA[0] == recB2[0]
                trans2 = reconstruct_transporter(A, x, recA[1], B_bad, y, recB2[1], q)
                assert trans2 is not None
                is_sl2, _ = can_adjust_to_sl(*trans2, q)
                assert not is_sl2, "False positive on non-SL ordinary twin!"
                ok_twin += 1
        print(f"q={q}, n={n}: YES exact recovery = {ok_yes}/10, GL-twin NO rejected = {ok_twin}/{10 if q > 2 else 0}")

    print("\n=== 3. Exhaustive Per-Tensor Concentration over P^3(F_3) (M = 40 slices, n=4, q=3) ===")
    q, n = 3, 4
    proj_pts = []
    for v0 in range(q):
        for v1 in range(q):
            for v2 in range(q):
                for v3 in range(q):
                    v = [v0, v1, v2, v3]
                    first_nz = next((i for i, x in enumerate(v) if x != 0), None)
                    if first_nz is not None and v[first_nz] == 1:
                        proj_pts.append(v)
    assert len(proj_pts) == 40
    inv_fracs, gram_fracs, el_fracs = [], [], []
    for _ in range(30):
        A = random_tensor(n, q, rng)
        c_inv = c_gram = c_el = 0
        for x in proj_pts:
            normA = normalize_slice(A, x, q)
            if normA is None:
                continue
            c_inv += 1
            _, Ginv = trace_gram_and_inv(normA[1], q)
            if Ginv is not None:
                c_gram += 1
                if canonical_EL_record(normA[1], q, use_full_EL=True) is not None:
                    c_el += 1
        inv_fracs.append(c_inv / 40.0)
        gram_fracs.append(c_gram / 40.0)
        el_fracs.append(c_el / 40.0)
    def stats(xs):
        mean = sum(xs) / len(xs)
        std = (sum((x - mean) ** 2 for x in xs) / len(xs)) ** 0.5
        return mean, std, min(xs), max(xs)
    for name, arr in [("Invertible", inv_fracs), ("Nondeg Gram", gram_fracs), ("Full E_L", el_fracs)]:
        m, s, lo, hi = stats(arr)
        print(f"  {name:>12}: mean={m:.3f}, std={s:.3f}, min={lo:.3f}, max={hi:.3f}")

    print("\n=== 4. End-to-End Oracle-Free Birthday Matching (n=4, q=3,5 and n=5, q=3) ===")
    def sample_proj(n, q, rng):
        while True:
            v = [rng.randrange(q) for _ in range(n)]
            first_nz = next((i for i, x in enumerate(v) if x != 0), None)
            if first_nz is not None:
                inv = pow(v[first_nz], q - 2, q)
                return tuple((x * inv) % q for x in v)

    def birthday_ti_sl(A, B, q, num_samples, rng, use_full_EL=True):
        n = len(A)
        table = {}
        for _ in range(num_samples):
            x = sample_proj(n, q, rng)
            normA = normalize_slice(A, x, q)
            if normA is None:
                continue
            res = canonical_EL_record(normA[1], q, use_full_EL=use_full_EL)
            if res is not None:
                table[res[0]] = (x, res[1])
        for _ in range(num_samples):
            y = sample_proj(n, q, rng)
            normB = normalize_slice(B, y, q)
            if normB is None:
                continue
            res = canonical_EL_record(normB[1], q, use_full_EL=use_full_EL)
            if res is not None and res[0] in table:
                x, B_src = table[res[0]]
                trans = reconstruct_transporter(A, x, B_src, B, y, res[1], q)
                if trans is not None:
                    is_sl, sl_w = can_adjust_to_sl(*trans, q)
                    if is_sl and verify_transporter(A, B, *sl_w, q):
                        return True
        return False

    for q, n, s_mult in [(3, 4, 2.5), (5, 4, 2.5), (3, 5, 2.5)]:
        M = (q ** n - 1) // (q - 1)
        s = int(math.ceil(s_mult * math.sqrt(M)))
        yes_hit = 0
        twin_fp = 0
        rand_fp = 0
        trials = 15
        for _ in range(trials):
            A = random_tensor(n, q, rng)
            P, Q, h = random_sl(n, q, rng), random_sl(n, q, rng), random_sl(n, q, rng)
            B_yes = apply_transporter(A, P, Q, h, q)
            if birthday_ti_sl(A, B_yes, q, s, rng, use_full_EL=(n <= 4)):
                yes_hit += 1
            P_bad = [row[:] for row in P]
            P_bad[0] = [(2 * val) % q for val in P_bad[0]]
            B_twin = apply_transporter(A, P_bad, Q, h, q)
            if birthday_ti_sl(A, B_twin, q, s, rng, use_full_EL=(n <= 4)):
                twin_fp += 1
            B_rand = random_tensor(n, q, rng)
            if birthday_ti_sl(A, B_rand, q, s, rng, use_full_EL=(n <= 4)):
                rand_fp += 1
        print(f"q={q}, n={n} (M={M}, s={s}): YES found={yes_hit}/{trials}, GL-twin FP={twin_fp}/{trials}, random-NO FP={rand_fp}/{trials}")


if __name__ == "__main__":
    main()
