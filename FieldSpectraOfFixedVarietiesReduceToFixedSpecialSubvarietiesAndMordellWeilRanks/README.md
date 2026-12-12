# Field spectra of fixed varieties reduce to fixed special subvarieties and to Mordell–Weil ranks

**Status: written proof, not independently audited.** Theorems 1–4 are PROVED (unaudited) from the confirmed statements of Alpöge et al. (Dec 2026, confirmed) and from published theorems cited by name. Whether any fixed variety has an undecidable field spectrum is OPEN.

## The question

Fixed-object universality (FixedObjectUniversalityForDecisionProblems) asks when one fixed object, with only a marking varying, has answer sets that run through every computably enumerable set. In arithmetic geometry the fixed object is a variety X over a number field k and the natural markings are:

- the **field**: Λ_X = {number fields F ⊇ k : X(F) ≠ ∅} (the field spectrum);
- the **twist**: which twists of X have a point (companion package TwistSpectraAreUniversalOverEveryNumberFieldForEveryKummerExponent);
- the **ring**: which rings of S-integers O_{F,S} carry an integral point of a fixed affine model;
- the **fibre**: which fibres of a fixed family have a point.

Which fixed objects stop being universal once the confirmed statements hold? This package answers that for the field and ring markings, and collects the answer for all four markings in one table.

## Main results

Rk_A denotes the function F ↦ rank A(F) for a fixed abelian variety A over k.

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Fixed special locus.** For X/k projective there is a finite set 𝒮(X) of fixed geometrically integral subvarieties of X_k̄, none of general type and each of positive dimension, such that for every number field F ⊇ k the set X(F) ∖ ⋃_{W ∈ 𝒮} W(F) is finite and computable from F, uniformly. Hence Λ_X is decidable relative to the field spectra Λ_W, W ∈ 𝒮(X) | PROVED (statement 25; the fixed-field form is in the earlier packages named below) |
| Thm 2 | **Genus one.** For a fixed curve C/k of genus one with Jacobian E: Λ_C ≤_T Rk_E. So Λ_C is decidable unless, for infinitely many F, Ш(E/F)[p^∞] is infinite for every prime p | PROVED (statement 31 for saturation; Cassels-style coset argument) |
| Thm 3 | **Abelian varieties.** For X ⊆ A closed, A/k abelian: Λ_X ≤_T Rk_A | PROVED (statements 20 and 31, via EffectiveMordellLangForFinitelyGeneratedGroups, Cor. 2) |
| Cor 3.1 | Surfaces of general type: Λ_X ≤_T Rk_{E_1} ⊕ ⋯ ⊕ Rk_{E_m}, where E_j are the Jacobians of the finitely many curves of geometric genus one on X. If X has no such curve, Λ_X is decidable | PROVED |
| Thm 4 | **Integral points on fixed affine curves.** For a fixed affine curve Y over O_k, the set {(F, S) : Y(O_{F,S}) ≠ ∅} (S finite) is decidable, uniformly. There is no genus-one layer here | PROVED (statement 16, effective Siegel; classical norm-form algorithms) |
| Cor 4.1 | One fixed affine variety over ℚ has a universal S-spectrum (DiophantineSetsOverSubringsOfQ, Theorem 1), and no fixed affine curve does. The least dimension of a fixed affine variety with an undecidable S-spectrum is at least 2 | PROVED (lower bound); exact value OPEN |

## The dichotomy table

"Decidable" means decidable uniformly in the marking. "≤_T Rk" means decidable relative to Mordell–Weil ranks of finitely many fixed abelian varieties along the marking. Such rank functions are computable wherever some ℓ-primary part of Ш is finite, and none of the confirmed statements bounds Ш (ClassGroupTorsionBoundsMakeEllipticRanksLittleOOfTheLogDiscriminantOverEveryNumberFieldButNoConfirmedStatementBoundsSha).

| Fixed object | Marking | Answer | Status / source |
|---|---|---|---|
| curve of genus ≥ 2 | field F; every twist; fibres of a family of such curves | decidable; also #C(F) ≤ Ack(11, g + [F:ℚ] + 5) | PROVED (statements 16, 22) |
| curve of genus 0 | field; twist | decidable (Hasse–Minkowski over F) | KNOWN |
| curve of genus 1 | field | ≤_T Rk_E | Thm 2 |
| curve of genus 1 | twist | ≤_T ranks of the twists of E | companion twist package, Thm 3 |
| elliptic curve E | field: rank E(F) > 0 | Σ⁰₁; computable where Ш[p^∞] is finite for one p | KNOWN descent (FixedFamiliesOfVarietiesAndMovingInvariants, Thm 3) |
| subvariety of an abelian variety | field; twist by [−1] | ≤_T Rk_A | Thm 3 |
| hereditarily of general type | field; every twist | decidable | PROVED (statement 25; cf. RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField, Thm 2.2) |
| surface of general type | field | ≤_T ranks of finitely many fixed E_j; decidable without genus-one curves | Cor 3.1 |
| surface of general type | twist | ≤_T ranks of twists of finitely many fixed E_j | companion twist package, Thm 3 |
| variety of general type of dim n + 1 | field | exactly as hard as fixed varieties of dim n (lift W ↦ V_W) | Thm 1 here; lift: RationalPointsOnGeneralTypeVarietiesDimensionShift, Result 2 |
| affine curve | ring O_{F,S} | decidable | Thm 4 |
| affine variety of dimension ≥ 2 | ring O_{F,S} | **universal** for a suitable fixed one | KNOWN in this repository (DiophantineSetsOverSubringsOfQ; DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing) |
| fixed-base exponential / S-unit system, linear recurrence | right sides; target value; initial values | decidable | KNOWN in this repository (FixedBaseExponentialEquationsAndPellToriDecidability Thm A; ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers; FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace) |
| exponential system with unknown bases (x^y) | right sides | **universal** | KNOWN (Davis–Putnam–Robinson; FixedBaseExponentialEquationsAndPellToriDecidability Thm B) |
| projective family with fibres of dimension ≥ 2 | fibre (e, n) | **universal** over every number field | FixedFamiliesOfVarietiesAndMovingInvariants Thm 1, with ℤ Diophantine in every number field (Bhargava–Burungale 2612.08971) |
| general projective variety | quadratic or μ_ℓ twist | **universal** over every number field | companion twist package, Thm 1 |
| general projective variety | field | OPEN; reduces to 𝒮(X) by Thm 1 | LinesOnOneFixedHypersurfaceOverAVaryingNumberFieldAreTheFixedVarietyPointProblem: CONDITIONAL on (UQ) |

**Reading.** After the confirmed statements, a fixed arithmetic object is universal only through a marking that changes its geometry (fibres), its cohomology class (twists, the base ring), or an exponent that multiplies (x^y). Under field markings every route goes through the fixed special subvarieties 𝒮(X). The only rigid layer the confirmed statements leave open is Mordell–Weil rank, that is, Ш. The exponential rows are the multiplicative form of the affine ceiling (Theorem C of FixedObjectUniversalityForDecisionProblems). Exponentiation K^× × ℤ → K^× is ℤ-bilinear. With the base fixed it is affine in the exponents and effective Subspace decides it; with both arguments unknown it is universal.

## What is new

- The field-spectrum form of the special locus (Thm 1). The fixed-field reduction and the field independence of the exceptional set are already in LangExceptionalSetOfGeneralTypeHypersurfaces (Results 2, 6) and RationalPointsOnGeneralTypeVarietiesDimensionShift (Results 1, 6). Here they are combined into one statement about a fixed X and a varying F.
- Thm 2: the field spectrum of a fixed genus-one curve is computable from the ranks of its Jacobian over the varying field. Saturation is made effective by the Lang–Silverman lower bound (statement 31).
- Thm 3: the same for subvarieties of abelian varieties.
- Thm 4 and Cor 4.1: integral points over varying rings separate dimension 1 (decidable) from dimension ≥ 2 (universal).
- The table, as the answer to "which fixed arithmetic objects stop being universal".

## Prior art

Light web search ("rational points fixed variety varying number field undecidable", "twists of curves of genus at least 2 decidable") found nothing on field spectra of fixed varieties. The genus-one coset argument is classical descent (Cassels). The field independence of exceptional sets in Lang-type statements is folklore (Lang, Bull. AMS 1986).

## Open questions

1. Is there one fixed projective X over ℚ with Λ_X undecidable? By Thm 1 and the dimension-shift lift, the question is equivalent to the same question for fixed varieties that are not of general type. It cannot be answered by curves (Thms 2, 4), unless Ш is infinite at every prime for infinitely many fields.
2. Is the least dimension of a fixed affine variety over ℤ with an undecidable ℤ_S-spectrum equal to 2?
3. For a fixed elliptic curve E/ℚ, is Rk_E computable on all quadratic fields? This is the remaining rigid cell of the table.

## Credits

L. Alpöge et al. (Dec 2026, confirmed), statements 16, 20, 22, 25, 31. M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). G. Faltings; S. Lang; J. W. S. Cassels (descent); K. Ueno and Y. Kawamata (special loci of subvarieties of abelian varieties); Hasse–Minkowski. Repository packages named above.
