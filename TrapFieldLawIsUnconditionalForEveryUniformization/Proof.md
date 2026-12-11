# The trap-field law is unconditional for every uniformization: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

Conventions are those of the packages UpstairsSpecialSetsAreH10OfTheTrapField and TheTrapFieldLawFinalDichotomy. A *special structure* is (ℂ, +, ·, P) with constants for all algebraic numbers, where P is the set of special points of a uniformization π: D → Γ∖D, read in algebraic coordinates upstairs (on D) or downstairs (on Γ∖D). ∃⁺Th means the set of true positive-existential sentences; field inequations are allowed (x ≠ y ⇔ ∃z (x − y)z = 1). H10(k) is Hilbert's tenth problem over the number field k, with coefficients in k. ≤_m and ≤_1 are many-one and one-one reductions.

Inputs.

- **(★)** For every number field K, ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed, abc over every number field, with Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4 via Lemma 5.1 and Theorem B). Hence H10(K) is Σ⁰₁-complete.
- **(ZP)** Alpöge et al. (Dec 2026, confirmed), statements *ZilberPinkConjecture* and *ZilberPinkHeights* (items 29–30 of the 41): the Zilber–Pink conjecture for pure and for mixed Shimura varieties, together with explicit bounds. For every closed subvariety V cut out by forms of weight ≤ δ, the optimal subvarieties of V are cut out in weight ≤ Ack(26, δ + s + 1) in the mixed case (s a size parameter of the datum), with the pure analogue; and the heights of the defining equations of the special closures are bounded explicitly.
- **(ES)** Alpöge et al. (Dec 2026, confirmed), statement *EffectiveSubspace* (item 13): the Schmidt subspace theorem with an explicit height bound on the exceptional subspaces.
- **(TL)** The trap-field law as proved in the two packages above. We use:
  - Theorem 11(b) of UpstairsSpecialSetsAreH10OfTheTrapField: for G isogenous to Eⁿ with E having CM by an order in the imaginary quadratic field K, ∃⁺Th(ℂ, P_G) ≡_m H10(K), where P_G = ℚΛ ⊆ Lie G is the upstairs torsion set;
  - Theorem 8 of TheTrapFieldLawFinalDichotomy: ℚ is ∃⁺-definable in (ℂ, P_G) iff ℚ is Diophantine over K iff ℤ is Diophantine over K; and ∃⁺Th(ℂ, P_G) ≤_m H10(ℚ);
  - Theorem 2 (descent trap) of UpstairsSpecialSetsAreH10OfTheTrapField: for a conic C over a totally real field F with C(F) = ∅ and a CM field L₀ splitting C, L₀ is ∃⁺-definable (up to at most two explicit points) from the CM points of C in conic coordinates;
  - Theorem 9(b) of TheTrapFieldLawFinalDichotomy: downstairs on the universal abelian scheme 𝔄_g, ∃⁺Th is decidable iff the special closure of a ℚ̄-subvariety is computable;
  - Theorem A of EffectiveAndreOortIsExistentialDecidability: for a special structure with an André–Oort theorem, ∃⁺-decidability ⇔ computability of V ↦ cl(V ∩ Pᵏ) ⇔ (under the listing property) a computable complexity bound for the components of that closure.
- **(My)** Myhill: a set is 1-complete for Σ⁰₁ iff it is m-complete and a cylinder; a set A with an injective computable padding function p (p(x, y) ∈ A ⇔ x ∈ A) is a cylinder.

## 1. Two general lemmas

**Lemma 1.1 (padding).** For every special structure, ∃⁺Th(ℂ, P) is a cylinder. Hence if it is m-complete for Σ⁰₁ it is 1-complete, and computably isomorphic to the halting set.

*Proof.* Let p(φ, y) be the sentence φ ∧ ∃u (u = c_y), where y ∈ ℕ and c_y is the integer constant y written as 1 + ⋯ + 1, placed in a fresh conjunct. p is computable and injective (φ and y are recovered syntactically), and p(φ, y) is true iff φ is true. Apply (My). ∎

**Lemma 1.2 (every number field is a trap).** Let (ℂ, P) be a special structure with ∃⁺Th(ℂ, P) ∈ Σ⁰₁. If some number field L ⊆ ℂ, or some set L ∖ Z with Z finite, is ∃⁺-definable in (ℂ, P) with algebraic constants, then ∃⁺Th(ℂ, P) is 1-complete.

*Proof.* If L ∖ Z is ∃⁺-definable, so is L: x ∈ L ⇔ ∃a, b (a, b ∈ L ∖ Z ∧ x = a − b), since every element of L is a difference of two elements of the infinite set L ∖ Z (choose b ∈ L ∖ (Z ∪ (x − Z))). By (★) there is a polynomial Q with coefficients in L such that ℤ = {x ∈ L : ∃w ∈ L^m Q(x, w) = 0}. Relativising the variables to the ∃⁺-definable set L turns every system of polynomial equations over ℤ into an ∃⁺-sentence of (ℂ, P), computably; so H10(ℤ) ≤_m ∃⁺Th(ℂ, P), which is Σ⁰₁-hard by Matiyasevich. Together with membership in Σ⁰₁ and Lemma 1.1 this gives 1-completeness. ∎

The previous packages needed the trap field to be totally real (or ℚ), because ℤ was only known to be Diophantine in those fields. Lemma 1.2 removes this: the identity of the trap field no longer matters.

## 2. CM-power exponentials

**Theorem 2.1.** Let E be an elliptic curve over ℚ̄ with CM by an order in the imaginary quadratic field K, let G be isogenous to Eⁿ (n ≥ 1), and let P_G = ℚΛ ⊆ Lie G be the upstairs torsion set. Then:
(a) ∃⁺Th(ℂ, P_G) is 1-complete, so computably isomorphic to the halting set;
(b) ℚ and ℤ are ∃⁺-definable in (ℂ, P_G);
(c) ∃⁺Th(ℂ, P_G) ≡_1 H10(K) ≡_1 H10(ℚ).

*Proof.* (a) By (TL) Theorem 11(b), ∃⁺Th(ℂ, P_G) ≡_m H10(K). By (★), H10(K) is Σ⁰₁-complete. So ∃⁺Th(ℂ, P_G) is m-complete; it is in Σ⁰₁ by (TL) Theorem 8(c). Lemma 1.1 gives 1-completeness.
(b) By (★), ℤ is Diophantine over K, so by (TL) Theorem 8(b) ℚ is ∃⁺-definable. Then ℤ is ∃⁺-definable by Bhargava–Burungale (ℤ is Diophantine in ℚ) relativised to the definable copy of ℚ.
(c) All three are 1-complete (H10 over a computable domain is a cylinder by the padding of Lemma 1.1 applied to systems), and 1-complete sets are pairwise 1-equivalent. ∎

**Corollary 2.2 (uniform ratio trap).** For every semiabelian variety G over ℚ̄, ℚ is ∃⁺-definable from the upstairs torsion set ℚΛ. For G not isogenous to a CM power this is Theorem 11(a) of UpstairsSpecialSetsAreH10OfTheTrapField; for CM powers it is Theorem 2.1(b). Consequently the upstairs torsion theory of every semiabelian G is Σ⁰₁-hard, with no exception.

The Σ⁰₁ *upper bound* for non-CM semiabelian G is unchanged: it still rests on the Grothendieck period conjecture (Remark 12 of the round-two package). The CM powers are now the best-understood non-torus row: exact degree, unconditional.

## 3. The descent trap needs only one CM field

**Proposition 3.1.** Let B be a quaternion algebra over a totally real field F, split at some real place, and C the associated conic (in the conic coordinates of UpstairsSpecialSetsAreH10OfTheTrapField). If C(F) = ∅, then for any single CM field L₀ splitting C, the upstairs CM set already gives a 1-complete theory, with trap field L₀.

*Proof.* (TL) Theorem 2 ∃⁺-defines L₀ ∖ Z with |Z| ≤ 2. Apply Lemma 1.2. ∎

The original argument intersected two such fields L₀ ∩ L₁ = F to reach a totally real trap. That step is now unnecessary. This shortens the proof of Theorem 7 there (quaternionic upstairs, compact or not) and of every theorem that inherits from it, including Theorem 4 of QuaternionicSubdataExistOutsideUnitaryDivisionType (all data outside unitary-division type, E₆ and E₇ included).

## 4. Downstairs rows

**Theorem 4.1.** The downstairs ∃⁺-theories of the special points of:
(a) A_g, and every pure Shimura variety (orthogonal, unitary, quaternionic, Hilbert–Siegel, exceptional E₆ and E₇, and second-type unitary division data);
(b) the universal abelian scheme 𝔄_g, and every mixed Shimura variety in the scope of (ZP);
are decidable.

*Proof.* By (TL) Theorem A (and Theorem 9(b) for 𝔄_g), decidability is equivalent to computability of V ↦ cl(V ∩ Pᵏ) for subvarieties V defined over ℚ̄. André–Oort (pure: Pila–Shankar–Tsimerman; mixed for 𝔄_g: Gao) says cl(V ∩ Pᵏ) is the union of the maximal special subvarieties of V. Special subvarieties of V are optimal in V in the sense of (ZP) (a special subvariety is its own special closure, of defect zero), and the maximal ones are among the optimal subvarieties. (ZP) bounds the weight in which every optimal subvariety of V is cut out by a computable function of the weight δ of V and the size s of the datum (Ack(26, δ + s + 1) for mixed data), and *ZilberPinkHeights* bounds the heights of the defining equations. So the candidates are a finite, computable list of subvarieties of bounded degree and height. For each candidate W one decides whether W ⊆ V (ideal membership over ℚ̄) and whether W is special: special subvarieties are enumerable (Hecke translates of Shimura subvarieties given by their group-theoretic data), and with the explicit degree and height bounds the enumeration can be stopped. The union of the special candidates contained in V is the closure. ∎

**Corollary 4.2 (promotions).**
1. Downstairs rows of the trap-field table for A_g and all pure Shimura data, previously conditional on the announced inputs behind Hexagon 2612.01220 and 2612.01192: decidable.
2. Downstairs for 𝔄_g ("⇔ effective mixed André–Oort, OPEN"): decidable.
3. EffectiveAndreOortIsExistentialDecidability, Corollary C(c) for finitely generated subgroups Γ ⊂ ℚ̄^× of all ranks (fixed-base exponential equations), previously conditional on the announced effective subspace theorem: decidable, by (ES) and the proof given there.
4. EffectiveAndreOortIsExistentialDecidability, Corollaries C(d)–(f) (CM points of A_g, CM K3 moduli, Hecke orbits), and Corollary D (atypical Picard-jump loci of K3 families): unconditional in the same sense, via Theorem 4.1 in place of the announced Hexagon inputs.

## 5. The final table

| Uniformization | Upstairs | Downstairs | Change here |
|---|---|---|---|
| exp: ℂ → G_m | 1-complete (trap ℚ) | decidable (Laurent) | 1-complete by Lemma 1.1 |
| exp of semiabelian G not ~ CM power | Σ⁰₁-hard; in Σ⁰₁ under the period conjecture | decidable (Hrushovski, Rémond) | none |
| exp of Eⁿ, E CM by K | **1-complete**; ℚ, ℤ ∃⁺-definable | decidable | was "exactly H10(K), open" |
| 𝔥 → Y(1) | 1-complete | decidable (Scanlon; 2612.01194) | none |
| 𝔥_g → A_g | 1-complete | **decidable** | was conditional |
| Shimura data outside unitary-division type, incl. E₆, E₇ | 1-complete (one CM field suffices, Prop. 3.1) | **decidable** | was conditional |
| SU(D, τ), D division of odd prime degree | OPEN | **decidable** | downstairs was conditional |
| 𝔄_g (mixed) | 1-complete | **decidable** | was open |
| graph of j, exp | Σ⁰₁-hard, in Σ⁰₂ ∖ Π⁰₁ | — | none |

**Trap-field law, unconditional form.** For the uniformization of a torus, a semiabelian variety, the universal abelian scheme, or a Shimura datum with a quaternionic sub-datum, the upstairs ∃⁺-theory of special points is 1-complete and the downstairs ∃⁺-theory is decidable. The trap field is irrelevant to the degree. The only row with an open cell is the upstairs side of second-type unitary division data.

## 6. What remains for second-type unitary division data

By QuaternionicSubdataExistOutsideUnitaryDivisionType, Theorem 5, a datum with G^ad = Res_{F/ℚ} SU(D, τ), D a division algebra of odd prime degree, has no Shimura sub-datum of intermediate dimension, so no sub-datum trap exists. By Lemma 1.2 the question is now purely geometric:

**Proposition 6.1.** For such a datum, ∃⁺Th(ℂ, D^sp) is 1-complete as soon as one of the following is ∃⁺-definable in (ℂ, D^sp) with algebraic constants: a number field; a cofinite subset of a number field; the set of special points on a single algebraic curve in D (in algebraic coordinates) whose special points have coordinates generating a number field and whose coordinate image is cofinite in that field.

*Proof.* The first two are Lemma 1.2. For the third, project to a coordinate. ∎

Before (★), a trap with a CM or other non-totally-real field would not have sufficed; now it would. We did not find such a curve: every algebraic curve through infinitely many CM points of a ball quotient with no proper sub-datum would, by André–Oort, be special, and there are none of dimension one. So an upstairs trap must use relations among CM points that are not carried by curves downstairs, for example the Γ-translation relations that the round-one and round-two traps used for split data. This remains OPEN.

## 7. Open problems

1. Upstairs degree for second-type unitary division data (Proposition 6.1 is the reduction).
2. A Σ⁰₁ upper bound for non-CM semiabelian exponentials without the period conjecture.
3. Whether ∃⁺Th(ℂ, Γ_j) lies in Σ⁰₁.
4. The translation from the (ZP) statements (phrased in terms of a hermitian domain, forms and frames) to the algebraic charts used for each Shimura datum is used here in the form stated in Theorem 4.1. It is the weakest step and should be checked datum by datum.
