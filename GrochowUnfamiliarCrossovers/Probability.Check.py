"""Finite exact controls for affine-polar overlap and verification-channel identities."""
from fractions import Fraction
from itertools import product
from random import Random


def q(vector, half_dimension):
    mask = (1 << half_dimension) - 1
    return ((vector & mask) & (vector >> half_dimension)).bit_count() % 2


def sign(bit):
    return 1 - 2 * bit


def affine_polar_overlap(permutation, half_dimension):
    size = len(permutation)
    signed_count = sum(
        sign(q(x ^ y, half_dimension) ^ q(permutation[x] ^ permutation[y], half_dimension))
        for x in range(size) for y in range(size)
    )
    return Fraction(signed_count, size**2)


def symplectic_character_table_sum(permutation, half_dimension):
    size = len(permutation)
    mask = size - 1
    graph = tuple(x | (z << (2 * half_dimension)) for x, z in enumerate(permutation))
    ambient_size = size**2
    signed_indicator = [0] * ambient_size

    def quadratic_lift(w):
        return q(w & mask, half_dimension) ^ q(w >> (2 * half_dimension), half_dimension)

    def symplectic_dual(w):
        pair_mask = (1 << half_dimension) - 1
        x = w & mask
        y = w >> (2 * half_dimension)
        dual_x = (x >> half_dimension) | ((x & pair_mask) << half_dimension)
        dual_y = (y >> half_dimension) | ((y & pair_mask) << half_dimension)
        return dual_x | (dual_y << (2 * half_dimension))

    for w in graph:
        signed_indicator[w] = sign(quadratic_lift(w))
    fourier = walsh(signed_indicator)
    sum_signed = sum(signed_indicator[w] * fourier[symplectic_dual(w)] for w in graph)
    return Fraction(sum_signed, size**2), graph, signed_indicator


def walsh(values):
    transformed = values.copy()
    half = 1
    while half < len(transformed):
        for start in range(0, len(transformed), 2 * half):
            for index in range(start, start + half):
                x, y = transformed[index], transformed[index + half]
                transformed[index], transformed[index + half] = x + y, x - y
        half *= 2
    return transformed


def check_overlap():
    half_dimension = 3
    size = 1 << (2 * half_dimension)
    random = Random(8191)
    transposition = list(range(size))
    transposition[0], transposition[6] = transposition[6], transposition[0]
    shuffled = list(range(size))
    random.shuffle(shuffled)
    partial = list(range(size))
    suffix = partial[size // 2:]
    random.shuffle(suffix)
    partial[size // 2:] = suffix
    for name, permutation in (
        ("identity", list(range(size))),
        ("transposition", transposition),
        ("fixed half", partial),
        ("random shuffle", shuffled),
    ):
        direct = affine_polar_overlap(permutation, half_dimension)
        transformed, graph, signed = symplectic_character_table_sum(permutation, half_dimension)
        assert direct == transformed
        residual = graph[::2]
        signed_residual = [0] * len(signed)
        for w in residual:
            signed_residual[w] = signed[w]
        representation_count = [0] * len(signed)
        for r1, r2 in product(residual, repeat=2):
            representation_count[r1 ^ r2] += 1
        energy = sum(value**2 for value in representation_count)
        assert sum(value**4 for value in walsh(signed_residual)) <= len(signed) * energy
        print(f"{name} overlap = {direct}")


def check_channel_simulation():
    bias_a, bias_b = Fraction(3, 8), Fraction(1, 11)
    bias_joint = (bias_a + bias_b) / (1 + bias_a * bias_b)
    channel = {
        (x, y_a, y_b): ((1 + x * bias_a * y_a) * (1 + x * bias_b * y_b)) / 4
        for x, y_a, y_b in product((1, -1), repeat=3)
    }
    for output_sign in (1, -1):
        computed = Fraction()
        for y_a, y_b in product((1, -1), repeat=2):
            positive, negative = channel[1, y_a, y_b], channel[-1, y_a, y_b]
            marginal = (positive + negative) / 2
            posterior_mean = (positive - negative) / (positive + negative)
            transition = marginal * (1 + Fraction(output_sign) * posterior_mean / bias_joint)
            assert transition >= 0
            computed += transition
        assert computed == 1
    for x, y_a, y_b in product((1, -1), repeat=3):
        positive, negative = channel[1, y_a, y_b], channel[-1, y_a, y_b]
        marginal = (positive + negative) / 2
        posterior_mean = (positive - negative) / (positive + negative)
        result = sum(
            (1 + x * bias_joint * b) / 2 * marginal * (1 + b * posterior_mean / bias_joint)
            for b in (1, -1)
        )
        assert result == channel[x, y_a, y_b]
    print(f"exact joint verification-channel simulation at bias {bias_joint}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without Python optimization so assertions are active.")
    check_overlap()
    check_channel_simulation()
