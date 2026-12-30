# A direct test on cells of prime size

The following test needs neither a phase map nor a subgroup. It applies after a deterministic refinement preserving every automorphism of order $p$. The colors may be more restrictive than invariance under the full group would allow.

## 1. Forcing fixed points

Suppose $P$ is a permutation matrix of order $p$ and $M$ commutes with $P$ over $\mathbb F_p$. If $\operatorname{rank} M<p$ then
$$
                     (I+P+\cdots+P^{p-1})M=0 .
$$
Indeed $P-I$ is nilpotent on the invariant image of $M$, with nilpotency index at most its dimension for nonzero image, and the displayed sum equals $(P-I)^{p-1}$. For binary $M$ each column therefore has either zero or $p$ ones on a moving cycle. Rows on that cycle are identical. Row equality, and the analogous column test, give legitimate colors even if the classes are named using input order.

In particular for a graph with no proper nontrivial module on $N>p$ vertices, rank less than $p$ of $A-\lambda I$ for its adjacency matrix $A$ excludes $p$. At an outside vertex the sum over a moving cycle does not involve a diagonal entry, so the cycle would be a module. More generally any such cycle must have a nonconstant edge matrix to another moving cycle. Otherwise every exterior vertex sees it uniformly. That $p$ by $p$ matrix, in the two cyclic orders, is circulant with row sum between one and $p-1$. It is invertible modulo $p$ because the corresponding polynomial has nonzero value at one in $\mathbb F_p[z]/((z-1)^p)$. Thus even an arbitrary diagonal perturbation of $A$ has rank at least $p$ if such an automorphism exists.

## 2. A prime cycle from an invariant matrix

Let $p\ge5$. Suppose a $p$-cycle $\tau$ on a set $C$ commutes with a given matrix $M$ over $\mathbb F_p$ with nonconstant off-diagonal entries. The cyclic subgroup is forced and can be recovered deterministically. For prior work on the prime-order circulant recognition problem see [Muzychuk and Tinhofer](https://doi.org/10.37236/1363). We give an elementary argument using the defining characteristic.

In the unknown cyclic coordinates, $M=f(\tau)$ since a commuting matrix is determined by one column. Its row sum is a constant $d$. In the ring $\mathbb F_p[z]/((z-1)^p)$ the matrix $B=M-dI$ is $(\tau-I)^m$ times a unit, where $1\le m\le p-2$. Indeed zero or a multiple of $(\tau-I)^{p-1}$ would give constant off-diagonal entries for $M$. Use $W=\operatorname{im}B$ unless its dimension is $p-1$, in which case use $\operatorname{im}B^2$. Then $2\le r=\dim W\le p-2$.

In the unknown coordinates $x\in\mathbb F_p$, $W$ is the space of evaluations of polynomials of degree below $r$. All functions are uniquely polynomials of degree below $p$, and a unit step difference lowers every positive degree in that range by one. A unit factor does not change the image.

Choose any $r-2$ positions $S$. The functions of $W$ vanishing there have basis $f_S,xf_S$ in the hidden coordinates, where $f_S=\prod_{s\in S}(x-x_s)$. Evaluating any computed basis gives projective coordinates on the complement of $S$, up to one projectivity. To include a missing point replace it in $S$ by a visible point and repeat. The two charts share $p-r+1\ge3$ points, so three shared coordinates determine a unique aligning projectivity. The full set has $p$ different points of the projective line. Send its one unused point to infinity. The remaining choice is affine, so the subgroup of translations is independent of every choice.

If any required condition fails, no commuting $p$-cycle exists. Otherwise test the unit translation directly. Any possible commuting $p$-cycle generates the recovered group, so testing that one generator suffices.

## 3. Coupled cells

**Theorem 7.** Suppose equitable colors have size at most $p$ and are preserved by all elements of order $p$. Divisibility by $p$ is decidable in deterministic polynomial time under the component conditions below. The conditions hold automatically if $p-1$ is a prime power. If additionally $N<p^2$ or all automorphisms preserve the colors, one also obtains the exact exponent $\nu_p(|\operatorname{Aut}X|)$.

In an equitable partition, the number of neighbors in a given cell is constant on each cell. Smaller cells are fixed pointwise by every order-$p$ element. Join two cells of size $p$ if their bipartite adjacency matrix is neither empty nor full. Any moving cell rotates in one cycle and forces every joined cell to move. Indeed a fixed column would be constant under the rotation, whereas biregularity makes all column sums equal and strictly between zero and $p$. A mixed link from a component to a smaller cell similarly prevents movement of the entire component. Discard those components. Different remaining components interact only through uniform matrices.

For a remaining component a rotation on one cell determines the rest. On any link the columns must all be different. Under a simultaneous rotation they are translates of a proper nonempty subset of a prime cyclic group, which has trivial translation stabilizer. Thus across each edge the image of each column is determined by its transformed neighborhood. Propagate along a spanning tree and check the resulting permutation, including its order and every adjacency. Set it to the identity off the component. Failed propagation for a generator excludes that cyclic subgroup, since a suitable power of any successful rotation of the same subgroup would lift the generator.

The following conditions suffice separately on each component.

* Some cell carries a given or polynomial-time constructible matrix of the preceding kind invariant under every possible rotation of the component. Try in particular its internal adjacency and the matrices $B B^\top$ of its mixed links. The preceding argument recovers the only candidate subgroup. For $p=2,3$ simply try all cycles of one cell.
* All links are matchings or their complements and all internal graphs are complete or empty. Replace the complemented links by their matchings. Identify the cells through the tree matchings. The remaining matchings become permutations on one root cell. A simultaneous cycle must commute with all of them. If they are identities any cycle works. Otherwise one nonidentity permutation must itself generate the wanted subgroup, since the centralizer of a full cycle consists of its powers. Test it.

By Cauchy's theorem divisibility is equivalent to at least one successful component. For the exponent, under either additional hypothesis a Sylow $p$-subgroup preserves the colors. Indeed when $N<p^2$ every nonidentity element in such a subgroup has order $p$, since a permutation of order divisible by $p^2$ requires a cycle of length at least $p^2$.

Within each moving component the projection of the color-preserving group to one cell is faithful on its restriction to the component, by the distinct-column argument. Its order has $p$-valuation at most one since it embeds in $S_p$. Each successful component contributes one independent cycle action. Conversely a Sylow subgroup projects trivially on the unsuccessful components and on smaller cells. Thus the exponent is the number of successes under the stated extra condition.

If neither test applies, a mixed link of degree $2\le d\le p-2$ must have constant off-diagonal common-neighbor counts on both sides. These counts are below $p$, so constancy modulo $p$ implies ordinary constancy. Double counting gives $(p-1)\lambda=d(d-1)$, the symmetric design relation. When $p-1$ is a prime power it would divide one of the consecutive integers $d,d-1$, which is impossible. For general $p$ such links and larger cells remain outside this conclusion.
