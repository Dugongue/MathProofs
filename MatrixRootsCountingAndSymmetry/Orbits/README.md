# Symmetric lexicographic minima of four-by-four matrix orbits

## The result

Let $G=S_4\times S_4$ permute rows and columns independently. In each orbit of nonnegative integer matrices with every row and column sum equal to $n$, read the entries by rows and select the least word. Let $a_n$ count the orbits whose selected matrix is symmetric. Let $b_n$ count all matrices in these orbits, including their nonsymmetric members.

**Theorem.** Put $D=(1-x^3)^2(1-x^4)^2(1-x^6)(1-x^9)$. Then

$$
\sum_{n\ge0} a_n x^n=\frac{P(x)}{(1-x)D},\qquad
\sum_{n\ge0} b_n x^n=\frac{Q(x)}{(1-x^2)D}.
$$

The coefficients in ascending degree are

```text
P = [1,0,2,1,8,9,23,23,43,42,60,59,70,65,76,59,64,48,45,28,33,15,17,9,6,3,1]
Q = [1,24,113,622,2183,6518,13735,23522,36480,50307,62952,74017,80849,84607,
     86473,82583,72583,65640,52613,38832,31038,22545,14922,12225,7746,5655,3144,1191]
```

The possible stabilizer orders are precisely $1,2,3,4,6,8,24,32,36,576$. For example, the series for order 36 alone is $x^9/((1-x^4)(1-x^9))$.

The first identity answers Vladeta Jovovic's conjecture in [OEIS A052281](https://oeis.org/A052281/internal), as revised on 25 November 2026. The distinction from [A333886](https://oeis.org/A333886) is essential. Existence of a symmetric representative alone does not ensure symmetry of the least one. The [Left to Solve record](https://lefttosolve.com/p/oeis-a052281) credits Mapika with a reduction and lists both steps as proved, with the final check pending on 27 December 2026. The [credits data](https://lefttosolve.com/api/solved) attribute those steps to Olinkai and thijsmissiaen. We give an independent, computer-assisted proof with a stabilizer refinement and make no priority claim.

## Proof

A least matrix has its global minimum at the upper left, and its first row is nondecreasing. Subtracting the minimum from every entry preserves all comparisons, symmetry and stabilizers. Adding it back contributes the factor $1/(1-x^4)$. With minimum zero the matrix must have the following form by the row sums and symmetry.

$$
\begin{pmatrix}
0&b&c&d\\
b&c+d-e-f&e&f\\
c&e&b+d-e-g&g\\
d&f&g&b+c-f-g
\end{pmatrix}
$$

The six off-diagonal coordinates range over the nonnegative orthant subject to $b\le c\le d$ and the three remaining diagonal inequalities. The degree is $b+c+d$. In particular the real cone is pointed and each nonzero ray has positive degree.

### Comparisons including ties

Start with the relative interiors of all faces of this cone. For each of the 576 pairs of permutations compare the original word with its permuted word, from left to right. A difference vanishing on all rays gives a tie in that position. A weak sign on all rays with at least one strict sign is strict throughout the relative interior, since a relative interior point is a positive combination of all extreme rays. A positive first difference rejects the piece. A negative first difference settles this permutation in its favor. Complete equality contributes one to the stabilizer order.

For a difference with both signs, cut the cone at zero. Recurse on the relative interiors of the two closed halves and their common section. These three pieces partition the former relative interior because the cutting plane crosses it. Each cut fixes the sign of one additional coordinate comparison on each new relative interior, so recursion terminates. A surviving piece counts one representative per lattice point. Weighting that point by $576/h$ for stabilizer order $h$ gives the second count by orbit-stabilizer.

Here are the exact geometric rules used in [verify.py](verify.py). Store each defining inequality by the set of rays where it vanishes. All faces arise by intersecting such sets, allowing the empty intersection. Indeed the constraints tight at a point define a face in whose relative interior the point lies, since all remaining inequalities are strict there. For a cut retaining $L\ge0$, retain old rays with nonnegative sign and add a ray

$$
L(u)v-L(v)u
$$

for each pair $L(u)>0>L(v)$ spanning a two-dimensional face. Divide by the coordinate gcd. To justify completeness, a new extreme ray is in the relative interior of an old face cut transversely to dimension one, so that face has dimension two. The intersection of all tight sets common to the two rays must then contain exactly those two rays. On a new ray an old inequality is tight exactly when tight on both parents. These rules also construct the initial cone from the orthant.

### Disjoint simplicial pieces

In each surviving closed cone choose the extreme ray $v$ of least degree, breaking ties by the upper triangular entries in row order. For an interior point relative to the span, subtract the largest possible nonnegative multiple of $v$ while remaining in the cone. The multiple is positive and finite by relative interior and positive degree. The residual lies in the relative interior of a unique face $F$ excluding $v$. No proper face contains both $F$ and $v$.

Conversely, for each such $F$, adding any positive multiple of $v$ to a relative interior point of $F$ gives a relative interior point of the original cone. Some constraint tight on $F$ is strict on $v$, so the multiple added is exactly the maximum removable one. This proves disjointness and shows $v$ lies outside the span of $F$. Recursing on $F$ gives independent rays with strictly positive coefficients. The zero cone contributes one empty tuple.

### Lattice sums

For each tuple let $M$ be the six-row matrix of its $k$ primitive columns $v_i$. Write $d_i$ for their degrees. Each strictly positive coefficient splits uniquely as a nonnegative integer plus a number in $(0,1]$. Thus the contribution before restoring the minimum is

$$
\frac{\sum_{t\in(0,1]^k,\ Mt\in\mathbb Z^6}x^{\sum_i d_i t_i}}
     {\prod_i(1-x^{d_i})}.
$$

Let $m$ be the positive gcd of the maximal minors of $M$, with empty determinant one. By the adjugate identity each maximal minor multiplied by $t$ is integral, hence so is $mt$. Enumerate the solutions of $My=0$ modulo $m$ by successive prime factors. Going from modulus $l$ to $lp$, lift each solution by adding $lz$ with each coordinate of $z$ in $0,\ldots,p-1$ and retain precisely the solutions modulo $lp$. At the end replace zero residues by $m$ and divide by $m$ to obtain exactly the required $t$.

### Exact finite calculation

Run `python verify.py` with standard Python 3.10 or later and assertions enabled. The initial cone has 12 rays and 142 faces. The counts of disjoint simplicial pieces by dimension are

| Dimension | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Pieces | 1 | 8 | 27 | 53 | 59 | 36 | 11 |

Among these 195 pieces, the numerator sums have respectively 1, 2, 4 and 8 lattice points on 156, 25, 13 and 1 pieces. The script groups the sums by stabilizer order, restores the minimum factor and clears the common denominator

$$
C=(1-x)^2(1-x^2)^4(1-x^3)^4(1-x^4)^2(1-x^6)(1-x^9).
$$

The resulting polynomial sums are $CP/((1-x)D)$ and $CQ/((1-x^2)D)$. The verifier checks these identities by integer coefficient arithmetic. All terms after clearing have degree at most $\deg C=45$ because the numerator of each piece has degree at most the sum of its ray degrees. The check therefore proves both identities for all $n$. The printed rows give each individual stabilizer series as a list of denominator exponents followed by numerator coefficients. This also verifies the asserted order spectrum and the example. $\square$
