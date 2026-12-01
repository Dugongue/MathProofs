from itertools import product
from math import gcd


def image(i, j, k, modulus):
    return {
        ((j*p-i*q) % modulus, (k*q-j*r) % modulus, (k*p-i*r) % modulus)
        for p, q, r in product(range(modulus), repeat=3)
    }


def adapted(triple, modulus):
    a, b, c = triple
    return ((c-b) % modulus, (c-a) % modulus, (a+b-c) % modulus)


def main():
    joint = image(2, 2, 7, 3)
    converted = {adapted(t, 3) for t in joint}
    for group in (joint, converted):
        for i in range(3):
            assert {t[i] for t in group} == {0, 1, 2}
    assert converted == {(u, v, u) for u, v in product(range(3), repeat=2)}
    assert adapted((1, 0, 0), 3) not in converted
    print("F4: 9 realizable determinant triples, 3 SL orbits, all 6 projections full")

    examined = 0
    for i, j, k in product(range(1, 8), repeat=3):
        g = gcd(gcd(i, j), k)
        for modulus in (1, 2, 3, 4, 6, 8, 12):
            joint = image(i, j, k, modulus)
            assert modulus**3 // len(joint) == modulus * gcd(g, modulus)**2
            if g == 1:
                assert all((k*a+i*b-j*c) % modulus == 0 for a, b, c in joint)
            examined += 1
    print(f"Checked orbit count in {examined} shape and modulus combinations")

    columns = [(2, 0, 3), (-2, 3, 0), (0, -2, -2),
               (3, 0, 2), (-2, 2, 0), (0, -3, -2)]
    for index in range(3):
        x, y, z = [int(j == index) for j in range(3)]
        parameters = (z, 0, x+y+z, x, x+z, -y)
        result = tuple(sum(p*c[j] for p, c in zip(parameters, columns)) for j in range(3))
        assert result == (x, y, z)
    print("Checked the integer right inverse on all three basis vectors")


if __name__ == "__main__":
    main()
