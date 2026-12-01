"""Verify the eleven-product circuit by testing all integral basis coefficients."""

from itertools import product


def multiply(left, right):
    a, b, c = left
    d, e, f, g, h, i = right
    p0 = a * d
    p1 = b * e
    p2 = (a + b) * (d + e)
    p4 = (b - c) * (e - f)
    p5 = (a + b - c) * (d + e - f)
    q0 = c * i
    q1 = b * h
    q2 = (c + b) * (i + h)
    q4 = (b - a) * (h - g)
    q5 = (c + b - a) * (i + h - g)
    shared = (a - c) * (d - f + g - i)
    return [
        p0,
        -p0 - p1 + p2,
        p2 + p4 - p5,
        -p0 + p2 - p5 - q0 - q1 + q2 + q4 - q5 + shared,
        -p0 - p1 + p2 + p4 - p5 - q0 + q2 - q5 + shared,
        q2 + q4 - q5,
        -q0 - q1 + q2,
        q0,
    ]


def basis(dimension, index):
    return [int(i == index) for i in range(dimension)]


for left_index, right_index in product(range(3), range(6)):
    left = basis(3, left_index)
    right = basis(6, right_index)
    assert multiply(left, right) == basis(8, left_index + right_index)

print('Checked all 144 integral tensor coefficients of the eleven-product circuit.')
