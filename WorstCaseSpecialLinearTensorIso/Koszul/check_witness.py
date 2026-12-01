from itertools import combinations, product


def witness(s, c):
    """Each column lists the (V coordinate, W coordinate, coefficient) entries."""
    for i in range(2 * s):
        corner = [(s + 1 + i, 2, 1)] if i < s else []
        yield [(i, 0, 1), (i + 1, 1, 1), *corner]
    for j in range(s):
        yield [(s + 1 + j, 1, -1), (j, 2, 1)]
    for offset in range(3, c, 2):
        for i in range(2 * s):
            yield [(i, offset, 1), (i + 1, offset + 1, 1)]


def koszul_columns(s, c, prime):
    b = 2 * s + 1
    row_index = {
        (i, j, w): row
        for row, ((i, j), w) in enumerate(product(combinations(range(b), 2), range(c)))
    }
    for terms in witness(s, c):
        for x in range(b):
            column = {}
            for v, w, coeff in terms:
                if v != x:
                    row = row_index[min(v, x), max(v, x), w]
                    column[row] = (coeff if v < x else -coeff) % prime
            yield column


def sparse_rank(columns, prime):
    pivots = {}
    for column in columns:
        while column:
            row = min(column)
            lead = column[row]
            if row not in pivots:
                inverse = pow(lead, -1, prime)
                pivots[row] = {i: a * inverse % prime for i, a in column.items()}
                break
            for i, a in pivots[row].items():
                value = (column.get(i, 0) - lead * a) % prime
                if value:
                    column[i] = value
                else:
                    column.pop(i, None)
    return len(pivots)


if __name__ == "__main__":
    tests = 0
    largest = 0
    for s, c, prime in product(range(1, 9), (3, 5, 7), (3, 5, 7)):
        size = s * c * (2 * s + 1)
        rank = sparse_rank(koszul_columns(s, c, prime), prime)
        assert rank == size, (s, c, prime, rank, size)
        tests += 1
        largest = max(largest, size)
    print(f"Verified {tests} explicit Koszul witnesses. Largest matrix side: {largest}.")
