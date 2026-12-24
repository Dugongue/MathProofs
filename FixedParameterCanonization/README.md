# Fixed-parameter graph canonization

**Result.** For a simple undirected graph on $`n`$ vertices excluding a subdivision of $`K_h`$, $`h\ge 3`$, these proofs give a deterministic canonical labeled copy and the complete labeling coset in time

```math
2^{O(h^3\log(h+2))}(n+2)^{O(1)}.
```

The polynomial exponent is absolute. Vertex colors are allowed, with polynomial overhead for reading and restoring their names. The algorithm need not be given $`h`$. The labeling coset consists of one labeling preceded by every automorphism of the input. In particular the output supplies generators of its full automorphism group.

**Scope.** These are informal proofs using the results listed in [Sources](Sources.md), including recent manuscripts and finite simple group classification. Their inputs from those manuscripts are cited by version and theorem number. No formal verification or priority claim is made. The $`2^{O(\log^2(h+2))}(n+2)^{O(1)}`$ bound asked about in [Ye, Chu and Zhang, Section 10](Sources.md#ycz) remains open here.

## How the proofs fit together

1. [Tables](Tables.md) constructs a canonical image of a list with moving indices and cosets as entries. Theorem 1.6 reduces the problem to polynomially many two-sided actions with a short additional permutation domain. In particular there is no factorial number of recursive calls at an alternating factor.
2. [Mixed linear actions](Mixed.md) canonizes a vector at a fixed tensor coordinate. The weighted partition and moving batches in Lemma 2.4 and Section 2.5 give the sharper parameter cost. The cosets retained in the calculation enforce all correlations between the batch and the remaining positions.
3. [Affine layers](Affine.md) reduces affine actions and two-sided actions of small log order to smaller permutation domains. [Nonabelian layers](Links.md) uses rooted components with changes of coordinates and restores actual group labels along a tree.
4. [Recursion](Recursion.md) gives the uniform degree drop. [Theorem 5.8](Recursion.md#thm-fast) gives deterministic string canonization with all maps in $`2^{O(d\log(d+2))}N^{O(1)}`$ for an input of length $`N`$ whose acting group has every composition factor embeddable in the symmetric group on $`d`$ letters. It also gives a bound sensitive to the largest alternating section. The preliminary bound in Theorem 5.5 is used to establish the structure of the recursion.
5. [Subsets](Subsets.md) transfers the string bound through nonmodular vectors and incidence moments. [Graph assembly](Graphs.md) transfers it to overlapping boundary records and proves the preliminary graph bound using the original fifth-power splitting parameter.
6. [Cubic splitting](Cubic.md) replaces the anchor argument. An equivalence relation obtained from the closure permits two levels of small splits. A fractional flow and a choice of at most one boundary vertex per selected block give the cubic estimate. The algorithm itself uses no sampling.

**Deduction.** [Theorem 8.2](Cubic.md#thm-cubic) permits $`t=O(h^3)`$ in [Theorem 7.9](Graphs.md#thm-graph). The sum of the sizes of all pieces is polynomial in $`n`$, and the point groups used in each piece have composition factors embeddable in $`S_t`$. By Theorems 5.8, 6.7 and 7.2 the cost per piece is $`2^{O(t\log(t+2)+\log^2(h+2))}(n+2)^{O(1)}`$. Substituting gives the result above. This uses the cubic theorem only where the graph assembly calls for a single-seed anchor. The bound for ordinary closure already has a cubic threshold.

## Consequences and the remaining quantitative question

- For maximum degree $`d`$ the single-seed argument following [Lemma 7.11](Graphs.md#lem-core-refine) gives $`2^{O(d\log(d+2))}(n+2)^{O(1)}`$ directly. Sort components by their canonical copies and add swaps of equal components, as in the proof of Theorem 7.9.
- The same string estimate applies to ordered relational structures under a given point group with the stated composition factors, even with unbounded arities and explicit sparse relations. For each tuple use the subset of position-letter pairs and a fixed relation marker as in [Theorem 7.2](Graphs.md#thm-records). Length markers handle the empty tuple. An action on these pairs is an image of the point group. Lifting the canonical family and its entire coset therefore recovers exactly the canonical relations and their maps. The length is polynomial in the written tuples.
- A $`2^{O(\log^2(d+2))}N^{O(1)}`$ bound for binary strings in these groups suffices for the corresponding graph bound. Handle colors by successive indicators as in Section 5.7 and substitute $`t=O(h^3)`$ through the same reductions. More specifically, Theorem 5.8 proves that this rate at the individual vector entries of [Lemma 2.2](Mixed.md#lem-mixed) suffices. Comparing two specified entries alone does not implement this choice of canonical image.
