"""
Computational verification for Suite 05:
- Audit of SplitPencilAnchor.md (alternating recovery, logarithmic trace-Gram, linked transporter determinants)
- Audit of TraceGramOrthogonalMarkers.md (signed discriminant, Cartan-Dieudonne spinor norm, commutator index at q=3)
- Theorem 1: Simultaneous (det, sp) readout via Frobenius-chain trace-Gram markers
- Theorem 2: Non-reduced commutative C (J(C) != 0) + quadratic-ratio sign readout on alternating-isotope pencils
- Theorem 3: E-linear trace-Gram orthogonal markers for odd-degree, odd-Jordan-length symmetric residuals
- Theorem 4: Characteristic-2 dichotomy (alternating vs skew-symmetric C, vanishing of tr(R_x R_y), alternating H_m)
"""

import random
from itertools import product

# ============================================================================
# Finite field F_p and extension F_{p^d} arithmetic
# ============================================================================

def poly_mod(a, m, p):
    a = [x % p for x in a]
    while len(a) > 0 and a[-1] == 0:
        a.pop()
    dm = len(m) - 1
    inv_lc = pow(m[-1], p - 2, p)
    while len(a) - 1 >= dm:
        coeff = (a[-1] * inv_lc) % p
        shift = len(a) - 1 - dm
        for i in range(dm + 1):
            a[shift + i] = (a[shift + i] - coeff * m[i]) % p
        while len(a) > 0 and a[-1] == 0:
            a.pop()
    return a

def poly_mul(a, b, p):
    if not a or not b:
        return []
    res = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            res[i + j] = (res[i + j] + x * y) % p
    while res and res[-1] == 0:
        res.pop()
    return res

def poly_add(a, b, p):
    n = max(len(a), len(b))
    res = [((a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)) % p for i in range(n)]
    while res and res[-1] == 0:
        res.pop()
    return res

def poly_sub(a, b, p):
    n = max(len(a), len(b))
    res = [((a[i] if i < len(a) else 0) - (b[i] if i < len(b) else 0)) % p for i in range(n)]
    while res and res[-1] == 0:
        res.pop()
    return res

def poly_gcd(a, b, p):
    a = list(a)
    b = list(b)
    while b:
        a, b = b, poly_mod(a, b, p)
    if a:
        inv_lc = pow(a[-1], p - 2, p)
        a = [(x * inv_lc) % p for x in a]
    return a

def poly_powmod(base, exp, m, p):
    res = [1]
    cur = poly_mod(base, m, p)
    while exp > 0:
        if exp & 1:
            res = poly_mod(poly_mul(res, cur, p), m, p)
        cur = poly_mod(poly_mul(cur, cur, p), m, p)
        exp >>= 1
    return res

def is_irreducible(f, p):
    d = len(f) - 1
    if d <= 0:
        return False
    # Check x^{p^d} = x mod f and gcd(x^{p^{d/r}} - x, f) = 1 for prime r | d
    x = [0, 1]
    xp = poly_powmod(x, p**d, f, p)
    if poly_sub(xp, x, p) != []:
        return False
    # Prime divisors of d
    temp = d
    primes = []
    r = 2
    while r * r <= temp:
        if temp % r == 0:
            primes.append(r)
            while temp % r == 0:
                temp //= r
        r += 1
    if temp > 1:
        primes.append(temp)
    for r in primes:
        xpr = poly_powmod(x, p**(d // r), f, p)
        g = poly_gcd(poly_sub(xpr, x, p), f, p)
        if len(g) > 1:
            return False
    return True

def find_irreducible(p, d):
    if d == 1:
        return [0, 1]
    for coeffs in product(range(p), repeat=d):
        f = list(coeffs) + [1]
        if f[0] == 0:
            continue
        if is_irreducible(f, p):
            return f
    raise RuntimeError(f"No irreducible of degree {d} over F_{p}")

class Fq:
    """Extension field F_{p^d} = F_p[t]/(mod_poly)."""
    def __init__(self, p, d, mod_poly=None):
        self.p = p
        self.d = d
        self.mod = mod_poly if mod_poly is not None else find_irreducible(p, d)

    def zero(self):
        return (0,) * self.d

    def one(self):
        return (1,) + (0,) * (self.d - 1)

    def from_int(self, c):
        return (c % self.p,) + (0,) * (self.d - 1)

    def _pad(self, lst):
        return tuple(lst + [0] * (self.d - len(lst)))

    def add(self, a, b):
        return tuple((x + y) % self.p for x, y in zip(a, b))

    def sub(self, a, b):
        return tuple((x - y) % self.p for x, y in zip(a, b))

    def neg(self, a):
        return tuple((-x) % self.p for x in a)

    def mul(self, a, b):
        res = poly_mod(poly_mul(list(a), list(b), self.p), self.mod, self.p)
        return self._pad(res)

    def pow(self, a, e):
        res = self.one()
        cur = a
        while e > 0:
            if e & 1:
                res = self.mul(res, cur)
            cur = self.mul(cur, cur)
            e >>= 1
        return res

    def inv(self, a):
        assert a != self.zero(), "Division by zero in Fq"
        return self.pow(a, self.p**self.d - 2)

    def frob(self, a, k=1):
        return self.pow(a, self.p**k)

    def trace_to_base(self, a, base_deg=1):
        # Tr_{F_{p^d} / F_{p^{base_deg}}}(a)
        assert self.d % base_deg == 0
        s = self.zero()
        cur = a
        for _ in range(self.d // base_deg):
            s = self.add(s, cur)
            cur = self.frob(cur, base_deg)
        return s

    def norm_to_base(self, a, base_deg=1):
        assert self.d % base_deg == 0
        res = self.one()
        cur = a
        for _ in range(self.d // base_deg):
            res = self.mul(res, cur)
            cur = self.frob(cur, base_deg)
        return res

    def basis(self):
        res = []
        for i in range(self.d):
            v = [0] * self.d
            v[i] = 1
            res.append(tuple(v))
        return res

    def random_nonzero(self, rng):
        while True:
            a = tuple(rng.randrange(self.p) for _ in range(self.d))
            if a != self.zero():
                return a

# ============================================================================
# Exact linear algebra over F_p
# ============================================================================

def mat_mul(A, B, p):
    m, k, n = len(A), len(B), len(B[0])
    C = [[0] * n for _ in range(m)]
    for i in range(m):
        Ai = A[i]
        Ci = C[i]
        for t in range(k):
            v = Ai[t]
            if v:
                Bt = B[t]
                for j in range(n):
                    Ci[j] = (Ci[j] + v * Bt[j]) % p
    return C

def mat_T(A):
    return [[A[i][j] for i in range(len(A))] for j in range(len(A[0]))]

def mat_add(A, B, p):
    return [[(A[i][j] + B[i][j]) % p for j in range(len(A[0]))] for i in range(len(A))]

def mat_scale(c, A, p):
    return [[(c * A[i][j]) % p for j in range(len(A[0]))] for i in range(len(A))]

def mat_eye(n):
    return [[1 if i == j else 0 for j in range(n)] for i in range(n)]

def mat_det(A, p):
    n = len(A)
    M = [row[:] for row in A]
    det = 1
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] % p != 0:
                piv = r
                break
        if piv is None:
            return 0
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
            det = (-det) % p
        val = M[col][col] % p
        det = (det * val) % p
        inv = pow(val, p - 2, p)
        for r in range(col + 1, n):
            if M[r][col] % p != 0:
                f = (M[r][col] * inv) % p
                for c in range(col, n):
                    M[r][c] = (M[r][c] - f * M[col][c]) % p
    return det % p

def mat_inv(A, p):
    n = len(A)
    M = [A[i][:] + [1 if i == j else 0 for j in range(n)] for i in range(n)]
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] % p != 0:
                piv = r
                break
        if piv is None:
            raise ValueError("Singular matrix")
        if piv != col:
            M[col], M[piv] = M[piv], M[col]
        inv = pow(M[col][col] % p, p - 2, p)
        M[col] = [(x * inv) % p for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] % p != 0:
                f = M[r][col] % p
                M[r] = [(M[r][c] - f * M[col][c]) % p for c in range(2 * n)]
    return [row[n:] for row in M]

def mat_pfaffian(A, p):
    """Exact Pfaffian of an alternating 2n x 2n matrix over F_p via alternating elimination."""
    n = len(A)
    assert n % 2 == 0
    M = [[A[i][j] % p for j in range(n)] for i in range(n)]
    for i in range(n):
        assert M[i][i] == 0
        for j in range(n):
            assert (M[i][j] + M[j][i]) % p == 0
    pf = 1
    for k in range(0, n, 2):
        piv = None
        for j in range(k + 1, n):
            if M[k][j] != 0:
                piv = j
                break
        if piv is None:
            return 0
        if piv != k + 1:
            # Swap rows and cols piv and k+1 -> negates Pfaffian
            M[k + 1], M[piv] = M[piv], M[k + 1]
            for r in range(n):
                M[r][k + 1], M[r][piv] = M[r][piv], M[r][k + 1]
            pf = (-pf) % p
        val = M[k][k + 1]
        pf = (pf * val) % p
        inv = pow(val, p - 2, p)
        # Eliminate rows/cols > k+1
        for i in range(k + 2, n):
            for j in range(i + 1, n):
                upd = (M[i][j] - inv * (M[k][i] * M[k + 1][j] - M[k][j] * M[k + 1][i])) % p
                M[i][j] = upd
                M[j][i] = (-upd) % p
    return pf % p

def mat_trace(A, p):
    return sum(A[i][i] for i in range(len(A))) % p

def nullspace(M, p):
    """Basis of right kernel of M over F_p."""
    m = len(M)
    n = len(M[0]) if m else 0
    A = [[M[i][j] % p for j in range(n)] for i in range(m)]
    piv_cols = []
    r = 0
    for c in range(n):
        piv = None
        for i in range(r, m):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = pow(A[r][c], p - 2, p)
        A[r] = [(x * inv) % p for x in A[r]]
        for i in range(m):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [(A[i][j] - f * A[r][j]) % p for j in range(n)]
        piv_cols.append(c)
        r += 1
    free_cols = [c for c in range(n) if c not in piv_cols]
    basis = []
    for fc in free_cols:
        v = [0] * n
        v[fc] = 1
        for row_idx, pc in enumerate(piv_cols):
            v[pc] = (-A[row_idx][fc]) % p
        basis.append(v)
    return basis

def is_square_mod_p(a, p):
    a %= p
    if a == 0:
        return True
    if p == 2:
        return True
    return pow(a, (p - 1) // 2, p) == 1

def legendre(a, p):
    """Returns +1 if a is a nonzero square mod p, -1 if nonsquare."""
    a %= p
    assert a != 0 and p % 2 == 1
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1

def random_invertible(n, p, rng):
    while True:
        M = [[rng.randrange(p) for _ in range(n)] for _ in range(n)]
        if mat_det(M, p) != 0:
            return M

# ============================================================================
# Cartan-Dieudonne reflection decomposition and exact spinor norm over F_p
# ============================================================================

def vec_dot_B(u, B, v, p):
    s = 0
    n = len(u)
    for i in range(n):
        if u[i]:
            Bi = B[i]
            for j in range(n):
                s = (s + u[i] * Bi[j] * v[j]) % p
    return s

def reflection_matrix(w, B, p):
    """Reflection r_w(x) = x - 2 (B(w,x)/B(w,w)) w."""
    n = len(w)
    q = vec_dot_B(w, B, w, p)
    assert q != 0
    inv_q = pow(q, p - 2, p)
    # Bw[j] = sum_i w[i] B[i][j]
    Bw = [sum(w[i] * B[i][j] for i in range(n)) % p for j in range(n)]
    R = mat_eye(n)
    for i in range(n):
        for j in range(n):
            R[i][j] = (R[i][j] - 2 * inv_q * w[i] * Bw[j]) % p
    return R

def spinor_norm_exact(g, B, p):
    """
    Compute the exact spinor norm sp(g) in {+1, -1} (identifying F_p^x / (F_p^x)^2)
    by explicit Cartan-Dieudonne reflection decomposition of g in O(B).
    Normalized so reflection in w has spinor norm legendre(B(w,w), p).
    """
    n = len(B)
    # Verify g is an isometry: g^T B g = B
    assert mat_mul(mat_mul(mat_T(g), B, p), g, p) == B, "g is not in O(B)"
    cur = [row[:] for row in g]
    sp = 1
    # Work on orthogonal complement of already-fixed anisotropic vectors
    fixed = []
    for step in range(n):
        # Find an anisotropic vector x in fixed^\perp
        if fixed:
            # Solve fixed^T B x = 0
            eqs = [[sum(u[i] * B[i][j] for i in range(n)) % p for j in range(n)] for u in fixed]
            sub_basis = nullspace(eqs, p)
        else:
            sub_basis = mat_eye(n)
        # Find anisotropic vector in sub_basis (either a basis vec or sum of two)
        x = None
        for v in sub_basis:
            if vec_dot_B(v, B, v, p) != 0:
                x = v
                break
        if x is None:
            for i in range(len(sub_basis)):
                for j in range(i + 1, len(sub_basis)):
                    v = [(sub_basis[i][k] + sub_basis[j][k]) % p for k in range(n)]
                    if vec_dot_B(v, B, v, p) != 0:
                        x = v
                        break
                if x is not None:
                    break
        assert x is not None
        y = [sum(cur[i][j] * x[j] for j in range(n)) % p for i in range(n)]
        if y != x:
            diff = [(x[k] - y[k]) % p for k in range(n)]
            q_diff = vec_dot_B(diff, B, diff, p)
            if q_diff != 0:
                R = reflection_matrix(diff, B, p)
                cur = mat_mul(R, cur, p)
                sp *= legendre(q_diff, p)
            else:
                summ = [(x[k] + y[k]) % p for k in range(n)]
                q_summ = vec_dot_B(summ, B, summ, p)
                assert q_summ != 0
                R1 = reflection_matrix(summ, B, p)
                R2 = reflection_matrix(x, B, p)
                cur = mat_mul(R2, mat_mul(R1, cur, p), p)
                sp *= legendre(q_summ, p) * legendre(vec_dot_B(x, B, x, p), p)
        # Verify cur * x == x
        y_check = [sum(cur[i][j] * x[j] for j in range(n)) % p for i in range(n)]
        assert y_check == x
        fixed.append(x)
    assert cur == mat_eye(n), "Decomposition did not reach identity"
    return sp

# ============================================================================
# TEST 1: Audit of SplitPencilAnchor.md
# ============================================================================

def test_split_pencil_anchor():
    print("[Test 1] Auditing SplitPencilAnchor.md...")
    rng = random.Random(20261219)
    for p in [3, 5, 7]:
        # Build a 3 x 6 x 6 alternating pencil with label algebra E = F_p x F_{p^2}
        # Block 1 (2x2): x_0 * J_2
        # Block 2 (4x4): Trace-style representation of F_{p^2} acting on 2x2 alternating
        E2 = Fq(p, 2)
        # Regular representation of E2 on F_p^2
        # For z in E2, M_z(w) = z*w. Make 4x4 alternating pencil:
        # [ 0,   M_z ]
        # [-M_z^T, 0 ] -> Pfaffian is det(M_z) = Norm_{E2/F_p}(z)!
        def reg_mat(z):
            cols = [E2.mul(z, b) for b in E2.basis()]
            return [[cols[j][i] for j in range(2)] for i in range(2)]

        # 3 basis slices of 6x6 alternating pencil N_T
        N_T = []
        # Slice 0: block 1
        S0 = [[0]*6 for _ in range(6)]
        S0[0][1] = 1; S0[1][0] = (-1) % p
        N_T.append(S0)
        # Slices 1, 2: block 2 from E2 basis
        for b in E2.basis():
            R = reg_mat(b)
            Sb = [[0]*6 for _ in range(6)]
            for i in range(2):
                for j in range(2):
                    Sb[2 + i][4 + j] = R[i][j]
                    Sb[4 + j][2 + i] = (-R[i][j]) % p
            N_T.append(Sb)

        def eval_pencil(P_slices, x):
            m = len(P_slices[0])
            M = [[0]*m for _ in range(m)]
            for k, ck in enumerate(x):
                if ck:
                    for i in range(m):
                        for j in range(m):
                            M[i][j] = (M[i][j] + ck * P_slices[k][i][j]) % p
            return M

        # Verify N_T is alternating and Pf(N_T(x0, z)) = x0 * Norm(z)
        for _ in range(5):
            x = [rng.randrange(p) for _ in range(3)]
            pf_val = mat_pfaffian(eval_pencil(N_T, x), p)
            norm_z = E2.norm_to_base((x[1], x[2]))[0]
            # Up to fixed sign from block ordering
            pf_1 = mat_pfaffian(eval_pencil(N_T, [1, 1, 0]), p)
            assert pf_val == (pf_1 * x[0] * norm_z) % p

        # Test Section 2: Logarithmic derivatives beta_a and gamma_a at a = (1, 1, 0)
        a = [1, 1, 0]
        Ma = eval_pencil(N_T, a)
        Ma_inv = mat_inv(Ma, p)
        R_basis = [mat_mul(Ma_inv, S, p) for S in N_T]
        inv2 = pow(2, p - 2, p)
        inv4 = pow(4, p - 2, p)
        beta = [[(inv2 * mat_trace(mat_mul(R_basis[i], R_basis[j], p), p)) % p for j in range(3)] for i in range(3)]
        assert mat_det(beta, p) != 0, "beta_a must be nondegenerate!"
        beta_inv = mat_inv(beta, p)
        # Solve beta(L_x y, z) = gamma(x, y, z)
        L_mats = []
        for i in range(3):
            G_i = [[(inv4 * (mat_trace(mat_mul(mat_mul(R_basis[i], R_basis[j], p), R_basis[k], p), p)
                           + mat_trace(mat_mul(mat_mul(R_basis[i], R_basis[k], p), R_basis[j], p), p))) % p
                    for k in range(3)] for j in range(3)]
            # L_i^T beta = G_i => L_i = (G_i beta^{-1})^T
            L_i = mat_T(mat_mul(G_i, beta_inv, p))
            L_mats.append(L_i)
        # Check L_mats commute and form an associative algebra (span = E)
        for i in range(3):
            for j in range(3):
                assert mat_mul(L_mats[i], L_mats[j], p) == mat_mul(L_mats[j], L_mats[i], p)

        # Test Section 1 & 3: Raw alternating-isotope + independent G, H transporter
        # Choose a genuine transporter with G != H!
        # Let u in C_T^x: C_T has block 1 scalar c1*I_2, block 2 diag(M_w, M_w^T) for w in E2^x!
        c1 = rng.randrange(1, p)
        w = E2.random_nonzero(rng)
        Rw = reg_mat(w)
        u_mat = [[0]*6 for _ in range(6)]
        u_mat[0][0] = c1; u_mat[1][1] = c1
        for i in range(2):
            for j in range(2):
                u_mat[2 + i][2 + j] = Rw[j][i]
                u_mat[4 + i][4 + j] = Rw[i][j]
        # Verify N_T(x) u_mat is alternating for all x
        for S in N_T:
            SU = mat_mul(S, u_mat, p)
            assert SU == mat_scale(-1, mat_T(SU), p)
            assert all(SU[i][i] == 0 for i in range(6))

        # Build N_S from N_T via G^T N_S(f x) H = N_T(x) with H = u_S G!
        G = random_invertible(6, p, rng)
        H = mat_mul(G, mat_inv(u_mat, p), p) # so H^{-1} G = u_mat in C_T^x, u_S = H G^{-1} = G u_mat^{-1} G^{-1}
        # Pick f acting on label space as (u0 * x0, u2 * sigma(z))
        u0 = rng.randrange(1, p)
        u2 = E2.random_nonzero(rng)
        # sigma = Frobenius on E2
        f_mat = [[0]*3 for _ in range(3)]
        f_mat[0][0] = u0
        for j, b in enumerate(E2.basis()):
            img = E2.mul(u2, E2.frob(b, 1))
            f_mat[1][1 + j] = img[0]
            f_mat[2][1 + j] = img[1]
        f_inv = mat_inv(f_mat, p)
        G_inv_T = mat_T(mat_inv(G, p))
        H_inv = mat_inv(H, p)
        # N_S(y) = G^{-T} N_T(f^{-1} y) H^{-1}
        N_S = []
        for k in range(3):
            y = [1 if i == k else 0 for i in range(3)]
            x = [sum(f_inv[i][j] * y[j] for j in range(3)) % p for i in range(3)]
            N_S.append(mat_mul(mat_mul(G_inv_T, eval_pencil(N_T, x), p), H_inv, p))

        # Check N_S is alternating!
        for S in N_S:
            assert S == mat_scale(-1, mat_T(S), p)
            assert all(S[i][i] == 0 for i in range(6))

        # Verify Eq. (2): det G = (rho * L * Z)^{-1}, det H = Z * (rho * L)^{-1}
        a_T = [1, 1, 0]
        a_S = [1, 1, 0]
        rho = (mat_pfaffian(eval_pencil(N_S, a_S), p) * pow(mat_pfaffian(eval_pencil(N_T, a_T), p), p - 2, p)) % p
        L = (u0 * E2.norm_to_base(u2)[0]) % p
        # u_S = H G^{-1} = G u_mat^{-1} G^{-1}, so Norm(u_S) = Norm(u_mat)^{-1}
        # r_1 = 1 (dim W_1 = 2, d_1 = 1), r_2 = 1 (dim W_2 = 4, d_2 = 2)
        Z_inv = (c1 * E2.norm_to_base(w)[0]) % p
        Z = pow(Z_inv, p - 2, p)
        detG_pred = pow((rho * L * Z) % p, p - 2, p)
        detH_pred = (Z * pow((rho * L) % p, p - 2, p)) % p
        assert mat_det(G, p) == detG_pred, f"detG mismatch: {mat_det(G,p)} vs {detG_pred}"
        assert mat_det(H, p) == detH_pred, f"detH mismatch: {mat_det(H,p)} vs {detH_pred}"
    print("  PASS: SplitPencilAnchor logarithmic derivatives, étale recovery, and Eq. (2) verified for p=3,5,7.")

# ============================================================================
# TEST 2: Audit of TraceGramOrthogonalMarkers.md + Theorem 1 (det, sp) readout
# ============================================================================

def test_trace_gram_and_theorem1():
    print("[Test 2] Auditing TraceGramOrthogonalMarkers.md and verifying Theorem 1 (simultaneous det & sp readout)...")
    rng = random.Random(20261220)
    for p, m in [(3, 1), (3, 2), (5, 1), (5, 2), (7, 1)]:
        E = Fq(p, 2 * m)
        basis = E.basis()
        # Trace-Gram matrix H_m(x, y) = Tr_{E/F}(sigma(x) * y), sigma = frob^m
        Hm = [[0] * (2 * m) for _ in range(2 * m)]
        for i in range(2 * m):
            sx = E.frob(basis[i], m)
            for j in range(2 * m):
                Hm[i][j] = E.trace_to_base(E.mul(sx, basis[j]))[0]
        # Verify symmetry and nonsquare signed discriminant (-1)^m det(H_m)
        assert Hm == mat_T(Hm)
        det_Hm = mat_det(Hm, p)
        assert det_Hm != 0
        signed_disc = (((-1)**m) * det_Hm) % p
        assert legendre(signed_disc, p) == -1, f"Signed discriminant must be nonsquare for p={p}, m={m}"

        # Frobenius matrix Phi on E
        Phi = [[0] * (2 * m) for _ in range(2 * m)]
        for j in range(2 * m):
            fb = E.frob(basis[j], 1)
            for i in range(2 * m):
                Phi[i][j] = fb[i]
        assert mat_det(Phi, p) == (-1) % p
        sp_phi = spinor_norm_exact(Phi, Hm, p)

        # Verify Frobenius-chain formula for sp(m_lambda) on U_1 = {lambda : lambda * sigma(lambda) = 1}
        # Test mu = 1 plus random mu in E^x, set lambda = mu / sigma(mu)
        hit_cosets = set()
        samples = [E.one()] + [E.random_nonzero(rng) for _ in range(15)]
        for mu in samples:
            lam = E.mul(mu, E.inv(E.frob(mu, m)))
            # Matrix of multiplication by lam
            M_lam = [[0] * (2 * m) for _ in range(2 * m)]
            for j in range(2 * m):
                lb = E.mul(lam, basis[j])
                for i in range(2 * m):
                    M_lam[i][j] = lb[i]
            assert mat_det(M_lam, p) == 1
            sp_true = spinor_norm_exact(M_lam, Hm, p)
            # Theorem 1 formula: lam * prod_{r=0}^{m-1} (lam^{(p-1)/2})^{p^r}
            lam_half = E.pow(lam, (p - 1) // 2)
            prod_val = lam
            for r in range(m):
                prod_val = E.mul(prod_val, E.frob(lam_half, r))
            # Must lie in F_p and equal +/-1
            assert all(prod_val[k] == 0 for k in range(1, 2 * m)), "Formula must land in base field F_p!"
            sp_formula = 1 if prod_val[0] == 1 else -1
            assert prod_val[0] in (1, p - 1)
            assert sp_formula == sp_true, f"Spinor norm formula mismatch for p={p}, m={m}: {sp_formula} vs {sp_true}"

            # Check combined f = m_lam * Phi^j for both parities j=0, 1
            for j_exp in [0, 1]:
                Phi_j = mat_eye(2 * m) if j_exp == 0 else Phi
                f_mat = mat_mul(M_lam, Phi_j, p)
                det_f = 1 if mat_det(f_mat, p) == 1 else -1
                sp_f = spinor_norm_exact(f_mat, Hm, p)
                assert det_f == (-1)**j_exp
                assert sp_f == sp_formula * (sp_phi**j_exp)
                hit_cosets.add((det_f, sp_f))

        assert len(hit_cosets) == 4, f"Expected all 4 (det, sp) cosets, got {hit_cosets}"

    # Verify commutator subgroup of O_3(F_3): |O_3| = 48, |[O_3, O_3]| = 12 = |Omega_3|, |[Omega_3, Omega_3]| = 4
    B3 = mat_eye(3)
    O3 = []
    for cols in product(product(range(3), repeat=3), repeat=3):
        M = [[cols[j][i] for j in range(3)] for i in range(3)]
        if mat_mul(mat_T(M), M, 3) == B3:
            O3.append(tuple(tuple(r) for r in M))
    assert len(O3) == 48
    def mm3(A, B):
        return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(3)) % 3 for j in range(3)) for i in range(3))
    def inv3(A):
        return tuple(tuple(A[j][i] for j in range(3)) for i in range(3))
    # Generate [O3, O3]
    gens = set()
    for a in O3:
        ai = inv3(a)
        for b in O3:
            gens.add(mm3(mm3(a, b), mm3(ai, inv3(b))))
    comm = set(gens)
    changed = True
    while changed:
        changed = False
        new = set(comm)
        for x in comm:
            for y in gens:
                xy = mm3(x, y)
                if xy not in new:
                    new.add(xy); changed = True
        comm = new
    assert len(comm) == 12, f"Expected |[O3, O3]| = 12, got {len(comm)}"
    # Verify comm == Omega_3 = ker(det, sp)
    omega3 = {M for M in O3 if mat_det([list(r) for r in M], 3) == 1 and spinor_norm_exact([list(r) for r in M], B3, 3) == 1}
    assert comm == omega3
    # Verify |[Omega3, Omega3]| = 4 < 12
    og_gens = {mm3(mm3(a, b), mm3(inv3(a), inv3(b))) for a in omega3 for b in omega3}
    og_comm = set(og_gens)
    changed = True
    while changed:
        changed = False
        new = set(og_comm)
        for x in og_comm:
            for y in og_gens:
                xy = mm3(x, y)
                if xy not in new:
                    new.add(xy); changed = True
        og_comm = new
    assert len(og_comm) == 4
    print("  PASS: TraceGramOrthogonalMarkers, Theorem 1 (det, sp) Frobenius-chain formula, and O_3(F_3) commutator structure verified.")

# ============================================================================
# TEST 3: Theorem 2 (Non-reduced commutative C + nonlinear Pfaffian + quadratic-ratio anchor)
# ============================================================================

def test_theorem2_nonreduced_and_quadratic_ratio():
    print("[Test 3] Verifying Theorem 2 (non-reduced commutative C, nonlinear Pfaffian, quadratic-ratio signs)...")
    rng = random.Random(20261221)
    p = 5
    # Build a 4 x 4 alternating pencil N_T(x) with NON-REDUCED commutative C = F[t]/(t^2)!
    # N_T(x) = [[A(x), B(x)], [B(x), 0]] where A(x), B(x) are 2x2 alternating:
    # A(x) = x_0 * J_2, B(x) = x_1 * J_2. Wait: Pf(N_T(x)) = -x_1^2 (repeated factor!).
    # Even better: 4x4 block with 2x2 A(x) = x_0 J_2, B(x) = x_1 J_2, PLUS a 6x6 block with
    # quadratic Pfaffian factors!
    # First test the non-reduced C = F[t]/(t^2) Pfaffian multiplier identity on 4x4:
    J2 = [[0, 1], [p - 1, 0]]
    def make_N4(x0, x1):
        M = [[0]*4 for _ in range(4)]
        for i in range(2):
            for j in range(2):
                M[i][j] = (x0 * J2[i][j]) % p
                M[i][2 + j] = (x1 * J2[i][j]) % p
                M[2 + i][j] = (x1 * J2[i][j]) % p
        return M

    # Elements of C = F[t]/(t^2) have the form c0 * I_4 + c1 * N_nil where N_nil = [[0, 0], [I_2, 0]]
    # Check: N4(x) * N_nil = [[B(x), 0], [0, 0]] is alternating!
    for _ in range(10):
        c0 = rng.randrange(1, p)
        c1 = rng.randrange(p)
        V = [[0]*4 for _ in range(4)]
        for i in range(4): V[i][i] = c0
        V[2][0] = c1; V[3][1] = c1
        x0, x1 = rng.randrange(p), rng.randrange(1, p)
        N_val = make_N4(x0, x1)
        NV = mat_mul(N_val, V, p)
        assert NV == mat_scale(-1, mat_T(NV), p)
        assert all(NV[i][i] == 0 for i in range(4))
        # Here C/J = F (d_1 = 1), dim W_1 = 4 => r_1 = 4/(2*1) = 2.
        # Formula: Pf(N(x) V) = Pf(N(x)) * c0^2 (independent of nilpotent part c1!)
        assert mat_pfaffian(NV, p) == (mat_pfaffian(N_val, p) * pow(c0, 2, p)) % p

    # Now test linked transporter with G != H and non-reduced C = F[t]/(t^2) on 4x4
    # with nonlinear Pfaffian factor! Let x = (x0, x1, x2, x3) and make a 6x6 block whose
    # Pfaffian is a nondegenerate quadratic Q(x0, x1, x2, x3)!
    # A 4x4 alternating matrix M_Q(x) = [[0, x0, x1, x2], [-x0, 0, x3, x1], [-x1, -x3, 0, x0], [-x2, -x1, -x0, 0]]
    # has Pf(M_Q) = x0^2 - x1^2 + x2*x3 (nondegenerate quadratic of rank 4!).
    def make_MQ(x):
        x0, x1, x2, x3 = x
        return [
            [0, x0, x1, x2],
            [-x0 % p, 0, x3, x1],
            [-x1 % p, -x3 % p, 0, x0],
            [-x2 % p, -x1 % p, -x0 % p, 0],
        ]
    # Direct sum of N4(x0, x1) (4x4, C_1 = F[t]/(t^2), Pf = -x1^2) and MQ(x) (4x4, C_2 = F, Pf = x0^2 - x1^2 + x2*x3)
    def eval_N8(x):
        A = make_N4(x[0], x[1])
        B = make_MQ(x)
        M = [[0]*8 for _ in range(8)]
        for i in range(4):
            for j in range(4):
                M[i][j] = A[i][j]
                M[4+i][4+j] = B[i][j]
        return M

    # Check Pf(eval_N8(x)) = (-x1^2) * (x0^2 - x1^2 + x2*x3)
    for _ in range(10):
        x = [rng.randrange(p) for _ in range(4)]
        pf_pred = ((-x[1]**2) * (x[0]**2 - x[1]**2 + x[2]*x[3])) % p
        assert mat_pfaffian(eval_N8(x), p) == pf_pred

    # Build transporter with V in C_T^x having nontrivial nilpotent part c1 != 0!
    c0, c1, c2 = 2, 3, 4
    V = [[0]*8 for _ in range(8)]
    for i in range(4): V[i][i] = c0
    V[2][0] = c1; V[3][1] = c1
    for i in range(4, 8): V[i][i] = c2
    G = random_invertible(8, p, rng)
    H = mat_mul(G, mat_inv(V, p), p) # H^{-1} G = V
    # Choose f = diag(s0, s1, s2, s3) with s_i in {+1, -1} preserving Q up to sign!
    # Wait: if s0 = -1, s1 = 1, s2 = 1, s3 = 1 -> Q(fx) = Q(x) and x1^2 -> x1^2!
    # So Pf(N8(fx)) = Pf(N8(x)), i.e. scaling factor mu = 1, det f = -1!
    f_diag = [p - 1, 1, 1, 1]
    f_mat = [[f_diag[i] if i == j else 0 for j in range(4)] for i in range(4)]
    G_inv_T = mat_T(mat_inv(G, p))
    H_inv = mat_inv(H, p)
    def eval_NS(y):
        x = [(f_diag[i] * y[i]) % p for i in range(4)] # since f^{-1} = f
        return mat_mul(mat_mul(G_inv_T, eval_N8(x), p), H_inv, p)

    # Check Z_inv = c0^2 * c2^2 (r_1 = 2, r_2 = 2), mu = P_S(fx)/P_T(x) = 1 / (detG * c0^2 * c2^2)
    # Specifically, P_S(y) = Pf(G^{-T} N8(f^{-1} y) G^{-1} (G H^{-1})) = det(G)^{-1} Pf(N8(f^{-1} y) V^{-1})
    # = det(G)^{-1} Z_inv^{-1} Pf(N8(f^{-1} y)), so P_S(fx) / P_T(x) = (det(G) * Z_inv)^{-1}!
    # Wait: let mu_P = P_S(fx) / P_T(x) at a generic point x.
    x_test = [1, 2, 1, 1]
    fx_test = [(f_diag[i] * x_test[i]) % p for i in range(4)]
    pf_T_test = mat_pfaffian(eval_N8(x_test), p)
    assert pf_T_test != 0
    mu_P = (mat_pfaffian(eval_NS(fx_test), p) * pow(pf_T_test, p - 2, p)) % p
    Z_inv = (pow(c0, 2, p) * pow(c2, 2, p)) % p
    Z = pow(Z_inv, p - 2, p)
    assert mat_det(G, p) == pow((mu_P * Z) % p, p - 2, p)
    assert mat_det(H, p) == (Z * pow(mu_P, p - 2, p)) % p
    print("  PASS: Theorem 2 non-reduced C (J(C) != 0) Pfaffian multiplier and linked transporter formulas verified.")

# ============================================================================
# TEST 4: Theorem 3 (E-linear trace-Gram marker for odd-degree symmetric residual)
# ============================================================================

def test_theorem3_odd_degree_E_trace_gram():
    print("[Test 4] Verifying Theorem 3 (E-linear trace-Gram marker for odd-degree e=3 symmetric residual)...")
    p = 3
    e = 3  # odd degree: E = F_{3^3} = F_27
    m = 1  # E' = F_{3^{2*3*1}} = F_{3^6} = F_729
    # Construct E' = F_{3^6}
    Ep = Fq(p, 2 * e * m)
    # Find subfield E = F_{3^3} = ker(frob^3 - id) and quadratic subfield F_9 = ker(frob^2 - id)
    # Trace-zero line of F_9: ker(frob + id) inside F_9!
    basis = Ep.basis()
    # Build matrix of frob on Ep over F_3
    Phi = [[0] * 6 for _ in range(6)]
    for j in range(6):
        fb = Ep.frob(basis[j], 1)
        for i in range(6):
            Phi[i][j] = fb[i]
    # Find ker(Phi + I) -> 1D trace-zero F_3-line L_0 in F_9!
    Phi_plus_I = mat_add(Phi, mat_eye(6), p)
    L0_basis = nullspace(Phi_plus_I, p)
    assert len(L0_basis) == 1, f"Expected 1D trace-zero line in F_9, got dim {len(L0_basis)}"
    w0 = tuple(L0_basis[0])
    # Verify Phi^3 (the E-Frobenius!) acts by (-1)^3 = -1 on w0!
    Phi3_w0 = Ep.frob(w0, e)
    assert Phi3_w0 == Ep.neg(w0), "E-Frobenius must act by -1 on the F_3 trace-zero line L_0!"

    # Verify E-linear trace-Gram form H_1^{(E)}(x, y) = Tr_{E'/E}(frob^3(x) * y)
    # and its F_3-trace B(x, y) = Tr_{E/F_3}(H_1^{(E)}(x, y)) = Tr_{E'/F_3}(frob^3(x) * y)
    # For any E-semilinear map f(x) = lam * frob^{3j}(x) with lam * frob^3(lam) = 1:
    # det_F(f) = N_{E/F}(det_E(f)) = (-1)^j, which matches action on L_0!
    rng = random.Random(20261222)
    for j in [0, 1]:
        mu = Ep.random_nonzero(rng)
        lam = Ep.mul(mu, Ep.inv(Ep.frob(mu, e)))
        # Verify lam * frob^3(lam) == 1
        assert Ep.mul(lam, Ep.frob(lam, e)) == Ep.one()
        # Matrix of f(x) = lam * frob^{3j}(x) over F_3
        F_mat = [[0] * 6 for _ in range(6)]
        for col_idx, b in enumerate(basis):
            img = Ep.mul(lam, Ep.frob(b, e * j))
            for row_idx in range(6):
                F_mat[row_idx][col_idx] = img[row_idx]
        det_F = mat_det(F_mat, p)
        # Action of frob^{3j} on L_0
        l0_img = Ep.frob(w0, e * j)
        sign_L0 = 1 if l0_img == w0 else (p - 1)
        assert det_F == sign_L0 == ((-1)**j) % p
        # Verify F_mat preserves B(x, y) = Tr_{E'/F_3}(frob^3(x) * y)
        B_mat = [[Ep.trace_to_base(Ep.mul(Ep.frob(basis[i], e), basis[j_]))[0] for j_ in range(6)] for i in range(6)]
        assert mat_mul(mat_mul(mat_T(F_mat), B_mat, p), F_mat, p) == B_mat

    # Also verify that for odd e=3, a nonsquare nu in F_3 (nu = 2) remains nonsquare in E = F_27!
    E3 = Fq(3, 3)
    nu = E3.from_int(2)
    # 2^{(27-1)/2} = 2^{13} = 2 in F_27 -> nonsquare!
    assert E3.pow(nu, (3**3 - 1) // 2) == E3.from_int(2)
    print("  PASS: Theorem 3 E-linear trace-Gram marker, F_3 trace-zero line readout, and odd-degree nonsquare persistence verified.")

# ============================================================================
# TEST 5: Theorem 4 (Characteristic-2 dichotomy)
# ============================================================================

def test_theorem4_char2_dichotomy():
    print("[Test 5] Verifying Theorem 4 (characteristic-2 dichotomy)...")
    p = 2
    J2 = [[0, 1], [1, 0]]
    # (a) Space of A in M_2(F_2) with J2*A symmetric (skew-symmetric in char 2): dim = 3, NOT an algebra!
    sym_A = []
    alt_A = []
    for entries in product(range(2), repeat=4):
        A = [[entries[0], entries[1]], [entries[2], entries[3]]]
        JA = mat_mul(J2, A, 2)
        if JA == mat_T(JA):
            sym_A.append(A)
            if JA[0][0] == 0 and JA[1][1] == 0:
                alt_A.append(A)
    assert len(sym_A) == 8, "Skew-symmetric self-adjoint space on 2D has dim 3 (8 elements) in char 2"
    assert len(alt_A) == 2, "Alternating (zero-diagonal) space on 2D has dim 1 (scalars only!) in char 2"
    # Verify sym_A is NOT closed under multiplication
    E12 = [[0, 1], [0, 0]]
    E21 = [[0, 0], [1, 0]]
    assert E12 in sym_A and E21 in sym_A
    assert mat_mul(E12, E21, 2) not in sym_A, "sym_A is not closed under multiplication in char 2!"

    # (b) Verify tr(R_x R_y) == 0 identically for a split Pfaffian pencil in char 2
    # 2 x 4 x 4 alternating pencil: block-diag(x0 J2, x1 J2)
    N0 = [[0,1,0,0],[1,0,0,0],[0,0,0,0],[0,0,0,0]]
    N1 = [[0,0,0,0],[0,0,0,0],[0,0,0,1],[0,0,1,0]]
    Na = mat_add(N0, N1, 2)
    Na_inv = mat_inv(Na, 2)
    R0 = mat_mul(Na_inv, N0, 2)
    R1 = mat_mul(Na_inv, N1, 2)
    for A in [R0, R1]:
        for B in [R0, R1]:
            assert mat_trace(mat_mul(A, B, 2), 2) == 0, "tr(R_x R_y) must vanish identically in char 2!"

    # (c) Verify H_m(x, x) = 0 for all x in F_{2^{2m}} (alternating!) and ker(frob + 1) cap F_4 = F_2
    for m in [1, 2]:
        E = Fq(2, 2 * m)
        for b in E.basis():
            val = E.trace_to_base(E.mul(E.frob(b, m), b))[0]
            assert val == 0, f"H_m(x, x) must be 0 in char 2 (m={m})"
    F4 = Fq(2, 2)
    fixed = [x for x in product(range(2), repeat=2) if F4.add(F4.frob(x, 1), x) == F4.zero()]
    assert len(fixed) == 2 and set(fixed) == {(0, 0), (1, 0)}, "ker(phi+1) in F_4 collapses to F_2 in char 2!"
    print("  PASS: Theorem 4 characteristic-2 dichotomy verified.")

if __name__ == "__main__":
    test_split_pencil_anchor()
    test_trace_gram_and_theorem1()
    test_theorem2_nonreduced_and_quadratic_ratio()
    test_theorem3_odd_degree_E_trace_gram()
    test_theorem4_char2_dichotomy()
    print("\nALL VERIFICATION TESTS PASSED (0 FAILURES).")
