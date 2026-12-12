# Pillai, Hall and Fermat–Catalan hold; Beal, Brocard, Goormaghtigh, Erdős–Mollin–Walsh and four-term Lander–Parkin–Selfridge reduce to explicit finite checks

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.**

## Summary

The Diophantine-equation entries of Wikipedia's list of unsolved problems in mathematics are treated here, together with the closely related entries Hall's conjecture, Lander–Parkin–Selfridge and Erdős–Mollin–Walsh, with the abc inequality over Q (statement AbcInequalityRationals of Alpöge et al., Dec 2026) and the four-term Fermat bound (FourTermEquation) taken as theorems. They split into three groups:

- **Settled outright.** Three entries are finiteness statements or inequalities with an unspecified constant, so they are settled outright: Pillai's conjecture for every A, B, C, Hall's conjecture (the ε-form, with an explicit c(ε)) and the Fermat–Catalan conjecture.
- **True up to an explicit finite computation.** Five entries are universal statements (Π⁰₁). Each becomes a statement about a box of explicit, though astronomically large, size, so it is decidable: Beal, Brocard, Goormaghtigh, Erdős–Mollin–Walsh, and Lander–Parkin–Selfridge with four terms for exponents k ≥ 7, k ≠ 8.
- **Untouched.** Six entries are not moved: Erdős–Moser, Markov uniqueness, Erdős–Straus, sums of three or four cubes, and the congruent number problem. The reason is named for each.

Two derivations here are new in explicit form:
- Pillai with arbitrary coefficients A, B, C, carrying the gcd through the argument.
- Hall's inequality for non-coprime x, y, with c(ε) written out.

The remaining rows collect bounds from earlier repository packages. Those bounds are now unconditional.

Notation: K_n = tower(3, 12n + 90) = 2^(2^(2^(12n+90))), the constant at exponent 1 + 1/(n+1) in AbcInequalityRationals.

## Main theorems

**Theorem 1 (Pillai, all coefficients).** Let A, B, C be nonzero integers. Let x, y be integers with |x|, |y| ≥ 2, and let m, n ≥ 2 be integers with (m, n) ≠ (2, 2) and A x^m − B y^n = C. Then

  max(|A x^m|, |B y^n|) ≤ K_11^(72/7) · |ABC|^(78/7),

so m, n ≤ log₂ of the right-hand side. There are finitely many solutions (x, y, m, n), and the solution set is computable.

**Theorem 2 (Hall, explicit).** For all integers x, y with x ≥ 2 and x³ ≠ y², and every n ≥ 5,

  |x³ − y²| ≥ 2^(−1/2) · K_n^(−(n+1)/(n+2)) · x^(1/2 − 3/(n+2)).

Given ε > 0, take n = ⌈3/ε⌉. This gives c(ε) = 2^(−1/2) K_⌈3/ε⌉^(−1). Coprimality of x and y is not needed.

**Theorem 3 (Fermat–Catalan).** Let a, b, c be coprime positive integers and m, n, k positive integers with 1/m + 1/n + 1/k < 1 and a^m + b^n = c^k. Then c^k ≤ K_41^1764. In particular there are finitely many triples (a^m, b^n, c^k).

**Corollary 4 (finite checks).**

| Entry | Equivalent bounded statement | Basis |
|---|---|---|
| Beal | no primitive solution of A^x + B^y = C^z, x, y, z ≥ 3, with C^z ≤ K_41^1764 (so all exponents ≤ 1764·log₂K_41) | Thm 3 plus Euler (3,3,3) |
| Brocard n! + 1 = m² | every solution has n ≤ 4 log K_1 < 2.78·2^(2^102) | Thm 5 in Proof.md (Overholt's argument made explicit) |
| Goormaghtigh | every solution has x ≤ (2K_18)^57 and m ≤ (57/16)(log₂(2K_18) + 3) | AbcImpliesGoormaghtighFiniteness, Cor 3 |
| Erdős–Mollin–Walsh | three consecutive powerful numbers lie below K_3^8 | ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc, Thm 2 |
| Lander–Parkin–Selfridge, m + n = 4, k ≥ 7, k ≠ 8 | every non-trivial primitive solution has k·log max\|x_i\| ≤ ack(13, 30), so k ≤ ack(13,30)/log 2 | VariableExponentFourTermEquationsUnderAnnouncedBound, Cor 3 |

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| Pillai's conjecture (Ax^m − By^n = C) | open; abc ⇒ finite (classical, ineffective) | **PROVED**, explicit bound, decidable | Thm 1; AbcInequalityRationals |
| Hall's conjecture (ε-form) | open; abc ⇒ it (classical) | **PROVED** with explicit c(ε) | Thm 2 |
| Hall, strong form (ε = 0) | open | open; not implied by abc | Danilov, Elkies families |
| Fermat–Catalan conjecture | open; abc ⇒ it (Darmon–Granville) | **PROVED** | Thm 3 |
| Beal's conjecture | open | Π⁰₁ → explicit finite check | Cor 4 |
| Brocard's problem | open; abc ⇒ finite (Overholt) | finite; explicit finite check | Cor 4 |
| Goormaghtigh conjecture | open; finiteness open | finite; explicit finite check | Cor 4 |
| Erdős–Mollin–Walsh | open | explicit finite check | Cor 4 |
| Lander–Parkin–Selfridge | open | four-term cases with k ≥ 7, k ≠ 8 are an explicit finite check; k = 5, 6, 8 and five or more terms open | Cor 4 |
| Erdős–Moser | open | not moved: there is no three-term structure, and the number of terms grows with m | Proof.md §6 |
| Markov uniqueness | open | not moved: the question is about the multiplicity of a representation, not a height bound | §6 |
| Erdős–Straus | open | not moved: it is an existence statement | §6 |
| Sums of three and of four cubes | open | not moved: the cubic surfaces are not of log general type, so Vojta gives nothing | §6 |
| Congruent number problem | open | not moved: it needs rank information (BSD), which none of the 41 statements provides | §6 |

The settled conjectures are proved here. The complete lists of solutions (Pillai for given A, B, C; the ten known Fermat–Catalan solutions; Brocard's n = 4, 5, 7) are finite computations far beyond any feasible search, because the constants are towers.

## Open questions

- Feasible constants. An abc inequality with a moderate constant at one exponent (for example 1 + 1/12 for Pillai, or 3/2 for Brocard) would turn each finite check into a real computation.
- The excluded four-term exponents k = 5, 6, 8, and equal sums of like powers with five or more terms.
- Hall's strong form, which abc does not decide.
- Erdős–Moser: is there any height inequality that applies to Σ_{i<m} i^k = m^k with k unbounded?

## Credits

L. Alpöge et al., 41 statements (Dec 2026): AbcInequalityRationals, FourTermEquation. Classical: S. S. Pillai; M. Hall Jr.; S. Lang; H. Darmon and A. Granville; R. D. Mauldin; M. Overholt (Brocard under abc); H. Brocard, S. Ramanujan; B. Berndt and W. Galway (search to 10⁹); R. Goormaghtigh; P. Erdős, R. A. Mollin, P. G. Walsh; L. J. Lander, T. R. Parkin, J. L. Selfridge; L. Euler; L. V. Danilov; N. Elkies; J. B. Rosser and L. Schoenfeld; M. Waldschmidt (survey of Pillai's conjecture, arXiv 0908.4031). Builds on the repository packages AbcImpliesGoormaghtighFiniteness, ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc, VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc, VariableExponentFourTermEquationsUnderAnnouncedBound and EffectiveABCPutsHyperbolicThreeTermFamiliesInNP.

Proofs: [Proof.md](Proof.md).
