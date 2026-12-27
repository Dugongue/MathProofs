# Universal Engine: the twenty open questions, second round

**Status: informal, for review.** These are handwritten proofs. They have not been refereed or checked in Lean. The C++ programs in this folder are sanity checks of hand-proved statements; no proof here depends on them.

This round attacks the questions that the [first round](../UniversalEngineTopTwentyOpenQuestions/README.md) left open, using its labels Q1–Q20.

- **Settled:** Q17 for every m. The graph-tensor half of Q15: the exact subrank of graph tensors equals the matching number, in every characteristic.
- **Narrowed:** Q1/Q2 and Q4.
- **Reduced or conditionally settled:** Q10 (to one three-agent lemma), Q11 (on the smooth-cubic stratum).
- **Method ruled out:** Q9 and Q18.
- **No progress:** Q6, Q7 and Q20.

## Notes

| Note | Questions |
| :--- | :--- |
| [WieferichSecondOrderObstructionAndNormGraphCrossRemoval](WieferichSecondOrderObstructionAndNormGraphCrossRemoval.md) | Q1–Q4 |
| [CycleEFXReductionAndLimitsOfIntersectionClosedHulls](CycleEFXReductionAndLimitsOfIntersectionClosedHulls.md) | Q6, Q7, Q9, Q10 |
| [SubrankOfGraphTensorsEqualsMatchingNumber](SubrankOfGraphTensorsEqualsMatchingNumber.md) | Q11, Q12, Q14, Q15 |
| [AnisotropicDotProductsForEveryM](AnisotropicDotProductsForEveryM.md) | Q16, Q17, Q18, Q20 |

## Results

| Q | What was obtained | Status |
| :--- | :--- | :--- |
| Q1 | If p ≡ 1 (mod 4) divides u and k and S_p(k) = 0, then p is Wieferich and O_p ≡ 0 (mod p²), with a closed form for the second-order term via Lehmer's congruences. So 1093 settles every u it divides, and Item 8 can fail only if every prime factor of u is "doubly exceptional"; none is known | PROVED; for all u CONDITIONAL on there being no doubly exceptional prime |
| Q2 | The residual pairs lie in the smaller exceptional set | PARTIAL |
| Q3 | Turán's conjecture s(f) ≥ n − 1 for all monotone graph properties, from the Sauer–Spencer / Bollobás–Eldridge packing theorem; a structural lemma on minimal counterexamples | PROVED (monotone case, likely folklore); general case OPEN |
| Q4 | Projective norm graphs give α_k ≥ (t−1)/(2t) for k ≥ t + (t−1)! + 1: α_k ≥ 1/3 for k ≥ 6 and liminf α_k ≥ 1/2 (previously 1/4 for every k ≥ 4). The spectral method cannot exceed exponent 1/2 | PROVED; D = O(log² r + k) OPEN |
| Q6, Q7 | Additive EFX for 5 agents with 10 goods, and for 4 agents with 11 goods | OPEN, no progress |
| Q9 | Singletons plus co-singletons have VC dimension 3, but every intersection- or union-closed superclass, under every XOR shift, has VC dimension ≥ ⌈n/2⌉. So the hull method gives no bound in d. VC dimension 1 classes have stable schemes of size 1 | PROVED (method limit); stable O(d²) OPEN |
| Q10 | C_n-EFX with ⌊3n/2⌋ + 1 goods (n ≥ 6) reduces to Lemma P′, a three-agent path lemma with free disposal. P′ is proved except in one residual case, and its six-good version without disposal is false. If P′ holds, C_{2k}-EFX holds up to about 7n/4 goods | PARTIAL; reduction PROVED, CONDITIONAL beyond |
| Q11, Q12 | On the smooth-cubic stratum, rank_ℚ ≤ 4 for concise 3×3×3 tensors is decidable if rational points on plane cubics can be decided (which follows from finiteness of Ш). Skew-symmetric slice spaces have rank > 4 over ℚ | CONDITIONAL; singular strata and the least undecidable r OPEN |
| Q14 | The exact form of Conjecture TM holds for every support in which each element has a private coordinate, tight or not. The deletion method cannot reach general tight supports (program data only) | PROVED for private-coordinate supports; TM OPEN |
| Q15 | Q_K(T) = ν(supp T) over every field for private-coordinate supports, so Q_K(T_G) = ν(G) for every graph, Q_K(W^{⊕k}) = k, and exact subrank is additive over factor-critical sums. Border subrank of W ⊕ W is 2 in every characteristic, now including 3 (Haboush–Nagata, Kempf) | PROVED; border Q̲(W^{⊕k}) = k for k ≥ 3 OPEN |
| Q16 | At a separator with three components the end space contains K² ⊗ M or has dimension ≥ 5. But the slice inequality only reaches \|E\| + \|V\| − 2 for the windmill of three triangles and for K_{2,3} plus an edge | PARTIAL; Conjecture A with divisions OPEN |
| Q17 | Over any field of characteristic ≠ 2 where −1 is not a square, the C(m,2) dot products of m plane vectors cost exactly C(m,2) + m for every m ≥ 5. So K_5 is the first graph whose anisotropic cost exceeds \|E\| + \|V\| − c(G). Every 9-product K_4 algorithm has 8 reduced base points | PROVED |
| Q18 | With [a,b] = a⁻¹b⁻¹ab, the positive cone of (a, b, [a,b]) has the collision abbac = bacab, so no finite complete recoding can prove rigidity | PARTIAL (method ruled out); rigidity OPEN |
| Q20 | Larsson–Wästlund Q3 | OPEN, no progress |

## Open questions

- Q1: existence of doubly exceptional primes; Item 8 without assuming there are none.
- Q3: Turán's conjecture beyond monotone properties; n = 9.
- Q4: D = O(log² r + k); the exact α_k.
- Q6, Q7: the two additive EFX cases above.
- Q9: stable compression of size O(d²).
- Q10: the residual case of Lemma P′.
- Q11, Q12: the singular strata in 3×3×3; the least r with rank_ℚ ≤ r undecidable.
- Q14, Q15: Conjecture TM for tight supports without private coordinates; border subrank of W^{⊕k}, k ≥ 3.
- Q16, Q18, Q20: Conjecture A with divisions; rigidity of (a, b, [a,b]); three-heap invariant games.

## Credits

Inputs are the first-round notes in UniversalEngineTopTwentyOpenQuestions, the repository notes they cite, and the cited works. These include Lehmer's congruences; Dorais–Klyve (the Wieferich search); Sauer–Spencer and Bollobás–Eldridge (packing); Kollár–Rónyai–Szabó and Alon–Rónyai–Szabó (norm graphs); Haboush and Nagata; Kempf (Ann. of Math. 108, 1978); and Bate–Martin–Röhrle–Tange (Trans. AMS 365, 2013). The theorem numbers cited from Kempf and from Bate–Martin–Röhrle–Tange have not been rechecked against the sources.

Authored by AI; not verified by humans.
