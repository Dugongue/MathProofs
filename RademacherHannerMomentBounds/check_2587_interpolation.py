"""Independent rational replay using interpolation, without polynomial expansion."""

from fractions import Fraction as F
from itertools import product
from math import comb


DEGREES = (2, 2, 4)
Q = F(587, 1000)
K = F(122561, 200000)
A = F(759, 1000)
Y_LIMIT = F(121, 1000)
G = F(5069, 5000)
T_LIMIT = A**4 + (1 - A**2)**2


def inverse_bernstein_evaluation(degree):
    """Map exact values at j/degree to Bernstein ordinates."""
    nodes = [F(j, degree) for j in range(degree + 1)]
    rows = [
        [comb(degree, j) * x**j * (1 - x)**(degree - j)
         for j in range(degree + 1)]
        + [F(i == j) for j in range(degree + 1)]
        for i, x in enumerate(nodes)
    ]
    width = degree + 1
    for column in range(width):
        pivot_row = next(i for i in range(column, width) if rows[i][column])
        rows[column], rows[pivot_row] = rows[pivot_row], rows[column]
        pivot = rows[column][column]
        rows[column] = [entry / pivot for entry in rows[column]]
        for i in range(width):
            if i != column:
                factor = rows[i][column]
                rows[i] = [a - factor * b for a, b in zip(rows[i], rows[column])]
    return [row[width:] for row in rows]


def loss(y):
    return 1 - K * (1 + Q) - Q * (1 - K) * y


def polynomial(t_fraction, z_fraction, y_fraction):
    t, y = T_LIMIT * t_fraction, Y_LIMIT * y_fraction
    z = y + (A**2 - y) * z_fraction
    m2 = 2 - 2*t + (16*z - 8)*y
    bound_m3 = 12 + (-28 + 16*A**2)*t + (-76 + 140*t + 224*z - 272*z*z)*y
    r = Q / 2
    return F(8, 9)*r*(1-r)*m2*m2 - loss(y)*bound_m3


def verify():
    assert K**2000 * 2**1413 <= 1
    assert G**1000 * 2**413 <= (1+Q)**1000 * A**587
    assert A*A >= F(1, 2) and loss(Y_LIMIT) < 0
    assert G > 1 and G-1 + Y_LIMIT*(Q-(G-K)/(A*A)) > 0
    assert 2 - 2*T_LIMIT - 8*Y_LIMIT + 16*Y_LIMIT**2 > 0

    inverses = [inverse_bernstein_evaluation(d) for d in DEGREES]
    indices = tuple(product(*(range(d + 1) for d in DEGREES)))
    smallest = None
    for t_box, y_box in product(range(4), range(8)):
        values = {
            (i, j, k): polynomial((t_box + F(i, 2))/4, F(j, 2), (y_box + F(k, 4))/8)
            for i, j, k in indices
        }
        for axis, inverse in enumerate(inverses):
            values = {
                idx: sum(inverse[idx[axis]][j] * values[idx[:axis] + (j,) + idx[axis+1:]]
                         for j in range(DEGREES[axis] + 1))
                for idx in indices
            }
        local_min = min(values.values())
        assert local_min > 0
        smallest = local_min if smallest is None else min(smallest, local_min)
    print(f"32 boxes verified by exact interpolation. Minimum {smallest}")


if __name__ == "__main__":
    verify()
