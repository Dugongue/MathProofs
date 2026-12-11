# Elliptic curves across the Manin programme — index

**Status: informal, not independently audited.** This is an index and synthesis of nine packages. Each clause of the unified statement is proved in the package named beside it, with the status recorded there. The synthesis itself is proved in Proof.md.

## Task

Take every result family of the programme (decidability tiers and Hilbert's tenth problem, Manin counting and the announced statements, transcendence and reachability, geometry over function fields, Hodge and K₀, local–global) and transfer it to elliptic curves. For each family the question is: what is the elliptic version, is it true, and does it give a new theorem? The settings are curves over ℚ, number fields, ℂ(t), F_q(t), p-adic fields, products Eⁿ and elliptic surfaces.

## Ranking of the packages of this run

| # | Package | Main theorem | Status | Score |
|---|---|---|---|---|
| 1 | [GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing](../GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing/) | C_ξ × E ≅ C_{uξ} × E by SL₂(ℤ)-twisting, so [C_ξ] − [C_{uξ}] is a nonzero square-zero class (ξ of order 5, u = 2). K₀(Var_k) has nilpotents of dimension 1 over every finitely generated field of characteristic 0, every p-adic field and ℂ(t). Ш(E)/Aut(E) embeds in the local–global kernel of K₀, which has infinite rank over ℚ. | proved | 6.5 |
| 2 | [TheBirchSwinnertonDyerConjectureIsPiOne](../TheBirchSwinnertonDyerConjectureIsPiOne/) | Full BSD for E/ℚ (rank, Ш finite, leading-term formula) is equivalent to an explicit Π⁰₁ formula, so counterexamples are c.e. Weak BSD is Π⁰₂. BSD over F_q(t) is decidable per curve. | proved modulo cited effectivity | 5.5 |
| 3 | [PlaneCubicsCarryNoConcurrenceWall](../PlaneCubicsCarryNoConcurrenceWall/) | With all points on E, point–line realisability is linear over E(K), and the Desargues Δ = 3 wall vanishes at every degree. A fixed 18-point scheme is realisable on E(ℚ) iff rank > 0, so the uniform problem ≡_T rank positivity. | proved | 5 |
| 4 | [TamagawaQualityOfEllipticCurvesAndTheFiveTorsionFamily](../TamagawaQualityOfEllipticCurvesAndTheFiveTorsionFamily/) | limsup log τ · log log N / log N ≥ (log 5)/2 unconditionally (semistable five-torsion family with split I₅ at every p \| AB). Window [(log 5)/2, log 6] under announced Szpiro. Answers de Weger's request. | proved; upper window under announced 8 | 5 |
| 5 | [EllipticSkolemProblemMeetsEllipticSchanuel](../EllipticSkolemProblemMeetsEllipticSchanuel/) | The elliptic Skolem problem nP ∈ V on products of elliptic curves: infinite part computable; decidable for orbit dimension ≤ 1 and under height dominance; decidable in general under cyclic adelic Mordell–Lang plus p-adic elliptic-log independence | Thms 1–3 proved; Thm 4 conditional | 5 |
| 6 | [RanksOverInfiniteAlgebraicExtensionsAndEllipticTiers](../RanksOverInfiniteAlgebraicExtensionsAndEllipticTiers/) | For every E/ℚ over computable algebraic fields: rank finite, torsion finite and E(K) f.g. are Σ⁰₂-complete; E(K) = E(ℚ) is Π⁰₁-complete. Includes a tier ledger over ℚ. | proved | 4 |
| 7 | [HilbertTenthProblemForAdditionAndAnEllipticCurve](../HilbertTenthProblemForAdditionAndAnEllipticCurve/) | Genus law for H10 of (K; +, Γ_curve): parabola ⇒ H10(K); elliptic ⇒ Faltings-coset structure, decidable in rank 0 and relative to Mordell–Weil under announced effective Faltings cosets; genus ≥ 2 ⇒ finite | proved, decidability conditional as stated | 4 |
| 8 | [ReachabilityForTranslationsOnProductsOfEllipticCurves](../ReachabilityForTranslationsOnProductsOfEllipticCurves/) | Inside one real isogeny class, relations among normalised elliptic logarithms are algebraic and multiple reachability is decidable. Across two classes it is equivalent to an elliptic four-exponentials hinge. [2] on E(ℝ) is the binary shift. | proved; A(2) modulo Masser/Wüstholz; hinge open | 4 |
| 9 | [LangHeightLowerBoundForEllipticCurvesUnderTheAnnouncedStatements](../LangHeightLowerBoundForEllipticCurvesUnderTheAnnouncedStatements/) | Under announced Szpiro plus Petsche: ĥ(P) ≥ 2^{−2^{153}} log\|Δ_E\| for all non-torsion P on all E/ℚ. Under announced Lang–Silverman: Lang's conjecture with a constant polynomial in the degree. Uniform bounded-height counts follow. Corrects one proposition of an earlier package. | proved from named announced statements | 3.5 |

## The strongest unified statement

**One moving invariant, two exceptions.** Across every family transferred, a fixed elliptic curve contributes exactly one moving invariant to decision problems: its Mordell–Weil group, and over ℂ(t) equivalently the Picard number ρ. Each uniform problem below is either Turing-equivalent to a rank predicate or decidable relative to Mordell–Weil data:
- the curve layer and genus-one layer over ℚ, ℂ(t) and F_q(t);
- configuration realisability on E;
- H10 of (ℚ; +, Γ_E);
- elliptic Skolem and unit-type problems on Eⁿ;
- integral points.

Two of these use the announced effective Faltings cosets. BSD itself is only Π⁰₁. Undecidability never lives in the curve: it enters only through the field (Σ⁰₂-completeness over infinite algebraic extensions) or by leaving the curve (off-curve points restore the Desargues wall; a parabola restores H10).

The curve carries genuinely more than its Mordell–Weil group in exactly two places found in this run:
1. its **Weil–Châtelet group**: torsor non-cancellation gives nilpotents and a local–global failure in K₀;
2. its **period lattice**: reachability across non-isogenous real curves is equivalent to elliptic four exponentials.

Arithmetic extremes (Tamagawa quality, Lang's constant) are governed by the announced Szpiro statement.

## Correction to an earlier package

**AnnouncedHeightLowerBoundsTorsionAndRanks, Prop. 1′.** That proposition presents `HeightGap` (ii), #{P ∈ Γ : ĥ(P) ≤ T} ≤ B(⌊√(BT)⌋ + 1)^r, as the packing consequence of (i) (non-torsion ĥ ≥ 1/B) together with uniform torsion. Packing actually gives #tors · (1 + 2√(BT))^r, and the ratio ((1 + 2√(BT))/(⌊√(BT)⌋ + 1))^r, between 2^r and 3^r for large BT, is not a constant. So the derivation works exactly when #tors times that ratio is ≤ B (for all T when r ≤ log₃(B/#tors)), and fails in general beyond r ≈ log₂(B/#tors). The earlier package has been patched accordingly.

For larger r, deriving (ii) from (i) for abstract lattices of rank r would bound the lattice packing density in dimension r by B·2^{−r}. That is an open problem: the best known upper bound is Kabatiansky–Levenshtein's 2^{−(0.599+o(1))r}. In that range (ii) is therefore a separate statement, not a corollary. It is not refuted, and for every E/ℚ it holds given announced Szpiro.

Proved (elementary) in [LangHeightLowerBoundForEllipticCurvesUnderTheAnnouncedStatements](../LangHeightLowerBoundForEllipticCurvesUnderTheAnnouncedStatements/), item 5.

## Transfer table (whole programme → elliptic curves)

Status: **new** = new theorem in this run; **known** = classical or an earlier package of ours (recorded, not repackaged); **fails** = false or vacuous; **open**.

| Programme family | Elliptic version | Status | Package |
|---|---|---|---|
| H10(ℚ) undecidable (Bhargava–Burungale); H10(O_K) (Koymans–Pagano) | Every c.e. predicate of Weierstrass coefficients is Diophantine over ℚ; rank-stable definitions of ℤ superseded | known | used in BSD pkg |
| Arithmetical tiers (Mazur Σ⁰₃, Ш finite Σ⁰₂) | Full BSD Π⁰₁; weak BSD Π⁰₂; BSD over F_q(t) decidable per curve | new | TheBirchSwinnertonDyerConjectureIsPiOne |
| Index sets, degree spectra | Rank finite / torsion finite / f.g. Σ⁰₂-complete over computable algebraic fields; Diophantine stability Π⁰₁-complete | new | RanksOverInfiniteAlgebraicExtensionsAndEllipticTiers |
| Fixed-object universality | Moving invariants of a fixed family are not programmable; a fixed curve over a moving field is programmable at Σ⁰₂ | known + new field-side | Ranks… |
| Curve layer ≡ ranks (+ Faltings sets) | Elliptic curves are the curve layer's residue | known | CurveLayer… packages |
| H10 over (K; +, Γ) | Genus law: parabola ⇒ H10(K); elliptic ⇒ Faltings cosets; "ℤ Diophantine in (ℚ; +, Γ_E)" open | new / open | HilbertTenthProblemForAdditionAndAnEllipticCurve |
| One-term bilinear threshold (rank ≤ 2 / ≥ 3) | Néron–Tate pairing: verbatim over function fields; over number fields depends on transcendence of heights | known / open | — |
| Desargues Δ = 3 wall; three thresholds | Vanishes on every plane cubic; uniform ≡_T rank positivity; singular cubics give the K^×, K⁺, Menelaus and additive rows | new | PlaneCubicsCarryNoConcurrenceWall |
| Existential analogues, abelian row | conj-Th_∃(E(K), +) determined by (torsion, [rank > 0]) | new (corollary) | PlaneCubics… |
| Σ¹₁ compiler | No analytic-hierarchy content: Ш towers collapse by König; ranks Σ⁰₂ | known + new | BSD, Ranks… |
| ℤ/ℚ flip laws | Integral points (finite, Baker) versus rational points (rank) | known / open | — |
| Truth tables of operations | Products and twists preserve decidability stagewise; compositum towers reach Σ⁰₂ | new (reading) | Ranks… |
| Mazur topology (Σ⁰₃-complete; fails for smooth projective X) | Holds for every abelian variety (closed Lie subgroup). Elliptic-surface counterexample open. | fails (vacuous on E) / open | — |
| Manin 7.2 bilinear | Genus-one slices decidable relative to rank | known | ManinBilinearSystemsCurveSlices |
| Uniform Mordell / Bombieri–Lang counts | Integral points on E: Evertse–Silverman shape; rank-0 counts ≤ 16ⁿ on Eⁿ | known | — |
| Sharp Mordell, Hall, Szpiro | Hall and modified Szpiro | known | SharpMordellClausesAbcHallAndOptimality |
| Effective Mordell sizes, NP placements | Integral and S-integral points in NP; ELLCOND ∈ NP | known | GenusOneFibresHaveShortIntegralPoints, ExistenceOfEllipticCurvesWithGivenConductorIsInNP |
| Szpiro × extremal constructions | limsup q_τ ≥ (log 5)/2 unconditionally; window given announced 8 | new | TamagawaQualityOfEllipticCurvesAndTheFiveTorsionFamily |
| Lang–Silverman, height gaps | Absolute constant 2^{−2^{153}} over ℚ; degree-polynomial constant | new (given announced) | LangHeightLowerBound… |
| Points of bounded height on E, Eⁿ | Uniform count 16(1 + C√(T/log N))^r given announced 8 | new (given announced) | LangHeightLowerBound… |
| Manin asymptotics on elliptic fibrations (dP1) | −K not big; BMP form inapplicable | open | — |
| Average case (random curves) | Average rank bounded (Bhargava–Shankar); average integral points < 66 (Alpöge) | known / open | — |
| Skolem tier collapse, Berstel–Mignotte, Strassmann | Elliptic Skolem: infinite part computable; dimension ≤ 1 and height dominance decidable; Skolem–Mahler–Lech bound | new | EllipticSkolemProblemMeetsEllipticSchanuel |
| Skolem meets Schanuel | Decidable under CAML + p-adic elliptic-log independence | new (conditional) | EllipticSkolem… |
| Dynamical Mordell–Lang, unit equations | DML holds (Faltings, Ghioca–Tucker); point-hitting reduces to elliptic Skolem | known + new reduction | EllipticSkolem… |
| Multiple reachability (Hexagon 2612.00955, D. Ganz crossover) | Algebraic closure lattice in one real isogeny class; two classes ⟺ elliptic four exponentials; [2] = binary shift | new | ReachabilityForTranslationsOnProductsOfEllipticCurves |
| Unipotent reachability universality | Fails for translations (Faltings) | fails | Reachability… |
| Schanuel logical form, twist barriers | Elliptic Schanuel Π⁰₃; barriers transfer | expected, not written | — |
| ℝ_exp ≤_T 0′ | ℝ with restricted ℘: Macintyre, McCulloch conditional | known / open | — |
| Elliptic divisibility sequences | Zero/divisibility/value problems decidable; primes open (Einsiedler–Everest–Ward) | known / open | — |
| Zilber–Pink, André–Oort on Y(1)ⁿ | André–Oort is Pila's theorem; isogeny predicates decidable under announced ZP | known | IsogenyOrbitPredicates… |
| ℂ(t) curve layer ≡ Picard numbers | rank = ρ − 2 − Σ(m_v − 1); decided for χ ≤ 2; Hasse principle for all torsors ⟺ χ ≤ 1 | known | HilbertTenthForCurvesOverCtAndPicardNumbers, UnconditionalGenusOneDecidabilityOverCt |
| Global function fields, tower law | Rank computable where Ш finite ⟺ T¹; Ulmer curves | known | CurveLayerOverGlobalFunctionFields, CurveLayerTowerLaw… |
| Sections of curve families | Sections of elliptic surfaces, disjointness, integrality | known | EllipticConesOverPolynomialRings, DisjointSections…, SecondSections… |
| K₀(Var) non-reducedness | Torsor nilpotents of dimension 1 over non-closed fields; torsor products classified by GLₙ(End E)-orbits; products of elliptic curves reduced over k̄ | new | GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing |
| Local–global, Brauer–Manin | Ш(E)/Aut ↪ local–global kernel of K₀ (infinite rank over ℚ); Brauer–Manin is the only obstruction for genus one ⟺ Ш finite (Manin) | new / known | GenusOneTorsors… |
| Hodge barriers, hodge.computer, Hodge recognition (Π⁰₁) | Hodge conjecture holds on Eⁿ (divisor-generated Hodge ring), so recognition is decidable there; Weil classes on E^{2n}-isogenous varieties already treated | known | HodgeSandwichAndUniformWitnessReductions |
| Kuga–Sato varieties | Hodge classes beyond CM cycles | open | — |
| Duality / extremal geometry | Cubic group sets are orchard extremisers; over ℚ capped by Mazur's 16 | known | BigLineBigCliqueStatusAndFieldFreeAnalogues |
| Ghost hierarchy | Renaming only | fails | — |
| Fidelity hierarchy | Modularity is a bijection on isogeny classes and loses the isomorphism class | known, no theorem | — |
| Shioda–Tate, Mordell–Weil lattices | Rational elliptic surfaces rank ≤ 8, computable | known | — |
| Uniform torsion, Serre uniformity, class groups, ERH | Merel/Parent comparisons, isogeny primes, Brumer–Silverman | known | UniformIsogenyPrimes…, EllipticCurvesOfFixedConductor…, CyclicReduction… |

## Open cells

1. Is ℤ Diophantine in (ℚ; +, Γ_E) for rank ≥ 1? This is a gcd/Vojta question.
2. Weak BSD in Π⁰₁ without extra effective bounds; Ш-finiteness for all E below Π⁰₃.
3. Elliptic four exponentials for one explicit pair of non-isogenous curves (the reachability hinge).
4. Elliptic Skolem at orbit dimension 2.
5. A nilpotent of K₀(Var_k) that survives inversion of 𝕃. Torsor nilpotents of index 5 are killed by 𝕃.
6. NP-hardness of cubic-supported schemes for torsion of order ≥ 3; how many off-cubic points restore the wall.
7. limsup of Tamagawa quality: (log 5)/2 or larger?
8. Explicit constant in Lang's integral-point conjecture under announced Szpiro.
9. Computability of ρ for elliptic surfaces with χ ≥ 3 without the Tate conjecture.
10. Mazur's conjecture for elliptic surfaces; the Hodge conjecture for Kuga–Sato varieties; Manin asymptotics on rational elliptic surfaces.

## Credits

M. Bhargava, A. Burungale; P. Koymans, C. Pagano; B. Poonen; A. Shlapentokh; B. Mazur, K. Rubin; M. Bhargava, A. Shankar; J. Silverman; D. Ulmer; C. Bertolin; T. Shioda; J. Tate; J. Milne; K. Kato, F. Trihan; G. Faltings; J. Kollár; M. Larsen, V. Lunts; H.-Y. Lin, E. Shinder; F. Petsche; B. de Weger; L. Alpöge and coauthor (announced statements); D. Ganz (Hexagon works cited in the earlier crossover packages).
