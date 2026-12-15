# How large must the explicit witnesses be?

A finite counting rule can be correct on every input and still fail to give membership in $\#\mathrm P$. Here is a lower bound for two specific strategies on unary input. It applies to **positive** instances and leaves open the possibility of a different verifier or a compressed description.

Put $Q=(m^m)$, the square with $m$ rows of $m$ boxes each, and $n=m^2$. Take $(Q,Q,Q)$. Transposition has no effect.

* In either the symmetric or the exterior model, every nonzero highest vector of this weight uses at least $m!/m^{2m/3}$ distinct tables.
* In the earlier modular rule, every successful black test has at least that many nonzero coordinates, including the black vertex. Thus listing the vertices is too expensive even for one root.
* For the adjacent-raise system, every connected component of columns has at least this many tables. One component alone contains at least $(m!)^m$ tables, in either model.

The first bound grows as $\exp(\Omega(\sqrt n\log n))$. There are infinitely many $m$ with $g(Q,Q,Q)>0$.

## 1. An orbit bound

Take a three-way table $T$ with these margins. Entries can be nonnegative integers or just zero and one. On each axis group levels with identical entire slices. Denote the sizes of the classes containing $i,j,k$ by $a_i,b_j,c_k$ on the respective axes. If $T_{ijk}>0$, then $a_i b_j c_k\le m^2$, since the whole product of the three classes has the same positive entry.

Choose an occurrence uniformly among the $m^2$ occurrences, counting repetitions. Every coordinate is uniform among its $m$ levels. Taking expected logarithms gives

$$
 \sum_i\log a_i+\sum_j\log b_j+\sum_k\log c_k\le 2m\log m.
$$

Choose the axis with smallest sum. If the class sizes there are $r_1,\ldots,r_h$, then $\sum_u r_u\log r_u\le (2m/3)\log m$. The orbit under permuting that axis has size

$$
 \frac{m!}{\prod_u r_u!}\ \ge\ \frac{m!}{m^{2m/3}} .
$$

Use $m!\ge(m/e)^m$ for the growth estimate.

In the decomposition into Schur modules of the symmetric or exterior power of a tensor product of three $m$-dimensional spaces, the highest vectors of this weight are in copies of $\det^m\boxtimes\det^m\boxtimes\det^m$. This is the rectangular case of Schur–Weyl duality, as in *Three-way tables tiled by triples of tableaux*, Sections 2–4. Thus permuting levels on one axis acts by the sign of that permutation to the power $m$. The action on the table basis is by permutations with possible signs in the exterior convention. Support of any highest vector is invariant, proving the first assertion.

## 2. Why reducing modulo a prime does not remove this cost

Recall the operator in *Counting rooted graphs of three-way tables for Kronecker coefficients*. Its integral matrix $A$ sends a multiset table to the sum over exchanges of one unequal coordinate between two occurrences, counting multiplicities, plus $\sum_{i=1}^m 3(i-1)m$ copies of that table. A black test requires a vector $x$ over the field of $p$ elements with $Ax=0$, having coefficient one at the black vertex and its remaining support among the white neighbors. Here $p>L=3n(n-1)$.

In characteristic zero this operator is the sum of three operators $Z-c(Q)I$ on the three fixed-content word spaces, passed to simultaneous coinvariants of the symmetric group on the positions. Here $Z$ is the transposition class sum on positions in one word and $c(\rho)=\sum_i(\binom{\rho_i}2-(i-1)\rho_i)$. Exchanges of equal letters supply the missing $\sum_i\binom{Q_i}2$ copies on each axis. The coinvariant basis consists of orbits, which are precisely the tables. Averaging identifies it equivariantly with the invariant space.

Young's rule and the [content formula for the class sum](https://arxiv.org/pdf/1211.2789#page=10) give eigenvalues $c(\rho)-c(Q)$ on each factor for $\rho$ dominating $Q$. They are nonnegative, with equality only at $Q$. Indeed pair the differences of parts with the strictly decreasing sequence $(\rho_i+Q_i-1)/2-(i-1)$ and sum by parts. The three eigenvalues add, giving integers through at most $L$ since each content sum has absolute value at most $\binom n2$. By semisimplicity the operator is diagonalizable. Its kernel therefore comes from just the three shape-$Q$ factors. Equivalently it is the rectangular highest space above.

The matrix
$$
 P=\prod_{j=1}^{L}(I-A/j)
$$
projects onto that space. For a level permutation $\sigma$ on one axis with action $U$ on the table basis, we have $UP=\operatorname{sgn}(\sigma)^m P$. This rational identity has denominators invertible modulo $p$ and hence still holds in the finite field. If $Ax=0$ there, then $Px=x$ directly from the product. Thus the support argument survives reduction without any hypothesis about modular Schur modules. Every black vertex needs at least $m!/m^{2m/3}-1$ distinct white neighbors.

## 3. An exact count by components and its limit

For arbitrary decreasing margins form the matrix of all adjacent raises, stacking the individual maps. A column is a table. A row is a label (axis and adjacent levels) and one table of the raised weight. A nonzero entry is the number of occurrences giving that move in the symmetric convention. In the exterior convention a move to an occupied cell is forbidden, and the remaining entries have the sign of the reordering of the cells. Different moving lines give distinct output tables in one column.

Join two columns when they meet the same row with nonzero entries. Different components use disjoint rows. Kernel dimensions therefore add over components and the sum is the desired multiplicity by the highest weight criterion. The exterior convention conjugates one shape.

For any fixed positive integer $C$, this gives two functions in $\#\mathrm P$ bracketing the multiplicity for $n\ge1$. For each candidate table explore its component until exhaustion or until finding more than $n^C$ columns. Each neighbor is obtained by a raise and an inverse move, so generating the list is polynomial. In a completed small component accept just the free columns of rational row reduction, using lexicographic column order. The entries have magnitude at most $n$ and the determinant bound gives polynomial bit lengths. In a large component reject every table for the lower count, and accept every table for the upper count. Use a unique encoding of each table and deterministic search. In particular these functions coincide if all components are small.

On square margins the graph contains every one-axis permutation of each table in its component. To interchange two adjacent levels of equal size, leave their common entries fixed and match the surplus occurrences in the two slices in any order. Exchange each matched pair. This is a raise followed by the reverse of another raise to the same row. In the binary case both destinations of the exchange are vacant in their respective slices. Repetition gives the desired interchange, and adjacent interchanges generate all permutations. Section 1 now applies to every component.

There is also a single very large component. Take all tables with cells $(i,j,\sigma_i(j))$ for a permutation $\sigma_i$ chosen independently at each level $i$. These have the required margins. Two consecutive values in one permutation can be exchanged by the same two-move operation along the third axis, keeping all other permutations fixed. This connects all $(m!)^m$ tables. Even identifying tables by permutations of levels on all three axes leaves at least $(m!)^{m-3}$ classes in that component for $m\ge3$.

## 4. Positive instances

Take $m=s^2$. The triple $((s^s),(s^s),(1^{s^2}))$ has coefficient one by the sign twist and self-conjugacy. Sum $s$ copies componentwise, conjugate the first two partitions, then sum $s$ copies of the resulting triple. After conjugation all three shapes are $(s^{s^2})$, so the final triple is $(Q,Q,Q)$. Positivity is preserved by each addition because nonzero highest polynomials multiply to a nonzero highest polynomial in the symmetric algebra.

Consequently the lower count by polynomially bounded components eventually vanishes even on this positive sequence, and every explicit modular graph there is superpolynomial in size. Neither statement addresses the cost of deciding root membership by a method that avoids listing these objects.
