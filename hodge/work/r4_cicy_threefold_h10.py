"""
Round 4 — Slot 3 Symbolic Verification Script:
Complete Intersection Threefolds X^3 in (P^1)^m, mu(F_{X^3}), Sing({F=0}),
Signed-Variable Squaring Gates with c_{ijk} > 0, and Fourfold X^4 in (P^2)^m No-Go.
"""
import sympy as sp
from itertools import combinations, permutations


def permanent(mat):
    n = len(mat)
    if n == 0:
        return sp.Integer(1)
    total = sp.Integer(0)
    for p in permutations(range(n)):
        prod = sp.Integer(1)
        for i in range(n):
            prod *= mat[i][p[i]]
        total += prod
    return total


def cicy_cubic_data(D_mat):
    k = len(D_mat)
    m = len(D_mat[0])
    assert k == m - 3
    xs = sp.symbols(f'x1:{m+1}')
    vs = sp.symbols(f'v1:{m+1}')
    F = sp.Integer(0)
    c = {}
    for i, j, l in combinations(range(m), 3):
        cols = [col for col in range(m) if col not in (i, j, l)]
        sub = [[D_mat[r][col] for col in cols] for r in range(k)]
        val = permanent(sub)
        assert val > 0, f"Expected strictly positive c_{i}{j}{l}, got {val}"
        c[(i, j, l)] = val
        F += 6 * val * xs[i] * xs[j] * xs[l]
    grad = [sp.diff(F, x) / 6 for x in xs]  # = (1/6) dF/dx_i = sum_{j<k} c_{ijk} x_j x_k
    dF = sum(vs[r] * grad[r] for r in range(m))
    H = sp.hessian(dF, xs)  # = (1/6) Hess(d_v F)
    return xs, vs, F, grad, H, c


def check_m4():
    print("=== 1. CICY Threefold X^3 in (P^1)^4 ===")
    d1, d2, d3, d4 = sp.symbols('d1 d2 d3 d4', positive=True)
    xs, vs, F, grad, H, c = cicy_cubic_data([[d1, d2, d3, d4]])
    # Rescaled rank-2 direction v = (d1, -d2, 0, 0)
    H_r2 = H.subs({vs[0]: d1, vs[1]: -d2, vs[2]: 0, vs[3]: 0})
    r = H_r2.rank()
    print(f"Generic (d1,d2,d3,d4) rank at v=(d1,-d2,0,0): {r}")
    assert r == 2

    # Verify Sing(F=0) = {e_1, e_2, e_3, e_4} for d=(1,1,1,1)
    xs1, vs1, F1, grad1, H1, _ = cicy_cubic_data([[1, 1, 1, 1]])
    for idx in range(4):
        other = [x for i, x in enumerate(xs1) if i != idx]
        gb = list(sp.groebner([g.subs(xs1[idx], 1) for g in grad1], *other, order='grevlex'))
        assert gb == other, f"Unexpected Sing on chart {idx+1}: {gb}"
    print("m=4 Sing(F=0) = {e_1, e_2, e_3, e_4} verified on all 4 charts.")

    # Signed-variable squaring gate despite c_{ijk} > 0
    a, z = sp.symbols('a z')
    eq1 = grad1[0].subs({xs1[1]: a, xs1[2]: 1 - a, xs1[3]: z})
    assert sp.expand(eq1 - (z - a**2 + a)) == 0
    print("m=4 Signed-variable squaring gate with c_{ijk}=1>0: q_1(x) = z - a^2 + a verified.")


def check_m5():
    print("\n=== 2. CICY Threefold X^3 in (P^1)^5 (Breaking Blowup Obstruction mu <= 2) ===")
    D5 = [[1, 1, 1, 1, 1], [1, 2, 3, 5, 7]]
    xs, vs, F, grad, H, c = cicy_cubic_data(D5)
    print(f"All 10 triple intersections c_ijk > 0: min={min(c.values())}, max={max(c.values())}")

    # Full rank 5 and Lorentzian signature (1, 4) at ample v = (1,1,1,1,1)
    H_amp = H.subs({v: 1 for v in vs})
    assert H_amp.rank() == 5
    eigs = [complex(e).real for e in H_amp.eigenvals().keys()]
    pos = sum(1 for e in eigs if e > 1e-9)
    neg = sum(1 for e in eigs if e < -1e-9)
    print(f"Ample v=(1,1,1,1,1): rank = {H_amp.rank()}, signature = ({pos}, {neg})")
    assert (pos, neg) == (1, 4)

    # Prove mu(F) >= 3 over C via Groebner basis [1] of 3x3 minors on all 5 affine charts
    minors3 = []
    for rows in combinations(range(5), 3):
        for cols in combinations(range(5), 3):
            if rows <= cols:
                m3 = sp.expand(H[list(rows), list(cols)].det())
                if m3 != 0:
                    minors3.append(m3)
    for idx in range(5):
        other = [v for i, v in enumerate(vs) if i != idx]
        gb = list(sp.groebner([m.subs(vs[idx], 1) for m in minors3], *other, order='grevlex'))
        assert gb == [1], f"Expected GB=[1] on chart v_{idx+1}=1, got {gb}"
    print("PROVED OVER C: 3x3 minors GB = [1] on all 5 charts => mu(F_{X^3}) >= 3!")

    # Verify Sing(F=0) = {e_1, ..., e_5} on all 5 charts
    for idx in range(5):
        other = [x for i, x in enumerate(xs) if i != idx]
        gb = list(sp.groebner([g.subs(xs[idx], 1) for g in grad], *other, order='grevlex'))
        assert gb == other, f"Unexpected Sing on chart {idx+1}: {gb}"
    print("PROVED OVER C: Sing(F=0) = {e_1,...,e_5} (dim 0) on all 5 charts!")

    # Check symmetric m=5 still has mu=2
    xs_s, vs_s, F_s, grad_s, H_s, _ = cicy_cubic_data([[1, 1, 1, 1, 1], [1, 1, 1, 1, 1]])
    r_sym = H_s.subs({vs_s[0]: 1, vs_s[1]: -1, vs_s[2]: 0, vs_s[3]: 0, vs_s[4]: 0}).rank()
    print(f"Symmetric m=5 rank at (1,-1,0,0,0): {r_sym} (mu = 2)")
    assert r_sym == 2

    # Check degenerate block-structured positive D5_deg = [[1,1,1,1,1],[1,1,2,2,2]]
    xs_d, vs_d, F_d, grad_d, H_d, _ = cicy_cubic_data([[1, 1, 1, 1, 1], [1, 1, 2, 2, 2]])
    for idx in range(5):
        other = [x for i, x in enumerate(xs_d) if i != idx]
        gb = list(sp.groebner([g.subs(xs_d[idx], 1) for g in grad_d], *other, order='grevlex'))
        assert gb == other, f"Unexpected Sing for degenerate D on chart {idx+1}: {gb}"
    print("Degenerate block-positive m=5 D=[[1,1,1,1,1],[1,1,2,2,2]]: Sing(F=0) still dim 0 ({e_1..e_5})!")


def check_symmetric_decidability():
    print("\n=== 3. Exact Algebraic Identities for Symmetric X^3_{(1,...,1)} in (P^1)^m ===")
    for m in (4, 5, 6):
        xs = sp.symbols(f'x1:{m+1}')
        ys = sp.symbols(f'y1:{m+1}')
        e1 = sum(xs)
        e2 = sum(xs[i] * xs[j] for i, j in combinations(range(m), 2))
        alphas = [sum(xs[j] * xs[k] for j, k in combinations(range(m), 2) if j != i and k != i) for i in range(m)]
        # Identity 1: sum(alphas) == (m-2) * e2
        assert sp.expand(sum(alphas) - (m - 2) * e2) == 0
        # Identity 2: x_i^2 - e1*x_i + (e2 - alpha_i) == 0
        for i in range(m):
            assert sp.expand(xs[i]**2 - e1 * xs[i] + e2 - alphas[i]) == 0
        # Identity 3 (D1 cup D2): (2 x_i - X)(2 y_i - Y) == X*Y + 2*(beta_i - B)
        X = sum(xs)
        Y = sum(ys)
        B = sum(xs[j] * ys[k] for j in range(m) for k in range(m) if j != k)
        betas = [sum(xs[j] * ys[k] for j in range(m) for k in range(m) if j != k and j != i and k != i) for i in range(m)]
        assert sp.expand(sum(betas) - (m - 2) * B) == 0
        for i in range(m):
            assert sp.expand((2 * xs[i] - X) * (2 * ys[i] - Y) - (X * Y + 2 * (betas[i] - B))) == 0
        print(f"m={m}: D^2 and D1 cup D2 exact decoupling identities verified.")


def check_m6_ample_signature():
    print("\n=== 4. CICY Threefold X^3 in (P^1)^6 Ample Signature ===")
    D6 = [[1, 1, 1, 1, 1, 1], [1, 2, 3, 4, 5, 6], [1, 4, 9, 16, 25, 36]]
    xs, vs, F, grad, H, c = cicy_cubic_data(D6)
    H_amp = H.subs({v: 1 for v in vs})
    assert H_amp.rank() == 6
    # Use Sylvester / numeric eigenvalues via Matrix.evalf
    import mpmath
    M_num = mpmath.matrix([[float(H_amp[i, j]) for j in range(6)] for i in range(6)])
    eigs = [float(e.real) for e in mpmath.eigsy(M_num, eigvals_only=True)]
    pos = sum(1 for e in eigs if e > 1e-6)
    neg = sum(1 for e in eigs if e < -1e-6)
    print(f"m=6 Ample v=(1,1,1,1,1,1): rank = {H_amp.rank()}, signature = ({pos}, {neg})")
    assert (pos, neg) == (1, 5)


def check_fourfold_nogo():
    print("\n=== 5. Fourfold X^4 in (P^2)^m Lefschetz Injectivity & Decision Algorithm ===")
    # For X^4 in (P^2)^m, H^4((P^2)^m, Z) -> H^4(X^4, Z) is injective by Lefschetz (dim X^4 = 4).
    # Hence D1 cup D2 = alpha reduces to x_i*y_i = alpha_ii and x_i*y_j + x_j*y_i = alpha_ij.
    def solve_d1_d2_fourfold(m, alpha_diag, alpha_off):
        """Exact decision algorithm for x_i y_i = alpha_diag[i], x_i y_j + x_j y_i = alpha_off[(i,j)]."""
        def divisors(n):
            n = abs(n)
            res = []
            for d in range(1, int(n**0.5) + 1):
                if n % d == 0:
                    res.extend([d, -d])
                    if d * d != n:
                        res.extend([n // d, -(n // d)])
            return res

        def verify(x, y):
            for i in range(m):
                if x[i] * y[i] != alpha_diag[i]:
                    return False
            for i in range(m):
                for j in range(i + 1, m):
                    if x[i] * y[j] + x[j] * y[i] != alpha_off[(i, j)]:
                        return False
            return True

        # Case 1: Some alpha_diag[i0] != 0
        nz = [i for i in range(m) if alpha_diag[i] != 0]
        if nz:
            i0 = nz[0]
            for xi0 in divisors(alpha_diag[i0]):
                yi0 = alpha_diag[i0] // xi0
                # For every other j: if alpha_diag[j] != 0, x_j y_j = alpha_diag[j] & x_i0 y_j + y_i0 x_j = alpha_off
                # => (y_i0 x_j)^2 - alpha_off*(y_i0 x_j) + alpha_diag[i0]*alpha_diag[j] = 0
                cands_per_j = {}
                possible = True
                for j in range(m):
                    if j == i0:
                        cands_per_j[j] = [(xi0, yi0)]
                        continue
                    a_ij = alpha_off[(min(i0, j), max(i0, j))]
                    if alpha_diag[j] == 0:
                        cands = []
                        if a_ij % xi0 == 0:
                            cands.append((0, a_ij // xi0))
                        if a_ij % yi0 == 0:
                            cands.append((a_ij // yi0, 0))
                        cands = list(set(cands))
                    else:
                        disc = a_ij**2 - 4 * alpha_diag[i0] * alpha_diag[j]
                        cands = []
                        if disc >= 0:
                            s = int(sp.sqrt(disc))
                            if s * s == disc:
                                for sign in (1, -1):
                                    num = a_ij + sign * s
                                    if num % (2 * yi0) == 0:
                                        xj = num // (2 * yi0)
                                        if xj != 0 and alpha_diag[j] % xj == 0:
                                            yj = alpha_diag[j] // xj
                                            if xi0 * yj + yi0 * xj == a_ij:
                                                cands.append((xj, yj))
                                cands = list(set(cands))
                    if not cands:
                        possible = False
                        break
                    cands_per_j[j] = cands
                if not possible:
                    continue
                # Backtrack over at most 2^m choices
                from itertools import product
                for combo in product(*(cands_per_j[j] for j in range(m))):
                    x = [p[0] for p in combo]
                    y = [p[1] for p in combo]
                    if verify(x, y):
                        return (x, y)
            return None
        else:
            # Case 2: All alpha_diag[i] == 0 => partition into I_x (y_i=0) and I_y (x_j=0)
            from itertools import product
            for mask in product((0, 1), repeat=m):
                Ix = [i for i in range(m) if mask[i] == 0]
                Iy = [i for i in range(m) if mask[i] == 1]
                # Check within-block zeros
                ok = True
                for i, j in combinations(Ix, 2):
                    if alpha_off[(i, j)] != 0:
                        ok = False
                        break
                if not ok:
                    continue
                for i, j in combinations(Iy, 2):
                    if alpha_off[(i, j)] != 0:
                        ok = False
                        break
                if not ok:
                    continue
                # Cross block: x_i * y_j = alpha_off[(min(i,j), max(i,j))]
                nz_pair = None
                for i in Ix:
                    for j in Iy:
                        val = alpha_off[(min(i, j), max(i, j))]
                        if val != 0:
                            nz_pair = (i, j, val)
                            break
                    if nz_pair:
                        break
                if nz_pair is None:
                    return ([0] * m, [0] * m)
                i0, j0, v0 = nz_pair
                for xi0 in divisors(v0):
                    x = [0] * m
                    y = [0] * m
                    x[i0] = xi0
                    good = True
                    for j in Iy:
                        val = alpha_off[(min(i0, j), max(i0, j))]
                        if val % xi0 != 0:
                            good = False
                            break
                        y[j] = val // xi0
                    if not good or y[j0] == 0:
                        continue
                    for i in Ix:
                        val = alpha_off[(min(i, j0), max(i, j0))]
                        if val % y[j0] != 0:
                            good = False
                            break
                        x[i] = val // y[j0]
                    if good and verify(x, y):
                        return (x, y)
            return None

    # Test Case 1 (solvable & unsolvable): construct from x=[2, -5, 0], y=[3, 2, 5]
    x_true, y_true = [2, -5, 0], [3, 2, 5]
    a_diag = [x_true[i] * y_true[i] for i in range(3)]
    a_off = {(i, j): x_true[i] * y_true[j] + x_true[j] * y_true[i] for i, j in combinations(range(3), 2)}
    sol1 = solve_d1_d2_fourfold(3, a_diag, a_off)
    assert sol1 is not None
    print("Fourfold Case 1 (alpha_ii != 0) solvable test passed:", sol1)
    a_off_bad = dict(a_off)
    a_off_bad[(1, 2)] += 1
    sol1_no = solve_d1_d2_fourfold(3, a_diag, a_off_bad)
    assert sol1_no is None
    print("Fourfold Case 1 unsolvable test passed.")

    # Test Case 2 (all alpha_ii == 0, rank-1 cross block)
    sol2 = solve_d1_d2_fourfold(3, [0, 0, 0], {(0, 1): 0, (0, 2): 12, (1, 2): -18})
    assert sol2 is not None
    print("Fourfold Case 2 (all alpha_ii == 0) solvable test passed:", sol2)
    sol2_no = solve_d1_d2_fourfold(3, [0, 0, 0], {(0, 1): 1, (0, 2): 12, (1, 2): -18})
    assert sol2_no is None
    print("Fourfold Case 2 unsolvable test passed.")


if __name__ == "__main__":
    check_m4()
    check_m5()
    check_symmetric_decidability()
    check_m6_ample_signature()
    check_fourfold_nogo()
    print("\nALL ROUND 4 SLOT 3 SYMPY VERIFICATIONS PASSED (EXIT 0).")
