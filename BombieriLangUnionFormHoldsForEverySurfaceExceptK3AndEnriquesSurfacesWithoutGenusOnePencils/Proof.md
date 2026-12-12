# The Bombieri–Lang union form holds for every surface except K3 and Enriques surfaces without genus-one pencils: proofs

Status: written proof, not independently audited.

## 0. Conventions

K is a number field, and v an archimedean place. Surfaces are smooth, projective and geometrically integral over K. cl_v denotes closure in the v-adic analytic topology.

- **(BL-union)** (Hindry–Silverman §F.5.2, in the form used by Koenigsmann). For X with X(K) Zariski dense, the union of φ(A(K) ∩ dom φ), over all K-rational maps φ: A ⇢ X from abelian varieties A over K, is Zariski dense in X. It is a K-birational invariant of smooth projective varieties: compose with the birational map and discard a proper closed subset.
- **(Mazur at v)** cl_v(X(K)) has finitely many connected components.

Inputs are the companion packages DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined (cited as WV: Lemma 3.1, Theorem 3.2, Corollary 2.3) and AbelianImagesAndDiophantineIntegersOverEveryNumberField (cited as AI: BL-union is open in general, and its one-map and finite-union forms are false over every K). Bombieri–Lang for surfaces of general type is Alpöge et al., statement 25 (confirmed).

## 1. Points on curves of geometric genus at most one

**Lemma 1.1.** Let P ∈ X(K) lie on a K-irreducible curve Γ ⊂ X that is smooth at P and whose normalisation Γ̃ has genus ≤ 1. Then P ∈ φ(A(K) ∩ dom φ) for some abelian φ.

*Proof.* Γ is smooth at P, so Γ̃ has a K-point P̃ above P.
- If g(Γ̃) = 0, then Γ̃ ≅ ℙ^1_K, and WV Lemma 3.1 applies to ℙ^1 → Γ ⊂ X.
- If g(Γ̃) = 1, then (Γ̃, P̃) is an elliptic curve over K, and Γ̃ → X is an abelian map sending the origin to P. ∎

**Proposition 1.2 (fibrations).** Let f: X → B be a surjective morphism from a surface onto a curve, with geometrically integral generic fibre of arithmetic genus ≤ 1. If X(K) is dense, then BL-union holds for X.

*Proof.* All but finitely many fibres are smooth curves of genus ≤ 1. A K-point P on a smooth fibre X_b (b = f(P) ∈ B(K)) lies on the K-curve X_b, which is smooth at P. Lemma 1.1 applies. The K-points on the finitely many singular fibres form a proper closed subset, so the K-points covered by abelian images are still dense. ∎

## 2. Geometrically rational surfaces

**Theorem 2.1.** BL-union holds for every geometrically rational surface S with S(K) dense.

*Proof.* By birational invariance we may replace S by a K-minimal model. By Iskovskikh's classification (characteristic 0), S is then a conic bundle over a conic B, or a del Pezzo surface of degree d ∈ {1, …, 9}. In each case S(K) ≠ ∅.

- **Conic bundle.** B has a K-point, so B ≅ ℙ^1, and Proposition 1.2 applies.
- **d ≥ 3.** With a K-point, S is K-unirational: Manin, *Cubic forms*, Thm 29.4; Kollár (2002) for cubic surfaces over every field; d ≥ 5 is K-rational. Then WV Theorem 3.2 applies.
- **d = 2.** The anticanonical map π: S → ℙ^2 is a double cover branched along a smooth quartic R. Take P ∈ S(K) outside π^{-1}(R) and outside the 56 exceptional curves; such points are dense.
  - Only finitely many lines through π(P) are tangent to R, and only finitely many make π^{-1}(ℓ) reducible. These are the lines meeting R in a divisor of the form 2D.
  - So a general K-line ℓ ∋ π(P) has π^{-1}(ℓ) a smooth irreducible curve of genus 1 (a double cover of ℓ branched in 4 points), smooth at P because π is étale at P.
  - Lemma 1.1 applies.
- **d = 1.** |−K_S| is a pencil with one base point O ∈ S(K). Every P ∈ S(K) ∖ {O} lies on exactly one member C_P, which is defined over K and has arithmetic genus 1. Only finitely many members are singular. For P on a smooth member, Lemma 1.1 applies, and such P are dense. ∎

## 3. Kodaira dimension 0 and 1, and ruled surfaces

**Theorem 3.1.** Let S be a surface with S(K) dense. BL-union holds in each of the following cases:
(a) S is geometrically ruled over an elliptic curve E (type (E) of WV Cor. 2.3), with or without degenerate fibres;
(b) S is properly elliptic (κ = 1);
(c) S is an abelian surface or a bielliptic surface;
(d) S is a K3 or Enriques surface admitting a genus-one fibration defined over K.

*Proof.*
- (a) The ruling S → E is defined over K, since it is the Albanese map, and its generic fibre is a conic. Apply Proposition 1.2.
- (b) The Iitaka (pluricanonical) fibration S → B is canonical, hence defined over K, and its generic fibre has genus 1. Apply Proposition 1.2.
- (c) Abelian surfaces: the identity map. Bielliptic surfaces: with S(K) ≠ ∅ the Albanese map S → Alb_S is a morphism over K onto an elliptic curve, all of whose fibres are smooth genus-one curves. Apply Proposition 1.2.
- (d) Proposition 1.2. ∎

**Proposition 3.2 (Enriques reduces to K3).** Let S be an Enriques surface with S(K) ≠ ∅. The canonical K3 double cover descends to a μ_2-torsor Y → S over K. There are finitely many twists Y_1, …, Y_k (K3 surfaces over K) with S(K) = ∪_i π_i(Y_i(K)).

Consequently, if BL-union holds for every K3 surface over K with dense points, then it holds for every Enriques surface over K. The same holds with "Mazur at v" in place of BL-union.

*Proof.* π_1(S̄) = ℤ/2. The universal cover is canonical, hence Galois-stable, and a K-point gives the descent (Lemma 4.2 below, with Λ̂ trivial). Then use the descent formula S(K) = ∪_{σ ∈ H^1(K, ℤ/2)} π_σ(Y_σ(K)), together with Chevalley–Weil: only twists unramified outside a fixed finite set contribute, and there are finitely many of them.

If S(K) is dense, some Y_i(K) is dense, and abelian images in Y_i push forward to S. For Mazur: each π_i is proper, so cl_v(π_i(Y_i(K))) = π_i(cl_v Y_i(K)), and a finite union of sets with finitely many components has finitely many components. ∎

**Theorem 3.3 (BL-union for surfaces).** Let S be a surface over K with S(K) Zariski dense. Then BL-union holds for S, unless S is a K3 surface, or an Enriques surface, admitting no genus-one fibration over K. In the Enriques case, BL-union follows from BL-union for its finitely many K3 twists.

*Proof.* Run through the cases of WV Cor. 2.3:
- κ = 2 does not occur (Bombieri–Lang, Alpöge statement 25).
- κ = −∞: either geometrically rational (Theorem 2.1), or ruled over an elliptic curve (Theorem 3.1(a)), or ruled over a curve of genus ≥ 2, which has no dense points.
- κ = 0: Theorem 3.1(c), (d) and Proposition 3.2.
- κ = 1: Theorem 3.1(b). ∎

## 4. Mazur's conjecture for two more classes

**Theorem 4.1 (Severi–Brauer conic bundles over elliptic curves).** Let π: S → E be a smooth conic bundle (every fibre a smooth conic) over an elliptic curve E/K, with S(K) dense. Then S satisfies Mazur at every archimedean v.

*Proof.* S is a Severi–Brauer scheme over E with class ξ ∈ Br E[2]. For e ∈ E(K), S_e(K) ≠ ∅ ⇔ ξ(e) = 0 in Br K.

*Claim: e ↦ ξ(e) − ξ(O) is a homomorphism E(K) → Br K.*
- Br Ē = 0 (Tsen), and H^3(K, 𝔾_m) = 0. So Hochschild–Serre gives Br E / Br K ≅ H^1(K, Pic Ē) ≅ H^1(K, Pic^0 Ē), using Pic Ē = ℤ ⊕ Pic^0 Ē and H^1(K, ℤ) = 0. These identifications hold for E × E as well.
- On Pic^0 classes, m^* = p_1^* + p_2^* (theorem of the square).
- Hence m^*ξ − p_1^*ξ − p_2^*ξ lies in Br K, a constant c. Evaluating at (O, O) gives c = −ξ(O).
- Therefore ξ(P + Q) = ξ(P) + ξ(Q) − ξ(O).

The image of E(K) is a finitely generated subgroup of Br K[2], hence finite. So Λ := ker(e ↦ ξ(e) − ξ(O)) has finite index, and Σ := {e : S_e(K) ≠ ∅} is either empty or a coset e_0 + Λ. It is infinite, since S(K) is dense.

Next, cl_v(Σ) is a translate of a closed subgroup of the compact Lie group E(K_v), so it has finitely many components F_1, …, F_k. For e ∈ Σ, S_e ≅ ℙ^1_K, and S_e(K) is dense in S_e(K_v), because K is dense in K_v. The map S(K_v) → E(K_v) is a proper submersion. So cl_v(S(K)) = π^{-1}(cl_v Σ) ∩ S(K_v):
- ⊆ holds by continuity;
- ⊇ holds by local triviality, approximating first in the base and then in the fibre.

Each π^{-1}(F_i) maps onto the connected set F_i by a closed map with connected fibres (a circle or ℙ^1(ℂ)), so it is connected. ∎

**Lemma 4.2 (canonical covers descend).** Let X be smooth projective over K with a K-point, and let Λ̂ ⊆ π_1^{et}(X̄) be an open normal subgroup that is stable under every automorphism of π_1^{et}(X̄) induced by G_K. Then the corresponding cover of X̄ is the base change of a finite étale cover Y → X over K, which is geometrically Galois.

*Proof.* A K-point x gives a section s of π_1(X, x̄) → G_K. Then Λ̂ ⋊ s(G_K) is an open subgroup of π_1(X, x̄) meeting π_1(X̄, x̄) in Λ̂. ∎

**Theorem 4.3 (bielliptic surfaces).** Every bielliptic surface S over K satisfies Mazur at every archimedean v.

*Proof.* We may assume S(K) ≠ ∅. Over K̄, S̄ = (E_1 × E_2)/G with G acting freely, and π_1(S̄^{an}) is a Bieberbach group Γ with translation lattice L ≅ ℤ^4 and faithful point group.

*Claim: every abelian subgroup of finite index lies in L.* An element (g, t) with g ≠ 1 does not commute with a finite-index sublattice of L, because g acts faithfully. So the cover A := E_1 × E_2 → S̄ corresponds to the unique maximal abelian open subgroup L̂ of Γ̂ = π_1^{et}(S̄). This subgroup is preserved by the G_K-action, since G_K sends covers by abelian varieties to covers by abelian varieties of the same degree.

By Lemma 4.2, A → S̄ descends to a geometrically Galois cover Y → S over K, a torsor under a finite étale K-group 𝒢. By descent and Chevalley–Weil, S(K) = ∪_{i=1}^k π_i(Y_i(K)) for finitely many twists Y_i. Each Y_i with a K-point is an abelian surface A_i. Then cl_v(A_i(K)) is a closed subgroup of A_i(K_v), with finitely many components, and π_i(cl_v A_i(K)) = cl_v π_i(A_i(K)), since π_i is proper. ∎

**Corollary 4.4 (refined confinement).** A surface counterexample to Mazur at some archimedean place has one of the following types:
- (R) geometrically rational but not K-rational;
- (E°) geometrically ruled over an elliptic curve of positive rank, with at least one degenerate fibre in every conic-bundle model;
- (K3) a K3 surface; an Enriques counterexample would force one of its K3 twists to be a counterexample;
- (K1) properly elliptic.

Bielliptic surfaces and smooth conic bundles over E are removed from the list of WV Cor. 2.3.

## 5. Open questions

1. BL-union for K3 surfaces with dense points and no genus-one fibration over K. The essential case is when NS(S̄)^{G_K} contains no nonzero isotropic nef class. If ρ(S̄) ≥ 5, a genus-one fibration exists over K̄, but it need not be defined over K. These are the only remaining surfaces.
2. Mazur for types (R), (E°), (K3) and (K1). For (E°), the evaluation e ↦ ξ(e) is no longer a homomorphism, because ξ is ramified at the degenerate fibres.
3. BL-union in dimension 3: rationally connected threefolds that are not unirational, and Calabi–Yau threefolds.

## References

M. Hindry, J. Silverman, *Diophantine Geometry*, §F.5.2. J. Koenigsmann, arXiv 1011.3424. B. Mazur, Experiment. Math. 1 (1992). V. A. Iskovskikh, Izv. Akad. Nauk SSSR 43 (1979) (minimal rational surfaces). Yu. I. Manin, *Cubic forms*, Thm 29.4. J. Kollár, J. Inst. Math. Jussieu 1 (2002) (unirationality of cubic hypersurfaces). L. Bieberbach (crystallographic groups). C. Chevalley, A. Weil (1932). L. Alpöge et al. (Dec 2026, confirmed), statement 25. M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971 (context: (★) makes witness varieties for ℤ the natural candidates for both conjectures). Companion packages: DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined, AbelianImagesAndDiophantineIntegersOverEveryNumberField, MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField.
