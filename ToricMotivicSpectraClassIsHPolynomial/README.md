# Toric motivic spectra: the class is the h-polynomial in 𝕃

**Status:** written proof, not independently audited.

## Summary

Park's proof that MS ≃ logSH (arXiv 2612.15717) is toric. It uses smooth complete fans, star subdivisions and Włodarczyk's toric weak factorization. We use the same toric machinery, together with only Zariski and blow-up excision in the non-A¹-invariant category MS of Annala, Hoyois and Iwasa. This computes the class of every smooth complete toric variety in K₀ of compact motivic spectra, over an arbitrary qcqs base.

## Main theorems

**Theorem T.** Let S be a qcqs scheme and Σ a smooth complete fan of dimension d. Then in K₀(MS(S)^ω) ≅ K₀(logSH(S)^ω),

  [(X_Σ)₊] = Σ_{σ∈Σ} (𝕃 − 1)^{d − dim σ} = Σ_i h_i(Σ) 𝕃^i,

where 𝕃 = [P¹/∞].

**Proposition 4.1.** Over a field of characteristic 0, 𝕃 is transcendental in K₀(MS(k)^ω): the map ℤ[t] → K₀(MS(k)^ω), t ↦ 𝕃, is injective. The proof uses Bondarko's weight complex and Jannsen's semisimplicity of numerical motives.

**Corollary 4.2.** Two smooth complete toric varieties have equal classes in K₀(MS(k)^ω), or equivalently in K₀(logSH(k)^ω), if and only if their fans have the same h-vector. In particular, equality of these classes is decidable.

## What is new compared with Park, AHI and BPØ

- The formula holds without A¹-invariance, over every qcqs base (ℤ, mixed and positive characteristic), and for non-projective complete fans.
- It uses only blow-up excision, Zariski excision and toric weak factorization, the same toric inputs as in Park's Lemma 4.1.
- Park's Corollary 1.2 is restricted to fields with resolution, and it is not needed here.
- The point-count/F₁ reading of the class is explicit: [X_Σ₊] is the counting polynomial evaluated at 𝕃.

This is a modest structural result. Its use is as a toric bookkeeping tool on both sides of the MS ≃ logSH equivalence.

## Open questions

1. Is the subring ℤ[𝕃] ⊂ K₀(MS(S)^ω) polynomial over ℤ itself, or over F_p? This needs a realization that is defined without characteristic-0 inputs.
2. Do singular or simplicial complete toric varieties have well-defined classes? They are not smooth, so they have no suspension spectra in MS.
3. Find a non-toric smooth proper variety whose class in K₀(MS(k)^ω) differs from its class under the A¹-localization in K₀(SH(k)^ω). This is impossible in characteristic 0 for smooth proper varieties, by Park's Corollary 1.2. Over a field of positive characteristic it is open.

## Credits

- D. Park, *Motivic spectra are logarithmic*, arXiv 2612.15717. Its Theorem 1.1 was first proved by an AI system with the author's hints, documented in Hexagon 2612.00199v2.
- T. Annala, M. Hoyois, R. Iwasa, arXiv 2303.02051.
- F. Binda, D. Park, P. A. Østvær, arXiv 2303.02729.
- X. Chen, arXiv 2611.39983.
- J. Włodarczyk, toric weak factorization.
- M. Bondarko, weight complex.
- U. Jannsen, semisimplicity of numerical motives.

See [Proof.md](Proof.md) for definitions, statements and full proofs.
