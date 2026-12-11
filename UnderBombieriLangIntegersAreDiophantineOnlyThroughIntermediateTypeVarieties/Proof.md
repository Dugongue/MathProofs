# Proofs

This is a written proof that has not been independently audited.

## 0. Hypotheses and rules

**Hypotheses (open).**
- **BL** (Bombieri–Lang). If X/ℚ is a variety of general type, then X(ℚ) is not Zariski dense in X.
- **RCM.** Let X/ℚ be smooth, projective and rationally connected. Then the closure of X(ℚ) in X(ℝ) is a union of connected components of X(ℝ). This is Mazur's Conjecture 1 for rationally connected X. It follows from Colliot-Thélène's conjecture, which says that X(ℚ) is dense in X(𝔸_ℚ)^{Br}. To see this, project to the real place: for each class α ∈ Br X, the evaluation X(ℝ) → Br ℝ is locally constant. So the image of the Brauer–Manin set in X(ℝ) is a union of connected components.
- **KZ** (Kontsevich–Zagier). Every polynomial relation with algebraic coefficients among periods follows from additivity, change of variables and Stokes' formula.

**Rules (proved, with references).**
- **R1** (Bhargava–Burungale, arXiv 2611.16130). ℤ = π(V(ℚ)) for an affine ℚ-variety V ⊆ A^{1+m}, where π is the first coordinate.
- **R2** (Faltings). A curve of genus ≥ 2 over ℚ has finitely many rational points.
- **R3** (MRC quotient; Kollár–Miyaoka–Mori, Campana). Every smooth projective X over a field of characteristic 0 has an MRC fibration X ⇢ B, defined over the base field. Its general fibres are rationally connected. B is a point iff X is rationally connected.
- **R4** (Graber–Harris–Starr). The MRC base B is not uniruled.
- **R5** (semialgebraic finiteness). A semialgebraic subset of ℝᴺ has finitely many connected components. A compact real-analytic manifold minus a closed analytic subset has finitely many connected components (subanalytic finiteness).
- **R6** (WhereMazurConjectureSurvives, this repository). Property (D), "the closure of X(ℚ) is a union of components of X(ℝ)", is invariant under ℚ-birational maps between smooth projective varieties. It holds for ℚ-rational varieties and for homogeneous spaces of connected linear groups.

## 1. The minimal carrier

Let S ⊆ ℤ be infinite, with S = π(V(ℚ)) for an affine ℚ-variety V. By R1 this applies to S = ℤ, and by MRDP plus R1 to every infinite c.e. S.

**Definition.** A *carrier* is an irreducible closed Y ⊆ V such that Y(ℚ) is Zariski dense in Y and π(Y(ℚ)) is infinite.

**Lemma 1.1.** Carriers exist. Let W be a carrier of minimal dimension and U ⊆ W a dense open subset. Then:
- (a) W is geometrically irreducible;
- (b) π(U(ℚ)) is infinite.

*Proof.* Let T₁,…,T_r be the irreducible components of the Zariski closure of V(ℚ). Each T_i ∩ V(ℚ) is dense in T_i. Since S = ∪ π(T_i(ℚ)) is infinite, some T_i is a carrier.

(a) Suppose W is ℚ-irreducible but not geometrically irreducible. Then every ℚ-point lies in the intersection of the Galois-conjugate geometric components. That intersection is a proper closed subset, which contradicts density.

(b) The set (W∖U)(ℚ) lies in the proper closed subset W∖U. Every component of its Zariski closure that has dense points is a carrier of smaller dimension, unless π is finite on it. By minimality, π((W∖U)(ℚ)) is finite. ∎

## 2. Theorem 1

Let W be a minimal carrier. Let W̃ be a smooth projective model (resolution of a projective closure), and let U ⊆ W be a dense open subset on which W̃ ≅ W and π is regular. π is a ℚ-morphism U → A¹, so it is real-valued on U(ℝ).

**Key lemma 2.1.** Let Ω ⊆ U(ℝ) be a set with U(ℚ) ⊆ Ω, Ω ⊆ cl(U(ℚ)) (closure in U(ℝ)), and only finitely many connected components. Then π(U(ℚ)) is finite.

*Proof.* π is continuous, so π(Ω) ⊆ cl π(U(ℚ)) ⊆ cl(S) = S, because S ⊆ ℤ is closed and discrete. Each component of Ω maps to a connected subset of ℤ, which is a point. So π(U(ℚ)) ⊆ π(Ω) is finite. ∎

**Lemma 2.2.** Suppose the closure of W̃(ℚ) in W̃(ℝ) is a union Σ of connected components of W̃(ℝ). Then π(U(ℚ)) is finite.

*Proof.* Put Ω = Σ ∩ U(ℝ). This set is semialgebraic, so it has finitely many components by R5.

- U(ℚ) ⊆ Ω.
- Ω ⊆ cl(U(ℚ)). Let p ∈ Ω. Then p is a limit of points q_n ∈ W̃(ℚ). Since U(ℝ) is open in W̃(ℝ), we have q_n ∈ U(ℚ) eventually.

Now apply Lemma 2.1. ∎

**Theorem 1.**

(u) The following hold unconditionally:
- dim W ≥ 2;
- W is not an open subset of an abelian variety;
- no smooth projective model of W satisfies (D). In particular, W is not birational to a ℚ-rational variety or to a homogeneous space of a connected linear group.

(c) Under BL ∧ RCM:
- W̃ is neither of general type nor rationally connected;
- its MRC base B has dim B ≥ 1, is not uniruled, is not of general type, and B(ℚ) is Zariski dense.

*Proof.*

(u), curves. Suppose dim W = 1. By Lemma 1.1(b) and R2, W̃ has genus 0 or 1, and W̃(ℚ) ≠ ∅.
- In genus 0, W̃ ≅ ℙ¹ and the closure of ℙ¹(ℚ) is ℙ¹(ℝ).
- In genus 1, the closure of E(ℚ) is a closed subgroup of the compact one-dimensional Lie group E(ℝ). It is either finite or a union of components of E(ℝ). If it is finite, U(ℚ) is finite.

Both cases give (D), and Lemma 2.2 then contradicts Lemma 1.1(b).

(u), (D). If one smooth projective model satisfies (D), then all do by R6, and Lemma 2.2 applies.

(u), abelian. Let W be open in an abelian variety A. Then the closure H of A(ℚ) in A(ℝ) is a closed subgroup of a compact abelian Lie group, so it is a finite union of cosets of a compact connected subgroup T. T is a real torus and a real-analytic submanifold. Put Ω = H ∩ U(ℝ), which is H minus the analytic set H ∩ (A∖U)(ℝ). By R5, applied coset by coset, Ω has finitely many components. As in the proof of Lemma 2.2, U(ℚ) ⊆ Ω ⊆ cl U(ℚ). Lemma 2.1 now contradicts Lemma 1.1(b).

(c), general type. W(ℚ) is dense, so W̃(ℚ) is dense, and BL says W̃ is not of general type.

(c), rationally connected. If W̃ were rationally connected, RCM and Lemma 2.2 would give a contradiction.

(c), the MRC base. Let f: W̃ ⇢ B be the MRC fibration over ℚ (R3). Then dim B ≥ 1 because W̃ is not rationally connected, and B is not uniruled by R4. The set of points of W̃(ℚ) in the domain of f is dense, and f is dominant, so B(ℚ) is Zariski dense. By BL, B is not of general type. ∎

## 3. Corollaries

**Corollary 1.1 (surfaces).** Assume BL ∧ RCM and dim W = 2. Then exactly one of the following holds:
- B = W̃, and W̃ is a non-uniruled surface that is not of general type, so its Kodaira dimension is 0 or 1;
- B is a curve.

If B is a curve, then B is non-uniruled with dense rational points, so it has genus 1 by R2. Write B = E. The generic fibre of W̃ → E is a smooth conic over ℚ(E). If that conic had a ℚ(E)-point, W̃ would be ℚ-birational to E × ℙ¹. The product E × ℙ¹ satisfies (D): the closure of its rational points is cl E(ℚ) × ℙ¹(ℝ), and cl E(ℚ) is a union of components because E(ℚ) is infinite here. By R6, W̃ would then satisfy (D), which contradicts Theorem 1(u). So the conic has no ℚ(E)-point. ∎

This recovers the surface list of WhereMazurConjectureSurvives, and sharpens its conic-bundle case.

**Corollary 1.2.** In BL ∧ RCM there is a variety with dense rational points whose MRC base is positive-dimensional, non-uniruled and not of general type. Take W from R1 and Theorem 1.

Under the abundance conjecture, such a base has Kodaira dimension between 0 and dim B − 1, so it is of intermediate type.

## 4. Periods

Following Kontsevich–Zagier, a period is presented as ∫_Δ ω, where:
- Δ ⊆ ℝⁿ is a semialgebraic set defined over ℚ;
- ω is a rational differential form over ℚ;
- the integral converges absolutely.

Write PEQ for the set of pairs of presentations with equal values.

**Proposition 2.**
- (i) PEQ is Π⁰₁.
- (ii) Under KZ, PEQ is decidable.

*Proof.* (i) Periods are computable real numbers, uniformly in the presentation: Yoshinaga (arXiv 0805.0349) proves they are even elementary computable. Hence inequality is Σ⁰₁: compute both values to increasing precision until the intervals separate.

(ii) Under KZ, equality holds iff there is a finite derivation using the three rules, with algebraic coefficients presented by minimal polynomials and isolating boxes. Derivations can be enumerated, so equality is Σ⁰₁. A set that is both Σ⁰₁ and Π⁰₁ is decidable. ∎

This is folklore; Kontsevich–Zagier themselves raise the algorithmic question.

**Proposition 3.** KZ is equivalent to a Π⁰₂ sentence. Hence it is absolute between ZFC models that have the same natural numbers, and no forcing argument can make it independent.

*Proof.* KZ says: for all pairs (p,q) of presentations, either the two values differ, which is Σ⁰₁ by Proposition 2(i), or a derivation of p = q exists, which is Σ⁰₁. The sentence ∀(Σ⁰₁ ∨ Σ⁰₁) is Π⁰₂. ∎

## 5. Killed and no-output worlds

- **SC / ¬SC case split for Th(ℝ,exp).** The world-independent statement Th(ℝ,exp) ≤_T 0′ is already proved in this repository (RealExponentialDecidabilityIsZeroRecognition). KILLED as prior.
- **WSC ⇔ decidability of Th(ℝ,exp).** This is Macintyre–Wilkie (1996). KILLED.
- **KZ and GPC.** The equivalence of KZ with Grothendieck's period conjecture for all motives over ℚ̄ (Huber–Müller-Stach; Ayoub) is prior. So is the fact that GPC for 1-motives implies the algebraic independence of logarithms of algebraic numbers (Bertolin; André). KILLED.
- **Announced effective pure Zilber–Pink.** Special points in a proper subvariety are atypical intersections, so effective ZP implies effective pure André–Oort. That in turn decides the downstairs row of the trap-field law. Both steps are already stated in TheTrapFieldLawFinalDichotomy. KILLED. Mixed André–Oort remains open, and the announced inputs do not reach it.
- **abc × trap-field law.** NO OUTPUT. abc bounds heights on three-term S-unit-type equations. The downstairs rows need effective André–Oort, which is already unconditional for Y(1)ⁿ (Kühne; Bilu–Masser–Zannier; Binyamini). No implication from abc to effective mixed André–Oort is known.
- **Announced uniform Bombieri–Lang × R1.** NO CONTRADICTION. Uniform bounds constrain curves. Theorem 1(u) shows that every carrier of ℤ has dimension ≥ 2, and in the BL world it is not of general type. So uniform BL has nothing to act on.
