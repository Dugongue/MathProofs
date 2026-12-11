# General laws from the newest Hexagon works, round 3 (2612.01193–01270), ranked

**Status:** index of four packages. Each is a written proof, not independently audited. One reaches the 7 band.

Round 3 follows [round 1](../NewHexagonWorksGeneralLawsIndex/) and [round 2](../NewHexagonWorksGeneralLawsRoundTwoIndex/). It finishes the trap-field law, pushes the low-rank pure-pair law to other rank notions, and pushes the Galois-twist no-loop law to stable categories.

## Ranking (10 = famous problem settled; 7–8 = standing question many would cite; 5–6 = named specialist question)

| # | Package | Law | Status | Score |
|---|---|---|---|---|
| 1 | [QuaternionicSubdataExistOutsideUnitaryDivisionType](../QuaternionicSubdataExistOutsideUnitaryDivisionType/) | Every Shimura datum contains a quaternionic Shimura curve, including all E₆ and E₇ forms. The one exception is SU(D,τ) with D a non-split division algebra (type A, second kind). Outside that class, the special set on the uniformizing domain is Σ⁰₁-complete | Positive half PROVED (Raghunathan tori in quasi-split groups, Grunwald–Wang, Kottwitz local–global). Exception PROVED genuine: for D of odd prime degree, SU(D,τ) has no proper semisimple subgroups. Downstairs E₆/E₇ CONDITIONAL on Hexagon 2612.01192 | 7 |
| 2 | [TheTrapFieldLawFinalDichotomy](../TheTrapFieldLawFinalDichotomy/) | One law for tori, abelian and semiabelian varieties, Shimura varieties and the j-graph. Upstairs (domain) it is H10 of a trap field. After the full unipotent quotient it is decidable. Downstairs (quotient) it is decidable iff André–Oort / Manin–Mumford is effective. The graphs of j and exp are Σ⁰₁-hard, lie in Σ⁰₂ and are not Π⁰₁. For CM powers, ℚ is definable upstairs iff ℚ is Diophantine over the CM field | Graph bounds, CM-power equivalence and universal abelian scheme upstairs PROVED. Siegel q-chart CONDITIONAL on Schanuel ("true" answers unconditional). Mixed André–Oort downstairs OPEN | 6 |
| 3 | [PurePairsTrackColouringForFieldRanksNotSignRankOrMinrank](../PurePairsTrackColouringForFieldRanksNotSignRankOrMinrank/) | Splitting–twin law: if a parameter splits over pure pairs and bounds the number of twin classes, then pure pairs and colouring have the same rate. Rank over every field qualifies. Over F₂ both rates are exponential. Sign-rank and minrank fail: shift graphs have sign-rank ≤ 10, linear pure pairs and χ = ⌈log₂ n⌉. Also removes the log r loss at polynomial rates, and proves a cleanup lemma for pure pairs | PROVED. The exponent-1/3 instance uses Hexagon 2612.01226 as input | 6 |
| 4 | [PeriodicDualNumberObjectsAreGaloisTwisted](../PeriodicDualNumberObjectsAreGaloisTwisted/) | In a finite stable category, a periodic object with stable endomorphisms D[t;τ]/t² forces τ to act nontrivially on Z(D). Over k̄ none exist, so the cusp's MCM stable category embeds in no finite self-injective stable category. Twisted cusps realise every τ, and Tang's counterexample (2612.01270) is a deformed Frobenius-twisted cusp | Law PROVED using Tang §§4–5 as input. Strong no loop over ℝ OPEN, narrowed to two shapes | 5 |

## Killed in round 3
- "Every Shimura datum has a quaternionic sub-datum." False for unitary division type.
- Phantom × diagonal law (2612.01244 × 01202): a weaker restatement of 2612.01244 Thm 1.1 / Cor 1.2.
- Witness degree vs torsion order: a one-line pushforward.
- Meta-law "one quantifier-shape invariant forces every hierarchy placement": fails, because special sets on the quotient share one shape but range from decidable to Σ⁰₁-complete. The upper bounds are Post's theorem.
- Fuglede in 𝔽₁₇³ (2612.01266) as a low-rank law: a renaming.
- μ = 2 on Lambert values: a renaming.
- A critical-exponent law for sharp thresholds: prior art (Cluckers–Miller; rationality of log-canonical thresholds).

## Open questions
- Upstairs special sets for second-type ball quotients SU(D,τ). Composite-degree unitary division algebras.
- Is ℚ Diophantine over an imaginary quadratic field? This would settle the CM-power exponentials.
- Is the j-graph in Σ⁰₁? Effective mixed André–Oort.
- Polylog rates for pure pairs; log-rank over F_p for odd p; whether log n is worst case for sign-rank.
- Strong no loop over ℝ: a finite deformation of the conjugation-twisted cusp, or a non-monomial algebra with an involution.
- Is the bound 4 attained for Enriques quasi-phantoms (2612.01244 Remark 3.3)? Is K₀(Var_ℂ)/(L−1) reduced?

## Credits
Hexagon works 2612.01192, 01202, 01220, 01226, 01229, 01244, 01266, 01270 and their authors; Bhargava–Burungale (arXiv 2611.16130); Raghunathan; Kottwitz; Grunwald–Wang; Igusa–Liu–Paquette; Denef; Gavinsky–Lovett; Nisan–Wigderson; Badziahin; Cluckers–Miller. Announced results of Alpöge et al. are used as named inputs.
