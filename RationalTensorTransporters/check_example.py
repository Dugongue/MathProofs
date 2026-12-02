"""Check an explicit 40 x 40 x 40 rational tensor Hasse counterexample."""

from itertools import permutations, product


LEFT = ((-3, 5), (-11, 7))
RIGHT = ((-7, 3), (-5, 22))
EXPECTED = (frozenset({3, 5}), frozenset({7, 11}),
            frozenset({3, 7}), frozenset({5, 11}))


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def prime_divisors(n):
    n = abs(n)
    factors = set()
    divisor = 2
    while divisor * divisor <= n:
        while n % divisor == 0:
            factors.add(divisor)
            n //= divisor
        divisor += 1
    if n > 1:
        factors.add(n)
    return factors


def valuation_unit(n, p):
    valuation = 0
    while n % p == 0:
        valuation += 1
        n //= p
    return valuation, n


def legendre_parity(unit, p):
    return int(pow(unit % p, (p - 1) // 2, p) != 1)


def ramification(a, b):
    places = {"real"} if a < 0 and b < 0 else set()
    for p in prime_divisors(2 * a * b):
        i, u = valuation_unit(a, p)
        j, v = valuation_unit(b, p)
        if p == 2:
            parity = (
                ((u - 1) // 2) * ((v - 1) // 2)
                + i * ((v * v - 1) // 8)
                + j * ((u * u - 1) // 8)
            )
        else:
            parity = (
                i * j * ((p - 1) // 2)
                + j * legendre_parity(u, p)
                + i * legendre_parity(v, p)
            )
        if parity % 2:
            places.add(p)
    return frozenset(places)


def quaternion_basis_product(parameters, x, y):
    # Basis is 1, i, j, ij; encode the two exponents as bits.
    a, b = parameters
    x_i, x_j = x & 1, x >> 1
    y_i, y_j = y & 1, y >> 1
    coefficient = (-1) ** (x_j * y_i) * a ** (x_i * y_i) * b ** (x_j * y_j)
    return x ^ y, coefficient


def multiplication_table(parameters):
    # The diagonal blocks are D_i. Off the diagonal, use the vector basis
    # of D_i tensor D_j with left action on the first factor and right
    # action on the second. The product of two off-diagonal terms is zero.
    basis = [(i, j, x, y) for i, j in product(range(2), repeat=2)
             for x in range(4) for y in range(1 if i == j else 4)]
    index = {vector: i for i, vector in enumerate(basis)}

    def entry(left, right):
        i, j, x, y = left
        k, l, z, w = right
        if j != k or (i != j and k != l):
            return None
        if i == j:
            output, coefficient = quaternion_basis_product(parameters[i], x, z)
            return index[(i, l, output, w)], coefficient
        output, coefficient = quaternion_basis_product(parameters[j], y, z)
        return index[(i, j, x, output)], coefficient

    return basis, [[entry(x, y) for y in basis] for x in basis]


def scale(coefficient, term):
    if term is None:
        return None
    return term[0], coefficient * term[1]


def rank_mod_prime(rows, prime):
    echelon = {}
    for row in rows:
        for column in range(len(row)):
            coefficient = row[column] % prime
            if not coefficient:
                continue
            if column in echelon:
                row = [a - coefficient * b for a, b in zip(row, echelon[column])]
            else:
                inverse = pow(coefficient, -1, prime)
                echelon[column] = [(a * inverse) % prime for a in row]
                break
    return len(echelon)


def center_equations(table):
    size = len(table)
    for right in range(size):
        equations = [[0] * size for _ in range(size)]
        for left in range(size):
            for sign, term in [(1, table[left][right]), (-1, table[right][left])]:
                if term is not None:
                    output, coefficient = term
                    equations[output][left] += sign * coefficient
        yield from equations


def check_table(parameters):
    basis, table = multiplication_table(parameters)
    size = len(basis)
    check(size == 40, "Unexpected tensor dimension")
    unit_terms = [basis.index((0, 0, 0, 0)), basis.index((1, 1, 0, 0))]
    radical = {k for k, (i, j, _, _) in enumerate(basis) if i != j}
    for x in range(size):
        for side in ([table[u][x] for u in unit_terms],
                     [table[x][u] for u in unit_terms]):
            check([term for term in side if term is not None] == [(x, 1)],
                  "Unit check failed")

    for x, y in product(range(size), repeat=2):
        xy = table[x][y]
        if x in radical and y in radical:
            check(xy is None, "Off-diagonal ideal has nonzero square")
        if xy is not None and (x in radical or y in radical):
            check(xy[0] in radical, "Off-diagonal space is not a two-sided ideal")
        for z in range(size):
            yz = table[y][z]
            lhs = None if xy is None else scale(xy[1], table[xy[0]][z])
            rhs = None if yz is None else scale(yz[1], table[x][yz[0]])
            check(lhs == rhs, "Associativity failed on a basis triple")

    # The unit lies in the center, so rank modulo 101 equal to 39 pins
    # down the rank over Q and shows that the center has dimension one.
    check(rank_mod_prime(center_equations(table), 101) == 39,
          "Center check did not establish indecomposability")


def main():
    actual = tuple(ramification(*parameters) for parameters in LEFT + RIGHT)
    check(actual == EXPECTED, "Hilbert-symbol calculation changed")
    left, right = actual[:2], actual[2:]
    places = sorted(set().union(*actual))
    candidates = list(permutations(range(2)))
    for p in places:
        check(any(all((p in left[i]) == (p in right[sigma[i]]) for i in range(2))
                  for sigma in candidates), "A local center match is missing")
    check(not any(all(left[i] == right[sigma[i]] for i in range(2))
                  for sigma in candidates), "A global center match exists")
    for parameters in (LEFT, RIGHT):
        check_table(parameters)
    print("Verified ramification sets:", [sorted(r) for r in actual])
    print("Each place admits a center match; neither permutation works globally.")
    print("Both 40 x 40 x 40 multiplication tensors passed unit, associativity,")
    print("square-zero ideal, and one-dimensional-center checks.")


if __name__ == "__main__":
    main()
