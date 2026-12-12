# One equation independent over every rank-stable totally real ring of integers at once

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

Fix an elliptic curve E/ℚ of positive rank. Let C_E be the class of totally real algebraic fields L, of finite or infinite degree, over which E gains no rank (E(L)/E(ℚ) torsion). Mazur–Rubin–Shlapentokh (arXiv 2208.09963) give one integer system defining ℤ over O_L for all L ∈ C_E at once. Combined with the Sun–Xie five-unknown representation (Hexagon 2612.00568) and Davis's diagonal argument, this gives:

- one computable reduction a ↦ H_a with a ∈ A ⟺ H_a has a zero in O_L, simultaneously for every L ∈ C_E;
- for every consistent c.e. theory T, one integer polynomial P_T that has no zero in O_L for any L ∈ C_E, while T cannot refute its solvability over the ring of integers of any c.e. presented algebraic field;
- for T ⊇ ZFC, a polynomial Q_T with T ⊢ ∀L ∈ C_E (Q_T solvable in O_L ↔ ¬Con(T)).

C_E contains number fields of unbounded degree (Mazur–Rubin stable cyclic extensions of every large prime degree) and 2^ℵ₀ infinite fields (the stable towers of the companion package). For fields, by contrast, no single formula is sound along a tower cofinal in a large field (Bhargava–Burungale Remark 4.4), and the earlier package left "one equation for all number fields" open.

## Main results

| # | Statement |
|---|---|
| Prop 1.1 | One reduction a ↦ H_a in N_E = 5(1 + m_E) unknowns, valid over O_L for every L ∈ C_E and over ℤ. |
| Thm 2.1 | One zero-free polynomial P_T for all of C_E, whose solvability T refutes over no ring of integers of a c.e. presented algebraic field. |
| Thm 2.2 | For T ⊇ ZFC, T proves Q_T solvable in O_L ↔ ¬Con(T) for all L ∈ C_E. |

## What changed versus earlier packages

- **OneEquationIndependentOverEverySubringOfANumberField** produced one equation per number field F, for all subrings of F, and left one equation across number fields open (blocked for fields). For rings of integers of totally real fields it holds across the whole class C_E, including infinite degree.

## Open questions

1. An explicit unknown count: m_E for the Mazur–Rubin–Shlapentokh system is not published.
2. A class uniform over all totally real fields. This would need every totally real field to be rank-stable for one curve, which is false. A finite family of curves gives uniformity only over the intersection of their classes.
3. Field versions over C_E.

## Credits

B. Mazur, K. Rubin and A. Shlapentokh (arXiv 2208.09963); B. Mazur and K. Rubin (diophantine stability); Z.-W. Sun and J. Xie (Hexagon 2612.00568); M. Davis (diagonal argument). For comparison: Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971).
