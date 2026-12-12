# Zariski density and the Hilbert property on surfaces: proofs

Status: written proof, not independently audited. This is a reduction and barrier result.

## 0. Conventions and inputs

K is a number field. A *nice* surface is smooth, projective and geometrically integral over K. As in WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses:
- DENSE(X) means X(K) is Zariski dense;
- HIL(X) means X(K) is not thin.

Both are K-birational invariants of nice varieties (DensityHardnessViaFibrationsReducesToSolubleFibreSetsAndIsBlockedOverRationalBasesWithRationallyConnectedFibres, §1). An arbitrary input variety is first replaced by a nice model; resolution of surface singularities is effective.

**Classification data.** The Enriques–Kodaira classification is effective for surfaces given by equations. The plurigenera are computable, and κ is read off finitely many of them: κ = −∞ iff P₁₂ = 0 (Castelnuovo–Enriques); for κ = 1 the Iitaka fibration is given by |mK| for m ≥ 86 (Katsura–Ueno); for κ = 2 by |5K| (Bombieri). A K-minimal model is reached by contracting Galois orbits of pairwise disjoint (−1)-curves. Geometrically rational K-minimal surfaces are del Pezzo surfaces with ρ(X) = 1, or conic bundles over a conic with ρ(X) = 2 (Iskovskikh; Manin). The Albanese map and fibrations onto curves of genus ≥ 2 are computable (Castelnuovo–de Franchis). All reductions below are uniform in these data.

**Oracles.**
- PT_rat: given a nice rational surface X of the types in Theorem 2.4 and a finite set F ⊆ X(K), decide whether X(K) ⊄ F. This is Σ⁰₁. Under Colliot-Thélène's conjecture X(K) is dense in X(𝔸_K)^{Br} for rationally connected X, so the question is decidable: compute X(𝔸_K)^{Br}, and if it is nonempty then X(K) is infinite. For del Pezzo surfaces of degree ≥ 5 the Hasse principle holds, so PT_rat is decidable unconditionally.
- MWT: given an elliptic curve or abelian surface A over K, return generators of A(K); given a genus-one curve or an A-torsor, decide whether it has a K-point. If Ш is finite, then MWT is computable by simultaneous search for points and for descent obstructions (Manin's argument). Generators follow from the rank by saturation, using the confirmed lower height bound (statement 31) and torsion bound (statement 32).
- DENSE|_ℛ: DENSE restricted to the five residual classes.

**Confirmed inputs** (Alpöge et al., Dec 2026, confirmed).
- (BL) statement 25: varieties of general type do not have dense K-points.
- (EM) statements 14/15: effective Mordell for plane curves, so the K-points of a smooth plane curve of genus ≥ 2 are computable.
- (UT) statement 32: uniform torsion.

**Classical inputs.**
- Faltings.
- Corvaja–Zannier (Math. Z. 2017): a nice variety with a nontrivial geometrically connected finite étale cover does not have HIL.
- K-unirational varieties have HIL (Serre, *Topics in Galois Theory*, §3.5).
- Chevalley–Weil.

## 1. Classes where density fails

**Proposition 1.1.** If κ(X) = 2, or if X admits a dominant K-map to a curve of genus ≥ 2, then DENSE(X) and HIL(X) are false.

*Proof.* For κ = 2 this is (BL). For f: X → C with g(C) ≥ 2, C(K) is finite (Faltings), so X(K) lies in finitely many fibres. HIL implies DENSE. ∎

Any map from X to a curve of genus ≥ 2 factors through the Albanese image or one of finitely many fibrations, all computable. So this class is decidable.

**Proposition 1.2.** HIL(X) is false whenever X has a nontrivial geometrically connected finite étale cover. This covers:
- abelian surfaces and their torsors (multiplication by n);
- bielliptic surfaces (π₁ infinite);
- Enriques surfaces (π₁ = ℤ/2);
- surfaces with a dominant map to a genus-one curve C, by pulling back isogenies of Jac(C) to torsor covers of C. This includes every surface ruled over C and every properly elliptic surface with Iitaka base C.

*Proof.* Corvaja–Zannier, applied to the cover. In the last case the pulled-back cover is geometrically connected because the generic fibre of X → C is geometrically connected. ∎

## 2. κ = −∞

**2.1. Irrational ruled surfaces.** X → C is the Albanese map, with C a curve over K of genus g(C) ≥ 1 and generic fibre a conic. If g(C) ≥ 2, Proposition 1.1 applies. Let g(C) = 1. If X(K) is dense, then C(K) is infinite, so C ≅ E := Jac(C) and rank E(K) > 0.

- **(a) No degenerate fibres.** The conic bundle is a Severi–Brauer fibration with Brauer class α ∈ Br(K(C)) unramified on C. By BombieriLangUnionFormHoldsForEverySurfaceExceptK3AndEnriquesSurfacesWithoutGenusOnePencils, Theorem B(ii), the evaluation c ↦ α(c) ∈ Br(K) is an affine homomorphism on E(K) with finite image. So Sol := {c ∈ C(K) : X_c(K) ≠ ∅} is empty or a coset of a finite-index subgroup. A soluble smooth conic fibre is ℙ¹ with dense points. Hence

  DENSE(X) ⇔ C(K) ≠ ∅ ∧ rank E(K) > 0 ∧ Sol ≠ ∅.

  Given MWT (a point of C and generators of E(K)), Sol ≠ ∅ is decided by evaluating α at the generators. The local invariants of a quaternion algebra over K are computable.
- **(b) Some degenerate fibre.** This is the residual class (E°). HIL is false here by Proposition 1.2.

**2.2. Geometrically rational surfaces.** Let X be K-minimal. If X(K) = ∅, then DENSE and HIL are false.

**Proposition 2.2 (del Pezzo, degree d ≥ 3).** DENSE(X) ⇔ HIL(X) ⇔ X(K) ≠ ∅.

*Proof.* A del Pezzo surface of degree ≥ 3 with a K-point is K-unirational: for d = 3, Segre and Kollár (2002), valid for every cubic surface with a point; for d = 4, Manin (*Cubic Forms*, Thm. 29.4); for d ≥ 5 it is K-rational (Manin; Swinnerton-Dyer). Unirational varieties have HIL, and HIL implies DENSE. ∎

For d ≥ 5 the Hasse principle holds (a quintic del Pezzo surface always has a point), so the question is decidable. For d = 3, 4 it is PT_rat with F = ∅.

**Proposition 2.3 (del Pezzo, degree 2).** Let Δ ⊆ X be the union of the 56 exceptional curves and the ramification quartic R of the anticanonical double cover X → ℙ². Then:
1. Δ(K) is finite and computable;
2. DENSE(X) ⇔ HIL(X) ⇔ X(K) ⊄ Δ(K).

*Proof.* (1) Since X is K-minimal, no exceptional curve is defined over K, as it could be contracted. A K-point on an exceptional curve L then lies on L ∩ σL for some σ with σL ≠ L, a finite computable set. R is a smooth plane quartic of genus 3, so R(K) is finite and computable by (EM).

(2) If P ∈ X(K) ∖ Δ, then X is K-unirational (Manin, *Cubic Forms*, Thm. 29.4; Salgado–Testa–Várilly-Alvarado, J. London Math. Soc. 2014, for the general statement). So HIL and DENSE hold. If X(K) ⊆ Δ(K), then X(K) is finite. ∎

This is PT_rat with F = Δ(K).

**Proposition 2.4 (conic bundles).** Let X → B be a K-minimal conic bundle over a conic B, with r degenerate geometric fibres, so K_X² = 8 − r.
1. If B(K) = ∅, then X(K) = ∅.
2. If r ≤ 7, then DENSE ⇔ HIL ⇔ X(K) ≠ ∅.
3. If r ≥ 8, X belongs to the residual class (R2).

*Proof.* (1) is clear. (2) A conic bundle surface over ℙ¹ with K_X² ≥ 1 and a K-point is K-unirational: for K_X² ≥ 5 it is rational (Iskovskikh); for smaller K_X² by Manin and Iskovskikh, with the last case K_X² = 1 by Kollár–Mella (Amer. J. Math. 2017). Then argue as in Proposition 2.2. ∎

Châtelet surfaces (r = 4) are decidable unconditionally (Colliot-Thélène–Sansuc–Swinnerton-Dyer, 1987). The other cases are PT_rat.

**Residual (R1): del Pezzo surfaces of degree 1.** X(K) ≠ ∅ always: the base point of |−K_X| is a K-point. Density is known only under extra hypotheses (Várilly-Alvarado; Salgado–van Luijk), and HIL is open.

## 3. κ = 0

**3.1. Abelian surfaces and their torsors.** X is a torsor under an abelian surface A. Then DENSE(X) ⇔ X(K) ≠ ∅ ∧ A(K) Zariski dense in A.

Given generators of A(K), Zariski density is decidable. The Zariski closure of A(K) is a finite union of translates of an abelian subvariety B, and B = A iff A(K) maps to a finite group in no proper quotient A → A/B'. There are finitely many candidates B' up to the action of End(A), and each test is a finite linear-algebra computation with canonical heights.

So DENSE ≤_T MWT on this class. HIL is false (Proposition 1.2).

**3.2. Bielliptic surfaces.** X = (E₁ × E₂)/G, with G a finite group acting freely. By Chevalley–Weil there are finitely many twists ρ_τ: X_τ → X of the étale cover, computable from the bad places, such that X(K) = ⋃_τ ρ_τ(X_τ(K)). Each X_τ is a torsor under an abelian surface isogenous to E₁ × E₂. DENSE(X) ⇔ ∃τ DENSE(X_τ), which reduces to 3.1. HIL is false.

**3.3. Enriques surfaces.** The same argument with the canonical K3 double cover gives DENSE(Y) ⇔ ∃τ DENSE(X_τ), with finitely many K3 twists X_τ. So DENSE on Enriques surfaces ≤_m (disjunctive) DENSE on K3 surfaces. HIL is false (Proposition 1.2).

**3.4. K3 surfaces.** Residual (K3).

## 4. κ = 1

Let f: X → C be the Iitaka (elliptic) fibration, which is defined over K.
- g(C) ≥ 2: false (Proposition 1.1).
- g(C) = 1: HIL false (Proposition 1.2); DENSE residual (K1).
- g(C) = 0: residual (K1), for both DENSE and HIL.

## 5. Proof of Theorems 1 and 2 and Corollary 3

*Theorem 2* collects Propositions 1.1, 1.2, 2.2, 2.3 and 2.4 and §§2.1(a), 3.1–3.3.

*Theorem 1.* Given X:
1. Compute the classification data.
2. If κ = 2, or X maps onto a curve of genus ≥ 2, answer "no".
3. If κ = −∞:
   - irrational ruled: case 2.1(a) via MWT, or (E°) via DENSE|_ℛ;
   - geometrically rational: pass to a K-minimal model and use Propositions 2.2–2.4 with PT_rat, or (R1)/(R2) via DENSE|_ℛ.
4. If κ = 0: abelian or bielliptic via MWT (3.1, 3.2); Enriques via finitely many K3 queries; K3 via DENSE|_ℛ.
5. If κ = 1: genus ≥ 2 base, answer "no"; otherwise (K1) via DENSE|_ℛ.

Each step is computable from the stated oracles, uniformly in K. ∎

*Corollary 3.* Under Colliot-Thélène's conjecture, PT_rat is computable (§0). If Ш is finite for elliptic curves and abelian surfaces over K, MWT is computable. Then DENSE_surf ≤_T DENSE|_ℛ, and the converse holds trivially. Unconditionally, suppose a computable family (X_e) has {e : DENSE(X_e)} Σ⁰₁-hard (or Π⁰₂-hard). If only finitely many X_e fall in ℛ, the hard part of the family is decided by PT_rat ⊕ MWT. So one of those oracles is non-computable on infinitely many inputs from the family, and the corresponding conjecture fails on them. For HIL, Proposition 1.2 removes (E°), Enriques and genus-one-base (K1), leaving R1, R2, K3 and (K1) over ℙ¹. ∎

## 6. Remarks

- **Comparison with Mazur's conjecture.** Surface counterexamples to Mazur are confined to (R), (E°), K3 and (K1) (BombieriLangUnionFormHoldsForEverySurfaceExceptK3AndEnriquesSurfacesWithoutGenusOnePencils). R1 and R2 are the parts of (R) that survive here. The del Pezzo surfaces of degree 2–4 and conic bundles with ≤ 7 degenerate fibres leave the density list, because unirationality from one point turns density into point existence.
- **Infinitude.** The same map works for "X(K) infinite" on surfaces. For general type, X(K) is a finite set together with finitely many explicit curves (RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField). So infinitude on general-type surfaces is ≤_T the genus-one layer, and on the decided rational classes it coincides with PT_rat.
- **What is not claimed.** No residual class is shown to be hard or decidable. The result says where hardness of density on surfaces must come from.
