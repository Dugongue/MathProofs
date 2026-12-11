# The method-elimination ladder for special-linear tensor isomorphism

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.** OQ 1.9 asks whether special-linear 3-tensor isomorphism TI_SL reduces in polynomial time to tensor isomorphism TI over the same field.

This package does three things:
- It places every known partial reduction and every known barrier for OQ 1.9 on two axes. One axis is the fidelity of the reduction (what part of the solution space it preserves). The other is the kill radius of the barrier: object, method, representation or grammar.
- It proves one new grammar-level theorem, the tower theorem.
- It states the method class that survives all barriers.

## The problem and its status

Write γ = gcd(n, q−1). On strongly rigid tensors (almost all, n ≥ 8) the charge of a pair splits into two parts:
- the geometric part d₁d₂d₃ ∈ F_q^*;
- the Kummer part, (d₁, d₂) mod F_q^{*n}, of order γ².

The repository contains about twenty packages on OQ 1.9. They are listed in the index SpecialLinearTensorIsomorphismIndex and in the indexes of later rounds. None of them settles it.

## New theorems

| # | Statement | Status |
|---|---|---|
| T1 | **Tower theorem.** Let Γ_tw be the grammar of field-uniform deterministic procedures built from: algebraic constructions defined over the prime field; linear algebra (ranks, kernels, solving); vanishing tests of polynomials over the prime field; TI queries on structures whose automorphism group scheme is smooth and connected; and adaptive control flow on these answers. Every Γ_tw procedure is base-change stable. No Γ_tw procedure decides TI_SL over all finite fields. Explicitly, for n ≥ 8 the instance can be: q with γ > 1, T strongly rigid over F_q, T′ = (diag(λ,1,…), diag(λ⁻¹,1,…), I)·T with λ ∉ F_q^{*n}, and its base change to F_{q^k}, where k is the order of q modulo n′(q−1) and n′ is the prime-to-p part of n. The answer is NO over F_q and YES over F_{q^k}. | proved |
| T2 | **Kummer needs disconnectedness.** As a corollary of T1, a uniform reduction that reads the Kummer part must use at least one of: (a) a TI query on a structure whose automorphism group scheme is disconnected or non-smooth (for example a structure with pins or marks chosen from data); (b) a field-specific operation that does not commute with base change (power maps with q-dependent exponents, counting or enumeration over F_q, choice of field elements). This refines Kummer conservation, which covers algebraic constructions only, to adaptive procedures with TI queries. | proved |
| T3 | **Natural realisations need a large gadget.** Call a construction A ↦ Φ(A) a natural fidelity-0 realisation of TI_SL in TI if Φ(A) consists of A on its three sorts plus explicit data independent of A, and the isomorphisms Φ(A) → Φ(A′), restricted to the three sorts, are exactly the SL³-transporters. Every such construction has the size of an SL-controller: subexponential size is excluded by Corollary G2 of TensorStructureQueriesSeeOnlyDeterminants, and size 3·2^n + 1 is attained (exterior-algebra controller). So TI_SL ≤ TI holds at natural fidelity 0 in exponential size and nowhere below the G2 threshold. Every polynomial partial reduction known is at fidelity −1 (decision only). | proved (from G2 and the controller) |

## The ladder

The fidelity column uses the levels of the repository's fidelity hierarchy:
- −1: yes/no preserved;
- 0: solution sets (here, transporter sets) in natural bijection;
- ∞: a groupoid equivalence.

"Lax" means a surjection rather than a bijection. The ladder levels are:
- OBJECT: one object or invariant ruled out;
- METHOD: a method family ruled out;
- REPRESENTATION: a feature map proved blind;
- GRAMMAR: every procedure in a stated grammar ruled out.

**Positive routes**

| Route | Source package | Fidelity | Scope | Cost |
|---|---|---|---|---|
| Zero padding TI ≤ TI_SL (reverse direction) | SpecialLinearTensorIsomorphismOverInfiniteFields | lax 0, natural | all pairs | poly |
| Exterior-algebra controller | GenericActionWorldsForSpecialLinearTensorIsomorphism | ∞, natural | all pairs | 1 query of size 2^{O(n)} |
| Permutation charge gadget | same | ∞, natural | all pairs, outside linear TI | 1 query |
| Norm chains, cyclic algebras | NormChainReductionForSpecialLinearTI, CyclicAlgebraReductionForSpecialLinearTI | −1 | multiplication tensors over number fields | 1 query |
| Two commutative modes | TwoCommutativeModeTensorDeterminants | −1, reads coordinates | class | poly, fixed F_q |
| Torus kernels, rank frames, diagonal markers | TorusKernelTensorDeterminants | −1, reads coordinates | class | poly |
| Characteristic-p torus hinge | CharacteristicPTorusHingeForSpecialLinearTI | −1, self-certifying | certified tori | poly |
| Connected stabilisers, characteristic 0 | ArithmeticChargeOfConnectedTensorStabilisers | −1 | torus-free class | 1 query |
| Union reading (Prop M2) | TensorStructureQueriesSeeOnlyDeterminants | −1, randomised | needs \|Aut ∩ SL³\| large and det Aut proper | no example known |
| γ = 1 plus geometric routine (Thm 7) | RigidChargeSplittingAndKummerConservation | −1 | rigid | conditional |
| Generic γ = 1 core ⟺ f(T′) = f(T) | CoprimeInvariantDegreesOfCubeTensors | reformulation | generic, q large | evaluation open |
| Rigid S2D ⟺ TI_⊆\|rigid ≤ TI | ContainmentConstrainedTensorIsomorphism | reformulation | rigid | open |
| Capacities (modulus of the geometric part) | SpecialLinearTensorIsomorphismOverInfiniteFields | analytic covariant | ℝ, ℂ, ℚ_p only | not over F_q |
| Search plus stabiliser generators (mark branch) | companion normal-subgroup orbit law, same round | −1 | all pairs | q^{n−1} queries in TI |

**Barriers**

| Barrier | Source | Level | What it kills |
|---|---|---|---|
| Theorem G / Corollary G1 | TensorStructureQueriesSeeOnlyDeterminants | GRAMMAR | all model-S algorithms with queries of size ≤ 2^{n/2}/q |
| Corollary C | same | METHOD | decision-to-search inside model S |
| Theorem M5 | same | GRAMMAR | model S plus algebraic covariants of degree < q, γ > 1 |
| Prop M3 | same | REPRESENTATION | queries built from T′ alone (they see only Aut T′) |
| Corollary G2 | same | REPRESENTATION | subexponential SL-controllers, any kernel |
| Kummer conservation | RigidChargeSplittingAndKummerConservation | GRAMMAR | algebraic equivariant constructions removing Kummer |
| Algebraic semi-invariants are geometric-only | same, Prop 4 | REPRESENTATION | invariant-theoretic Kummer readers |
| Covariant-mark model C | CovariantMarkQueriesForTensorSearch | GRAMMAR (partial) | dense oracle bits beyond covariant-list matching |
| Containment NP-complete | ContainmentConstrainedTensorIsomorphism | METHOD | containment constraints as free gadgets |
| Slice-determinant value sets generically full | SliceDeterminantValueSetsOfThreeTensors | OBJECT | slice-determinant reading on the rigid core |
| Prop M2 with matrix multiplication fails by dimension | CoprimeInvariantDegreesOfCubeTensors (notes) | OBJECT | that candidate |
| Capacities trivial over F_q | SpecialLinearTensorIsomorphismOverInfiniteFields | REPRESENTATION | valuation and absolute-value readers |
| Generic-action world | GenericActionWorldsForSpecialLinearTensorIsomorphism | GRAMMAR | action-generic positive proofs |
| Fixed-language relativisation degenerate | same | (meta) | Baker–Gill–Solovay-type barriers |
| Tower theorem T1–T2 | this package | GRAMMAR | field-uniform procedures with connected-stabiliser TI queries |
| Natural fidelity-0 realisation T3 | this package | REPRESENTATION | subexponential natural gadgets |
| Charge pseudorandomness chain | ChargePseudorandomnessForSpecialLinearTI | (meta, negative side) | unconditional negative answer (it would prove P ≠ NP) |
| No black-box PRA ⇒ CP | same, Thm 6 | METHOD (negative side) | black-box derivations of hardness |
| Oracle-free characters break PRA | GeometricChargeInvariantsOfThreeTensors, Thm 7 | GRAMMAR (conditional) | oracle-free charge readers, under PRA |
| Weak-theory refutation ⇒ P ≠ NP; PV-proof ⇒ witness production | ProvabilityOfTensorIsomorphismReductions | (meta) | weak-theory proofs of either answer, as stated there |

## The surviving method class

A polynomial positive resolution of OQ 1.9 must have all of the following properties:
1. It reads coordinates of T′ non-generically: it is outside model S, outside the generic-action world, and its dense oracle information goes beyond matching covariant lists.
2. **If γ > 1:** it uses TI queries on structures with disconnected automorphism group schemes, or field-specific operations (T2). It is not an algebraic covariant of degree < q (M5).
3. **If γ = 1** (no Kummer part): no grammar-level barrier beyond 1 is known. The task is exact comparison of one semi-invariant of degree prime to q−1 under the orbit promise, using a TI oracle.
4. If its correctness is PV-provable, it converts TI transporters of its own YES queries into an SL³-transporter.

In one sentence: the open part of OQ 1.9 is a non-generic, coordinate-reading evaluation of the charge, Kummer symbol by disconnected-stabiliser queries or q-specific arithmetic, and geometric part by exact semi-invariant comparison; every other method class is closed by a proved theorem.

## Outward-general form

T1 holds for every orbit problem G ↷ X over a finite field with G connected and N ⊴ G connected with torus quotient. Every base-change-stable procedure sees only the geometric part of the charge, and the Kummer part (from the component group of the stabiliser's kernel) needs disconnected-stabiliser queries or field-specific operations. Example beyond 3-tensors: SL_n^d on d-tensors, where the Kummer part is (ℤ/γ)^{d−1} and T1 applies verbatim with g = (diag(λ,…), diag(λ⁻¹,…), I, …, I).

## Prior art

- The death of the Kummer part in finite extensions: DeterminantChargeLangDescent, in this repository.
- The inclusion F_q^* ⊆ (F_{q^k}^*)^n used in T1: proved independently in the companion transfer study of this round, which uses it positively, as a reduction of the geometric part over F_q to OQ 1.9 over F_{q^k}.
- Lang's theorem (torsors under connected groups over finite fields are trivial).
- The fidelity hierarchy and the elimination ladder are this repository's frameworks (FidelityHierarchyOfReductionsIndex).

## Open questions

1. A grammar-level barrier for the γ = 1 geometric part beyond model S: for example, for procedures that evaluate semi-invariants only through polynomial-size arithmetic circuits relative to a TI oracle.
2. Does every polynomial positive reduction necessarily use pins chosen from T′ (disconnected stabilisers) when γ > 1, or can q-specific arithmetic alone suffice?
3. Close the size window for natural fidelity-0 realisations (T3) between the G2 threshold and 3·2^n + 1.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9). S. Lang (Lang's theorem). Companion packages listed in the tables.

Proofs: [Proof.md](Proof.md).
