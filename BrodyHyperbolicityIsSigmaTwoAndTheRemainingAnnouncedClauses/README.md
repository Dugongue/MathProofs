# Brody hyperbolicity is Σ⁰₂, and the logical form of the remaining announced clauses

**Status: informal, not independently audited.**

**Label.** Unconditional: these are statements *about* the announced Alpöge statements (Dec 2026; proofs not public), not consequences of them. They concern the conjunction of statements 5–10, 12–22, 24–27, 29–31, 35, 38–41.

## Question

The package LogicalComplexityOfTheAnnouncedDiophantineStatements gave upper bounds for 14 of the 41 statements. It left two problems open:
- the Brody clause of 25 sits at Σ¹₁ ("is Brody hyperbolicity over ℚ̄ arithmetical?");
- 27 statements were not classified.

We settle the first, give the table for the second, and record the internal redundancies we found along the way.

## Results

**Theorem A (Brody hyperbolicity is Σ⁰₂).** Let X ⊂ ℙᴺ_ℂ be the zero set of finitely many homogeneous polynomials with coefficients in a number field k embedded in ℂ. Then X is Brody hyperbolic iff there are R, m ∈ ℕ such that no *approximate Brody disc of level (R, 1/m)* exists. Such a disc is a vector of polynomials P ∈ ℚ(i)[z]^{N+1} with, on |z| ≤ R: P ≠ 0, Fubini–Study distance from [P(z)] to X below 1/m, ‖[P]′‖ < 1 + 1/m, and ‖[P]′(0)‖ > 1 − 1/m. Existence of such a disc is Σ⁰₁, uniformly in the code of (k, embedding, equations). So Brody hyperbolicity is Σ⁰₂ and its failure is Π⁰₂.

**Corollary A1.** The clause HyperbolicFinite of 25 is Π⁰₃ (it was Σ¹₁). Statement 25 as a whole is arithmetical, at most Π⁰₄ (LangVojtaGenerated is the top clause). Brody hyperbolicity over ℚ̄ is arithmetical: this answers open question 2 of the earlier package, upper bound only.

**Theorem B (sector clauses of 38).**
- (B1, unconditional mathematics) Let f ∈ ℝ[x, y] be a bijection from the lattice points of a sector of positive opening angle onto ℕ. Then f ∈ ℚ[x, y] and deg f ≥ 2. If deg f = D ≥ 3, the top form f_D is ≥ 0 on the closed sector and vanishes in some direction of it. So both sector clauses of 38 only have content for **degenerate top forms of degree ≥ 3**.
- (B2) SectorPacking (sector {y ≤ αx} in ℕ², real α) is Π⁰₄. For fixed f at most one α works, and an irrational one must be α = sup{q ∈ ℚ : f is injective and ℕ-valued on the q-sector}, a Π⁰₁-cut.
- (B3) AnySector.DegreeTwo (two real angles) remains Π¹₁ at face value. The one-parameter argument does not extend; we record this as open.

**Theorem C (table of the 27 remaining statements).** Upper bounds at face value, after the standard coding of number fields, varieties, valuations and Weil functions (fidelity flag: hand-made Lean predicates are read in their standard meaning):

| # | Clauses | Bound | Main reason |
|---|---|---|---|
| 5 | all three abc-over-fields forms | Π⁰₁ | non-strict comparison of computable reals, decidable hypotheses |
| 6 | Relative, SlopeTwo, SlopeOne | Π⁰₁ | same |
| 7 | OverField, OverRationals; ConstantComputable | Π⁰₁; ZFC theorem | minimal model by Tate's algorithm; explicit tower function is primitive recursive |
| 8 | OverField (3 heights), OverRationals (incl. Faltings height, Tamagawa) | Π⁰₁ | Faltings height of E/ℚ is a computable real |
| 9 | StableHeightWith, StableNeronHeightWith; DegreeIsStable; SlopeSharp; AllVarietiesOccurInFamilies | Π⁰₁; Π⁰₂; Π⁰₂; ZFC theorem (standard notions) | SlopeSharp is an ∀∃ sharpness (existence) statement |
| 10 | ComputableBounds; five identity clauses; GlobalModel | Σ⁰₃; Π⁰₂ or ZFC theorems (not checked one by one); true Σ⁰₁ | the only content clause has a "computable, unwritten" constant |
| 12 | Ridout | Π⁰₁ | equality case excluded by transcendence of e^C |
| 13 | Subspace | Π⁰₁ | both sides of the hypothesis algebraic; conclusion a bounded search |
| 14, 15 | Plane, mordell_height_max_le; PlaneGenus | Π⁰₁; ZFC theorem (Riemann–Roch) | |
| 16 | SmoothPlane, Superelliptic, Mordell, Siegel | Π⁰₁ | explicit height bounds |
| 17 | explicit-inequality clauses; Comparisons/SharpMordellWith (∃c ∈ ℝ) | Π⁰₁; Π⁰₃ after the O(1)-reduction of the quantifier over height functions | third-order at face value (shape-level reading) |
| 18 | SmallModel | Π⁰₁ | bounded search for a plane model |
| 19 | Szpiro; Count; General | Σ⁰₃; Σ⁰₅; Σ⁰₅ | ∃ computable G, then ∀∃T∀∃ |
| 20 | ∃ computable a ≤ ack(17, ·+5); AdditionLawsExist | **≡ a Π⁰₂ sentence**; ZFC theorem | monotonicity: the ∃a is witnessed by ack itself |
| 21 | ExplicitWith, AckermannBounds, CutOutInWeight | Π⁰₂ (shape-level) | "∃ infinite subgroup" = lies in a translate of a positive-dimensional abelian subvariety, Σ⁰₁ |
| 22 | UniformPoints | Π⁰₁ | |
| 24 | vojtaExplicit, vojtaBothDegrees | Π⁰₄ (∀r ∃Z ∀(S, Weil) ∃C ∀P) after Weil reduction | third-order at face value |
| 25 | (now complete) | Π⁰₄ | Theorem A |
| 26 | WithForms; FromEquations, SizedDataExist | Π⁰₃ (shape-level) | general-type hypothesis Σ⁰₁ |
| 27 | WithForms, FromEquations; ExplicitlyComputed | Π⁰₃ (shape-level); **Σ¹₁** | Kobayashi chains of holomorphic discs in a cone (non-compact, so Theorem A does not apply) |
| 29, 30 | ZP with real-parameter Shimura data, sets of automorphic forms | projective, level not determined | quantifiers over real J₀, analytic forms, subvarieties over ℂ |
| 31 | LangSilverman, OverGround, HeightGap | Π⁰₁ | canonical heights computable; subgroups of a f.g. group are countable |
| 35 | OffLines | Π⁰₁ | |
| 38 | FewIfBelow; SectorPacking; DegreeTwo | Π⁰₃ (earlier); Π⁰₄; Π¹₁ | Theorem B |
| 39 | ThreeSets, ManyTerms | Π⁰₁ | comparisons reduce to integers |
| 40 | skolemBound, zerosPeriodic, PositivityFinite; PositivityThreshold; computable_skolemExplicit; SkolemDecidable, SkolemZeroSet, positivityDecision | Π⁰₁; Π⁰₂; ZFC theorem; Σ⁰₃ but **implied by the Π⁰₁ clauses** | Theorem D |
| 41 | ClassFormExists, ClassFormCount, simpleListDominant; SignThresholdEffective; decision clauses with ultimate positivity; positivitySimple; ultimatePositivitySimple | ZFC theorems; Σ⁰₃; Σ⁰₄; **verbatim 40's positivityDecision**; **implied by 40** | Theorem D |

Clauses of the 14 earlier statements that the earlier package did not read:

| # | Clause | Bound | Reason |
|---|---|---|---|
| 23 | Model | Π⁰₁ | bounded search for a model of bounded degree and height |
| 28 | Uniform; Lang | Π⁰₃; Π⁰₃ | after reducing ∀ algebraically closed k to countable k (Löwenheim–Skolem; the data are finitely generated) |
| 32 | CMFieldProperties | ZFC theorem | roots of unity and elements of totally real or CM fields satisfy IsCM |
| 33 | StrongUniformity, SerreUniformity, SerreUniformityRatAbove | Π⁰₁ | as LargeImageAbove |
| 37 | PairingUnique | Π⁰₃ | f ∈ ℚ[x, y] by interpolation; "f bijects ℕ² onto ℕ" is Π⁰₂ |

**Theorem D (internal redundancies, ZFC-provable).**
1. 40's SkolemDecidable, SkolemZeroSet and positivityDecision follow from its explicit clauses skolemBound_explicit, skolemZerosPeriodic_explicit, PositivityFiniteWith and computable_skolemExplicit.
2. 41's positivitySimple has the same body as 40's positivityDecision.
3. 41's ultimatePositivitySimple follows from 40's positivity_explicit.
4. Statement 20 is equivalent to OffCosetsWith(ack(17, ·+5), ack(17, ·+·+5)) ∧ AdditionLawsExist. Its ∃-computable clause is not stronger than the explicit one.
5. 7 ConstantComputable, 40 computable_skolemExplicit, 41 ClassFormExists, ClassFormCount and simpleListDominant, and 9 AllVarietiesOccurInFamilies are theorems of ZFC; the last for the standard notions.

**Corollary E (absoluteness).** After the standard reductions in the table (heights and Weil functions up to O(1), countable models for 28), every clause of statements 1–28, 31–41 is projective of level ≤ 1, and all but 27 ExplicitlyComputed (Σ¹₁) and 38 DegreeTwo (Π¹₁) are arithmetical, at most Σ⁰₅. So the conjunction of all statements except 29 and 30 is absolute between V, L and every forcing extension (Mostowski). For 29 and 30 we could not bound the level at face value.

## Why "jointly"

These are statements about the conjunction. They show that its non-arithmetical residue is small and explicit: 27's Kobayashi clause, 38's two-angle sector clause, and Zilber–Pink with hand-made real Shimura data. Theorem D shows that the highest arithmetical levels (Σ⁰₃) of 40 and 41 are redundant given the explicit Π⁰₁ clauses.

## Prior art

Brody's reparametrisation lemma and the equivalence of Brody and Kobayashi hyperbolicity for compact spaces (Brody 1978; Kobayashi, *Hyperbolic Complex Spaces*; cited by name). Arzelà–Ascoli. Lindemann (transcendence of e^C). Baker's theorem and Masser's bound on multiplicative relations, used to decide equality of linear forms in logarithms (cited by name). Tate's algorithm. Shoenfield and Mostowski absoluteness (Jech, cited by name). Our package LogicalComplexityOfTheAnnouncedDiophantineStatements (the first 14 statements).

## Open questions

1. Is Brody hyperbolicity of projective varieties over ℚ̄ Π⁰₂, or decidable? It is Σ⁰₂ (Theorem A). For curves and for subvarieties of abelian varieties (Bloch–Ochiai) the complement is Σ⁰₁.
2. Is hereditary general type decidable? It is still only Π⁰₂ at face value.
3. Is AnySector.DegreeTwo arithmetical? By B1 it is a statement about degenerate top forms of degree ≥ 3 only.
4. Give an arithmetical reading of 29 and 30 by specialising subvarieties over ℂ to ℚ̄.

## Credits

R. Brody; S. Kobayashi; A. Mostowski; J. Shoenfield; F. Lindemann; A. Baker; D. Masser; J. Tate; A. Bloch, T. Ochiai. L. Alpöge and coauthor, announced statements, December 2026 (Lean statements only).

Proofs: [Proof.md](Proof.md).
