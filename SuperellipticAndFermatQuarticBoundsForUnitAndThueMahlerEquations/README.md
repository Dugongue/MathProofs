# SuperellipticAndFermatQuarticBoundsForUnitAndThueMahlerEquations

**Status: written proof, not independently audited. Partial package: the work was stopped early. Results labelled "using announced" rest on theorems announced by L. Alpöge and collaborator in December 2026, whose full proofs are not yet public.**

The file EffectiveMordellSharp.lean contains two explicit height bounds, `CurveHeights.Superelliptic` and `CurveHeights.SmoothPlane`. Their constants are far smaller than those of the all-degrees plane-model bound (exponent 2·10^8·d instead of 2^420). This package does three things:
- it reads off exactly which curves these two bounds cover;
- it applies them to unit equations in finitely generated groups and to Thue–Mahler equations;
- it shows that no Mordell-family statement reaches the Euclidean powerful-value cells, type (2, 2) included.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Fidelity. `Superelliptic` covers s^N = f(t) with f squarefree and deg f ≡ 0 or −1 mod N. Inside this class its side condition (∃a: 3 ≤ a(N−1), deg f ∈ {aN, aN−1}) is equivalent to genus ≥ 2. Curves with unequal ramification exponents are not covered: for example s³ = (quartic) has genus 3 but is outside the class. `SmoothPlane` contains every twisted Fermat curve aX^N + bY^N = cZ^N with N ≥ 4 and abc ≠ 0. | PROVED (reading of the Lean statement; Riemann–Hurwitz) |
| 2 | **Unit equations, explicit and linear in the generators.** Let K be a number field of degree d, let Γ = ⟨ζ, γ_1, …, γ_r⟩ ⊂ K^* with ζ a root of unity, and let a, b ∈ K^*. Every solution of ax + by = 1 with x, y ∈ Γ satisfies h(x), h(y) ≤ 4A(1 + h(a) + h(b) + 6Σh(γ_i) + log\|D_K\|) + 4B + 3Σh(γ_i), where A = (60d)^(2·10^8·d) and B = (60d)^(4·10^15·d) | PROVED using announced `SmoothPlane` (Fermat quartic twists) |
| 2' | Over Q: if a + b = c with a, b, c coprime and all prime factors in S, and P = ∏_{p∈S} p, then log max(\|a\|, \|b\|, \|c\|) ≤ 4·60^(2·10^8)·(1 + 6 log P) + 4·60^(4·10^15) + 3 log P. The announced abc has a better slope (1 + ε) but an additive constant of tower size (tower(3, 90) for ε = 1). The announced Siegel bound has slope and constant 3^(2^420). So this bound is the best of the three until log P reaches a tower-sized threshold | PROVED using announced `SmoothPlane`; comparison by reading the statements |
| 3 | **Number of solutions.** With Γ of rank r, the equation x + y = 1 has at most 10^(r+1)·ack(11, d + 7) solutions in Γ × Γ, by covers x = αu², 1 − x = βv⁵ of genus 2. The pair (2, 5) has the least product pq among hyperbolic pairs (1/p + 1/q + 1/lcm(p, q) < 1), so base 10 is optimal for this cover method. Beukers–Schlickewei give 2^(16(r+1)), which is uniform in K. Our base 10 is smaller, but the factor depends on d | PROVED using announced `UniformMordellCountSharp.Count` |
| 4 | **Thue–Mahler with superelliptic constants.** Let F ∈ Z[x, y] be a form of degree r ≥ 4 with nonzero discriminant. Every solution of F(x, y) = ±m·p_1^(z_1)⋯p_s^(z_s) with gcd(x, y) = 1 and y ≠ 0 satisfies log max(\|x\|, \|y\|) ≤ A_r(1 + h_U(F) + (r+1)(log\|m\| + (r−1)Σ log p_i)) + B_r, where A_r = (15(r+1))^(2·10^8) and B_r = (15(r+1))^(4·10^15). The same bound holds for F(x, y) = c·z^r with z ∈ Z free (an effective Darmon–Granville bound for exponent r), with log\|m\| + (r−1)Σ log p replaced by h(c) | PROVED using announced `Superelliptic` |
| 5 | **Euclidean cells are Mordell-blind.** Take an orbifold-étale cover Y of a Euclidean orbifold, for example the affine type (2, 2), or the projective types (2,2,2,2), (3,3,3), (2,4,4), (2,3,6). Then χ(Y) = 0, so Y is genus 1 compact or genus 0 with two punctures, and 2g + n > 2 fails. No hypothesis of Plane, Superelliptic, SmoothPlane, Siegel or the uniform counts is ever met. The Darmon versions reduce to ranks of twist families (genus 1) or to Pell conics (genus 0). | PROVED (elementary) |
| 6 | **Campana slope barrier; type (2, 2).** The powerful values F(t) = A²B³ (B squarefree) are the union over B of the twists s² = B·F(t). For a bound h(t) ≤ λ·h(twist) + C on such a family, finiteness follows only if λ·(deg F)/3 < 1. Superelliptic and SmoothPlane have λ ≥ (15(r+1))^(2·10^8), so they give nothing for Campana (m-full) problems. For quadratic F every twist is a Pell conic (g = 0, n = 2). So type (2, 2) remains exactly the Pell-family residue of the companion packages; the effective Mordell family does not move it | PROVED (elementary); decidability of type (2, 2) OPEN |

## Known versus new

KNOWN: Baker-type effective bounds for unit equations and Thue–Mahler equations, which are exponential in the rank, with a product of generator heights (Győry–Yu, Evertse–Győry); Beukers–Schlickewei counts; Darmon–Granville finiteness for generalised Fermat and perfect powers of binary forms (ineffective). Also from this series: Thue–Mahler in NP via the announced Siegel bound (IntegralPointsThueMahlerAndTwoUnknownComplexity) and the Pell-family residue of type (2, 2) (PowerfulPolynomialValuesDecidabilityBoundary, PowerfulValuesOfQuadraticsAndPellSeeds).

New here: the exact range of `Superelliptic`; the Fermat-quartic route, which gives bounds linear in Σh(γ_i) with double-exponential constants; the base-10 count; the comparison with the announced abc and Siegel constants; the χ = 0 blindness statement and the slope barrier.

## Weakest step

Result 3 needs smooth projective genus-2 models of u² = (1 − βv⁵)/α. Points at infinity are counted too, which only weakens the bound. We did not check whether the count could also be made uniform in d by the announced `Model` clause. Result 2' compares only the stated constants, not the optimal ε in the abc statement. A literature check on base-10-type counts was not done.

## Open questions

1. Type (2, 2): decidability of powerful values of quadratics (Conjecture LG of the companion package).
2. Can a count independent of d be obtained (Beukers–Schlickewei shape) with base < 2^16?
3. Cyclic covers with unequal ramification exponents: is there a superelliptic-quality constant for them?

## Credits

L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public): EffectiveMordellSharp.lean (`Superelliptic`, `SmoothPlane`, `AllDegrees.Siegel`), UniformMordellCountSharp.lean (`Count`), AbcInequalityRationals.lean. A. Thue; K. Mahler; A. Baker; K. Győry and K. Yu; J.-H. Evertse; F. Beukers and H. P. Schlickewei; H. Darmon and A. Granville; F. Campana. See [Proof.md](Proof.md).
