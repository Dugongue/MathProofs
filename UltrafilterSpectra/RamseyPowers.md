# Gluing ultrafilter marginals and counting Ramsey degrees of tensor powers

A coupling on a finite set of labeled slots is an ultrafilter on the product with prescribed marginals. Write $U^{\otimes k}$ for successive quantification by the same free ultrafilter on $\omega$, first coordinate outermost. Its tuples increase strictly almost surely, by the cofinite tail property. Projecting to any ordered sublist gives the corresponding power by deletion of dummy quantifiers.

For background on products see [Goldberg](https://arxiv.org/abs/2102.04677). For the degree convention see [Ramsey degrees of ultrafilters, pseudointersection numbers, and the tools of topological Ramsey spaces](https://arxiv.org/abs/1911.09225).

## Finite marginal diagrams

Suppose $U$ is Ramsey, meaning every finite coloring of increasing pairs is constant on the pairs of some member. This holds for every positive finite arity. Inductively choose for each first argument $a$ a large homogeneous tail $H_a$ for the remaining arguments. Restrict first arguments to a large set with the same chosen color. Homogenize the pair test $a<b,\ b\in H_a$. The answer must be positive since the homogeneous set meets each of its members' chosen tails. Intersect with the first-argument restriction. The unary case follows from the ultrafilter property.

**Theorem 1.** On a finite nonempty set of slots let subsets covering the slots carry prescribed local ultrafilters with all singleton marginals $U$. Read off their almost sure comparisons. Identify all ties transitively and put all strict comparisons on the quotient. A global coupling exists exactly when there is no directed cycle, including a loop. In that case take the transitive closure to form a poset $P$. The exact number of global couplings is

$$
\sum_{t=1}^{|P|}\sum_{j=0}^t(-1)^{t-j}\binom tj\,\Omega^\circ_P(j),
$$

where $\Omega^\circ_P(j)$ counts strictly order-preserving maps to a chain of size $j$. Uniqueness holds exactly when $P$ is totally ordered.

Indeed any coupling chooses a total preorder by finite partition. Conversely each such pattern with $t$ ranks has a realization by duplicating the ranks of $U^{\otimes t}$. It is unique. For any test set color increasing $t$-tuples by membership after duplication. On a homogeneous member of $U$ the answer is fixed, and all slots lie there simultaneously almost surely. Thus the pattern determines each local law completely. Consistency amounts to extending the comparisons. Every finite acyclic system has a linear extension by removing sources. The possible patterns are precisely surjective strict maps onto finite chains, counted above by inclusion-exclusion. Incomparable vertices can be ordered either way in linear extensions, proving the uniqueness criterion.

This also handles marginals on overlapping blocks of powers of $U$ by expanding the blocks into slots. For example a chain of comparisons on three slots forces the entire increasing tensor law, although only two adjacent pair laws were given.

## Uniform hypergraphs and an amplification inequality

Let $d_n(U)$ be the least bound on the number of colors left on the $n$-subsets of some member of $U$ for every finite coloring. Use infinity if unbounded. Let $\mathcal H_{k,n}$ consist of simple $k$-uniform hypergraphs with $n$ edges on an ordered vertex set $[t]$, without isolated vertices, allowing $k\le t\le kn$. The order is part of the structure. Write $H_{k,n}$ for their number. Then

$$
H_{k,n}=\sum_{t=k}^{kn}\sum_{j=0}^t(-1)^{t-j}\binom tj\binom{\binom jk}n .
$$

Choose the edges on the available vertices and exclude isolated vertices by inclusion-exclusion.

**Theorem 2.** For any free $U$, $k\ge1$, $n\ge2$, put $E=U^{\otimes k}$. Then

$$
H_{k,n}+(n!)^{k-1}\big(d_n(U)^k-1\big)
\ \le\ d_n(E)\ \le\
\sum_{H\in\mathcal H_{k,n}} d_{|V(H)|}(U).
$$

Equality $d_n(E)=H_{k,n}$ at even one such pair of parameters characterizes Ramsey ultrafilters.

An $n$-set of distinct increasing $k$-tuples has a unique pattern in $\mathcal H_{k,n}$ by ranking the union of its entries. Every pattern occurs in every $E$-large set of tuples. Take the tensor on its ordered vertices. Each edge projects to $E$, so all edges belong to the given set simultaneously almost surely. For the upper bound pull a coloring back along each pattern to a coloring of increasing vertex lists. Intersect the finitely many resulting large members of $U$ and take all increasing $k$-tuples from that intersection. This set belongs to $E$ and yields the bound.

For the stronger lower bound take a finite coloring on $n$-sets with $r$ colors meeting every large member's $n$-sets. One may attain $r=d_n(U)$ when finite or arbitrarily large $r$ otherwise. Indeed all avoidable colors can be excluded simultaneously by intersecting finitely many witnesses. Each persistent color admits an ultrafilter on increasing $n$-tuples containing that color and every set of increasing tuples from a member of $U$, by finite intersection. Each coordinate marginal is $U$.

Consider the patterns of $k$ consecutive layers of $n$ vertices with each edge meeting each layer once. Label edges by the first layer. The other layers specify arbitrary permutations, giving $(n!)^{k-1}$ patterns. Refine each such pattern by the color of each layer. Every color vector occurs inside every $E$-large set. Take successive independent tensor factors equal to the chosen increasing-tuple ultrafilters for the layers. Each later layer exceeds the preceding ones almost surely by freeness of its marginals. Each edge selects just one entry per layer and thus has law $E$. All edges simultaneously fall in the prescribed large set. This replaces a single unavoidable color by $r^k$ in each indicated pattern, proving the inequality.

For Ramsey $U$ all the degrees on the right are one. Conversely $d_n(U)=1$ implies the pair property by coloring $n$-sets according to their first two entries and extending pairs upward inside an infinite homogeneous member. This proves the characterization. For instance $H_{2,2}=3+3=6$, so $d_2(U^{\otimes2})\ge 4+2d_2(U)^2$ in the finite case.

## An exact refinement for arbitrary free ultrafilters

For each $H$ on $t$ vertices let $b_H$ count ultrafilters on increasing $t$-tuples projecting to $E$ on every ordered edge, counting any infinite value as infinity. Then

$$
d_n(E)=\sum_{H\in\mathcal H_{k,n}} b_H.
$$

On the space of increasing vertex lists for a fixed pattern, use the filter generated by requiring all edge tuples to belong to the same $E$-large set. Its extensions are exactly the ultrafilters counted by $b_H$, by the marginal condition and maximality. A color survives every such generator exactly when it belongs to some extension, by finite intersection. Distinct surviving colors need distinct extensions. Conversely any finite collection of distinct extensions is separated by a finite coloring using membership bits for pairwise distinguishing sets. Each chosen color persists. Restrictions eliminating avoidable colors can be intersected over all patterns. Conversely the separating colorings can be combined using disjoint palettes because each set of tuples determines its pattern and ordered vertex list uniquely. Tuples that fail to increase may be discarded on an $E$-large restriction. This proves the formula.

Informal proofs. No priority claim is intended.
