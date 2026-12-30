# All thresholds for small invariant classes

Use the multiplicity coloring and group $\Gamma$ from [the deficit theorem](Deficit.md). We give a deterministic polynomial-time calculation of $v_p(|\Gamma|)$ under a condition on a canonical refinement. The prime and the degree can both vary. Adding the bundle contribution $F$ gives all Sylow thresholds for the line graph in that theorem.

## Refinement and statement

Start with pair colors equal to multiplicities, including zero, and any invariant vertex coloring, for example one common color. Iterate two refinements while retaining the previous colors.

1. Refine each vertex by the counts of neighbors of every pair color in each current vertex class.
2. Refine each unordered pair by the number of common neighbors in each vertex class joined to both endpoints in the same specified pair color, recording these counts for every pair color.

Here neighbors of a color mean distinct vertices joined in that color in the complete pair coloring. Stop when neither partition splits. There are polynomially many splits and each refinement takes polynomial time. All colors are intrinsic, so $\Gamma$ is unchanged. Call the final vertex classes cells. Every pair color has constant degree inside each cell. Between any two cells each color has constant row degree and constant column degree.

Assume all cells have size less than $2p$. Form a graph on cells of size at least $p$, joining two when the rectangular array of colors between them is nonconstant. Call these edges interactions. A cell with at least two colors on its internal pairs is called an anchor.

**Theorem.** The valuation is computable in deterministic polynomial time if every interaction component consisting of cells of size exactly $p$ satisfies at least one of the following conditions.

* It has an anchor.
* For each interaction in the component, the indicator of every occurring color is a perfect matching or the complement of a perfect matching.
* Some cell of the component has a nonconstant array to a cell of size less than $p$.

There is no additional condition on the cells strictly between $p$ and $2p$. Thus the theorem applies whenever no cell has size exactly $p$. It also applies whenever $p-1$ is a power of two, subject only to the cell size bound.

## How a component contributes

Every $p$-subgroup fixes all vertices in cells of size less than $p$. On any other cell its image has order at most $p$ by the factorial valuation. A nonidentity element there is a single $p$-cycle.

Across an interaction, a $p$-element moving one cell must move the other. Indeed take an occurring binary color indicator and if necessary complement it, so the number of ones per column is positive and at most half the row cell size, hence less than $p$. If the column cell were fixed pointwise, every column would be constant on the moving $p$ rows and therefore zero there. This violates the positive common row degree. The same proof shows a nonconstant array to a smaller fixed cell rules out any movement throughout the component.

A cell of size $p$ and one of size $m$ with $p<m<2p$ cannot interact. For a nonconstant array, an occurring color with row degree $k$ in the $p$ rows and column degree $l$ in the $m$ columns would satisfy $pk=ml$, impossible since $0<k<m$ and $p,m$ are coprime.

Restrict the group to permutations supported inside a single component, fixing the rest pointwise. Each of its $p$-subgroups injects into the action on any one cell by propagation, so its valuation is at most one. A Sylow subgroup of the full group restricts to such actions since it fixes all small cells, and between different components the arrays are constant. Conversely actions supported in distinct components combine independently. Hence the valuation is the number of components supporting a nonidentity $p$-element. In testing one component, discard it immediately if a nonconstant array to a smaller cell occurs.

## Components with an anchor

On an anchor of size $p$ use the [prime cyclic order test](Deficit.md). It either excludes a moving element or gives a generator of the unique possible cyclic subgroup.

For an anchor of size $m=p+t$ with $0<t<p$, choose an internal color of positive degree $d\le(m-1)/2<p$, possible by the presence of at least two colors and regularity. Suppose the moving support is $S$ of size $p$. No vertex outside $S$ in this cell can meet $S$ in that color since it is fixed and $d<p$. Consequently $d\le t-1$. On $S$ this color gives a nonempty proper circulant graph, connected because any nonzero difference generates the additive group of the prime field. Therefore $S$ must be the unique connected component of that color with size $p$. If a necessary test fails, the interaction component contributes zero. Otherwise recover $S$ and apply the prime cyclic order test to the induced coloring on $S$, which has at least two colors by $0<d\le t-1<p-1$.

Take the recovered generator, fixing any other vertices of the anchor. A possible moving element can be raised to a power giving this generator there. Propagate it along a spanning tree of the interaction component. At a tree edge look at the columns of the interaction array as strings indexed by the already treated cell. The prescribed row permutation must transport these strings to their permuted copies. At least one string is nonconstant on the moving support by the low-column-degree argument above. It therefore has $p$ distinct translates. Each must have the same positive multiplicity, which can only be one since the next cell has fewer than $2p$ vertices. This forces a unique cycle on the corresponding columns. All remaining vertices there must be fixed because there are fewer than $p$ of them.

If any step is impossible the component contributes zero. Otherwise verify the assembled permutation on the whole coloring, fixing all other vertices. This last check includes interactions off the tree. Success gives a nonidentity element of order $p$, and failure excludes one by the forced propagation.

## Components without anchors

First suppose the cells are larger than $p$. Take any interaction between sizes $m=p+t$ and $n=p+u$ with $0<t,u<p$. For any occurring color take its binary indicator or complement to arrange a positive row degree $k\le n/2<p$. Let $l=mk/n$ be the column degree. If a moving element exists, each cell has a moving support of size $p$. Fixed rows vanish on moving columns by their degree, so $k\le u$. Consequently

$$
l\le\frac{mu}{p+u}<p.
$$

Fixed columns thus vanish on moving rows as well. Counting the ones in the moving square yields $pk=pl$, so $k=l$ and $m=n$.

If $k\ge2$, two moving rows share a one, whereas a moving row and fixed row never share a one. These common-neighbor counts would make the row cell an anchor. This works also for a complemented indicator because the common count for its complement differs from the original common count by a constant, by regularity. We conclude $k=1$ is necessary. Thus every occurring color on every interaction must be a matching or its complement. If this check fails the component contributes zero.

For cells of size exactly $p$, the matching condition is available by hypothesis in the remaining cases. To check the stated arithmetic special case, take any color of degree $0<k<p$ across a pair of such cells. In the absence of an anchor each pair of distinct rows shares a constant number $\lambda$ of ones. Counting the incidences from one row through its columns to other rows yields

$$
k(k-1)=\lambda(p-1).
$$

When $p-1$ is a power of two it divides one of the consecutive factors. Thus $k=1$ or $k=p-1$, also valid directly for $p=2$.

It remains to solve the matching constraints for a component of common cell size $p\le m<2p$. Replace each complemented matching by its matching and retain all resulting constraints, including multiple matchings between the same cells. Along a spanning tree choose a matching at each edge and identify the cells with a single root set by those bijections. The action must now be the same permutation on each copy. Each remaining matching becomes a permutation of the root set which this common action must commute with. All internal arrays are monochromatic and all other arrays impose no further constraints.

A commuting $p$-cycle exists if the listed permutations have at least $p$ common fixed points. Otherwise, if such a cycle exists, its support is preserved by every listed permutation. On the support each restricts to a power of the cycle, since a commuting map is determined there by the image of one vertex. Some restriction must be nonidentity, so the corresponding permutation has this power as a $p$-cycle factor. There is no room for a second such factor. That factor, extended by the identity, itself commutes with all listed permutations because it is a power of the sought cycle. Test the $p$-cycle factors of all listed permutations for commutation, accepting exactly when some test succeeds or there were enough common fixed points. This also handles a component consisting of just one cell and no constraints.

All steps are polynomial in the explicit graph size. The size restriction and the stated conditions concern only the refined coloring and are themselves decidable in polynomial time.
