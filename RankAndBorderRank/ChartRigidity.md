# Changing affine charts on a permanent witness

Let $P_n^{\otimes k}$ retain all $nk$ independent row slots, put $D=k(n-1)$, and fix the common anchor point $e_1$ in every row. The label weights in the affine chart are the standard independent vectors $e_{bj}$ for copy $b$ and non-anchor label $j$. The permanent weight is $\beta=\sum_{b,j}e_{bj}$. This note works over an algebraically closed field, with characteristic specified where needed.

## Top degree is an invariant of the anchor chart

Let $A$ be the coordinate algebra of a punctual scheme at the common anchor, with maximal ideal $\mathfrak m$, and let $x_{bij}\in\mathfrak m$ be its normalized row coordinates. A chart change with the same anchor and the same non-anchor covectors replaces $x_{bij}$ by

$$
x'_{bij}=\frac{x_{bij}}{u_{bi}},\qquad
u_{bi}=1+\sum_j a_{bij}x_{bij}.
$$

Write $\lambda$ for an evaluating functional in the original coordinates. The functional in the new chart is $\lambda'(f)=\lambda(f\prod_{b,i}u_{bi})$. This correspondence is bijective between evaluating functionals, since every actual row word has one factor in each row, including its chosen anchor coordinate when applicable. On degree $D$ monomials, the new coefficient is therefore

$$
\lambda'\!\left(\prod_{b,i,j}(x'_{bij})^{m_{bij}}\right)
=\lambda\!\left(\prod_{b,i,j}x_{bij}^{m_{bij}}\prod_{b,i}u_{bi}^{1-d_{bi}}\right),
\qquad d_{bi}=\sum_j m_{bij}.
$$

**Proposition.** If $\lambda(\mathfrak m^{D+1})=0$, every degree-$D$ coefficient is independent of the affine denominators. If in addition $\mathfrak m^{D+1}=0$ and one visible permutation word spans $\mathfrak m^D$, the full degree-$D$ coefficient functional is independent of the choice of evaluating functional as well.

Indeed the difference in each coefficient under a chart change belongs to the image of $\mathfrak m^{D+1}$ under $\lambda$. In the one-dimensional case the value one on the visible word uniquely specifies the restriction to $\mathfrak m^D$.

## An asymptotically Boolean scheme with a rigid full-size face

**Theorem.** Assume $n\ge2$ and $D\ge2$. There is a punctual standard-graded Gorenstein witness of length $2^D+D(D-1)$ for which every choice of anchor denominators and every evaluating functional on the same scheme has smallest permanent-weight face of dimension $D-1$. The conclusion also allows simultaneous invertible mixing of the non-anchor coordinates in all rows of each copy. In the latter case it applies whenever the new coordinates and functional still evaluate the target permanent.

Start with

$$
A_0=K[z_{bj}:j\ge2]/(z_{bj}^2),\qquad y=\prod_{b,j}z_{bj}.
$$

Take the fiber product of $A_0$ and one chain $K[w_{bj}]/(w_{bj}^{D+1})$ for each $(b,j)$ over their common residue field. In the fiber product the maximal ideals of different factors multiply to zero. Identify every $w_{bj}^D$ with $y$. These $D$ identifications generate a $D$-dimensional ideal of the socle, so the resulting length is $2^D+D(D-1)$. The common line $Ky$ is its socle: a non-top term from any factor is detected by multiplication with some positive-degree element of that factor by its perfect top-degree pairing. All variables have degree one, hence $\mathfrak m^D=Ky$ and $\mathfrak m^{D+1}=0$.

In every copy use ordinary coordinate $z_{bj}$ in the slot for label $j$, except in row $j-1$, where this coordinate is $z_{bj}+w_{bj}$. Anchor entries are one. These generate the algebra. The functional taking the coefficient of $y$ evaluates the permanent: a product of distinct rows cannot use a given chain twice, every mixed product of chains or of a chain and a Boolean variable is zero, and a lone chain variable has value zero. The Boolean part gives one exactly on the permutation tuples. Every compatible functional consequently takes value one on $y$.

The $D$-th power of the modified coordinate for $(b,j)$ is $y$. It has weight $D e_{bj}$ and nonzero evaluation in every chart and under every functional by the proposition. Thus all the vertices of the ambient simplex of degree-$D$ weights occur. Since $\beta$ is their strict barycenter, its smallest face is that simplex.

For the simultaneous linear change, in copy $b$ write $H_b$ for the invertible matrix acting on the non-anchor coordinates. For each new label $j$, pick one old label $\ell$ for which the corresponding entry $(H_b)_{j\ell}$ is nonzero. In row $\ell-1$ the modified part of the new coordinate is exactly $(H_b)_{j\ell}w_{b\ell}$. Its Boolean part is the same in the unmodified row $n$. Mixed Boolean and chain products vanish, so the difference of the two $D$-th-power evaluations is precisely $(H_b)_{j\ell}^D\lambda(y)\ne0$. Hence at least one of the two pure powers is nonzero. This establishes all simplex vertices in the new coordinates.

The requirement that the simultaneous changes are common within each block can also be dropped for normalized block-diagonal changes that preserve the target. Here a block-diagonal change in one row fixes $e_1$ and mixes the non-anchor directions. Tensor equality in degree $D$ implies that the external product of the changed permanent blocks is proportional to the original product, hence each changed block is proportional to $P_n$. Comparing the changes in two rows using row symmetry shows that $h\otimes h^{-1}$ fixes each two-row slice $e_a\otimes e_b+e_b\otimes e_a$, where $h$ is the relative change. The image of this slice in the first factor is the span of $e_a,e_b$. Thus for $n\ge3$ the relative change preserves every coordinate line by intersecting pairs of coordinate planes; for $n=2$ the block-diagonal assumption already makes it diagonal. In either case the slice equations force all diagonal entries of $h$ to be equal. Its anchor is fixed, so $h$ is the identity.

The theorem concerns changes of the evaluating functional or coordinate frames on the given scheme with the fixed anchor point. A proper subscheme cannot be apolar either. Every nonzero ideal in the local Gorenstein algebra meets the socle, as is seen by multiplying with successive maximal-ideal powers until the last nonzero product. Thus every proper quotient kills $y$ and loses a permutation coefficient. A different scheme can remove the large face. In this example the embedded Boolean algebra, with all rows using $z_{bj}$, gives a replacement of length $2^D$.

## The first degree beyond the target admits linear chart control

If $\lambda(\mathfrak m^{D+2})=0$, set $\eta_{bi}=\sum_j a_{bij}x_{bij}$. The exact chart response for a degree-$D$ monomial $m$ is

$$
\lambda'(m')=\lambda(m)+\sum_{b,i}(1-d_{bi})\lambda(\eta_{bi}m).
$$

Indeed modulo $\mathfrak m^2$ every integral power of $u_{bi}$ is $1+(1-d_{bi})\eta_{bi}$, and the omitted terms multiply $m$ into $\mathfrak m^{D+2}$. This holds in positive characteristic by interpreting the integer coefficient in $K$. For any fixed choice of weights to remove, a chart with the requested vanishing exists precisely when an explicit linear system in the $a_{bij}$ is consistent.

For example, given an integral linear functional $v$ on weight space, impose vanishing on all weights $w$ with $v(w)<v(\beta)$. A solution exposes a face containing $\beta$. The degree-$D$ functional can be realized homogeneously by replacing each normalized coordinate by $t x'_{bij}$ in $A[t]/(t^{D+1})$ and using $\lambda'$ on the coefficient of $t^D$. This costs a factor at most $D+1$ in length and preserves the visible permanent coefficients. If the weights left on the exposed face have affine dimension $s$, they project injectively onto some $s$ coordinates, with at most $\binom{D+s}{s}$ possibilities. Interpolation expresses the $\beta$-component as a sum of at most that many translates. Each translate has the same catalecticant ranks, those ranks are subadditive, and the exposing limit can only decrease them. The overall factor is at most $(D+1)\binom{D+s}{s}$.

**An example where charts really do change the face.** Work in characteristic zero and let $D\ge2$. Start with the same Boolean ring, glue just one chain $K[w]/(w^{D+2})$, and identify $w^{D+1}=y$. This has length $2^D+D$ and $\mathfrak m^{D+2}=0$. In each copy change every non-anchor coordinate of the last row to $z_{bj}+w$. Use the functional taking the coefficient of $y$ and killing the lower powers of $w$. A word can select $w$ at most $k<D+1$ times, so the scheme still evaluates the permanent. In the unmodified chart all degree-$D$ evaluations except weight $\beta$ vanish, because a product consisting entirely of chain terms has value $\lambda(w^D)=0$.

Now change only the denominators of the last rows. Let $a_b$ be the coefficient of $w$ in $\eta_{b,n}$. The pure $D$-th power at the last row in copy $b$ originally evaluates to $w^D$. Its new value, by the chart-response formula, is $\sum_{c=1}^k a_c-Da_b$. For $k\ge2$ these are nonzero for a generic choice, since none of the linear forms is identically zero. For $k=1$, the same holds as $D\ge2$. The new support contains every simplex vertex and has permanent face dimension $D-1$. Undoing those chart changes recovers dimension zero at the original length.

## Exact checker

~~~python
"""Exact finite checks for the two anchor-chart constructions."""

from itertools import product


class Algebra:
    def __init__(self, degree, chain_top, prime):
        self.degree = degree
        self.chain_top = chain_top
        self.prime = prime
        self.y = (0, (1 << degree) - 1)
        self.one = {(0, 0): 1}

    @staticmethod
    def boolean(label):
        return {(0, 1 << label): 1}

    @staticmethod
    def chain(index):
        return {(index + 1, 1): 1}

    def add(self, *elements):
        result = {}
        for element in elements:
            for key, value in element.items():
                result[key] = (result.get(key, 0) + value) % self.prime
        return {key: value for key, value in result.items() if value}

    def scale(self, scalar, element):
        return {key: scalar * value % self.prime
                for key, value in element.items() if scalar * value % self.prime}

    def multiply(self, a, b):
        result = {}
        for (x, i), a_value in a.items():
            for (y, j), b_value in b.items():
                if (x, i) == (0, 0):
                    key = (y, j)
                elif (y, j) == (0, 0):
                    key = (x, i)
                elif x != y:
                    continue
                elif x == 0:
                    if i & j:
                        continue
                    key = (0, i | j)
                elif i + j > self.chain_top:
                    continue
                elif i + j == self.chain_top:
                    key = self.y
                else:
                    key = (x, i + j)
                result[key] = (result.get(key, 0) + a_value * b_value) % self.prime
        return {key: value for key, value in result.items() if value}

    def power(self, element, degree):
        result = self.one
        for _ in range(degree):
            result = self.multiply(result, element)
        return result

    def inverse(self, eta):
        return self.add(*(self.power(self.scale(-1, eta), degree)
                          for degree in range(self.chain_top + 1)))

    def evaluate(self, element):
        return element.get(self.y, 0)


def row_coordinates(algebra, n, k, shared):
    coords = []
    for block in range(k):
        for row in range(n):
            factors = [algebra.one]
            for label in range(n - 1):
                number = block * (n - 1) + label
                coordinate = algebra.boolean(number)
                if row == (n - 1 if shared else label):
                    coordinate = algebra.add(coordinate, algebra.chain(0 if shared else number))
                factors.append(coordinate)
            coords.append(factors)
    return coords


def check_visible_words(algebra, coords, n, k):
    for word in product(range(n), repeat=n * k):
        element = algebra.one
        for row, label in enumerate(word):
            element = algebra.multiply(element, coords[row][label])
        expected = int(all(len(set(word[b*n:(b+1)*n])) == n for b in range(k)))
        assert algebra.evaluate(element) == expected


def check_top_rigidity(n, k, prime):
    degree = (n - 1) * k
    algebra = Algebra(degree, degree, prime)
    coords = row_coordinates(algebra, n, k, shared=False)
    check_visible_words(algebra, coords, n, k)
    for block in range(k):
        for label in range(n - 1):
            row = coords[block*n + label]
            last = coords[(block+1)*n - 1]
            # This upper triangular mixing is invertible in every tested field.
            numerator = algebra.add(*row[label+1:])
            comparison = algebra.add(*last[label+1:])
            eta = algebra.add(*row[1:])
            shifted = algebra.multiply(numerator, algebra.inverse(eta))
            assert algebra.power(numerator, degree) == algebra.power(shifted, degree)
            assert (algebra.evaluate(algebra.power(shifted, degree))
                    - algebra.evaluate(algebra.power(comparison, degree))) % prime == 1


def check_first_order_response(n, k, prime):
    degree = (n - 1) * k
    algebra = Algebra(degree, degree + 1, prime)
    coords = row_coordinates(algebra, n, k, shared=True)
    check_visible_words(algebra, coords, n, k)
    shifts = [b + 1 for b in range(k)]
    units = [algebra.add(algebra.one, algebra.scale(a, coords[(b+1)*n-1][1]))
             for b, a in enumerate(shifts)]
    multiplier = algebra.one
    for unit in units:
        multiplier = algebra.multiply(multiplier, unit)
    for block in range(k):
        row = coords[(block+1)*n - 1]
        inverse = algebra.inverse(algebra.scale(shifts[block], row[1]))
        for numerator in row[1:]:
            assert algebra.evaluate(algebra.power(numerator, degree)) == 0
            new_coordinate = algebra.multiply(numerator, inverse)
            value = algebra.evaluate(algebra.multiply(multiplier, algebra.power(new_coordinate, degree)))
            assert value == (sum(shifts) - degree * shifts[block]) % prime


if __name__ == "__main__":
    for n, k in [(2, 2), (2, 3), (3, 1), (3, 2), (4, 1)]:
        for prime in [2, 3, 101]:
            check_top_rigidity(n, k, prime)
            check_first_order_response(n, k, prime)
        print(f"Chart checks passed for n={n}, k={k} over F2, F3 and F101.")
~~~
