# A counterexample would have a single coherent sequence of types

Use the [unrestricted minima](Tower.md), with ordinary MSO throughout. All graphs are finite unless explicitly stated. Write $\equiv_q$ for rank-$q$ equivalence. Let $H_i$ be the [terminal sentence](../SeeseTensors/Cuts.md) at rank at most $q_i=5i+4$. Rank-width greater than $3i$ implies $H_i$, which implies rank-width greater than $i$. The sentences are preserved when passing to induced extensions, by keeping the terminals and restricting any cut.

**Theorem.** The following are equivalent.

1. There is a class of unbounded clique-width with decidable common theory.
2. There is a computable sequence $D_1,D_2,\ldots$ with $H_1,\ldots,H_j$ true in $D_j$, with $D_j$ a disjoint summand of $D_{j+1}$, and
$$
 D_j\equiv_{q_j}D_{j+1}\equiv_{q_j}D_j\sqcup D_j.
$$
3. There is a computably enumerable family of pairs $(j,G)$ with positive unbounded levels $j$ and $G\models H_1\land\cdots\land H_j$. For some computable lag $\sigma(i)\ge i$, the number of different $q_i$-types in the family at levels $j\ge\sigma(i)$ is bounded by a single constant independently of $i$.

In item 3 one may instead require a computable ceiling on these counts for all sufficiently large $i$, attained at infinitely many $i$. The converse construction realizes one type with zero extra lag.

## Saturation of disjoint sums

For every $q$ there is an effective nondecreasing $M_q$ such that two disjoint unions have the same rank-$q$ type if the numbers of their summands of each rank-$q$ type agree when truncated at $M_q$. Summands need not be connected.

Here are details of the point and set game. For fixed $q$ let $L\ge2$ effectively bound all numbers of local types with rank at most $q$ and up to $q$ additional predicates. With $r$ moves left keep individually matched summands containing played points, with local agreement to rank $r$ including local points and set restrictions. For the remaining summands keep counts by local rank-$r$ type including set restrictions, truncated at $L^r$. Initially take $M_q=L^q$ with $L$ chosen nondecreasing in $q$.

A point move in an untouched summand pairs it to one of equal type and uses local equivalence. Removal of one summand on each side preserves the lower truncation. Already matched summands play locally. A set move splits a remaining type into at most $L$ possible rank-$(r-1)$ types. The possible refinements are the same in every summand of that type, by existentially quantifying the set in each characteristic sentence. For counts below $L^r$ mirror the split exactly. Otherwise match every piece of size below $L^{r-1}$ exactly and give all larger pieces at least $L^{r-1}$ summands each. There is at least one large piece and room to do this, so assign the surplus to one such piece. The choices within individual summands combine into one global set. Merging counts when types coarsen preserves the lower truncation. At zero remaining moves atomic facts agree, with no edges between summands. Induction on formulas proves the claim.

## Proof of the equivalences

Given item 1 take its decidable envelope from [the reflection construction](../SeeseTensors/Envelopes.md) with nondecreasing computable bounds $b_j$ at ranks $q_j$. Let $D_j$ be the disjoint union of $M_{q_j}$ copies of each graph in the envelope of order at most $b_j$, taking one labeled presentation per isomorphism type. The list is computable by testing only the earlier bounds. It realizes all envelope types at rank $q_j$ by reflection. It includes a graph passing all the first $j$ tests, by reflecting a graph of rank-width above $3j$. The lists are increasing and so are the multiplicities. At any later stage every old rank-$q_j$ type of a summand still occurs at least $M_{q_j}$ times, and no new rank-$q_j$ type occurs. Saturation gives item 2, which gives item 3 immediately.

For the strengthened form of item 3 let $k(i)$ be the ceiling. Hardwire a starting index after its exceptions. If a constant bound was given, use the largest count occurring infinitely often and start after all larger counts. Starting there, search in parallel across indices $i$ until $k(i)$ distinct projected types have appeared from levels at least $\sigma(i)$. There are infinitely many attainable indices, so this terminates. Restart strictly past the index found to get a computable increasing sequence $i_s$ with complete lists and finite witnesses at those indices. These searches need no computable bound on their running times.

For rank $q_h$, use the first $i_s\ge h$ and bound the size by the maximum order of its stored witnesses. Take running maxima to give a schedule $b_h$. To pass the finite tests through $n$, take one graph in the enumeration at a level above $n$ and all the finitely many lags used through $n$. For each $h\le n$ its $q_h$-type has one of the small representatives since its projection at the corresponding $i_s$ was on the complete list. Reflect at $q_n$ to size at most $b_n$. The reflected graph retains all earlier witnesses and all the first $n$ terminal tests. This gives unbounded width in the decidable envelope, proving item 1.

## Quantitative preservation on one coherent sequence

For **any** nonempty class $\mathcal C$ let $\tau_q$ be the rank-$q$ type of the union of $M_q$ copies of one member for each realized rank-$q$ type. No effectiveness is assumed. By saturation $\tau_{q+1}$ restricts to $\tau_q$ and each $\tau_q$ is idempotent under disjoint union. Let $m_q$ be its least unrestricted representative order and $N_q$ the effective number of candidate types. Then
$$
 R_{\mathcal C}(q)\le m_{q+1}\le M_{q+1}N_{q+1} R_{\mathcal C}(q+1).
$$
For the first inequality every realized rank-$q$ type occurs on an induced subgraph of the union at level $q+1$. This assertion is expressed by one existential set and relativization of its characteristic sentence, with all set quantifiers restricted by intersection. It therefore holds on any representative of $\tau_{q+1}$. For the second inequality replace individual summands by minimum unrestricted representatives of their own type. Disjoint union respects equivalence by the local game.

In particular existence of a computable majorant is preserved in both directions. More generally the same holds relative to any oracle. This replaces an entire distribution of types by a single coherent sequence, with a one-rank loss for extracting individual witnesses.

## A single infinite graph version

Item 1 is also equivalent to the existence of a computably presented countable disjoint union of finite connected graphs, with decidable ordinary MSO theory and finite components of unbounded clique-width. Given item 2 take countably many copies of every $D_j$ and split them into connected components. The enumeration by finite blocks gives a computable graph, even with computable finite neighbor lists. At rank $q_i$ the tail from $j=i$ onward is equivalent to $D_i$. Indeed all tail summands have its type, the saturation proof works unchanged for countable multiplicities by assigning countable surplus to a large piece, and any positive finite number of copies of $D_i$ is equivalent to one by idempotence. Add back the finite prefix. This decides the theory by a finite model test. Width is unbounded among components since the width of a finite disjoint union is the maximum of the component widths.

Conversely in such a countable graph test any sentence on every connected component by relativizing it to the component of a universally quantified point. Reachability is ordinary MSO definable using all sets closed under adjacency. This decides the common theory of the finite components. Here infinite-graph MSO uses all vertex subsets.
