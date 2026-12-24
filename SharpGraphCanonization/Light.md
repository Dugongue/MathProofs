[Proof index](README.md) · [Sources](Sources.md)

# Light local groups and moving batches

Use the mixed action of [YCL](Sources.md#ycl), Definition 6.34. There are at most $`u`$ positions, with $`u\ge 5`$, and $`\lambda=\lceil\log_2(u+2)\rceil`$. The extra ambient actions on the complement of a batch are part of this hypothesis. We use letters, local permutation groups of degree at most their weight $`w_i`$, and local linear groups of dimension $`a_i`$ over a field of size $`q_i`$ in the coefficient characteristic, of weight $`a_i\lceil\log_2 q_i\rceil`$. Letters and trivial groups have weight one. Here all weights are at most $`\lambda`$. Thus local log orders are at most $`\lambda^2`$. Write $`W=\sum_i w_i`$. The actual group can relate all the actions arbitrarily. It is supplied by generators on the letters and the explicit regular fibers.

**Claim.** For a vector $`x`$ and a commuting algebra $`C`$ in this mixed problem, the cyclic space $`xC`$ can be canonized under the actual group with all labels in deterministic time $`2^{O(u+W)}N^{O(1)}`$, counting the characteristic by value. This is the light case required at the homogeneous coordinates.

We use [the earlier proof for moving batches](../FixedParameterCanonization/Mixed.md#sec-move), with two changes. We no longer freeze an initial partition. We also replace the enumeration in the span calculation with [two-unit canonization](Letters.md). The constructions below give the needed cost when $`u`$ is large compared to any one local log order. They use YCL Lemma 7.28 and Proposition 7.29 for the algebra tests and the choice of width scale.

## Batches

Keep $`u,\lambda`$ and $`t=\lambda^2`$ throughout. If there are no remaining positions, return the cyclic space and all labels. Otherwise group the remaining positions by integer width

```math
 a_i'=\max(1,\lceil\log_2|G_i|\rceil),
```

using width one on letters. These classes are invariant under the ambient action. Select the first nonempty class $`E`$ in increasing width order, with width $`a`$. Put $`b=\max(1,\lfloor u/a\rfloor)`$. For $`|E|\le b`$ use $`E`$ as sole seed. Otherwise take the actual orbit of one fixed $`b`$-subset of $`E`$. As batches use the unions of these seeds with all sets of at most $`t`$ remaining positions, including the empty set. Discard duplicates. This invariant family covers every small support. Its batches have total local log order bounded by

```math
 ba+t\lambda^2\le u+\lambda^2+\lambda^4=O(u).
```

For a batch $`B`$, take the ambient batch and complementary products $`M_B,\widehat Y_B`$ of YCL Definition 6.35. As in the moving-batch proof the batch descriptor consists of the complementary span $`U_x`$ and its test spaces $`xD_\xi`$, with simultaneous change by a unit of $`C`$ allowed. In these formulas the span uses **all** of $`\widehat Y_B`$, the tests use the full batch group and the corrected lifts on the chosen span. Conjugation by a move to another batch carries all these data and the test algebras along. A unit fixing the span restricts to a unit of every test algebra, so at a common span the list is independent of the correcting unit. These facts follow from YCL Lemma 6.38 and the argument of [Section 2.5](../FixedParameterCanonization/Mixed.md#sec-move).

Pull each batch to its fixed model location. Use subgroup trials within its stabilizer to restrict to $`M_B\times\widehat Y_B`$. In a letter set cut by $`B`$, require even signs on both pieces and fix the complementary piece pointwise if it has fewer than five letters. Keep the full alternating group on the batch piece even for sizes three and four. The index per cut is bounded by $`48`$ by YCL Lemma 6.36. In a letter set wholly on a side there is no cost. Thus the log index is $`O(|B|)`$. This factor may multiply the number of complementary calls.

## Choosing a span without enumerating the permutations

Under the resulting group the span modulo $`C^\times`$ moves just by the actual projection on the batch. To canonize it under any given batch subgroup $`J`$, take the subgroup of $`J`$ whose local elements are all identities. Its index is at most the product of the batch local orders by comparison with the ambient pure permutation subgroup. This fact needs no splitting of $`J`$. Compute the cosets by orbit search, using as a mark the family of identity points, one on each local regular fiber. The index is $`2^{O(u)}`$.

In each trial the remaining group acts faithfully on at most $`u`$ letters. Stack a row basis of the moved span as a matrix $`X`$ of rank $`r`$. Use on the matrix space the algebra of left multiplications by all $`r`$ by $`r`$ matrices and that of right multiplications by $`C`$. They commute elementwise and with the given projective lifts acting on the right. Equality of the two-unit orbits is exactly equality of the span classes under the group, independently of the row basis. Apply the letter algorithm, take the row space of its canonical matrix and pull back all attaining permutations. Every map to the winning span class can be corrected by a $`C`$-unit and a basis change to the winning matrix. Thus the projected labels give the entire coset. The zero space is immediate. This is the canonical analogue of YCL Proposition 16.11.

Use this calculation on the actual projection, apply an attaining lift and a correcting unit to the vector, and retain the full group preserving the resulting span class. Separately obtain the stabilizer $`P`$ of the common span modulo units in the full $`M_B`$ by the same algorithm, taking the source stabilizer. For each needed lift use the specified unit test in YCL Proposition 6.32. Neither the pure permutation trials nor the two-unit calls pass any branches to the complement. Their entire cost is local, $`2^{O(u)}N^{O(1)}`$.

## Tests and recovery

Use all triples $`\xi=(I,U_0,J_0)`$ of Definition 6.26 with $`1\le |I|\le t`$, $`|U_0|\le1`$, $`|J_0|\le\kappa(|B|)=O(\lambda^3)`$. For $`L_\xi`$ in $`P`$ use the marked regular points of $`I\cup U_0`$ and the positions of $`J_0`$. Construct $`D_\xi`$ by closing the restriction algebra of $`C`$ under the corrected lifts of generators of $`L_\xi`$ and their inverses as in YCL Lemma 7.28. Closure gives exactly the sum of their group lifts times the restriction algebra, since lift defects are units of that algebra.

Store each row by canonicalizing it at a model triple. In the stabilizer of that triple take the inverse image of $`L_\xi`$ on the batch. The log index is bounded by

```math
 (t+1)(\lambda+\lambda^2)+\kappa(|B|)\lambda=O(\lambda^4).
```

For each coset call the complementary mixed algorithm once on the span with algebra $`D_\xi`$. Indeed the batch part acts by a unit of $`D_\xi`$, which has no effect on a cyclic $`D_\xi`$-space. Complementary lifts preserve the span and commute with $`D_\xi`$. Use the actual complementary image and pull back through its full kernel. The number of triples is $`2^{O(\lambda^4)}`$. Apply [the table lemma](../FixedParameterCanonization/Mixed.md#lem-fibertable) in the residual group to assemble the row atoms. Compare the complete batch descriptors over the sign trials and store them as atoms. Apply the same table lemma to the moving batch family. It works on at most $`u`$ positions with local orders $`2^{O(\lambda^2)}`$ and those explicit tables. In particular neither assembly makes further complementary calls.

For the final stabilizer any perfect subgroup supported on at most $`t`$ positions preserves a batch containing the support and its descriptor. It has trivial image in the sign and small-piece quotients by perfection. On the normalized span a lift agrees on the current generator with a member of each target test algebra. Both commute with the ambient complement and the complementary translates span, so agreement holds everywhere on the span. YCL (6.62) puts the lifts in the units of the restriction algebra. Hence the small perfect subgroups fix $`xC`$. Use YCL Lemma 6.23 and Proposition 6.24 and the solvable terminal calculation in [the earlier mixed proof](../FixedParameterCanonization/Mixed.md#lem-mixed). The hypotheses hold since $`t`$ dominates the log number of positions and all local log orders. Solvable position images and local permutation projections have log order linear in their degrees. On the linear projections the kernel on the simple factors of a module flag is a group of coefficient characteristic power order, with index $`2^{O(W)}`$ by the completely reducible bound of Wolf. Thus the remaining subspace calculation uses the invariant flag in that characteristic. All exact maps to the final image pass every descriptor test.

## Counting complementary calls

Charge each deleted position of width $`a_i'`$ the weight $`1+\log_2 a_i'=O(w_i)`$. The log number of seed choices is zero for a whole class. Otherwise it is at most

```math
 \log_2\binom{u}{b}\le b\log_2(eu/b)=O(b(1+\log_2 a)).
```

This is paid for entirely by the seed. The log number of sign trials is paid for by all the deleted positions. The other log costs in the child count are $`O(\lambda^4)`$ per node, including the extra sets. On a path, whole-class steps occur at most $`\lambda^2`$ times, since the original widths are retained. Every other step removes at least $`u/(2\lambda^2)`$ positions, so there are at most $`2\lambda^2`$ such steps. The total additional charge is $`O(\lambda^6)=O(u)`$. The maximal product of branching bounds, with an extra terminal leaf for each internal node, therefore gives $`2^{O(W+u)}`$ nodes. Group presentations are compressed on the original domains, the coefficient space never grows on a complementary call, and the algebras are kept by bases. Local enlargements from the two-unit procedure are discarded before passing a child. This proves the claim.
