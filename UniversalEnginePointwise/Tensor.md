# From an arithmetic certificate to a sparse tensor

An engine can export its proposed witness as an integral tensor decomposition. A separate checker can verify the full tensor equality and recover a witness even if the terms arrive in another order or from another solver. For finite tests the construction also distinguishes finding a short proof from finding the necessary input bits.

## Interface

The standard-library module [tensor.py](Source.md) accepts sparse quadratic equations. Each term $(c,i,j)$ denotes $c x_i x_j$, wire zero is one, and each equation has right side zero. Introduce an extra wire for each multiplication in a larger arithmetic circuit.

~~~python
from tensor import compile_system, choice_tensor, failure_tensor, self_test

t = compile_system(2, [[(1, 1, 2), (-6, 0, 0)]])
terms = t.encode((2, 3))
assert t.verify(terms) and t.decode(terms[::-1]) == (2, 3)
assert len(t.upper()) == t.r + 1 and t.verify(t.upper())

q = choice_tensor([2, 2], forbidden=[(1, 4)], matrix=[[1, -1, -1, 1]])
assert q.decode(q.encode((1, 0, 1, 0))) == (1, 0, 1, 0)

f = failure_tensor([[1, 0], [0, 0]])
assert f.decode(f.encode((0, 1))) == (0, 1)
assert self_test()
~~~

`compile_system` uses integer variables by default. Its optional `boolean=True` restricts each to zero or one. The optional forbidden pairs impose $x_ix_j=0$. The second factory chooses one bit in each consecutive block, excludes forbidden pairs and requires the supplied matrix times the bits to vanish. Bit positions start at one. A failure matrix has one column per candidate and one row per test, with a nonzero entry recording a successful test. An entirely zero column is the requested failure certificate. For a finite Goldbach window one can use even targets as columns and possible smaller summands as rows, putting one exactly when both summands are prime.

The tensor entries returned by `tensor()` are a dictionary on zero-based triples with missing entries zero. Each decomposition is a list of triples of sparse integer vectors, also zero-based. `verify` checks all entries at any length. `decode` requires length $r$, checks equality and checks the extracted tuple against the input system. The example $x_1x_2=6$ has several solutions. Recovery returns the witness of the supplied decomposition.

**Theorem.** For every factory input the third flattening has an integral left inverse and $r$ columns. Ordinary integral tensor rank is $r$ if a certificate exists and $r+1$ otherwise. Every length-$r$ integral decomposition has a unique term whose first two vectors have nonzero product of pivot coordinates. This product is $\pm1$ and gives an accepted certificate. Every accepted certificate occurs.

## Integral normalization

For Boolean variables store $X_i=2x_i$ and impose $X_i^2=2X_i$. For choices instead impose that each block sums to two in the stored coordinates and that products of distinct entries in a block vanish. These conditions force the same two values over the rationals. For integer variables store $X_i=3x_i$ and three extra coordinates $B_i,C_i,D_i$ subject to
$$
B_i^2+C_i^2+3D_i^2=9+6X_i^2.
$$
Every integral input lifts. By [Blackwell, Durham, Thompson and Treece, Theorem 1(b)](https://arxiv.org/pdf/1508.02694#page=1), the positive exceptions to the ternary form are $9^k(9l+6)$. The number $1+6x_i^2$ is one modulo three. Multiply a representation of this number by three in each coordinate. The executable search by squares is finite and can be expensive in the bit length of $x_i$.

In every rational solution the four stored coordinates are multiples of three in $\mathbb Z_{(3)}$, the ring of rationals with denominator prime to three. Indeed divide all four by three and write the resulting equation as $b^2+c^2+3d^2=1+6x^2$. The valuation at three on the left is the minimum of the individual valuations. The two squares cannot cancel at equal valuation since $-1$ is a nonsquare modulo three, and the last term has odd valuation when nonzero. A negative valuation of $x$ would give an odd minimum with leading unit two modulo three on the right, whereas an odd minimum on the left has leading unit one. Thus $x$ and then $b,c,d$ are integral at three. In particular an integral stored tuple divides exactly by three. For either mode all rational stored tuples coincide modulo one fixed prime, two or three respectively.

## Slices and decoding

Use pivot index zero, ordinary constant index $u=1$, then one ordinary index per stored coordinate. Write the equations in ordinary matrix coordinates as forms $F_h$. Products use $M_{ij}$, linear terms $M_{iu}$ and constants $M_{uu}$. Clear the fixed scaling denominators and include the ties $M_{iu}-M_{ui}$ for all variables including auxiliary ones. A matrix constraint on choices uses the homogeneous linear equation directly in stored coordinates.

Adjoin an extra row $h$ for each form and one extra column $*$, all outside the ordinary part. The first slice is
$$
D=E_{00}+E_{u0}+E_{0u}.
$$
Use a slice for each ordered ordinary pair except the forbidden products, including the within-block exclusions. Writing $f_{hij}$ for the form coefficients, take
$$
P_{ij}=\left(e_i+\sum_h f_{hij}e_h\right)(e_j+e_*)^t .
$$
Also take the units $E_{i0},E_{0i}$ for stored variables, all $E_{i*}$ for ordinary $i$, and $E_{hj}$ wherever a retained coefficient $f_{hij}$ is nonzero. Reserve $E_{hu}$ for every supplied matrix row even when zero. Take each unit just once. For each matrix coefficient $A_{hi}$ subtract $A_{hi}E_{hu}$ from $P_{iu}$. This invertible change of slices leaves $A_{hi}$ only at row $h$, column $*$ in the corresponding slice. The code applies the same change to the third vectors of the decompositions.

Read the coefficient of $D$ at the pivot, read the $P_{ij}$ coefficients at the ordinary entries, subtract and read the remaining units. This gives an integral left inverse. Every matrix in the span has
$$
M_{00}=M_{u0}=M_{0u},\qquad M_{h0}=M_{0*}=0,\qquad
M_{h*}=F_h(M)
$$
and zero entries at forbidden ordinary pairs. In a rational outer product of pivot one, normalize both initial coordinates to one. The extra coordinates vanish, the constant coordinates are one, and the ties identify the stored lists. Hence the equations and exclusions hold. Conversely each lifted solution gives this outer product. After subtracting $D$ and the ordinary multiples of $P_{ij}$, the equations cancel all entries at $(h,*)$, and the remaining positions are listed units. Thus the product can replace $D$ by a triangular basis change. Splitting $D$ into its first column and $E_{0u}$ gives an unconditional $r+1$ terms.

In a length-$r$ decomposition write the flattening as $LY$, with the $r$ vectorized outer products in $L$ and the third vectors as rows of $Y$. The left inverse gives an integral left inverse of the square $Y$, hence $Y$ is unimodular. Thus the columns of $L$ form a basis of the same span and are independent modulo every prime. Divide every nonzero-pivot column by its pivot over the rationals. By integral normalization these normalized products all have the same reduction modulo the chosen prime. Before division they therefore reduce to multiples of one vector. Independence permits at most one such column, and the pivots generate the unit ideal since $D$ belongs to the span. Its pivot is consequently a sign. Reading that column and undoing the scale proves recovery.

## Finite failure tests and the cost of reading entries

For a $b\times m$ matrix with $b,m\ge1$ the failure tensor has shape
$$
(2m+b+3)\times(m+3)\times(8m+b+4).
$$
Indeed there are $m$ ties, one sum equation and $b$ matrix equations. The ordinary block contributes $3m+1$ pairs. There are $2m$ pivot-border units, $m+1$ units in column $*$, $2m$ tie units, one sum unit and $b$ reserved units. Together with $D$ these give the stated count. A zero column is precisely an allowed choice. Distinct input entries occupy distinct tensor positions, each with coefficient one and zero constant part. Thus Hamming distance on inputs equals Hamming distance on the **entire** output array.

For binary inputs the number of designated flips to reach rank $r$ is the minimum column weight. The number to reach $r+1$ is the number of zero columns. Indeed flips can clear a chosen column or insert a one into every zero column and these costs are necessary. Once the fixed part of the tensor is known, certifying rank $r$ requires all $b$ zeros of one column and certifying rank $r+1$ requires one one per column. These are exact certificate costs in the model of revealed entries. An incomplete column can still contain a one and a column without a revealed one can still be zero.

**Query bound.** With only individual entry queries and known dimensions, the worst-case deterministic complexity of deciding between the two ranks on this family is $bm$. Even with two-sided error at most $1/3$ the worst-case expected number of queries is at least $m(b+1)/6$.

For deterministic algorithms answer zero until the last new query in each column, then answer one. Until every column is complete either rank remains possible. Reading every entry suffices. For randomized algorithms put one uniformly random one in each column, independently. Couple this input with one in which a specified column has been erased, using the same algorithm coins. Since the answers should differ, the probability of querying that column's hidden one on the original input is at least $1/3$. Conditional on the other columns and the coins, let $l$ be the number of distinct queries to this column along the erased path. The hit probability is $l/b$. On the original input the expected number of queries to this column is at least
$$
\sum_{i=1}^l \frac{b-i+1}{b}
\ge\frac{b+1}2\frac lb .
$$
Average and sum over columns. Queries elsewhere carry no input information. This proves the bound for the same rank-decision problem with the tensor presented by entry queries.

The bound concerns arbitrary binary tables. It gives no lower bound for generating or analysing tables with additional number-theoretic structure. The compiler needs explicit equations or a finite table and supplies no general solver for the resulting rank instance. The Boolean and choice modes also make no promise that infeasible instances have optimal decompositions over local rings.
