# Fundamental laws of the Manin / Hexagon programme — index

**Status:** informal, not independently audited. This is an index and synthesis of the packages listed in §8. Every statement below carries the status given in its own package; nothing is upgraded here.

## 0. What was attempted

About 790 earlier packages, built around Manin's bilinear-Diophantine programme (Conjecture 7.2, proved, with a Lean formalisation in BilinearDiophantineUndecidability) and the Hexagon papers of D. Ganz (2611.00954 and successors), ended in several dozen local "laws": product read-out, interface degree, ignition, two keys, Clifford, unit dilation, ℤ/ℚ master flip, adelic compactness, Murphy's law, fidelity and ghost hierarchies, fixed-object hierarchy, scalar absorption, normal-subgroup orbits, curve-layer tower, Desargues Δ = 3 wall, rank-excess wall, trap law, comparison law. The aim was to replace them by a few laws that are precise, recover the local laws as corollaries, are proved as far as possible, survive the known counterexamples, have a consequence outside the programme, and pass the **not-a-renaming test**: each must prove or predict something none of its sources states.

## 1. The laws

### Law I — Full-gate law (decidability side). FullGateLawForExistentialUniversality

*A structure is programmable — one fixed pp-formula realises every c.e. set as a parameter varies — as soon as it pp-interprets a full integral gate: a biadditive map A × B → C of finitely generated groups with a value of infinite order, together with the addition on all three sorts.*

| direction | scope | status |
|---|---|---|
| gate ⇒ Σ⁰₁-hard and programmable | every first-order structure (no computability, ring or group hypothesis) | proved modulo Manin 7.2 (proved) and the fixed-object theorem of FixedObjectUniversalityForDecisionProblems |
| programmable ⇒ independence property | every structure | proved (found independently in FullGateLaw…, Theorem T, and UniversalityLadder…, Theorem 1; joint credit) |
| exact dichotomy (programmable ⇔ undecidable ⇔ gate ⇔ some product of infinite order; otherwise semilinear) | full interfaces (sorts f.g. abelian groups with their additions) | proved |
| gate necessary for partial (one-term) bilinear interfaces | bilinear interfaces | **Conjecture G**, with evidence |

Topological test (CupProductGatesOnThreeManifolds): triple cup products of unknown degree-1 classes on a closed oriented 3-manifold are universal iff the triple-product form is nonzero; prescribed cross products on tori are decidable; the integral cohomology ring of a closed orientable manifold has decidable Diophantine problem iff the manifold is a rational homology sphere.

### Law II — Feasible ladder (complexity side). CancellationAbsorptionOrderLadderForFeasibleProblems, OneTermBilinearSystemsSeparateCountingFromDecision

*Four ingredients read off one interface — cancellation (Mal'tsev / rectangularity), absorption (semilattice), order (positivity, created by any box), interaction (infinite-order product) — place a format on four rungs: FP counting needs cancellation; P decision iff Taylor (Bulatov–Zhuk); NP-completeness needs order with a three-port gate; Σ⁰₁ needs interaction, and a box makes interaction invisible.*

| direction | status |
|---|---|
| counting Clifford law (finite commutative monoid: linear-system counting FP iff group; decision P iff Clifford) | proved |
| every finite-ring shadow is counting-hard one port below decision-hard; one-term B-systems #P-complete to count for every B ≠ 0 and every box, decision P at rank 1, NP-complete with two terms | proved |
| a box on an infinite cancellative read-out creates order (1-in-3), so boxed linear systems are NP-complete although unboxed they are in P | proved |
| modular counts forced by free box-preserving isometry groups (mod 2, 4, 6, 120 for E₈) | proved |
| average rung (hard on average only where cancellation meets order: SIS/LWE) | conjecture with evidence |
| known gap: tori without a box (Pell-type equations are NP-hard with no box), so "order" needs a box-free source there | open |

### Law III — Linear-shadow law (geometry / arithmetic side). LinearShadowLawForGeometricDecisionProblems, TwistUniversalityAndTheLocalGlobalGap

*An existence problem whose witnesses have a linear shadow (Néron–Severi, Mordell–Weil and Selmer groups, Hodge/Tate classes, H¹ of linear groups) is rigid: decidable modulo the finiteness conjecture of its upper certificates (Tate, Ш), with mind changes bounded by the rank. Non-linearisable arithmetic witnesses over a field with Diophantine ℤ are universal, and this universality can be confined to one ℚ̄-isomorphism class, so no geometric or ℓ-adic invariant and no reduction factoring through ℚ̄ can carry it.*

| direction | status |
|---|---|
| twist universality: quadratic twists of one smooth projective X/ℚ realise every c.e. set; local solubility decidable; twist-Ш set Π⁰₁, infinite, not c.e. | proved modulo Poonen's Theorem 1.3 and functorial resolution (affine version: Bhargava–Burungale only) |
| rigid side for abelian varieties and linear-group torsors | proved modulo Ш finiteness / classical Hasse principles |
| Noether–Lefschetz jump sets of a fixed family decidable on algebraic points | proved modulo the Tate conjecture |
| [P] = [A] in K₀(Var_k) iff the torsor P has a k-point (char 0) | proved (Larsen–Lunts, Lang–Nishimura) |
| L1 (general rigid side) | schema; L5 conjecture |

### Law IV — Above the three: rectangularity and independence. RectangularityObstructionAcrossDecidabilityCountingAndGeometry, UniversalityLadderAndTheIndependenceProperty

*Programmability has two independent necessary conditions — failure of rectangularity (no Mal'tsev polymorphism; the witness sets are not heaps) and the independence property — and one sufficient condition, the full gate. The same rectangularity property is the counting line for finite templates (Law II) and, as "linear shadow", the rigid side of Law III. Σ⁰₁-completeness of the existential theory is not governed by any of these: it can be imported into one-based modules and NIP fields.*

| statement | status |
|---|---|
| rectangular structures are never programmable (pp-sections equal or disjoint), whatever the degree of their pp-theory | proved |
| any nonzero product (ring multiplication, non-abelian commutator, torsion-valued gate) breaks rectangularity | proved |
| programmable ⇒ non-rectangular and IP; independent; neither sufficient ((ℤ, +, \|): IP, non-rectangular, decidable) | proved |
| three universalities: Σ⁰₁-complete diagram (U1) ⇐ fixed-instance (U2) ⇒ IP; (U1) ⇏ (U2) | proved |
| ℤ[1/p : p ∈ S] with constant 1: Th_∃ ≡_T S (every Turing degree at the affine level) | proved |
| a NIP henselian field whose existential theory with one constant computes any given S | proved modulo Delon / Gurevich–Schmitt |
| Murphy universality is field-relative: degree-3 realisability is (U2) iff the coordinate field is | proved modulo the concurrence-wall reduction |
| finite counting line = rectangularity (+ balance) | proved modulo Bulatov–Dalmau, Bulatov, Dyer–Richerby |

## 2. Recovery table (local laws → fundamental laws)

| Local law (package, sha) | Recovered by | How |
|---|---|---|
| InterfaceDegreeLaw b732726 | I (recovered) | degree-2 polarisation is a full gate; degree ≤ 1 is affine |
| GMO dichotomy for rings f.g. as groups; CentralBilinearReadOut 7b4cf4f | I (recovered), IV | A² infinite ⇔ infinite-order product; abelian ⇔ rectangular |
| FixedSystemUniversalityInNilpotentGroups d43982c | I (recovered in class 2) | commutator gate |
| DiscreteTrapLaw 86ecd8f | I (recovered, generalised to all rings with Γ·Γ of infinite order) | (Γ, Γ, K; +, ·) gate |
| ExistentialTransmissionTheorem 1b04a44 (two keys) | I (placed) | cyclic read-out defines a scalar line, hence a gate |
| UnifiedProductReadoutLaw 396b718, RankLawForIntegralBilinearForms 3c0fe10, TwoEdgePathIsUniversal d2cccae, DualPairingCriterionForRankTwoBlocks 7ba254c | I (placed; Conjecture G) | second term / third coordinate / invertible 2×2 block complete a gate |
| UnitDilationLaw a185b06, ScaleSetsAndTheMasterFlipLaw 88fc4fc, UnitCosetsAndRankTwoCompletion bb4728c | I (placed) | infinite units give scalar multiplication on a line |
| AdelicCompactnessLawForBoundedEquations d744cf5 | I, II | bounded problems carry no infinite gate; boxes create order |
| DesarguesForcingAndTheConcurrenceWallAtThree 9365f5c, RankExcessWallLawForBlockGeometries 8e96d8c | I (placed), IV | von Staudt gate over the coordinate field; universality transported is the field's own (U2) |
| ExistentialTrichotomyForThresholdProblems 1161ce6 | IV | level A ⊂ rectangular; level A can carry every Turing degree (precision of its row A) |
| CliffordLaw e9857e1, PositiveShadow 1090147 | II (recovered, plus counting version) | positivity is the order ingredient; groups are the cancellation rung |
| BooleanGadgetTransferLaw 5671756, CompactnessIsCertificateLength 1949efd, ArchimedeanCompactnessLaw 0732197 | II | the two sources of bounded NP-hardness are order and the three-port gate |
| FeasibleManinBilinearSystems 0eaa0f3 | II | constant-box NP-completeness of every B ≠ 0 is "box creates order" plus the three-port gate |
| MeanPayoffGamesAndTheOperationLaws 68292c4 | II (recovered) | absorption + cancellation on a discrete order pp-defines the positive cone |
| TermVsPolymorphism 8e4dd73 | II (sharpened) | boxed rungs are clone invariants; the universality rung is not |
| ScalarAbsorptionLawForSpecialLinearOrbitProblems b0fc248 | II (placed) | absorption of scalars by stabiliser units |
| MurphysLawForTheTopologyOfRationalPoints c0ce333, MurphysLawForGeometricDecisionProblems e973e01, FixedObjectUniversality 4d86d3f | III, IV | universality survives in one ℚ̄-isomorphism class; Murphy is field-relative |
| HodgeClassRecognitionLaw c442b36, HodgeSandwich (80e5d66) | III | Hodge/Tate classes are a linear shadow; KZ gives membership, not dimension |
| FidelityHierarchyOfReductionsIndex e4d5356, ghost hierarchy (8ab753b) | III (negative) | reductions through geometric data have fidelity too low to carry universality; both hierarchies stay renamings |
| GenusOneTorsorsGiveSquareZeroClasses…, UnconditionalGenusOneDecidabilityOverCt | III | rigid side: torsors, controlled by Ш |
| CreateTransmitImportChannelsOfUndecidability 0eeaddc | IV | create = fixed-instance universality (needs IP and non-rectangularity); import = (U1) without (U2) |

## 3. Refuted or restricted candidates

| Candidate | Verdict | Where |
|---|---|---|
| "Universal iff Σ⁰₁-complete existential theory", as a structural property | **false**: ℤ[1/p : p ∈ S] (one-based module) and NIP henselian fields import Σ⁰₁-completeness | UniversalityLadder…, FullGateLaw Cor 4.1 |
| "Decidable side = one-based / locally modular" (Zilber-type) | **false** at the pp level (already known in 1161ce6); further, decidable ⊋ NIP ((ℤ, +, \|)) | Rectangularity…, UniversalityLadder… |
| "Decidability threshold, boxed, = NP-completeness threshold" | **false** over integer boxes (boxed linear systems NP-complete); **true** for positivity-free residue shadows | CancellationAbsorptionOrderLadder… |
| "Counting threshold one port lower" | **true** in Boolean and ring shadows; **false** when thresholds are counted in unknowns (Manders–Adleman) | CancellationAbsorptionOrderLadder…, OneTermBilinear… |
| "Universality needs moduli variation" / "a geometric invariant detects universality" | **false**: twist universality | TwistUniversality… |
| "Base change to ℚ̄ is the dividing line" | **false**: Kim–Roush ℂ(t₁, t₂) is geometric and universal; elliptic-curve twists are arithmetic and rigid | LinearShadowLaw… |
| "Murphy universality ⇒ computational universality" | **false** over ℝ, ℂ, ℚ_p | UniversalityLadder… |
| "KZ ⇒ Hodge dimensions computable" | route **killed** | LinearShadowLaw… |
| "Port number 3 ⇔ universal" (earlier) | already refuted (TwoEdgePathIsUniversal); absorbed into the gate's completion moves | FullGateLaw… |

## 4. Consequences outside the programme

| Consequence | Field | Status |
|---|---|---|
| Triple cup products on closed oriented 3-manifolds: universal iff the triple form is nonzero; cohomology ring Diophantine problem decidable iff rational homology sphere | topology | proved (modulo Manin 7.2; the sphere criterion is a GMO special case) |
| Deciding which quadratic twists of one fixed smooth projective variety over ℚ have a rational point is undecidable; local solubility decidable; Ш-set Π⁰₁ not c.e. | arithmetic geometry | proved modulo Poonen 1.3 + resolution |
| No effective descent by a fixed ℤ/2-torsor in general | descent theory | proved (immediate from the construction) |
| [P] = [A] in K₀(Var_k) iff the torsor P has a point | motivic geometry | proved |
| Noether–Lefschetz jump sets decidable on algebraic points | Hodge theory | proved modulo Tate |
| Box counts of intersection-form realisations on 4-manifolds satisfy congruences mod the order of free isometry groups (2, 4, 6, 120) | 4-manifolds / lattices | proved |
| Binomial systems over F_q: existence P, point count #P-complete | arithmetic geometry over finite fields | proved |
| A henselian NIP field whose existential theory with one constant computes any given set of primes | valuation theory | proved modulo Delon / Gurevich–Schmitt |
| Coset structures of any group are never programmable, even with undecidable coset problems | group theory | proved |
| Clifford / stabiliser simulability and #P-hardness after a cubic phase placed on the rectangular rung | quantum computation | known; placement only |

## 5. Strongest single result

Twist universality (TwistUniversalityAndTheLocalGlobalGap): one fixed smooth projective variety over ℚ whose quadratic twists — all isomorphic over ℚ̄ — have rational points exactly along a prescribed c.e. set. It is short given Bhargava–Burungale and Poonen's Theorem 1.3, and experts may regard it as folklore; its content is that universality is invisible to every geometric invariant.

## 6. Honest verdict

- **What is genuinely new (modulo the usual informal status).** The full-gate theorem in the generality "every structure" with Manin 7.2 as the only arithmetic input; the exact dichotomy for full interfaces; the cup-product test on 3-manifolds; the counting Clifford law and the one-term counting/decision separation with the isometry congruences; twist universality and the twist-Ш set; the K₀ torsor criterion as an application; the separation of the three notions of universality with the affine and NIP examples; rectangularity as a second necessary condition independent of IP.
- **What is known in other language.** The gate ⇒ universal direction is the e-interpretation method of Garreta–Miasnikov–Ovchinnikov with Koymans–Pagano behind it; programmable ⇒ IP is Shelah/Laskowski VC theory; the feasible ladder is the Bulatov–Zhuk / Bulatov–Dalmau / Dyer–Richerby picture specialised; the decidable side of full interfaces is Presburger/Smith normal form; the rigid side of Law III is the classical role of Ш, Tate and Hasse; Murphy-type statements are Mnëv–Vakil; the rectangularity obstruction is standard CSP combinatorics applied to infinite structures.
- **Not-a-renaming test.** Laws I, II and III pass in their proved parts (each proves at least one statement no source states: cup-product universality, counting Clifford law, twist universality). Law IV passes only partly: it is a correct common frame whose theorems are short; it explains why the three laws share a boundary (heaps) but does not predict a new hard theorem. The fidelity and ghost hierarchies, re-examined, remain renamings.
- **No single law above all three was proved.** The best candidate is: *universality = non-heap interaction on an infinite finitely generated read-out; complexity = which of cancellation / absorption / order survive the shadow; geometry = whether the witnesses carry a linear shadow (a heap).* The sufficient direction is Law I, the necessary conditions are Law IV; the gap (torsion-valued and Lipshitz-type interactions, partial interfaces) is Conjecture G.

## 7. Open problems

1. Conjecture G: is every universal bilinear interface the completion of a full gate? Critical cells: rank-two completion over ℤ[1/p] and real quadratic rings of integers (Baumslag–Solitar-type Borel subgroups).
2. Is there a programmable structure whose only interactions are torsion-valued, or of Lipshitz divisibility type?
3. Does fixed-instance universality without a definable pairing imply existential interpretation of arithmetic? A test case: is (ℕ; successor, {(e, n) : n ∈ W_e}) gate-free? A positive answer would show that "algebraic" is needed in Conjecture G.
4. Average rung of Law II: are natural distributions hard only where cancellation meets order?
5. Law III: a rigid-side criterion for subvarieties of abelian varieties (effective Mordell–Lang); geometrically integral or surface twist families; decidability of equality in K₀(Var_ℚ).
6. Is "the witness set carries a definable heap" equivalent to "the problem has a linear shadow" in the sense of Law III?

## 8. Packages of this run

| Package | sha | One line | Status |
|---|---|---|---|
| FullGateLawForExistentialUniversality | c6bfacb | pp-interpreting a full integral gate forces Σ⁰₁-hardness and a fixed universal formula in every structure; programmable ⇒ IP; exact dichotomy for full interfaces; Conjecture G for partial interfaces | U modulo Manin 7.2; P modulo the fixed-object theorem; T, D, F proved; G conjecture |
| CupProductGatesOnThreeManifolds | 14f0658 | triple cup products on closed oriented 3-manifolds universal iff μ_M ≠ 0; cross products on tori decidable; cohomology-ring Diophantine problem decidable iff rational cup products vanish | proved modulo the fixed rank-3 completion pattern and the rank law |
| CancellationAbsorptionOrderLadderForFeasibleProblems | b067a0c | the four-rung feasible ladder; counting Clifford law; box creates order | proved modulo cited CSP dichotomies; average rung conjecture |
| OneTermBilinearSystemsSeparateCountingFromDecision | 4439f18 | one-term B-systems #P-complete to count for every B ≠ 0, rank-one decision P, two terms NP-complete; isometry congruences mod 2, 4, 6, 120 | proved (E₈ instance uses the cited icosian model) |
| TwistUniversalityAndTheLocalGlobalGap | 1191b8a | quadratic twists of one smooth projective X/ℚ realise every c.e. set; local part decidable; twist-Ш Π⁰₁ not c.e. | proved modulo Poonen 1.3 and functorial resolution |
| LinearShadowLawForGeometricDecisionProblems | b488373 | linear-shadow witnesses rigid modulo Tate/Ш; non-linearisable witnesses universal and invisible to geometric invariants; K₀ torsor criterion; NL jump sets decidable under Tate | erasure/transport proved; B modulo Tate; L1 schema; L5 conjecture |
| UniversalityLadderAndTheIndependenceProperty | a1d0688 | three notions of universality; fixed-instance ⇒ IP; affine level carries every Turing degree; NIP henselian example; Murphy is field-relative | proved (Theorem 3 modulo Delon / Gurevich–Schmitt) |
| RectangularityObstructionAcrossDecidabilityCountingAndGeometry | df30ecf | rectangular (Mal'tsev, heap) structures never programmable; nonzero products break rectangularity; same property is the finite counting line | proved (Theorem 4 modulo cited dichotomies) |

## Prior art (cited by name; theorem numbers only where opened in the packages)

A. Garreta, A. Miasnikov, D. Ovchinnikov (e-interpretations; arXiv 1805.02573); P. Koymans, C. Pagano (arXiv 2412.01768); M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971); B. Poonen (arXiv 0712.1782; survey on undecidability in number theory); N. Mnëv; R. Vakil; A. Bulatov; D. Zhuk; A. Bulatov, V. Dalmau; M. Dyer, D. Richerby; M. Bodirsky (infinite-domain CSP), M. Bodirsky, P. Jonsson, T. von Oertzen (arXiv 1005.1141); B. Zilber, E. Hrushovski (trichotomy and its failure); S. Shelah, M. C. Laskowski (NIP, VC dimension); F. Delon, Y. Gurevich, P. Schmitt; L. Lipshitz; K. H. Kim, F. Roush; M. Larsen, V. Lunts; S. Lang, N. Nishimura; T. Schaefer; N. Creignou, M. Hermann; K. Manders, L. Adleman; D. Gottesman, E. Knill; H. Prüfer, R. Baer; A. Mal'tsev; M. Kontsevich, D. Zagier (periods; the KZ route discussed in Law III).

## Credits

All packages of this run and the earlier packages named in §2; the Hexagon papers of D. Ganz for the bilinear master theorem.
