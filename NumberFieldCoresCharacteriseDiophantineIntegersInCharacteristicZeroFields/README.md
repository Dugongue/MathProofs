# Number-field cores characterise Diophantine integers in fields of characteristic 0

**Status:** written proof, not independently audited.

## Summary

Because ℤ is Diophantine in every number field, and one polynomial F_K does this in every subring of K with integer witnesses, the question "is ℤ Diophantine in a field L of characteristic 0?" reduces to whether L has a Diophantine set of bounded degree that is large enough.

## Main results

**Theorem A (core criterion).** For a field L of characteristic 0, the following are equivalent:
- ℤ is Diophantine in L;
- ℚ is Diophantine in L;
- some (equivalently every) number field K ⊆ L is Diophantine in L;
- there is a Diophantine set D with ℕ ⊆ D ⊆ K for some number field K;
- there is a Diophantine set T ⊆ K, for some number field K, whose intersection with ℕ has positive lower density.

The key step is a sandwich lemma. If ℤ ⊆ D ⊆ K, then ℤ = {b ∈ D : ∃w ∈ D^m F_K(b, w) = 0}. D does not have to be a ring. The density form uses Schnirelmann's theorem and extends Lemma 2.3 of Garcia-Fritz–Pasten from containers inside ℚ to any number field.

**Theorem B (going down).** If ℤ is Diophantine in a finite extension L′ of L, it is Diophantine in L. Consequences:
- Algebraic fields with Diophantine ℤ are closed under passing to subfields of finite index.
- A Diophantine ℤ in F(V) gives one in ℚ(t_1, …, t_dim V).
- A parameter-free definition in F(t) gives one in ℚ(t). So ℚ(t) is the hardest rational function field over a number field.

**Theorem C (obstructions).**
- A large field that is not a number field has no core. This covers ℚ̄, ℚ^tr, totally S-adic fields, and PAC, PRC and PpC fields.
- The Northcott property does not help: Fehm's PAC Northcott field has no Diophantine ℤ.
- F(t) is not large, and it does have infinite Diophantine subsets inside F.
- For non-big fields, Mazur–Rubin–Shlapentokh give first-order ℤ. The existential question there is exactly whether a core exists.

**Corollary.** The multiquadratic "top in every degree" question of AlgebraicFieldsHilbertTenthSpectrum (Theorem 10) is equivalent to finding a Diophantine subset of K_S of bounded degree that meets ℕ in positive density. A finite extension of K_S may be used instead of K_S.

## What changed

This package extends UniformDiophantineIntegersAcrossNumberFields (§4), which reduced infinite algebraic fields to soundness along towers. It replaces that reduction with an intrinsic, single-field criterion valid for every field of characteristic 0. It uses HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField (Corollary 2.2) as its engine.

## Open questions

- Does any infinite algebraic field have a Diophantine core? Candidates are ℚ^(d), multiquadratic K_S, and non-big Galois fields.
- Does F(t), or ℚ(t), have a dense core? See the companion package on elliptic surfaces.
- Is the class of algebraic fields with Diophantine ℤ closed under finite extensions (going up)?

## Credits

- Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971): ℤ is Diophantine in every number field.
- Garcia-Fritz–Pasten (2208.11616): the Schnirelmann density criterion over ℚ.
- Fehm: subfields of ample fields, and the PAC Northcott example.
- Mazur–Rubin–Shlapentokh (2303.02521): non-big fields.
- Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman: rings of integers.
