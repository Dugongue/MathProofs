# The alternating two-edge path interprets divisibility arithmetic

Status: informal, not independently audited. All proofs are elementary (no cited theorem is used in a proof).

**Question.** One-term bilinear interfaces over ℤ are universal when some rank-two form has readable carrier functionals f, g with nonzero dual pairing λ*(f, g) (DualPairingCriterionForRankTwoBlocks). The smallest open case is the alternating two-edge path: observe, one value per equation, the Plücker coordinates ω12 and ω23 of x ∧ y for unknown x, y ∈ ℤ³. Its middle coordinate is readable on both sides but λ* = 0, and the 2×2 dual-basis block with scalar right sides only copies values. Is the λ* = 0 side tame, perhaps even "linear"?

**Answer.** It is not linear: the alternating path already contains Lipshitz–Bel'tyukov divisibility arithmetic. But nothing found there goes beyond it.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | **World splitting.** An instance is two rank-two integer determinant completions (on (x1, x2) and on (x2, x3)) glued along the common registers x2. | proved |
| 2.2 | **Divisibility gadget.** ω12(x, y) = 0 and ω12(z, y) = 1 with z2 = 1 hold for some free first coordinates iff y2 \| x2. | proved |
| 2.3 | **Block identity for every unimodular right side.** For a 2×2 block ω12(R_i, C_j) = K_ij with det K = 1: solvable iff the row registers are coprime, and then the column registers are ±(s2, −s1)K. | proved |
| 2.4, 3.1 | **Addition.** Two blocks (K = (1 1; −1 0), (1 0; −1 1)) give w = u + v for coprime u, v; a Chinese-remainder lemma turns coprime addition into addition. | proved |
| **4.1** | **Main theorem.** Positive existential sentences of (ℤ; +, \|, 0, 1) translate in linear time into instances of the alternating two-edge path, preserving truth. | **proved** |
| 4.2 | NP-hard; pp-defines the non-semilinear relation x \| y; any decision procedure must contain one for ∃(ℤ; +, \|); transfers to families with this minor. | proved ((c) via a cited lifting argument of our earlier package) |
| §5 | **Tameness conjecture (corrected necessity):** for isotropic (λ* = 0), untwisted one-term families with at most one readable direction per side, all pp-definable register relations are ∃(ℤ; +, \|)-definable, hence decidable. Lower bound attained (4.1); local upper bound proved in IsotropicBlocksAreLocallyTame. | conjecture with evidence |

## What follows

- The DualPairingCriterion example 3.2 is no longer a blank cell: it sits exactly at the level of existential (ℤ; +, |), which is decidable (Bel'tyukov 1976, Lipshitz 1978, cited by name, not opened) but not semilinear. If the conjecture holds, it is decidable and not universal; if it fails, multiplication must appear from global cycle effects in glued rank-two completions.
- The necessity law acquires a three-level form on the readable side: no readable registers (split families: rational constraints in GL_2(ℤ), decidable), isotropic registers (divisibility arithmetic, conjecturally decidable), anisotropic registers (the ring, universal).
- Correction to an earlier table: UntwistedSplitInterfacesAreDecidable §8 lists "readable directions on both sides" as universal. The alternating path has one readable direction on each side and is not known to be universal; the correct universal condition is a readable pair with λ* ≠ 0 (DualPairingCriterion).

## Prior art

Decidability of positive existential (ℤ; +, |): Bel'tyukov (1976), Lipshitz (1978), cited by name. Divisibility arithmetic defines multiplication first-order (J. Robinson), but not existentially. The setting, the gadgets and the world splitting are from this collection: DualPairingCriterionForRankTwoBlocks (Example 3.2, the block identity), TwoEdgePathIsUniversal (the diagonal path, λ* ≠ 0), RankLawForIntegralBilinearForms and the public package ManinAIFrontiers/completion (each world alone is decidable rank-two completion). We found no statement placing a bilinear completion problem at the level of divisibility arithmetic.

## Open questions

1. The register-shadow question: is the set of register tuples of a rank-two integer completion instance effectively ∃(ℤ; +, |)-definable? (Equivalent to the conjecture for the alternating path.)
2. Does the one-sided cell u·(v1, v2), u·(v3, v2) interpret ∃(ℤ; +, |)? We found divisibility with shift but no three-variable addition.
3. Does any λ* = 0 family over ℤ pp-define multiplication on registers?

## Credits

Bel'tyukov; Lipshitz; J. Robinson (background). Earlier packages of this collection as named above.
