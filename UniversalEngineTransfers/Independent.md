# Independent changes of law and continuous retractions

Let $n\ge3$, $k=n-2$, and mark an identity block $I_n$ in a zero-one matrix $C$. On $Y_t=\{(p,q):p^\top Cq\le t\}$ let $D$ be the disjoint-support sphere of that block. Fix $0\le t<1/n$.

A particularly simple reduction assigns each row $i$ a probability law $a_i$ on $n$ labels and each column $j$ a law $b_j$ on the same labels. The marked rows and columns must go to the corresponding unit vectors. Require

$$
a_i\cdot b_j\le C_{ij}\qquad\text{for every pair}.
$$

Then independent input laws are sent to the two mixtures $u=\sum_i p_i a_i$, $v=\sum_j q_j b_j$ with $u\cdot v\le p^\top Cq$. Since identical laws have inner product at least $1/n$, take the positive and negative parts of $2(u-v)/\|u-v\|_1$. They define a retraction onto $D$ fixing it pointwise.

**Theorem.**

* If each column has at most $n-1$ zeros, a deterministic choice of the laws always exists, even for countably infinite matrices. The resulting retraction has Lipschitz constant at most a constant times $(1/n-t)^{-1/2}$ in total variation metrics.
* For finite matrices with at most $n$ zeros per column, existence of the independent laws is NP-complete for each fixed $n$. Hardness already holds on inputs whose sublevels admit continuous retractions at **every** $0\le t<1/n$.
* The same NP-completeness holds when requiring only $a_i\cdot b_j\le C_{ij}+\varepsilon$ with fixed $0\le\varepsilon<1/\lfloor(n+1)^2/4\rfloor$. The error allowance does not enlarge the feasible family in this range.

Thus at the first column budget allowing a failure of the independent reduction, the topological observation can remain affirmative throughout the whole level interval.

## Deterministic reductions and rounding

A deterministic reduction colors the rows and columns with labels $1,\ldots,n$ respecting the marks, so each zero entry joins different labels. Equivalently color the rows first, requiring every column zero set to miss at least one label, and for each marked column require that it miss its prescribed label. For column size at most $n-1$ the marked columns already have $n-1$ zeros in the block. Color unmarked rows arbitrarily, and choose a missing color for each remaining column.

The Lipschitz estimate follows from

$$
\|u-v\|_2^2=\|u+v\|_2^2-4u\cdot v\ge4(1/n-t).
$$

Taking mixtures is nonexpansive in $\ell^1$, as is splitting a signed vector into positive and negative parts with the sum norm. Normalization therefore gives the stated bound.

If two laws on $n$ labels have a common maximizing coordinate then

$$
a\cdot b\ge\frac{1}{\lfloor(n+1)^2/4\rfloor}.
$$

Indeed each law is a convex combination of uniform laws on nonempty superlevel sets, all containing that coordinate. For any such sets $U,V$ of sizes $r,s$ and intersection size $h\ge1$, the overlap is $h/(rs)$. Fixing $r$, the union bound gives $s\le n-r+h$, so

$$
rs/h\le r\big(1+(n-r)/h\big)\le r(n-r+1)\le\lfloor(n+1)^2/4\rfloor.
$$

A pair of uniform laws on two sets meeting in one label, with union the whole palette and sizes as equal as possible, attains equality. Consequently under the stated strict error bound choosing any maximizing label separately at each row and column gives a deterministic solution. This proves membership in NP and the equivalence for approximate laws. Sharpness here concerns this common-maximum estimate.

## Reduction with an affirmative continuous answer

Use [not-all-equal 3-SAT](https://ocw.mit.edu/courses/6-890-algorithmic-lower-bounds-fun-with-hardness-proofs-fall-2014/98f3528e0b2057f19a7a8c48ea15041b_MIT6_890F14_Lec4.pdf#page=3). Each column below is specified by listing its zero rows. Start with the $n$ anchor rows and the $n$ marked columns of $I_n$, adding no further zeros to those columns.

Use variable rows with palettes the two-element subsets of $\{1,2,3\}$. To forbid label $i$ on a row $X$, take a column with zero set $X$ together with all anchors except $i$. Do this once for each label outside the prescribed palette.

**Wires.** Suppose $X,Y$ have different palettes $\{x,c\},\{y,c\}$. To forbid the assignment $(x,c)$ take a column whose zero set consists of $X,Y$ and all anchors other than $x,c$. The reversed assignment is impossible already since $Y$ cannot take $x$. Analogously forbid $(c,y)$. This enforces the bijection between palettes carrying the common label to itself. Traversing the three distinct palettes in a cycle gives the transposition on the starting palette, as one sees by following the common and noncommon labels. Hence any desired bijection between the two-element palettes is realized by a bounded path of these wires, also when the endpoint palettes coincide. Use a positive-length path with fresh internal rows for every occurrence, for example a trip around the cycle twice if an identity on the same palette is needed.

**Clauses.** Use one central row per Boolean variable and a fresh row per literal occurrence. Connect each occurrence to its variable by the required wire path, including negation when needed. In a clause assign the ordered false and true colors for its three occurrences to be $(1,2),(2,3),(3,1)$ respectively. Take one column consisting of the three occurrence rows and the anchors $4,\ldots,n$. It sees every color exactly in the two excluded cases of all false and all true. This proves equivalence to not-all-equal satisfiability with polynomial size and at most $n$ zeros in each column.

## Why the constructed spaces always retract

Let $K$ be the complex generated by the column zero sets. Every unmarked column used above has $n$ vertices and so contributes an $(n-1)$-simplex. The marked sphere has dimension $n-2$. We show that all the top simplices can be removed by elementary collapses preserving that sphere.

First collapse each clause simplex using the facet obtained by dropping one occurrence. The two remaining occurrence rows never appear together in a wire or in another clause, so the facet is free.

The graph of wire paths is a forest, with distinct occurrence leaves even when a variable is repeated. Peel leaf edges one at a time. If $X$ is a leaf and $Y$ its neighbor in the notation above, use first the simplex forbidding $(x,c)$. Its facet obtained by dropping $Y$ contains $X$ and the anchor $y$. No remaining wire at $X$ other than the same edge exists. The other simplex on this edge omits $y$. The only unary column that could contain that entire facet would omit $x$ or $c$, both allowed at $X$. Hence this facet is free. The other simplex on the edge now has a free facet containing the pair $X,Y$, obtained by dropping one anchor. Remove it too.

Finally a unary column forbidding $i$ on $X$ can be collapsed by dropping an anchor allowed at $X$. No other unary column contains the resulting facet, and all higher wire and clause simplices are gone. All removed facets used unmarked rows.

The row complex at level $t<1/n$ is exactly $K$. Any nonface with at most $n$ vertices has game value at least $1/n$. A larger newly appearing face would therefore require a full boundary on $n+1$ vertices already in $K$. This is impossible, because none of the $(n-1)$-simplices of such a boundary could be first to disappear by a free facet. Thus the collapses apply throughout the interval. The remaining complex has dimension at most $k$, so the identity on its marked $k$-sphere extends by connectivity of $S^k$. Composing with the collapse retraction and using the comparison on marks in [Spectra.md](Spectra.md) gives an actual continuous retraction on each expected-cost sublevel.
