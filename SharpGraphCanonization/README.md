# Deterministic canonization for graphs excluding a topological clique

**Graph theorem.** Let $`h\ge 3`$. On a simple undirected graph with $`n`$ vertices excluding a subdivision of $`K_h`$, one can deterministically compute a canonical labeled copy and the full coset of labelings to it in time

```math
 2^{O(\log^2(h+2))}(n+2)^{O(1)}.
```

The exponent of $`n+2`$ is absolute. The algorithm need not be given $`h`$. Vertex colors are allowed with additional polynomial cost for reading and restoring color names. The coset is represented by one labeling and generators of the input automorphism group.

**Status.** This is a proposed informal proof of the bound asked about in [Ye, Chu and Zhang, Section 10](Sources.md#ycz). It depends on results of recent manuscripts, in particular the versions of [YCL](Sources.md#ycl) and [YCZ](Sources.md#ycz) listed in the references, and on the [earlier canonization reductions](../FixedParameterCanonization/README.md). There is no claim of formal verification or priority.

## The step that changes the bound

For a group action, a canonical image is an element of the input orbit chosen identically throughout that orbit. A successful comparison of two specified objects supplies no rule for choosing that image. The point of the proofs below is to choose it even when each local object is subject to auxiliary changes of basis and the allowed permutations at different locations are correlated.

Use right actions. When a label $`a`$ takes $`x`$ to $`y`$, all such labels are $`G_x a=aG_y`$. We keep the entire coset. In a quotient action we lift it with the full kernel. For fixed locations, fields, groups, algebras and subspaces we use ordered ambient coordinates, reduced bases and the generator convention of [Section 1.1](../FixedParameterCanonization/Tables.md#sec-table). In particular a normalization subgroup, its forest and the order of subgroup trials are fixed from the action data and the inherited forest. Later choices may use a common target model and its stabilizer. A transport to that model is used to move the remaining input, never to order the intrinsic data of the model.

1. [Letters](Letters.md) gives a $`2^{O(s)}N^{O(1)}`$ algorithm for a projective action of a subgroup of $`S_s`$ with two commuting unit groups. [Paths](Paths.md) and [Synchronization](Synchronization.md) prove its two semisimple subroutines. A failed consistency test provides a coset restriction. Successful tests can use specified comparisons without branching into recursive canonical choices.
2. [Light groups](Light.md) uses this subspace algorithm inside a moving batch. Its cost is local to the batch. The number of calls on the complement is charged to the widths of deleted positions.
3. [Named factors](Heavy.md) treats a subgroup of a product of linear groups in the coefficient characteristic. The bound is $`2^{O(W+r^2)}N^{O(1)}`$ for total weight $`W`$ and maximum width parameter $`r`$. The subgroup can correlate all the factors.
4. [Combining the factors](Combine.md) fixes the heavy names, retains the actual subgroup on the complementary positions, and uses tables of frames to canonize a line. Two scalar recovery steps give the exact vector conclusion needed in [Lemma 2.2](../FixedParameterCanonization/Mixed.md#lem-mixed).

The local table routine used in these proofs is [Lemma 2.6](../FixedParameterCanonization/Mixed.md#lem-fibertable). Its proof uses halving on explicit regular fibers and [short tables](../FixedParameterCanonization/Tables.md#thm-shorttables). It is independent of the improved string theorem below. Throughout, $`N`$ counts the explicit input, including the characteristic of a coefficient field by value.

## From one vector to the graph

**String theorem.** Suppose every composition factor of a permutation group given by generators embeds in $`S_d`$. Ordinary strings and the two-sided actions of [Theorem 5.8](../FixedParameterCanonization/Recursion.md#thm-fast) admit deterministic canonical images and full transporter cosets in time $`2^{O(\log^2(d+2))}N^{O(1)}`$.

**Proof.** At a homogeneous leaf of dimension $`m`$ and permutation source degree $`a`$, the coordinate theorem in [Combine](Combine.md) works for every subgroup of a location stabilizer. Including passage to the cover, the logarithm of the local time factor is

```math
 O(\log(a+2)+\log(m+2)+\log^2(d+2)).
```

Both $`a`$ and $`m`$ are polynomial in $`2^{O(\log^2(d+2))}N`$ under the hypotheses of the reduction. The external list has $`(m+2)^{O(1)}`$ entries. Each entry is solved locally with the full coset, without calling the string theorem. Thus the hypothesis of the last implication of Theorem 5.8 holds. Its recursion charges local work once per visit, with at most $`2^{O(\log^2(d+2))}N^{O(1)}`$ visits. Multiplying proves the estimate. Ordered colors can also be processed by successive indicators.

**Proof of the graph theorem.** Put $`F(t)=2^{O(\log^2(t+2))}`$. Fixed polynomial powers of this function and replacing $`t`$ by any fixed polynomial in $`t+2`$ preserve its form. Apply the string theorem through [nonmodular vectors](../FixedParameterCanonization/Subsets.md#thm-nonmodular), [subset families](../FixedParameterCanonization/Subsets.md#thm-subset) and [records on varying supports](../FixedParameterCanonization/Graphs.md#thm-records). The last step canonizes all attachments under a single action on the core, so agreeing on each overlap is enforced by the returned coset. [Theorem 7.9](../FixedParameterCanonization/Graphs.md#thm-graph) gives a total bound of $`F(O(h^5))(n+2)^{O(1)}`$. Since $`\log^2(O(h^5)+2)=O(\log^2(h+2))`$, this gives the claimed time. The fifth-power splitting bound already suffices. The later cubic refinement is optional.

**Maximum degree.** For maximum degree $`d`$ the same proof gives $`2^{O(\log^2(d+2))}(n+2)^{O(1)}`$. In a connected component try each vertex as the initial singleton. Whenever a singleton has neighbors in an unresolved class, refinement separates its neighbors from the rest and the neighbor class has size at most $`d`$. Splitting classes of size at most $`\max(1,d)`$ therefore reaches the whole component. Use [the refinement group construction](../FixedParameterCanonization/Graphs.md#lem-core-refine) and impose the actual adjacency and colors by the string theorem on ordered pairs. Take the least copy across roots and combine ties. Sort the connected components and add swaps between equal copies to recover all labelings.
