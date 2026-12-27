# Universal Engine: attacks on twenty open questions

**Status: informal, for review.** These are handwritten proofs. They have not been refereed or checked in Lean. Where a C++ program settles a finite statement, the program is included and the note says so. Every other program is a sanity check only.

We collected open questions near the Universal Engine packages (UniversalEngineDiscovery, UniversalEngineExistence, UniversalEnginePointwise, UniversalEngineReductions, UniversalEngineTransfer, UniversalEngineTransport) and their extensions (UniversalEngineOnFourProofAtlasProblems, UniversalEngineTopFiftyCrossings, UniversalEngineTopFiftyCrossingsII). Twenty were chosen, five per area, and each was attacked. Of the twenty:

- 7 have a full answer or the main case settled: Q8, Q13, Q15, Q17, Q19, and Q1 and Q5 outside an exceptional set.
- 6 got partial results: Q2, Q3, Q4, Q9, Q10, Q16.
- 1 turned out to be answered already by an earlier repository note: Q18. A side result there is new.
- Q11 and Q12 got a new barrier: deciding rank ≤ 4 over ℚ for 3×3×3 tensors is at least as hard as deciding whether an elliptic curve has positive rank.
- 4 remain open: Q6, Q7, Q14, Q20.

## Notes

| Note | Questions |
| :--- | :--- |
| [EvasivenessSensitivityAndBoundedVCLogRank](EvasivenessSensitivityAndBoundedVCLogRank.md) | Q1–Q5: evasiveness, sensitivity, log-rank |
| [GraphEFXAndStableCompressionFromHulls](GraphEFXAndStableCompressionFromHulls.md) | Q6–Q10: fair division, sample compression |
| [BorderSubrankOfWPlusWAndRationalRankBarriers](BorderSubrankOfWPlusWAndRationalRankBarriers.md) | Q11–Q15: rank over ℚ, rank-one loci, border subrank |
| [AnisotropicDotProductsKernelsAndDivisionEdgeDeterminants](AnisotropicDotProductsKernelsAndDivisionEdgeDeterminants.md) | Q16–Q20: edge determinants, dot products, forward rules, kernels, heap games |

## Results

| Q | Question | What was obtained | Status |
| :--- | :--- | :--- | :--- |
| Q1 | Krawtchouk nonvanishing (Item 8 of UniversalEngineOnFourProofAtlasProblems/EvasivenessOfRegularUniformProperties) | S_p(k) ≠ 0 for every prime p dividing u, unless p ≡ 1 (mod 4) is a Wieferich prime dividing k; the case u = 1093^a is closed separately. Consequence: every nontrivial monotone regular-uniform graph property is evasive for every n < 1.3·10^16 (previously n ≤ 300,002), and for all n unless 2u has only Wieferich prime factors ≡ 1 (mod 4), not all 1093 | PROVED outside that set; for all n, CONDITIONAL on there being no Wieferich prime ≡ 1 (mod 4) other than 1093 |
| Q2 | Non-regular transitive Oliver groups for n ≡ 2 (mod 4) | Normal 2-subgroups never help. For odd p, the odd orbit weights come from antipodal block pairs and sum to the block size. After Q1 the question is empty below 1.3·10^16 | PARTIAL |
| Q3 | Turán's conjecture: every nonconstant graph property has sensitivity ≥ n − 1 | True for every n ≤ 8 (complete search); for n = 9, 254 of 255 cases | PROVED for n ≤ 8, computer-assisted; OPEN in general |
| Q4 | Is the factor k needed in log-rank without signed identity submatrices? | k can be replaced by the VC dimension. The rank hypothesis of the cross-removal lemma cannot be dropped for k ≥ 3 (projective planes, generalized quadrangles), but can be for k ≤ 2 | PARTIAL; D = O(log² r + k) OPEN |
| Q5 | Log-rank for bounded VC dimension | D ≤ 16(d+1)(log₂ r + 8)² for 0/1 matrices of rank r and VC dimension ≤ d | PROVED (may be folklore) |
| Q6 | Additive EFX with at most n + 5 goods | Known for n ≤ 4. The first open case is n = 5 with 10 goods; it reduces to two configurations | OPEN |
| Q7 | EFX, four additive agents, 11 goods | Random search only | OPEN |
| Q8 | Improper unlabeled compression of the simplex class H_k | Yes: size exactly k, stable, and the same for every affine class. The size-k scheme is already in arXiv 2612.23478; stability and the affine extension are new | PROVED |
| Q9 | Stable sample compression of size O(d²) | A class inside an intersection-closed class of VC dimension D (after an XOR shift) has a stable scheme of size D. This covers every class with an AND, OR, majority or minority polymorphism. The general question reduces to classes with only essentially unary polymorphisms | PARTIAL / CONDITIONAL; general case OPEN |
| Q10 | Neighbour-EFX on cycles, n ≥ 5 | On every graph G, G-EFX exists for monotone valuations when m ≤ n + α(G); on C_n this gives m ≤ max(n+4, ⌊3n/2⌋) | PROVED in that range; all m OPEN |
| Q11 | Rank ≤ 4 over ℚ for concise 3×3×3 tensors | An explicit integer family T_{a,b} with rank_ℚ ≤ 4 ⟺ y² = x³ + ax² + bx has positive Mordell–Weil rank, whenever the torsion is ℤ/2 | Reduction PROVED; decidability OPEN |
| Q12 | Least r with rank over ℚ ≤ r undecidable | The arithmetic barrier now sits at r = 4 (it was at r = 7) | OPEN |
| Q13 | Positive-genus rank-one loci at r = 5, 6 | None at r = 5; an explicit 6×3×3 tensor whose rank-one locus is an elliptic curve at r = 6 | PROVED |
| Q14 | Conjecture TM on border subrank | Its graph-tensor consequence holds for two disjoint triangles | OPEN |
| Q15 | Border subrank of W ⊕ W | It equals 2 over every algebraically closed field of characteristic ≠ 3, via an explicit degree-12 invariant. This yields a new class of graphs with border subrank equal to the matching number | PROVED (first case); general additivity OPEN |
| Q16 | Conjecture A with divisions | Holds for K₄ − e (8), C₅ (9), the bowtie (10) and the wheel W₄ (12, using Alekseyev's rank 11 for 2×2 by 2×3) | PARTIAL; general case OPEN |
| Q17 | Anisotropic K_m: C(m,2)+m−1 or C(m,2)+m? | For m = 4 the six dot products of four plane vectors cost exactly 9 over every field of characteristic ≠ 2, by an explicit formula over ℤ[1/2] | PROVED for m = 4; m ≥ 5 OPEN |
| Q18 | Forward rules on F₂ with directions a, b, ab | Already proved in ArxivCrossoverTheoremsDecemberII/ForwardRulesOnBernoulliShiftsOfArbitraryGroups.md. New: (a, b, [a,b]) is acyclic but lies in the positive cone of no free basis of any free subgroup, which answers that note's Open question 2 negatively | ALREADY SOLVED; side result PROVED |
| Q19 | Measurable kernels on ℤ with directions {2, −3} | No kernel exists at all. For every finite direction set in ℤ, a measurable kernel exists exactly when the kernel shift of finite type has a component of period 1; all three behaviours occur | PROVED |
| Q20 | Larsson–Wästlund Q3, three-heap invariant games | Nothing beyond the existing EXPTIME-hardness | OPEN |

## Open questions

- Q1, Q2: exceptional u (all prime factors Wieferich ≡ 1 mod 4); whether such a Wieferich prime exists.
- Q3: Turán's conjecture for n = 9 (one case left), n ≥ 10.
- Q4: D = O(log² r + k); the true exponent in the cross-removal lemma for fixed k ≥ 3.
- Q6, Q7: additive EFX for 5 agents with 10 goods, and for 4 agents with 11 goods.
- Q9: stable compression of size O(d²) in general; embeddings into maximum or intersection-closed classes of VC dimension O(d²).
- Q10: C_n-EFX for every number of goods.
- Q11, Q12: decidability of rank_ℚ ≤ 4 on 3×3×3 (for example, assuming finiteness of Ш); the least undecidable r.
- Q14, Q15: Conjecture TM; border subrank of W^{⊕k} for k ≥ 3; characteristic 3.
- Q16, Q17: Conjecture A with divisions when a separating set leaves three or more components; anisotropic K_m for m ≥ 5.
- Q18: rigidity of (a, b, [a,b]).
- Q20: three heaps, and two heaps with a crossing pair.

## Credits

Inputs are the repository notes named above and the cited works, among them Krawtchouk/Lehmer congruences, Dorais–Klyve (Wieferich search to 6.7·10^15), Nisan–Wigderson, Haussler packing, Chaudhury–Garg–Mehlhorn and Li (EFX), arXiv 2612.23478 (refuting the RTD, NCTD and stable compression conjectures; it already contains the size-k scheme for H_k), Beauville (determinantal cubics), Alekseyev (rank of 2×2 by 2×3 matrix multiplication), and Larsson–Wästlund. The project treats Bhargava–Burungale (arXiv 2611.16130) and the other announced 2026 results listed in earlier Universal Engine packages as established; none of the results here depends on them.

Authored by AI; not verified by humans.
