# Hilbert's tenth problem over a number field reduces to a polynomial Mordell bound for the twists of one Humbert curve

**Status: written proof, not independently audited. Type: REDUCTION. No new number field is proved undecidable.**

## Summary

The Wikipedia list of unsolved problems asks: for which number fields does Hilbert's tenth problem hold, that is, for which K is ℤ Diophantine in K? Over K = ℚ this was settled in arXiv 2611.16130, and over totally real K in arXiv 2612.08971. That paper shows (its Theorem B) that a Diophantine definition of ℤ exists over *any* number field K once one height inequality holds. The inequality is h(T) ≤ C·D_Θ(T)^κ, where D_Θ(T) is the product of the norms of the primes at which T meets one of finitely many marks to odd order.

This package does three things.

1. **It reformulates that height inequality.** It is exactly a *polynomial Mordell bound for quadratic twists of one genus-5 Humbert curve* (Theorem 1, Proposition 1.3).
2. **It gives a Shafarevich-type form of the same hypothesis.** A polynomial effective Shafarevich bound for fake elliptic curves (abelian surfaces with quaternionic multiplication by the discriminant-6 order, over extensions of degree ≤ 144) implies that ℤ is Diophantine in K, for every K (Theorem 2).
3. **It locates total reality exactly.** In arXiv 2612.08971 total reality is used in five places, all inside the proof of the height bound (§4 table). We also record why rank-stable descent, the Pasten–Vidaux route, norm descent and Baker's method do not supply the bound (§5).

## Main theorems

Let K be a number field. Fix five distinct marks θ₀ = 0, …, θ₄ in K, and put f_i = (T − θ_i)/(T − θ₀). Let 𝓗_Θ be the curve with function field K(T)(√f₁, …, √f₄). It is a Humbert curve: genus 5, with a (ℤ/2)⁴-action whose quotient is ℙ¹ branched over the five marks. For u ∈ (K^×)⁴, let 𝒯_u(K) be the set of T-coordinates of K-points of the twist by u. Let N(u) be the product of the norms of the primes outside a fixed finite set at which some u_i has odd valuation.

- **PTM(K):** h(T) ≤ C·N(u)^κ for all u and all T ∈ 𝒯_u(K).
- **Theorem 1.** PTM(K) ⇒ ℤ is Diophantine in K ⇒ H10(K) is undecidable.
- **Proposition 1.3.** PTM(K) is *equivalent* to the unrestricted height hypothesis of arXiv 2612.08971, Theorem B.
- **Proposition 2.1 / 2.2.** abc over K ⇒ PTM(K) (with a logarithmic bound). PTM passes from L to every subfield K ⊆ L.
- **Theorem 2.** PS(K) (polynomial effective Shafarevich for QM abelian surfaces) ⇒ ℤ is Diophantine in K.
- **Remark 1.4.** Polynomial is the threshold: a quasi-polynomial bound does not survive the translate trick of the method.

## Comparison with the literature

| Case | Known | Ours | Status |
|---|---|---|---|
| ℚ | ℤ Diophantine (arXiv 2611.16130) | — | known |
| Totally real K | ℤ Diophantine (arXiv 2612.08971) | Exact audit: total reality is used only in five steps of §2 there | known; audit PROVED by reading |
| Any K, under abc over K | ℤ Diophantine (arXiv 2612.08971, Cor. 1.4) | abc ⇒ PTM ⇒ ℤ Diophantine | REDUCTION |
| Any K | Theorem B: a height inequality suffices | That inequality ⇔ polynomial Mordell for twists of a genus-5 Humbert curve | REDUCTION (PROVED, equivalence) |
| Any K | — | PS(K) (fake elliptic curves, polynomial Shafarevich) ⇒ ℤ Diophantine | REDUCTION (PROVED from the §2 lemmas of arXiv 2612.08971) |
| Quadratic K, abc + rank stability | Pasten–Vidaux arXiv 2611.24748 | Their step needs a linear odd-valuation bound; a polynomial bound does not give it | method obstruction (not a theorem) |
| Imaginary quadratic, CM, mixed-signature K | open | open; reduced to PTM(K) | OPEN |

## Open questions

1. PTM(K) for one imaginary quadratic K, even only for admissible parameters.
2. Does modularity over CM fields give PS(K)? This would need a geometric realization with Faltings-height control.
3. Any converse: does ℤ being Diophantine in K force a height bound on Humbert twists?
4. A d-independent count of unknowns over totally real fields. The construction of arXiv 2612.08971 uses at least 480·[K:ℚ] marks. Under abc, six marks suffice.

## Credits

Bhargava–Burungale (arXiv 2611.16130, arXiv 2612.08971: Theorem B, the §2 lemmas, Lemma 5.1, Proposition 4.3); Pasten–Vidaux (arXiv 2611.24748); Zywina (arXiv 2505.16960); Sun (arXiv 2611.14605, arXiv 2611.25002); Kai–Mimura–Munemasa–Seki–Yoshino (constellation theorem, as used in arXiv 2612.08971); Faltings; Serre–Tate. Related package in this repository: DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility (equivalence lattice for ℤ Diophantine in K).
