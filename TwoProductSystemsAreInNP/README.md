# Two-product systems are in NP

Status: written proof, not independently audited.

H_n asks whether a linear system over Z together with n product constraints l·l' = l'' (integer affine forms, binary input) has an integer solution. H_2 was known to be decidable. Whether it lies in NP was open, because H_2 contains Pell equations, whose least solutions can have exponentially many digits. This package proves H_2 ∈ NP.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | H_2 ∈ NP | PROVED (uses Dietmann's small-solution bound and Lagarias's succinct certificates, both cited) |
| 2 | H_2 is NP-complete under Las Vegas reductions | PROVED (1 + the known Las Vegas hardness of H_1) |
| 3 | A full H_n instance (2n independent arguments) reduces to H_{n−1} by guessing one coordinate of polynomial bit length | PROVED |
| 4 | Full ("free") H_3 instances are in NP | PROVED (3 + 1) |
| 5 | In the stratum "two products, three independent unknowns", every solvable instance has a solution with one coordinate of polynomial size; this includes genus-one curves, whose integral points are thus polynomially bounded without Baker's method | PROVED |
| 6 | Pell-type binary quadratics are the only source of exponentially long minimal solutions in H_2 | PROVED (Remark 4.1) |
| 7 | H_3 in NP; deterministic NP-hardness of H_2 | OPEN |

Threshold picture: H_n is in P for n = 0 and NP-hard (Las Vegas) from n = 1; in NP for n ≤ 2; decidable for n ≤ 2; undecidable for n ≥ 99. So the least n with H_n ∉ NP lies in [3, 99].

## Known versus new

The normal form (Lemma 1.6 of BilinearUsesAndIsotopes), the shift-and-bound lemma and the decidability of H_2 (TwoProductSystemsDecidable), H_1 ∈ NP and the Las Vegas hardness of H_1 (NPHardnessWithOneParameterOrOneProduct, PellTypeConicFamiliesAreNPHard) are earlier packages of this project. The cited external inputs are Dietmann (2003) and Lagarias (1979). The NP membership of H_2, the size bound in the three-unknown stratum (§3.5) and the nondeterministic form of the shift-and-bound reduction were not found in the literature.

## Weakest step

The two citations in §3.2: Dietmann's polynomial height bound for one quadratic equation with nonsingular quadratic part in at least three unknowns, and Lagarias's NP certificates for every binary quadratic Diophantine equation. Both are used in exactly this form in earlier packages and were not re-derived here.

## Open questions

1. Is H_3 in NP? Is it decidable? Only the full stratum is settled.
2. Is H_2 NP-hard under deterministic reductions? (H_4 is.)
3. Counting: is the number of solutions of a bounded H_2 instance #P-complete under parsimonious reductions?

## Credits

R. Dietmann (small solutions of quadratic equations); J. C. Lagarias (succinct certificates for binary quadratics); R. Kannan and A. Bachem (Hermite and Smith normal forms); P. X. Gallagher (primes in progressions to prime-power moduli).

Proof: [Proof.md](Proof.md)
