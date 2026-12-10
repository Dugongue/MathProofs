# Notes for the index

Informal, not independently audited. This index contains no new theorem. The full proofs are in the listed packages. Below are the short arguments behind the "How they fit together" claims in README.md. Each one is a direct consequence of statements proved in the packages.

**1. The curve layer has no bilinear key, conditionally.** By CurveLayerMovingInvariantsAndBrauerFiniteness (`30ff991`, Theorem A), over a number field K the curve layer CL_K is Turing-equivalent to R_K ⊕ F_K. Both of these are computable if Sha[p^∞] is finite for one p per curve and effective Mordell holds. In that case CL_K is decidable, so by ExistentialTransmissionTheorem (`1b04a44`, transmission direction) curves over K pe-interpret no infinite f.g. ring. Undecidability of H10(ℚ) (Bhargava–Burungale) therefore needs varieties of dimension ≥ 2, again under these hypotheses. CurveLayerTowerLawForFunctionFields (`c3709ae`, Corollaries 4 and 5) proves the same placement over ℚ(t) and ℂ(t₁,t₂), adding the Tate conjecture for divisors as a hypothesis.

**2. Fixed-object universality and transmission share one source.** FixedObjectUniversalityForDecisionProblems (`4d86d3f`) needs a pinned bilinear interface: an integral pairing in which both arguments are unknown. The commutator map of a class-two group is such a pairing (CommutatorInterfaceForGroupEquations, `9160b12`). This interface has the same shape as Manin's Conjecture 7.2, which says systems in values of a nonzero integral bilinear form are c.e.-complete. ExistentialTransmissionTheorem uses the same pairing as its rank-2 read-out key. The affine/semilinear negative halves of the three packages say the same thing: without a bilinear term, answer sets are semilinear.

**3. Bounded side.** NoDichotomyForBoundedExistentialProblems (`4bd2f9a`) shows that a general dichotomy is equivalent to P = NP. LocallyFiniteCongruenceModularDichotomy (`f909488`) proves a dichotomy inside a natural class: abelian algebras give P and non-abelian algebras give NP-complete. These do not conflict, because the second package restricts both the structure class (congruence-modular, locally finite) and the device (finite subalgebras).

**4. Effectivity.** EffectiveFinitenessVersusEffectivityForDiophantineSets (`53d0eb8`), Theorem 2, together with `30ff991`, Theorem A, shows that effective Mordell over K is equivalent to computability of F_K, and also to decidability of points on punctured curves of genus ≥ 2. The genus-≥2 part of the moving-invariant principle is therefore literally an effectivity statement.

**5. Local versus global.** By CompletionCollapseAndWeilRestriction (`e2c1ce7`, Theorem A), for every field k with H10(k) decidable, H10(k⟨x⟩; x) and H10(k[[x]]; x) are decidable, while H10(k[x]; x) is undecidable (Denef). So a positive-existential interpretation of an infinite f.g. ring in k[x] (which exists, by ExistentialTransmissionTheorem `1b04a44` and Denef) cannot survive henselization. Combined with item 1, the undecidability of H10 over ℚ, ℚ(t), ℂ(t₁,t₂) needs global sections on varieties of dimension ≥ 2 (the dimension part conditionally).

**6. Integer versus rational completion.** RankTwoIntegerMatrixCompletionIsDecidable (`8f376ca`) and RankTwoRationalMatrixCompletionIsUndecidable (`8e638fb`) concern the same combinatorial problem; the first reduces it to a virtually free group, the second to H10(ℚ) (Bhargava–Burungale). Item 8 of README.md is this juxtaposition.

**7. Residue-field principle.** CompletionCollapseAndWeilRestriction (revised `77161db`, Theorems A and C) gives H10(Ô_{X,P}) ≡_T H10(κ(P)) for closed points of varieties over a field with separable residue field. FiniteResidueFieldsDecideLocalDiophantineProblems (`098547a`, Theorem 1) gives decidability at closed points of finite-type ℤ-schemes. At the point (x) of Spec ℤ[x], with residue field ℚ, the completion is ℚ[[x]], so the first package and Bhargava–Burungale give undecidability. Item 12 of README.md juxtaposes these.

**8. Genericity.** NoGenericDecidabilityLaw (`c8d8e86`) builds, inside each structure with a pe-interpretation of arithmetic, a family that is generically undecidable. The same structures carry distributions that are generically decidable. So no structure-level average-case law exists, and item 14 follows.

## Status discipline

Every package in the table is labelled "informal, not independently audited". Hypotheses are named in each package, and the table's Status column states whether a package is proved outright or proved modulo named conjectures.
