# Exact postselection and uniform isomorphisms

**Main result.** For graph isomorphism and ordinary and special-linear dense finite-field tensor isomorphism, both answers admit two exact postselection tests. These also work for **any** polynomial-time Boolean function of the answers and factored stabilizer orders from a fixed number of adaptive batches.

| Test | Surviving fair-bit strings | Conditional probability of output 1 on no | On yes |
| --- | --- | --- | --- |
| $\mathcal D$ | $2^e$ | $1/4$ | $3/4$ |
| $\mathcal O$ | $3(2^k-1)$ | $1/3$ | $2/3$ |

Here the second line uses a strengthened form of the odd-total definition. Exponents can depend on hidden data. The classes are defined in this work. Their intersection equals $\mathcal D\cap\mathsf{SPP}$. Relative to one recursive oracle the two classes and SPP are pairwise incomparable. This makes the intersection a substantive restriction in that setting.

## Proofs

* [Classes](Classes.md) gives the equivalence, both signs of the odd-total formula, and the oracle results.
* [Rows](Rows.md) realizes counts depending on hidden reports, including when earlier reports determine all later fields and multiplicities.
* [Observations](Observations.md) gives the isomorphism inputs and proves the full distribution law. On survival the output is the entire correct string with probability $1-2^{-r}$ and an independent uniform string otherwise, for any positive polynomially bounded $r$.
* [Positive](Positive.md) gives a prime-exponent Mersenne total with empty negatives for positive access in fixed rounds. An exponentially small fraction of accepting words can be made to misreport the entire transcript. It also treats sparse projections and adaptive queries with polynomially many rounds.
* [Fibres](Fibres.md) requires each genuine map to occur equally often. A factorial total is possible exactly for polynomially bounded prime factors of the stabilizer orders. The corresponding Mersenne criterion uses the order of 2. Graphs also admit optimally rounded multiplicities for prescribed separated totals.

## Transfers

The decision and postselection results apply to any polynomial-time many-one preimage by preprocessing each query. For example they cover [tensor comparison over the characteristic-power tower](../IsomorphismAndRestrictedCounts/Tower.md) on finite-layer inputs, [intrinsic comparison for the degree-two point completion](../CurvatureComplexity/Completion.md) and [linear triple systems with unit entries](../SupportThree/Equivalence.md) over binary-encoded prime fields. In the last case each coordinate pair occurs in at most one triple. For [projective counts on the path restriction](../TripleCounts/Fibers.md), the metric reduction with known divisor also transfers the exact output law for the count, by applying division inside the output circuit before adding uniform noise. These transfers concern the decision bits. Arbitrary reductions need not preserve the orders or individual isomorphisms.

For the [graph encoding by triples with identical integral cut data](../IsomorphismAndRestrictedCounts/Networks.md), the correspondence is bijective on admissible site permutations for graphs on at least four vertices in the specified layout. Apply the graph verifier and replace each output map by its forced lift, leaving the accepting words untouched. Thus factorial uniformity and the optimal rounding bound both hold for site permutations, including the simultaneous amplification and returned-tensor regime there. This counts site permutations only. The continuous choices of local maps are excluded.

These are written arguments for independent review. The finite-field applications rely on the earlier [signed order](../FiniteFieldTensorEPAudit/counting.md) and [unsigned prime-record](../FiniteFieldTensorEPAudit/matrix.md) proofs. The graph applications are independent of those inputs. The results give no unrestricted UP bound, ordinary class separation, or polynomial survival guarantee.
