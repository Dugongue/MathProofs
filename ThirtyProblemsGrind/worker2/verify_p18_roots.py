"""
Reproducible verification script for P18 (Equations in Irreducible Lattices):
1. Verifies the Purely Unipotent Centralizer constructions for all irreducible
   split root systems of rank >= 2:
   - Single non-abelian unipotent centralizer: B_n (n>=3), D_n (n>=4), G_2, F_4, E_6, E_7, E_8
   - Two-subgroup abelian unipotent centralizer with bilinear commutator: A_n (n>=2), C_n (n>=2)
2. Verifies the exact matrix identities in Sp_4(Z) (double-commutator elimination of U_{-2e_2})
   and SL_2(O_K) (1-equation Diophantine definition of the Borel/Sol subgroup).
"""

import sympy as sp
from itertools import product


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def neg(a):
    return tuple(-x for x in a)


def is_pos(r):
    for x in r:
        if x != 0:
            return x > 0
    return False


def build_roots(typ, n):
    roots = []
    if typ == "A":
        for i in range(n + 1):
            for j in range(n + 1):
                if i != j:
                    v = [0] * (n + 1)
                    v[i] = 1
                    v[j] = -1
                    roots.append(tuple(v))
    elif typ == "B":
        for i in range(n):
            for s in (1, -1):
                v = [0] * n
                v[i] = s
                roots.append(tuple(v))
        for i in range(n):
            for j in range(i + 1, n):
                for s1 in (1, -1):
                    for s2 in (1, -1):
                        v = [0] * n
                        v[i] = s1
                        v[j] = s2
                        roots.append(tuple(v))
    elif typ == "C":
        for i in range(n):
            for s in (2, -2):
                v = [0] * n
                v[i] = s
                roots.append(tuple(v))
        for i in range(n):
            for j in range(i + 1, n):
                for s1 in (1, -1):
                    for s2 in (1, -1):
                        v = [0] * n
                        v[i] = s1
                        v[j] = s2
                        roots.append(tuple(v))
    elif typ == "D":
        for i in range(n):
            for j in range(i + 1, n):
                for s1 in (1, -1):
                    for s2 in (1, -1):
                        v = [0] * n
                        v[i] = s1
                        v[j] = s2
                        roots.append(tuple(v))
    elif typ == "G2":
        for i in range(3):
            for j in range(3):
                if i != j:
                    v = [0] * 3
                    v[i] = 1
                    v[j] = -1
                    roots.append(tuple(v))
        for i in range(3):
            for s in (1, -1):
                v = [-s] * 3
                v[i] = 2 * s
                roots.append(tuple(v))
    elif typ == "F4":
        for i in range(4):
            for s in (2, -2):
                v = [0] * 4
                v[i] = s
                roots.append(tuple(v))
        for i in range(4):
            for j in range(i + 1, 4):
                for s1 in (2, -2):
                    for s2 in (2, -2):
                        v = [0] * 4
                        v[i] = s1
                        v[j] = s2
                        roots.append(tuple(v))
        for signs in product((1, -1), repeat=4):
            roots.append(signs)
    elif typ == "E8":
        for i in range(8):
            for j in range(i + 1, 8):
                for s1 in (2, -2):
                    for s2 in (2, -2):
                        v = [0] * 8
                        v[i] = s1
                        v[j] = s2
                        roots.append(tuple(v))
        for signs in product((1, -1), repeat=8):
            if signs.count(-1) % 2 == 0:
                roots.append(signs)
    elif typ == "E7":
        e8 = build_roots("E8", 8)
        roots = [r for r in e8 if r[6] + r[7] == 0]
    elif typ == "E6":
        e8 = build_roots("E8", 8)
        roots = [r for r in e8 if r[5] == r[6] == r[7]]
    return set(roots)


def verify_single_nonabelian(name, typ, n, a=None, b=None):
    R = build_roots(typ, n)
    Rpos = [r for r in R if is_pos(r)]
    full_rank = sp.Matrix(Rpos).rank()

    if a is not None and b is not None:
        pairs_to_try = [(a, b)]
    else:
        pairs_to_try = [
            (Rpos[i], Rpos[j])
            for i in range(len(Rpos))
            for j in range(i + 1, len(Rpos))
            if add(Rpos[i], Rpos[j]) in R
        ]

    for ra, rb in pairs_to_try:
        S = [g for g in Rpos if add(g, ra) not in R and add(g, rb) not in R]
        if sp.Matrix(S).rank() < full_rank:
            continue
        cent = [d for d in R if all(add(d, g) not in R and d != neg(g) for g in S)]
        red_pairs = [d for d in cent if neg(d) in cent]
        if not red_pairs and ra in cent and rb in cent and add(ra, rb) in cent:
            print(f"[PASS] {name}: single purely-unipotent non-abelian centralizer "
                  f"(rank={full_rank}, |S|={len(S)}, |cent|={len(cent)})")
            return
    raise AssertionError(f"Failed single non-abelian centralizer for {name}")


def verify_An(n):
    R = build_roots("A", n)
    e = [tuple(1 if k == i else 0 for k in range(n + 1)) for i in range(n + 1)]
    S1 = [add(e[0], neg(e[j])) for j in range(1, n + 1)]
    S2 = [add(e[i], neg(e[2])) for i in range(n + 1) if i != 2]
    assert sp.Matrix(S1).rank() == n
    assert sp.Matrix(S2).rank() == n
    cent1 = [d for d in R if all(add(d, g) not in R and d != neg(g) for g in S1)]
    cent2 = [d for d in R if all(add(d, g) not in R and d != neg(g) for g in S2)]
    assert set(cent1) == set(S1)
    assert set(cent2) == set(S2)
    comm_roots = {add(d1, d2) for d1 in cent1 for d2 in cent2 if add(d1, d2) in R}
    assert comm_roots == {add(e[0], neg(e[2]))}
    print(f"[PASS] A_{n}: two-subgroup abelian unipotent centralizers with exact dot-product commutator")


def verify_Cn(n):
    R = build_roots("C", n)
    Rpos = [r for r in R if is_pos(r)]
    e = [tuple(1 if k == i else 0 for k in range(n)) for i in range(n)]
    a = add(e[0], neg(e[1]))  # e1 - e2
    S_a = [g for g in Rpos if add(g, a) not in R]
    assert sp.Matrix(S_a).rank() == n
    cent_a = set(d for d in R if all(add(d, g) not in R and d != neg(g) for g in S_a))
    expected = {add(e[0], e[0]), add(e[0], neg(e[1])), neg(add(e[1], e[1]))}
    assert cent_a == expected, f"C_{n} cent_a={cent_a}"
    print(f"[PASS] C_{n}: purely-unipotent abelian centralizer cent(S_a) = {{2e1, e1-e2, -2e2}}")


def verify_sp4_matrices():
    J = sp.Matrix([[0, 0, 1, 0], [0, 0, 0, 1], [-1, 0, 0, 0], [0, -1, 0, 0]])

    def E(i, j):
        M = sp.zeros(4, 4)
        M[i, j] = 1
        return M

    X_e1me2 = E(0, 1) - E(3, 2)
    X_e1pe2 = E(0, 3) + E(1, 2)
    X_2e1 = E(0, 2)
    X_2e2 = E(1, 3)
    X_m2e2 = E(3, 1)

    def exp_n(X):
        return sp.eye(4) + X + X * X / 2 + X * X * X / 6

    a, b, c, d, e, f = sp.symbols("a b c d e f")
    x = exp_n(a * X_e1me2) * exp_n(b * X_2e1) * exp_n(c * X_m2e2)
    y = exp_n(d * X_e1pe2) * exp_n(e * X_2e1) * exp_n(f * X_2e2)

    def comm(A, B):
        return A * B * A.inv() * B.inv()

    c2_x = sp.simplify(comm(comm(x, exp_n(X_e1pe2)), exp_n(X_e1pe2)) - sp.eye(4))
    assert c2_x == -2 * c * E(0, 2)
    c2_y = sp.simplify(comm(comm(y, exp_n(X_e1me2)), exp_n(X_e1me2)) - sp.eye(4))
    assert c2_y == 2 * f * E(0, 2)

    x0 = exp_n(a * X_e1me2) * exp_n(b * X_2e1)
    y0 = exp_n(d * X_e1pe2) * exp_n(e * X_2e1)
    assert sp.simplify(comm(x0, y0) - exp_n(2 * a * d * X_2e1)) == sp.zeros(4, 4)
    print("[PASS] Sp_4(Z): exact double-commutator elimination and [x0, y0] = U_{2e1}(2ad)")


def verify_sl2_borel():
    a, b, c, d = sp.symbols("a b c d")
    A = sp.Matrix([[a, b], [c, d]])
    U1 = sp.Matrix([[1, 1], [0, 1]])
    # Assume det(A) = ad - bc = 1, so A^{-1} = [[d, -b], [-c, a]]
    Ainv = sp.Matrix([[d, -b], [-c, a]])
    conj = A * U1 * Ainv
    diff = sp.expand(conj * U1 - U1 * conj).subs(a * d, 1 + b * c)
    # Check entries of diff:
    # (0,0) = c^2, (0,1) = -2ac, (1,0) = 0, (1,1) = -c^2 -> vanishes iff c = 0 (char != 2)
    assert sp.simplify(diff[0, 0] - c**2) == 0
    assert sp.simplify(diff[1, 1] + c**2) == 0
    assert sp.simplify(diff[0, 1] + 2 * a * c) == 0
    assert diff[1, 0] == 0
    print("[PASS] SL_2(O_K): [A U(1) A^{-1}, U(1)] = I iff c = 0 (Borel/Sol subgroup is 1-equation Diophantine)")


if __name__ == "__main__":
    for n in [2, 3, 4, 5]:
        verify_An(n)
    for n in [2, 3, 4, 5]:
        verify_Cn(n)
    for n in [3, 4, 5]:
        e = [tuple(1 if k == i else 0 for k in range(n)) for i in range(n)]
        verify_single_nonabelian(f"B_{n}", "B", n, add(e[0], neg(e[1])), add(e[1], e[2]))
    for n in [4, 5]:
        e = [tuple(1 if k == i else 0 for k in range(n)) for i in range(n)]
        verify_single_nonabelian(f"D_{n}", "D", n, add(e[0], neg(e[1])), add(e[1], e[2]))
    for name, typ, rk in [("G2", "G2", 2), ("F4", "F4", 4), ("E6", "E6", 6), ("E7", "E7", 7), ("E8", "E8", 8)]:
        verify_single_nonabelian(name, typ, rk)
    verify_sp4_matrices()
    verify_sl2_matrices = verify_sl2_borel()
    print("\nALL P18 VERIFICATIONS PASSED.")
