# How uniform can a Diophantine definition of ℤ across number fields be?

**Status: written proof, not independently audited.**

## Summary

ℤ is Diophantine in every number field K. This follows from abc over every number field (Alpöge et al., Dec 2026, confirmed) and Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4. The definition depends on K. This package determines what uniformity can and cannot be had.

- Definitions can always be taken parameter-free.
- No single formula works along any family of number fields that is cofinal in a large algebraic field. This covers all number fields, all totally real fields, and all fields where a fixed prime splits completely.
- Bounded degree escapes this obstruction. For bounded degree, uniformity with parameters is equivalent to a uniform bound on the number of variables and the degree.
- For each K, recognising a definition of ℤ is Π⁰₂-complete, and a definition can be found from ∅″.
- ℤ is Diophantine in an infinite algebraic field L exactly when one formula is sound in every number subfield of L and complete in their union. So (★) alone does not give such an L.

## Main theorems

1. **(Proposition 1.1)** If ℤ is Diophantine in a number field K with parameters, then it is Diophantine without parameters, by a disjunction over the automorphic conjugates of a primitive element.
2. **(Theorem 2.1, Corollary 2.2)** Let L be large and algebraic: ℚ̄, ℚ^tr, ℚ^{tp}, any totally S-adic field, or any PAC, PRC or PpC field. If φ defines ℤ in some number field K_0 ⊆ L, then some K with K_0 ⊆ K ⊆ L has φ(K) ⊄ ℤ. In particular no existential formula defines ℤ in all number fields. This recovers Bhargava–Burungale's Remark 4.4 for totally real fields from Fehm's theorem on ample fields, without the decidability of ℚ^tr.
3. **(Propositions 2.3, 2.4)** Degree-bounded families are cofinal in no infinite algebraic field, so the compactness obstruction does not apply to them. For fixed degree d, a uniform definition with parameters exists iff definitions with a bounded number of variables and bounded degree exist for all K of degree d. Both are open for every d ≥ 2.
4. **(Theorem 3.1)** For every number field K: the set of sound formulas (φ(K) ⊆ ℤ) is Π⁰₁-complete. The set of defining formulas is Π⁰₂-complete, even among sound formulas. A choice K ↦ φ_K is computable from ∅″.
5. **(Lemma 4.1, Proposition 4.2)** For infinite algebraic L, parameters in a definition of ℤ can be removed. ℤ is Diophantine in L iff some formula is sound in every number field K ⊆ L and ⋃_K φ(K) = ℤ. The union of any tower carrying such a formula is not large.

## What changed versus earlier packages

- **AlgebraicFieldsHilbertTenthSpectrum**, Result 9 and open question 2 ("is ℤ Diophantine in some infinite algebraic field?"). These remain open. They are reduced to a statement about one formula sound along a tower of number fields, and excluded for every large union.
- **HilbertTenthResidueCores** §6: the "uniform vs pointwise" distinction for (★) is now settled in the negative for unbounded degree.
- Bhargava–Burungale's Remark 4.4 (no uniform definition over totally real fields) is extended to every family cofinal in a large algebraic field.

## Open questions

1. For fixed d ≥ 2: is there one existential formula (with or without parameters) defining ℤ in every number field of degree d? Equivalently, with parameters: are the number of variables and the degree of definitions bounded on degree-d fields?
2. Effective dependence on disc K. The exponent ε = 1/(4[K:ℚ]) in the height hypothesis is explicit, but the abc constant and the auxiliary data are not. No bound in terms of disc K is known.
3. Is there a computable, or ∅′-computable, choice K ↦ φ_K?
4. Is there a non-large infinite algebraic field (for example a multiquadratic field, ℚ^ab or ℚ^sol) carrying a formula sound along a cofinal tower?

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); A. Fehm (subfields of ample fields); F. Pop (large fields, totally S-adic fields); M. Fried, D. Haran and H. Völklein (totally real numbers); M. Fried and M. Jarden; M. Davis, H. Putnam, J. Robinson and Y. Matiyasevich (DPRM); C. Chevalley.

Full statements and proofs: [Proof.md](Proof.md).
