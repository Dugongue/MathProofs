# Full second-order cardinal truth in a Hilbert ball

Let $`K`$ be a real Hilbert space of infinite Hilbert dimension $`\lambda`$, and $`B`$ its closed unit ball. Form the simple graph $`D(K)`$ of all nonempty weakly closed convex subsets of $`B`$, adjacent just when disjoint. Only adjacency is named.

**Theorem.** The first-order theory of $`D(K)`$ is uniformly equivalent by sentence translations to first-order truth in $`(H_{\lambda^+},\in)`$ and to full second-order truth on a pure set of size $`\lambda`$. In particular there is a single first-order sentence selecting, among these graphs, exactly the Hilbert dimension equal to the first beth fixed point $`\theta`$. In that dimension this gives the [fixed hierarchy theorem](Hierarchy.md).

## Geometry in the graph

Inclusion is reverse inclusion of open graph neighborhoods, since any point in a difference provides a singleton witness. Minimal elements are the points. Membership, the whole ball and the closed segment between two points are definable, the last as the least element containing both. This defines strict betweenness and collinearity of distinct triples. Weakly closed convex sets here coincide with norm-closed convex subsets of the ball by Hahn–Banach separation.

Choose a point $`o`$ such that for every other point $`q`$ there is a point $`r`$ with $`o`$ strictly between $`q`$ and $`r`$. These are exactly the norm-interior points. Interior points permit a short extension and points on the unit sphere are extreme by strict convexity.

Call a graph element a slice if it contains $`o`$ and contains the entire portion in $`B`$ of each line through two of its distinct points. These are exactly
```math
B\cap(o+M)
```
for closed linear subspaces $`M`$ of $`K`$. Indeed, translate the element by $`-o`$ and take all positive dilates. Their union is a vector space by convexity and line extension through $`o`$. Its intersection with $`B-o`$ is the translated element, again by line extension. It is closed because $`B-o`$ contains a neighborhood of zero. Any convergent sequence and its limit can be scaled by one positive factor into that neighborhood, where relative closedness applies. The converse is immediate.

Choose a convex graph element $`C`$ containing $`o`$. Let $`S`$ be its extreme points other than $`o`$, defined using strict betweenness. Require that the only slice containing $`S`$ be $`B`$, and that for each $`s\in S`$ some slice contain $`S\setminus\{s\}`$ and omit $`s`$. These first-order requirements say exactly that the vectors $`s-o`$ form a total minimal system, meaning they span densely and none belongs to the closed span of the others.

Such choices exist. Take $`o=0`$ and the closed convex hull of zero and an orthonormal basis. In basis coordinates this is the set of nonnegative vectors with every finite coordinate sum at most one, by finite truncation. Zero and each basis vector are extreme. Two positive coordinates allow a small transfer in either direction, and a single positive coordinate strictly below one allows a small variation. These exhaust the remaining points.

For every choice, $`|S|=\lambda`$. Totality gives a dense rational span, hence $`\lambda\le |S|`$ since $`S`$ is infinite and the density of $`K`$ is $`\lambda`$ by the orthonormal basis and its rational span. Minimality makes $`S`$ discrete, as every $`s`$ is separated from the others by positive distance to a closed affine subspace. A metric space of density $`\lambda`$ has a base of size $`\lambda`$, so $`|S|\le\lambda`$. Every subset of $`S`$ is its intersection with a slice by taking the closed span of the corresponding differences and using minimality for every omitted point.

## Encoding an arbitrary graph by one convex set

For a simple graph on $`S`$ take the closed convex hull $`F`$ of $`o`$ and the midpoints of all its edges. Read an edge between distinct $`s,t`$ exactly when their open segment meets $`F`$. This test uses only the graph language.

For each $`s`$ choose a continuous linear functional $`\ell_s`$ taking value one on $`s-o`$ and zero on every other difference. For example, use the orthogonal residual of $`s-o`$ from the closed span of the others, divided by its squared norm, as representing vector. For a missing edge $`st`$ the affine functional
```math
x\longmapsto(\ell_s+\ell_t)(x-o)
```
is one on the whole segment from $`s`$ to $`t`$, yet at most one half on the generating points of $`F`$ and hence on $`F`$. This proves exact decoding without requiring definability of the midpoint itself.

Split $`S`$ into two disjoint sets in bijection, with the bijection specified by one such cross graph. This is a first-order choice and forces both sizes to be $`\lambda`$. Every binary relation on the first side is obtained by a cross graph using the chosen bijection. All subsets are available. The [rooted collapse construction](Hierarchy.md) gives $`H_{\lambda^+}`$.

## Upper translation and identification of the dimension

Inside $`H_{\lambda^+}`$ the largest cardinal is $`\lambda`$. Represent $`K`$ as $`\ell^2(\lambda)`$ by the Hilbert basis theorem. Each vector is available individually as a countably supported list of coordinates and reals, since for each positive threshold only finitely many coordinates exceed it in absolute value. Finite partial sums characterize the norm, so norm inequalities are absolute. A closed nonempty subset of the ball is represented by a nonempty dense list of at most $`\lambda`$ points in it, using the metric base bound. The list belongs to $`H_{\lambda^+}`$. Membership in its closure is expressed by arbitrarily close approximation. Check convexity on the closure by quantifying over individual vectors and real coefficients, compare codes by equal membership, and test disjointness by absence of a common vector. This translates every graph sentence back.

Full second-order quantification on a pure set of size $`\lambda`$ suffices for the same collapse proof and conversely every finite-arity relation on $`\lambda`$ belongs individually to $`H_{\lambda^+}`$. For the dimension assertion translate the sentence that there is a beth sequence through the largest cardinal, which first equals its index at that cardinal. All subsets of a set of hereditary size at most $`\lambda`$ belong individually to $`H_{\lambda^+}`$, so a powerset claimed there is correct whenever it exists as an element. Cardinal comparisons and suprema along the given sequence are correct as well. In dimension $`\theta`$ the entire sequence and the witnesses for every successor step fit. Hence this one sentence selects exactly that dimension.

There is also a description of the chosen space using Hilbert spaces alone and well-orders. Among uncountable dimensions take the least one with the following property. For any smaller-dimensional closed subspace and any well-order of its orthonormal basis, start with a separable infinite-dimensional Hilbert space. At each successor replace $`M`$ by the square-summable functions on the set of orthogonal projections of $`M`$, and at limits take the Hilbert sum of all preceding spaces. Through the indicated order type inclusive, dimensions must stay strictly below the chosen dimension.

Indeed for infinite dimension $`\mu`$ there are $`2^\mu`$ orthogonal projections. Basis subsets give that many, and a bounded operator is determined on the basis with at most $`2^\mu`$ choices per vector by countable support. Thus the tower has dimensions $`\beth_\alpha`$, also at limits by cardinal addition. The order types tested are precisely all ordinals below the candidate initial ordinal. By continuity the condition first holds at $`\theta`$.
