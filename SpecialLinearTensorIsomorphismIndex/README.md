# Special-linear versus ordinary tensor isomorphism: index of results

Status: informal written proofs, for review, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.**

The question asks whether special-linear 3-tensor isomorphism (TI_SL) reduces in polynomial time to ordinary tensor isomorphism (TI) over the same field. This index collects 14 packages. They make three kinds of contribution:

- they enlarge the classes on which the reduction holds;
- they give barrier theorems for broad models of reductions;
- they reduce the generic case to a single assumption.

## Positive results: TI_SL ≤ TI on explicit classes

| Package | Result |
|---|---|
| [NormChainReductionForSpecialLinearTI](../NormChainReductionForSpecialLinearTI/) | Number fields, unconditional. Multiplication tensors of any Galois extension, and étale algebras whose Galois closures have polynomial degree: one deterministic many-one TI query. |
| [CyclicAlgebraReductionForSpecialLinearTI](../CyclicAlgebraReductionForSpecialLinearTI/) | Number fields. Galois extensions with cyclic Sylow subgroups: one query, via cyclic algebras. Also covers bounded non-cyclic Sylow subgroups. |
| [ArithmeticChargeOfConnectedTensorStabilisers](../ArithmeticChargeOfConnectedTensorStabilisers/) | Characteristic 0, any tensor. Given coradical-torus data, the whole connected-group contribution to the charge is one TI query. Most of the torus data is computable without integer factoring. Local–global: Hasse holds for cyclic norm tensors and fails for Tate's Q(√13, √17). |
| [GeneratorFreeDeterminantSystemsOverFiniteFields](../GeneratorFreeDeterminantSystemsOverFiniteFields/) | Deterministic decision of multiplicative systems over several extension fields, removing an earlier P = BPP hypothesis. Squarefree-trace and two-slice classes become polynomial for p ≤ poly(N), and quasi-polynomial under the announced ERH. |
| [TorusKernelTensorDeterminants](../TorusKernelTensorDeterminants/) | Finite fields. Removes the O(log N) size limit on the point-fixing algebra from the earlier geometric-rank-frame reduction (many small simple factors; commutative factors of any degree). Also: a deterministic cyclic torus coset search with m·q^m queries, and a generic rank-point lower bound of 2^{Ω(√n log n)}. |
| [TwoCommutativeModeTensorDeterminants](../TwoCommutativeModeTensorDeterminants/) | Finite fields. If two modes have commutative semisimple point-fixing algebras, there is a deterministic polynomial reduction with the full determinant coset. |
| [CharacteristicPTorusHingeForSpecialLinearTI](../CharacteristicPTorusHingeForSpecialLinearTI/) | Characteristic p. Exactly when a maximal toral subalgebra of Der(T) gives the maximal torus. A self-certifying reduction that answers correctly or abstains, and needs no smoothness promise. Remaining input: a maximally split torus. |

## Structure of the charge

| Package | Result |
|---|---|
| [DeterminantChargeLangDescent](../DeterminantChargeLangDescent/) | The charge group of any tensor splits into a geometric part (seen by relative invariants, stable under field extension) and a Kummer part (invisible to invariants, killed by finite extensions). |
| [RigidTensorSpecialLinearCharge](../RigidTensorSpecialLinearCharge/) | Generic (strongly rigid) tensors: charge group of order (q−1)·gcd(n,q−1)². Given a TI oracle, TI_SL is equivalent to computing the charge. Known average-case TI search algorithms are exponential. |
| [RigidChargeSplittingAndKummerConservation](../RigidChargeSplittingAndKummerConservation/) | On rigid tensors TI_SL is a geometric question (d1d2d3) together with Kummer questions, and every algebraic construction preserves this split. Padding cannot remove the Kummer part. When gcd(n,q−1) = 1, computing d1d2d3 suffices. Corrects a degree-n invariant claim in the previous package. |
| [GeometricChargeInvariantsOfThreeTensors](../GeometricChargeInvariantsOfThreeTensors/) | Degree-n invariants exist only in characteristic 2, where the only one is the 3D permanent (ParityP-complete over F_2). A table of invariant degrees for n ≤ 9. An oracle-free geometric-part routine would break the Ji–Qiao–Song–Yun pseudorandom-action assumption. |

## Barriers and the final form

| Package | Result |
|---|---|
| [TensorStructureQueriesSeeOnlyDeterminants](../TensorStructureQueriesSeeOnlyDeterminants/) | Queries built from copies of T and T′, marks and gadgets see the transporter only through its determinant triple. **Theorem G:** no determinant-reading gadget exists below size 2^{n/2}/q, so inside this model TI_SL ≤ TI needs q^{n−1}/poly queries. **Theorem M1** extends this to conjugation-free queries on any tensor with a proper determinant group. |
| [ChargePseudorandomnessForSpecialLinearTI](../ChargePseudorandomnessForSpecialLinearTI/) | On almost every rigid orbit, TI_SL ≤ TI holds exactly when charge pseudorandomness relative to a TI oracle fails. That assumption implies hardness of TI search even with a decision oracle, and P ≠ NP. It cannot be derived from the pseudorandom-action assumption by a black-box reduction. |
| [HeightBarrierForTensorSearchOverQ](../HeightBarrierForTensorSearchOverQ/) | Over Q the generic core of the question is TI search-to-decision. In the one-sided query model, a transporter with b-bit entries needs about 2^b queries, regardless of query size. |

## What remains open

- Over finite fields: whether charge pseudorandomness holds on generic rigid tensors.
- Over Q: TI search-to-decision.
- Conjugation-type queries for fixed q.
- Computing a maximally split torus (constructive Lang).
- Galois-twisted code tensors with two large constant-rank legs.
- Real sign subgroups for non-solvable stabilisers.

## Credits

The question is due to Chen, Grochow, Qiao, Tang and Zhang. The compiler used throughout is Futorny–Grochow–Sergeichuk (2019). ERH-conditional statements use the Extended Riemann Hypothesis as announced by L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); the full proof is not yet public. Other cited results are credited in each package.
