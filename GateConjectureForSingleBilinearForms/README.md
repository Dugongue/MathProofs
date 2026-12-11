# The gate conjecture for a single bilinear form

**Status:** informal, not independently audited. Theorems 1–3 and Corollaries 4–6 are proved in `Proof.md`. One cell (rank 2, no additions) uses the decidability theorem of RankLawForIntegralBilinearForms (Theorem 1.1 there, modulo Diekert–Elder), stated there for systems without constant vectors. Its extension to constant vectors is not checked here (§5).

## 1. Question

FullGateLawForExistentialUniversality (Law I of FundamentalLawsOfTheManinProgrammeIndex) proved the following. A structure is programmable (one fixed pp-formula realises every c.e. set) as soon as it pp-interprets a *full integral gate*: a biadditive map of finitely generated groups with a value of infinite order, together with all three additions. The converse for *partial* interfaces is **Conjecture G**. Here only one-term values B(x, y) = c can be prescribed, and some additions may be missing. This package proves Conjecture G for every interface built from **one integral bilinear form**, with any choice of additions. It also finds the exact threshold.

## 2. Setting

Let B : X × Y → ℤ be an integral bilinear form, with X = ℤ^m and Y = ℤ^n. There may be two sorts, or one sort X = Y with B on X × X, as for intersection forms or symplectic forms. The rank r of B is the rank of its matrix. The **form interface** I(B; α) has:
- the sort(s);
- the one-term relations R_c = {(x, y) : B(x, y) = c} for every c ∈ ℤ;
- arbitrary constants (parameters);
- the graph of addition on the input sorts listed in α. We write α = 0 if no input sort carries its addition, and α = 1 if at least one does.

## 3. Results

**Theorem 1 (rank ≥ 3).** If r ≥ 3, then I(B; 0) pp-interprets the ring (ℤ; +, ×) with parameters. This holds for every integral form: symmetric, alternating or neither, unimodular or not. So its pp-theory with parameters is many-one equivalent to H10(ℤ), and I(B; 0) is programmable. The proof uses neither Manin 7.2 nor matrix-completion theorems, only DPRM.

**Theorem 2 (rank 2 with an addition).** If r = 2 and α = 1, then I(B; 1) pp-interprets (ℤ; +, ×) with parameters. In particular it pp-interprets a full integral gate.

**Theorem 3 (rank 1).** If r = 1, then I(B; α) has a decidable pp-theory with parameters for every α. Every pp-definable set is a finite union of sets defined by linear equations. In particular it pp-interprets no full gate.

**Corollary (Conjecture G for single forms).** Write α ∈ {0, 1} as above.

| | α = 0 (no addition) | α = 1 (some input addition) |
|---|---|---|
| r = 1 | decidable, no gate | decidable, no gate |
| r = 2 | decidable for systems without constant vectors (RankLaw Thm 1.1) | **ring ℤ pp-interpretable** |
| r ≥ 3 | **ring ℤ pp-interpretable** | ring ℤ pp-interpretable |

So, apart from the one cell noted in §5:

**I(B; α) is universal ⇔ it pp-interprets the ring ℤ ⇔ it pp-interprets a full gate ⇔ r + α ≥ 3.**

*Each addition is worth exactly one unit of rank, and a second addition adds nothing.* In this class the universal side is not merely a gate. It is the full ring of integers, pp-interpreted.

## 4. Recovery table and consequences

| earlier statement (package) | how it follows here |
|---|---|
| Rank law: one-term tables universal iff rank ≥ 3 (RankLawForIntegralBilinearForms 3c0fe10, Thm 2.1) | Theorem 1, now as "pp-interprets the ring ℤ"; self-contained |
| One-commutator systems: symplectic rank 2 decidable (H₃), rank ≥ 4 universal (H₅) (OneCommutatorSystemsInClassTwoGroups 70b9cd3) | alternating forms have even rank, so the threshold r ≥ 3 reads r ≥ 4 |
| Full systems of equations in H₃ are undecidable (Duchin–Liang–Shapiro; Garreta–Miasnikov–Ovchinnikov), class-2 gate (FullGateLaw Prop R3) | the group law induces addition on G/Z(G), so α = 1, and rank 2 suffices (Theorem 2) |
| Product read-out, moves 1 and 2 (UnifiedProductReadoutLaw 396b718) | move 1 (second term) = an addition; move 2 (third coordinate) = rank 3. Theorem 1 and Theorem 2 show the two moves are interchangeable and that one of them is enough |
| Interface degree law (InterfaceDegreeLaw b732726) | with both additions, the degree-2 map has rank ≥ 2 after polarisation, unless it is a rank-1 product, which is decidable by Theorem 3 |

**Corollary 4 (4-manifolds and lattices; new).** Let Q be the intersection form of a closed oriented 4-manifold. Consider the problem of deciding whether unknown classes u_i ∈ H₂(M; ℤ)/torsion exist with prescribed intersection numbers Q(u_i, u_j) = c_ij **and prescribed linear relations Σ a_i u_i = Σ b_j u_j among them**. It is universal iff b₂(M) ≥ 2. Examples: S² × S² and ℂP² # \overline{ℂP²} are universal; ℂP² is decidable. Without linear relations the threshold is b₂ ≥ 3 (RankLaw Thm 4.1). The same holds for Néron–Severi lattices of surfaces: Picard number ≥ 2 suffices once linear relations are allowed. For a closed oriented surface Σ_g, cup-product tables of unknown classes in H¹ with linear relations are universal iff g ≥ 1. The torus is decidable without relations and universal with them.

**Corollary 5 (no output addition needed).** In this class a universal interface never needs the output sort ℤ or its addition. The output addition of the full gate is always *manufactured*. With rank ≥ 3 it comes from the third coordinate; with rank 2 it comes from an input addition. This is the mechanism Conjecture G asserts in general.

**Corollary 6 (exact degree).** For each form interface outside the open cell (rank 2, no addition, constant vectors allowed; see §5), the pp-theory with parameters is either decidable or many-one equivalent to H10(ℤ). No intermediate c.e. degree occurs. This is in contrast with ℤ[1/S]-modules, which realise every degree (UniversalityLadderAndTheIndependenceProperty).

## 5. What is not proved

- **The cell r = 2, α = 0 with constant vectors.** RankLaw Theorem 1.1 decides cross systems without constant vectors. A constant vector u₀ imposes a linear condition B(u₀, v) = c, so v lies in a coset of a rank-one lattice. In the SL₂(ℤ) reformulation this should again be a rational constraint, but that is not checked here. If it failed, this cell would be the only place where Conjecture G could fail for single forms.
- **One sort, rank 2, non-unimodular, no addition** (e.g. ⟨1⟩ ⊕ ⟨2⟩ with self-pairings). RankLaw leaves this open, and so does this package.
- **Vector-valued maps B : ℤ^m × ℤ^n → ℤ^p, p ≥ 2.** Proof §6 proves two partial results. The line-slice criterion is sufficient for the ring. Maps whose output coordinates are all rank-one forms in some basis are decidable, e.g. (x₁y₁, x₂y₂, x₁y₂). The general tensor classification between the two is open, and it is now the real content of Conjecture G.

## 6. Prior art

- Rank-three matrix completion is undecidable over every pair of commutative rings: Y. Shitov, arXiv 1611.01559. Theorem 1 is in the same spirit (the coordinates of unknown vectors become ring variables). The new points are the "every integral form" version without row/column independence, the pp-interpretation of the ring itself, and the shift by one addition.
- The determinant trick of Theorem 2 (c = ab ⇔ det((1,a),(b,c)) = 0, the product read off a 2×2 determinant with one input addition) is A. I. Mal'cev's interpretation of the ring ℤ in the Heisenberg group, where the commutator is a determinant (A. I. Mal'cev, "On a correspondence between rings and groups", 1960). Theorem 2 is that construction transported to bilinear forms.
- Equations in the Heisenberg group, and in non-virtually-abelian f.g. nilpotent groups, are undecidable: M. Duchin, H. Liang, M. Shapiro; A. Garreta, A. Miasnikov, D. Ovchinnikov. Theorem 2 recovers this in rank 2.
- Existential Presburger arithmetic is decidable (used in Theorem 3). DPRM.
- Decidability for rank 2 without additions: RankLawForIntegralBilinearForms (modulo V. Diekert, M. Elder, arXiv 1701.03297).

## 7. Open questions

1. Conjecture G for vector-valued B. With both additions, is every map either ring-interpreting through a rank-≥2 line slice, or, for each fixed value, a finite disjunction of rank-≤1 and linear pieces (decidable)? Both (x₁y₁ + x₂y₂, x₁y₂) and the Gaussian product are of the second kind (Proof §6).
2. Decidability of rank-2 cross systems with constant vectors.
3. Residue shadows. Over F_q every nonzero scalar is a unit (move 3 of FullGateLaw), so the rank threshold of the mod-q shadow should drop. Is the one-term rank-2 interface over F_q NP-complete for q ≥ 8?

## Credits

Source packages named above. A. I. Mal'cev (interpretation of ℤ via the Heisenberg commutator, behind Theorem 2); Y. Shitov; M. Duchin, H. Liang, M. Shapiro; A. Garreta, A. Miasnikov, D. Ovchinnikov; V. Diekert, M. Elder; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; F. Manin (Conjecture 7.2, used only for comparison); D. Ganz, Hexagon papers, for the bilinear programme.
