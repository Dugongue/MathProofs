# Twist spectra are universal over every number field for every Kummer exponent

**Status: written proof, not independently audited.** Theorems 1–2 are PROVED (unaudited) from Poonen (arXiv 0712.1782, Theorem 1.3, as used in TwistUniversalityAndTheLocalGlobalGap), Bhargava–Burungale (arXiv 2612.08971) with abc over number fields (Alpöge et al., Dec 2026, confirmed, statements 5/6), and functorial resolution. Theorem 3 is PROVED (unaudited) from statements 16, 25 and 31.

## Summary

TwistUniversalityAndTheLocalGlobalGap showed, over ℚ and over totally real fields, that one fixed smooth projective variety can have a universal **twist spectrum**: deciding which quadratic twists have a rational point is as hard as the halting problem, although all twists are isomorphic over ℚ̄. Its open questions asked about other number fields, other twisting groups, curves of genus ≥ 2, and surfaces.

**Theorem 1 (every field, every exponent).** Let k be any number field and ℓ ≥ 2. For every c.e. set W ⊆ ℕ there is a smooth projective X over k with an action of the group scheme μ_ℓ, computable from an index of W, such that for the twist X^{(d)} of X by the Kummer class of d ∈ k^×/k^{×ℓ} = H¹(k, μ_ℓ):

  X^{(q_n)}(k) ≠ ∅ ⟺ n ∈ W,

where q_n is the n-th rational prime unramified in k. All X^{(d)} become isomorphic over k(d^{1/ℓ}). For ℓ = 2 this is quadratic-twist universality over every number field. When ζ_ℓ ∈ k, μ_ℓ ≅ ℤ/ℓ is constant, so this gives twists by cyclic extensions of odd prime degree.

**Theorem 2 (local–global gap, every field).** For each such family the locally soluble set Loc = {d : X^{(d)}(k_v) ≠ ∅ for all v} is decidable. The gap Loc ∖ Glob is Π⁰₁, and if W is undecidable it is not c.e. and is infinite.

**Theorem 3 (the rigid side).** Let X/k be projective and G a finite group of automorphisms used for twisting.
- (a) If X is a curve of genus ≥ 2, the point problem for **all** twists of X (all of H¹(k, Aut X)) is decidable, uniformly in the cocycle.
- (b) If X is hereditarily of general type, the same holds.
- (c) If X is a surface of general type, the twist spectrum of X is decidable relative to the Mordell–Weil ranks of the twists, by H¹(k, Aut E_j), of finitely many fixed elliptic curves E_j/k. It is decidable outright if X contains no curve of geometric genus one.

So a universal twist spectrum on a surface of general type would force, for infinitely many twists of one fixed elliptic curve, Ш[p^∞] to be infinite at every prime p (FixedFamiliesOfVarietiesAndMovingInvariants, Theorem 3).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | μ_ℓ-twist universality of one fixed smooth projective X over every number field k, every ℓ ≥ 2 | PROVED (unaudited) |
| 1′ | Affine version, without Poonen's theorem or resolution | PROVED (unaudited) |
| 2 | Loc decidable; Ш-set Π⁰₁, not c.e. | PROVED (unaudited) |
| 3a | Twists of curves of genus ≥ 2: decidable (answers open question 4 of TwistUniversalityAndTheLocalGlobalGap for genus ≥ 2) | PROVED (statement 16) |
| 3b | Twists of hereditarily general type varieties: decidable | PROVED (statement 25) |
| 3c | Twists of surfaces of general type: ≤_T ranks of twists of finitely many fixed elliptic curves; decidable without genus-one curves | PROVED (statements 25, 31) |
| Q | One fixed surface with universal twist spectrum | OPEN; by 3c it must have Kodaira dimension ≤ 1, unless Ш is infinite at every prime for infinitely many twists of one fixed elliptic curve |

## What changed versus earlier packages

- **TwistUniversalityAndTheLocalGlobalGap**: Theorems 1, 3, 4 there now hold over every number field (its §6 covered totally real fields only) and for every Kummer exponent ℓ. Open question 4 there: genus ≥ 2 is answered (decidable); cyclic twisting groups of odd prime order are answered (universal) over fields containing ζ_ℓ. Open question 2 there: surfaces of general type are excluded modulo Ш (Theorem 3c).
- **FieldSpectraOfFixedVarietiesReduceToFixedSpecialSubvarietiesAndMordellWeilRanks**: Theorem 3 is the twist analogue of its field-spectrum theorems.

## Prior art

The construction is the one of TwistUniversalityAndTheLocalGlobalGap, with Kummer maps s ↦ d s^ℓ in place of s ↦ d s². A light web search found no statement of twist-spectrum universality. Selmer-type descent for twists of curves (Bruin–Stoll, Stoll) is the classical background of Theorem 3. It does not give decidability without an effective Mordell theorem.

## Open questions

1. Constant twisting groups G with no μ_ℓ-structure over k, e.g. ℤ/3 over ℚ (cyclic cubic twists): universal?
2. A fixed surface of Kodaira dimension 0 or 1 (K3, Enriques, elliptic) with a universal twist spectrum.
3. Can X in Theorem 1 be taken geometrically integral?

## Credits

B. Poonen (arXiv 0712.1782). M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). L. Alpöge et al. (Dec 2026, confirmed), statements 5/6, 16, 25, 31. E. Bierstone, P. Milman, O. Villamayor, J. Włodarczyk, J. Kollár (functorial resolution). S. Lang, A. Weil; N. Chebotarev; J. Ax, S. Kochen, Yu. Ershov. J. W. S. Cassels (descent). Davis, Putnam, Robinson, Matiyasevich.
