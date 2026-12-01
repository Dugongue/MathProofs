"""Verify finite channel certificates for scalar self-attention with exact arithmetic."""

from fractions import Fraction
from math import factorial


def geometric_certificate(groups):
    step = 24
    number_of_tokens = groups + sum(2 ** (step * j) for j in range(groups))
    inverse_temperature = 16 * step * 2 ** (groups - 1)
    key_types = [1 - Fraction(1, 4 * 2**i) for i in range(groups)]
    query_types = [
        Fraction(4 * step * 2**i, inverse_temperature) for i in range(groups)
    ]
    assert all(Fraction(3, 4) <= key < 1 for key in key_types)
    assert all(0 < query <= Fraction(1, 4) for query in query_types)

    # Trapezoid and midpoint bounds for the integral of 1/x on [1,2].
    log_two_lower = Fraction(2, 3)
    log_two_upper = Fraction(3, 4)
    for i, query in enumerate(query_types):
        t = inverse_temperature * query
        for j, key in enumerate(key_types):
            delta = j - i
            if not delta:
                continue
            log_two = log_two_lower if delta > 0 else log_two_upper
            bound = -step * delta * log_two + t * (key - key_types[i])
            assert bound <= -4 * abs(delta)

    # A finite positive Taylor sum certifies e^-4 < 1/50.
    assert sum(Fraction(4**j, factorial(j)) for j in range(8)) > 50
    decay = Fraction(1, 50)
    # Padding can double any off-target count relative to the target count.
    key_ratio = 4 * decay / (1 - decay)
    query_ratio = 2 * groups * decay**12  # t_i/2 >= 48.
    leakage = key_ratio + query_ratio
    error = Fraction(4, 5)
    assert error + 2 * leakage < 1
    return number_of_tokens, inverse_temperature, error


if __name__ == "__main__":
    for message_count in (2, 4, 8, 16):
        tokens, beta, error_limit = geometric_certificate(message_count)
        print(f"n={tokens}, beta={beta}: rank >= {message_count} at error {error_limit}")
