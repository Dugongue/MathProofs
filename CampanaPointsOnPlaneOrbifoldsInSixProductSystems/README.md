# CampanaPointsOnPlaneOrbifoldsInSixProductSystems

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

On 7 December 2026, L. Alpöge and a coauthor released, without proofs, Lean statements that include an explicit Vojta inequality with a **truncated counting function** (VojtaConjecture.lean, `vojtaExplicit`). The exceptional set in that statement is explicit, and the constants are towers of exponentials.

On integral points the truncation is vacuous. Its new content is about Campana points: points where a divisor is met only to high order. This package isolates the first place where that content decides Diophantine problems that the announced abc (through orbifold Mordell on curves) and the announced log Lang–Vojta statements do not reach. The problems in question are two-dimensional orbifold bases, realised inside product systems with six product constraints.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | On S-integral points the truncated counting function is O(1), so the truncated inequality reduces to log Lang–Vojta; truncation matters only for Campana conditions | PROVED |
| 1.2 | **Effective Campana degeneracy:** for a smooth projective X/Q, a normal-crossings D = ΣD_i, and Δ = Σ(1 − 1/m_i)D_i with K_X + Δ big, the Campana points off an explicit proper closed Z have explicitly bounded height | CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`). The qualitative form is KNOWN-IMPLICATION (Abramovich–Várilly-Alvarado, arXiv:1608.05651, Cor. 3.3) |
| 2.1 | **Plane curves.** Let F ∈ Z[a, b] have degree δ, a smooth affine curve, and a squarefree leading form, and suppose δ(1 − 1/m) > 2. Then the (a, b) ∈ Z² with F(a, b) nonzero and m-full lie in an explicit curve Z_F or have explicitly bounded height. Cases: cubics with 4-full values, quartics with 3-full values, quintics with powerful values. Reducible F (e.g. ab(a + b + 1)) are allowed | CONDITIONAL on `vojtaExplicit` |
| 3.1 | ℓ_1ℓ_2ℓ_3 + ℓ_0 = c⁴d⁵ is an H_6 instance: ℓ_1ℓ_2 = P, Pℓ_3 = Q, cd = e, e² = E, E² = E', E'd = Q + ℓ_0 | PROVED |
| 3.2 | **Decision procedure.** All solutions of F(a, b) = c⁴d⁵ (cubic F as in 2.1, congruences allowed) are computable relative to one oracle: the Euclidean (2, 2) problem for one unknown. That oracle would be decidable under the local–global conjecture of PowerfulValuesOfQuadraticsAndPellSeeds | CONDITIONAL on `vojtaExplicit`, plus announced effective Siegel (EffectiveMordellSharp.lean or AbcInequalityRationals.lean) and effective Orbifold Mordell (AbcInequalityFields.lean) on the curves of Z_F |
| 4.1 | U_F = {F(a, b) = c⁴d⁵} has κ̄ ≤ 2 < 3, so log Lang–Vojta does not apply. This holds although U_F has degree 9 in A⁴: the degree criterion for log general type needs smoothness at infinity | PROVED |
| 4.2 | Every general-type orbifold fibration of U_F over a curve factors through (a, b). No polynomial pencil gives a general-type base (Riemann–Hurwitz plus a factoring argument). Pencils with no fibre at infinity reduce to finitely many identity types of degree ≤ 42, not traced | (a), (b) PROVED; (c) OPEN |
| 4.3 | Product counts: abc first essential at 5 products (companion package); truncated Vojta in dimension two first essential at **≤ 6**. Six is optimal among the gadgets (cd)^m·d with curves built from products of affine forms | PROVED (counting) |
| 6 | m*(H): 3 ≤ m* ≤ 99, unchanged. ν(Z): the conditional residue shrinks from "not log general type" to "not log general type and not fibred over a general-type Campana orbifold of any dimension"; the bounds do not move. No conflict with undecidability | CONDITIONAL / consistency PROVED |

## Known versus new

Known:
- Vojta's truncated conjecture implies Campana's orbifold conjecture for normal-crossings orbifolds (Vojta; Abramovich–Várilly-Alvarado);
- Campana's orbifold bases;
- Siegel, Baker, Baker–Coates;
- the Mason–Stothers inequality;
- Iitaka's easy addition.

New, as far as we found:
- effectivity of the Campana degeneracy from the announced constants, with the explicit Lean exceptional set;
- the plane-curve theorem with the exact numerical boundary δ(1 − 1/m) > 2;
- the recursion through the exceptional curves, ending in a single Euclidean residue;
- the six-product realisation;
- the proof that polynomial pencils give no general-type base, so the truncated inequality is used essentially;
- the observation that the degree criterion for log general type fails without smoothness at infinity.

## Weakest step

1. The modulus N of the Weil functions is asserted to exist in the Lean statement. Computing it (effective Nullstellensatz on chart transitions) is standard but not written out.
2. Proposition 4.2(c): pencils with no fibre supported at infinity. This affects only the claim that abc alone does not decide U_F, not the decision procedure.
3. The recursion uses cited conditional inputs (effective Siegel, effective Orbifold Mordell) on the curves of Z_F. Z_F is explicit but enormous: a union of all curves of tower-exponential degree and height.

## Open questions

1. Is there a 5-product instance where the truncated inequality is essential?
2. Finish the identity list of 4.2(c), or find a general F for which some pencil without a fibre at infinity has a general-type base.
3. Unconditionally: are the 4-full values of a smooth cubic F(a, b) confined to finitely many curves plus a finite set?
4. Higher dimension: three-dimensional Campana bases (F(a, b, c) = (de)^m e with δ(1 − 1/m) > 3, e.g. a quartic F with m ≥ 5) give decidable classes by the same argument. What is their product cost, and does the recursion through surfaces in Z close?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. D. Abramovich and A. Várilly-Alvarado; P. Vojta; F. Campana; S. Iitaka; C. L. Siegel; A. Baker and J. Coates; R. C. Mason and W. W. Stothers. Companion packages: EffectiveOrbifoldMordellAndNonSpecialSurfaces, OrbifoldFibrationsOfThreeProductSurfaces, PowerfulPellCoordinatesInProductSystems, PowerfulValuesOfQuadraticsAndPellSeeds, PowerfulPolynomialValuesDecidabilityBoundary, IntegralPointsInManyUnknownsUnderAnnouncedLangVojta, TruncatedVojtaOnLogCalabiYauProductStrata.

Full proofs: [Proof.md](Proof.md).
