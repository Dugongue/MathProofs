# A projection boundary for integral equations and ultrafilter orders

An ordered test of a relation on $X_1\times\cdots\times X_d$ takes successive ultrafilter quantifiers in a specified order, outermost first. Each coordinate carries a fixed ultrafilter $U_i$. The binary setting is discussed in Gabriel Goldberg's [On products of ultrafilters](https://arxiv.org/abs/2102.04677).

We compare polynomial equalities with solvability of fixed systems of integral bilinear equations with varying right sides. All constructions below are elementary.

## Equality tests

**Theorem 1.** Give each coordinate a label in a finite power of a common field. Every finite Boolean combination of polynomial equalities on the labels has the same answer in all orders.

For one polynomial let $v_i$ be the vector of all required monomials in block $i$, including the constant. The polynomial becomes a multilinear form on these vectors. Choose a subspace $L_i$ of minimum dimension containing $v_i$ almost everywhere for $U_i$. A linear functional vanishes almost everywhere precisely when it vanishes on $L_i$, by intersecting with its kernel and using minimality.

For fixed outer variables the innermost test therefore becomes a finite conjunction of tests obtained by substituting a basis of its subspace. Iteration gives precisely vanishing on the product of all the subspaces. Ultrafilter quantifiers preserve finite Boolean operations, which proves the assertion. Integer labels embed in the rationals.

## A universal projected test

**Theorem 2.** Fix $d\ge2$. There is one system of $3d+3$ scalar integral bilinear equations, with $2d$ varying right sides, whose solvability realizes every relation on a product of $d$ countable sets by injectively labeling each part with pairs of positive integers.

First consider the test on pairs $(w_i,a_i)$

$$
\exists z,u,v\in\mathbb Z,\qquad
(5z+2)u=1+\sum_i w_i,\qquad (5z+2)v=\prod_i a_i .
$$

To implement it take left variables $e,W_i,P_1,P_2,\ldots,P_d,h$ and right variables $f,B_2,\ldots,B_d,z,u,v$. Use

$$
ef=1,\qquad W_i f=w_i,\qquad P_1 f=a_1,\qquad eB_j=a_j\quad(2\le j\le d),
$$

$$
P_j f=P_{j-1}B_j\quad(2\le j\le d),\qquad
hf=5ez+2ef,\qquad hu=ef+\sum_i W_i f,\qquad hv=P_df .
$$

Move variable terms to the left. The anchors are both $1$ or both $-1$ and simultaneous negation preserves every equation. Normalizing to $1$ proves equivalence. There are $1+2d+(d-1)+3=3d+3$ equations in this presentation.

### Encoding

Enumerate the disjoint union of the parts by natural indices, padding if needed. Regard true tuples as $d$-element edges, one vertex per part. At stage $n$ choose a fresh prime $r_E$ for each true edge with maximum $n$, larger than $1+\sum_{j<n}w_j$ and congruent to $2$ or $-2$ modulo five. There are infinitely many such primes. Otherwise take a positive integer congruent to two modulo five and one modulo each prime on the finite list, by the Chinese remainder theorem. Its prime factors could only yield residue $1$ or $-1$, a contradiction.

Let $a_n$ be the product of these new primes, using one for the empty product. Choose $w_n$ positive, larger than the sum of earlier weights, zero modulo every earlier prime and satisfying

$$
w_n\equiv -1-\sum_{j\in E\setminus\{n\}} w_j\pmod {r_E}
$$

for every new prime. These finitely many conditions are compatible by the same remainder theorem. The weights alone ensure injectivity.

For a queried $d$-set $F$, any prime divisor of the product of its $a$-labels is an $r_E$ with $n=\max E\in F$. Modulo this prime the shifted weight sum reduces to

$$
\sum_{j\in F,\ j<n}w_j-\sum_{j\in E,\ j<n}w_j .
$$

Its absolute value is less than the prime. The earlier weights have unique subset sums by domination of all preceding terms. Thus divisibility forces equality of the earlier subsets, which already have $d-1$ elements on the edge side. It follows that $F=E$. Conversely every true edge gives precisely such a common prime. Choose its sign to obtain residue two modulo five. Since $|5z+2|\ge2$, any witness also yields a common prime. This proves universality.

## Exact order patterns

**Corollary.** Let $m$ factors be countably incomplete and the rest countably complete. Group the $d!$ orders according to the relative order of the $m$ incomplete factors. The attainable truth patterns for this one fixed system, allowing arbitrary coordinate label maps, are exactly the unions of these $m!$ classes.

A countably complete factor concentrates on a single value of any countable label by the countable partition property. Substitution removes it from any order. For each incomplete factor choose a natural rank tending to infinity along its ultrafilter. Indeed a decreasing sequence of large sets with empty intersection gives the first exit time, after removing a null intersection if needed. For any prescribed subset of permutations accept exactly rank tuples strictly increasing in one of those orders, ignoring the complete factors. In a given iteration the ranks almost surely increase from outermost to innermost, since each subsequent rank exceeds any fixed finite bound almost surely. Apply Theorem 2 to that countable relation and compose with the rank maps. This also handles constant patterns.

For two factors, agreement for every labeling of this single system is therefore equivalent to countable completeness of at least one factor. This concerns countable labels. Agreement on arbitrary relations on larger spaces is a different question.

These are informal proofs. No priority claim is intended.
