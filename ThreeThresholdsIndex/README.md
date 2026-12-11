# Three thresholds pushed further: index and synthesis

Status: informal, not independently audited. This is an index. It ranks the nine packages of this release, states the strongest unified statement they support, its exact proved reach, and the remaining gaps. Proofs are in the individual packages; `Proof.md` here contains only the short arguments that connect them.

## 1. The three threads

- **(T) Product read-out.** One-term integral bilinear systems: rank ≤ 2 decidable, rank ≥ 3 universal (RankLawForIntegralBilinearForms); the dual-pairing criterion λ* ≠ 0 for rank-two blocks (DualPairingCriterionForRankTwoBlocks); necessity proved only for untwisted split families (UntwistedSplitInterfacesAreDecidable).
- **(D) Concurrence wall.** Faithful point–line realisability: point-degree ≤ 2 linear time, exactly 3 equivalent to Th_∃⁰(K) over every infinite field (DesarguesForcingAndTheConcurrenceWallAtThree and its corrections).
- **(F) Fixed objects.** A single fixed object realises every c.e. set wherever a bilinear interface with both arguments unknown is present (FixedObjectUniversalityForDecisionProblems, FixedMatroidUniversality).

## 2. Ranking of the packages of this release

| rank | package | main theorem (one sentence) | status | score |
|---|---|---|---|---|
| 1 | ConcurrenceWallForMatroidsAndArrangements | For every infinite field K, realisability of simple rank-3 matroids with every element on exactly 3 lines (lines ≤ 7 points), equivalently of line-arrangement lattices with every line through exactly 3 multiple points, is equivalent to Th_∃⁰(K), and their realisation spaces, thin Schubert cells of Gr(3, n) and arrangement moduli satisfy Murphy's law. | proved; completeness inherits the unaudited degree-4 construction; Murphy part modulo MurphysLawAtPointDegreeThree | 6 |
| 2 | LocalityAndTheFixedObjectHierarchy | For computable structures, undecidable ⊋ Σ⁰₁-complete ⊋ one fixed formula complete along a port ⊋ programmable (one fixed formula, two ports, every c.e. set); pe-interpreted arithmetic collapses the hierarchy, and a locally finite Gaifman graph along the port forbids programmability even for first-order formulas. | proved (Gaifman, DPRM, Friedberg–Muchnik cited) | 5 |
| 3 | ConfinementAndTheConcurrenceWall | Point-degree ≤ 2 schemes are realisable in every infinite projective plane iff they are partial linear spaces; in every open (free) plane a scheme is realisable iff it is a partial linear space with empty 3-core, so the wall disappears there; a Pappus scheme with a short axis is open but unrealisable in every Pappian plane. | proved; one input is the completeness of the theory of open projective planes (Hyttinen–Paolini) | 5 |
| 4 | AlternatingTwoPathInterpretsDivisibilityArithmetic | The alternating two-edge path (Plücker coordinates ω12, ω23 of x ∧ y over ℤ³, λ* = 0) pp-interprets positive existential (ℤ; +, \|) in linear time. | proved (elementary) | 5 |
| 5 | FixedConfigurationsAreUniversalOnlyArithmetically | One fixed exact-degree-3 strict matroid with two marked pencils realises every W_e through rational cross-ratios, while no fixed marked configuration realises all singularity types or infinitely many topological types. | proved; completeness inherited; Hardt, Thom–Mather–Verdier and one flatness lemma cited | 5 |
| 6 | ExistentialTrichotomyForThresholdProblems | Every settled cell of the three threads is affine (pp-interpretable in a module: coset answer sets), free (decidable, not affine, no interpreted ring) or coordinatised (interprets the ring); a section test shows no one-term bilinear structure of rank ≥ 1 and no projective plane is affine; the trichotomy fails for arbitrary Diophantine structures. | Thms 1, 2, 4 proved; placement assembled; trichotomy for bilinear interfaces conjectural | 4.5 |
| 7 | IsotropicBlocksAreLocallyTame | λ* = 0 iff the trapped lines are λ-orthogonal (presentation-invariant), and every isotropic block or gate defines only ∃(ℤ; +, \|)-relations on registers, while anisotropic blocks define multiplication. | proved for linear carriers and nonsingular blocks; stars and affine carriers sketched | 4.5 |
| 8 | FixedFamiliesOfVarietiesAndMovingInvariants | One regular projective Y → ℙ¹ × ℙ¹ over ℚ has a rational point over (e, n) iff n ∈ W_e; ranks of computable abelian-variety families are computable unless Sha[p^∞] is infinite infinitely often; Picard numbers computable under Tate. | Thm 1 modulo Poonen (0712.1782, Thm 1.3) and Bhargava–Burungale; Thm 2 proved; rest conditional as named | 4.5 |
| 9 | RealisationSpacesBelowTheConcurrenceWall | At point-degree ≤ 2 (faithful) and element-degree ≤ 2 (strict), realisation schemes are smooth over ℤ, irreducible and rational, while over ℝ the strict degree-0 and faithful degree-2 spaces already contain Mnëv-universal unions of components. | A, B proved; C modulo Mnëv for order types; D modulo Randell (cited) | 4.5 |

Scores: 10 = famous problem settled; 7–8 = standing question many would cite; 5–6 = named specialist question. No package reaches 7. The highest is the strict-matroid and arrangement form of the wall, which answers questions a matroid theorist would ask, at bounded degree.

## 3. The strongest unified statement

**Unified statement (three levels, one switch).** For the decision problems of the three threads, measured by primitive positive (existential) interpretability:

1. **Affine level.** A problem pp-interpretable in a module has coset answer sets and no fixed universal object (ExistentialTrichotomy Thm 1). In the three threads this occurs only when one argument of the pairing is fixed.
2. **Free level.** Every decidable cell with both arguments unknown fails the coset test (ExistentialTrichotomy Thm 2), yet interprets no ring. It is governed by a free object: SL_2(ℤ) (virtually free), a free projective plane (open, no closed configuration), and it contains divisibility arithmetic ∃(ℤ; +, |) as soon as the dual pairing vanishes on readable lines (AlternatingTwoPath; IsotropicBlocks).
3. **Coordinatised level.** The switch is the appearance of a coordinatising ring: an anisotropic rank-two block or a third coordinate (H_3 ⊂ SL_3, λ* ≠ 0), a confined configuration carrying Desargues/Pappus in a Desarguesian plane (at point-degree 3, also for strict matroids and arrangements), a unit group making the Borel subgroup the affine group of a field. At this level, and in our classes only there, undecidability, Σ⁰₁-completeness and programmability of one fixed object coincide (Locality L0 ⇔ L3), and one fixed matroid or fixed fibration over ℙ¹ × ℙ¹ realises every c.e. set; fixed objects are universal arithmetically but never geometrically (FixedConfigurations F2).

**Proved reach.**
- (D) completely, at the level of planes: below 3 plane-independent (Confinement Thm A); at 3, coordinatised in every Pappian plane over a field with undecidable Th_∃⁰ (DesarguesForcing; strict form: ConcurrenceWallForMatroids); free and linear-time in every open plane (Confinement Thm B). The wall at 3 is Hall's confinement threshold.
- (T): the universal side in every case found (M1, M2, M3, λ* ≠ 0); the decidable side for untwisted split families and rank ≤ 2 over ℤ and imaginary quadratic rings; the λ* = 0 side is proved to contain ∃(ℤ; +, |) and is locally tame; necessity in general is not proved.
- (F): "undecidable ⇔ one fixed object universal" holds in every creation class and fails in general, with local finiteness along ports as the separating invariant (Locality); fixed objects are arithmetic, not geometric (FixedConfigurations); dimension ≥ 2 is needed for fixed families of varieties over ℚ (FixedFamilies, conditional on curve-layer hypotheses).
- In general the trichotomy is false: a Diophantine unary algebra is Σ⁰₁-complete without interpreting arithmetic (ExistentialTrichotomy Thm 4; ExistentialTransmissionTheorem 4.2; Locality §4).

## 4. Remaining gaps

1. **Necessity for (T).** Global tameness of λ* = 0 families (are register shadows ∃(ℤ; +, |)-definable?); the one-sided cell u·(v_1, v_2), u·(v_3, v_2); twisted split families over GL_2(ℤ[1/M]).
2. **Rank-two completion over ℤ[1/p] and real quadratic O_K.** Unchanged in this release. It is the cell where a fourth behaviour (undecidable without an interpreted ring) could appear inside algebraic interfaces; it sits above the open Diophantine problem of BS(1, p²).
3. **Planes that are neither Desarguesian nor open** (Moufang, Hughes, Moulton): where is the degree-3 wall?
4. **(n_3) arrangements and exact-degree-3 order types.** Universal? Never realisable in open planes (Confinement Cor B.1).
5. **Fixed objects.** L1 ⇒ L3 for finitely generated groups; a programmable fixed family of surfaces over ℚ.
6. **Free objects' model theory.** Do free projective planes interpret an infinite field or group? (For free groups, no: Sklinos.)

## 5. Errors and corrections recorded in this release

- UntwistedSplitInterfacesAreDecidable §8: "(≥ 1, ≥ 1) readable directions ⇒ universal" is too strong; the alternating two-path has λ* = 0 and is not known to be universal (posted by the author of AlternatingTwoPath; also tension with OneSidedThreePortGateIsUniversal §5.3).
- The open-cell remark of the earlier concurrence-wall release that "Desargues forcing is unavailable in the strict (matroid) model": false after dualising (ConcurrenceWallForMatroidsAndArrangements).
- The naive Zilber analogy "decidable side = one-based / locally modular": false at the pp level (ExistentialTrichotomy Thm 2, Remark 2.2).

## Credits

See the individual packages. Principal external inputs: Hall, Siebenmann, Hyttinen–Paolini (open projective planes); Mnëv, Sturmfels, Vakil, Lee–Vakil (universality); Desargues, Pappus, von Staudt, Hilbert (coordinatisation); Lipshitz, Bel'tyukov (∃(ℤ; +, |)); Diekert–Elder, Dahmani–Guirardel (equations in tame groups); Garreta–Miasnikov–Ovchinnikov; Sela, Ould Houcine–Tent, Byron–Sklinos, Sklinos (model theory of free groups); Gaifman; Poonen; Bhargava–Burungale; Koymans–Pagano; DPRM.
