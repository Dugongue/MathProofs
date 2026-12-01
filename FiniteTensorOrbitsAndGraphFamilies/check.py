"""Exact small-field checks of weighted rank coefficients and their pivots."""

from itertools import combinations, permutations, product


def determinant(matrix, p):
    n = len(matrix)
    value = 0
    for perm in permutations(range(n)):
        inversions = sum(a > b for a, b in combinations(perm, 2))
        term = 1
        for i, j in enumerate(perm):
            term *= matrix[i][j]
        value += (-1)**inversions * term
    return value % p


def rank(matrix, p):
    rows = [list(row) for row in matrix]
    pivot_row = 0
    for column in range(len(rows[0])):
        pivot = next((i for i in range(pivot_row, len(rows)) if rows[i][column]), None)
        if pivot is None:
            continue
        rows[pivot_row], rows[pivot] = rows[pivot], rows[pivot_row]
        inverse = pow(rows[pivot_row][column], -1, p)
        rows[pivot_row] = [x * inverse % p for x in rows[pivot_row]]
        for i in range(pivot_row + 1, len(rows)):
            coefficient = rows[i][column]
            rows[i] = [(x - coefficient*y) % p for x, y in zip(rows[i], rows[pivot_row])]
        pivot_row += 1
    return pivot_row


def test_weighted_minors():
    total = 0
    for p, a, b in ((2, 3, 3), (3, 2, 3)):
        weight = b*(b+1)//2 + 1
        for values in product(range(p), repeat=a*b):
            matrix = [values[i*b:(i+1)*b] for i in range(a)]
            r = rank(matrix, p)
            for j in range(1, min(a,b)+1):
                coefficients = {}
                terms = []
                for rows in combinations(range(a), j):
                    for cols in combinations(range(b), j):
                        minor = determinant([[matrix[i][k] for k in cols] for i in rows], p)
                        if minor:
                            exponent = weight*(sum(rows)+j) + sum(cols)+j
                            coefficients[exponent] = (
                                coefficients.get(exponent, 0) + minor**2
                            ) % p
                            terms.append(exponent)
                assert any(coefficients.values()) == (r >= j)
                if terms:
                    assert terms.count(min(terms)) == 1
                total += 1
    return total


def test_modular_section():
    matrices = [(a,b,c,d) for a,b,c,d in product(range(2), repeat=4)]
    group = [mat for mat in matrices if (mat[0]*mat[3] - mat[1]*mat[2]) % 2]

    def mul(x, y):
        a,b,c,d = x
        e,f,g,h = y
        return ((a*e+b*g)%2, (a*f+b*h)%2, (c*e+d*g)%2, (c*f+d*h)%2)

    def inverse(x):
        a,b,c,d = x
        return (d,b,c,a)

    def section_det(x):
        a,b,c,d = x
        section = [[0]*4 for _ in range(4)]
        # Coefficients of det[wu,v] times det[u,v]^2.
        for i,j,cij in ((0,1,a),(1,1,b),(0,0,c),(1,0,d)):
            for r,s in ((0,2),(2,0)):
                section[i+r][j+s] ^= cij
        return determinant(section, 2)

    for mat in matrices:
        for g in group:
            assert section_det(mul(mul(g,mat),inverse(g))) == section_det(mat)
    assert section_det((0,0,0,0)) == 0
    assert section_det((1,0,0,1)) == 1
    return len(matrices)*len(group)


if __name__ == "__main__":
    print(f"PASS: {test_weighted_minors()} weighted-minor cases and "
          f"{test_modular_section()} modular conjugation cases.")
