# Random rank-one bilinear systems: five bands

Status: written proof, not independently audited.

This package studies systems uᵀA_q v = c_q (q = 1, …, s) in integer unknowns u ∈ Z^{r_L}, v ∈ Z^{r_R}. This is Manin's bilinear problem for B = uv, and also BLIN_{r_L} with s rows and r_R right unknowns.

The shape is fixed. The coefficients are uniform in a height box of growing height.

Integer solutions correspond to suitably integral rational points of a complete intersection Y of s − 1 divisors of bidegree (1, 1) in P^{r_L−1} × P^{r_R−1}, taken off a boundary divisor D, with K_Y + D = O(s − r_L, s − r_R).

## Results (ν = max(r_L, r_R), r_L, r_R ≥ 2)

| band | s | result | status |
|---|---|---|---|
| I | s ≤ ν − 1 | integral Hasse principle for 100% of instances; generically decidable; density of solvable instances is an Euler product in (0, 1) | PROVED (companion package GenericDecidabilityOfManinSystemsAtFixedShape) |
| II | ν ≤ s ≤ r_L + r_R − 3 | log general type except s = r_L = r_R; integer solutions lie, up to finitely many, on a proper subvariety | PROVED from the announced Vojta conjecture; decidability OPEN |
| III | s = r_L + r_R − 2 | Y is a curve of explicit genus; generically decidable | genus 0: KNOWN (BLIN_2 decidable); genus 1: from quoted effective results or the announced Vojta conjecture; genus ≥ 2: PROVED from the announced effective Mordell theorem |
| IV | s = r_L + r_R − 1 | finitely many points; generically decidable; solvable density 0 (Hilbert irreducibility, thin sets) | PROVED |
| V | s ≥ r_L + r_R | no complex solution for 100% | PROVED |

## Consequences

- BLIN_r is generically decidable at every fixed (p, N) outside the band max(r, N) ≤ p ≤ r + N − 3. This holds for every r, including r ≥ 12, where BLIN_r is undecidable when (p, N) are unrestricted.
- The curve band has genus g with 2g − 2 = (r_R − 3)C(r_L+r_R−3, r_L−2) + (r_L − 3)C(r_L+r_R−3, r_R−2).

## Known versus new

Known tools: Bertini, adjunction, Serre's thin sets, Cohen's count, Faltings, Baker-type effectivity, and the repository's BLIN_2 decision procedure.

Announced results used (announced December 2026, full proof not yet public):
- EffectiveMordell (CurveHeights.Plane, PlaneGenus);
- VojtaConjecture (vojtaExplicit, vojtaBothDegrees).

The band picture for random rank-one bilinear systems was not found in the literature.

## Weakest step

The effective use of the Vojta statement in the genus-one case needs a computable modulus for explicit Weil functions. This is standard but not written out. The unconditional alternative is quoted, not rechecked.

## Open questions

1. Decidability in band II. This needs control of the exceptional subvarieties, beyond non-density.
2. The log Calabi–Yau case s = r_L = r_R ≥ 3, which contains a unimodular determinant problem.
3. Conjecture: in band II with s > ν the solvable density is 0 while local solvability has positive density, so the Hasse principle fails for almost all locally solvable instances.

## Credits

J.-P. Serre; S. D. Cohen; G. Faltings; A. Baker; J. Coates; P. Vojta (conjecture); the announced theorems above; repository packages FewLeftUnknownsFeasibilityTable and ManinThresholdCompanions.
