# Finite-fold Diophantine definitions of the integers under the announced abc

Status: written proof, not independently audited; conditional results depend on statements announced without proof.

Every known Diophantine definition of Z in Q (Bhargava–Burungale; Kozachinskiy–Pasten–Vidaux under abc, Dickson and
finite 2-primary Sha) is infinitely-fold: each integer has infinitely many witnesses. A finite-fold definition, or
just a finite-fold model of N, would make "infinitely many rational points" Π₂-complete over Q. This package asks
whether the announced abc helps. It does not, and the package says exactly why. It also proves an unconditional
geometric constraint on any finite-fold definition.

Full text: [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | If A ⊆ O_{K,S} is infinite and finite-fold Diophantine in a number field K, every witness component Y has dimension ≥ 2 and dense K-points, contains **no curve with infinitely many K-points**, has all K-points integral for the pencil π, and its fibres have genus ≥ 1 | PROVED, unconditional (Faltings, Siegel) |
| 1.3 | Hence: no definition of an infinite set of S-integers with one witness unknown; Y is not unirational; Y is never an open subset of a simple abelian variety, the standard example of a curve-sparse variety with dense points | PROVED |
| 2.1 | For every Diophantine definition of an infinite set of S-integers, no fibration of a witness component has a general-type Campana orbifold base | CONDITIONAL on AbcInequalityFields (mechanism KNOWN: Smeets, Campana) |
| 2.2 | The defining pencil π has no multiple fibres over rational points, so it is invisible to abc | PROVED |
| 3.1 | Z is Diophantine in Q, with an explicit formula, using the announced abc in place of the abc hypothesis | CONDITIONAL on AbcInequalityRationals + finite 2-primary Sha + Dickson (KNOWN-IMPLICATION: Kozachinskiy–Pasten–Vidaux) |
| 3.2 | **Index rigidity**: in that definition, for all but finitely many integers t the elliptic witness is forced to be tP | CONDITIONAL as 3.1 |
| 3.3–3.4 | Fold audit: four sources of infinitely many witnesses remain (dense points on Kummer surfaces, free choice of auxiliary primes, congruence-class group multiples and Bézout data, scaling). abc kills only unintended witnesses (δ ≠ 0) and cannot thin intended ones. The same holds for Pasten–Vidaux over quadratic and multiquadratic fields | PROVED by reading the cited arguments |
| 4.1 | Given that Z is Diophantine in K and FF over N: a finite-fold definition of Z in K ⟺ finite-fold DPRM for K ⟺ the graph {(nP, n)} on one (equivalently every) elliptic curve is finite-fold Diophantine | PROVED |
| 4.2–4.3 | Any of these makes Inf_K Π₂-complete. A rank-1 elliptic curve is already a single-fold model of (Z, +), and the only missing piece is a finite-fold squaring graph {(nP, n²P)} | PROVED (reduction) |

**Answer to the question.** OPEN: we found no mechanism by which abc gives a finite-fold or single-fold definition of
Z in Q or in quadratic fields. The levels of Inf(Q) and Inf(O_K) are unchanged: they lie in Π₂, are Σ₁-hard, and are
open in between.

## Known versus new

- **Known:**
  - the definition of Z in Q under abc, Dickson and Sha (Kozachinskiy–Pasten–Vidaux);
  - orbifold Mordell from abc (Smeets);
  - the Inf-level transfer from finite-fold models (repository package InfinitelyManyPointsAcrossRings).
- **New here, as far as we found:**
  - the curve-sparse constraint (1.2);
  - index rigidity (3.2);
  - the fold audit (3.3–3.4);
  - the equivalences (4.1).

The search for "finite-fold definition of Z in Q" found nothing.

## Weakest step

- Theorem 3.2 relies on the inequalities of a November 2026 preprint, which were not re-derived here.
- Lemma 1.1 (non-integral values of a rational function, via Chebotarev) was written once.

## Open questions

1. Does a curve-sparse variety Y of dimension ≥ 2 exist with dense K-points and a pencil π for which all K-points are
   integral? If not, under some conjecture, then Z has no finite-fold definition in any number field.
2. Is the squaring graph {(nP, n²P)} on a rank-1 elliptic curve over Q finite-fold Diophantine?
3. Are Denef-type definitions of Z in O_K (via Pell equations, whose solutions are indexed single-fold) finite-fold?
   That would settle Inf(O_K) under FF without abc.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals,
  AbcInequalityFields).
- A. Kozachinskiy, H. Pasten, X. Vidaux (arXiv 2611.17124).
- H. Pasten, X. Vidaux (arXiv 2611.24748).
- M. Bhargava, A. Burungale (arXiv 2611.16130).
- T. Pheidas; Y. Harpaz, A. Skorobogatov.
- A. Granville; N. Elkies; G. V. Belyi.
- G. Faltings; C. L. Siegel.
- A. Smeets; F. Campana.
- Yu. Matiyasevich.
