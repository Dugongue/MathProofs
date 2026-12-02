"""Independent finite controls for the bridge and quartic estimates."""
from itertools import combinations, product
from random import Random


def require(condition, message):
    if not condition:
        raise ValueError(message)


def matmul(left, right, prime):
    return tuple(tuple(sum(x*y for x, y in zip(row, col, strict=True)) % prime
                       for col in zip(*right)) for row in left)


def matrices(rows, columns, prime):
    for entries in product(range(prime), repeat=rows * columns):
        yield tuple(entries[i:i + columns] for i in range(0, len(entries), columns))


def rank_f2(matrix):
    independent = []
    for entries in matrix:
        row = sum(x << j for j, x in enumerate(entries))
        for other in independent:
            row = min(row, row ^ other)
        if row:
            independent.append(row)
            independent.sort(reverse=True)
    return len(independent)


def left_partial(matrix):
    columns = tuple(zip(*matrix))
    return all(z == 0 for _, _, z in columns) or all(x == y for x, y, _ in columns)


def right_partial(matrix):
    return all(y == 0 for _, y, _ in matrix) or all(x == z for x, _, z in matrix)


def check_bridge():
    left = [m for m in matrices(3, 2, 2) if left_partial(m)]
    right = [m for m in matrices(2, 3, 2) if right_partial(m)]
    image = {matmul(u, v, 2) for u, v in product(left, right)}
    observed = set()
    for tensor in matrices(3, 3, 2):
        if rank_f2(tensor) > 2:
            continue
        column_maps = (tuple(tuple(row[i] for i in indices) + (0,) * (2 - len(indices))
                             for row in tensor)
                       for size in (1, 2) for indices in combinations(range(3), size))
        row_maps = (tuple(tensor[i] for i in indices) + ((0, 0, 0),) * (2 - len(indices))
                    for size in (1, 2) for indices in combinations(range(3), size))
        if all(map(left_partial, column_maps)) and all(map(right_partial, row_maps)):
            observed.add(tensor)
    require(observed == image, "A coordinate bridge test differs from exact composition")
    return len(image)


def evaluate_triangle_split(prime, copy1, copy2, center, outer):
    exact = {}
    split = {}
    for output in product(range(2), repeat=5):
        i0, i1, i2, i3, i4 = output
        original_sum = 0
        split_sum = 0
        for a, b, c, d, e, f in product(range(2), repeat=6):
            factor = outer[0][i1][a][b] * outer[1][i2][b][c]
            factor *= outer[2][i3][d][e] * outer[3][i4][e][f]
            absorbed = sum(center[i0][u][v] * copy1[a][c][u] * copy2[d][f][v]
                           for u, v in product(range(4), repeat=2)) % prime
            original_sum += factor * absorbed
            for u, v in product(range(4), repeat=2):
                split_sum += factor * copy1[a][c][u] * copy2[d][f][v] * center[i0][u][v]
        exact[output] = original_sum % prime
        split[output] = split_sum % prime
    require(exact == split, "Articulation splitting changed an exact tensor output")


def check_articulation():
    generator = Random(7643)
    checked = 0
    for prime in (2, 3, 5):
        for _ in range(4):
            def field_element():
                return generator.randrange(prime)
            copies = [[[tuple(field_element() for _ in range(4)) for _ in range(2)]
                       for _ in range(2)] for _ in range(2)]
            center = [[[field_element() for _ in range(4)] for _ in range(4)]
                      for _ in range(2)]
            outer = [[[[field_element() for _ in range(2)] for _ in range(2)]
                      for _ in range(2)] for _ in range(4)]
            evaluate_triangle_split(prime, *copies, center, outer)
            checked += 1
    return checked


def check_quartic_sos():
    generator = Random(121)
    checked = 0
    for rows, columns in product(range(1, 8), repeat=2):
        matrix = [[(generator.randrange(-8, 9), generator.randrange(-8, 9))
                   for _ in range(columns)] for _ in range(rows)]
        norms = [sum(a*a+b*b for a, b in row) for row in matrix]
        off_diagonal = []
        for i, j in combinations(range(rows), 2):
            pairs = tuple(zip(matrix[i], matrix[j], strict=True))
            real = sum(a*c+b*d for (a, b), (c, d) in pairs)
            imag = sum(b*c-a*d for (a, b), (c, d) in pairs)
            off_diagonal.append(real*real + imag*imag)
        quartic = sum(x*x for x in norms) + 2*sum(off_diagonal)
        diagonal_variance = sum((x-y)**2 for x, y in combinations(norms, 2))
        require(rows*quartic - sum(norms)**2 ==
                diagonal_variance + 2*rows*sum(off_diagonal),
                "The quartic sum-of-squares expansion differed")
        checked += 1
    return checked


if __name__ == "__main__":
    print(f"Bridge criterion: all 512 binary 3-by-3 tensors, {check_bridge()} in the image")
    print(f"Articulation absorption: {check_articulation()} exact split networks")
    print(f"Quartic sum of squares: {check_quartic_sos()} Gaussian-integer matrix checks")
