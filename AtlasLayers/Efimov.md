# A simultaneous lower-limit criterion for excluding the Stone–Čech compactification

Write $\mathfrak c=2^{\aleph_0}$ and $\beta\omega$ for the Stone–Čech compactification of the discrete natural numbers. The [Efimov problem](https://webpages.charlotte.edu/~adow/charLTs.pdf) asks whether ZFC proves that an infinite compact Hausdorff space can contain neither $\beta\omega$ nor a nontrivial convergent sequence. The following ZFC result characterizes the first exclusion and gives a simultaneous obstruction imposed by the second. It leaves their coexistence in ZFC open.

The construction is motivated by [Koszmider and Shelah, Theorem 1.4](https://arxiv.org/abs/1209.0177), who use a binary tree of antichains and a two-sided subsequential separation property. Here the obstruction can involve arbitrarily many closed sets with empty total intersection and no disjoint pair. We keep intersections across different rows and use a common map on ultrafilters.

## A criterion

Let $K$ be compact Hausdorff. Consider a family of nonempty open sets $U_{i,n}$ indexed by $i\in I$ and $n<\omega$, where $|I|=\mathfrak c$. Within a row the sets are pairwise disjoint. Require that for each nonempty finite $F\subset I$,
$$
 U(F,t)=\bigcap_{i\in F}U_{i,t(i)}\ne\varnothing
 \qquad\text{whenever }\min_{i\in F} t(i)\text{ is sufficiently large}.
$$
Here $t$ runs over all maps $F\to\omega$, with the threshold depending only on $F$. Define $L_F$ to consist of all $x\in K$ such that each neighborhood of $x$ meets $U(F,t)$ for all sufficiently large minima, with a threshold allowed to depend on the neighborhood.

**Theorem.** The following are equivalent.

1. $K$ contains no copy of $\beta\omega$.
2. For every such array one can delete fewer than $\mathfrak c$ rows and find **one point** in all the $L_F$ for nonempty finite sets of remaining rows.

In the forward implication the sets in the array need not be open or disjoint. The argument uses only eventual nonemptiness of the joint intersections.

### A multiplicity lemma

Any continuous map $f : \beta\omega\to K$ with uniformly bounded finite fibers forces a copy of $\beta\omega$ in $K$. Suppose otherwise and induct on the positive bound $k$. The case $k=1$ follows by compactness. Take pairwise disjoint infinite subsets $A_n$ of the integers. Each closure $\overline{A_n}$ is a copy of $\beta\omega$, so it contains distinct $a_n,b_n$ with the same image. Separate the two within the closure by complementary clopens corresponding to a partition of $A_n$. The maps $n\mapsto a_n$ and $n\mapsto b_n$ extend to embeddings $a,b$ of $\beta\omega$ with disjoint ranges. Indeed the unions of the respective halves over all $n$ separate the ranges by their clopen closures. For any $J\subseteq\omega$, the clopen closure of $\bigcup_{n\in J} A_n$ pulls back under either extension to $\overline J$, giving injectivity. Now $fa=fb$ by density and the fibers of $fa$ have size at most $\lfloor k/2\rfloor$. This contradicts induction.

### From many empty lower limits to bounded multiplicity

Each $L_F$ is closed, since an open neighborhood missing arbitrarily late intersections witnesses failure for all its points. Moreover $L_G\subseteq L_F$ for $F\subseteq G$ by extending each assignment with sufficiently large indices.

Call $F$ bad if $L_F$ is empty. If there is no disjoint family of $\mathfrak c$ bad finite sets, take a maximal disjoint family and delete its union. This costs fewer than $\mathfrak c$ rows even when $\mathfrak c$ is singular. Every remaining nonempty finite set is good. Monotonicity and compactness then give the common point.

Otherwise take $\mathfrak c$ disjoint bad sets $F$. For each, cover $K$ by finitely many open neighborhoods $O_{F,j}$, $j<k_F$, each missing $U(F,t)$ at arbitrarily large minima. This uses the failure at each point and compactness. Thin to $\mathfrak c$ many $F$ with the same $k_F=k$, using $\operatorname{cf}(\mathfrak c)>\omega$ by König's theorem. We have $k\ge2$. Index these disjoint sets by all colorings $g : \omega\to\{0,\ldots,k-1\}$.

For each $n$, choose $x_n$ outside every $O_{F_g,g(n)}$ simultaneously. Indeed any finite collection of these open sets can be avoided by choosing a late witnessing assignment on each of the disjoint $F_g$, beyond the joint threshold for their union. The combined intersection is nonempty. Compactness gives the choice for all $g$.

Extend $n\mapsto x_n$ continuously to $f : \beta\omega\to K$. Its fibers have size less than $k$. Otherwise partition $\omega$ into $k$ cells with a different one of $k$ distinct ultrafilters of one fiber in each clopen cell closure. Such a partition follows by separating finitely many points by clopens. For its coloring $g$, the common image is outside every $O_{F_g,j}$, by continuity on the corresponding cell closure. This contradicts the cover. The multiplicity lemma proves the forward implication.

### Converse

Suppose $K$ contains a copy of $\beta\omega$. The cube $[0,1]^I$ has a countable dense set. For example index coordinates by infinite binary strings and take all rational-valued functions constant on cylinders of a common finite length. Thus $\beta\omega$ maps continuously onto this cube by extending a dense sequence. Extend each coordinate to $K$ by Tietze's theorem. Pull back pairwise disjoint open intervals in each coordinate, choosing even and odd intervals in two regions with disjoint closures. Every finite row assignment is possible, but every singleton lower limit is empty. This proves the converse.

## Consequence for an Efimov candidate

In an infinite compact Hausdorff space without nontrivial convergent sequences there is a nonempty closed subspace with no isolated points. Indeed an infinite scattered compactum has a nonempty derived set with an isolated point in it. A closed neighborhood of that point avoiding the rest of the derived set contains infinitely many isolated points, and every neighborhood of the chosen point misses only finitely many of them there by compactness. This gives a convergent sequence.

In the perfect subspace split nonempty relative open sets recursively into two with disjoint closures inside their parent. Intersecting the successive finite unions of closures gives a closed subspace $P$ mapping continuously onto the Cantor space. On the Cantor space use coordinates indexed by the finite binary strings and take the closed set of characteristic functions of antichains in the prefix order. This latter compact metric space is a continuous image of the Cantor space, for instance by retaining only the minimal marked strings. Compose to obtain a surjection on $P$. For each infinite branch $i$ use the clopen sets testing membership of its length-$n$ prefix. They are disjoint within rows, and sufficiently long prefixes of finitely many distinct branches are incomparable, giving joint nonemptiness.

If the space also omits $\beta\omega$, apply the theorem on $P$. In fact the common lower-limit set can be made to map onto the Cantor space. Reserve a second Cantor coordinate in the preceding surjection by splitting the input bits into two infinite lists. Apply the theorem on the preimage of each basic cylinder of this second coordinate. Discard the union of all exceptional row sets, still of size less than $\mathfrak c$ by uncountable cofinality. The remaining common closed lower-limit set in $P$ meets every such cylinder preimage, so its compact image is the entire Cantor space.

Yet for every remaining finite nonempty $F$, every sequence $t_n$ with minima tending to infinity, and every choice of subsets $B_n\subseteq U(F,t_n)$ of uniformly bounded finite size, **no point** is in their lower limit. Otherwise discard an initial segment and enumerate each $B_n$ with repetitions by a fixed number of selectors. The extensions of these selectors to $\beta\omega$ have closed fibers over the proposed point which together cover $\omega^*=\beta\omega\setminus\omega$. Indeed if all images at one free ultrafilter differed from the point, a neighborhood with closure excluding all those images would miss $B_n$ on an ultrafilter-large set. One fiber therefore has nonempty relative interior in $\omega^*$, so it contains all free ultrafilters on some infinite $J\subseteq\omega$. The corresponding selector converges along $J$ since any infinite set of misses of a neighborhood would support a free ultrafilter. Disjointness along one row and divergence of the minima exclude eventual constancy.

The missing step is to bridge this gap between simultaneous neighborhood hitting by whole clopen intersections and hitting by bounded finite selections, or to build an example in ZFC where the gap persists without introducing $\beta\omega$.
