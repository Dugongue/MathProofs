# Graph reductions for tensors with unordered complete flags

Consider binary trilinear forms with three ordered modes, each split into unordered blocks of a common dimension within that mode. Every block carries a complete flag. A comparison permutes the blocks in each mode and may simultaneously change each adapted basis by an upper unitriangular matrix. We write $\mathcal F(\infty,1)$ for this problem with no bound on the block dimensions. Use explicit tables and total dimension $N$.

A single matrix at a block must work on all incident pieces. Even if there is a correct matrix on every small part of the data, the choices can be incompatible. The aim is to remove the triangular matrices while retaining exactly the block permutations admitting simultaneous lifts.

**Unrestricted result.** There is a deterministic polynomial-time Turing reduction

$$
 \mathrm{GI}\ \le_m^p\ \mathcal F(\infty,1)
 \ \le_T^p\ \text{binary string isomorphism under a generated permutation group}.
$$

The left reduction uses a graph incidence matrix and a singleton third mode. The right reduction uses signed permutations on at most $2N^3$ points, handles all layers with polynomially many oracle calls, and can recover witnesses and automorphism generators. Together with the string isomorphism result of [László Babai, *Graph Isomorphism in Quasipolynomial Time*](https://arxiv.org/abs/1512.03547), this gives a quasipolynomial upper bound. We have no general reduction of these string tests to GI.

**Graph result.** With one arbitrarily long complete flag and two unordered sets of lines, the problem is GI-equivalent under polynomial-time Turing reductions. More generally, after the refinement below, the blocks that do not admit either of two direct encodings may still have arbitrarily large triangular groups if the permutations of those blocks induced by the coloured base form a $2$-group. Other block permutations can be unrestricted.

## Which reductions use an oracle?

| Result | Scope |
| --- | --- |
| [Simultaneous elimination](Elimination.md) | A single graph comparison for nondegenerate displacement spaces and certain small degeneracies. GI queries when every layer has an invariant complement. String queries without hypotheses. |
| [Local refinement](Graph.md) | A single graph comparison with short generating dependencies on explicit points or polynomial-index subgroups of fixed nilpotency class, chosen separately at each block. |
| [Coset constraints](Cubes.md) | A graph construction for arbitrary joint constraints of fixed nilpotency class, including groups of exponential order. The graph may have extra automorphisms. |
| [Restricted block permutations](Projection.md) | GI queries for unrestricted triangular groups on a set of blocks whose possible permutations are contained in a given $2$-group. The remaining blocks use the direct encodings. |
| [Fixing frames](Anchors.md) | A single graph comparison when the joint stabilizer leaves polynomially many frame choices at selected vertices and fixing them enables the local reduction. |
| [Closed walks](Holonomy.md) | A single graph comparison for networks of invertible pairings when the group formed by closed walks and their induced conjugations has bounded class. |
| [Locality obstruction](Obstruction.md) | A sharp tradeoff between what a graph entry and a witness image must read. Includes a separate single-graph reduction using a list of global linear tests. |

## How joint information is retained

At a fixed total flag level, take the image of the group of changes of basis preserving **all** earlier layers. This is a binary translation space $D$. Different lifts of one preceding permutation change the new layer by exactly a coset of $D$. The general reduction keeps those cosets and the permutation together. Replacing $D$ by the product of its individual coordinate images can change the answer.

The direct graph construction takes a different approach. For a group of fixed nilpotency class $c$, a word on a list of generators is determined in value by its evaluations with at most $c$ generators active at a time. A polynomial family of overlapping tests forces the small evaluations to come from **one word**. A group acting on polynomially many graph vertices then maps onto the large matrix group. This construction requires no faithful permutation action of the original group.

For the oracle reduction, place a binary forest on selected points to constrain the permutation group seen by the oracle. This allows a final intersection of two $2$-group cosets. The same element must account for the block permutation and the translations on all occupied cosets, including those which it fixes as sets.

## Remaining difficulty

These are written proofs for review. They do not establish an unrestricted reduction to GI. In particular, unbounded triangular groups can coexist with large permutations of interchangeable blocks. The displacement spaces need not come equipped with invariant complements. The fixed-class construction loses its uniform polynomial bound as the class grows. A lower bound for one style of local graph construction does not exclude nonlocal encodings. No separation of decision complexity classes or claim of priority is intended.
