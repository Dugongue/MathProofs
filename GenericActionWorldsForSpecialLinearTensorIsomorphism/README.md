# Generic-action worlds for special-linear tensor isomorphism

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.** OQ 1.9 asks whether special-linear 3-tensor isomorphism TI_SL reduces in polynomial time to ordinary tensor isomorphism TI over the same field. This package builds relativised worlds for the question: worlds where the reduction exists and worlds where it provably does not. It then states exactly which proof techniques the pair of worlds excludes.

## The problem and its status

Write G = GL_n(q)³ and N = SL_n(q)³. For T′ = g₀T the charge of the pair is the class of g₀ in Q = G/(N·Aut T). On strongly rigid tensors Q ≅ F_q^* × (ℤ/γ)², where γ = gcd(n, q−1). TI_SL asks whether the charge is trivial.

Known barriers in this repository:
- **TensorStructureQueriesSeeOnlyDeterminants** (Theorem G, Corollaries G1, G2). In the structure-query model S, no polynomial reduction exists.
- **ChargePseudorandomnessForSpecialLinearTI**. An unconditional "no" answer would prove P ≠ NP.

No relativisation result for OQ 1.9 was known. An earlier project note (TISLAtlas200) describes the category and measure of oracles that would erase a separation, conditional on the separation.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Fixed-language relativisation is degenerate.** For fixed languages A, B: A ≤_p^O B holds for every oracle O iff A ≤_p B. It fails for some O iff A ≰_p B. So an oracle world in which OQ 1.9 fails exists iff OQ 1.9 is false, and that would prove P ≠ NP. No Baker–Gill–Solovay pair of worlds can be built unconditionally for OQ 1.9; to relativise, one must relativise the action. | proved (elementary) |
| 2 | **Generic-action world (fails).** The world W(𝒰_s) is defined as follows. The GL³-orbit of T carries uniformly random labels. The algorithm gets an encoding oracle (explicit tensor ↦ label), an action oracle ((h, label) ↦ label of h·point), and an orbit oracle. The orbit oracle decides G-isomorphism of structures whose copies are labelled points and whose explicit gadgets have total sort dimension ≤ s. Assume n ≥ 5, q ≥ 3 and s ≤ 2^{n/2}/q. Then every algorithm, even with unbounded computation, that decides TI_SL on strongly rigid pairs with error ≤ 1/3 makes at least q^{n−1}/(12γ) − 1 oracle calls. | proved, modulo Corollary G1 (repository, unaudited) |
| 3 | **Gadget-size worlds (threshold).** In W(𝒰_s) with s ≥ 3·2^n + 1, one orbit query decides TI_SL, on every pair, rigid or not, over every field. The query uses the exterior-algebra controller: sorts Λ^k V_i, the wedge maps V_i × Λ^k V_i → Λ^{k+1} V_i, and a pinned vector in Λ^n V_i. So the base-2 logarithm of the cheapest controller size lies between n/2 − log₂ q and n + log₂ 3. Positive and negative worlds share the same generic access and differ only in the size of explicit gadgets. | proved (controller); lower end from Theorem G |
| 4 | **Permutation world and the linearisation gap.** Let n ≥ 3, q ≥ 3 and (n,q) ≠ (4,2). Every transitive G-set of size < (q^n−1)/(q−1) is a G/N-set: N acts trivially on it. Add to the gadgets of W(𝒰_s) the regular G/N-set (F_q^*)³, on which G acts through the determinant triple (size (q−1)³). Then TI_SL is decided with one query, on every pair. So the charge, as a permutation module, has degree ≤ (q−1)³. Its nontrivial quotients have degree as small as the least prime factor of q−1. As a linear structure seen by a TI oracle it needs size > 2^{n/2}/q. OQ 1.9 is exactly the question whether this gap can be bridged by data read from the coordinates of T′. | proved |
| 5 | **Black-box field world collapses.** Suppose F_q (q ≤ poly(n)) is given as a black-box field: random labels, +, ×, inverse, equality, and the TI oracle on black-box tensors. That world is polynomially equivalent to the real one, so field-genericity gives no barrier for small fields. | proved (elementary) |
| 6 | **Excluded techniques (corollary of 2–4).** (i) No proof of TI_SL ≤ TI can be action-generic, meaning valid in W(𝒰_s) for all labellings. This excludes collision and birthday search on orbit points, random self-reduction of the action (orbit self-reduction, Lemma 1 of the CP package), hidden-subgroup-style sampling, and every model-S argument. A positive proof must read coordinates of T′ non-generically. Lemma M4 shows that a barrier against that would prove P ≠ NP. (ii) No proof of TI_SL ≰ TI can use only properties that W(𝒰⁺) shares: that the oracle is an orbit oracle on a family closed under products and explicit G-sets, that TI ∈ NP ∩ coAM, self-reducibility, or completeness. A negative proof must use that the oracle is linear-only. | proved, from 2–4 |

## Reading

There are two natural ways to relativise. Relativising the reduction machine is empty (Result 1). Relativising the action gives an honest pair of worlds:
- generic access with small gadgets fails, by an information-theoretic bound;
- generic access with one exponential-size or permutation gadget succeeds with one query.

What separates them is a single number: the size of the smallest *linear* structure on which SL³ acts with a nontrivial charge. In the permutation world that number is at most (q−1)³. In the linear world it is at least 2^{n/2}/q and at most 3·2^n.

## Outward-general form

Results 1, 2 and 4 hold for any group action with a normal subgroup N and abelian quotient, provided three ingredients hold:
- a structure-query barrier of Theorem-A type;
- a minimal-index bound for N;
- an oracle that accepts only linear structures.

Two instances:
- GI versus even-GI (G = S_n, N = A_n). The minimal index of A_n is n, so small permutation gadgets and individualisation exist, and the reduction is known.
- d-tensors with SL_n^d. The same proof gives the d-mode exterior controller of size d·2^n.

The general law (mark index, controllers, search plus stabiliser generators) is developed in the companion normal-subgroup orbit law of the same round, which is cited rather than re-proved here.

## Prior art

- Baker–Gill–Solovay (relativisation).
- Bennett–Gill (random oracles).
- Generic group models: Shoup; Maurer. Generic group actions: Duman, Hartmann, Kiltz, Kunzweiler, Lehmann, Riepel.
- Boneh–Lipton (black-box fields).
- Patton and Cooperstein (minimal permutation degree of PSL_n(q)), as used in TensorStructureQueriesSeeOnlyDeterminants.

The exterior-algebra controller is a standard construction. Its use as a TI_SL controller matches the earlier volume-optimum lower bound in this repository (auxiliary sort of dimension ≥ C(n, ⌈n/3⌉) for field-uniform controllers). The arity law ("controllers live in the top exterior power") is due to the companion normal-subgroup package of this round.

## Open questions

1. Close the exponent window [n/2 − log₂ q, n + log₂ 3] for the cheapest linear controller.
2. A world with coordinate access that is not action-generic but still provably fails. Candidates are algebraic access of degree ≥ q, or access through a black-box extension field for large q.
3. Black-box prime fields with p superpolynomial. Boneh–Lipton de-label these in subexponential time, so no exponential barrier is possible. Is a polynomial one possible?

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9). T. Baker, J. Gill, R. Solovay; C. Bennett, J. Gill; V. Shoup; U. Maurer; J. Duman, D. Hartmann, E. Kiltz, S. Kunzweiler, J. Lehmann, D. Riepel; D. Boneh, R. Lipton; W. H. Patton; B. N. Cooperstein. Companion packages: TensorStructureQueriesSeeOnlyDeterminants, ChargePseudorandomnessForSpecialLinearTI, PinnedSystemEquivalenceIsTensorIsomorphism.

Proofs: [Proof.md](Proof.md).
