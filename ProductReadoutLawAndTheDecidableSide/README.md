# The product read-out law and the decidable side

Status: informal, not independently audited. Law: conjecture, with the directions and cells listed below proved. Theorems 3.1 and 4.1 are proved modulo Diekert–Elder (Thm 14.2) and the exponent-equation results of ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion (same release).

**Why a mathematician outside logic would care.** Prescribed pairings of lattice vectors, partial matrices of rank two, and prescribed commutators in nilpotent groups all ask the same question: can a product of two unknowns be read off by linear conditions? This package states the answer as one law about the bilinear map *over its ring of scalars*, and proves that the decidable side is governed by a single group per ring. For rings of S-integers that group is the S-arithmetic group SL_2(O), so the open number-theoretic cells become questions about that group.

## The law (scalar-ring form)

An interface is a bilinear map f : U × V → W over a ring Λ with a set of named values. One-term systems are exactly the pp-sentences (the constraint satisfaction problem) of the binary relational structure (U ⊔ V; {f = c}_c). Let Λ = R(f) be the ring of scalars of f (Myasnikov; Garreta–Miasnikov–Ovchinnikov arXiv 1805.02573, Def. 3.1–3.2). Let f be scalar over Λ (W cyclic over Λ), of Λ-rank ρ, with t terms per equation. Then, conjecturally:

  **undecidable ⟺ the interface pp-interprets (Λ; +, ×) with a linear naming of integers ⟺ t ≥ 2, or ρ ≥ 3, or (ρ = 2 and the label fragment LU(Λ) is undecidable),**

and then one fixed system realises every c.e. set. The three clauses are the three mechanisms. A second term is M1. A third coordinate over the ring of scalars is M2. Unit cosets that the free coordinates can copy are M3, in the corrected form found in this release (UnitCosetsAndRankTwoCompletion). "Infinitely many units" is not the right condition.

## Results

| # | Statement | Status |
|---|---|---|
| 2.1 | Product read-out ⇒ one fixed universal system (all c.e. sets as answer sets of two linearly varying named values). | proved |
| 3.1 | **Transfer-set reduction (decidable-side metatheorem).** A binary-relational structure with a group Γ acting has decidable pp-theory if (T1) finite typing, (T2) exponent-expressible transfer sets and stabilisers, (T3) decidable exponent systems over Γ. Rational-constraint variant: Γ virtually free. | proved modulo Diekert–Elder / Lohrey–Zetzsche |
| 3.2 | Uniform proofs of the decidable cells: every integral form of rank ≤ 2; rank 2 over every imaginary quadratic O_K; CV in H_3(O_K); finite products (H_3 × H_3, H_3(ℤ) × H_3(ℤ[i])); class-two graph groups (single equation). | proved (via 3.1) |
| 4.1 | **Sandwich for every ring of S-integers O:** LU(O) ≤ COMPL_2(O) ≤_T Exp(SL_2(O)), where Exp is finite systems of exponent equations with repeated variables. | proved |
| 4.2 | Rank 2 is decidable over ℤ and imaginary quadratic rings. For ℤ[1/p] and real quadratic O_K, the cell is sandwiched between a decidable problem (LU) and Exp(SL_2(O)). The top contains exponent equations over BS(1, p²). | proved |
| §5 | Each mechanism destroys exactly one hypothesis of 3.1: M1 the binary atoms, M2 the tame group (SL_3(ℤ)), M3 the bounded transfer shapes. "Virtually free" weakens to "decidable exponent systems" (virtually special suffices). Neither "Borel subgroup virtually abelian" nor "rational transfer sets" is the right condition (ℤ_p; real quadratic). | proved / discussion |
| 6.1 | Class-two groups with scalar commutator map: ρ ≥ 3 over ℤ universal; ρ = 2 over ℤ, imaginary quadratic, or finite products decidable; real quadratic open (the cleanest test is H_3(O_K)). | proved cells; open cell named |
| §7 | In every settled cell the problem is decidable or ≡ POLY(Λ) through a pp-interpretation of Λ itself: no intermediate behaviour. | observation over the settled cells |

## What the decidable side needs (answer to the question posed)

1. One value per equation (binary atoms).
2. Finite typing. Over Dedekind domains this is content ideals, available for every S-integer ring.
3. Transfer sets of bounded shape: finite unions of double cosets of exponent-expressible stabilisers. This holds over every S-integer ring (Thm 4.1). It fails over ℤ_(p) and over fields.
4. A tame group: decidable exponent systems over SL_2(Λ). This holds for ℤ and imaginary quadratic rings (virtually special). It is unknown for every number ring with infinitely many units.

Finite units are sufficient over number rings and are exactly where virtual specialness is available. The law predicts that finite units are not necessary: the dividing line is LU(Λ).

## Refuted or corrected along the way

- **Plücker conjecture** (SharpThresholdLawIndex §7.3): false. H_3(O_K) is a counterexample (Bianchi package Cor. 3.3). Ranks must be taken over R(f).
- **Unit-gate law** (proposed earlier in this release): false over ℤ_(2), shown by UnitCosetsAndRankTwoCompletion. Replaced by the LU law, which is adopted here.
- **Borel criterion** (round 1): the evidence for its "undecidable" predictions on ℤ[1/p] and real quadratic O_K came from unit gadgets, which are decidable there. The criterion is not refuted, but it now disagrees with the LU law on exactly these cells. Counter-evidence to the LU-law prediction: over the same rings (f.g. unit groups, infinite), the neighbouring positive-existential theory of (O, +, |) is undecidable (Martínez-Ranero arXiv 2611.05687, reported in this release by the HeisenbergSlotLaw analysis). So infinite units can produce undecidability without unit gadgets. The LU-law prediction "ℤ[1/p], real quadratic decidable" is therefore weak, and the sandwich (Thm 4.1) is the solid statement.

## Prior art

- e-interpretation of the ring of scalars and of a ring in every bilinear map, multi-term: Garreta–Miasnikov–Ovchinnikov arXiv 1805.02573 Thm 1.9, 1.10. The one-term language is not treated there.
- First-order analogue (decidable iff virtually abelian for f.g. solvable groups): Ershov, Romanovskii, Noskov (as quoted in Kharlampovich–Miasnikov arXiv 2502.09442). The positive-existential, one-term version is the content here.
- Equations with rational constraints in virtually free groups: Diekert–Elder. Exponent equations in graph groups: Lohrey–Zetzsche.
- Pp-interpretations as reductions between constraint satisfaction problems are standard in the infinite-domain CSP literature (Bodirsky). We use them only as reductions.

## Open

1. Exp(SL_2(ℤ[1/p])) and Exp(SL_2(O_K)) for real quadratic K. Deciding either settles the corresponding rank-two cell. They are the decisive tests between the LU law and the Borel criterion.
2. CV-systems in H_3(O_K), K real quadratic. These are equivalent to rank-two determinant systems over O_K, hence reducible to Exp(SL_2(O_K)). Does rank-two completion over ℤ[1/p] pp-define divisibility (which would make it undecidable by Martínez-Ranero)?
3. An intrinsic criterion for vector-valued maps (free class-two groups, graph groups, G_λ). Candidate in Proof §6.
4. Whether "undecidable ⟹ pp-interprets Λ" can be proved as a metatheorem rather than cell by cell.

## Credits

Diekert, Elder; Lohrey, Zetzsche; Garreta, Miasnikov, Ovchinnikov; Myasnikov (ring of scalars); Myasnikov, Sohrabi; Shitov; J. Robinson; Bhargava, Burungale; Koymans, Pagano; Wise; Haglund, Wise. Packages of this collection: RankLawForIntegralBilinearForms, ThreeMechanismsPhaseDiagram, RankTwoCompletionAndTheUnitsOfTheRing, UnitCosetsAndRankTwoCompletion, RetractionsSettleThePolynomialRingCells, OneCommutatorSystemsInClassTwoGroups, OneCommutatorSystemsAndFibres, SingleCommutatorEquationAndPluckerSections, FixedSystemsInArithmeticGroupsAndMinimality, FixedObjectUniversalityForDecisionProblems, ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion.
