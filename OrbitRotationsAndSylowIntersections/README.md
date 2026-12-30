# Cycle rotations and Sylow intersections in graph automorphism groups

These informal, AI-assisted proofs give unambiguous certificates on specific classes of graphs. The unrestricted problems remain open here. No generators of the full automorphism group are supplied.

Let $X$ be a finite simple vertex-colored graph with its input vertex order, and $K$ its color-preserving automorphism group. We study two tasks.

* For vertices $x,y$, give exactly one accepting word if some element of $K$ takes $x$ to $y$, and none otherwise.
* Certify the value of $v_2(|K|)\bmod 2$ by exactly one accepting word for the correct answer, and none for the other answer.

Verification is deterministic polynomial time with polynomial length words. For a promise, the specified counts are required only on inputs satisfying it. Words use canonical ordered encodings with no free padding. Algorithms inside the proofs establish the time bounds.

## Results

| Proof | Main conclusion |
| --- | --- |
| [1. Independent cycle rotations](Rotations.md) | An exact witness count on every marked graph. Uniqueness is characterized by the cycle groups at points that every primary lift moves. This gives positive unambiguous verification when the induced groups on the vertex orbits are cyclic or regular simple groups, in arbitrary mixtures. |
| [2. Coupled local actions](LocalActions.md) | Iterating normal closure yields a different unique certificate. It covers regular affine groups of the line over a fixed finite field and allows natural affine actions away from the source orbit under the stated action conventions. |
| [3. Sylow tests](Sylow.md) | The full group has a unique certificate under tree bounds at the primes dividing its index in an available overgroup. An independent argument transfers unique exponent certificates from marked graphs over an invariant family of size prime to the chosen prime. |
| [4. Intersections of Sylow subgroups](Intersections.md) | Under tree bounds at a single prime, the exact exponent has a verifier whose number of words is an explicit subgroup index. Connectivity by bounded-index intersections with the stated normalizer conditions makes the index one, even with exponentially many Sylow subgroups. |

The first two results are positive certificates for a **marked pair in one graph**. The last two give both answer values on their respective promises. The rotation proof needs no negative comparison queries. In the intersection proof, different choices of Sylow subgroup lead to the same table whenever their associated overgroups generate the full group.

## Relation to graph isomorphism

For context, unrestricted positive common-orbit verification is equivalent to graph isomorphism in $\mathsf{UP}$. In one direction mark the two vertices separately in two copies of the graph and ask for isomorphism. In the other, connect each input graph by adding a universal vertex of a fresh color. In the disjoint union the two new vertices are in one orbit precisely for isomorphic inputs. This direction can create actions outside the promises above. For example, interchanging two stars introduces many choices of leaf matching.

The order bit is a stronger target in the sense that certifying both its values would give both GI and its complement in $\mathsf{UP}$. Recall the [single-bit argument](../GraphIsomorphismAndOrderBits/README.md). Let $a,b$ be the automorphism group orders of the two graphs. Take the two connected rooted copies as above and add one more copy of each with separate tags distinguishing the extra copies from everything else. The resulting automorphism order is

$$
(ab)^2\,2^{[\text{the inputs are isomorphic}]}.
$$

The two untagged components can be exchanged exactly in the isomorphic case. If ordinary uncolored graphs are required, number the colors consecutively from one and attach at each vertex of color $j$ three private pendant paths of lengths $1,2,3+j$. The old vertices are exactly those of degree at least three and extensions are unique.

Conversely, unique verifiers for both outcomes of GI would uniquely certify every answer in a polynomial sequence of pinned comparisons. For each vertex in turn, test every possible image under automorphisms fixing the preceding vertices, by individualizing those vertices and comparing the two markings. Multiplying the resulting orbit sizes gives $|K|$ by orbit-stabilizer. A false transcript has a first false answer and therefore no accepting word. This recovers the bit. These reductions do not establish that the graphs they construct satisfy any of the structural hypotheses.

For earlier results on cyclic actions and on certification with known orders, see [Certificates and rigidity](../GraphIsomorphismAndOrderBits/Certificates.md). The tree and pair-orbit constructions used here are recalled with proofs in the respective sections.
