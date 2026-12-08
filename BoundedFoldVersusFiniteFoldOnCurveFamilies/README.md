# BoundedFoldVersusFiniteFoldOnCurveFamilies

**Status: written proof, not independently audited. Results marked "announced" use statements announced by Alpöge and
collaborator (December 2026), whose full proof is not yet public; they are treated as proved here, and each result
names the statements it uses.**

A Diophantine family P(a; x) = 0 (integer parameters a, unknowns x) is *finite-fold* if every fibre has finitely many
solutions and *bounded-fold* if the fibre counts are uniformly bounded. This package compares the two on curve
families (every complex fibre of dimension ≤ 1), over Z and over Q, and shows that the announced uniform Mordell count
is exactly what separates the two rings.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Over Z, on curve families, bounded-fold is Σ₂-complete, even on finite-fold families with one equation, two unknowns and genus-0 fibres (gadget (xy − μ)² + s² with μ = 2^n gated by n ∈ W_e); "fold = ∞" is Π₂-complete | PROVED, unconditional |
| 2.1 | Explicit accounting: a finite fibre over a number field of degree σ, with m unknowns and degree ≤ d, has ≤ N(d, m, σ) points (computable), given uniform counts in genus ≥ 2 | PROVED (Bézout, Castelnuovo, Mazur/Merel) |
| 2.2 | Over Q (and over each number field, uniformly in the degree), on curve families: finite-fold ⟺ bounded-fold ⟺ fold ≤ N(d, m); both Π₁-complete; "fold = ∞" Σ₁-complete | PROVED using the announced UniformMordellCount.Statement (or UniformMordellCountSharp.Count) |
| 2.3 | Unconditionally over Q: finite-fold Π₁-complete, bounded-fold in Σ₂ and Π₁-hard; and "bounded-fold = finite-fold on all curve families over Q" is EQUIVALENT to the weak uniformity conjecture over Q | PROVED, unconditional |
| 3.1 | Table by genus: finite counts are bounded over Q in every genus (genus 0, 1 unconditionally); over Z they are unbounded in genus 0 and 1 and bounded in genus ≥ 2 | PROVED (genus ≥ 2 row using the announced count) |
| 3.3 | Genus-1 family over Z, finite-fold but not bounded-fold: y² = x³ − 2c⁶ (non-minimal models of a rank-1 curve) | PROVED, unconditional |
| 4.1 | The announced count is equivalent to a Π₁ sentence: if false, a finite counterexample exists | PROVED (observation) |
| 4.3 | The announced `Model` part gives the Caporaso–Harris–Mazur strong uniformity up to F-isomorphism (finitely many curves of genus g over F with > ack(18, g + 5) points, computable list); CHM's own argument from Lang's conjecture yields it only up to Q̄-isomorphism (their 2021/2022 correction) | PROVED using the announced UniformMordellCountSharp.Model and EffectiveMordell `Plane` |

## Known versus new

Known: DPRM; Matiyasevich's exponential definition; Mazur, Merel; Faltings; the Caporaso–Harris–Mazur theory of
uniformity (implications from Lang's conjecture, and its 2021/2022 correction); Matiyasevich's finite-fold question.
New here, as far as we found: the Σ₂-completeness of bounded-fold on curve families over Z, the collapse on curve
families over Q with the explicit fold bound, the unconditional equivalence of "bounded-fold = finite-fold over Q"
with weak uniformity, and the genus table. All arguments are elementary given the inputs.

Reverse direction: the known Σ₂-hardness lives over Z in genus 0 and 1, where the announced count says nothing; a
Σ₂-hardness proof over Q would refute the count. No tension found.

## Weakest step

The accounting Lemma 2.1 (refined Bézout for arbitrary systems, the singular-point count via generic projection,
Castelnuovo). Constants are crude; only computability of N(d, m) is used. In 2.3, constructibility of the genus-g locus
of plane curves is cited as standard.

## Open questions

1. Bounded-fold over Q for families with fibres of dimension 2: points on surfaces with finitely many rational points
   lying on special subvarieties (K3, abelian surfaces of rank 0) are not covered.
2. Over Z, bounded-fold restricted to families whose fibres have all components of genus ≥ 2 is trivially true by
   2.2; is the exact fold of such families computable (not only from 0′)?
3. Over O_K with infinitely many units the genus-0 gadget has infinite fibres; what is the level of bounded-fold there?

## Credits

Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet
public); statement files alpo.ge/statements_only.tar.gz: UniformMordellCount, UniformMordellCountSharp, EffectiveMordell.
M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; B. Mazur; L. Merel, J. Oesterlé, P. Parent; G. Faltings;
L. Caporaso, J. Harris, B. Mazur (JAMS 1997; corrections, Tunis. J. Math. 2022); C. L. Siegel; W. Fulton, J. Heintz
(Bézout inequalities); G. Castelnuovo. Builds on the repository packages SolutionCountLadderOnCurveFibres and
AnnouncedHeightLowerBoundsTorsionAndRanks.

Proofs: [Proof.md](Proof.md).
