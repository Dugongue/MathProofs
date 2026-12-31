# Hidden parts with arbitrarily many disconnected errors

The [table-graph theorem](Graphs.md) handles an algebraic action on parts. Here is a second way of controlling the action. It has no restriction on the size of a connected error component, the number of parts it meets, or the number of components having identical type.

## Theorem 7

Fix a positive integer $d$. Perform the following intrinsic decoding on a simple graph.

* Require adjacency row distance at most $2d$ to be an equivalence relation. Its classes are the parts.
* Between two parts, allowing them to be the same, if at least one part has size greater than $2d$, use strict majority of the full rectangle as a quotient bit. Otherwise use zero. Reject ties where majority is required. A diagonal quotient bit of one indicates a clique, and the original diagonal entries are included when testing majority.
* Toggle the indicated rectangles off the diagonal of the graph. Require the resulting error graph $E$ to have degree bounded by a fixed constant $D$.
* Colour the quotient $Q$ by part sizes and loop bits, removing the loops. Require that the [small-fibre test](Towers.md) succeeds on $Q$ with fixed constants $a,b$.

Under the local permutation group theorem of [canonization with local symmetries](../CanonizationWithLocalSymmetries/README.md), these graphs have deterministic polynomial-time canonization and full labeling cosets. The hypotheses are checkable on a single input. No partition, error locations or component names are supplied.

### Why this includes small parts

Suppose a graph is obtained from a looped quotient of off-diagonal degree at most $\Delta$ by blow-up and sparse toggling. Let $d$ bound the number of discrepancies per row from the **full** blown-up matrix, including its diagonal. For an off-diagonal error bound $d_0$ one can take $d=d_0+1$ to allow for a missing loop. Suppose any two different quotient rows disagree on columns whose total part size exceeds $4d$. The distance test recovers exactly the parts by the triangle inequality. A rectangle with a side larger than $2d$ decodes correctly by counting into the large side.

The omitted tiny-by-tiny entries contribute degree at most $2d(\Delta+1)$ because every tiny part has size at most $2d$. Thus $D=d+2d(\Delta+1)$ suffices under the full-row convention. Apply the quotient test after this omission. There can be arbitrarily many singleton parts.

### Proof

Fix a successful seed on $Q$ and retain its layer colours. [Theorem 6](Towers.md) gives a canonical copy of this marked quotient, a map to it and its full marked automorphism group $H$. In particular $H$ has composition factors embedding in $S_b$. Retaining the seed until the last step matters, since the group after removing it might have much larger factors.

For each connected component $C$ of $E$, consider the equivalence relation on its vertices given by being in the same quotient part. Canonize the pair consisting of $C$ and this relation without naming its classes. Indeed, root $C$ at each vertex in turn. In the small-fibre construction use constant initial colour on the unrooted vertices. Every nonempty earlier-neighbour set has at most $D$ vertices with that key, since any one earlier neighbour has degree at most $D$. Consequently the process reaches the entire connected component. At a fixed root, canonize the additional equivalence relation as a binary string under the resulting bounded-factor group. Keep all tied roots and maps as in Theorem 6. Singletons cause no difficulty. We now have a canonical component type $T$, a map to it and the whole automorphism group of the pair.

Order the equivalence classes of the numerical canonical component by their least vertex. Let $\Theta_T$ be the group on these classes induced by the pair automorphisms. From any one map to the canonical component read the injection from its ordered classes into the actual parts, transported to the numerical quotient. It is injective precisely because all vertices in the same part were first identified within the component. Changing the component map precomposes by $\Theta_T$. Hence the invariant data are a multiset of typed injection records modulo their respective slot groups.

Apply the local permutation group theorem to that multiset under $H$. Only the group on the parts must have the bounded factor parameter. This is why unrooting a component before forming its record is legitimate. The internal groups $\Theta_T$ may be large.

Every graph map respecting the seed induces a matching of these records. Conversely a matching specifies, for each paired component, a class permutation realized by a component isomorphism. Lift these permutations independently. Their union is a bijection respecting the part map, the errors and the quotient, hence every original edge. To construct a canonical graph, use the canonical record multiset, choosing a fixed representative of each slot orbit by minimizing the successive entries of the injection under point stabilizers. Injectivity ensures the chosen value fixes a unique slot at each step. Take consecutive copies of the canonical components in sorted record order, assign their classes to the indicated parts, and restore the quotient rectangles. Identical copies may be listed in any order because their complete numerical data agree.

For the full group, lift each quotient stabilizer generator by matching equal record orbits and using preimages of the corresponding class actions. The kernel is generated by component automorphisms fixing their classes and swaps of equal records using fixed class-compatible component maps. To see generation, first undo the permutation of components by these swaps. The remaining element acts independently within each component fixing its classes. Ordinary permutation group orbit and stabilizer operations on the explicit domains provide the required lifts and kernels. Finally minimize over successful seeds and retain all tied placements. This last application of the covariant union argument restores the full unseeded labeling coset. $\square$

## A bounded-support decision variant

Suppose every component meets at most a fixed $s$ parts and the quotient test uses bounded smaller-side keys. Then the record theorem is unnecessary. On every ordered tuple of at most $s$ distinct parts put the multiset of component codes of components meeting exactly those parts, with their vertices coloured by the corresponding positions. Compare the strings on these polynomial-size domains under the seeded quotient group. For components use the rooted bounded-degree argument above with the supplied colours. Every component has all of its support orderings represented, so equality of the strings is equivalent to liftability. In this variant the only group comparison needed beyond elementary permutation operations is bounded-composition-factor string comparison. It is enough to test and find witnesses, by using paired trials of roots and matching components within each support by coloured isomorphism type.
