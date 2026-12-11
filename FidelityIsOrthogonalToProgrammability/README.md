# Fidelity is orthogonal to programmability: retiring the fidelity and ghost hierarchies

**Status:** informal, not independently audited. Theorems 1, 2 and 3 are proved in `Proof.md` (elementary). Theorem 4 restates proved results of earlier packages and is labelled as such. §5 (ghost hierarchy) is a placement plus cited theorems, not new mathematics.

## 1. Question

Two earlier runs built hierarchies of *reductions* rather than problems. The **fidelity hierarchy** (FidelityHierarchyOfReductionsIndex, e4d5356) ranks a reduction by the truncation level n of the solution space it preserves, uniformly in the instance (n = −1: many-one; n = 0: parsimonious; n = 1: equivalence of solution groupoids; ∞⁺: extra structure such as Galois or measure data). The **ghost hierarchy** (NoveltyAuditOfTheGhostHierarchy, 8ab753b) ranks problems by the degree of refutations and realisations in a chosen frame. Both runs judged themselves renamings. The round-1 index of the fundamental laws (b91824b) left them as renamings. The question for this round: turn them into theorems or retire them explicitly, with a criterion — a hierarchy survives only if it distinguishes something the laws distinguish, or the other way round.

## 2. Results

| # | Statement | Status |
|---|---|---|
| 1 | **Orthogonality.** For every structure M and every programmable pp-formula φ of M (Law I's notion: one fixed formula realising every c.e. set), there is a structure M_φ with a Mal'tsev polymorphism and a computable reduction between the instance families of φ and of the problem "∃w U(i, w)" in M_φ, in both directions, which is the identity on witness sets. So the two problems are equivalent at fidelity ∞, naturally and effectively, while φ is programmable and M_φ is not (Law IV). No fidelity level, in any of its uniformities, detects programmability. | proved |
| 2 | **What the levels do transport.** Level −1 transports decidability and Σ⁰₁-hardness (universality in sense U1); level 0 transports counting functions, hence the counting rungs of Law II under polynomial-time parsimonious maps; level 1 (equivalence of solution groupoids with their symmetries) sees an orbit problem as a proposition: the transporter groupoid T(x, y)//Stab(x) is empty or contractible, and its groupoid cardinality is [x ∼ y]. The set-level count is |Stab x| times that cardinality — Law V's counting collapse is exactly the gap between levels 0 and 1. | proved |
| 3 | **Only the structure axis is ever necessary.** There is a family of problems (rational points on quadratic twists of one smooth projective variety over ℚ) on which every reduction that factors through ℚ̄-isomorphism classes — i.e. forgets the Galois structure axis — is constant, while the family realises every c.e. set. Truncation level plays no role in this obstruction. | proved, modulo TwistUniversalityAndTheLocalGlobalGap (1191b8a), whose resolution step was checked in CorrectionsToLinearShadowLawForGeometricDecisionProblems (20a2074) |
| 4 | **Collapse results of the source run, restated.** On finite-type problems pointwise and effective fidelity coincide with inclusion of n-spectra (a Π⁰₂-complete relation); MRDP at fidelity 0 is Matiyasevich's single-fold question; Williams-type problems are decided by effectivity, not truncation level. | proved in FidelityReducibilityArithmeticalComplexityAndBlindness (58a0aab) and FidelityOfTheBridgesForWilliamsProblem (7ad2aad) |

**Verdict on the fidelity hierarchy: retired as a classifier of universality.** Theorem 1 is the retirement theorem: fidelity-∞ equivalence, the strongest relation the hierarchy offers, does not preserve the property that Laws I and IV are about. What it measures is witness-space shape, and Theorem 2 shows that each level is a transport statement for one rung of the ladder: level −1 ↔ decision (Law I's degrees), level 0 ↔ counting (Law II), level 1 ↔ torsor structure (Law V), structure axis ↔ Galois data (Law III). The hierarchy is kept only as this dictionary.

## 3. Why the retirement criterion is met

The criterion (proposed in the round-2 cross notes) is: a hierarchy of reductions earns a place among the fundamental laws only if it distinguishes two reductions that the usual lattice (many-one, e-interpretation, Weihrauch) identifies, *in a way that one of the laws needs*. Theorem 1 shows the opposite inclusion: the e-interpretation lattice of Laws I and IV distinguishes problems (programmable vs rectangular) that the fidelity lattice identifies at its top level. Fidelity is a refinement of many-one reducibility in a direction orthogonal to definability; the laws live in the definability direction.

## 4. Recovery and placement table

| Earlier statement (package, sha) | Reading |
|---|---|
| Fidelity definitions = fibrewise HoTT truncation (FidelityHierarchyOfReductionsFoundations bd1036c) | kept as notation; Theorem 2 gives each level's transport content |
| Conservation: universal targets satisfy no tier-n constraint (bd1036c) | consistent with Theorem 1; Theorem 1 is the sharper statement that even the top tier does not see programmability |
| Finite-type collapse, Π⁰₂-completeness (58a0aab) | Theorem 4 |
| Structure axis decisive for hyperfiniteness and Galois twists (865783e, ce75640) | Theorem 3: the only axis that a law needs |
| Ghost hierarchy: realisation rank = obstruction rank of cuts (24bf218); not functorial (d83c621); no frame-independent rank (31807cd) | §5: the order rung of Law II, frame-relative; retired |
| CertificationDiscriminationBlindness (58a0aab), profinite blindness for Skolem (fe6d66d) | no-go statements about bridges; kept as such, not as a hierarchy |

## 5. The ghost hierarchy

The ghost hierarchy assigns to a problem in a *frame* (an ordered or algebraic proof system: Positivstellensatz/SoS, Nullstellensatz, game comonads) the obstruction rank ρ (least degree of a refutation) and the realisation rank r. Its own run proved: r is ρ of cut instances (24bf218); r is not functorial under reductions (d83c621: cube → {0..n} gives 1 vs ⌊n/2⌋ + 1); there is no frame-independent rank beyond SoS degree / extension complexity (31807cd). Placement: ρ is the refutation complexity of the *order* rung of Law II (positivity certificates); it is a proof-complexity measure, frame-relative by construction, and none of Laws I–V uses it. **Retired as a hierarchy**; the by-products (NC-SoS 3-XOR Ω(n); Euler-truncated Davenport–Heilbronn phantoms) stand as separate results.

## 6. Consequences

| Consequence | Field | Status |
|---|---|---|
| Any classification of "universal" problems up to solution-space equivalence (parsimonious, homotopy-type, natural) is necessarily coarser than programmability; fixed-instance universality is a property of the definable presentation, not of the solution spaces | computability / reductions | proved (Theorem 1) |
| Orbit problems are propositions at truncation level 1: their solution groupoids are contractible when nonempty | homotopy-type-theoretic complexity | proved (Theorem 2) |
| Forgetting Galois structure kills universality on one explicit family; forgetting truncation level never matters for it | arithmetic geometry / reductions | proved modulo 1191b8a |

## 7. Not-a-renaming test

Passed in the negative sense required for a retirement: Theorem 1 is a statement none of the source packages makes (they show collapse on finite type and conservation for universal targets, not that the top fidelity level is blind to definability), and it settles the status question. Theorem 2 is elementary bookkeeping that turns the levels into a dictionary to the laws. No new hierarchy is proposed.

## 8. Prior art

V. Voevodsky and the HoTT book (truncation levels; groupoid cardinality, after J. Baez and J. Dolan); Y. Matiyasevich (single-fold representations); R. Williams, K. H. Kim and F. Roush (shift equivalence); A. Mal'tsev; S. Shelah (independence property); A. Garreta, A. Miasnikov, D. Ovchinnikov (e-interpretations, arXiv 1805.02573); P. Ladner, L. Valiant (parsimonious reductions). Cited by name.

## 9. Open questions

1. Is there a refinement of fidelity that *does* see programmability without being e-interpretability in disguise? (Theorem 1 suggests the needed datum is a definable group structure on the free variable, which no solution-space invariant carries.)
2. Fidelity-0 programmability: is there a pp-formula over (ℤ; +, ×) realising every c.e. set with exactly one witness per element? This is Matiyasevich's single-fold problem (over ℤ), read as fidelity-0 programmability.

## Credits

The fidelity and ghost hierarchy packages named above; Law IV (RectangularityObstructionAcrossDecidabilityCountingAndGeometry, df30ecf) and Law I (FullGateLawForExistentialUniversality, c6bfacb); the Σ¹₁ compiler of D. Ganz (Hexagon 2612.00734), from which the fidelity question arose.
