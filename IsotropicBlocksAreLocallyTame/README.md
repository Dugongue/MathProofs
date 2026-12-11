# Isotropic blocks are locally tame

Status: informal, not independently audited. Elementary (linear algebra, Chinese remainder theorem).

**Question.** In the product read-out law for one-term bilinear interfaces over ℤ, the universal side is triggered by a rank-two form λ with readable carrier functionals f, g whose dual pairing λ*(f, g) is nonzero (DualPairingCriterionForRankTwoBlocks). Is λ* a genuine invariant, and what exactly do gadgets build when λ* = 0?

**Answer.** λ* = 0 means that the two *trapped lines* ker f and ker g are λ-orthogonal, a basis-free condition invariant under every linear re-presentation. For an isotropic pair, every 2×2 block, for every invertible right-side matrix K (not only K = κI), acts on readable values by a linear map with a bounded hidden denominator, and single gates give gcd-divisibilities: all are positive existentially definable in (ℤ; +, |). For an anisotropic pair the same block is a product gate. So locally the dividing line is "multiplication versus divisibility arithmetic".

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | **Intrinsic λ\*.** λ(ker f, ker g) = det Λ · λ*(f, g); so λ*(f, g) = 0 ⟺ the trapped lines are λ-orthogonal. | proved |
| 1.2 | Isotropy is invariant under coordinate changes, transposition, scaling, invisible coordinates, pullback along surjections, direct sums. | proved |
| 2.1 | **Normal form.** Isotropic: λ = Λ12·Xσ + Λ21·sY + Λ22·sσ with trapped X, Y and registers s, σ; Λ22 reducible mod gcd(Λ12, Λ21). | proved |
| 3.1 | **Block formula for every K with det K ≠ 0:** (σ1, σ2) = (δΛ12)^{−1}(s2, −s1)K, δ in a finite set of divisors of det K/det Λ. | proved |
| 3.2 | Isotropic nonsingular blocks: register relation is a finite union of linear maps with conditions "M·gcd(s1, s2) \| linear form", positive existentially definable in (ℤ; +, \|). | proved (linear carriers; affine carriers: Remark 3.5, sketch) |
| 3.3 | Singular blocks reduce to stars (one vector against two). | proved |
| 3.4 | Single isotropic gate: gcd(Λ12σ, Λ21s) \| κ − Λ22sσ, ∃(ℤ; +, \|)-definable when Λ22 reduces to 0. Stars with nonzero right sides: definable in (ℤ; +, \|, ∤). | (a) proved; (b) sketch |
| 4.1 | **Local dichotomy:** anisotropic blocks pp-define multiplication on readable values; isotropic blocks and gates define only divisibility-arithmetic relations. | proved for the gadgets listed |

## What follows

- DualPairingCriterion Prop. 1.1(b) ("isotropic blocks only copy") is the special case K = κI of Theorem 3.1; for other K the same block adds (σ1 = s1 + s2 for K = (1 1; −1 0) in the alternating path) — see the companion package AlternatingTwoPathInterpretsDivisibilityArithmetic, which shows that the local upper bound of Theorem 4.1 is reached globally.
- λ* is a true invariant of the pair of trapped lines, answering the invariance question for the dual-pairing criterion; but it is not an invariant of the decision problem by itself: isotropic interfaces are not "linear".
- The necessity direction of the law reduces to one global statement (tameness conjecture, companion package): gluing isotropic gadgets along shared trapped coordinates never creates multiplication.

## Prior art

The block identity and λ* are from DualPairingCriterionForRankTwoBlocks; the general-K determinant identity in the anisotropic case from TwoEdgePathIsUniversal Remark 1.3; carriers and readers from PortNumberOfBilinearInterfaces; invariance of splitness from UntwistedSplitInterfacesAreDecidable Prop. 7.1. Positive existential (ℤ; +, |) is decidable (Bel'tyukov 1976; Lipshitz 1978; cited by name, not opened). No external source treats these bilinear gadgets.

## Open questions

1. Global tameness: is every pp-definable register relation of an isotropic, untwisted family with at most one readable direction per side positive existentially definable in (ℤ; +, |)?
2. The integral bookkeeping for affine carriers and for stars with zero right sides.
3. Twisted families and the S-integer cells (ℤ[1/p], real quadratic) are untouched here.

## Credits

Bel'tyukov; Lipshitz. Earlier packages of this collection as named.
