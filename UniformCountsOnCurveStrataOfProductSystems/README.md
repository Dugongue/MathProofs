# UniformCountsOnCurveStrataOfProductSystems

**Status: written proof, not independently audited. Results marked "announced" use statements announced by Alpöge and
collaborator (December 2026), whose full proof is not yet public; they are treated as proved here, and each result
names the statements it uses.**

H_n asks whether a linear system over Z with n product constraints l·l' = l'' has a solution. This package asks how
many solutions an instance can have when it has finitely many, and shows that the uniform Mordell count gives bounds
depending on n alone (not on the number of unknowns or the coefficients) exactly on the strata of geometric genus ≥ 2,
while genus 0 and genus 1 strata have unbounded finite counts over Z.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | An instance with finitely many (and some) integer solutions and solution variety of dimension ≤ 1 is isomorphic over Q to a curve of degree ≤ 2^n in A^{3n} | PROVED |
| 2.1 | Solutions (over Z or Q) on genus ≥ 2 components: ≤ 2^n(G*(γ_n + 1) + 4^n), γ_n = (2^n − 1)(2^n − 2)/2; over Q every finite curve instance has ≤ N_n solutions; over number fields of degree σ likewise | PROVED using the announced UniformMordellCount.Statement (or UniformMordellCountSharp.Count) |
| 3.1 | Over Z, finite counts are unbounded on genus-0 strata (H_1: xy = μ) and genus-1 strata (H_3: y² = x³ − 2c⁶); over Q genus 0 and 1 are bounded unconditionally (Mazur) | PROVED, unconditional |
| 3.2 | Genus ≥ 2 strata: explicit genus 2 in H_4 (y² = x⁵ + k); genus-5 complete intersections already in H_3 (Runge-decidable, now with a coefficient-free count) | PROVED / sketch for H_3 |
| 4.1 | Instances whose solution variety is Mordellic (all closed subvarieties of general type, any dimension) have ≤ ack(23, 3n + 1) rational solutions, also over function fields Q(t_1, …, t_r) and their extensions of bounded degree | PROVED using the announced UniformBombieriLang.Count |
| 4.2 | Over Q, families with fibres of dimension ≤ 2 whose surface components are of general type: finite-fold = bounded-fold with an explicit bound, Π₁-complete. Frontier: non-general-type surfaces with finitely many points (K3, Enriques, del Pezzo of degree 1, 2, elliptic surfaces) | PROVED using the announced UniformBombieriLang.Lang; frontier OPEN |
| 5 | Consistency: the undecidability thresholds for H_n (99, 107, 214) use fibres containing lines; the bounds concern line-free strata; no conflict | PROVED (comparison) |

## Known versus new

Known: Siegel, Mazur, Merel; Runge's method; the decidability of H_1, H_2 and of exact-rank-3 H_3 instances
(repository); the uniform-boundedness consequences of Lang's conjecture (Caporaso–Harris–Mazur, Hassett). New here, as
far as we found: the reduction making counts independent of the number of unknowns, the genus table for product
systems with the unbounded genus-0/1 examples, the explicit counts for H_n strata, and the fibre-dimension-2 bounded-fold
statement with its exact frontier.

## Weakest step

Proposition 3.2(b): smoothness of the generic genus-5 complete intersections in H_3 is sketched (the explicit H_4 genus-2
instances do not depend on it). Theorem 4.2 reads "does not dominate a variety of general type" for curves as genus ≤ 1.

## Open questions

1. The exact maximum number of integer solutions of a genus-5 H_3 instance (upper bound
   from the announced count).
2. Uniform counts for H_n instances whose solution varieties are surfaces of non-general type with finitely many points.
3. Does H_3 contain a genus-2 or genus-3 curve instance?

## Credits

Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet
public); statement files alpo.ge/statements_only.tar.gz: UniformMordellCount, UniformMordellCountSharp,
UniformBombieriLang. C. L. Siegel; C. Runge; B. Mazur; L. Merel; L. Caporaso, J. Harris, B. Mazur; B. Hassett;
W. Fulton, J. Heintz; G. Castelnuovo. Builds on the repository packages ThreeProductSystemsStrata,
TwoProductSystemsDecidable, BilinearThreeLeftUnknownsUnderAnnouncedHeights, AnnouncedHeightLowerBoundsTorsionAndRanks and
BoundedFoldVersusFiniteFoldOnCurveFamilies.

Proofs: [Proof.md](Proof.md).
