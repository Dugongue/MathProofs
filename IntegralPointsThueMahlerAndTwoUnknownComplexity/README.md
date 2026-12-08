# IntegralPointsThueMahlerAndTwoUnknownComplexity

**Status: written proof, not independently audited. Results labelled "using announced" rest on theorems announced by L. Alpöge and collaborator in December 2026, whose full proofs are not yet public.**

The announced effective Siegel theorem `AllDegrees.Siegel` (file EffectiveMordellSharp.lean; Alpöge and collaborator, announced December 2026, x.com/__alpoge__/status/2130080183470411888, full proof not yet public) bounds every S-integral point of an affine plane curve G(x, y) = 0 over a number field K. The curve may have any genus g, with n places at infinity, provided 2g + n > 2. The bound is

    h(P_j) ≤ δ^(2^420) · ( H + (Σ_{𝔭∈S} log N𝔭)/d + log|D_K|/d + (1 + log d)^(2^55) ).

Like its rational-point companion (see RationalPointsOnHigherGenusCurvesInNP), this bound is polynomial in all inputs jointly. Here we read off complexity classes for integral points, for Thue and Thue–Mahler equations, and for two-unknown Diophantine equations over Z and N.

Key structural fact (elementary). Every component of an affine plane curve has at least one place at infinity (n ≥ 1). So 2g + n > 2 fails only for **genus 0 with n ∈ {1, 2}**. Every component of genus ≥ 1 is covered by `Siegel`.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | INT_hyp(O_{K,S}) ∈ NP, uniformly in (K, S, G), with O_{K,S} = O_K[1/N] and N given in binary (S = all primes above N). INT_hyp(O_{K,S}) is the promise problem: does G have an S-integral zero, given that every absolutely irreducible component of {G = 0} defined over K has 2g + n > 2? | PROVED using announced `AllDegrees.Siegel` |
| 2 | **Thue equations are in NP.** Take F ∈ Z[x, y] a binary form of degree r ≥ 3 with nonzero discriminant, and m ≠ 0. Every integer solution of F(x, y) = m has log max(\|x\|, \|y\|) ≤ r^(2^420)·(log max(H(F), \|m\|) + 1). Known Baker-type bounds are exponential in log H(F), so they give exponentially long witnesses | PROVED using announced `AllDegrees.Siegel`; NP membership not found in the literature |
| 3 | **Thue–Mahler equations are in NP.** Consider F(x, y) = m·p_1^(z_1)⋯p_s^(z_s) with gcd(x, y) = 1 and z_i ≥ 0, where F, m and the primes p_i are all part of the input. Every solution has log max(\|x\|, \|y\|) ≤ 2r^(2^420)·(h(F) + log\|m\| + r·Σ log p_i + 1) | PROVED using announced `AllDegrees.Siegel` |
| 4 | **Explicit Lang–Hall bound.** Every integral point on y² = x³ + ax + b (with 4a³ + 27b² ≠ 0) has \|x\| ≤ (e·max(1, \|a\|, \|b\|))^(3^(2^420)). In particular y² = x³ + k gives \|x\| ≤ (e\|k\|)^(3^(2^420)). Hall's examples show that the exponent must be at least 2 | PROVED using announced `AllDegrees.Siegel`; the qualitative form "abc ⇒ weak Hall" is a KNOWN-IMPLICATION |
| 5 | **D_2(N) is NP-complete** on the class 𝒞 of two-unknown equations each of whose Q-irreducible factors has degree ≤ 2 or has only hyperbolic (2g + n > 2) or non-Q-rational absolutely irreducible components. Over Z, the same class is in NP | NP-hardness KNOWN (Manders–Adleman 1978); degree ≤ 2 membership KNOWN (Lagarias 1979); hyperbolic membership PROVED using announced `AllDegrees.Siegel` |
| 6 | Outside 𝒞, two-unknown equations over Z and N only meet components of genus 0 with one or two places at infinity and degree ≥ 3. With one place at infinity: NP (sketch, polynomial parametrisation). With two places (Pell type): decidable (KNOWN). NP membership there needs compact certificates and is OPEN here | sketch / OPEN |
| 7 | Complexity ladder by number of unknowns over N: 1 unknown in P; 2 unknowns NP-hard, and NP-complete on 𝒞; ν(N) ≤ 9 undecidable (Matiyasevich). The decidability of the range 3 to 8 is unchanged | assembled; see 5 |

## Known versus new

KNOWN: Siegel's finiteness theorem; Baker; Bugeaud–Győry (explicit bounds for Thue and Thue–Mahler, exponential in the heights); Aubry–Poulakis (polynomial bounds for Thue only when a root generates a CM field; they note that only exponential-type bounds are available otherwise); Manders–Adleman (∃x, y ∈ N: αx² + βy = γ is NP-complete); Lagarias (binary quadratic Diophantine equations over N: in NP via Shanks-infrastructure certificates); Hall's conjecture and the classical implication from abc. Earlier packages in this series: TwoUnknownEquationsAndMordellWeilRanks (decidability of D_2(Z), D_2(N) from the same announcement), RationalPointsOnHigherGenusCurvesInNP.

New here: Results 1–3 and 5 (NP membership; we found no prior NP statement for Thue or Thue–Mahler equations), and the explicit exponent in 4.

## Weakest step

The factor-height step for reducible G (Gelfond's inequality and an arithmetic Bézout bound; quoted, not re-derived), shared with RationalPointsOnHigherGenusCurvesInNP. For Results 2–4 the curve is a single smooth plane curve and this step is not used. For those results the only input beyond elementary estimates is the announced `AllDegrees.Siegel`.

## Open questions

1. Is NP-hardness possible inside the hyperbolic stratum? The Manders–Adleman instances are parabolas (genus 0, n = 1). Over Z, is D_2(Z) NP-hard at all?
2. Pell-type genus-0 components of degree ≥ 3 with two conjugate places at infinity: do Lagarias-type compact certificates extend from conics to these models?
3. Is the Thue problem in coNP, i.e. are there short certificates of unsolvability?

## Credits

L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public), file EffectiveMordellSharp.lean (`AllDegrees.Siegel`, `Type'`). C. L. Siegel; A. Thue; K. Mahler; A. Baker; Y. Bugeaud and K. Győry; Y. Aubry and D. Poulakis; K. Manders and L. Adleman; J. C. Lagarias; D. Shanks; M. Hall; S. Lang; N. Elkies; A. O. Gelfond; P. Philippon; Yu. Matiyasevich.
