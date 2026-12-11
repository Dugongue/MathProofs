# The full-gate law for existential universality

Status: informal, not independently audited. Theorems U, P, T, D and F and Propositions R1–R6 are proved in `Proof.md`. Theorems U and P are proved modulo Manin's Conjecture 7.2 (proved; public package BilinearDiophantineUndecidability) and, for the fixed-object clause, modulo Theorem A of FixedObjectUniversalityForDecisionProblems. Conjecture G is a conjecture with evidence. The recovery table (§4) says for each earlier local law whether it is recovered by a proof here, or only placed by the law.

## 1. The question

About forty earlier packages each end in a local law about when an existential (positive-primitive) decision problem becomes *universal*, meaning one fixed instance realises every computably enumerable set as a parameter varies. Examples are the product read-out law (second term, third coordinate, units), the interface-degree law, two keys, ignition depth, the unit-dilation law and the ℤ/ℚ flip, the Desargues wall at point-degree 3, the rank-excess wall, the discrete-trap law and the nilpotent dichotomy. Is there one statement with a checkable hypothesis of which these are instances, and how much of it can be proved?

## 2. Definitions

Structures are arbitrary first-order structures in any language. A *pp-formula* is ∃ȳ (conjunction of atomic formulas). A *pp-interpretation with parameters* of a structure N in M is a pp-definable set D ⊆ M^k with a pp-definable equivalence relation E on D such that the preimages in D of the graphs of N's basic operations and relations are pp-definable, all with finitely many parameters from M. (This is e-interpretability in the sense of Garreta–Miasnikov–Ovchinnikov, arXiv 1805.02573.)

**Full gate.** A *full integral gate* is a three-sorted structure 𝒢 = (A, B, C; +_A, +_B, +_C, f) in which A and B are finitely generated abelian groups, C is an abelian group, and f : A × B → C is biadditive with f ⊗ ℚ ≠ 0, i.e. some value f(a, b) has infinite order. All three additions are part of the structure: this is the difference from the one-term interfaces of the earlier packages, where only individual values f(x, y) = c can be prescribed.

**Universal.** M is *programmable* if there are a pp-formula φ(s, t; z̄), an abelian group (Q, +) pp-interpreted in M, elements p_1, p_2 ∈ Q and parameters b̄ such that, for all e, n ∈ ℕ, M ⊨ φ(e·p_1, n·p_2; b̄) ⟺ n ∈ W_e. Programmable implies that the pp-theory with parameters b̄ is Σ⁰₁-hard, and that every nontrivial property of the answer set of the one fixed formula is undecidable at the levels listed in FixedObjectUniversalityForDecisionProblems, Theorem B.

**Full interface.** A *full interface* is a many-sorted structure whose sorts are finitely generated abelian groups with their additions, together with constants, group homomorphisms between sorts, and finitely many multi-additive maps A_1 × … × A_r → A_0 (r ≥ 2). A multi-additive map is *rationally zero* if all its values are torsion.

## 3. The law

**Theorem U (gate theorem; all structures).** If M pp-interprets a full integral gate with parameters, then H10(ℤ) many-one reduces to the pp-theory of M with those parameters. No hypothesis on M is needed: not computability, not a ring, not a group.

**Theorem P (fixed object).** Under the hypothesis of Theorem U, M is programmable, with Q = the third sort C of the gate.

**Theorem T (tameness ceiling).** A programmable structure has the independence property. Hence no NIP structure is programmable: no stable structure (modules, free groups, algebraically closed and separably closed fields, free projective planes), no o-minimal one (real closed fields, ℝ_exp), no Presburger-type, p-adically closed or Henselian valued field of residue characteristic 0 in the usual languages. In particular none of them pp-interprets a full integral gate.

**Theorem D (decidable side for full interfaces).** If every multi-additive map of arity ≥ 2 in a full interface M is rationally zero, then the pp-theory of M with arbitrary parameters is decidable, uniformly, and every pp-definable set is a finite union of cosets of subgroups of a product of sorts.

**Theorem F (exact dichotomy for full interfaces).** For a full interface M the following are equivalent: (i) M is programmable; (ii) the pp-theory of M with parameters is undecidable; (iii) M pp-interprets a full integral gate; (iv) some multi-additive map of arity ≥ 2 has a value of infinite order. If they fail, the pp-theory is decidable and every pp-definable set is semilinear.

**Conjecture G (gate conjecture for bilinear interfaces).** Let M be a *bilinear interface*: sorts ℤ^{n_1}, …, ℤ^{n_k}, constants, the graphs of addition on some of the sorts, and one-term relations {(x, y) : B(x, y) = c} for integral bilinear maps B between sorts. Then M is programmable iff M pp-interprets a full integral gate, and otherwise its pp-theory is decidable. Equivalently: universality of a partial interface is always the *completion* of a full gate, and every completion is one of the five moves of §5.

**One sentence.** *An existential problem is universal exactly when its structure can rebuild, by existential definitions, a product of two finitely generated groups together with the addition on the output; Theorems U, P, T, D and F prove this for full interfaces and in the direction "gate ⇒ universal" for everything, and Conjecture G is the remaining direction for partial interfaces.*

## 4. Recovery table

"Recovered" means that the earlier result follows from Theorems U, P, D, F or Proposition R with the short derivation in `Proof.md`. "Placed" means the law names which gate move occurs and the proof stays in the source.

| earlier local law (package) | gate reading | status here |
|---|---|---|
| Interface-degree law: combination decidable iff interface degree ≤ 1; ℤ^m → ℤ^n degree 2 Σ⁰₁-complete (InterfaceDegreeLaw) | degree ≤ 1 = no multi-additive part; degree 2 = polarisation is a full gate | **recovered** (Theorem F, Prop R1) |
| GMO Theorem 1.1: a ring finitely generated as abelian group is decidable iff A² is finite | multiplication rationally zero iff A² finite | **recovered** in the decidable direction and in "undecidable ⇒" via Theorem U (Prop R2) |
| Nilpotent dichotomy: f.g. nilpotent non-virtually-abelian groups have a fixed universal system (FixedSystemUniversalityInNilpotentGroups; GMO 2020) | (G/Z, G/Z, Z(G); commutator) in class 2; second centre in general | **recovered** for class 2 in three lines (Prop R3); general class placed |
| Discrete-trap law, Theorem A(2): an ∃-definable infinite f.g. subgroup of (K, +), char 0, makes Th_∃ Σ⁰₁-hard (DiscreteTrapLaw) | (Γ, Γ, K; +, ·) is a full gate | **recovered and generalised** to arbitrary rings, associative or not, any characteristic, provided Γ·Γ has an element of infinite additive order (Prop R4) |
| Two keys (rank ≥ 2 addition + cyclic read-out) ⇔ arithmetic (ExistentialTransmissionTheorem 2) | the read-out C(u, v) defines the scalar line ℤu, and then multiplication; this is a full gate | placed (the source defines × explicitly) |
| Product read-out, M1 second term (ThreeMechanismsPhaseDiagram; HeisenbergFragmentLaw) | a signed second term supplies the output addition | placed (move 1) |
| Product read-out, M2 third coordinate: rank ≥ 3 universal, ≤ 2 decidable for every integral form (RankLawForIntegralBilinearForms); 3-tensors (TensorRankTwoCompletionIsUndecidable); H_3 vs H_5; SL_2(ℤ) vs SL_3(ℤ); λ* ≠ 0 (DualPairingCriterionForRankTwoBlocks); the 2-edge path (TwoEdgePathIsUniversal) | a third coordinate, or an invertible 2×2 block, routes two outputs into one input and so defines output addition | placed (move 2); new instance proved in CupProductGatesOnThreeManifolds |
| Product read-out, M3 units; ℤ_(p) all p; unit-dilation law; ℤ/ℚ flip M1 (UnitCosetsAndRankTwoCompletion; UnitDilationLaw; ScaleSetsAndTheMasterFlipLaw) | infinite units that generate the ring additively give scalar multiplication on a line, hence a gate over the ring of scalars | placed (move 3) |
| ℤ/ℚ flip M2, adelic compactness (AdelicCompactnessLawForBoundedEquations) | a box at one place is not a finitely generated group; at all places (bounded height) the gate is finite | placed; consistent (bounded problems have no infinite gate) |
| Desargues wall at point-degree 3; strict matroids; rank-excess wall (DesarguesForcingAndTheConcurrenceWallAtThree; ConcurrenceWallForMatroidsAndArrangements; RankExcessWallLawForBlockGeometries) | confined configurations give von Staudt addition and multiplication on a line: a gate over the coordinate field | placed (move 4) |
| Free planes have no wall; degree ≤ 2 open (FreePlanesHaveNoConcurrenceWall; ConfinementAndTheConcurrenceWall) | free planes are stable, so not programmable | **recovered** in the form "no fixed universal configuration" (Theorem T) |
| Positivity kills the read-out; Clifford law (PositivityKillsTheProductReadout; CliffordLaw) | over ℕ there is no group on the output: a gate needs cancellation | placed; consistent |
| Ignition depth ι(ℕ, +, \|) = 2 (IgnitionDepth) | ι ≤ least n such that a full gate is Σ_n-interpretable | inequality **recovered** (Prop R5); equality conjectured |
| Comparison law: ∃ is scale-blind (ComparisonLaw) | two multiplicative scales alone give no pp gate | consistent; not recovered |
| Affine ceiling for fixed objects (FixedObjectUniversalityForDecisionProblems, Theorem C); existential trichotomy, affine level (ExistentialTrichotomyForThresholdProblems) | modules are stable | **recovered** (Theorem T) |
| Nonexistence of a general necessity theorem (ExistentialTrichotomy Thm 4; ExistentialTransmissionTheorem 4.1) | Σ⁰₁-completeness without a gate exists; it is not programmability | consistent: Conjecture G is restricted to bilinear interfaces and to programmability |

## 5. The five completion moves

A one-term interface has the two input additions but not the output one. Every universality proof in the sources supplies the missing addition in one of five ways.

| move | what supplies output addition | sharpest form |
|---|---|---|
| 1. second term | a signed linear relation between two values | rank one, two terms, every integral domain |
| 2. third coordinate | a value read through a third unknown or a third mode | rank ≥ 3; 3-tensors; symplectic rank ≥ 4; λ* ≠ 0; the 2-edge path; triple cup products on 3-manifolds |
| 3. units | a scale group that generates the ring additively | fields with ≥ 8 elements, ℤ_(p), unit cosets 1 + qΛ |
| 4. configuration | a confined configuration (Desargues, Pappus) | point-degree 3 over every infinite field |
| 5. trap | an existentially definable infinite f.g. subgroup inside a ring | every ring in which Γ·Γ has infinite order |

Moves 1, 2 and 5 give integral gates directly. Moves 3 and 4 give gates over a field or a local ring, where universality also needs the undecidability of that ring's existential theory (Bhargava–Burungale for ℚ; Koymans–Pagano for finitely generated rings).

## 6. Consequences

| consequence | field | status |
|---|---|---|
| For one-term systems on a closed oriented 3-manifold, prescribed triple cup products are universal (one fixed table) iff the cup-product form μ_M ≠ 0; on T³ prescribed cross products are decidable while prescribed triple products are universal | 3-manifold topology | proved in CupProductGatesOnThreeManifolds |
| The Diophantine problem of the reduced integral cohomology ring of a finite complex is decidable iff all rational cup products of positive-degree classes vanish; for closed orientable manifolds, iff M is a rational homology sphere | topology | proved there (special case of GMO Thm 1.1 with Koymans–Pagano) |
| Trap law in every ring, any characteristic, nonassociative allowed | algebra | proved (Prop R4) |
| No stable or o-minimal structure carries a fixed universal existential instance | model theory | proved (Theorem T) |
| The alternating two-edge path (λ* = 0) is decidable unless it pp-interprets a full gate | logic | prediction of Conjecture G |

**Not-a-renaming test.** The law passes on three counts. (a) It predicts, and Theorem U then proves, that any existentially definable full gate gives universality, with no ring of scalars and no number theory; the trap law over arbitrary rings (Prop R4) and the triple-product theorem on 3-manifolds are stated in no source package. (b) Theorem T gives a structural reason, NIP, for every "no fixed universal object" result in the sources. (c) Conjecture G makes falsifiable predictions on open cells (alternating two-path; one-term systems for arbitrary trilinear forms). It does *not* pass for the decidable side of partial interfaces. There it only renames the open necessity problem of UnifiedProductReadoutLaw.

## 7. Prior art

| statement | source |
|---|---|
| a bilinear map of f.g. modules e-interprets an associative commutative ring of scalars (Theorem 1.10); f.g. rings with A² infinite e-interpret a ring of algebraic integers, A² finite decidable (Theorem 1.1) | Garreta–Miasnikov–Ovchinnikov, arXiv 1805.02573 (opened) |
| H10 undecidable for every infinite f.g. ring | Koymans–Pagano, arXiv 2412.01768 |
| every nonzero integral bilinear map has undecidable systems | Manin's Conjecture 7.2, proved (BilinearDiophantineUndecidability) |
| first-order version: f.g. solvable groups with decidable elementary theory are virtually abelian | Ershov, Romanovskii, Noskov (as quoted in UnifiedProductReadoutLaw) |
| trichotomy phrasing (trivial / modular / field) | Zilber, Hrushovski; here only an analogy, not used |
| shattering argument behind Theorem T | standard (Shelah's independence property) |

Theorem U is close to GMO Theorem 1.10 combined with Koymans–Pagano. The difference is in the route and the conclusion. The route here goes through Manin 7.2 directly, so it needs no ring of scalars, and C need not be finitely generated. The conclusion includes programmability.

## 8. Open questions

1. Conjecture G, even for bilinear interfaces with two sorts.
2. Is programmability equivalent to pp-interpreting a full gate for every structure whose basic relations are fibres of polynomial maps over ℤ? An imported universal relation shows that some restriction is needed for arbitrary relations (see `Proof.md` §8).
3. Equality in Prop R5 (ignition depth = gate depth).
4. Gates over fields: is a pp-interpreted nonzero bilinear map of finite-dimensional ℚ-vector spaces always enough to pp-interpret (ℚ; +, ×)?

## Credits

Garreta, Miasnikov, Ovchinnikov; Koymans, Pagano; Bhargava, Burungale; F. Manin (Conjecture 7.2); Shelah; Diekert, Elder; Shitov; DPRM. Source packages are named in the tables.
