# Simultaneous diameter stars and five-part partitions in four dimensions

The four-dimensional Borsuk problem asks whether every set of diameter one has a partition into five sets of diameter strictly below one. See [Chalmers](https://arxiv.org/abs/2611.17375) for a six-part bound and [Xiang](https://hexagonmath.org/pdf/2612.02070v1) for results depending on circumradius. We give a local test independent of the radius. The unrestricted question remains unresolved here.

Take the compact closure $K$ of the set. Call a compact subset good if it is covered by five compact sets of diameter less than one, allowing empty sets. Such covers give partitions by assigning overlaps arbitrarily, and any partition of the original set yields a cover of its closure by closing its finitely many parts.

## A necessary local configuration

If $K$ is bad, it contains an inclusion-minimal bad compact set $M$. Indeed a good compact set has a good compact relative neighborhood by slightly thickening each piece. An intersection of a decreasing chain of bad compact sets must therefore be bad by compactness. Apply Zorn's lemma.

For relatively open $V\subset M$ define $Y_k(V)$ as the set of ordered tuples of distinct points $(y_1,\ldots,y_k)$ in $M$ admitting a **common** $x\in V$ with $|x-y_i|=1$ for every $i$. We use the product Euclidean metric. For every nonempty such $V$ there is a $k$ between one and five for which

$$
\mathcal H^{5-k}(Y_k(V))>0 .
$$

Here $\mathcal H^0$ counts points. More precisely, there are positive integers $s_1,\ldots,s_k$ summing to five such that every nonempty subtuple of indices $I$ satisfies

$$
\mathcal H^{\sum_{i\in I}(s_i-1)}
   \big(\operatorname{pr}_I Y_k(V)\big)>0 .
\tag{1}
$$

Thus one needs simultaneous room for the color ties, including after any subset of the neighbors is forgotten.

## Proof

Choose a nonempty relatively open $O$ with $\overline O\subset V$ and $\operatorname{diam}\overline O<1$. The compact complement $C=M\setminus O$ is good by minimality. Fix a good cover $A_1,\ldots,A_5$ there. Assign five Lipschitz scores on $C$ given by minus the distances to the corresponding sets, using $-2$ for empty sets. Every sufficiently small uniform perturbation leaves each closed set $D_j$ of points where the $j$th score is maximal of diameter less than one, since it stays in an arbitrarily small neighborhood of $A_j$. Ties are retained.

For every such perturbation some $x\in\overline O$ must have a diameter neighbor in each $D_j$. Otherwise the continuous functions

$$
x\longmapsto 1-\max_{y\in D_j}|x-y|
$$

(taken as one for empty sets) have pointwise maximum bounded below on $\overline O$ by a positive constant. Add to each $D_j$ the closed subset of $\overline O$ where its function reaches at least this constant. The enlarged sets give a good cover, a contradiction.

Pick one neighbor per color at the forced point and group repeated neighbors. This partitions the five colors into ordered nonempty blocks $S_i$ of sizes $s_i$. At $y_i$ all scores in $S_i$ are equal. We show that any block pattern failing (1) can be excluded simultaneously with all other failing patterns.

Perturb each score by a separate real constant, with all five constants in a sufficiently small open box about zero. Fix a pattern failing (1) and a witnessing subset $I$. At each retained neighbor impose the equalities with the first color of its block. These are

$$
m=\sum_{i\in I}(s_i-1)
$$

affine equations on the constants. Each nonfirst color occurs only once, so the equations uniquely prescribe its constant term in terms of the other constants and the projected tuple. If $m=0$ the projected set is empty. Otherwise, with the other constants fixed, the prescribed vector is a Lipschitz function of the projected tuple since the initial scores are Lipschitz. Its image has zero $m$-dimensional measure. The projected set is a countable union of compact sets by imposing positive lower bounds on pairwise separation and distance of the center from the complement of $V$. Thus Fubini's theorem applies and the exceptional set of constants has measure zero. There are only finitely many block patterns. Choosing constants outside the union proves (1).

## Consequences and a rank test

In particular if every nonempty compact $M\subset K$ has a nonempty relatively open patch violating (1) for every pattern, then five pieces suffice. A convenient stronger hypothesis tests the original set directly. Call a point exceptional if its unit neighbors in $K$ give linearly dependent vectors $x-y$, so five neighbors always suffice for exceptionality. Suppose the exceptional set lies in a closed good subset $A\subset K$. Suppose also that outside $A$, locally on countably many pieces, each ordered tuple of $k$ distinct unit neighbors varies as a Lipschitz function of its center. Precisely, for each $1\le k\le4$ the incidence set of centers outside $A$ and such tuples is covered by countably many graphs of Lipschitz functions defined on arbitrary subsets of the center space. Then $K$ is good.

Indeed take $V=M\setminus A$ in a putative minimal bad set. For $k$ independent unit directions the centers lie in a countable union of Lipschitz graphs of dimension $4-k$. To see this, localize each direction $x-y_i$ within $\eta$ of a prescribed independent unit vector $u_i$ from a countable dense family. For two centers $x,x'$ in the same piece put $h=x'-x$. The inequalities $|x'-y_i|\le1$ and $|x-y_i'|\le1$ imply

$$
|h\cdot u_i|\le \eta |h|.
$$

Independence bounds the norm of the projection of $h$ onto the span of the $u_i$ by $C(u_1,\ldots,u_k)\eta |h|$. Choose rational $\eta$ small enough to make the coefficient below one half. Such patches cover all independent tuples by continuity of the inverse Gram matrix. Projection of the centers onto the orthogonal complement then has Lipschitz inverse on its image. This proves the graph assertion.

The Lipschitz hypothesis now gives $\mathcal H^{5-k}(Y_k(V))=0$ for every $k\le4$, and $Y_5(V)$ is empty, a contradiction. This includes piecewise smooth neighbor branches with countably many local Lipschitz charts and allows unrestricted stars inside the good closed subset.

## Only pairs and triples need regularity

In fact the branch hypothesis can be dropped for $k=1,4$ and relaxed for $k=2,3$. For pairs and triples respectively it suffices on each of the countably many graphs that the tuple map have modulus

$$
\omega_k(r)=o(r^{(4-k)/(5-k)}).
$$

Indeed the centers in one bounded graph patch above can be covered by $O(r^{-(4-k)})$ sets of diameter at most $r$, by a grid in the projection space and the Lipschitz inverse. Their tuple images have total $(5-k)$-dimensional content at scale $\omega_k(r)$ tending to zero. For $k=4$ the centers are countable by the same projection argument, and each has at most four neighbors outside the exceptional locus when the center is outside $A$ (in fact at most four neighbors in all of $K$). For $k=1$ every neighbor lies on the boundary of the convex hull of $K$, since the unit ball about the center contains that hull and has the neighbor on its boundary. This boundary has zero four-dimensional measure. Indeed for a full-dimensional hull its homothetic copies of ratios below one about an interior point lie in its interior and exhaust its volume in the limit. The lower-dimensional case is immediate.

Thus even Hölder branches of exponents strictly above $2/3$ for pairs and $1/2$ for triples suffice. The rank bound on centers by itself does not transfer to their neighbor tuples under arbitrary continuous maps. Nor have we shown that the dependent stars can always be confined to a closed good subset.
