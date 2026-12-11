# No uniform Diophantine definition of ℤ, and no uniform reduction, across CM fields or totally real fields

**Status: written proof, not independently audited. Type: NO-GO (PROVED from cited theorems on ℚ^tr).**

## Summary

arXiv 2612.08971 proves that ℤ is Diophantine in every totally real field. Its Remark 4.4 notes that no *single* existential formula can work for *all* totally real fields, because the elementary theory of ℚ^tr is decidable (Fried–Haran–Völklein). We sharpen this into a cofinal statement, extend it to CM fields, and extend it to many-one reductions.

The CM case rests on Lemmas 1.1–1.2. The compositum of all CM fields is ℚ^cm = ℚ^tr(i). It is PAC, as the classical implication "PRC ⇒ adjoining √−1 gives PAC" shows. Its existential theory is decidable (Proposition 1.3).

## Main theorems

Let 𝔉 be either the CM fields (with union ℚ^cm) or the totally real fields (with union ℚ^tr).

- **Theorem 2.1.** For every existential formula φ with integer coefficients there is E_φ ∈ 𝔉 such that φ fails to define ℤ in *every* member of 𝔉 containing E_φ.
- **Corollary 2.2.** No finite set of existential formulas covers 𝔉.
- **Corollary 2.3.** Let σ(K) be the least size of a Diophantine definition of ℤ in a totally real K (variables + degrees + log of the largest coefficient). For each B there is a totally real E_B with σ(K) > B for all totally real K ⊇ E_B. Hence σ(K_n) → ∞ along every tower of totally real fields exhausting ℚ^tr.
- **Theorem 2.4.** A fixed computable many-one reduction from H10(ℤ) to H10(K) works for no cofinal set of K ∈ 𝔉. In particular it works for only finitely many fields of any exhausting tower. This contrasts with arXiv 2612.08971, Cor. 1.1(2), where one reduction serves all subrings of a fixed field.
- **Proposition 1.3.** Th∃(ℚ^cm) is decidable. The proof is an explicit recursion on dimension, using PAC.

## Comparison with the literature

| Case | Known | Ours | Status |
|---|---|---|---|
| All totally real fields, one formula | impossible (arXiv 2612.08971, Rem. 4.4, via FHV) | impossible on every cofinal subfamily; finite families impossible; definition sizes → ∞ along exhausting towers | PROVED |
| All CM fields, one formula | not stated | impossible on every cofinal subfamily (via ℚ^cm PAC, decidable) | PROVED |
| One many-one reduction H10(ℤ) → H10(K) for all K in the family | for fixed K, one reduction for all subrings (arXiv 2612.08971) | impossible on any cofinal set of CM or totally real fields | PROVED |
| ℚ^cm PAC | known (Prestel's implication, with ℚ^tr PRC) | self-contained Weil-restriction proof | known |
| Imaginary quadratic fields | — | not a directed family; nothing follows | OPEN |
| Unknown counts across totally real fields | — | not bounded below by this argument (only sizes) | OPEN |

## Open questions

1. Must the *number of unknowns* of a definition of ℤ be unbounded across totally real fields, rather than only the size?
2. Is there a uniform definition of ℤ across all imaginary quadratic fields? That family is not directed.
3. Is there a quantitative version, for example σ(K) ≫ log log disc(K) along some tower?

## Credits

Bhargava–Burungale (arXiv 2612.08971: Theorem A, Corollaries 1.1 and 1.4, Remark 4.4); Fried–Haran–Völklein (Real Hilbertianity and the field of totally real numbers, 1994); Moret-Bailly (1989), Green–Pop–Roquette (1995), Pop (1996) for ℚ^tr pseudo real closed; Prestel (Pseudo real closed fields, 1981); Fried–Jarden (Field Arithmetic); Davis–Putnam–Robinson–Matiyasevich. Companion package: NumberFieldHilbertTenthReducesToPolynomialMordellForHumbertTwists.
