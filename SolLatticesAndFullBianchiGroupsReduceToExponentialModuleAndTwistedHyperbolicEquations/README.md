# Sol lattices and full Bianchi groups reduce to exponential-module and twisted hyperbolic equations

**Status: partial result. Written proofs of the reductions and of one decidable fragment, not independently audited. Decidability of DP for Sol lattices and for full Bianchi groups remains OPEN.**

## Summary

Over every number field, ℤ is Diophantine (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971). This settles equations over matrix groups whose tori dilate unipotents by arbitrary field elements. Two families of arithmetic groups escape that mechanism, because their scales are units, and this package locates exactly what remains for them.

1. **Sol-type groups.** For every ring of S-integers O and every subgroup U of units, DP(O ⋊ U) is many-one equivalent to an exponential-module problem ELM(O, U). That problem consists of linear systems over O whose coefficients are Laurent polynomials in unknown units, together with monomial equations among the units. No two unknowns of O are ever multiplied, so (★) gives no lower bound. The pure-unit fragment is decidable for every F, S and U: this is a multi-term S-unit problem, made effective by the confirmed effective subspace theorem (Alpöge et al., statement 13). The open core is the interaction of module unknowns with several unit unknowns, i.e. divisibility between exponential polynomials.
2. **Full Bianchi groups.** For F imaginary quadratic, the existential theory of SL_2(O_F) reduces to twisted equations in the torsion-free relatively hyperbolic group Γ(m), m ≥ 5, twisted by the finitely many outer automorphisms coming from coset representatives. Dahmani's theorem covers the untwisted case only.
3. **Borel subgroups.** For every O_{F,S}, DP of the Borel subgroup of SL_2(O_{F,S}) is ELM with the squaring character.

## Main statements

| Statement | Status |
|---|---|
| Thm 1.1: DP(O ⋊ U) ≡_m ELM(O, U) | PROVED |
| Thm 1.3: pure-unit fragment of ELM decidable (effective subspace, Alpöge 13) | PROVED |
| ELM with module unknowns and ≥ 1 unit unknown of infinite order | OPEN |
| Prop 2.1: ∃Th(SL_2(O_F)) ≤_m twisted ∃Th(Γ(m), φ_1, …, φ_N) | PROVED |
| DP(SL_2(O_F)), F imaginary quadratic | OPEN |
| Cor 2.2: Borel of SL_2(O_{F,S}) ≡_m ELM with χ(u) = u² | PROVED |
| SU(D, τ) upstairs degree | not attempted |

## What changed versus earlier packages

- RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, open items 2 and 3 (full Bianchi groups; Sol lattices Aff(O_K) with infinite units): reduced to the precise problems above. They remain open.
- UnitDilationLawOverEveryNumberField, open question 1 (DP of Bianchi groups): reduced to twisted equations.

## Open questions

1. Decide ELM(O, U) for U of rank ≥ 1 with module unknowns. Even the Sol lattice ℤ² ⋊_A ℤ is open here.
2. Extend Dahmani's decision procedure to equations twisted by finitely many automorphisms of a torsion-free relatively hyperbolic group with abelian parabolics.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2612.08971); J.-H. Evertse, H. P. Schlickewei and W. M. Schmidt; F. Dahmani; R. D. Gray and A. Levine (arXiv 2605.30535); O. Kharlampovich, L. López and A. Miasnikov.
