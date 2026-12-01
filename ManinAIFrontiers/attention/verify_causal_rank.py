"""Certificates for the approximation rank of the causal prefix-average matrix."""

from fractions import Fraction


def verify_thresholds(size):
    rank_one_error = Fraction(size - 1, size + 1)
    first_drop_error = Fraction(1, 2 * size - 1)
    for row in range(1, size + 1):
        # Row error of (1, 1/(n+1), ..., 1/(n+1))/row.
        candidate_error = Fraction((row - 1) * size + size - row, row * (size + 1))
        assert candidate_error == rank_one_error

    image = [0] * (size - 2) + [-1, 1]
    kernel_vector = [
        first_drop_error * (row * value - (row - 1) * previous)
        for row, (value, previous) in enumerate(zip(image, [0] + image), start=1)
    ]
    assert kernel_vector[-1] == 1
    running_sum = 0
    for row, (value, expected) in enumerate(zip(kernel_vector, image), start=1):
        running_sum += value
        # The correction in the last column kills this vector.
        assert running_sum / row == first_drop_error * expected
    return rank_one_error, first_drop_error


def verify_bounds(size, error):
    ratio = (1 + error) / (1 - error)
    lower_edges = [1]
    while True:
        next_edge = int(ratio * lower_edges[-1]) + 1
        if next_edge > size:
            break
        assert error * Fraction(next_edge + lower_edges[-1], next_edge - lower_edges[-1]) < 1
        lower_edges.append(next_edge)

    upper_edges = [0, 1]
    while upper_edges[-1] < size:
        edge = upper_edges[-1]
        upper_edges.append(min(size, max(edge + 1, int(ratio * edge))))
    for left, right in zip(upper_edges, upper_edges[1:]):
        for row in range(left + 1, right + 1):
            assert min(Fraction(row - left, row), Fraction(right - row, row)) <= error
    assert len(lower_edges) <= len(upper_edges) - 1
    return len(lower_edges), len(upper_edges) - 1


if __name__ == "__main__":
    for n in (16, 64, 256, 1024):
        one_error, drop_error = verify_thresholds(n)
        lower, upper = verify_bounds(n, Fraction(1, 4))
        print(
            f"n={n}: rank-one threshold {one_error}; first rank drop {drop_error}; "
            f"rank at error 1/4 in [{lower}, {upper}]"
        )
