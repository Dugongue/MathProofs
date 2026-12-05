# A twelve-point permanent scheme with exponential quadratic-deviation cost

Over characteristic zero there is a reduced inclusion-minimal apolar scheme for $P_4$ of length $12$ whose external powers require a quadratic-deviation rank sum at least $(13/12)^k$ times the length. A row determinant repair criterion applies at no additional length to this same family.

Use the sign vectors $s=(s_0,s_1,s_2,1)$ with the first three signs running in product order on $(1,-1)^3$. For any $x$ define

$$
T(x)=\begin{pmatrix}x_0+4x_1&7x_2+8x_3\\7x_2-8x_3&x_0-4x_1\end{pmatrix}.
$$

Its determinant is the rank-four quadric $Q=x_0^2-16x_1^2-49x_2^2+64x_3^2$. Each $T(s)$ has rank one. For the entries below that are triples $(i,h,t)$, split row $i$ of $s^{\otimes4}$ using $x_\pm=T^{-1}(T(s)\pm tD)$. If $h=0$, the second column of $D$ is the first column of $T(s)$ and its first column is zero. If $h=1$, the second row of $D$ is the first row of $T(s)$ and its first row is zero. Both perturbed matrices have rank one and $(x_++x_-)/2=s$. An empty entry leaves the sign tensor unchanged. Use the entries in the order of the signs, with row indices starting at zero.

```text
(3,1,5), empty, (2,0,2), (0,1,3),
(1,1,7), empty, empty, empty
```

The sign identity $P_4=2^{-3}\sum_s s_0s_1s_2\,s^{\otimes4}$ shows that this is an apolar scheme with all coefficients nonzero. The exact checker also verifies the resulting identity in all $256$ tensor coordinates over the integers, after clearing denominators. The twelve Segre vectors have rank $12$ modulo $101$ after integral rescaling, so they are independent in characteristic zero. The evaluator is unique and every point is necessary. On every row its projected points impose nine independent conditions on quadrics modulo $101$. As $Q$ vanishes on those points, the space of vanishing quadrics in characteristic zero is exactly the line spanned by $Q$.

For any anchor $a$ nonvanishing on the scheme and any contraction covector $L$ independent of $a$, the ordinary quadratic deviation $(L/a)^2-U/a$ has numerator $L^2-aU$. This is a nonzero quadratic of polar rank at most three for every row covector $U$. It cannot be a multiple of $Q$, so it is nonzero on at least one of the twelve points. On external powers the unique evaluator still has all coefficients nonzero, and the pairing rank of a multiplier counts its nonzero point values. With one contraction per copy, the empty multiplier contributes $12$ per copy and the deviation contributes at least one. The normalized sum is thus at least $(13/12)^k$ for every allowed choice of row, contraction, anchor, and row-linear correction in each copy.

For a row determinant contraction choose label $x_0$ and use $T(x)/x_3$ in a selected row. The anchor $x_3$ is nonzero on every point, the diagonal covectors contain $x_0$, and the off-diagonal covectors use only complementary labels. The local matrix has rank one at every point. The image dimension in the pivot-free row determinant estimate is therefore exactly the scheme length. [Row determinant criterion](RowDeterminantContractions.md)

## Exact checker

~~~python
from itertools import product
from math import prod


PRIME = 101
SCALE = 112
SIGN_POINTS = [sign + (1,) for sign in product((1, -1), repeat=3)]
SPLITS = [(3, 1, 5), None, (2, 0, 2), (0, 1, 3),
          (1, 1, 7), None, None, None]


def rank_mod(rows):
    pivots = {}
    for row in rows:
        row = [x % PRIME for x in row]
        for column in range(len(row)):
            entry = row[column]
            if not entry:
                continue
            pivot = pivots.get(column)
            if pivot is None:
                inverse = pow(entry, -1, PRIME)
                pivots[column] = [x * inverse % PRIME for x in row]
                break
            row = [(x - entry * y) % PRIME for x, y in zip(row, pivot)]
    return len(pivots)


def matrix(point):
    a, b, c, d = (x * scale for x, scale in zip(point, (1, 4, 7, 8)))
    return a + b, c + d, c - d, a - b


def point_numerator(entries):
    a, b, c, d = entries
    return 56 * (a + d), 14 * (a - d), 8 * (b + c), 7 * (b - c)


def quadric(point):
    return sum(c * x * x for c, x in zip((1, -16, -49, 64), point))


def square_monomials(point):
    return [point[i] * point[j] for i in range(4) for j in range(i, 4)]


scheme = []
coefficients = []
for sign_point, split in zip(SIGN_POINTS, SPLITS):
    if split is None:
        scheme.append([sign_point] * 4)
        coefficients.append(2 * SCALE * prod(sign_point))
        continue
    row, ruling, step = split
    origin = matrix(sign_point)
    if ruling == 0:
        direction = (0, origin[0], 0, origin[2])
    else:
        direction = (0, 0, origin[0], origin[1])
    vertices = [point_numerator(tuple(x + delta * y for x, y in zip(origin, direction)))
                for delta in (step, -step)]
    assert tuple(a + b for a, b in zip(*vertices)) == tuple(2 * SCALE * s for s in sign_point)
    for vertex in vertices:
        point = [sign_point] * 4
        point[row] = vertex
        assert all(p[3] % PRIME != 0 and quadric(p) == 0 for p in point)
        scheme.append(point)
        coefficients.append(prod(sign_point))

words = list(product(range(4), repeat=4))
columns = [[prod(rows[i][word[i]] for i in range(4)) for word in words] for rows in scheme]
assert rank_mod(columns) == len(scheme) == 12
coefficient_sums = [sum(coeff * col[j] for coeff, col in zip(coefficients, columns))
                    for j in range(len(words))]
assert coefficient_sums == [16 * SCALE * int(len(set(word)) == 4) for word in words]
print("All permanent coefficients checked over the integers. Segre rank 12 modulo 101.")

for row in range(4):
    evaluations = [square_monomials(rows[row]) for rows in scheme]
    assert rank_mod(evaluations) == 9
    print(f"Row {row}: quadratic rank 9 modulo 101.")
~~~
