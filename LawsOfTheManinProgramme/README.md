# Laws of the Manin programme

**Status: index. Every package listed is informal and not independently audited.** Conditional steps are labelled inside each package.

> **Corrections (2026-12-08).** (1) Top conjecture 1 (atom dichotomy, Conjecture D of ClosingAlgebraLawForRealisationSpaces) is false in its Z-form if the Bombieri–Lang conjecture holds for the Büchi surface X₈, and over Q it is incompatible with BL(X₈) plus undecidability of H10(Q): diagonal quadratic systems force no ring atom (sign invariance, unconditional) but are universal under BL(X₈). Read it in the amended interpretation form D\* (`81d2d2f`). (2) Top conjecture 4 (level two) is correctly restricted to finitely generated data. Note that it is not independent of the arithmetic conjectures: on its own it forces BLIN_3 undecidable and ν(Z) ≤ 3, and together with effective abc over Q it forces ν(Z) = 3 and d(Z) = 2 (HypothesisLatticeOfTheManinProgramme, Proposition 4). All corrections are collected in ManinLawsAndAbcCorrectionsLedger.

This index collects nine law packages written on 2026-12-08. Together they turn the results built on Manin's Conjecture 7.2 (undecidability of bilinear Diophantine systems for every fixed nonzero B) into general laws. Each law is a single statement whose instances recover at least four earlier, separately published results, and each predicts at least one new case. The laws fall on four axes: **where undecidability enters**, **what happens below the wall**, **how decidability moves between structures**, and **geometry and arithmetic of realisation spaces**.

## 1. The laws

### Axis I — where undecidability enters

| Package | Commit | Law | Instances (summary) | Status |
|---|---|---|---|---|
| BilinearReadOutIgnitionLaw | `2eb5f05` | In (Z^ρ, +, C), with C cyclic membership with a variable generator, any two of {addition, C, rank ≥ 2} give a decidable positive-existential theory, and all three give a Σ⁰₁-complete one. Creation of undecidability ⟺ interpreting (Z², +, C). At rank 1 shadow arguments land in ∃(Z, +, \|). | 𝔹[G] semirings, Clifford gluing, Clifford push-down, the finite-image dichotomy, monoid schemes, Büchi–Senger | proved (one step quotes Lipshitz). New: (N, ·, Pow) Σ⁰₁-complete; torsion-free hyperbolic groups glued onto Z^ρ have undecidable equations |
| LengthThreeClosingRelationLaw | `8d55ded` | Atoms of length ≤ 2 live in one operation (decoupling lemma). A cancellative length-3 relation ignites. Independence theorem: no single parameter decides on the existing stock, so two keys are needed. | monomials 2 \| 3, pairings 1 \| 2, modular-cut generators 2 \| 3, point-degree 2 \| ≤ 4; corrections for tropical and conics | decoupling and independence proved; level-two conjecture open |
| CreateTransmitImportChannelsOfUndecidability | `0eeaddc` | Three channels. *Transmission:* finite-type upper bound + Murphy universality ⇒ ≡_m Th_∃⁰(K) uniformly. *Import:* needs infinitely many local types, which is impossible for finite-type commutative rings. *Creation* is invisible to local data. | concurrence wall, modular cuts, Murphy, conics, valuated matroids, BLIN_r, field laws, Pierce stalks, Diophantine lattice | transmission and import proved from cited results; conjecture: finite-type commutative data give only 0 or 0′ |

### Axis II — below the wall (complexity)

| Package | Commit | Law | Instances (summary) | Status |
|---|---|---|---|---|
| BooleanGadgetTransferLaw | `5671756` | Every bounded NP-hardness in the programme comes from (G) a self-bounding 3-CNF gadget transferred along split retractions (the unbounded problem is already NP-hard) or (L) an ℓ∞ box on a lattice coset of unbounded dimension (the unbounded problem is in P). | 14 bounded NP-hardness results (box Manin, idempotent semirings, binomial H10, box TI_Z, lex-leader, …) | proved. New: B-systems over 𝔹[Z], (N, max, ·) and every zero-divisor-free idempotent semiring are NP-hard |
| ArchimedeanCompactnessLaw | `0732197` | A compact real locus with polynomial log-radius gives NP. A uniform drop below NP needs a noncompact real locus plus a local–global mechanism (strong approximation, circle method, fibration). | 12 instances: quadrics over O_K, CP²/CP³ degree sets, Pell/H₂, real B-systems, thresholds | Thms A, C, D proved; B rests on cited local–global theorems. New: B-systems with a ball constraint are NP-complete, with a hyperboloid constraint Σ⁰₁-complete |
| CompactnessIsCertificateLength | `1949efd` | **Negative:** "every bounding device gives NP-complete or lower" is false, with 11 counterexamples from the programme. NP arises only through witness length, polyhedral vertices, succinct certificates or effective heights. | 𝔹[Z²], p-adic shadows, stalks, real boxes (∃R), C[z] (HN/FPSPACE), continuity (2-EXPTIME), … | refutation proved. New: length-bounded B-systems over 𝔹[G] NP-complete for every f.g. abelian G |

### Axis III — transfer and the hierarchy

| Package | Commit | Law | Instances (summary) | Status |
|---|---|---|---|---|
| DiophantineLatticeTransferLaws | `930e733` | Every operation on H10-ideals determined pointwise by the input theories is a filter limit, realised by a reduced product (products, directed colimits, Pierce/Boolean products, Boolean powers, ultrapowers). Tensor product = lattice join, exactly. Sharp levels: countable products Π⁰₂-complete, products of finite prime fields Π⁰₁-complete, Fréchet reduced products Σ⁰₃-complete. Fibre products, fraction fields and completions are not theory-determined. | Diophantine lattice, Pierce stalk transfer, push-down lemma, residue cores, trace law, tame-field transfer, Z̄ / Rumely | proved, unconditional. Corrects one earlier claim (tensor strictness) |
| CompactnessLawForInfiniteDiophantineProblems | `aa8f85e` | Placement of levels: finite Σ⁰₁; finite character Π⁰₁(Th_∃ K); uncoupled blocks Π⁰₂; σ-compact Σ⁰₂; coupled without finite character Σ¹₁; a computable basis collapses to Σ⁰₁. | 11 prior results (periodic concurrence chains, Gödelian configurations, function rings, …) | proved. New: over the hyperreals periodic realisability is Π⁰₁ (vs Σ¹₁ over ℝ), so the level is not a function of the first-order theory |

### Axis IV — geometry and arithmetic of realisation spaces

| Package | Commit | Law | Instances (summary) | Status |
|---|---|---|---|---|
| ClosingAlgebraLawForRealisationSpaces | `33720e7` | A realisation calculus is ≡_m Th_∃⁰(k) for every infinite field k at once exactly when the atoms x + y = z, xy = z and 1 are forceable and gluable. Otherwise its realisation spaces are tame: rational cells (field-free), linear (Smith normal form), toric/polyhedral (NP), or bounded depth (slice-decidable if parameter-free, arithmetic cores if parametric). | 18 rows: concurrence wall in every rank and field, Murphy's law, conics wall at 2, triple-point slices, line schemes, scheme-of-lines bounds, tropical incidences, binomial systems, Fermat Hodge lattices, real/complex B-systems, tensor pencils, QS(4) placement, infinite configurations, monodromy/product genericity | Theorem A and tame classes proved. New, proved: bipartite orthogonality patterns and inversive point–circle incidences are ≡_m Th_∃⁰(k). Atom-dichotomy conjecture open (Pythagorean test case) |
| SpecialCoreLawForDiophantineDecision | `46e6077` | Under announced effective log Lang–Vojta, point existence reduces to the log-special core. Hereditarily log GT is decidable, curves never carry undecidability of integral points, universal families need special leaves of dim ≥ 2. Two regimes: unconditionally general type is as hard as everything one dimension down; conditionally all openness is special. | 16 rows: points off special subvarieties, orbifold Mordell, three-unknown equations, H_3 / BLIN_3 special strata, essential fibres, descent barrier, product-system bands, QS(4) cores (Σ closed by abc, Γ and Δ untouched), rational distance | conditional on announced statements (statements only); dimension-shift lift and genus-0 closing loci unconditional |

## 2. How the laws fit together

1. **Two keys, two axes.** Undecidability over a field needs a *geometric/algebraic* key and an *arithmetic* key.
   - The geometric/algebraic key is a cancellative length-3 relation plus multiplication: both ring atoms forceable with unbounded gluing (closing-algebra law, length-three law), or, for creation over non-field data, a rank-2 read-out (read-out ignition law).
   - The arithmetic key is that Th_∃⁰ of the base is undecidable (transmission channel, Corollary A′ of the closing-algebra law).

   Neither key suffices alone. Three packages, built independently from different instance sets, reach the same "transmission" theorem (Theorem A of ClosingAlgebraLawForRealisationSpaces = the transmission theorem of CreateTransmitImportChannelsOfUndecidability = the ignition half of LengthThreeClosingRelationLaw). That convergence is the strongest evidence the law is the right one.
2. **Below the wall** the tame classes of Axis IV line up with the certificate routes of Axis II: linear ↔ lattice boxes (L), toric/polyhedral ↔ polyhedral vertices, bounded-height arithmetic cores ↔ effective heights. Boolean-gadget transfer (G) is what makes every boxed universal calculus NP-hard.
3. **Between structures** (Axis III) the theory-determined constructions are exactly filter limits and joins. The fraction field (the route from domains to the concurrence wall of fields) is *not* theory-determined, which is why the wall over a domain is computed through its fraction field and not through its own theory.
4. **Beyond the wall in dimension** (special-core law) the bounded-dimension parametric cores left by the tame class T3(ii) are decided by the Kodaira axis: general type closes under effective inputs, while special loci (genus one, log Calabi–Yau) carry every remaining open problem.

## 3. False patterns (refuted from the programme's own results)

- A single invariant (degree, rank, unknowns, dimension, local concurrence, number of terms) controlling decidability: refuted in LengthThreeClosingRelationLaw (independence theorem) and ClosingAlgebraLawForRealisationSpaces §7.
- "Every bounding device gives NP": refuted with 11 counterexamples in CompactnessIsCertificateLength.
- "Compact witness spaces give decidability": products of finite prime fields are Π⁰₁-complete (DiophantineLatticeTransferLaws).
- "The analytical level is determined by the field's first-order theory": the hyperreals vs ℝ (CompactnessLawForInfiniteDiophantineProblems).
- "Idempotence is a wall": the length-3 / Minkowski mechanism over 𝔹[G] (closing-algebra and read-out laws).
- "Special ⇒ hard" and "the Kodaira class determines complexity": quadrics, Pell tori, definite vs indefinite fibres (special-core law).
- Tensor strictness in the Diophantine lattice: tensor = join (DiophantineLatticeTransferLaws).

## 4. Top conjectures generated

1. **Atom dichotomy:** a gluing-closed polynomial calculus over Q is either ≡ H10(Q) or decidable. First test case: glued Pythagorean triples (perfect cuboid). (ClosingAlgebraLawForRealisationSpaces)
2. **Point-degree-3 universality** of projective incidence: the open case of the bounded-degree theorem. The cross-ratio method provably cannot reach it. (closing-algebra and length-three laws)
3. **0-or-0′:** finite-type commutative data yield only decidable or Σ⁰₁-complete H10. (CreateTransmitImportChannelsOfUndecidability)
4. **Level-two conjecture:** over finitely generated data, no threshold family is decidable at a full level 3. Already false for constructed PAC fields; BLIN_3 and H_3 are where a finitely generated counterexample would appear. (LengthThreeClosingRelationLaw)
5. **Rank one:** 𝔹[Z], rank-1 Clifford gluing and small dot products are all governed by ∃(Z, +, |). (BilinearReadOutIgnitionLaw)
6. **ν(Z) = 3 under effective Lang–Vojta:** H10 over Z is already undecidable in three unknowns, carried by log-special surfaces. (SpecialCoreLawForDiophantineDecision)
7. **QS(v):** the first undecidable QS(v*) is witnessed by log Calabi–Yau or A¹/G_m-fibred components. (special-core law)
8. **Periodic Δ ≥ 3 over Q_p is Σ¹₁-complete**, and the true invariant of the analytical level is saturation plus coupling. (CompactnessLawForInfiniteDiophantineProblems)
9. **Topological definite CP² degree sets NP-complete; bounded-height abelian-group isomorphism NP-complete.** (complexity laws)

## 5. Which law is strongest, which pattern most fragile

The strongest law is the shared **transmission / closing-algebra theorem**. It was proved three times from different stocks of instances and covers every geometric wall in the programme in one statement: the wall *is* Th_∃⁰ of the base, provided both ring atoms can be forced. Among the creation laws, the read-out trichotomy and the Boolean gadget transfer are fully proved and gave new unconditional results. The pattern most likely to be false is the **level-two pattern**, followed by point-degree-3 universality. On the arithmetic side, the conjecture "ν(Z) = 3" is the boldest claim, because no Σ⁰₁-complete family of surfaces is known.

## Credits

All listed packages are earlier informal, unaudited packages of this repository, built on Manin's Conjecture 7.2 and the cited classical literature (Matiyasevich and Davis–Putnam–Robinson, von Staudt, Mnëv, Sturmfels, Vakil, Poonen, Koenigsmann, Shlapentokh, Denef, Pheidas–Zahidi, Anscombe–Fehm, Lipshitz, Bodirsky, Lang, Vojta, Campana). Results using announced statements (no proofs public) are labelled conditional in their packages.
