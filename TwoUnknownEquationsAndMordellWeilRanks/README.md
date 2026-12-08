# TwoUnknownEquationsAndMordellWeilRanks

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

On 7 December 2026 L. Alpöge and a coauthor released Lean statements (no proofs; every file ends in `sorry`) of, among others, an effective Mordell theorem with explicit height bounds over every number field, and an effective Siegel theorem for S-integral points on every affine curve with 2g + n > 2. This package works out what those statements do to Hilbert's tenth problem for **one equation (or a system) in two unknowns** over a number field K, over its rings of S-integers, and over Z and N.

## Results

Notation. D_2(R): given f ∈ R[x, y] (or finitely many), decide whether f = 0 has a solution in R². RANK(K): given an elliptic curve E/K, compute rank E(K). MW(K): given E/K, compute generators of E(K). G1(K): given a smooth projective genus-one curve C/K (by equations), decide C(K) ≠ ∅. G1aff(K): given an absolutely irreducible f ∈ K[x, y] whose curve has geometric genus one, decide whether f has a zero in K².

| # | Statement | Status |
|---|---|---|
| 1 | Systems in two unknowns over a number field K (and over O_S) reduce to single equations in the same two unknowns | PROVED (elementary) |
| 2 | RANK(K) ≤_T D_2(K): a decision procedure for two-unknown equations over K computes Mordell–Weil ranks over K | PROVED, unconditional (2-descent; not found in the literature we searched) |
| 3 | RANK(K) ≡_T MW(K) ≡_T G1(K) ≡_T G1aff(K) | PROVED, unconditional (assembled from KNOWN descent and saturation) |
| 4 | D_2(K) ≤_T G1aff(K) | CONDITIONAL on the announced statement EffectiveMordell.lean / `Statement` (parts `Plane` and `PlaneGenus`) |
| 5 | Hence D_2(K) ≡_T RANK(K) for every number field K, uniformly in K: equations in two unknowns over K are decidable **exactly when** Mordell–Weil ranks over K are computable | CONDITIONAL on EffectiveMordell.lean |
| 6 | D_2(K) is decidable if, for every elliptic curve E/K, Sha(E/K)[p^∞] is finite for some prime p | CONDITIONAL on EffectiveMordell.lean + finiteness hypothesis; the Sha half is KNOWN-IMPLICATION |
| 7 | D_2(O_{K,S}) is decidable, uniformly in (K, S, f); all S-integral solutions are computable when finite | CONDITIONAL on EffectiveMordellSharp.lean / `AllDegrees.Siegel` (equivalently on `Plane`, via Chevalley–Weil); the implication "effective Siegel ⇒ D_2(Z) decidable" is KNOWN-IMPLICATION |
| 8 | D_2(N) decidable; hence the least number of unknowns for undecidable H10 satisfies 3 ≤ ν(Z) ≤ 11 and 3 ≤ ν(N) ≤ 9 | CONDITIONAL on AllDegrees.Siegel; upper bounds KNOWN (Sun 2021; Matiyasevich) |
| 9 | Reverse direction: no announced statement settles RANK; the announced curve statements are consistent with, and do not exceed, the known implications from explicit abc; Siegel follows from Plane | PROVED (comparison) |

## Known versus new

KNOWN and cited: Siegel; Baker, Coates, Baker–Coates (genus 0, 1 integral points); Poulakis–Voskos and Alvanos–Bilu–Poulakis (genus 0 integral points); Hasse–Minkowski and Hilbert–Hurwitz (genus 0 rational points); Cassels and the 2-descent literature (Birch–Swinnerton-Dyer, Cremona, Simon); explicit n-descent (Cremona–Fisher–O'Neil–Simon–Stoll); effective saturation (Siksek); Elkies (abc ⇒ Mordell) and Surroca (abc ⇒ effective Siegel); Chevalley–Weil; Z.-W. Sun (11 unknowns over Z); Matiyasevich (9 unknowns over N).

Not found in the literature we searched: Result 2 (RANK ≤_T D_2, unconditional) and the resulting exact equivalence 5. Both are elementary and may be folklore.

## Weakest step

Result 3, direction G1 ≤_T MW: it uses that an everywhere locally soluble genus-one curve of period n has a K-rational divisor of degree n (period = index for elements of Sha) and that equality of explicit n-coverings in H¹(K, E[n]) is decidable. Both are standard but quoted, not re-proved. Result 4 relies on the announced `Plane` covering every K-point of the affine model, including singular points (as the Lean statement literally asserts).

## Open questions

1. Is RANK(Q) computable (unconditionally)? By 5 this is now, conditionally on the announcement, the only obstruction to D_2(Q).
2. Does D_2(Z) decidability imply effective Siegel unconditionally? (Unchanged; the announcement makes both true at once and so says nothing about the implication.)
3. Three unknowns over Z: x³ + y³ + z³ = k is not reached by any announced curve or general-type statement (the surface has log Kodaira dimension 0).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (files EffectiveMordell.lean, EffectiveMordellSharp.lean, MordellPlaneCurves.lean). C. L. Siegel; A. Baker; J. Coates; D. Poulakis; E. Voskos; P. Alvanos; Yu. Bilu; J. W. S. Cassels; B. J. Birch and H. P. F. Swinnerton-Dyer; J. Cremona; T. Fisher; C. O'Neil; D. Simon; M. Stoll; S. Siksek; N. Elkies; M. Surroca; C. Chevalley and A. Weil; Z.-W. Sun; Yu. Matiyasevich; H. Hasse; H. Minkowski; D. Hilbert and A. Hurwitz.
