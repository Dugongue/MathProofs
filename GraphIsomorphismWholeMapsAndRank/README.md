# Graph isomorphism and the cost of local extension

When can many choices of local maps be made consistently? These research notes for review address this question in the graph comparisons of [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1). They contain written proofs of an exact obstruction and several ways to reduce the upper estimates. Results using that preprint are conditional on the cited structural arguments. We have not independently established its graph algorithm.

**The unrestricted running-time exponent remains unchanged in this work.** The results separate the cost of one local extension from the number of times that cost must be paid.

## What changes in the comparison

Write $x$ for the speed parameter in the preprint, $q$ for the field size, $z=\log_2(2q)$ and $w=O_A(\sqrt{x/z})$ for the individual point bound. Rank counts paired axes that must be set aside for a common subgroup to fix the terms of one equation. In the table, the block multiplier measures how much a locality radius grows across one physical block. It is distinct from running time.

| Assumptions | Proven conclusion |
| --- | --- |
| A binary comparison with one block and rank-$b$ records | The exact generating rank is $(b-r+1)2^{r-1}$ for the family in [Short tests](Coherence.md). Every smaller subspace assignment lifts to a true group element. |
| Normal map kernels in the passing group and derived lengths $s=O_A(w)$ | [Simultaneous whole maps](Simultaneous.md) gives log multiplier $O_A(x^2/z)$ across all grades together. This includes abelian translation groups. |
| Thin displacement image | [Short generators](Frattini.md) gives paired rank $O_A(w)$ directly, independently of the number of earlier comparisons. |
| Pure tensor degree $d$ and existing generators with enough ambient room | [Compression](Compression.md) gives rank $O_A(1+w+d)$. Failure under the reserve hypothesis forces a large simple constituent. |
| General quotient sequences in the comparison | [Sharing exterior dimension](Reserve.md) separates the rank and dimension bounds and removes a repeated factor from the multiplier. Its leading general exponent is unchanged. |

The [finite-field proof](Polarization.md) gives an exact rank formula for equations on homogeneous polynomial values. It also gives a range in which local tensor functionals yield precisely those values. The binary example has a shorter proof by recursively splitting a sum in half.

## What the obstruction rules out

In the binary family every test may insist on a common true lift for all its operands and their prerequisites. Pair tests suffice to recognize the output space. A simple graph realizes the group, records and bit actions. The exponential threshold survives all these requirements. The construction does not force the outer graph algorithm to encounter this particular comparison. It gives no lower bound on the time needed to decide whether two graphs are isomorphic.

The positive results explain why the example also gives no reason to pay an exponential loss at each grade. In the abelian case the subgroup of all admissible lists can be written directly in source coordinates. That makes it possible to prescribe a layer simultaneously at every member of a block, even if its target name moves.

## What remains for unrestricted graphs

Lemma 60.8 of the cited manuscript has a general logarithmic multiplier of order at most $O_A(x^{7/2}/\sqrt z)$ per block. The path and earlier-list calculation of Lemma 60.9 allows a further factor of order $\sqrt{x}$ in the logarithm. The leading general estimate still allows $O_A(x^4)$. A better bound on a special class of blocks does not reduce this maximum when all blocks can fall outside it.

Three precise issues remain. Passing to a normal subgroup to retain each whole reading can introduce large modules invisible in the original point grades, as Example 4 of [Simultaneous whole maps](Simultaneous.md) shows. A low tensor degree alone cannot replace the preliminary support hypothesis in [Compression](Compression.md), even in degree two. Finally, the exact tensor obstruction shows that short lists and graph realization alone cannot give polynomial radius for a single extension. An unrestricted improvement would need additional information about the comparisons selected earlier, or a way to control the final displacements while retaining less information at individual keys.
