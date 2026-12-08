# Quadratic injections of lattice sectors into the integers

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.** Sections 1–3 of the proofs are unconditional; Section 4 uses the announced `FueterPolyaConjecture.lean`
(parts `NoIntPairing`, `NotOntoNat`, `PairingUnique`) of L. Alpöge and coauthor (announced statements, December 2026,
alpo.ge/statements_only.tar.gz; full proof not yet public).

## Question

Packing polynomials map lattice points of a region bijectively onto N₀ (Cantor, Fueter–Pólya, and the sector theory of
Nathanson, Stanton, Brandt–Gjaldbæk). What about bijections onto Z: from Z², from half-planes such as Z × N₀, from N₀²,
from arbitrary sectors? The announcement asserts that no polynomial with rational coefficients is a bijection Z² → Z
(`NoIntPairing`). What is true unconditionally in degree 2, and what remains open?

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | One-sided inhomogeneous approximation: q‖qθ − γ‖ ≤ 2 for infinitely many q ≥ 1 (θ irrational) | PROVED (elementary) |
| Lemmas 2–4 | For f quadratic, integer valued and injective on the lattice points of a sector S: its quadratic part Q has no rational null direction in S (harmonic overcount / same-class progressions) and no null direction in the interior of S (band argument); an irrational boundary null ray forces a one-sided bound nearby | PROVED (unconditional) |
| Thm 5 | Every integer-valued injective quadratic polynomial on the lattice points of any sector (plane, half-plane, convex or non-convex) is bounded below or above | PROVED (unconditional) |
| Cor 6 | No quadratic polynomial maps the lattice points of any sector bijectively onto Z (Z², Z × N₀, N₀², any half-plane, any sector) | PROVED (unconditional) |
| Table | Z² → Z: none in any degree (`NoIntPairing`, real coefficients covered); Z² → N₀: none (`NotOntoNat`); N₀² → N₀: Cantor (`PairingUnique`); proper sectors → Z in degree ≥ 3: OPEN | PROVED (cond.) / OPEN |

## Known versus new

Known: the packing-polynomial theory onto N₀ and the announced statements. We found no earlier treatment of
polynomial bijections onto Z from proper sectors. New here: Theorem 5 (integrality plus injectivity forces one-sided
boundedness in degree 2 on every sector), with its two mechanisms (a harmonic overcount along rational null directions
and a Diophantine band along irrational ones), and the resulting map of what the announcement settles (whole-plane
questions in every degree) and what it leaves (proper sectors onto Z in degree ≥ 3).

## Weakest step

The uniform lower bound near an irrational null boundary ray (Lemma 4(c)) and its gluing with the compact set of
remaining directions in Theorem 5.

## Open questions

- Polynomial bijections onto Z of degree ≥ 3 from N₀², Z × N₀, or any proper sector.
- The analogue of Theorem 5 in degree 3 (where odd degree already gives values of both signs).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. G. Cantor; R. Fueter and
G. Pólya; J. S. Lew and A. L. Rosenberg; M. B. Nathanson; C. Stanton; M. Brandt and K. S. Gjaldbæk; H. Minkowski
(inhomogeneous approximation).

Proofs: [Proof.md](Proof.md).
