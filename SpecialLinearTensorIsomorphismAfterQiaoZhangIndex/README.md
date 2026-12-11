# Special-linear versus ordinary tensor isomorphism after Qiao–Zhang: index of a four-direction attack

Status: informal, not independently audited. This index covers five packages written in one campaign on Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135, §1): "Is TI_SL contained in TI? Are they equal?" It continues [SpecialLinearTensorIsomorphismIndex](../SpecialLinearTensorIsomorphismIndex/) (14 packages) and uses the stock indexed in [QiaoZhangCrossoverIndex](../QiaoZhangCrossoverIndex/).

## Bottom line

**OQ 1.9 is open.** It is not solved on all inputs, not on almost all inputs, and no new class with a polynomial-time reduction TI_SL ≤ TI was found in this campaign. A literature search of 2025–2026 work (Grochow–Qiao IV; Grochow–Qiao–Stange–Sun V, arXiv 2611.00735; Zhang–Wang–Zhou, arXiv 2611.18084; arXiv 2604.00591; arXiv 2603.27128; the unrefereed Qiao–Zhang manuscript of November 2026; recent Hexagon papers) found no resolution and no special case outside this repository.

Equal running times are not reductions. Qiao–Zhang (Thm 8.1, unrefereed) put TI and TI_SL over F_q both in q^{O(n)}. That settles nothing here, and no result below depends on Qiao–Zhang.

What changed:
- **The second half of OQ 1.9 is elementary.** TI ≤ TI_SL over every field, by zero padding. So "equal" is equivalent to "TI_SL ≤ TI".
- **The algebraic side of the geometric charge is closed.** For every n ≥ 3, SL_n³-invariants exist in coprime degrees, over ℂ and every F̄_p. On almost every tensor with gcd(n, q−1) = 1, TI_SL is TI plus the equality f(T′) = f(T) of one fixed invariant. The open part is purely computational: decide that equality under the promise T′ ∈ GL·T.
- **The search route is pinned down.** Containment-constrained TI is NP-complete over every F_q. On rigid tensors it is exactly search. Model S needs about q^{n−2} queries for one containment, and covariant-mark extensions add only list matching.
- **Coordinate covariants are mapped.**
  - Slice-determinant value sets read only the Kummer part, and are empty of information on almost every orbit.
  - Over ℝ, ℂ and ℚ_p, Kempf–Ness capacities read the modulus of the geometric charge. Nothing analogous exists over F_q.
- **Over ℚ the decidability version holds trivially.** Sarkisyan decides TI_SL and computes TI transporters. The polynomial version remains search-to-decision.

## Packages

| Package | Headline | Status |
|---|---|---|
| [CoprimeInvariantDegreesOfCubeTensors](../CoprimeInvariantDegreesOfCubeTensors/) | gcd D_n = 1 for every n ≥ 3 (Remark 8 of ChargePseudorandomnessForSpecialLinearTI, closed), over ℂ and every F̄_p; D_2 = 2ℤ. Scalar-symmetry identity π(Stab T) = μ_{e_T} on closed orbits. Generic GL³-stabiliser = scalars for n ≥ 6. For gcd(n,q−1) = 1, on all but O_n(1/q) of tensors: TI_SL ⟺ TI ∧ f(T′) = f(T). | proved, modulo classical GIT (cited) |
| [ContainmentConstrainedTensorIsomorphism](../ContainmentConstrainedTensorIsomorphism/) | "∃ isomorphism with A(U) ⊆ W" is NP-complete over every F_q (unit tensor, U a line, exact weight). So it is not TI-reducible unless PH = Σ₂. On strongly rigid pairs it is equivalent to search. Model S needs ≥ q^{n−1}/(9(q+1)γ) queries for one hyperplane containment. Polynomial search-to-decision on rigid tensors (q ≤ poly) ⟺ rigid containment ≤ TI. | proved |
| [CovariantMarkQueriesForTensorSearch](../CovariantMarkQueriesForTensorSearch/) | Model C = model S + queries against isomorphism-covariant constructions of T′ at explicit marks. Every query is a level set of a pointed invariant. Dense oracle-dependent bits are matchings of polynomial-size covariant lists, computable without the oracle. Descent is all-or-nothing. A generic-model bound is tight at the birthday bound. | proved (generic model for Thm 4) |
| [SliceDeterminantValueSetsOfThreeTensors](../SliceDeterminantValueSetsOfThreeTensors/) | Val_i(T) = {det of invertible mode-i slices}: a non-algebraic covariant (outside Theorem M5) with Val_1(gT) = d₂d₃·Val_1(T). It reads the charge exactly modulo D(T) ⊇ det Aut T, and only its Kummer part. It decides TI_SL on Val-faithful orbits, and is F_q^* (no information) except with probability ≤ 10.4γ²q^{1−n}. The associative-isotope reduction it recovers is prior art (TISLAtlas200, Algebra entries 81–92). | proved; computing Val_i in general costs up to q^n determinants |
| [SpecialLinearTensorIsomorphismOverInfiniteFields](../SpecialLinearTensorIsomorphismOverInfiniteFields/) | TI ≤ TI_SL by padding (every field). Charge sequence 1 → (K^*/K^{*n})² → Q_K → K^* → 1. Algebraically closed K: no Kummer part; χ(Aut T) ∈ {K^*, μ_m}. Kempf–Ness capacity cap(gT) = \|χ(g)\|^{2/n} cap(T) over ℂ (and p-adic analogue). Relative to exact minimal vectors, OQ 1.9 on polystable tensors becomes SU vs U over ℂ and an orientation question SO vs O over ℝ (charge group of order ≤ 8). Over ℚ: both problems decidable (Sarkisyan). | proved; Result 5 relative to an exact-scaling oracle, not polynomial |
| SpecialLinearTensorIsomorphismAfterQiaoZhangIndex | This index. | — |

## Where TI_SL ≤ TI holds (all packages, polynomial time)

| Class | Field | Source |
|---|---|---|
| Multiplication tensors of Galois and poly-closure étale algebras | number fields | NormChainReductionForSpecialLinearTI, CyclicAlgebraReductionForSpecialLinearTI |
| Two modes with commutative semisimple point-fixing algebras; torus-kernel classes | F_q | TwoCommutativeModeTensorDeterminants, TorusKernelTensorDeterminants |
| Associative isotopes with full algebra determinant image; semisimple ⟨k,k,k⟩ | F_q (as stated there) | TISLAtlas200 (Algebra entries 81–92); recovered as Val-faithful orbits |
| T with χ(Aut T) = K^* (no charge) | algebraically closed K | SpecialLinearTensorIsomorphismOverInfiniteFields, Result 3 |
| Every input, at the level of computability (no complexity bound) | ℚ | Sarkisyan, via the same package, Result 7 |

## Where it is reduced to one named open step

| Class | Remaining step | Source |
|---|---|---|
| Generic tensors, gcd(n, q−1) = 1, n ≥ 6 | decide f(T′) = f(T) for one fixed invariant f, given T′ ∈ GL·T (oracle-free evaluation breaks PRA) | CoprimeInvariantDegreesOfCubeTensors |
| Strongly rigid tensors, q ≤ poly | polynomial search-to-decision for TI ⟺ rigid containment ≤ TI | ContainmentConstrainedTensorIsomorphism |
| Almost every rigid orbit, any q | failure of charge pseudorandomness | ChargePseudorandomnessForSpecialLinearTI |
| Strongly rigid over ℚ | TI_ℚ search-to-decision; residual pieces: modulus (capacity), sign, two Kummer classes in ℚ^*/ℚ^{*n} | HeightBarrierForTensorSearchOverQ, SpecialLinearTensorIsomorphismOverInfiniteFields |
| Polystable over ℝ or ℂ (exact scaling oracle) | TI_SO ≤ TI_O over ℝ, or TI_SU ≤ TI_U over ℂ, on moment-map-zero tensors | SpecialLinearTensorIsomorphismOverInfiniteFields |

## Barriers in force

- Model S (structure queries of subexponential size): no polynomial reduction (Theorem G / Corollary G1).
- Search in model S: q^{n−1} queries (Corollary C). One containment: q^{n−1}/(9(q+1)γ) (ContainmentConstrainedTensorIsomorphism, Thm 3).
- Algebraic covariants of degree < q with gcd(n,q−1) > 1: blind to the Kummer part (Theorem M5).
- Model C: only covariant-list matching is gained (CovariantMarkQueriesForTensorSearch).
- An unconditional "no" on rigid tensors would prove P ≠ NP (ChargePseudorandomnessForSpecialLinearTI, Prop 5).

## Adversarial check of this campaign

Every claimed implication was checked against Theorem G, Corollary C, Theorem M5 and Proposition M3 of TensorStructureQueriesSeeOnlyDeterminants, and for circularity.
- No package claims a reduction that lives in model S.
- No package claims a reduction that uses a transporter or a TI_SL oracle inside its own procedure.
- The two conditional statements are stated as implications: "rigid containment ≤ TI ⇒ TI_SL ≤ TI on rigid", and "f-equality ≤ TI ⇒ TI_SL ≤ TI generically for γ = 1".
- Re-derived steps:
  - exact-weight hardness via the monomial projection of Aut⟨m⟩;
  - the PH collapse via Schöning lowness of NP ∩ coAM;
  - the scalar-symmetry lemma and the n = 3 determinant-tensor witness (consistent with the invariant degrees 6, 9, 12 of 3×3×3 tensors);
  - the mod-p transfer of integral invariants;
  - the slice transformation law Val_1(gT) = d₂d₃·Val_1(T).
- Kill found by the campaign itself: the associative-isotope calibration is prior art in TISLAtlas200. It is cited, not re-claimed.

## Open questions

1. Decide f(T′) = f(T) for a fixed SL³-invariant f with a TI oracle, under the orbit promise. This is the generic core for gcd(n, q−1) = 1.
2. Rigid containment ≤ TI, equivalently polynomial search-to-decision for TI on rigid tensors.
3. The Kummer part for gcd(n, q−1) > 1: no covariant or query reads it on the generic core.
4. Over ℝ: the orientation charge, TI_SO ≤ TI_O. Over ℂ: TI_SU ≤ TI_U (next to OQ 1.10 of CGQTZ).
5. Complexity of Val membership, and of exact capacities (archimedean and p-adic).

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9). Y. Qiao and C. Zhang (manuscript, used only as context). Classical inputs and further credits are listed in each package.
