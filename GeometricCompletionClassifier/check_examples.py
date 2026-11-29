"""Exact small checks of the polarization and Wall tensor formulas."""

from itertools import product
from template import classify


def square_free_product_coefficient(exponents, labels):
    # Work in Z[s_1,...,s_d]/(s_1²,...,s_d²); each s_j has a distinct bit.
    poly = {0: 1}
    for variable, exponent in enumerate(exponents):
        for _ in range(exponent):
            updated = {}
            for mask, value in poly.items():
                for j, label in enumerate(labels):
                    bit = 1 << j
                    if variable == label and not mask & bit:
                        new = mask | bit
                        updated[new] = updated.get(new, 0) + value
            poly = updated
    return poly.get((1 << len(labels)) - 1, 0)


def check_templates():
    count = 0
    for d in range(1, 6):
        monomials = [(i, j, d-i-j) for i in range(d+1) for j in range(d-i+1)]
        for powers in monomials:
            # Add a second monomial, repeated terms and exact cancellations.
            for other in monomials:
                terms = [(powers, [3, -2]), (powers, [-2, 1]), (other, [-1, 1])]
                packet = classify(dict(degree=d, measured=1, unknown=2, outputs=2, terms=terms))
                nonlinear = powers != other and max(sum(powers[1:]), sum(other[1:])) >= 2
                assert (packet["branch"] == "arithmetic") == nonlinear
                if nonlinear:
                    labels = [packet["left"], packet["right"], *packet["sphere_labels"]]
                    actual = [sum(v[k] * square_free_product_coefficient(e, labels)
                                  for e, v in terms) for k in range(2)]
                    assert actual == packet["multiplier"] and any(actual)
                else:
                    for b, x, y in [(0, 1, 2), (-2, 3, 4)]:
                        def value(summands, k):
                            return sum(b**exp[0] * v[k] for exp, v in summands)
                        for k in range(2):
                            observed = sum(v[k] * b**e[0] * x**e[1] * y**e[2]
                                           for e, v in terms)
                            linear = packet["coefficients_of_unknowns"]
                            assert observed == (value(packet["constant"], k)
                                                + x*value(linear[0], k) + y*value(linear[1], k))
                count += 1
    return count


def check_wall():
    # One gate xy=n, plus the primitive two-coordinate block of Theorem 2.
    count = 0
    for x, y, z, a, b in product(range(-2, 3), repeat=5):
        square = (2*y*z, 2*x*z, 2*x*y, 2*a*b+b*b, a*a+2*a*b)
        cubic = 6*x*y*z + 3*a*b*(a+b)
        assert sum(u*v for u, v in zip((x,y,z,a,b),square)) == cubic
        assert cubic % 6 == 0
        if z == 0 and a == 1 and b == 0:
            assert square == (0, 0, 2*x*y, 0, 1)
        count += 1
    return count


if __name__ == "__main__":
    print(f"{check_templates()} marked templates and {check_wall()} Wall-block evaluations passed.")
