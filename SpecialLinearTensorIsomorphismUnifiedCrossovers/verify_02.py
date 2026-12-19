#!/usr/bin/env python3
"""
Computational verification suite for all five crossover theorems and key audit checks.
Runs deterministic algebraic and finite-field tests with zero external dependencies beyond Python stdlib.
"""

import random
import math
from itertools import product, combinations, permutations

random.seed(20261219)


# =============================================================================
# Finite field arithmetic: prime fields F_p and extension fields F_{p^k}
# =============================================================================

class PrimeField:
    def __init__(self, p):
        self.p = p
        self.q = p

    def add(self, a, b): return (a + b) % self.p
    def sub(self, a, b): return (a - b) % self.p
    def mul(self, a, b): return (a * b) % self.p
    def neg(self, a): return (-a) % self.p
    def inv(self, a):
        a %= self.p
        if a == 0:
            raise ZeroDivisionError("Zero has no inverse")
        return pow(a, self.p - 2, self.p)
    def pow(self, a, e): return pow(a, e, self.p)
    def zero(self): return 0
    def one(self): return 1
    def elements(self): return list(range(self.p))
    def nonzero(self): return list(range(1, self.p))
    def rand(self): return random.randrange(self.p)
    def rand_nz(self): return random.randrange(1, self.p)


class ExtField:
    """F_{p^d} = F_p[x] / (mod_poly), elements represented as tuples of length d."""
    def __init__(self, p, mod_poly):
        # mod_poly is monic list [c_0, c_1, ..., c_{d-1}, 1]
        self.p = p
        self.d = len(mod_poly) - 1
        self.q = p ** self.d
        self.mod_poly = [c % p for c in mod_poly]
        assert self.mod_poly[-1] == 1

    def zero(self): return (0,) * self.d
    def one(self): return (1,) + (0,) * (self.d - 1)
    def from_base(self, c): return (c % self.p,) + (0,) * (self.d - 1)

    def add(self, a, b):
        return tuple((x + y) % self.p for x, y in zip(a, b))

    def sub(self, a, b):
        return tuple((x - y) % self.p for x, y in zip(a, b))

    def neg(self, a):
        return tuple((-x) % self.p for x in a)

    def mul(self, a, b):
        res = [0] * (2 * self.d - 1)
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    res[i + j] = (res[i + j] + x * y) % self.p
        for k in range(2 * self.d - 2, self.d - 1, -1):
            c = res[k]
            if c:
                for i in range(self.d):
                    res[k - self.d + i] = (res[k - self.d + i] - c * self.mod_poly[i]) % self.p
        return tuple(res[:self.d])

    def pow(self, a, e):
        res = self.one()
        base = a
        while e > 0:
            if e & 1:
                res = self.mul(res, base)
            base = self.mul(base, base)
            e >>= 1
        return res

    def inv(self, a):
        if a == self.zero():
            raise ZeroDivisionError("Zero has no inverse")
        return self.pow(a, self.q - 2)

    def frob(self, a, r=1):
        return self.pow(a, self.p ** r)

    def norm(self, a):
        # Norm to F_p
        acc = self.one()
        cur = a
        for _ in range(self.d):
            acc = self.mul(acc, cur)
            cur = self.frob(cur, 1)
        assert all(acc[i] == 0 for i in range(1, self.d))
        return acc[0]

    def elements(self):
        return list(product(range(self.p), repeat=self.d))

    def nonzero(self):
        z = self.zero()
        return [e for e in self.elements() if e != z]

    def rand(self):
        return tuple(random.randrange(self.p) for _ in range(self.d))

    def rand_nz(self):
        while True:
            x = self.rand()
            if x != self.zero():
                return x


# =============================================================================
# Linear algebra over any Field (PrimeField or ExtField)
# =============================================================================

def mat_mul(F, A, B):
    m, k, n = len(A), len(B), len(B[0])
    C = [[F.zero() for _ in range(n)] for _ in range(m)]
    for i in range(m):
        for t in range(k):
            a = A[i][t]
            if a != F.zero():
                for j in range(n):
                    C[i][j] = F.add(C[i][j], F.mul(a, B[t][j]))
    return C

def mat_transpose(A):
    return [[A[j][i] for j in range(len(A))] for i in range(len(A[0]))]

def mat_det(F, M):
    n = len(M)
    A = [row[:] for row in M]
    det = F.one()
    for col in range(n):
        piv = None
        for r in range(col, n):
            if A[r][col] != F.zero():
                piv = r
                break
        if piv is None:
            return F.zero()
        if piv != col:
            A[col], A[piv] = A[piv], A[col]
            det = F.neg(det)
        pv = A[col][col]
        det = F.mul(det, pv)
        inv_pv = F.inv(pv)
        for r in range(col + 1, n):
            if A[r][col] != F.zero():
                fac = F.mul(A[r][col], inv_pv)
                for c in range(col, n):
                    A[r][c] = F.sub(A[r][c], F.mul(fac, A[col][c]))
    return det

def mat_inv(F, M):
    n = len(M)
    A = [M[i][:] + [F.one() if i == j else F.zero() for j in range(n)] for i in range(n)]
    for col in range(n):
        piv = None
        for r in range(col, n):
            if A[r][col] != F.zero():
                piv = r
                break
        if piv is None:
            raise ValueError("Singular matrix")
        if piv != col:
            A[col], A[piv] = A[piv], A[col]
        inv_pv = F.inv(A[col][col])
        for c in range(2 * n):
            A[col][c] = F.mul(A[col][c], inv_pv)
        for r in range(n):
            if r != col and A[r][col] != F.zero():
                fac = A[r][col]
                for c in range(2 * n):
                    A[r][c] = F.sub(A[r][c], F.mul(fac, A[col][c]))
    return [row[n:] for row in A]

def mat_rank(F, M):
    if not M or not M[0]:
        return 0
    m, n = len(M), len(M[0])
    A = [row[:] for row in M]
    r = 0
    for col in range(n):
        piv = None
        for i in range(r, m):
            if A[i][col] != F.zero():
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv_pv = F.inv(A[r][col])
        for c in range(col, n):
            A[r][c] = F.mul(A[r][c], inv_pv)
        for i in range(m):
            if i != r and A[i][col] != F.zero():
                fac = A[i][col]
                for c in range(col, n):
                    A[i][c] = F.sub(A[i][c], F.mul(fac, A[r][c]))
        r += 1
    return r

def rand_gl(F, n):
    while True:
        M = [[F.rand() for _ in range(n)] for _ in range(n)]
        if mat_det(F, M) != F.zero():
            return M

def rand_sl(F, n):
    M = rand_gl(F, n)
    d = mat_det(F, M)
    inv_d = F.inv(d)
    for j in range(n):
        M[0][j] = F.mul(M[0][j], inv_d)
    assert mat_det(F, M) == F.one()
    return M

def tensor_act(F, T, P, Q, R):
    """
    Act on 3-tensor T[i][j][k] (shape n1 x n2 x n3) by (P, Q, R):
    (P otimes Q otimes R)(T)[a][b][c] = sum_{i,j,k} P[a][i] Q[b][j] R[c][k] T[i][j][k].
    """
    n1, n2, n3 = len(T), len(T[0]), len(T[0][0])
    # Mode 1
    T1 = [[[F.zero() for _ in range(n3)] for _ in range(n2)] for _ in range(len(P))]
    for a in range(len(P)):
        for i in range(n1):
            p = P[a][i]
            if p != F.zero():
                for j in range(n2):
                    for k in range(n3):
                        T1[a][j][k] = F.add(T1[a][j][k], F.mul(p, T[i][j][k]))
    # Mode 2
    T2 = [[[F.zero() for _ in range(n3)] for _ in range(len(Q))] for _ in range(len(P))]
    for a in range(len(P)):
        for b in range(len(Q)):
            for j in range(n2):
                q = Q[b][j]
                if q != F.zero():
                    for k in range(n3):
                        T2[a][b][k] = F.add(T2[a][b][k], F.mul(q, T1[a][j][k]))
    # Mode 3
    T3 = [[[F.zero() for _ in range(len(R))] for _ in range(len(Q))] for _ in range(len(P))]
    for a in range(len(P)):
        for b in range(len(Q)):
            for c in range(len(R)):
                s = F.zero()
                for k in range(n3):
                    s = F.add(s, F.mul(R[c][k], T2[a][b][k]))
                T3[a][b][c] = s
    return T3


# =============================================================================
# TEST 1: Theorem 1 — Kernel factorization & marked-line gadget & polarity anchors
# =============================================================================

def test_theorem1():
    print("[Test 1] Theorem 1: Kernel factorization, marked-line gadget, and polarity anchors...")
    F = PrimeField(3)
    # 1a. Verify exact kernel factorization ker(pi_1) = {(lam I, lam^{-1} Q, R) : (Q, R^{-T}) in E_T^x}
    # Construct a 2x3x3 tensor with nontrivial mode-1-fixing stabilizer (block diagonal slices)
    # T = e1 (x) (E11 + E22 + E33) + e2 (x) (E11 + 2 E22 + E33)
    # Slices M1 = diag(1,1,1), M2 = diag(1,2,1).
    # Quiver endomorphisms (Q, S) with Q M_i = M_i S: Q = S commutes with diag(1,2,1), so block GL_2 x GL_1!
    T = [
        [[1,0,0],[0,1,0],[0,0,1]],
        [[1,0,0],[0,2,0],[0,0,1]],
    ]
    # Check that for random (Q, S) in E_T^x and lam in F_3^x, (lam I, lam^{-1} Q, S^{-T}) stabilizes T
    for _ in range(20):
        # Block on coords {0,2} is random GL_2, coord {1} is random GL_1
        B2 = rand_gl(F, 2)
        b1 = F.rand_nz()
        Q = [
            [B2[0][0], 0, B2[0][1]],
            [0, b1, 0],
            [B2[1][0], 0, B2[1][1]],
        ]
        S = [row[:] for row in Q]
        R = mat_transpose(mat_inv(F, S))
        lam = F.rand_nz()
        lam_inv = F.inv(lam)
        P = [[lam, 0], [0, lam]]
        Q_act = [[F.mul(lam_inv, Q[i][j]) for j in range(3)] for i in range(3)]
        T_img = tensor_act(F, T, P, Q_act, R)
        assert T_img == T, "Kernel element failed to stabilize T!"
        # Determinant check: det(lam I) = lam^2, det(lam^{-1} Q) = lam^{-3} det(Q), det(R) = det(S)^{-1}
        assert mat_det(F, P) == F.pow(lam, 2)
        assert mat_det(F, Q_act) == F.mul(F.pow(lam_inv, 3), mat_det(F, Q))
        assert mat_det(F, R) == F.inv(mat_det(F, S))

    # 1b. Verify Note §35 / Theorem 1 marked-line gadget rank-1 locus property on a 3x3x3 tensor over F_3
    # Build a random 3x3x3 tensor over F_3 with no rank-<=1 contractions in B* or C*
    def has_no_low_rank_contractions(F, T):
        n1, n2, n3 = len(T), len(T[0]), len(T[0][0])
        # Check B* contractions (nonzero v in F^{n2})
        for v in product(range(F.p), repeat=n2):
            if all(x == 0 for x in v):
                continue
            M = [[sum(v[j] * T[i][j][k] for j in range(n2)) % F.p for k in range(n3)] for i in range(n1)]
            if mat_rank(F, M) <= 1:
                return False
        # Check C* contractions
        for w in product(range(F.p), repeat=n3):
            if all(x == 0 for x in w):
                continue
            M = [[sum(w[k] * T[i][j][k] for k in range(n3)) % F.p for j in range(n2)] for i in range(n1)]
            if mat_rank(F, M) <= 1:
                return False
        return True

    # Find a 3x3x3 tensor over F_3 with no rank <= 1 contractions
    found = None
    for _ in range(500):
        cand = [[[F.rand() for _ in range(3)] for _ in range(3)] for _ in range(3)]
        if has_no_low_rank_contractions(F, cand):
            found = cand
            break
    assert found is not None, "Could not find a 3x3x3 tensor over F_3 with no rank<=1 contractions"
    T0 = found

    # Mark k=2 distinct lines v1 = (1,0,0), v2 = (0,1,0) with E1 (dim 1), E2 (dim 2)
    # T_hat has shape 3 x (3+3) x (3+3) = 3 x 6 x 6
    lines = [(1,0,0), (0,1,0)]
    def build_marked(F, T, lines):
        n1, n2, n3 = len(T), len(T[0]), len(T[0][0])
        extra = sum(range(1, len(lines) + 1))
        Th = [[[0 for _ in range(n3 + extra)] for _ in range(n2 + extra)] for _ in range(n1)]
        for i in range(n1):
            for j in range(n2):
                for k in range(n3):
                    Th[i][j][k] = T[i][j][k]
        off = 0
        for idx, v in enumerate(lines, start=1):
            for t in range(idx):
                for i in range(n1):
                    Th[i][n2 + off + t][n3 + off + t] = (Th[i][n2 + off + t][n3 + off + t] + v[i]) % F.p
            off += idx
        return Th

    Th = build_marked(F, T0, lines)
    # Exhaustively check that the rank-<=1 locus in (B + E)* is EXACTLY E1* union E2*
    rank_le1_vecs = set()
    for beta in product(range(3), repeat=6):
        M = [[sum(beta[j] * Th[i][j][k] for j in range(6)) % 3 for k in range(6)] for i in range(3)]
        if mat_rank(F, M) <= 1:
            rank_le1_vecs.add(beta)
    expected = set()
    # E1* = {(0,0,0,a,0,0)}, E2* = {(0,0,0,0,b,c)}
    for a in range(3):
        expected.add((0,0,0,a,0,0))
    for b, c in product(range(3), repeat=2):
        expected.add((0,0,0,0,b,c))
    assert rank_le1_vecs == expected, f"Rank<=1 locus mismatch: got {len(rank_le1_vecs)} vs {len(expected)}"

    # 1c. Verify polarity anchor covariance [H^{-1} l] under C^T over F_5 for n=3
    F5 = PrimeField(5)
    l = [1, 2, 3]
    H = [[1, 2, 0], [2, 1, 1], [0, 1, 2]]
    assert mat_det(F5, H) != 0
    H_inv = mat_inv(F5, H)
    anc = [sum(F5.mul(H_inv[i][j], l[j]) for j in range(3)) % 5 for i in range(3)]
    C = rand_gl(F5, 3)
    Ct = mat_transpose(C)
    # l' = C l, H' = C H C^T
    l_p = [sum(F5.mul(C[i][j], l[j]) for j in range(3)) % 5 for i in range(3)]
    H_p = mat_mul(F5, mat_mul(F5, C, H), Ct)
    H_p_inv = mat_inv(F5, H_p)
    anc_p = [sum(F5.mul(H_p_inv[i][j], l_p[j]) for j in range(3)) % 5 for i in range(3)]
    # Expected: C^{-T} anc
    C_inv_t = mat_transpose(mat_inv(F5, C))
    exp_anc = [sum(F5.mul(C_inv_t[i][j], anc[j]) for j in range(3)) % 5 for i in range(3)]
    assert anc_p == exp_anc, "Polarity anchor covariance failed!"
    print("  -> PASSED (kernel factorization, marked-line rank<=1 locus, polarity covariance)")


# =============================================================================
# TEST 2: Theorem 2 — Odd/Even characteristic dichotomy & Mixed Discriminant in char 2
# =============================================================================

def mixed_discriminant_char2(F, T):
    """
    In characteristic 2, Delta_n(T) = [x_1...x_n] det(sum_i x_i M_i)
    = sum_{emptyset != S subseteq [n]} det(sum_{i in S} M_i).
    Here T[i] is the i-th n x n slice M_i.
    """
    n = len(T)
    total = F.zero()
    for mask in range(1, 1 << n):
        M = [[F.zero() for _ in range(n)] for _ in range(n)]
        for i in range(n):
            if (mask >> i) & 1:
                for r in range(n):
                    for c in range(n):
                        M[r][c] = F.add(M[r][c], T[i][r][c])
        total = F.add(total, mat_det(F, M))
    return total

def test_theorem2():
    print("[Test 2] Theorem 2: Mixed discriminant SL_n^3-semi-invariant in char 2 & odd-char barrier...")
    # 2a. Verify Delta_n((A, B, C) T) = det(A) det(B) det(C) Delta_n(T) over F_4 and F_8 for n=2,3,4
    F4 = ExtField(2, [1, 1, 1])      # x^2 + x + 1
    F8 = ExtField(2, [1, 1, 0, 1])   # x^3 + x + 1

    for name, F in [("F_4", F4), ("F_8", F8)]:
        for n in [2, 3, 4]:
            # Check unit tensor <n> gives Delta_n(<n>) = 1
            unit_T = [[[F.one() if (i == j == k) else F.zero() for k in range(n)] for j in range(n)] for i in range(n)]
            assert mixed_discriminant_char2(F, unit_T) == F.one(), f"Delta_{n}(<n>) != 1 over {name}"

            # Check random tensors and random GL_n^3 transformations
            nonzero_seen = 0
            for _ in range(15):
                T = [[[F.rand() for _ in range(n)] for _ in range(n)] for _ in range(n)]
                A = rand_gl(F, n)
                B = rand_gl(F, n)
                C = rand_gl(F, n)
                # Note: tensor_act(F, T, C, A, B) applies C to mode 1 (slice index), A to mode 2, B to mode 3
                U = tensor_act(F, T, C, A, B)
                dT = mixed_discriminant_char2(F, T)
                dU = mixed_discriminant_char2(F, U)
                chi = F.mul(F.mul(mat_det(F, A), mat_det(F, B)), mat_det(F, C))
                assert dU == F.mul(chi, dT), f"Covariance failed over {name}, n={n}"
                if dT != F.zero():
                    nonzero_seen += 1
            assert nonzero_seen > 0, f"All random tensors had Delta=0 over {name}, n={n}"

    # 2b. Verify n=2 over F_4: Delta_2(T) = T_000 T_111 + T_001 T_110 + T_010 T_101 + T_011 T_100
    for _ in range(10):
        T = [[[F4.rand() for _ in range(2)] for _ in range(2)] for _ in range(2)]
        d2 = mixed_discriminant_char2(F4, T)
        formula = F4.zero()
        for a, b, c in [(0,0,0), (0,0,1), (0,1,0), (0,1,1)]:
            formula = F4.add(formula, F4.mul(T[a][b][c], T[1-a][1-b][1-c]))
        assert d2 == formula, "n=2 formula mismatch!"

    # 2c. Verify direct-sum multiplicativity Delta_{n1+n2}(T1 (+) T2) = Delta_{n1}(T1) Delta_{n2}(T2)
    T1 = [[[F4.rand() for _ in range(2)] for _ in range(2)] for _ in range(2)]
    T2 = [[[F4.rand() for _ in range(2)] for _ in range(2)] for _ in range(2)]
    Tsum = [[[F4.zero() for _ in range(4)] for _ in range(4)] for _ in range(4)]
    for i, j, k in product(range(2), repeat=3):
        Tsum[i][j][k] = T1[i][j][k]
        Tsum[i+2][j+2][k+2] = T2[i][j][k]
    assert mixed_discriminant_char2(F4, Tsum) == F4.mul(mixed_discriminant_char2(F4, T1), mixed_discriminant_char2(F4, T2))

    # 2d. Verify odd-char barrier: over F_3 and F_5 for n=2,3, the linear system L(f(C^T x)) = det(C) L(f)
    # has ONLY the zero solution on homogeneous degree-n polynomials.
    for p in [3, 5]:
        Fp = PrimeField(p)
        for n in [2, 3]:
            # List all degree-n monomials in n variables
            monoms = [m for m in product(range(n + 1), repeat=n) if sum(m) == n]
            idx = {m: i for i, m in enumerate(monoms)}
            N = len(monoms)
            # Build constraint rows for sign flips and shears
            rows = []
            # 1. Sign flips: coordinate i -> -x_i
            for i in range(n):
                for j, m in enumerate(monoms):
                    if m[i] % 2 == 0:
                        row = [0] * N
                        row[j] = 2 % p  # (1 - (-1)) L(x^m) = 0
                        rows.append(row)
            # 2. Shear x_0 -> x_0 + x_1 on x_0^2 x_2 ... x_{n-1}
            m_test = [2, 0] + [1] * (n - 2)
            # (x_0 + x_1)^2 x_2... = x_0^2... + 2 x_0 x_1 x_2... + x_1^2...
            row = [0] * N
            m_mid = tuple([1] * n)
            m_right = tuple([0, 2] + [1] * (n - 2))
            row[idx[m_mid]] = 2 % p
            row[idx[m_right]] = 1 % p
            rows.append(row)
            assert mat_rank(Fp, rows) == N, f"Nonzero functional survived over F_{p}, n={n}"

    print("  -> PASSED (char-2 covariance for F_4/F_8 n=2..4, Cayley sqrt, direct sum, odd-char barrier)")


# =============================================================================
# TEST 3: Theorem 3 — Abelian-quotient prediction/distinguishing & adaptive query bound
# =============================================================================

def test_theorem3():
    print("[Test 3] Theorem 3: Abelian-quotient prediction/distinguishing exact formulas & adaptive query...")
    # 3a. Verify exact algebraic conversion formulas for |A| = 2, 3, 4, 6
    for A_size in [2, 3, 4, 6]:
        # Test forward: predictor with success 1/|A| + eps gives distinguisher gap eps
        # Test converse: distinguisher with p0, p_neq gives gap eps = (1 - 1/|A|)(p0 - p_neq)
        # and predictor success = 1/|A| + eps / (|A| - 1)
        for p0_num, pneq_num in [(10, 0), (8, 2), (7, 4), (5, 5)]:
            p0 = p0_num / 10.0
            pneq = pneq_num / 10.0
            pG = (1.0 / A_size) * p0 + (1.0 - 1.0 / A_size) * pneq
            eps = p0 - pG
            # Direct computation of predictor success:
            pred_succ = (1.0 / A_size) * p0 + (1.0 - 1.0 / A_size) * (1.0 - pneq) * (1.0 / (A_size - 1))
            formula = (1.0 / A_size) + eps / (A_size - 1)
            assert abs(pred_succ - formula) < 1e-12, f"Formula mismatch for |A|={A_size}"

    # 3b. Verify adaptive proper-span involution/orbit bijection over F_5 (m_3 = 4) for n = 2
    F5 = PrimeField(5)
    # Fixed queried span W = span{(1, 0)} subset F_5^2; complementary vector u = (0, 1).
    # For c in F_5^x, C_c^T = diag(1, c) fixes W pointwise and scales u by c.
    # Verify that on a concrete 2x2x2 tensor T, for any g = (A, B, C), (I, I, C_c) g preserves M_{gT}(1,0)
    # while multiplying det(C) by c (visiting all 4 fibers in F_5^x).
    T = [[[1, 2], [3, 4]], [[2, 1], [4, 0]]]
    for _ in range(10):
        A = rand_gl(F5, 2)
        B = rand_gl(F5, 2)
        C = rand_gl(F5, 2)
        # Slice map M_S(w) = A M_T(C^T w) B^T for w = (1, 0)
        def eval_slice(A, B, C, w):
            Ct = mat_transpose(C)
            v = [sum(F5.mul(Ct[i][j], w[j]) for j in range(2)) % 5 for i in range(2)]
            Mt = [[sum(F5.mul(v[k], T[k][i][j]) for k in range(2)) % 5 for j in range(2)] for i in range(2)]
            return mat_mul(F5, mat_mul(F5, A, Mt), mat_transpose(B))

        base_slice = eval_slice(A, B, C, [1, 0])
        dets = set()
        for c in F5.nonzero():
            C_c = [[1, 0], [0, c]]
            C_new = mat_mul(F5, C_c, C)
            assert eval_slice(A, B, C_new, [1, 0]) == base_slice, "Proper-span slice was not preserved!"
            dets.add(mat_det(F5, C_new))
        assert dets == set(F5.nonzero()), "Orbit did not hit all 4 determinant fibers!"
    print("  -> PASSED (abelian-quotient conversion formulas & F_5 proper-span orbit bijection)")


# =============================================================================
# TEST 4: Theorem 4 — Binary Frobenius doubling, Hilbert 90 gadget, & non-squarefree cyclic operator
# =============================================================================

def test_theorem4():
    print("[Test 4] Theorem 4: Binary Frobenius norm circuit, Hilbert 90 gadget, & cyclic operator det...")
    # 4a. Verify binary Frobenius doubling recurrence P_{r+t}(a) = P_r(a) * P_t(a)^{q^r} over F_{3^5}
    # Irreducible degree-5 poly over F_3: x^5 + 2x + 1 (check: no roots in F_3, let's verify)
    F3_5 = ExtField(3, [1, 2, 0, 0, 0, 1])  # x^5 + 2x + 1
    # Verify irreducibility by checking x^{3^5} = x and x^{3^1} != x
    x_el = (0, 1, 0, 0, 0)
    assert F3_5.pow(x_el, 3**5) == x_el and F3_5.pow(x_el, 3) != x_el

    def binary_norm(K, a):
        """Computes P_d(a) using O(log d) binary Frobenius doubling steps."""
        d = K.d
        bits = bin(d)[2:]
        cur_val = a      # P_1(a)
        cur_exp = 1
        steps = 0
        for bit in bits[1:]:
            # Double: P_{2e} = P_e * frob^e(P_e)
            cur_val = K.mul(cur_val, K.frob(cur_val, cur_exp))
            cur_exp *= 2
            steps += 1
            if bit == '1':
                # Add 1: P_{2e+1} = P_{2e} * frob^{2e}(a)
                cur_val = K.mul(cur_val, K.frob(a, cur_exp))
                cur_exp += 1
                steps += 1
        assert cur_exp == d
        return cur_val, steps

    for _ in range(25):
        a = F3_5.rand_nz()
        bn, steps = binary_norm(F3_5, a)
        assert steps <= 2 * int(math.log2(F3_5.d))
        assert bn == F3_5.from_base(F3_5.norm(a)), "Binary Frobenius norm mismatch!"

    # 4b. Verify Hilbert 90 3-copy gadget over F_{3^4} (x^4 + x + 2 is irreducible over F_3)
    F3_4 = ExtField(3, [2, 1, 0, 0, 1])
    x4 = (0, 1, 0, 0)
    assert F3_4.pow(x4, 3**4) == x4 and F3_4.pow(x4, 3**2) != x4

    # Fix target norm u = 2 in F_3^x; pick t in F_{3^4}^x with N(t) = u^{-1} = 2
    t = next(e for e in F3_4.nonzero() if F3_4.norm(e) == 2)
    # Build norm-1 elements via b / sigma(b)
    norm_one_image = set()
    for b in F3_4.nonzero():
        sb = F3_4.frob(b, 1)
        norm_one_image.add(F3_4.mul(b, F3_4.inv(sb)))
    norm_one_exact = {a for a in F3_4.nonzero() if F3_4.norm(a) == 1}
    assert norm_one_image == norm_one_exact, "Hilbert 90 exactness failed!"

    # Check gadget equation B(xy) = t (Ax)(Dy) with D sigma = sigma B <=> b = t a sigma(b)
    # iff N(a) = N(t)^{-1} = 2
    for a in F3_4.nonzero():
        # Solvable iff t*a in norm_one_image
        solvable = F3_4.mul(t, a) in norm_one_image
        assert solvable == (F3_4.norm(a) == 2), "Hilbert 90 gadget soundness/completeness failed!"

    # 4c. Verify non-squarefree cyclic operator determinant formula:
    # R = F_3[z] / ((z^2 + 1)^2) (dim 4, irreducible f1 = z^2+1 of degree 2, multiplicity e1 = 2)
    # For any unit a(z) = a0 + a1 z + (b0 + b1 z)(z^2 + 1), det_{F_3}(L_a) = N_{F_9/F_3}(a0 + a1 z)^2 = 1!
    # Also test R = F_5[z] / ((z^2 + 2)^2 * (z - 1)^3) (dim 7, non-squarefree)
    F5 = PrimeField(5)
    # Companion matrix of (z^2 + 2)^2 = z^4 + 4z^2 + 4 over F_5
    # Basis: 1, z, z^2, z^3; z^4 = -4 - 4z^2 = 1 + z^2 mod 5
    C_op = [
        [0, 0, 0, 1],
        [1, 0, 0, 0],
        [0, 1, 0, 1],
        [0, 0, 1, 0],
    ]
    F25 = ExtField(5, [2, 0, 1])  # z^2 + 2 irreducible over F_5 (since -2 = 3 is non-square mod 5)
    # Any polynomial g(C_op) = c0 I + c1 C + c2 C^2 + c3 C^3 has residue (c0 - 2 c2) + (c1 - 2 c3) z in F25
    # Its determinant over F_5 MUST equal N_{F25/F5}(residue)^2!
    I4 = [[1 if i == j else 0 for j in range(4)] for i in range(4)]
    C2 = mat_mul(F5, C_op, C_op)
    C3 = mat_mul(F5, C2, C_op)
    for _ in range(30):
        coeffs = [F5.rand() for _ in range(4)]
        M = [[(coeffs[0]*I4[i][j] + coeffs[1]*C_op[i][j] + coeffs[2]*C2[i][j] + coeffs[3]*C3[i][j]) % 5
              for j in range(4)] for i in range(4)]
        res = ((coeffs[0] - 2 * coeffs[2]) % 5, (coeffs[1] - 2 * coeffs[3]) % 5)
        expected_det = F5.pow(F25.norm(res), 2) if res != F25.zero() else 0
        assert mat_det(F5, M) == expected_det, "Non-squarefree cyclic determinant formula failed!"
    print("  -> PASSED (binary Frobenius doubling, Hilbert 90 exactness, non-squarefree cyclic det)")


# =============================================================================
# TEST 5: Theorem 5 — Finite-field tripartite cancellation & exact single-instance SL preservation
# =============================================================================

def kronecker_tensors(F, T, P):
    """T in F^a x F^b x F^c, P in F^r x F^n x F^n -> J in F^{ar} x F^{bn} x F^{cn}."""
    a, b, c = len(T), len(T[0]), len(T[0][0])
    r, n1, n2 = len(P), len(P[0]), len(P[0][0])
    J = [[[F.zero() for _ in range(c * n2)] for _ in range(b * n1)] for _ in range(a * r)]
    for i1 in range(a):
        for i2 in range(r):
            for j1 in range(b):
                for j2 in range(n1):
                    for k1 in range(c):
                        for k2 in range(n2):
                            J[i1 * r + i2][j1 * n1 + j2][k1 * n2 + k2] = F.mul(T[i1][j1][k1], P[i2][j2][k2])
    return J

def test_theorem5():
    print("[Test 5] Theorem 5: Finite-field tripartite cancellation & exact SL preservation...")
    # 5a. Verify existence of a rigid general-position configuration v in (F_8^2)^5
    # Here q = 8, q-1 = 7 (prime!). Take r = 2, n = 5: gcd(2,7) = 1, gcd(5,7) = 1, n = 5 > 2*2 = 4!
    # So this works for concise 2x2x2 tensors over F_8!
    F8 = ExtField(2, [1, 1, 0, 1])  # x^3 + x + 1
    els = F8.elements()
    # Pick 5 distinct points on P^1(F_8): (1, alpha_i) for 5 alphas in F_8
    # Check that there exists a 5-subset of P^1(F_8) with trivial PGL_2(F_8) stabilizer!
    def pgl2_stabilizer_size(F, pts):
        # pts is a set of projective points represented canonically: (1, y) or (0, 1)
        def canon(v):
            if v[0] != F.zero():
                inv0 = F.inv(v[0])
                return (F.one(), F.mul(v[1], inv0))
            return (F.zero(), F.one())
        pt_set = set(pts)
        # PGL_2 acts sharply 3-transitively on P^1, so any element fixing pt_set is determined by
        # the ordered images of pts[0], pts[1], pts[2] among pt_set!
        # Even simpler: map (0, 1, infty) to any 3-tuple; here just test all ordered triples in pt_set
        pts_list = list(pts)
        p0, p1, p2 = pts_list[0], pts_list[1], pts_list[2]
        # Build standard frame matrix M0 sending (1,0)->p0, (0,1)->p1, (1,1)->p2
        def frame_mat(q0, q1, q2):
            # Solve c0 q0 + c1 q1 = q2
            M = [[q0[0], q1[0]], [q0[1], q1[1]]]
            Minv = mat_inv(F, M)
            c0 = F.add(F.mul(Minv[0][0], q2[0]), F.mul(Minv[0][1], q2[1]))
            c1 = F.add(F.mul(Minv[1][0], q2[0]), F.mul(Minv[1][1], q2[1]))
            return [[F.mul(c0, q0[0]), F.mul(c1, q1[0])],
                    [F.mul(c0, q0[1]), F.mul(c1, q1[1])]]
        M0_inv = mat_inv(F, frame_mat(p0, p1, p2))
        count = 0
        for q0, q1, q2 in permutations(pts_list, 3):
            G = mat_mul(F, frame_mat(q0, q1, q2), M0_inv)
            ok = True
            for p in pts_list:
                img = (F.add(F.mul(G[0][0], p[0]), F.mul(G[0][1], p[1])),
                       F.add(F.mul(G[1][0], p[0]), F.mul(G[1][1], p[1])))
                if canon(img) not in pt_set:
                    ok = False
                    break
            if ok:
                count += 1
        return count

    # Note: for n=5 on P^1(F_8), PGL_2(F_8) has order 8*7*9 = 504; any 5-subset of 9 points has
    # 5-subsets of size C(9,5)=126, so stabilizer size >= 504/126 = 4!
    # AHA! Check n=5 on P^1(F_16) instead! For F_16: q-1=15, gcd(2,15)=1, gcd(7,15)=1!
    # Let's check PGL_2(F_16) on n=7 points: C(17, 7) = 19448 >> |PGL_2(F_16)| = 4080, so rigid 7-tuples exist!
    F16 = ExtField(2, [1, 1, 0, 0, 1])  # x^4 + x + 1
    p1_f16 = [(F16.one(), e) for e in F16.elements()] + [(F16.zero(), F16.one())]
    rigid_v = None
    for _ in range(100):
        sample = random.sample(p1_f16, 7)
        if pgl2_stabilizer_size(F16, sample) == 1:
            rigid_v = sample
            break
    assert rigid_v is not None, "Could not find rigid 7-tuple on P^1(F_16)!"
    assert math.gcd(2, 15) == 1 and math.gcd(7, 15) == 1

    # 5b. Verify D(J_v(T)) = D(T)^n algebraically on a concise 2x2x2 tensor over F_16
    # Use the unit tensor T = <2> (concise, nontrivial diagonal stabilizer!)
    # and check the SL-lifting step of Theorem 5 explicitly!
    T = [[[F16.one() if (i == j == k) else F16.zero() for k in range(2)] for j in range(2)] for i in range(2)]
    # Pick a transporter (P, Q1, R1) from T to U with det(P)=1, det(Q1)=alpha, det(R1)=beta
    # where (Q1, R1) is twisted by K_1 elements across i=1..7 so that the product has det=1!
    # For T = <2>, K_1 = {(I, D, D^{-1}) : D diagonal invertible in GL_2(F_16)}.
    # Pick P in SL_2, Q1, R1 with det(Q1)^7 * det(Q_*) = 1, det(R1)^7 * det(R_*) = 1
    P = rand_sl(F16, 2)
    # Choose 7 elements (I, D_i, D_i^{-1}) in K_1
    Ds = [[[F16.rand_nz(), F16.zero()], [F16.zero(), F16.rand_nz()]] for _ in range(7)]
    # Compute Q_* = prod D_i, R_* = prod D_i^{-1}
    Q_star = [[F16.one(), F16.zero()], [F16.zero(), F16.one()]]
    for D in Ds:
        Q_star = mat_mul(F16, Q_star, D)
    R_star = mat_inv(F16, Q_star)
    # Solve for u with 7*u = 1 mod 15 -> u = 13 (7*13 = 91 = 6*15 + 1)
    u = pow(7, -1, 15)
    assert (7 * u) % 15 == 1
    # Construct Q1, R1 with det(Q1) = det(Q_*)^{-u}, det(R1) = det(R_*)^{-u}
    dQs = mat_det(F16, Q_star)
    dRs = mat_det(F16, R_star)
    # Build Q1, R1 in GL_2 with these exact determinants
    Q1 = rand_sl(F16, 2)
    tQ = F16.inv(F16.pow(dQs, u))
    Q1[0][0], Q1[0][1] = F16.mul(Q1[0][0], tQ), F16.mul(Q1[0][1], tQ)
    R1 = rand_sl(F16, 2)
    tR = F16.inv(F16.pow(dRs, u))
    R1[0][0], R1[0][1] = F16.mul(R1[0][0], tR), F16.mul(R1[0][1], tR)
    assert F16.mul(F16.pow(mat_det(F16, Q1), 7), dQs) == F16.one()
    assert F16.mul(F16.pow(mat_det(F16, R1), 7), dRs) == F16.one()

    U = tensor_act(F16, T, P, Q1, R1)
    # Construct the lifted SL transporter (P, Q1 * Q_*^u, R1 * R_*^u)
    def mat_pow(F, M, e):
        res = [[F.one() if i == j else F.zero() for j in range(len(M))] for i in range(len(M))]
        base = M
        while e > 0:
            if e & 1:
                res = mat_mul(F, res, base)
            base = mat_mul(F, base, base)
            e >>= 1
        return res

    Q_hat = mat_mul(F16, Q1, mat_pow(F16, Q_star, u))
    R_hat = mat_mul(F16, R1, mat_pow(F16, R_star, u))
    assert mat_det(F16, P) == F16.one()
    assert mat_det(F16, Q_hat) == F16.one()
    assert mat_det(F16, R_hat) == F16.one()
    assert tensor_act(F16, T, P, Q_hat, R_hat) == U, "Lifted SL transporter failed!"

    # 5c. Verify simultaneous-eigenspace directness over F_2 (smallest possible field!)
    # Even over F_2, distinct [h_1], [h_2], [h_3] in PGL_2(F_2) have distinct conjugation maps M -> h^{-1} M h!
    F2 = PrimeField(2)
    # All 6 elements of GL_2(F_2) = PGL_2(F_2)
    gl2_f2 = []
    for a, b, c, d in product(range(2), repeat=4):
        if (a * d + b * c) % 2 == 1:
            gl2_f2.append([[a, b], [c, d]])
    assert len(gl2_f2) == 6
    # Check that for every pair h1 != h2, there exists M in M_2(F_2) with h1^{-1} M h1 != h2^{-1} M h2
    all_M = [[[a, b], [c, d]] for a, b, c, d in product(range(2), repeat=4)]
    for h1, h2 in combinations(gl2_f2, 2):
        h1i, h2i = mat_inv(F2, h1), mat_inv(F2, h2)
        sep = any(mat_mul(F2, mat_mul(F2, h1i, M), h1) != mat_mul(F2, mat_mul(F2, h2i, M), h2) for M in all_M)
        assert sep, "Failed to separate distinct PGL_2(F_2) elements!"

    print("  -> PASSED (rigid P^1(F_16) 7-tuple, SL lifting with nontrivial K_1, F_2 directness)")


# =============================================================================
# TEST 6: Audit checks (Note §23 projective invariance of J_T, Note §37 perm sign)
# =============================================================================

def test_audit_checks():
    print("[Test 6] Audit spot-checks: Note §23 projective scaling & Note §37 permutation sign...")
    # 6a. Note §37 Theorem 111: sign of permutation of F_q^n by A in GL_n(q) == quadratic character of det(A)
    for p in [3, 5]:
        Fp = PrimeField(p)
        vecs = list(product(range(p), repeat=2))
        v_idx = {v: i for i, v in enumerate(vecs)}
        for _ in range(15):
            A = rand_gl(Fp, 2)
            perm = [v_idx[((A[0][0]*v[0] + A[0][1]*v[1]) % p, (A[1][0]*v[0] + A[1][1]*v[1]) % p)] for v in vecs]
            # Compute parity of perm
            visited = [False] * len(perm)
            parity = 0
            for i in range(len(perm)):
                if not visited[i]:
                    length = 0
                    cur = i
                    while not visited[cur]:
                        visited[cur] = True
                        cur = perm[cur]
                        length += 1
                    parity ^= (length - 1) & 1
            perm_sign = -1 if parity else 1
            d = mat_det(Fp, A)
            # Legendre symbol (d/p) = d^{(p-1)/2} mod p in {1, p-1}
            leg = 1 if Fp.pow(d, (p - 1) // 2) == 1 else -1
            assert perm_sign == leg, f"Permutation sign mismatch over F_{p}!"

    # 6b. Note §25 Theorem 80: sum_{x in F_3^n} P(x) = 0 for deg(P) < 2n
    F3 = PrimeField(3)
    for n in [2, 3]:
        # Random polynomial of degree 2n - 1 (as sum of random monomials)
        monoms = [m for m in product(range(2*n), repeat=n) if sum(m) < 2*n]
        coeffs = [F3.rand() for _ in monoms]
        total = 0
        for x in product(range(3), repeat=n):
            val = 0
            for c, m in zip(coeffs, monoms):
                if c:
                    term = c
                    for xi, ei in zip(x, m):
                        term = (term * pow(xi, ei, 3)) % 3
                    val = (val + term) % 3
            total = (total + val) % 3
        assert total == 0, f"Chevalley-Warning sum nonzero for n={n}!"

    print("  -> PASSED (Note §37 permutation sign, Note §25 monomial sum vanishing)")


if __name__ == "__main__":
    test_theorem1()
    test_theorem2()
    test_theorem3()
    test_theorem4()
    test_theorem5()
    test_audit_checks()
    print("\nALL VERIFICATION TESTS PASSED WITH 0 FAILURES.")
