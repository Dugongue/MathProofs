"""Exact finite checks for the restriction theorems."""

from itertools import product


MATRICES = tuple(product(range(2), repeat=4))
JORDAN = (0, 1, 0, 0)
QUADRATIC = (0, 1, 1, 1)


def multiply(left, right):
    return tuple(
        (left[2 * i] * right[j] + left[2 * i + 1] * right[2 + j]) % 2
        for i in range(2)
        for j in range(2)
    )


def rank_mod_two(rows):
    echelon = {}
    for row in rows:
        while row:
            leading = row.bit_length() - 1
            if leading not in echelon:
                echelon[leading] = row
                break
            row ^= echelon[leading]
    return len(echelon)


def row_codes(matrix):
    return matrix[0] + 2 * matrix[1], matrix[2] + 2 * matrix[3]


def jordan_test(a, b):
    a0, a1 = row_codes(a)
    b0, b1 = row_codes(b)
    # Projecting the image to its lower block gives rank(B).
    # The kernel of this projection is im(B) + A(ker(B)).
    block_rank = rank_mod_two((b0 + 4 * a0, b1 + 4 * a1, 4 * b0, 4 * b1))
    return block_rank - rank_mod_two((b0, b1)) <= 1


def multiply_f4(left, right):
    value = 0
    for index in range(2):
        if (right >> index) & 1:
            value ^= left << index
    return value ^ 7 if value & 4 else value


def quadratic_test(a, b):
    p, q, r, s = (b_entry ^ (3 * a_entry) for a_entry, b_entry in zip(a, b))
    return multiply_f4(p, s) == multiply_f4(q, r)


def check_branches():
    targets = set(product(MATRICES, repeat=2))
    for source, predicate in ((JORDAN, jordan_test), (QUADRATIC, quadratic_test)):
        images = {
            (multiply(x, y), multiply(multiply(x, source), y))
            for x, y in targets
        }
        assert images == {(a, b) for a, b in targets if predicate(a, b)}
    return 2 * len(targets)


def partitions(size, maximum=None):
    if not size:
        yield ()
        return
    if maximum is None:
        maximum = size
    for first in range(min(size, maximum), 0, -1):
        for rest in partitions(size - first, first):
            yield (first, *rest)


def check_interlacing():
    instances = 0
    for a in range(1, 5):
        for b in range(1, 5):
            dimension = a * b
            for h in range(dimension):
                size = dimension - h
                for weyr in partitions(size):
                    lower = tuple(max(0, (w - h + b - 1) // b) for w in weyr)
                    upper = tuple((w + h) // b for w in weyr)
                    observed = any(
                        all(abs(b * c - w) <= h for c, w in zip(
                            source + (0,) * size, weyr + (0,) * a
                        ))
                        for source in partitions(a)
                    )
                    predicted = h >= b or (
                        all(left <= right for left, right in zip(lower, upper))
                        and sum(lower) <= a <= sum(upper)
                    )
                    assert observed == predicted, (a, b, h, weyr)
                    if h >= b - 1:
                        assert observed
                    if 0 <= h <= b - 2 and weyr == (size - 1, 1):
                        assert not observed
                    instances += 1
    return instances


if __name__ == "__main__":
    print(f"{check_branches()} exact branch checks over F2")
    print(f"{check_interlacing()} weighted interlacing checks on single-primary data")
