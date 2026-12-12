# Dualizable motivic spectra are exactly the compact A¹-local ones

**Status: written proof, not independently audited.**

## Summary

Park's theorem MS(S) ≃ logSH(S) (arXiv 2612.15717) and its Cor. 1.2 show that over a perfect field with resolution of singularities the motivic sphere of MS(k) is A¹-local. Burghardt (arXiv 2610.11802) shows the same over every field of characteristic p after inverting p. We use these facts to describe precisely where A¹-invariant motivic homotopy theory sits inside non-A¹-invariant motivic spectra. In both situations:

- the dualizable objects of MS(k) are **exactly** the compact A¹-local objects;
- they form a copy of SH(k)^ω.

So non-A¹-invariant motivic homotopy theory over a field has **no new dualizable objects** and no new invertible objects. All of its new phenomena live in non-dualizable compact objects, such as the suspension spectra of affine varieties.

## Main theorems

Admissible situations:
- **(I)** k is perfect with resolution of singularities (any field of characteristic 0) and Λ = ℤ, or any Λ ⊂ ℚ;
- **(II)** k is any field of characteristic p > 0 and 1/p ∈ Λ ⊂ ℚ.

**Theorem C.**
1. ι : SH(k)_Λ ⊂ MS(k)_Λ is strong symmetric monoidal and preserves limits, colimits and compact objects, and its right adjoint preserves colimits.
2. The A¹-local objects are Loc⟨X₊ ⊗ T^q : X smooth projective⟩, which equals Loc(dualizables).
3. **MS(k)_Λ^{dual} = MS(k)_Λ^ω ∩ SH(k)_Λ = thick⟨X₊ ⊗ T^q⟩ ≃ SH(k)_Λ^ω** as symmetric monoidal categories.
4. Pic(MS(k)_Λ) ≅ Pic(SH(k)_Λ). Euler characteristics of dualizable motivic spectra lie in GW(k) ⊗ Λ and agree with the A¹-invariant ones.
5. A smooth U has U₊ dualizable iff U₊ is A¹-local.
6. MS(k)_Λ is a recollement of SH(k)_Λ and a compactly generated quotient. Every motivic spectrum E is an extension of the A¹-invariant theory ιRE, which agrees with E on all dualizables, by a theory vanishing on all dualizables.

**Theorem D.**
- **(a)** In (I), if U₊ is dualizable then HH(U/k) has finite total dimension. In characteristic 0, every H^i(U, Ω^j) is finite-dimensional. Hence U₊ is not dualizable for every smooth affine U of positive dimension and every V × A¹ with V ≠ ∅.
- **(b)** In (II) with k perfect, (X × A¹)₊[1/p] is not A¹-local for any nonempty smooth projective X. This is detected by the non-torsion class Σ p^m t^{p^{2m}−1}dt in crystalline H^1 of A¹.
- **(c)** In both situations compact ≠ dualizable, and the part of MS(k)_Λ that vanishes on dualizables is nonzero.

## What is new compared with Park / AHI / BPØ / Burghardt

- AHI (*Atiyah duality*, Prop. 6.31) prove that SH(k)[1/e] ⊂ Mod_{1^{A¹}}(MS(k))[1/e] is symmetric monoidal and preserves compacts.
- The companion packages KTheoryOfMotivicSpectraSplitsOffSH and LogCohomologyIsA1Colocalization contain, in situation (I):
  - MS(k)^ω ∩ SH(k) = thick⟨X₊ ⊗ Tⁿ⟩;
  - the semi-orthogonal decomposition of compacts;
  - symmetric monoidality of ι.
- New here:
  - the identification with the **dualizable** objects of MS(k), via the reduction "dualizable ⇒ A¹-local" of AOneLocalityOfDualizablesReducesToTheSphere;
  - the Picard group and Euler characteristic statements;
  - all of Theorem C in characteristic p with ℤ[1/p] coefficients, via Burghardt, with no resolution of singularities;
  - non-dualizability of every positive-dimensional affine U₊;
  - the crystalline obstruction in characteristic p.

## Open questions

- Does U₊ A¹-local (equivalently dualizable) force U to be proper? Theorem D only excludes U with infinite total Hodge or Hochschild homology.
- Integral version of situation (II): is 1_k/p A¹-local in MS(k)? This is equivalent to Theorem C with Λ = ℤ in characteristic p.
- Over regular bases S, is MS(S)^{dual} = MS(S)^ω ∩ SH(S) after inverting non-invertible primes? This needs generation of SH(S)[P⁻¹] by smooth projectives, which is not known over general bases.

## Credits

- D. Park: MS ≃ logSH and Cor. 1.2.
- T. Annala, M. Hoyois, R. Iwasa: motivic spectra, Atiyah duality, A¹-colocalization, the crystalline spectrum.
- V. Burghardt: A¹-invariance of 1_k[1/p].
- J. Riou; M. Levine, Y. Yang, G. Zhao; E. Elmanto, A. Khan: generation of SH by smooth projectives.
- C. Weibel: Hodge decomposition of HH.
- F. Binda, D. Park, P. A. Østvær: logSH.
- X. Chen: full faithfulness of ω^*.
- Hexagon 2612.00199v2: record of the AI-found proof of Park's theorem.

Files: [Proof.md](Proof.md).
