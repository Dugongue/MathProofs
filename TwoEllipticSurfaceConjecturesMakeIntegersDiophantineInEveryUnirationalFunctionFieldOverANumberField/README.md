# Two elliptic-surface conjectures make ℤ Diophantine in every unirational function field over a number field

**Status:** written proof, not independently audited.

The main theorem assumes two named hypotheses, (H1) and (H2). Both are conjectures of Garcia-Fritz–Pasten, and in our convention neither is implied by the confirmed statements. Everything else is unconditional given (★).

## Summary

Garcia-Fritz and Pasten (arXiv 2208.11616) showed that two conjectures on elliptic surfaces make ℚ Diophantine in ℚ(z). We extend their result in two directions:
- to F(z_1, …, z_n) and every field between F and F(z_1, …, z_n), for every number field F, totally imaginary fields included;
- to a single parameter-free definition of ℤ that works in all these fields at once for fixed F.

Their route from ℚ to ℤ needs Denef's formally real argument. Ours goes instead through (★), via the sandwich lemma of the companion package on number-field cores.

## Main results

**Proposition (given (H2) only).** Let X: y² = x³ + A(t)x + B(t) be an elliptic surface over ℚ with finitely many rational curves over ℂ and a multiplicative fibre. Then for every F-unirational field L there is a parameter-free Diophantine set R ⊆ L with

  R = {c ∈ F : rank E_c(F) > 0}.

The set R does not depend on L. Three ingredients:
- non-constant parameters give finite Mordell–Weil groups, because sections over rational varieties land on the finitely many rational curves;
- constant parameters give only constant points;
- Merel's bound handles torsion.

**Theorem.** Assume (H1), positive density of positive-rank fibres over ℚ, and (H2). Then for every number field F and every F-unirational L:
- ℤ, ℚ and F are Diophantine in L, parameter-free and uniformly in L;
- every listable subset of F^k is Diophantine in L.

No hypothesis over F is needed.

**Corollary (given (H2) only).** ℤ is Diophantine in F(z_1, …, z_n) as soon as the positive-rank fibres over F, together with 0 and 1, form an additive basis of ℕ of finite order. Positive lower density suffices.

## What changed

- Over ℚ(z) the theorem is Garcia-Fritz–Pasten's Theorem 1.3. The new parts are:
  - every number field F;
  - every unirational function field, in any number of variables;
  - uniformity in L;
  - replacing Denef's real-closed step by (★).
- This package answers the item "is ℤ Diophantine in F(t)?" conditionally, with the conditions isolated as two statements about one elliptic surface.
- Unconditionally, NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields shows that ℚ(t) is the hardest case among the F(t).

## Open questions

- Prove (H1) for one surface satisfying (H2). The obstacle is the parity implication "root number −1 ⇒ positive rank", which is part of BSD and not among the confirmed statements.
- Prove (H2) for one surface. By Garcia-Fritz–Pasten's Lemma 7.6 this reduces to the Ulmer property for one Legendre base change.
- Function fields of curves of positive genus over F.
- Plain ℚ(z) without any hypothesis.

## Credits

- N. Garcia-Fritz and H. Pasten: the elliptic-surface route and the conjectures.
- D. Ulmer: rational curves on elliptic surfaces.
- H. Helfgott: root numbers.
- L. Merel: uniform torsion.
- Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971): ℤ is Diophantine in every number field.
- J. Denef.
