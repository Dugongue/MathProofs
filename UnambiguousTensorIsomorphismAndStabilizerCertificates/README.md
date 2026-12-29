# Unambiguous tensor isomorphism and stabilizer certificates

**Research proofs for independent review. Unrestricted tensor isomorphism in UP remains open in these notes.** The results concern dense finite-field tensors with ordered modes. A UP verifier accepts exactly one binary word on a positive input and none on a negative input. A unique transcript for a value means there is one complete polynomially verified word giving that value. For promises we specify which inputs must satisfy the hypotheses.

## Principal results

* [Maximal tori from tensor equations](Tori.md) gives a polynomial calculation with a unique arithmetic transcript of the geometric weight decomposition of one rationally defined maximal torus. It covers every smooth stabilizer, and nonsmooth stabilizers under a polynomial local nilpotence bound. It allows nonsplit tori and coincident differential weights.
* [Solvability from two coefficients](Reflections.md) proves that a smooth connected closed matrix group is solvable exactly when the first two coefficients of its based jets are simultaneously triangularizable. One coefficient suffices in odd characteristic. A smooth tensor example in characteristic two requires two. The test recovers the root directions of the reductive quotient without computing the unipotent radical.
* [Geometric lines and rational graph isomorphism](Permutation.md) gives a polynomial many-one equivalence with GI for a promise class of ordinary TI in fixed characteristic. It requires simple torus weights on each named space, no prime-to-characteristic torsion in the diagonal quotient lattice, and generation of the integral support relations by bounded-length relations. It allows nonreductive connected stabilizers. The forward calculation over variable characteristic has a unique arithmetic transcript. **UP on this family is equivalent to GI in UP.** The graph on the geometric lines uses a Weyl correction of Frobenius.
* [The order test](Order.md) reduces both ordinary TI and its complement to the same square-order predicate on a single concise tensor, for either ordinary or special-linear stabilizers. It also gives perfect-power and prime-valuation versions. This includes variable characteristic. Even the affirmative side of one of these tests in UP would yield ordinary TI in both UP and coUP.

## Direct UP criteria

| Setting | Sufficient hypothesis | Output |
|---|---|---|
| [The defining characteristic core](Core.md) | Fixed field. Bounded dimension of the represented augmentation ideal modulo its square and of the module top for the largest normal $p$-subgroup | UP for ordinary and determinant-constrained comparison, including unbounded subsequent layer widths |
| [Permutation actions](Trees.md) | Boundedly many orbits and bounded Frattini branching of the largest normal $\ell$-subgroup for a fixed prime | UP for graphs and bounded-arity relations, including the residual line actions |
| [Normal products of simple factors](Factors.md) | Solvable quotient, distinct polynomial-size factors in an embedding antichain and bounded local tables with solvable commutant units | UP for ordinary and determinant-constrained bounded-arity systems, with no supplied order or factor list |

These criteria do not invoke the full-order selector. The first two identify an initially unknown normal subgroup by testing larger normalizers and then forcing completeness. The third uses perfectness to exclude every omitted factor, then synchronizes only the outer choices appearing together in a tensor piece.

[Sections 4–5 of the order note](Order.md) use additional earlier research proofs. One result handles arbitrarily many components provided every component meets the block scalars on the recovered torus weights. Another transfers a single base permutation order through all required extension fields and then to simultaneous determinant conditions. In particular the graph criterion and this transfer combine on the ordinary family above, even for special-linear comparisons.

## Dependencies and limits

The [signed counting construction](https://hexagonmath.org/2612.09926v1) uses cancellation. The [power-of-two witness approach](../PowerOfTwoWitnessesForFiniteFieldTensorIsomorphism/README.md) allows multiplicity. The [earlier optimum certificate](../UnambiguousTensorComparison/counting.md) has exactly one full-order word, but can also accept words at smaller divisors. The two conditional transfers here use that certificate, including its component selectors, and the [determinant image proof](../DisconnectedStabilizersAndTensorComparison/counting.md). No inference from signed or power-of-two counts alone to UP is made.

The [binary flag reductions](../PermutingLongBinaryFlags/README.md) motivate keeping all simultaneous choices when passing to a label action. Here a full graph comparison represents one Frobenius-stable component. Independent tests on unrelated pieces would lose the global permutation. A separate easy case is scalar rigidity. On ordinary positive instances with only the unavoidable scalar kernel, normalize the first nonzero entry in each of the first two matrices to one and compensate on the third. This leaves one comparison. A high-density rigidity theorem would only justify that rule on its stated domain. Extra symmetries on exceptional inputs remain decisive for UP.

The [simultaneous scheme construction](../SimultaneousPlaneSchemesAndTensorIsomorphism/README.md) permits a prescribed plane scheme alongside arbitrary tensor comparison. Thus even a fixed simple auxiliary scheme supplies no general mechanism here for selecting one component. The [constant stabilizer construction](../DisconnectedStabilizersAndTensorComparison/matrix.md) places arbitrary TI in fixed characteristic on tensors with only scalar connected symmetries. For those instances maximal-torus recovery can leave a single large weight space per mode. The graph reduction cannot be applied on that basis. Even when all its hypotheses hold, general graph isomorphism survives.

The notes use mathematical proofs only. No computational experiments or proof-assistant checks were used. There is no priority claim.
