# Weak approximation is decidable on curves, and density hardness needs fibrewise-dense witnesses: proofs

Status: written proof, not independently audited. Section 5 is conditional on the named hypothesis (FD). Everything else is unconditional, given the confirmed inputs listed.

## 0. Conventions and inputs

K is a number field, and *nice* means smooth, projective and geometrically integral. For a nice X:
- **DENSE(X):** X(K) is Zariski dense in X.
- **WA(X):** X(K) is dense in ∏_v X(K_v), with the product topology over all places. If some X(K_v) is empty, this holds vacuously.
- **WA_T(X):** X(K) is dense in ∏_{v ∈ T} X(K_v), for a fixed finite set T.
- **WWA(X):** WA_T holds for every finite T disjoint from some finite T_0.
- **HIL(X):** X(K) is not thin (the Hilbert property).
- **MAN_{U,c}(X):** for a dense open U ⊆ X, a height H attached to a projective embedding or to a computable adelic metric on −K_X, a computable real c > 0 and an integer b ≥ 1, N_U(B) := #{x ∈ U(K) : H(x) ≤ B} satisfies N_U(B) ~ c B (log B)^{b−1}.
- **MAN(X):** "∃ U with MAN_{U,c}", where c is Peyre's constant whenever it is computable. In MAN^{>0} the constant is left existential.

Inputs.
- (BL) Bombieri–Lang non-density for varieties of general type (Alpöge et al., statement 25, confirmed).
- (UT) Uniform torsion bound for abelian varieties (Alpöge et al., statement 32, confirmed); any computable torsion bound would do.
- Faltings (curves of genus ≥ 2). Weak Mordell–Weil. Chebotarev. Hilbert irreducibility.
- Corvaja–Zannier, Math. Z. 286 (2017): a variety with a nontrivial geometrically connected finite étale cover does not have the Hilbert property. The proof is via Chevalley–Weil.
- (★) ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971); it is used only in §5.

## 1. Arithmetical placement

**Theorem 1.1.** Uniformly in nice X over K:
- DENSE, WA, WA_T and HIL are Π⁰₂;
- WWA is Σ⁰₃;
- MAN_{U,c} and MAN^{>0}_U are Π⁰₃;
- MAN and MAN^{>0} are Σ⁰₄.

*Proof.*
- DENSE and WA are in RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField. For WA_T and WA: a basic open set is a finite tuple of rational boxes at places of T. Whether X(K_v) meets a box is decidable, by Tarski for ℝ and ℂ and by Ax–Kochen–Ershov–Macintyre for finite extensions of ℚ_p. So WA_T is ∀ box [box misses X(K_v) for some v, or ∃ x ∈ X(K) in it], which is Π⁰₂. WWA is ∃ T_0 ∀ (T, boxes off T_0) ∃ x, which is Σ⁰₃.
- HIL. X(K) is thin iff there are a proper closed Z and finitely many dominant generically finite maps π_i: Y_i → X of degree ≥ 2, with Y_i irreducible and Z containing the non-finite and branch loci, such that every x ∈ X(K) ∖ Z lifts to some Y_i(K). Lifting a point off Z is a question about K-points of a finite K-scheme, so it is decidable. So thinness is ∃ data ∀ x [decidable], which is Σ⁰₂, and HIL is Π⁰₂.
- MAN. N_U(B) is computable: enumerate the finitely many points of ℙ^N(K) of height ≤ B and test membership in U. For computable c, "N_U(B)/(c B (log B)^{b−1}) → 1" is ∀ε ∃B_0 ∀B ≥ B_0 [decidable comparison up to ε/2], which is Π⁰₃. "The limit exists and is positive" is the Cauchy condition (Π⁰₃) together with ∃δ ∃B_0 ∀B ≥ B_0 [ratio > δ] (Σ⁰₂ ⊆ Π⁰₃), so it is Π⁰₃. An existential over U, or over the parameters b and c in a computable range, adds one ∃, giving Σ⁰₄. ∎

**Status of lower bounds.** No unconditional hardness is known for any of these properties. The relative versions attain exactly these levels: Π⁰₂ for density and weak approximation, and Σ⁰₃ for weak weak approximation (WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField). For "X(K) infinite" the best lower bound is Σ⁰₁ (ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField). Any improvement would improve the classical lower bound for "infinitely many integer solutions" over ℤ, because Inf_K ≤_m Inf_ℤ (InfinitelyManySolutionsOverNumberFieldsReduceToTheIntegers, Corollary 2.2).

## 2. Curves

**Theorem 2.1 (weak approximation on curves is decidable).** Let C be a nice curve over K. Then WA(C) holds iff g(C) = 0 or C is not everywhere locally soluble. Since the genus and local solubility are computable, WA is decidable on nice curves.

*Proof.*
- **g = 0.** If C is ELS, then C ≅ ℙ^1 by Hasse–Minkowski, and ℙ^1 satisfies WA because K is dense in ∏_{v ∈ T} K_v. If C is not ELS, WA holds vacuously.
- **g ≥ 2, ELS.** C(K) is finite (Faltings), while C(K_v) is infinite: it is a nonempty one-dimensional K_v-analytic manifold. So WA fails.
- **g = 1, ELS, C(K) = ∅.** WA fails.
- **g = 1 with a K-point.** Then C = E is an elliptic curve. This is the case g = 1 of Theorem 2.4. ∎

**Theorem 2.2 (the Hilbert property on curves).** A nice curve C has HIL iff g(C) = 0 and C(K) ≠ ∅. This is decidable.

*Proof.*
- ℙ^1 has HIL by Hilbert irreducibility.
- A pointless C has C(K) = ∅, which is thin.
- If g ≥ 2, then C(K) is finite, hence thin.
- If g = 1 with a point, C = E. By weak Mordell–Weil, E(K) = ⋃_{P ∈ R} (P + 2E(K)) for a finite set R of coset representatives. Each piece is the image of E(K) under x ↦ P + 2x, a morphism of degree 4. So E(K) is thin. ∎

**Theorem 2.3 (density and infinitude on curves).** On nice curves, DENSE = INF ("C(K) infinite"), and it is Σ⁰₁. Precisely, DENSE(C) holds iff:
- g = 0 and C(K) ≠ ∅, or
- g = 1, C(K) ≠ ∅, and E := Jac(C) has positive rank.

Let RankPos(K) := {E/K : rank E(K) > 0}. Then:
- RankPos(K) ≤_m DENSE_curves, via E ↦ E;
- DENSE_curves ≤_T RankPos(K) ⊕ PtG1(K), where PtG1(K) is the set of genus-one curves with a K-point;
- all three problems are decidable if Ш(E/K)[2^∞] (or any one ℓ-primary part) is finite for every elliptic curve E/K, by ℓ-descent. This hypothesis is not among the confirmed statements.

*Proof.* On a curve, an infinite set of points is Zariski dense. Faltings excludes g ≥ 2. For g = 1 with a point, E(K) is infinite iff some point has infinite order. A point P has infinite order iff nP ≠ O for all n up to the computable bound of (UT), which is checkable. So the condition is Σ⁰₁. The reductions are immediate, and the descent statement is standard. ∎

**Theorem 2.4 (abelian varieties).** Let A ≠ 0 be an abelian variety over K. Then:
(a) WA(A) fails;
(b) HIL(A) fails;
(c) if A is simple, DENSE(A) holds iff rank A(K) > 0, which is Σ⁰₁.

*Proof.* (a) Let r := rank A(K) and g := dim A, and fix a prime ℓ. The group A(K)/ℓA(K) has order ≤ ℓ^{r+2g}, because the torsion of A(K) has ℓ-rank ≤ 2g.

By Chebotarev in K(A[ℓ])/K there are infinitely many finite places v ∤ ℓ of good reduction whose Frobenius acts trivially on A[ℓ]. For these, A[ℓ] injects into A(k_v), so ℓ divides #A(k_v), and hence A(k_v)/ℓA(k_v) ≠ 0. Choose k := r + 2g + 1 such places v_1, …, v_k.

The map Φ: ∏_i A(K_{v_i}) → ∏_i A(k_{v_i})/ℓ is continuous, surjective (reduction is surjective by Hensel) and has discrete target. So its fibres are nonempty open sets. Its target has ≥ ℓ^k > ℓ^{r+2g} elements, while Φ(A(K)) has at most ℓ^{r+2g}. So some nonempty open set misses A(K), and WA fails.

(b) As in Theorem 2.2: A(K) = ⋃_{P ∈ R} (P + [2]A(K)), and [2] has degree 2^{2g} ≥ 4.

(c) The Zariski closure of an infinite subgroup of A(K) is an algebraic subgroup of positive dimension. Its identity component is a nonzero abelian subvariety, which equals A when A is simple. Non-torsion points are certified as in Theorem 2.3. ∎

## 3. General type

**Proposition 3.1.** Suppose X admits a dominant rational map to a positive-dimensional variety of general type, for instance because X is itself of general type. Then:
- X(K) is not Zariski dense;
- HIL(X) fails;
- WA(X) fails whenever X(A_K) ≠ ∅.

*Proof.* Let φ: X ⇢ Z be the dominant map. The image φ(X(K) ∩ dom φ) ⊆ Z(K) is not dense in Z by (BL). The complement of dom φ is a proper closed subset. Together these show that X(K) lies in a proper closed subset. A non-dense set is thin (type 1). If X(A_K) ≠ ∅, then X(K_v) is Zariski dense in X for every v, so a non-dense X(K) cannot be dense in X(K_v). ∎

Combining §§2–3: on curves, on abelian varieties, and on varieties dominating a variety of general type, the three properties are decidable or settled, with density on curves reducing to positive rank. Any hard family must therefore live among varieties of dimension ≥ 2 that dominate no positive-dimensional variety of general type.

## 4. Why the existing reductions stop at Σ⁰₁: witness coordinates

All known hard families (Poonen bundles over Diophantine encodings) have the following shape. There is a fibration X → U, where U ⊆ 𝔸^N is an encoding variety whose K-points include witness coordinates. The fibres over U(K) are Châtelet surfaces.

On these families, X(K) is Zariski dense iff U(K) is Zariski dense in U. That fails, because U(K) lies in the zero locus of the encoded polynomial (ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField, Proposition 3.1). The relative problem, density of the image of X(K) in a base, escapes this and is Π⁰₂-complete (companion package). The difference between the two is exactly whether the witness coordinates are dense in their fibres.

**Remark 4.1 (rationally connected families are excluded conjecturally).** Suppose a computable family f ↦ X_f satisfies "f has a zero ⇔ X_f(K) is dense", and every X_f is rationally connected with a computable Brauer group. Colliot-Thélène's conjecture says X(K) is dense in X(A_K)^{Br} for rationally connected X. Under it, DENSE(X_f) ⇔ X_f(A_K)^{Br} ≠ ∅, which is decidable, so H10(K) would be decidable, contradicting (★). Hence, under that conjecture, the YES-instances of any density-hard family over K include varieties that are not rationally connected. By §3 they do not dominate varieties of general type either. They are "special" in Campana's sense, for example of Kodaira dimension 0 or fibred in such varieties.

## 5. A conditional route: fibrewise-dense witnesses

**Hypothesis (FD_K).** There is a computable map e ↦ (V_e, π_e) with the following properties:
- V_e ⊆ 𝔸^{1+m_e} is a geometrically integral affine K-variety, and π_e is the first coordinate;
- π_e(V_e(K)) = W_e ⊆ ℕ ⊂ K;
- for each s ∈ W_e, the fibre V_{e,s} := π_e^{-1}(s) is geometrically integral of dimension dim V_e − 1, and V_e(K) ∩ V_{e,s} is Zariski dense in V_{e,s}.

This is the density analogue of the finite-fold hypothesis FF, which controls infinitude: FF bounds the number of witnesses, and FD makes them dense.

**Theorem 5.1.** Assume (FD_K).
(a) DENSE is Π⁰₂-complete on geometrically integral affine K-varieties.
(b) Suppose moreover that each V_e is smooth at its K-points and has Zariski-dense smooth K_v-points at every place (the hypotheses of the Poonen bundle in SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount). Then DENSE is Π⁰₂-complete on nice K-varieties.

*Proof.* (a) The upper bound is Theorem 1.1. For the lower bound, take Inf = {e : W_e infinite}, and map e ↦ V_e.
- If W_e is finite, then V_e(K) ⊆ ⋃_{s ∈ W_e} V_{e,s}, a proper closed subset. So V_e(K) is not dense.
- If W_e is infinite, let Z be the Zariski closure of V_e(K). It contains V_{e,s} for infinitely many s. Some irreducible component Z_1 of Z contains infinitely many of them. Then π_e|_{Z_1} is dominant, and its fibres over infinitely many points have dimension dim V_e − 1. So its generic fibre has that dimension, and dim Z_1 ≥ dim V_e. Hence Z_1 = V_e, and V_e(K) is dense.

(b) Build the nice variety X_e over V_e as in that package. Its K-points lie over V_e(K) (anisotropic boundary and pointless fibre W_∞). Over each q ∈ V_e(K) the fibre is a smooth Châtelet surface with a K-point, so its K-points are dense in the fibre (CTSSD).
- If V_e(K) is not dense, then neither is X_e(K), since it maps into V_e(K).
- If V_e(K) is dense, the Zariski closure of X_e(K) contains full fibres over a dense set of base points. By the dimension argument of (a), applied to X_e → V̄_e with fibres of dimension 2, it is all of X_e. ∎

**Status of (FD).**
- Unconditionally, the Zariski closure of the witness variety of any Diophantine definition of an infinite subset of ℤ has a component V with V(K) dense and infinite image (DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined). That gives density of V(K), but not fibrewise density, and not uniformity in e.
- By Remark 4.1, under Colliot-Thélène's conjecture, the fibres V_{e,s} in (FD) cannot all be rationally connected.
- (FD) is open over every number field.

## 6. Manin's asymptotic as a decision problem

**Proposition 6.1.** Let 𝓗 be the class of smooth hypersurfaces X ⊂ ℙ^{n−1}_K of degree d with n > 2^d (d − 1). This is the range of Birch's theorem over ℚ and Skinner's over K. On 𝓗, Manin's asymptotic with Peyre's constant, for the anticanonical height, holds iff X(A_K) ≠ ∅. So it is decidable on 𝓗.

*Proof.* In this range the circle method gives N(B) = 𝔖 J B + o(B). Peyre (Duke 1995) showed that the main term equals Peyre's constant. The singular series 𝔖 is a product of local densities. For nonsingular forms each local density is positive iff X(K_v) ≠ ∅ (Hensel), and the product converges. So the leading constant is positive iff X is everywhere locally soluble, and the asymptotic then holds with c > 0. If X(A_K) = ∅, then N ≡ 0 and the predicted constant is 0. ∎

**Remark 6.2.** Suppose Manin's conjecture holds in the thin-set form of Lehmann–Sengupta–Tanimoto for every Fano X with X(K) dense, and Colliot-Thélène's conjecture holds. Then MAN restricted to Fano varieties is equivalent to X(A_K)^{Br} ≠ ∅, hence decidable when Br is computable.

So any undecidability of "Manin's asymptotic holds" must come from non-Fano varieties, or from a failure of one of the two conjectures. In particular it cannot come from the non-Fano Poonen-bundle instances, whose points are never dense. The counting functions of soluble fibres, by contrast, carry Π⁰₃-complete asymptotic questions (companion package, Theorem 3.1).

## 7. Status table (every number field K)

| Problem | Status |
|---|---|
| WA, nice curves | decidable: holds iff g = 0 or not ELS (Thm 2.1) |
| Hilbert property, nice curves | decidable: iff g = 0 with a point (Thm 2.2) |
| density = infinitude, nice curves | Σ⁰₁; decidable iff RankPos and PtG1 are, e.g. if Ш is finite (Thm 2.3) |
| WA, Hilbert property, abelian varieties ≠ 0 | always false (Thm 2.4) |
| density, simple abelian varieties | ⇔ positive rank, Σ⁰₁ |
| density / WA / Hilbert, varieties dominating general type | false (Prop 3.1, BL confirmed) |
| DENSE, WA, WA_T, HIL (all nice X) | Π⁰₂; hardness OPEN |
| WWA | Σ⁰₃; hardness OPEN |
| MAN_{U,c} | Π⁰₃; MAN Σ⁰₄; decidable on Birch–Skinner hypersurfaces; hardness OPEN |
| DENSE under (FD_K) | Π⁰₂-complete (Thm 5.1) |

## References

G. Faltings (1983). P. Corvaja, U. Zannier, Math. Z. 286 (2017). B. J. Birch, Proc. Roy. Soc. A 265 (1962); C. Skinner, Amer. J. Math. 119 (1997); E. Peyre, Duke Math. J. 79 (1995); B. Lehmann, A. K. Sengupta, S. Tanimoto (geometric exceptional sets). J.-L. Colliot-Thélène (conjecture on rationally connected varieties). F. Campana (special varieties). Alpöge et al. (Dec 2026, confirmed), statements 25 and 32. Companion packages: EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField, WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField, ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField, RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField, InfinitelyManySolutionsOverNumberFieldsReduceToTheIntegers, DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined.
