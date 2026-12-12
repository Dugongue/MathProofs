# Rings of integers of totally real algebraic fields attain the existential top in degree 0 and in every degree above 0′

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

For an algebraic field L, Hilbert's tenth problem over O_L always lies between Root(L) and its jump: deg Root(L) ≤ deg HTP(O_L) ≤ deg Root(L)′. Is the top reached in every degree? For fields this is open question 2 of AlgebraicFieldsHilbertTenthSpectrum. For rings of integers we answer it on the cone above 𝟎′ and at 𝟎.

For every set D ≥_T ∅′ we build a tower ℚ = K_0 ⊂ K_1 ⊂ ⋯ of cyclic extensions of odd prime degree ℓ_i. The degree ℓ_i is taken from one of two disjoint infinite sets of primes according to whether i ∈ D, and the extension is chosen diophantine stable for the elliptic curve 37a1 (Mazur–Rubin). The union L_D is totally real with E(L_D) = E(ℚ) of rank 1. So ℤ is Diophantine over O_{L_D} by one fixed system (Mazur–Rubin–Shlapentokh). The companion package then gives:

- Root(L_D) ≡_T D, and Root(L_D) is total;
- the Diophantine subsets of ℕ over O_{L_D} are exactly the sets c.e. in D, and HTP(O_{L_D}) ≡_m D′;
- the Σ_n fragment of Th(O_{L_D}) is Σ⁰_n(D)-complete for every n (prenex shift 0);
- BLIN(O_{L_D}), the Manin bilinear problem, is ≡_m D′.

At degree 𝟎, the ring of integers of ℚ(ζ_{p^∞})⁺ does the same with ∅′.

## Main results

| # | Statement |
|---|---|
| Thm 2.1 | For every D ≥_T ∅′: L_D is totally real, Root(L_D) ≡_T D and is total, ℤ is Diophantine over O_{L_D} (one system for all D), HTP(O_{L_D}) ≡_m D′, and the Σ_n fragment of Th(O_{L_D}) is Σ⁰_n(D)-complete. |
| Thm 2.2 | For O of ℚ(ζ_{p^∞})⁺: Root computable, Diophantine = c.e., HTP ≡_m ∅′. |
| Cor 2.3 | The existential top for rings of integers is attained at 𝟎 and at every 𝐝 ≥ 𝟎′, by 2^ℵ₀ pairwise non-isomorphic totally real fields. |
| Cor 3.1 | BLIN(O_{L_D}) ≡_m D′: the hard side of the Manin dichotomy sits at every jump degree above 𝟎″. |

## What changed versus earlier packages

- **AlgebraicFieldsHilbertTenthSpectrum**, Result 9, realised the top in every degree only conditionally (if ℤ is Diophantine in K_S). The ring-of-integers version is now unconditional above 𝟎′ and at 𝟎. Its open question 3 has a ring answer: there are 2^ℵ₀ rings O_L with HTP(O_L) ≢_T Root(L).
- **NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree** realised the first-order top for fields with a positive prenex shift. Here the existential top and shift 0 hold for rings.
- **ManinConjectureHoldsOverEveryNumberField** placed Manin's problem at 𝟎′ over every number field by (★). Here it reaches every jump degree over rings of integers of infinite totally real fields.

## Open questions

1. Degrees strictly between 𝟎 and 𝟎′. Certifying diophantine stability is Π⁰₁, so the construction uses ∅′.
2. The field version: is ℤ (or O_{L_D}) Diophantine in the field L_D? Is H10(K_S) ≡ Root(K_S)′ for the multiquadratic fields?
3. A Galois (for example abelian) L with ℤ Diophantine over O_L and Root(L) in a prescribed degree.

## Credits

B. Mazur and K. Rubin (diophantine stability); B. Mazur, K. Rubin and A. Shlapentokh (arXiv 2208.09963); A. Shlapentokh, K. Kato, K. Ribet, D. Rohrlich (abelian fields with finitely many ramified primes); J.-P. Serre (open image). For the number-field comparisons: Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971).
