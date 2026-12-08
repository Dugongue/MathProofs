# PolynomialImageDegreeSetsDecidabilityLadder

**Status: written proof, not independently audited; results marked "using announced" depend on statements announced without proof.** Partial package: the ladder below is proved at its two ends, and the middle rung (three parameters, degree 3) is open.

The repository packages PolynomialMappingDegreeSets and UnconditionalAndChiralDegreeSets show that for every n and every integer polynomial Q in the class 𝒬_n (the coefficient of y^m is divisible by the multinomial coefficient of m), the set {0} ∪ Q(Z^n) ∪ −Q(Z^n) is the mapping degree set D(M, N) of a pair of closed oriented 8-manifolds. This package asks: when is such a degree set a decidable (recursive) set of integers, as a function of the number n of parameters? Define ν_deg as the least n for which some Q ∈ 𝒬_n gives a non-recursive degree set.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For n ≤ 2, every degree set {0} ∪ ±Q(Z^n), Q ∈ 𝒬_n, is recursive, uniformly in Q and the queried degree. Witnesses satisfy log max(\|y_1\|,\|y_2\|) ≤ δ^(2^420)(log max(\|coeffs\|, \|d\|) + 1) on hyperbolic components | PROVED using announced EffectiveMordellSharp.lean / `AllDegrees.Siegel` (plus classical genus-0 algorithms) |
| 2 | The sums-of-three-cubes set S_3 = {x³ + y³ + z³ : x, y, z ∈ Z} is a mapping degree set of closed oriented 8-manifolds. Deciding membership in this degree set is exactly the sums-of-three-cubes problem | PROVED (given the cited realisation theorem); decidability OPEN |
| 3 | For n = 3: deg Q ≤ 2 recursive (known: Siegel, Grunewald–Segal); deg Q ≥ 4 with smooth leading-form curve recursive; deg 3 contains S_3 | PROVED using announced BombieriLangHeights.lean / `LogarithmicHeights.Special` with `AllDegrees.Siegel` (via ThreeUnknownEquationsDecidableOutsideDegreeThree); degree 3 OPEN |
| 4 | There is Q ∈ 𝒬_12 with non-recursive degree set {0} ∪ ±Q(Z^12); explicitly Q = c·x²(1 − P(x², z)²) with Sun's 11-unknown polynomial P for {p_k² : k ∈ K}, K the halting set, c = (deg)!. For primes p: c p² is a degree iff p² ∈ A | PROVED (unconditional, given Sun's 11-unknown theorem) |
| 5 | Hence 3 ≤ ν_deg ≤ 12; ν_deg ≤ 10 assuming Sun's 9-unknown preprint, ν_deg ≤ 6 assuming Sun–Xie (5 integer witnesses); ν_deg ≥ 4 would decide S_3 | lower bound using announced `AllDegrees.Siegel`; upper bounds as stated |

## Known versus new

KNOWN: realisation of {0} ∪ ±Q(Z^n) (earlier repository packages); Siegel and Baker–Coates; Poulakis–Voskos and Alvanos–Bilu–Poulakis (genus 0 integral points); Grunewald–Segal (quadrics); Sun (11 unknowns over Z); Putnam-type value-set tricks. That two-unknown equations over Z are decidable under the announced Siegel bound is in TwoUnknownEquationsAndMordellWeilRanks.

New: the reading of these as a decidability ladder for mapping degree sets; the three-cubes degree set; the explicit 12-parameter non-recursive degree set with a junk-free test set {p²}.

## Weakest step

Result 2 and 4 rest on the cited realisation theorem for all Q ∈ 𝒬_n (Sullivan's realisation theorem cited from memory there; the asymmetric hyperbolic manifolds read off the Belolipetsky–Lubotzky proof). Result 1 needs genus and number of places at infinity of each component to be computed, which is standard but not written out.

## Open questions

1. ν_deg = 3? Equivalently: is some three-parameter polynomial image (necessarily of degree 3 or with singular leading form, under the announced statements) non-recursive? Is S_3 recursive?
2. Degree sets that are not polynomial images (projection sets {0} ∪ ±{y_1 : P(y) = 0}): the same ladder with w witnesses is decidable for w ≤ 2 using `AllDegrees.Siegel`.
3. Asymmetric versions (Z_{≤1}) are untouched.

## Credits

Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public), files EffectiveMordellSharp.lean and BombieriLangHeights.lean. C. L. Siegel; A. Baker; J. Coates; D. Poulakis and E. Voskos; P. Alvanos, Yu. Bilu and D. Poulakis; F. Grunewald and D. Segal; Z.-W. Sun; Sun and Xie; Yu. Matiyasevich; H. Putnam; D. Sullivan; M. Belolipetsky and A. Lubotzky; Neofytidis, Sun, Tian, Wang and Wang; Costoya, Muñoz, Valverde-Morales and Viruel; C. Löh and M. Uschold.

Files: [Proof.md](Proof.md).
