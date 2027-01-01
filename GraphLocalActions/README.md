# Graph symmetry certificates beyond small local Sylow loss

For an action $L$ on $b$ children the local loss at a prime $p$ is $v_p(b!)-v_p(|L|)$. Earlier [tree recovery](../GraphSylowTransport/Trees.md) bounds this loss. The results here replace that requirement in several settings. They do **not** establish unrestricted graph isomorphism in FewP.

## Nonsolvable groups

* [A FewP bound from a transitive solvable radical](Radical.md) uses the largest solvable normal subgroup of the full graph automorphism group. If this radical acts primitively, or transitively in the square-sum range below, positive comparison belongs to promise FewP. In fact the number of accepting words on an isomorphic pair is the sum of the squared conjugacy orbit sizes of the maximal solvable subgroups of the source. A third version uses bounds on eligible chains. Knowing the order of the radical in these settings suffices for unambiguous recovery and both comparison answers.
* [Local radicals](LocalRadicals.md) strengthens the primitive case to promise $\mathsf{UP}\cap\mathsf{coUP}$ and unambiguous recovery of the full comparison coset, without supplied orders. This holds at every depth of a preserved tree when the radical of each local action is primitive. The local groups can be nonsolvable. No bound is imposed on the prime, dimension or number of linear summands. The same chapter treats transitive radicals under a cubic arithmetic condition and gives a nonsolvable example.

## Solvable actions

* [Covering solvable overgroups](Envelopes.md) gives a deterministic polynomial-time construction from a primitive solvable permutation group on $b$ points. Each of its solvable overgroups is contained in some member of a polynomial list of groups of polynomial order. Section 7 lists all maximal solvable overgroups exactly and gives the full normalizer. The theorem also lists all conjugating bijections between two given primitive solvable actions. The proof uses the structure theorem of [Yang, Vasil'ev and Vdovin](https://arxiv.org/pdf/1612.05959#page=2), a count of cyclic extensions, and a recursive enumeration of permuted direct sums.
* [Verifying full graph symmetries](Verification.md) proves promise $\mathsf{UP}\cap\mathsf{coUP}$ and unambiguous recovery of the full comparison coset on transitive graphs with a preserved tree and primitive solvable actions on children at every node. The star includes the primitive case. No local loss bound is needed at any node. There is a second version for any number of named primitive solvable orbits of a simple graph.
* [Section 3](Verification.md) handles hidden trees. In particular for transitive solvable full automorphism groups it suffices that $\sum_p v_p(n)^2\log_2 p=O(\log n)$, improving the [cubic condition](../GraphActionsBeyondPrimitivity/Affine.md). Alternative hypotheses count eligible chains and charge only imprimitive steps. These results use classical group algorithms and require no recent graph canonization manuscript.

## Other actions and ambiguity

* [Chains of invariant partitions](Chains.md) dispenses with solvability and Sylow loss under bounds on the number of compressed chains and their widths. It also gives a total UP recognition test allowing large alternating intervals.
* [Layered descriptions](Layers.md) permits arbitrary overlap among subset descriptions at unbounded depth. It removes the loss charge on these levels and treats hidden products of subset actions under the stated local hypotheses. It retains a bound at the remaining free fibers. These two chapters explicitly depend on external string or canonization manuscripts, as specified there.
* [Paired moves](Moves.md) uses the images of a point under a permutation and its inverse to certify subgroup indices. Its last theorem bounds the number of positive comparison words by
$$
D\sum_{i=0}^{\min(k,n)}\binom ni(nD)^{ri}.
$$
Here $D$ bounds the certified index, at most $k$ steps fail a deterministic generation test, and each such step needs at most $r$ generators over its child. For polynomial $D$ and constant $k,r$ this yields a total FewP language of isomorphic pairs admitting the specified source certificate.

## Scope

These are informal mathematical proofs. No experimental or formal verification is claimed. The list of possible overgroups is generated **inside** verification of one proposed group. Guessing the list index, a tree, a generator tuple or an unrestricted isomorphism as a fallback could increase the number of accepting paths. In the promise results the existence of a suitable true action is essential to the uniqueness argument. In the total results the language explicitly includes the certificate condition.
