# Relative rank approximation and almost complete bijections

**Theorem.** Suppose a fixed ordinary MSO transduction on a nonuniversal host supplies binary matrices $M$. For every $\epsilon>0$ there is a fixed ordinary MSO transduction with unary advice supplying matrices $T$ on the same coordinates of uniformly bounded clique-width such that
$$
 \operatorname{rk}(M+T)\le\epsilon\operatorname{rk}M.
$$
The width bound and formula can depend on $\epsilon$. If $M$ is symmetric and alternating one can take $T$ symmetric and alternating. For a square nonsingular matrix of size $n$ one can also supply a bijection between subsets of the two shores of size at least $(1-\epsilon)n$. It need not follow entries equal to one.

## Approximation

Write $r=\operatorname{rk}M$. Empty or zero matrices require no argument. Collapse duplicate columns by equality of their full words, choosing one per class. There are $m\le C r$ remaining columns by [linear traces on a row basis](Consequences.md). For a fixed positive integer $d$, join rows when they differ at no more than $d$ of these columns. One root per component gives a family of rows separated by at least $d+1$ in Hamming distance. All its traces on any nonempty subset of the columns have size at most a constant times the size of that subset, meaning the number of distinct traces. By [Haussler's packing lemma in the form of Dreier et al., Lemma 27](https://arxiv.org/pdf/2607.10941), the number of components satisfies
$$
 t\le\max\{1,C' m/(d+1)\}.
$$
Here $C'$ is independent of $d$ because this step uses the original row family on a restriction.

Write $B$ for the operation sending a vector on the rows to its values at the component roots repeated over their components. In matrix notation let $T=(1+B)M$. Its entries are supplied by connectivity and the root marks. Every root row is zero. Along every edge of the comparison graph, the difference of the two rows of $T$ is precisely their original difference. Restricting to the representative columns, the [component compression theorem](../SeeseCrossings/Compression.md) with singleton errors gives bounded width for this restriction of $T$. Repeating equal columns preserves bounded width, by duplicating leaves in a clique expression. The rank error is at most $t$.

Choose $d$ so $C'C/(d+1)\le\epsilon$. If $r<1/\epsilon$, take $T=M$ instead. Such matrices have boundedly many distinct rows. A finite choice between formulas is allowed. This proves the first assertion.

For a symmetric alternating matrix use the same row partition and take
$$
 T'=(1+B)M(1+B)^\top .
$$
This is alternating and its error has rank at most $2t$, by subtracting one factor at a time. It has bounded width because the right-hand operation on $T$ just adds each column's root column. Root links form supplied stars, so [joint width](../SeeseOneSided/Covers.md) applies to $T$, the links and the copy identifications. Use half the error allowance.

Finally if $M$ is square and nonsingular, then $T$ has rank at least $(1-\epsilon)n$. Mark a square nonsingular minor of that size or larger, rounding up. Apply the [balance lemma](Blocks.md). $\square$

## Sharper statement with a fixed formula

At fixed $d$, for square nonsingular matrices the matching size can be taken to be $n-t+1$ for $n>0$. Instead of erasing all the root rows use one distinguished root as an extra original row. The resulting left operator has kernel the component-constant vectors zero on that root, so the new matrix has rank $n-t+1$. Changing one row of a bounded-width matrix preserves bounded width by a unary mark on its neighbors.

For terminal applications suppose the interior of a minimal linkage of order $k$ has adjacency $M$. If the comparison graph above has $t\le ck$ components for fixed $d,c$, the symmetric approximation has error at most $2ck$ independent of the number of interior vertices. The [bounded-width approximate inverse argument](../SeeseLinks/Sparse.md) gives growing terminal matchings by choosing the free diagonal appropriately. This applies also to the hidden low-rank decomposition of [the perturbation theorem](Perturbation.md) by using its approximant directly.

The relative approximation alone does not give the terminal result in general. For a mixed matrix of size $n=|I|+k$, a bijection missing $\epsilon n$ positions on each side guarantees only $k-\epsilon n$ terminal pairs. The terminal order $k$ can be a vanishing fraction of $n$. Letting the formula grow with $n/k$ would invalidate the fixed-formula requirement of terminal synchronization.
