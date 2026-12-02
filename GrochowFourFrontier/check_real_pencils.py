"""Finite exact controls for the cyclic-bridge construction.

No packages are needed. The proof in RealPencils.md is independent of these
checks, which test regular invariants, both kernel filtrations, and infinity.
"""


def trim(a, p):
    result = [x % p for x in a]
    while result and result[-1] == 0:
        result.pop()
    return result


def mul(a, b, p):
    if not a or not b:
        return []
    result = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            result[i + j] += x * y
    return trim(result, p)


def quotrem(a, b, p):
    a, b = trim(a, p), trim(b, p)
    assert b
    quotient = [0] * max(0, len(a) - len(b) + 1)
    for i in range(len(quotient) - 1, -1, -1):
        h = a[i + len(b) - 1] * pow(b[-1], -1, p) % p
        quotient[i] = h
        for j, y in enumerate(b):
            a[i + j] = (a[i + j] - h * y) % p
    return trim(quotient, p), trim(a, p)


def power(a, k, p):
    result = [1]
    for _ in range(k):
        result = mul(result, a, p)
    return result


def monomial(degree):
    if degree is None:
        return []
    return [0] * degree + [1]


def rank(rows, p):
    a = [row.copy() for row in rows]
    if not a:
        return 0
    pivot_row = 0
    for j in range(len(a[0])):
        pivot = next((i for i in range(pivot_row, len(a)) if a[i][j] % p), None)
        if pivot is None:
            continue
        a[pivot_row], a[pivot] = a[pivot], a[pivot_row]
        item = a[pivot_row]
        unit = pow(item[j] % p, -1, p)
        for row in a[pivot_row + 1 :]:
            factor = row[j] * unit % p
            if factor:
                for k in range(j, len(row)):
                    row[k] = (row[k] - factor * item[k]) % p
        pivot_row += 1
        if pivot_row == len(a):
            break
    return pivot_row


def bridge(f, g1, g2, sigma, left_powers, tau, right_powers, p):
    """Build the coefficient matrices of M_1 from (8)."""
    f = trim(f, p)
    s = len(f) - 1
    m = s + sum(tau) + sum(sigma) + len(sigma)
    n = s + sum(tau) + len(tau) + sum(sigma)
    a, b = ([[0] * n for _ in range(m)] for _ in range(2))

    for i in range(s):
        b[i][i] = 1
        if i + 1 < s:
            a[i + 1][i] = -1
        a[i][s - 1] += f[i]

    r, c = s, s
    right_starts = []
    for j, size in enumerate(tau):
        right_starts.append(c)
        for d in range(size):
            b[r + d][c + d] = 1
            a[r + d][c + d + 1] = -1
        if s:
            u_poly = mul(g2, monomial(right_powers[j]), p)
            _, u_rem = quotrem(u_poly, f, p)
            for i, entry in enumerate(u_rem):
                a[i][c] = entry
        r += size
        c += size + 1

    left_starts = []
    for i, size in enumerate(sigma):
        left_starts.append(r)
        for d in range(size):
            b[r + d][c + d] = 1
            a[r + d + 1][c + d] = -1
        if s:
            v_poly = mul(g1, monomial(left_powers[i]), p)
            for j in range(s):
                _, v_rem = quotrem(mul(monomial(j), v_poly, p), f, p)
                if len(v_rem) == s:
                    a[r][j] = -v_rem[-1]
        r += size + 1
        c += size
    assert (r, c) == (m, n)

    factors = mul(g1, g2, p)
    for i, row in enumerate(left_starts):
        for j, col in enumerate(right_starts):
            t1, t2 = monomial(left_powers[i]), monomial(right_powers[j])
            quotient, _ = quotrem(mul(factors, mul(t1, t2, p), p), f, p)
            for d, value in enumerate(quotient):
                if d == sigma[i] + tau[j] + 1:
                    b[row + sigma[i]][col + tau[j]] += value
                else:
                    u = min(sigma[i], d)
                    v = d - u
                    assert 0 <= v <= tau[j]
                    a[row + u][col + v] += value
    return a, b


def kernel_dimension(a, b, h, p, modulus=None):
    m, n = len(a), len(a[0])
    cols = h + 1
    num_blocks = cols if modulus else cols + 1
    matrix = [[0] * (cols * n) for _ in range(num_blocks * m)]
    for j in range(cols):
        if modulus:
            _, shifted = quotrem(monomial(j + 1), modulus, p)
        else:
            shifted = monomial(j + 1)
        for row in range(m):
            for col in range(n):
                matrix[j * m + row][j * n + col] += a[row][col]
                for i, coeff in enumerate(shifted):
                    matrix[i * m + row][j * n + col] += b[row][col] * coeff
    return cols * n - rank(matrix, p)


def order(poly, prime, p):
    val = 0
    while len(poly) >= len(prime):
        quotient, rem = quotrem(poly, prime, p)
        if rem:
            break
        val += 1
        poly = quotient
    return val


def check_case(p, f, g1, g2, sigma, u, tau, v, left_indices, right_indices):
    a, b = bridge(f, g1, g2, sigma, u, tau, v, p)
    m, n = len(a), len(a[0])
    r = len(f) - 1 + sum(sigma) + sum(tau) + 1
    assert rank(b, p) == r, "infinite eigenvalue or unexpected leading rank"
    at, bt = list(map(list, zip(*a))), list(map(list, zip(*b)))
    for h in range(8):
        right = sum(max(0, h + 1 - i) for i in right_indices)
        left = sum(max(0, h + 1 - i) for i in left_indices)
        assert kernel_dimension(a, b, h, p) == right
        assert kernel_dimension(at, bt, h, p) == left
    for q in ([0, 1], [-1, 1], [1, 1], [1, 0, 1]):
        degree = len(q) - 1
        exponents = (order(g1, q, p), order(g2, q, p))
        for t in range(1, 4):
            expected = degree * ((n - r) * t + sum(min(t, j) for j in exponents))
            total = t * degree
            assert kernel_dimension(a, b, total - 1, p, power(q, t, p)) == expected


def main():
    triples = 0
    for p in (3, 7, 11):
        quad = [1, 0, 1]
        z = [0, 1]
        check_case(p, quad, [1], z, (0, 0), (0, 1), (0, 0), (0, 1), (1,), (1,))
        check_case(p, mul(quad, [-1, 1], p), quad, mul(quad, z, p),
                   (0, 2), (0, 2), (1, 2), (0, 1), (2,), (2,))
        check_case(p, [1], [1], z, (0, 0), (0, None), (1, 1), (0, 1), (0,), (2,))
        f = power(mul(quad, z, p), 2, p)
        g = mul(power(quad, 2, p), z, p)
        check_case(p, f, g, g, (3, 5), (0, 2), (0, 1), (0, 1), (5,), (1,))
        triples += 4
    print(f"{triples} exact bridge controls passed over F3, F7 and F11.")


if __name__ == "__main__":
    main()
