"""Replay the polar stabilizer calculation for the three quadratic (6,3) classes.

The representatives are F^3_1, F^3_2, and F^3_3 from Appendix A.2 of
Polujan and Pott, On design-theoretic aspects of Boolean and vectorial bent
functions, https://arxiv.org/abs/2003.12308. Requires Python 3 only.
"""

from itertools import product


DIMENSION = 6
POLAR_DIMENSION = 3
VECTOR_COUNT = 1 << DIMENSION
BASIS = [1 << i for i in range(DIMENSION)]
QUADRATIC_REPRESENTATIVES = (
    ("14 25 36", "15 16 24 25 34", "14 15 24 25 26 35"),
    ("14 25 36", "15 16 24 25 34", "12 14 15 24 25 26 35"),
    ("14 25 36", "15 16 24 25 34", "13 14 26 45"),
)
EXPECTED = ((10584, 63), (168, 56), (63, 63))


def polar_values(representative):
    forms = [
        [(int(a) - 1, int(b) - 1) for a, b in form.split()]
        for form in representative
    ]
    result = []
    for x in range(VECTOR_COUNT):
        row = []
        for y in range(VECTOR_COUNT):
            signature = 0
            for k, form in enumerate(forms):
                value = 0
                for a, b in form:
                    value ^= ((x >> a) & (y >> b)) & 1
                    value ^= ((x >> b) & (y >> a)) & 1
                signature |= value << k
            row.append(signature)
        result.append(row)
    return result


def confirm_bentness(values):
    for coefficients in range(1, 1 << POLAR_DIMENSION):
        for x in range(1, VECTOR_COUNT):
            if not any((entry & coefficients).bit_count() % 2 for entry in values[x]):
                raise ValueError("a nonzero polar form has a nonzero radical vector")


def polar_transformations():
    nonzero = range(1, 1 << POLAR_DIMENSION)
    for a, b, c in product(nonzero, repeat=3):
        if a == b or c in (a, b, a ^ b):
            continue
        yield (0, a, b, a ^ b, c, a ^ c, b ^ c, a ^ b ^ c)


def stabilizer(values):
    """Count linear stabilizers and the orbit of the first basis vector."""
    order = 0
    first_orbit = set()
    columns = []

    def extend(images):
        nonlocal order
        column = len(columns)
        if column == DIMENSION:
            # Equality of an invertible transform of a nonzero polar form
            # on all basis pairs implies that the column map is invertible.
            order += 1
            first_orbit.add(columns[0])
            return

        expected = [images[values[b][BASIS[column]]] for b in BASIS[:column]]
        constraints = list(zip(columns, expected))
        for x in range(1, VECTOR_COUNT):
            if all(values[y][x] == target for y, target in constraints):
                columns.append(x)
                extend(images)
                columns.pop()

    for images in polar_transformations():
        extend(images)
    return order, len(first_orbit)


def main():
    for i, quadratic_forms in enumerate(QUADRATIC_REPRESENTATIVES):
        values = polar_values(quadratic_forms)
        confirm_bentness(values)
        linear_order, orbit = stabilizer(values)
        if (linear_order, orbit) != EXPECTED[i]:
            raise ValueError(f"unexpected stabilizer for class {i + 1}")
        print(
            f"F^3_{i + 1}: linear order {linear_order}, "
            f"full order {VECTOR_COUNT * linear_order}, nonzero orbit size {orbit}"
        )


if __name__ == "__main__":
    main()
