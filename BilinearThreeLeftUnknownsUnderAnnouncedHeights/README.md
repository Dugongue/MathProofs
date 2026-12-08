# BilinearThreeLeftUnknownsUnderAnnouncedHeights

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

This package collides the announced effective Mordell and effective Lang–Vojta statements of L. Alpöge and a coauthor (Lean statements released 7 December 2026, no proofs) with two decidability frontiers over Z treated in earlier packages:

- the bilinear problem with three left unknowns, BLIN_3 (package BilinearThreeLeftUnknowns, which reduced BLIN_3 to a curve oracle CURVE plus a log-rational-surface oracle LOGRAT);
- linear systems with three product constraints, H_3 (packages ThreeProductSystemsStrata and ThreeProductGenusOneCurves), together with the product-count thresholds 3 ≤ m* ≤ 99 and the counts 107 and 214.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The curve oracle CURVE of BilinearThreeLeftUnknowns (rational points of a curve with S-integrality along a divisor and clopen local conditions at finitely many primes) is decidable relative to RANK(Q), in every genus, including the earlier residual case "isolating rank-drop points" | CONDITIONAL on EffectiveMordell.lean / `Plane` |
| 2 | The genus-one, empty-boundary case of CURVE is ≤_T RANK(Q). This replaces the earlier hypothesis "Stoll's Main Conjecture in genus one" (trivial divisible part of Sha) by the weaker "ranks are computable" | PROVED relative to RANK (unconditional) |
| 3 | LOGRAT restricted to log surfaces of log general type (κ̄ = 2) is ≤_T CURVE. Through the exceptional curves it is ≤_T RANK(Q), and only complete genus-one curves inside the open surface need the oracle | CONDITIONAL on BombieriLangHeights.lean / `LogarithmicHeights.Special` |
| 4 | Hence BLIN_3 ≤_T LOGRAT_{κ̄ ≤ 1} ⊕ RANK(Q), assuming the log Kodaira dimension of the main-stratum surface is computable (otherwise as a promise on κ̄). The irreducible core of BLIN_3 is exactly the κ̄ ∈ {0, 1} log surfaces (three cubes, Markoff-type, blow-up strata), plus κ̄ = −∞ as before | CONDITIONAL on `Plane` and `LogarithmicHeights.Special` |
| 5 | H_3: every residual stratum (pairs of quadrics in ≤ 6 unknowns, product × Pell, split rank-4 quadrics) is a curve already decidable unconditionally, or a log-special variety (κ̄ ≤ 1) on which the announced statements are vacuous. H_3 is not moved, and m* ≥ 4 is not reached | PROVED (comparison); KILLED as a target |
| 6 | The thresholds 3 ≤ m* ≤ 99, 107, 214 and the unknown bound 11 are consistent with all announced statements. Any announced bound that applied to them would have to apply to log-special varieties, which none does | PROVED (comparison) |

## Known versus new

KNOWN: Baker–Coates and Coates (integral points of genus 0, 1 with boundary, Thue–Mahler); Hasse–Minkowski; Stoll 2007 (Main Conjecture and decidability with local conditions); Siksek (saturation); Hurwitz and Ghosh–Sarnak (Markoff); Colliot-Thélène–Wittenberg (three cubes). The earlier project packages are cited by name.

New: Results 1–4 (the conditional collapse of the curve oracle and of the κ̄ = 2 surface oracle, and the identification of the remaining core) and Result 5 (the H_3 strata carry no log-general-type piece).

## Weakest step

- Result 4 needs either a computable log Kodaira dimension for the explicit log surfaces of BilinearThreeLeftUnknowns, or must be read as a promise.
- Result 5 computes κ̄ by adjunction for smooth or normal members of pencils of quadrics; the degenerate members (cones, non-normal) are argued to be ruled, but not every degenerate case was checked.

## Open questions

1. Is RANK(Q) ≤_T BLIN_3? (The earlier partial converse realises rational points with bounded G-values, not bare rational points on genus-one curves.)
2. κ̄ ∈ {0, 1} log surfaces over Z: three cubes; product × Pell; is there any decision method beyond Vieta descent (Markoff)?
3. H_3 and m* ≥ 4: untouched by the announcement.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (files EffectiveMordell.lean, BombieriLangHeights.lean). A. Baker; J. Coates; Y. Bugeaud; K. Győry; M. Stoll; S. Siksek; A. Hurwitz; A. Ghosh and P. Sarnak; D. Loughran and V. Mitankin; J.-L. Colliot-Thélène and O. Wittenberg; A. Booker and A. Sutherland; Z.-W. Sun.
