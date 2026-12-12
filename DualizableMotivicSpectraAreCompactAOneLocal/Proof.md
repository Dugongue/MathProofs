# Dualizable motivic spectra are exactly the compact A¹-local ones — definitions, statements, proofs

## 0. Setting

Notation is as in the companion package AOneLocalityOfDualizablesReducesToTheSphere ("Part I"). MS(k) is the Nisnevich category of motivic spectra of Annala–Hoyois–Iwasa over a field k. T = P¹/1, X₊ is a suspension spectrum, and E(q)(Y) = map(Y₊, E ⊗ T^{⊗q}). An object is A¹-local if every E(q) is A¹-invariant on Sm_k. ι : SH(k) = MS(k)^{A¹} ⊂ MS(k) has a symmetric monoidal left adjoint L. For a subring Λ ⊂ ℚ, MS(k)_Λ is the category of Λ-local objects, with unit 1_Λ (Part I, §4). SH(k)_Λ is its A¹-local part.

We work in one of two **admissible situations**:

- **(I)** k is a perfect field admitting resolution of singularities (e.g. any field of characteristic 0), and Λ ⊂ ℚ is arbitrary (e.g. Λ = ℤ).
- **(II)** k is any field of characteristic p > 0, and Λ ⊂ ℚ contains 1/p.

Inputs:
- **(G1)** 1_Λ ∈ MS(k)_Λ is A¹-local. In (I) this is Park, *Motivic spectra are logarithmic*, Cor. 1.2 with X = Spec k (tensor with Λ, Lemma 1.1 of Part I). In (II) it is Burghardt, arXiv 2610.11802, Thm. 3.1.1 (S = Spec k, P = {p}).
- **(G2)** SH(k)_Λ is generated under colimits by the objects L(X₊) ⊗ T^{⊗q} ⊗ Λ, X smooth projective, q ∈ ℤ. In (I) this is Riou's theorem (J. Riou, C. R. Acad. Sci. 2005, Thm. 1.4, as used in AHI, *Atiyah duality*, Remark 6.33). In (II) it is Levine–Yang–Zhao, Prop. B.1, supplemented by Elmanto–Khan Cor. 2.1.7 and Suslin Lemma 1.12 if k is imperfect, as used in AHI, *Atiyah duality*, Prop. 6.31.
- **(G3)** Atiyah duality: X₊ ⊗ T^{⊗q} is dualizable in MS(k) for X smooth projective (AHI, *Atiyah duality*, Cor. 5.15).

From Part I (Theorem A and Prop. 4.1) and (G1): **every dualizable object of MS(k)_Λ is A¹-local**. In particular ι(L(X₊ ⊗ T^{⊗q} ⊗ Λ)) = X₊ ⊗ T^{⊗q} ⊗ Λ for X smooth projective. Write G_Λ for the set of these objects.

## 1. Structure theorem

**Theorem C.** In an admissible situation:

1. ι : SH(k)_Λ → MS(k)_Λ is a strong symmetric monoidal, fully faithful functor that preserves all limits, all colimits and compact objects. Its right adjoint R preserves colimits.
2. MS(k)_Λ^{A¹} = Loc⟨G_Λ⟩ = Loc(MS(k)_Λ^{dual}).
3. MS(k)_Λ^{dual} = MS(k)_Λ^{ω} ∩ MS(k)_Λ^{A¹} = thick⟨G_Λ⟩. Restricting ι gives a symmetric monoidal equivalence SH(k)_Λ^{ω} ≃ MS(k)_Λ^{dual}.
4. Pic(MS(k)_Λ) ≅ Pic(SH(k)_Λ). End_{MS}(1_Λ) ≅ End_{SH}(1_Λ). For every dualizable A, the Euler characteristic χ(A) ∈ π₀End(1_Λ) equals the A¹-invariant Euler characteristic of LA, an element of GW(k) ⊗ Λ by Morel's theorem.
5. For U smooth over k, U₊ ⊗ Λ is dualizable if and only if it is A¹-local.
6. (Recollement.) Every E ∈ MS(k)_Λ sits in cofiber sequences
   ιR E → E → E″ and E′ → E → ιL E.
   Here E″ lies in ker R = {M : map(A, M) = 0 for all dualizable A}, and E′ lies in ker L. Thus MS(k)_Λ = ⟨ker R, SH(k)_Λ⟩ = ⟨SH(k)_Λ, ker L⟩ are semi-orthogonal decompositions, ker L ≃ MS(k)_Λ / SH(k)_Λ ≃ ker R, and these quotients are compactly generated.

*Proof.* (1) Full faithfulness and preservation of limits are formal, ι being a fully faithful right adjoint. Colimits: A¹-local objects are closed under colimits (Part I, Lemma 1.1, which holds Λ-linearly by Part I Prop. 4.1).

Compact objects: each object of G_Λ is compact in SH(k)_Λ, because L preserves compacts, its right adjoint ι preserving filtered colimits. By (G2) and Neeman's theorem, SH(k)_Λ^ω = thick⟨L(G_Λ)⟩. Now ι is exact, and ι(L g) = g is compact in MS(k)_Λ (a suspension spectrum of a smooth scheme, tensored with Λ). Hence ι(SH^ω_Λ) ⊂ MS^ω_Λ. Since ι preserves compact objects, between compactly generated categories, its right adjoint R preserves filtered colimits, and R is exact.

Monoidality: ι(1) = 1_Λ by (G1). Fix N ∈ SH(k)_Λ. The class of M ∈ SH(k)_Λ with ιM ⊗ ιN A¹-local is closed under colimits and shifts (ι and ⊗ preserve colimits; Lemma 1.1). It contains every L g with g ∈ G_Λ: there ιLg = g is dualizable, so g ⊗ ιN is A¹-local by Part I Lemma 1.3. By (G2) this class is all of SH(k)_Λ. The lax monoidal comparison ιM ⊗ ιN → ι(M ⊗ N) = ιL(ιM ⊗ ιN) is the localization unit of the A¹-local object ιM ⊗ ιN, hence an equivalence.

(2) Loc⟨G_Λ⟩ ⊂ MS^{A¹}_Λ by (1) (G_Λ ⊂ MS^{A¹}_Λ and closure under colimits). Conversely, if E is A¹-local, then E = ι(LE). Here LE ∈ Loc⟨L G_Λ⟩ by (G2), and ι preserves colimits and sends L g to g, so E ∈ Loc⟨G_Λ⟩. Finally G_Λ ⊂ MS^{dual}_Λ ⊂ MS^{A¹}_Λ, which gives the second equality.

(3) Dualizable ⇒ compact: map(A, −) ≃ map(1_Λ, A^∨ ⊗ −) and 1_Λ is compact. Dualizable ⇒ A¹-local was recorded in §0. So MS^{dual}_Λ ⊂ MS^ω_Λ ∩ MS^{A¹}_Λ.

Next let E be compact and A¹-local. Then E = ι(LE), and LE is compact, as L preserves compacts. So LE ∈ thick⟨L G_Λ⟩ and E = ι(LE) ∈ thick⟨G_Λ⟩, ι being exact. Finally thick⟨G_Λ⟩ ⊂ MS^{dual}_Λ, since G_Λ consists of dualizables (G3) and dualizables form a thick subcategory. Hence all three classes agree.

By (1), ι restricted to SH^ω_Λ is fully faithful and symmetric monoidal. Its image is ι(thick⟨LG_Λ⟩) = thick⟨G_Λ⟩ = MS^{dual}_Λ.

(4) Invertible objects are dualizable, and by (3) the strong monoidal equivalence SH^ω_Λ ≃ MS^{dual}_Λ identifies the invertible objects and their group structure. The endomorphisms of 1_Λ = ι(1_Λ) agree by full faithfulness. The Euler characteristic is defined by duality data, which ι preserves. For Λ ⊂ ℚ, π₀End_{SH(k)}(1) ⊗ Λ = GW(k) ⊗ Λ (Morel), and End(1_Λ) = End(1) ⊗ Λ since 1 is compact.

(5) U₊ ⊗ Λ is compact; apply (3).

(6) The cofiber sequences are the counit of ι ⊣ R and the unit of L ⊣ ι. RιR ≃ R gives R(E″) = 0, and LιL ≃ L gives L(E′) = 0. map(ιF, M) = map(F, RM), so ker R is the right orthogonal of SH(k)_Λ. By (2) this is the right orthogonal of the dualizables, i.e. of thick⟨G_Λ⟩, as a localizing subcategory. The identifications with the Verdier quotient are the standard ones for a fully faithful functor admitting both adjoints. The quotient MS_Λ/SH_Λ is compactly generated by the images of the compact generators, because ι preserves compacts (Neeman localization). ∎

**Remark 1.1.** Part (3) contains Riou's statement that SH(k)^ω is rigid in situation (I) (resp. SH(k)[1/p]^ω in (II)): its compact objects are dualizable. Here it appears as a statement about MS. The *compact* objects of MS(k)_Λ are, however, far from rigid; see Theorem D.

## 2. Compact objects that are not dualizable

**Theorem D.**

(a) In situation (I) with Λ = ℤ, let U be a smooth k-scheme with U₊ dualizable (equivalently A¹-local) in MS(k). Then the Hochschild homology HH(U/k) has finite total dimension: each HH_n(U/k) is finite-dimensional and HH_n(U/k) = 0 for |n| ≫ 0. If char k = 0, then every H^i(U, Ω^j_U) is finite-dimensional.

Consequently U₊ is **not** dualizable, and not A¹-local, in each of these cases:
- U is smooth affine of positive dimension;
- U = V × A¹ with V ≠ ∅ smooth;
- in characteristic 0, any smooth U with some H^i(U, Ω^j_U) infinite-dimensional.

(b) In situation (II) with k perfect and Λ = ℤ[1/p], and for every nonempty smooth projective X/k, the object (X × A¹)₊[1/p] is not A¹-local, hence not dualizable, in MS(k)[1/p].

(c) In both situations MS(k)_Λ^{dual} ⊊ MS(k)_Λ^ω, SH(k)_Λ ⊊ MS(k)_Λ, and ker R ≠ 0. Explicitly: for E = HH(−/k) in (a), resp. E = HW(k)_crys[1/p] in (b), the object E″ = cofib(ιRE → E) is nonzero, vanishes on all dualizable objects, and has E″(A¹) ≠ 0.

*Proof.* (a) Let E ∈ MS(k) be the motivic spectrum representing the localizing invariant HH(−/k) (Annala–Iwasa, *Motivic spectra and universality of K-theory*, Remark 5.2.4; AHI, *Atiyah duality*, Example 6.4). It is a module over KGL, hence P¹-periodic: E ⊗ T ≃ E. So map(Y₊ ⊗ T^{⊗q}, E) ≃ HH(Y/k) for all q, Y. Scalar multiplication by λ ∈ k is an endomorphism of the localizing invariant HH(−/k), hence of E. So all π_n map(M, E) are k-vector spaces, naturally in M.

Let 𝒞 be the class of M ∈ MS(k) such that every π_n map(M, E) is finite-dimensional and zero for |n| ≫ 0. It is thick, by the long exact sequences of k-vector spaces. It contains X₊ ⊗ T^{⊗q} for X smooth projective. Indeed, by the Hochschild–Kostant–Rosenberg theorem (valid for smooth algebras over any field), the Zariski sheaf HH(−/k) on a smooth d-dimensional X has homotopy sheaves Ω^j, 0 ≤ j ≤ d. Hence HH(X/k) has a finite filtration with graded pieces RΓ(X, Ω^j_X)[j], which are finite and bounded since X is proper.

If U₊ is dualizable, then U₊ ∈ thick⟨G_ℤ⟩ ⊂ 𝒞 by Theorem C(3), so HH(U/k) has finite total dimension.

- For U = Spec A affine of positive dimension, HH_0(A/k) = A is infinite-dimensional.
- For U = V × A¹, the Künneth formula HH(V × A¹/k) ≃ HH(V/k) ⊗_k HH(A¹/k) holds; HH(V/k) ≠ 0 (V ≠ ∅) and HH_0(A¹/k) = k[t].
- In characteristic 0, Weibel's Hodge decomposition HH_n(U/k) ≅ ⊕_j H^{j−n}(U, Ω^j_U) (C. Weibel, *The Hodge filtration and cyclic homology*, K-Theory 12 (1997)) turns finiteness of HH into finiteness of every H^i(U, Ω^j).

(b) Let E = HW(k)_crys ∈ MS(k), the crystalline cohomology spectrum (AHI, *Atiyah duality*, Thm. 1.5(iii) and Example 6.17). It satisfies E(0)(Y) = map(Y₊, E) ≃ RΓ_crys(Y/W(k)) for Y smooth (only twist 0 is used below). Put E_ℚ = E[1/p], a W(k)[1/p] = K-module. Since compact objects commute with the colimit along p, map(M, E_ℚ) = map(M, E)[1/p] for M compact.

*Step 1: H^1_crys(A¹/W)[1/p] ≠ 0.* Take the smooth formal lift Spf W⟨t⟩ of A¹, where W⟨t⟩ is the p-adic completion of W[t]. Then RΓ_crys(A¹_k/W) is the de Rham complex W⟨t⟩ → W⟨t⟩ dt, f ↦ f′ dt (Berthelot). The form ω = Σ_{m≥1} p^m t^{p^{2m}−1} dt lies in W⟨t⟩ dt, since its coefficients tend to 0. Suppose p^N ω = f′ dt with f = Σ b_n t^n ∈ W⟨t⟩. Comparing coefficients at n = p^{2m} gives p^{2m} b_n = p^{N+m}, i.e. b_n = p^{N−m}, which is not in W for m > N. This is a contradiction. So [ω] ∈ H^1_crys(A¹/W) is non-torsion and H^1_crys(A¹/W)[1/p] ≠ 0, whereas RΓ_crys(k/W)[1/p] = K.

*Step 2.* Suppose (X × A¹)₊[1/p] were A¹-local. The projection (X × A¹)₊ → X₊ is an L-equivalence by definition of A¹-localization. Its target X₊[1/p] is A¹-local, being dualizable (§0). So the projection would be an equivalence of A¹-local objects, and applying E_ℚ would show that pr^* : RΓ_crys(X/W)[1/p] → RΓ_crys(X × A¹/W)[1/p] is an equivalence.

By the Künneth formula for crystalline cohomology of smooth k-schemes (Bhatt–Lurie, *Absolute prismatic cohomology*, Remark 4.1.8, as used in AHI, *Atiyah duality*, proof of Prop. 6.27), pr^* is identified with id ⊗ (K → RΓ_crys(A¹/W)[1/p]). Its cofiber is therefore RΓ_crys(X/W)[1/p] ⊗_K C, where C = cofib(K → RΓ_crys(A¹/W)[1/p]) has H^1(C) ≠ 0 by Step 1. Both factors are nonzero complexes of K-vector spaces (H^0_crys(X)[1/p] ≠ 0 since X ≠ ∅), so their tensor product over the field K is nonzero. This is a contradiction.


(c) The objects of (a), (b) are compact but not dualizable. ker R ≠ 0: since R E is A¹-local, ιRE(A¹) = ιRE(k). For E = HH (resp. E_ℚ), E″(A¹) = 0 would force E(A¹) ≃ E(k) through the counit, using that E″(k) = 0 as Spec k is dualizable. This is false: HH_0(A¹) = k[t] ≠ k, resp. H^1_crys(A¹)[1/p] ≠ 0 = H^1_crys(k)[1/p]. So E″ ≠ 0, and E″ ∈ ker R by Theorem C(6). ∎

## 3. Remarks

- **Where the line runs.** In both admissible situations:
  - for smooth proper U (projective in (II)), U₊ is dualizable and A¹-local;
  - for affine U of positive dimension (in (I)) and for X × A¹ (in both), it is neither.

  We do not know whether U₊ A¹-local forces U to be proper in general. Theorem D(a) shows it forces the total Hodge cohomology to be finite. For a non-proper U with finite-dimensional coherent cohomology, Theorem D gives no information. Whether such U can have A¹-local U₊ is left open.
- **Overlap.** The equality MS(k)^ω ∩ SH(k) = thick⟨X₊ ⊗ Tⁿ⟩, the semi-orthogonal decomposition of MS(k)^ω, and the non-A¹-locality of (X × Aⁿ)₊ for X affine in situation (I) also appear in the companion package KTheoryOfMotivicSpectraSplitsOffSH. Symmetric monoidality of ι in situation (I) appears in LogCohomologyIsA1Colocalization. New here:
  - the identification of this class with the **dualizable** objects;
  - the Picard and Euler characteristic statements;
  - the extension of all of Theorem C to every field of characteristic p with ℤ[1/p] coefficients (via Burghardt);
  - Theorem D for all positive-dimensional affine U and the crystalline obstruction in characteristic p.
