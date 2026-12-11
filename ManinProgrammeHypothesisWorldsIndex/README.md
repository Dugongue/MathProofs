# Hypothesis worlds for the Manin programme: ranked fallout

Status: index of nine packages. Each is a written proof, not independently audited. No result reaches the 7 band. The most consequential finding is a repair of an earlier package (package 1).

A **hypothesis world** (hypoworld) takes an open hypothesis H and closes it under everything already proved. That means the programme's laws and reductions together with Bhargava–Burungale, VP ≠ VNP, Manin 7.2 and the K₀ nilpotents, none of which is ever negated. We built the H-world, the ¬H-world and pair worlds H₁ ∧ H₂. We then harvested four kinds of statement:
- **A**: true in both H and ¬H, hence unconditional.
- **B**: incompatibilities between hypotheses.
- **C**: equivalences between open hypotheses.
- **D**: conditional fallout that settles a named question.

The hypotheses came from four families: arithmetic geometry, the decidability frontier, complexity, and motives/Hodge.

## Ranking (by best result; score 10 = famous problem settled, 7–8 = standing question many would cite, 5–6 = named specialist question)

| # | Package | Best results | Type / status | Score |
|---|---|---|---|---|
| 1 | [NoDichotomyRepairedWithPolynomialTimeRelations](../NoDichotomyRepairedWithPolynomialTimeRelations/) | **Correction.** The earlier proof of "no dichotomy for bounded existential problems ⇔ P = NP" (4bd2f9a) used a relation that is in P only when the Ladner set is, so it was not proved in its own setting. Repair: a single P-time witness-checking relation R(x, #xa) gives A ≤ BEX ≤ A^∧ for every A in NP. This restores the dichotomy ⇔ P = NP and the GI example. The repaired proof relativizes: in every oracle world, BEX dichotomy ⇔ P = NP ⇔ canonical forms (the twin of Hexagon 2612.00981). That gives a relativization barrier. The small-slices theorem is downgraded to OPEN | C / A, PROVED | 5 |
| 2 | [DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility](../DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility/) | For every number field K, the following are equivalent: ℤ, ℚ, O_K, every subfield, or some totally real subfield is Diophantine in K, or ℤ is Diophantine in some finite extension. Call this class 𝒟. 𝒟 is closed under subfields. All abelian fields lie in 𝒟 iff all cyclotomic fields do. A CM field K lies in 𝒟 iff K⁺ is Diophantine in K. Mazur's conjecture at an archimedean place fails for every K in 𝒟, hence at every place of every totally real field | C, B, A; PROVED | 5.5 |
| 3 | [ThreeFourFiveProductsComputeMordellWeilGroups](../ThreeFourFiveProductsComputeMordellWeilGroups/) | If H₃ is decidable, then rank, Mordell–Weil basis and dim Ш[2] are computable for every E/ℚ with full rational 2-torsion. H₄ does this for curves with a rational 2-torsion point, H₅ for all E/ℚ. Contrapositive: if such ranks are not computable, the product threshold is exactly 3 | D / B, CONDITIONAL as stated | 5.5 |
| 4 | [VeryGeneralStableRationalityAndKimuraAreSigmaOne](../VeryGeneralStableRationalityAndKimuraAreSigmaOne/) | "Every smooth cubic fourfold is stably rational" is a single Σ⁰₁ sentence. So if it is independent of ZFC, the stable-irrationality conjecture is true. The very-general versions of rationality, stable rationality, Kimura finiteness and Bloch are Σ⁰₁. The global Kimura and Bloch conjectures are Π⁰₂ | A, PROVED | 5 |
| 5 | [GrothendieckRingLocalisationQuestionIsSigmaOne](../GrothendieckRingLocalisationQuestionIsSigmaOne/) | K₀(Var) is injective along extensions of algebraically closed fields, and "∃n x·Lⁿ = 0" has the same answer over Q̄ and ℂ. So if the localisation question is independent of ZFC, K₀(Var)[L⁻¹] is non-reduced. Equality in K₀(Var_Q̄)/(L) is decidable ⇔ stable birationality is decidable | A, C; PROVED | 4.5 |
| 6 | [UnderBombieriLangIntegersAreDiophantineOnlyThroughIntermediateTypeVarieties](../UnderBombieriLangIntegersAreDiophantineOnlyThroughIntermediateTypeVarieties/) | Assume Bombieri–Lang and the rationally connected case of Mazur. Then every Diophantine definition of ℤ in ℚ passes through a variety with dense rational points that is neither of general type nor rationally connected. Unconditionally, such a variety has dimension ≥ 2 and is not an open subset of an abelian variety | D (joint), A; PROVED | 4.5 |
| 7 | [DecidabilityFrontierHypothesisWorldsAtlas](../DecidabilityFrontierHypothesisWorldsAtlas/) | For imaginary quadratic K, four problems are equivalent: H10(K), the degree-3 concurrence wall, rank-3 matrix completion, and the CM-power theory on the covering space (one cited degree-3 step is not audited). If H10 over ℂ(t) is decidable, Picard numbers of elliptic surfaces are computable. Th(ℝ,exp) is never many-one complete for Σ⁰₁ or Π⁰₁ | C, D, A | 4.5 |
| 8 | [BoxManinSystemsArePIsomorphicToSat](../BoxManinSystemsArePIsomorphicToSat/) | Every BOX_N(B) is paddable, hence p-isomorphic to SAT in both Berman–Hartmanis worlds. Unbounded B-systems are computably isomorphic to K. Using the #k-SAT algorithm behind ETH being false, box counting runs in 2^{O(s log log s / √log s)} | A, PROVED | 3.5 |
| 9 | [ComplexityHypothesisWorldsForBoxManinProblems](../ComplexityHypothesisWorldsForBoxManinProblems/) | ∃ℝ = NP ⇔ real rank-2 completion is in NP. The SDP threshold for two-term box systems is the same in both UGC worlds. PH ⊆ P^{#BOX[1]} | C, A | 3 |

## What the worlds showed
- **No inconsistent pair world among the open decidability questions.** The three QS(4) cores can all be decidable in one world that nobody has refuted.
- **Independence arguments recur in three places.** Very general stable rationality, Kimura and Bloch for very general members, and the K₀ localisation question are all Σ⁰₁. So independence from ZFC would settle each of them in a fixed direction.
- **One Diophantine class governs six questions over number fields.** That class is 𝒟 above, and Mazur's conjecture at archimedean places is incompatible with it.
- **The hypothesis-world pass caught a gap in an earlier published package** (package 1). It also supplied the repair.

## Killed
- Schanuel case split and Macintyre–Wilkie: known.
- Kontsevich–Zagier ⇔ Grothendieck period conjecture: known.
- Zilber–Pink ⇒ André–Oort ⇒ trap-field row: known.
- abc × trap field: no output.
- Uniform Bombieri–Lang × Bhargava–Burungale: no contradiction.
- All K₀ pair worlds: already in Hexagon 2612.01162.
- Kimura ∧ ¬Bloch: Guletskii–Pedrini.
- Larsen–Lunts piecewise isomorphism: false (Borisov).
- Kabanets–Impagliazzo here: vacuous, since VP ≠ VNP already holds.
- Classical complexity pair contradictions: restatements.

## Open questions
- Is ℚ Diophantine in ℚ(i)? Is 𝒟 closed under composita? Does Mazur's conjecture hold at the complex place of an imaginary quadratic field?
- Do four products suffice to compute ranks of all elliptic curves over ℚ?
- Is H10(K) decidable for some imaginary quadratic K? Is the j-graph theory in Σ⁰₁?
- Does "every Q̄-cubic fourfold is stably rational" imply that the very general one is? Is equality in K₀(Var_Q̄) Σ⁰₁-complete?
- Small-slice NP-intermediate BEX with P-time relations. The complexity of rank-2 completion over ℤ.
- Not attempted: the trilinear Manin problem, Stage(RCF), H10 over O(ℂ), the full theory of (ℂ, CM points of A_g), and a motivic trap-field law.

## Credits
D. Ganz, Hexagon 2612.00484, 2612.00734, 2612.00860, 2612.00981, 2612.01162. Bhargava–Burungale (arXiv 2611.16130); Mazur–Rubin–Shlapentokh; Katzarkov–Kontsevich–Pantev–Yu (arXiv 2508.05105, announced); Schreieder (arXiv 2510.13679); Guletskii–Pedrini; Borisov; Ladner; Berman–Hartmanis; Kabanets–Impagliazzo; Macintyre–Wilkie.
