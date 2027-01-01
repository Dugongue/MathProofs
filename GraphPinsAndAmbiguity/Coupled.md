# Several primitive actions without the orbit partition

This chapter uses the [row-distance and reconstruction lemmas](Local.md) and the polynomial-time permutation group operations in [the pinning proof](History.md). Graphs are finite, simple and possibly vertex-colored. Logarithms are binary. A promise on a source graph does not require extra data in the input. Negative pairs always have zero accepting paths.

**Theorem 1.** Suppose each nonsingleton vertex orbit of the full source automorphism group has primitive induced action. For any fixed rational $c>0$, if the number of vertex orbits is at most $r=O(1+c\log(n+2)/\log\log(n+4))$, then isomorphism has a polynomial-time verifier with $2^{O(r\log^3(n+2))}$ accepting paths at most. Here $r$ is an explicit integer bound, for example $1+\lfloor cL/\lceil\log(L+1)\rceil\rfloor$ for $L=\lceil\log(n+2)\rceil$. The bound uses no generators or orbit labels. If the orbit partition is given correctly on the source, $2^{O(r\log^2(n+2))}$ suffices, with arbitrary $r$ in this latter statement.

A more general form handles any number of orbits with a constant excess over the number of input colors. Its bound depends on the group left after recognizing the large factors. There are also FewP and UP consequences below.

## 1. Independent parts and faithful actions

Let $\mathcal O$ be the true orbit partition of $G=\operatorname{Aut}(X)$. Join different orbits if the bipartite adjacency is neither empty nor complete. Each connected component supports an independent direct factor $F$ of $G$, since restrictions of an automorphism to the component, extended by the identity, preserve all cross-component relations. Along an edge, the points of one orbit have distinct neighborhoods in the other. Equality would give an invariant equivalence, and if universal would force uniform adjacency by transitivity on the other side. Thus each orbit in the component carries a faithful action of $F$ by propagation along paths. Singleton vertex orbits are isolated. This argument also appears in [the earlier orbit analysis](../FewWitnessesAndSmallSupports/Queries.md).

Given a permutation on one orbit, try to extend it to the entire component preserving each orbit setwise. On a neighboring orbit, match the transported neighborhoods with those on the original list. Distinctness forces the extension. Traverse a spanning tree and verify the whole permutation on $X$. For arbitrary candidate partitions always require distinctness on traversed edges, compatibility with all indicated cells and a direct check of each output as a graph automorphism. Failure need only discard a candidate.

Call a component large here if its faithful actions admit, on **every** orbit $U$, descriptions
$$
 U=\binom{[a]}{t_U}^{\,j},\qquad
 A_a^j\le F^U\le S_a\wr S_j,\qquad
 a\ge 128(t_U^2+jt_U).
$$
Here $A_a$ denotes the alternating group. All other components have $\log |F|=O(\log^2(n+2))$. Indeed, if above this bound with a sufficiently large absolute constant, [Maróti's theorem](https://doi.org/10.1016/S0021-8693(02)00646-4) and the estimate in [Section 5](Local.md) give the displayed description separately on every orbit.

To justify common parameters and coordinates, $F$ is transitive on positions in each description by primitivity. Its displayed $A_a^j$ is the unique minimal normal subgroup. The simple factors are permuted transitively, and the centralizer of their product in the wreath product is trivial. Any other minimal normal subgroup would centralize that product. Thus the simple factors can be indexed identically, and their orders determine $a$. By the classical automorphism theorem for alternating groups ($a\ge7$, see Dixon and Mortimer, *Permutation Groups*, [Chapter 8](https://doi.org/10.1007/978-1-4612-0731-3)), letter labels can be chosen so each factor acts identically on its respective letters throughout. Conjugation on this common normal subgroup determines each wreath element by the same centralizer argument. In particular the action on positions is the same throughout.

Every rectangle $U\times V$ is consequently given by a binary function of the $j$ intersection sizes. In each coordinate the two sets cut the letters into at most four cells, so an odd permutation carrying a pair to another can be corrected by a transposition fixing the latter pair. Hence simultaneous $S_a^j$ acts on the component.

## 2. Recovering one faithful action in a large component

We are given just the cells in the component. Try $a,j\le n$, retaining only possibilities satisfying the displayed conditions on every cell. For fixed $a,j$, the size of each cell determines $t_U$ by strict monotonicity in the allowed range. The following argument concerns the correct trial. All graph identifications are checked as in [Section 4](Local.md).

**Unequal sizes.** Some adjacent cells have different sizes. Use the larger as rows, with parameter $t$, and the smaller as columns, with parameter $q<t$. Connect distinct rows of minimum Hamming distance on this rectangle. By [Sections 2, 3 and 6](Local.md), these edges are exactly the one-letter moves in one coordinate. Indeed, the relation is nonconstant and the common action on positions is transitive, so it depends on every coordinate. For any nonempty changed set of coordinates some slice with the other row coordinates and the column fixed is nonconstant. The smaller-column inequality on these slices is therefore strict for every other move. This recovers the Cartesian power $J(a,t)^{\square j}$ on one orbit.

**Equal sizes.** Write $\Omega=\binom{[a]}t$ and $B=|\Omega|$. First align two cells $U,V$ joined by an edge, meaning that we compute the bijection taking equal hidden tuples to one another. The alignment is needed even when the adjacency on this pair encodes only part of the product structure.

For the binary function of intersection sizes on $U\times V$, consider nonempty sets $S$ of positions with the following property. For fixed values elsewhere the function depends on $S$ only through whether **all** its intersections are $t$. Two overlapping sets with the property have a union with the property. Given any failure of equality in the union, use a set containing the failure to put a failure in the overlap, after which the entries of both sets can be freely reset while keeping that failure.

The inclusion-maximal such sets are disjoint and, if any exist, partition the positions into parts of equal size $h$ by transitivity. The equality criterion of [Section 3](Local.md) now determines the minimum-distance graph on $U$ for this rectangle.

* With no such sets the graph is $J(a,t)^{\square j}$.
* Otherwise the graph is the Hamming graph $K_{B^h}^{\square(j/h)}$. Changing any one whole part gives a minimizing pair, since its effect on the relation depends only on equality in that part. More explicitly, the relation is invariant under every simultaneous permutation of the $B^h$ symbols of that part on both sides, and this takes any two distinct part values to a single-step pair. No move across parts minimizes, by the equality criterion and maximality.

The degree in the second case is $j(B^h-1)/h$, strictly increasing with $h$. At $h=1$ it exceeds $jt(a-t)$ if $t>1$, since a Johnson vertex then has nonneighbors. If $t=1$ the singleton sets always have the property. Thus the degree determines which reconstruction to use.

In either reconstruction take the product $K$ of the symmetric groups on the recovered letter sets, using the compressed alphabets in the Hamming case. This is the same base group as in the hidden model by the description of all graph identifications in [Section 4](Local.md). Each generator on $U$ extends uniquely across the rectangle to $V$ by distinct neighborhoods. It acts there in exactly the same way under the hidden alignment. For each $x\in U$, the point stabilizer $K_x$ fixes exactly one point on $V$. On a Johnson coordinate the stabilizer of a $t$-set has precisely that fixed $t$-set since $a>2t$, and on a Hamming coordinate the alphabet has at least three symbols. Computing these stabilizers and their common fixed points gives the desired alignment. Only the rectangle is used to extend these generators, which need not act on the whole component.

Compose alignments along a spanning tree. With all the cells identified with one root cell, give each ordered pair of root points the vector of their entries across every ordered pair of cells, including internal adjacency. For just one cell use its adjacency directly.

The automorphism group of this vector table is precisely the projection of $F$. Indeed acting identically on the aligned copies suffices, and every member of $F$ acts identically there. Thus minimum row distance in the table recovers $J(a,t)^{\square j}$ by [Section 3](Local.md), applied to the color indicators as in Section 6 there. Any equality for a nonsingle-step move would give all permutations on the changed subtuples simultaneously, contrary to the upper wreath bound.

**Finishing both cases.** From the recovered Johnson power take generators of its base $S_a^j$ and the $j!$ permutations of positions. Try to extend each from this one orbit by the procedure of Section 1. Every base generator extends, since reconstruction respects the base and simultaneous letter permutations are available. Each positional permutation in the image then extends too. These generate all of $F$ by faithfulness and the upper wreath bound. The cost is polynomial since $j!\le a^j\le n$.

Consequently for any proposed partition $\Psi$ there is a deterministic polynomial-time procedure returning a subgroup $T(\Psi)\le G$, by collecting the checked generators for every component and parameter trial. On the true partition it contains the full product of the large factors. Wrong trials cause no issue. Reject malformed identifications, use only the stated parameter bounds, and retain only directly verified permutations with the indicated support and cell preservation. We can augment $T(\Psi)$ by any other deterministically computed subgroup of $G$, for instance the pointwise group of [History](History.md).

## 3. Verifying a hidden partition and counting choices

Let $\mathcal P$ be a family of allowable partitions with polynomial-time membership for which **all coarsenings in the family of any one member** can be listed in polynomial time, including itself. Suppose $\mathcal O\in\mathcal P$. Examples include

* at most $r$ cells as in Theorem 1, since $r^r$ is polynomial,
* refinements of the input coloring with at most a fixed number $b$ of extra cells, since every allowable coarsening uses at most $b$ pairwise merges.

The weight test in [Few, Section 2](Few.md) gives another family, without a size bound here. Require each cell to have mass below two and at most a fixed number $b$ of cells to have mass below one. Each coarsened cell can contain at most one original cell of mass at least one. Thus any allowed coarsening uses at most $b$ merges.

Put $L_0=T(\mathcal O)$, $Q=[G:L_0]$. The following bound needs no primitivity. It works with any deterministic polynomial-time subgroup procedure $T$.

**Lemma.** On this promise there is a verifier with at most $Q^{2k+1}$ accepting paths, $k=\lceil\log(n+1)\rceil$.

First observe that for any permutation group $J$ on the vertices there are $k$ elements of $J$ generating a subgroup with the very same orbits. Starting with the trivial group and $s$ current cells, choose $g\in J$ fixing at most $o(J)$ cells setwise, where $o$ counts orbits. Indeed for a current cell $C$ in a $J$-orbit $U$, the probability of setwise fixation for uniform $g$ is at most $|C|/|U|$ by following one point. Sum over cells. On adjoining $g$, every cell not fixed lies in a union of at least two current cells, so the new excess over $o(J)$ is at most half the old one. Iterate and pad by identities. This is an existence argument only.

Guess a partition $\Pi\in\mathcal P$ in canonical order and compute
$$
 D=D(\Pi)=\langle T(\Psi):\Psi\in\mathcal P,\ \Psi\text{ coarsens }\Pi\rangle.
$$
Guess $k$ automorphisms $g_i$ of $X$ and an isomorphism $f$ to the target. Require each to be the lexicographically least in its right-multiplied coset $g_iD$ or $fD$. Require $\langle D,g_1,\ldots,g_k\rangle$ to have orbit partition exactly $\Pi$. Use one encoding per record. The true partition works by the preceding observation for $G$, replacing the chosen elements by least representatives without changing the group generated together with $D$.

For any accepting partition $\Pi$, the actual partition coarsens it, so $D$ contains the same $L_0$ on every branch. For a fixed $\Pi$ there are at most $Q^{k+1}$ choices. There are at most $Q^k$ such partitions. Indeed apply the observation separately to the generated subgroup on each accepting branch. Replace those auxiliary elements by least representatives modulo **$L_0$**, then take the orbits of the group they generate together with $L_0$.

This recovers $\Pi$, since the new group contains the auxiliary elements and is contained in the original generated subgroup. There are $Q^k$ auxiliary lists across all branches. This second use of the observation avoids treating the partition-dependent $D$ as fixed.

In Theorem 1 the product of the orders of the remaining components bounds $Q$, and each such order has logarithm $O(\log^2(n+2))$. The lemma proves the first bound. With named true cells use the least comparison modulo $L_0$ directly. More generally only the number of remaining nontrivial components enters the exponent in this calculation. If $Q=1$, the hidden partition construction is unambiguous. It also computes the full group unambiguously on that promise by taking the target equal to the source, since $D=G$ on the unique path.

## 4. A FewP version with arbitrary large components

Fix positive integers $b,d$ and a nonnegative integer $k_0$. Use either allowable family of Section 3, with $b$ the excess bound in its second example. Retain the primitive-orbit assumption. Suppose the independent components can be divided into two collections.

1. In the first collection the descriptions of Section 1 hold on each component with $|F|>n^d$.
2. The product $R$ of the other component groups has order at most $n^d$. Some $k_0$ elements of $R$ generate a subgroup transitive on each of its nonsingleton orbits.

There is a polynomial-time verifier with at most $|R|^{k_0+1}$ accepting paths. Neither the division nor the groups are supplied. For example the second transitivity hypothesis holds with $k_0=2$ if each remaining nontrivial component group is almost simple with nonabelian simple socle. Its socle is transitive in each faithful primitive action since the orbits of a normal subgroup are blocks. Choose two generators of each such simple group by the [two-generation theorem](https://www.sciencedirect.com/science/article/pii/S0001870813002569) and take their products across the independent components. Cyclic transitive subgroups work with just one element.

Modify the construction of $D$ as follows. For each component trial separately take the group generated by all its successful lifts, requiring identity off the trial component. Keep this group only if its order exceeds $n^d$ and it acts transitively and faithfully on **each** cell in the component. Check this by computing orbits and comparing the order of each restriction with the whole order. Generate $D$ from all groups so retained over all allowable coarsenings. Use $k_0$ in place of $k$ in the verifier of Section 3.

Every retained group acts trivially on the second collection. Otherwise a cell it acts on meets a vertex orbit there, hence lies inside that orbit by transitivity. The group would embed by faithful restriction in the projection of a second-collection factor, contradicting the order test. On every accepting branch the true partition coarsens the proposal. Hence the correct trials contribute the whole product of the first collection. Thus $D$ equals that fixed product on every accepting branch, and also when the true partition is proposed before any further guesses. The assumed $k_0$ elements then give completeness by least representatives. The $g_i$ uniquely determine $\Pi$ together with this fixed group. There are only $|R|^{k_0+1}$ possible lists including the comparison.

The same proof works with a polynomial-bit computable threshold $M$ instead of $n^d$, with first-collection orders above $M$, individual remaining orders at most $M$, and with any polynomially bounded specified $k_0$ meeting the transitivity hypothesis. The resulting path bound uses the actual product $|R|$ and need not be polynomial. For instance taking $M=2^{C\lceil\log(n+2)\rceil^2}$ for a sufficiently large absolute integer $C$ and $k_0=\lceil\log(n+1)\rceil$ gives a second proof of Theorem 1.

The transitivity, order and orbit hypotheses are promises on the source. The unrestricted bound in [History](History.md) is separate.


**Local variant.** One may instead allow unbounded total orbit excess if each input color splits into at most $r$ true orbits, with $r$ as in Theorem 1, and the support of each first-collection component meets at most a fixed number $s$ of input colors. Require the same split limit per color in $\Pi$. Enumerate sets of at most $s$ colors, choose any union of proposed cells in them, and test all coarsenings of the chosen cells on that union. There are at most $n^{O(s)}2^{sr}(sr)^{sr}$ trials for $r,s\ge1$. Apply the order and faithfulness tests to connected trials there, checking all lifts on the entire graph and requiring identity outside the trial support. Every true first-collection component occurs on every accepting branch, since $\Pi$ refines the true partition, and the proof excluding action on the second collection is unchanged. The same $|R|^{k_0+1}$ bound follows.

