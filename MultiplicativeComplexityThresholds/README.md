# Multiplicative complexity thresholds for integer solvability

**Status.** Informal written proofs, self-checked, not independently audited. The headline bounds 107 and 54 are CONDITIONAL on a 2026 preprint (Sun, arXiv:2609.01594v3, Theorem 1.2), whose equations were re-read but whose proof was not audited. From published sources alone the bounds are 241 and 112. The counts themselves are hand counts shown in full in Proof.md. No novelty is claimed beyond the explicit counts and the H_2 map below; the source systems are due to Sun, Jones and Mishchenko–Treier.

**Correction and update.** The residual family of two product constraints, listed below as OPEN with reasons why standard methods "do not apply", is in fact decidable by an elementary size argument: see the folder `TwoProductSystemsDecidable`. So H_2 is decidable, the gap for products is 3 ≤ m*(H) ≤ 107, and the remarks in Proof.md §2 about fibrations, Vieta descent and a possible local-global difficulty are superseded (the divisor heuristic suggested there is wrong for this family). Sums of three cubes lie in H_4, not only H_5. The counts 107, 54, 40 and the exchange rates are unaffected.

## Problems

- **H_n**: a linear system over Z plus n constraints l·l' = l'' with integer affine l's. Is there an integer solution?
- **Q_k**: k integer polynomials of degree ≤ 2. Is there a common integer zero?
- **C_c**: extension of a map A → S² over a 4-dimensional pair with c relative 4-cells.

## Results

| statement | bound | status |
|---|---|---|
| H_n undecidable | n ≥ 107 = 50 products + 3·19 positivity | CONDITIONAL on the preprint system (S) |
| H_n undecidable, published route | n ≥ 241 = 55 + 3·62 (109 with a quoted sign reduction) | CONDITIONAL on the published system (J) |
| Q_k undecidable | k ≥ 54 = 35 + 19 | CONDITIONAL on (S) |
| Q_k undecidable, published route | k ≥ 112 = 50 + 62 (68 with the quoted sign reduction) | CONDITIONAL on (J) |
| C_c ≡_m Q_c, so least undecidable c = least undecidable k | 2 ≤ c* ≤ 54 | PROVED-informal reduction; bound as above |
| CP² extension with s relative 6-cells undecidable | s ≥ 40 (s = 1 is the open single-cubic problem) | CONDITIONAL on (S) |
| No algorithm merges two arbitrary quadratic equations into one | — | PROVED-informal |
| Positivity u ≥ 0 costs 3 products, and at least 2; u ≠ 0 costs 1 | — | PROVED-informal |
| H_2 decidable when e ≤ 1, when the four arguments are linearly dependent (covers a shared factor and a square factor), and when in pq = l_1, rt = l_2 one l_i involves at most one variable of the other pair | — | PROVED-informal given quoted curve and single-quadric algorithms |
| Residual H_2: PQT = γT² + δT + uP + vQ + d (γuv ≠ 0) with congruences; equivalently, divisors of a cubic value E(τ) in prescribed classes mod τ | — | OPEN |

The earlier bound 7888 for H_n (folder BilinearUsesAndIsotopes, Theorem 1.7(b)) is superseded.

## Method

1. Take a universal quadratic system and count products of affine forms, with additions, constants, index data and the input number free, and with products shared across equations (Proof.md §1.3, §1.4: 50 and 55 products).
2. Reduce the positivity hypotheses by a sign chase through the equations (19 for (S), Lemma 1.1), and pay 3 products or 1 quadric for each remaining one via u − 1 = a² + b² + c² + c.
3. For H_2, use the bounded-dimension reduction of BilinearUsesAndIsotopes (Lemma 1.6), a size argument for the cubic surface PQT = linear, and a normal form for the rest.
4. For S², use the cell-per-quadric encoding (folders LocalExtensionUniversality, ManinThresholdCompanions) in both directions. The gate encoding of EntireFunctionsHilbertTenth pays one cell per addition; allowing arbitrary integral forms per cell removes that cost and the counts agree.

## Exchange rates (products / quadrics)

Linear: 0/0. Product or square: 1/1. u ≠ 0: 1/1. u ≥ 0: 3/1. Divisibility, congruence with variable modulus: 1/1. Pell X² − (A² − 1)Y² = 1: 3/2. Pell with constant nonsquare d: 2/1. Full table in Proof.md §4.

## What it rests on

- Sun, *On Hilbert's tenth problem over the integers with few unknowns*, arXiv:2609.01594v3, §8 (preprint).
- Mishchenko–Treier, J. Phys. Conf. Ser. 1050 (2018) 012054, §4, a quadratic form of Jones, J. Symbolic Logic 47 (1982).
- Siegel and Grunewald–Segal (one quadratic equation), Baker–Coates and the genus 0 algorithms (curves): quoted, not re-read.
- Jahnel–Schindler (Israel J. Math. 2017) and Lyczak (arXiv:2005.14013) for the log K3 context of the residual H_2 surfaces.
- Repository folders BilinearUsesAndIsotopes, BilinearArithmeticAndTopology, EntireFunctionsHilbertTenth, LocalExtensionUniversality, ManinThresholdCompanions, ManifoldExtensionCutoffs.

## Open questions

1. Close 2 ≤ m*(H_n) ≤ 107 and 2 ≤ m*(Q_k) ≤ 54. Is H_2 (equivalently, the residual cubic surfaces with congruences) decidable?
2. Is N definable with two products (τ_+ = 2)? That alone gives 88.
3. A universal system with fewer sign conditions: 57 of the 107 products are positivity.
4. Does the integral Hasse principle with Brauer–Manin obstruction hold for the split log K3 surfaces of the residual family (boundary a cycle of four rational lines)?
