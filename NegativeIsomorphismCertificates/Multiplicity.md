# Unlabeled products and factor multiplicities

Use the complete directly indecomposable groups $W_X$ of [the two-factor construction](Complete.md), for nonempty connected simple graphs $X$. Let $\mathcal D$ consist of all nonempty finite direct products of these groups in the disjoint permutation action, with arbitrary relabeling. The input consists of permutation generators on an explicit domain. Neither the number of factors nor their supports nor their types are supplied.

The **profile** of a product is the decreasing list of positive multiplicities of its distinct abstract factor types. For example, four copies of one type and one copy each of two other types give $(4,1,1)$. We use partitions of positive integers and measure their size by the sum of their parts. A merge replaces two parts by their sum and sorts again.

**Theorem.** Fix any nonempty set $\mathcal A$ of profiles with a deterministic polynomial-time membership test.

1. The total language of members of $\mathcal D$ with profile in $\mathcal A$ belongs to $\mathsf{UP}$ if and only if graph isomorphism belongs to $\mathsf{coUP}$. In particular this holds for recognition of $\mathcal D$ itself and for recognition of the single-factor family.
2. Under the promise of membership in $\mathcal D$, the same equivalence holds whenever some accepted profile has a rejected merge.
3. For an exact prescribed profile, the promise equivalence thus holds whenever there are at least two parts. For an exact one-part profile there is an unconditional promise $\mathsf{UP}$ verifier. There is also such a verifier for the union of all one-part profiles.

A promise verifier is required to have exactly one accepting word on each promised positive input and none on each promised negative input. The total language additionally requires rejection of every input outside $\mathcal D$. The distinction matters in the proof of part 1.

## 1. Intrinsic factors and the outer action

For any product $G=\prod_i D_i$ of nontrivial centerless directly indecomposable groups, each internal direct factor of $G$ is a product of a subset of the displayed factors. Indeed if $G=U\times V$, then the projections of $U,V$ to each $D_i$ commute and generate $D_i$. Their intersection is central in $D_i$, hence trivial. Exactly one projection is $D_i$ and the other is trivial. The two subsets assigned this way give the full subproducts, since every element of $G$ is a product of an element of $U$ and an element of $V$.

Consequently every automorphism permutes the indecomposable factors within each abstract type. Choosing identifications with one model per type realizes all such permutations. If each factor is complete, the kernel consists precisely of the inner automorphisms, since independent inner automorphisms combine to conjugation by a tuple. Thus for profile $\lambda$,
$$
 \operatorname{Out}(G)\simeq\prod_{m\in\lambda} S_m,\qquad
 |\operatorname{Out}(G)|=\prod_{m\in\lambda}m! .
$$
Repeated parts contribute separately. This is the action on the actual set of direct factors. The abstract outer group alone can lose the singleton parts.

## 2. Recovering the components

Write $Z$ for the disjoint union of the factor graphs and $H_Z$ for the subgroup of $\operatorname{Aut}Z$ fixing each connected component setwise. It is the direct product of the full component groups, including separate copies for repeated types. In the notation of [Sections 1 through 3 of the construction](Complete.md), the product action is $W(Z,H_Z)$. Indeed each grid lies within a component, and the two symmetric bases and the top group all split independently over components.

The recovery of $Z$ from generators there applies to $W(Z,H)$ for **every** $H\le\operatorname{Aut}Z$, without a bound on the number of components. In particular, on a promised product, after recovering $Z$ we have generators for the full group of each component graph for free. Project each input generator to the permutation of the outer fibers and then to the permutation of the recovered vertex sets. This yields $H_Z$, whose restriction to each component is its full group. By the abstract comparison theorem there, the isomorphism types of the components agree exactly with the abstract factor types.

On arbitrary input, a graph isomorphism decision oracle suffices to check membership in $\mathcal D$. Perform the same structural checks on the recovered coordinates, now allowing any positive number of connected components. Compute each full component group by pinning with the oracle, reconstruct $W(Z,H_Z)$, and require equality by permutation membership in both directions on generators. All choices of order can be deterministic. Then compare the component graphs pairwise with the oracle and sort the type multiplicities. There are at most as many components as input points, so all these operations have polynomial cost with the oracle. If graph isomorphism is in $\mathsf{coUP}$, the unique verified adaptive transcripts of [Section 4](Complete.md) therefore give the forward certificate construction for every $\mathcal A$.

## 3. A missing component interchange tests domain membership

For the converse in part 1, the [two-pin argument](Complete.md) shows that it suffices to give unique negative certificates for comparison of nonempty connected graphs $X,Y$ supplied with generators for their full automorphism groups.

Take $X\sqcup Y$, color all its vertices alike and join a new vertex of a distinct color to all of them. Remove colors by attaching three pendant paths of lengths $1,2,3+c$ at each vertex of color $c\in\{0,1\}$. Call the connected graph obtained $T$. The original colored vertices are exactly the vertices of degree at least three. The three distinct lengths recover each color and allow unique extensions of color-preserving maps. Hence
$$
 \operatorname{Aut}T\simeq\operatorname{Aut}(X\sqcup Y).
$$
Let $K$ be the extended direct product of the two supplied groups. Its generators are known. If $X\not\cong Y$ then $K=\operatorname{Aut}T$. If $X\cong Y$ then $K$ has index two, since the component interchange is available.

Choose once and for all a profile $\lambda\in\mathcal A$ and a particular occurrence of a part $m$. Form the disjoint product of $m$ copies of $W(T,K)$, with other factors as follows. For each remaining part $r$, take $r$ copies of $W_C$ for a complete graph $C$ of order larger than $|V(T)|$, using successive distinct orders for the different occurrences of parts. Their full groups have immediate generators. All products use independent actions. This construction has polynomial cost since the chosen profile is fixed.

If $X\not\cong Y$, the result is in $\mathcal D$ with profile exactly $\lambda$. If $X\cong Y$, it is outside $\mathcal D$ altogether. Indeed it is still a group $W(Z,H)$, with the indicated graph union $Z$ and a proper subgroup $H<H_Z$ of index $2^m$. The recovery procedure still gives $Z$ up to isomorphism. Any realization by a genuine product must therefore have this same recovered graph and order $|W(Z,H_Z)|$. The constructed group has order smaller by the factor $2^m$, because the symmetric bases are unchanged. This argument rules out an alternative relabeling or decomposition.

The hypothesized total verifier now gives the needed unique negative certificates. This proves part 1 even if the profile test accepts every profile. Rejection off the domain is essential to this reduction.

## 4. Merging two types inside the promise

Let $\lambda\in\mathcal A$ have two specified parts $a,b$ whose merge is outside $\mathcal A$. Again start with connected $X,Y$ and their full groups. Use $a$ independent copies of $W_X$ and $b$ of $W_Y$. For every remaining part use the complete graph padding of Section 3, with all padding orders larger than both input orders.

Both outcomes are genuine members of $\mathcal D$. The profile is $\lambda$ for nonisomorphic graphs and precisely the rejected merge for isomorphic graphs. The promise verifier supplies unique negative proofs, so the same two-pin argument proves part 2. In fact the reduction needs the promise verifier only on those two profiles.

For an exact prescribed profile with at least two parts every merge is rejected. For a one-part profile $(r)$, first check that the recovered graph has $r$ components. In the union of all one-part profiles omit this check. Take the first component in a deterministic ordering as reference. For each other component guess an isomorphism from the reference to it, requiring the least one by the source stabilizer orbit test of [Section 4 of the construction](Complete.md). The reference group is available by projection as in Section 2 above. When all components are isomorphic exactly one tuple passes. Otherwise no tuple passes. This proves part 3, including the empty tuple for a single component.

## 5. Exact outer orders

For any fixed positive integer $M$ realized as an outer order in $\mathcal D$, unique certification of $|\operatorname{Out}(G)|=M$ under the promise is equivalent to graph isomorphism in $\mathsf{coUP}$. Start with a profile realizing $M$ and append two singleton parts. Merging those parts changes the order to $2M$. The factorial product test has polynomial bit cost since its value divides the factorial of the sum of the parts. The same equivalence holds for the total language by part 1.

Likewise, for any fixed bound $M\ge 1$ the test $|\operatorname{Out}(G)|\le M$ has the same equivalence in both settings. Take a largest integer $r$ with $r!\le M$ and merge the two parts of $(r,1)$. In particular completeness can be tested in this framework without specifying the number of factors.
