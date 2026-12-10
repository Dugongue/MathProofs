# Rank-two completion over S-integers: the Borel group of the zero entries and the status of the ℤ[1/p] cell

Status: informal, not independently audited. Theorems 1 and 2 are proved in full (elementary). Theorem 3 assembles opened results: Ganardi–Lohrey–Zetzsche arXiv 2002.03837 Thm 5.1; Kharlampovich–López–Miasnikov arXiv 1903.10068v3 Thm 1 and abstract; Martínez-Ranero arXiv 2611.05687 Thm 1.1 and Cor 1.2. The ℤ[1/p] and real quadratic cells remain **open**.

**Question.** The round-1 Borel criterion predicts that rank-2 completion is undecidable over ℤ[1/p] and over real quadratic O_K, because their Borel subgroups are not virtually abelian. What exactly does the Borel subgroup do in the problem, and how much does it decide?

**Theorem 1 (zero entries are Borel constraints; the reduction to exponent equations over SL_2 of any ring of S-integers is ProductReadoutLawAndTheDecidableSide Thm 4.1, which we follow for PIDs to identify the Borel subgroup).** Let R be a principal ideal domain with R/dR finite for every d ≠ 0. Rank-2 completion over R (pinned I_2, entries in R) reduces, by finitely many computable guesses, to graph-shaped systems of equations over SL_2(R) with constants, in which **every unknown ranges over the Borel subgroup B(R)**. A nonzero entry d gives a transfer in U(R)·A·U(R), a finite union of double cosets of the unipotent group. A zero entry gives a transfer in J·B(R). For R = ℤ these are exponent equations over SL_2(ℤ) with the single base T. For R = ℤ[1/p] they are exponent equations over SL_2(ℤ[1/p]) with bases T and δ = diag(p, p^{−1}), every unknown having the form ±δ^k δ^{−m} T^n δ^m. For R = O_K real quadratic (class number 1) the unknowns lie in a Sol lattice ±(O_K ⋊ ε^{2ℤ}).

**Theorem 2 (torus normal form for ℤ[1/p]).** A partial matrix with entries in ℤ[1/p] has a completion of rank ≤ 2 over ℤ[1/p] that factors through ℤ[1/p]² iff there are exponents k_i, l_j ≥ 0 such that the rescaled partial matrix (p^{k_i + l_j} M_ij) is integral and has an integer factorisation U Wᵀ of width 2. The ℤ[1/p] problem is the ℤ problem taken up to the infinite torus (p^ℕ)^{rows + columns}. Over ℤ the torus is {±1}.

**Theorem 3 (what does and does not settle the cell).**
(a) The ambient problem of Theorem 1, exponent equations over SL_2(ℤ[1/p]) in the bases T, δ, is **undecidable**. It contains exponent equations over ⟨δ, T⟩ ≅ BS(1, p²), which are undecidable by Ganardi–Lohrey–Zetzsche Thm 5.1. So no decidability proof can pass through the ambient group, as Theorem A did for ℤ through the virtually free SL_2(ℤ).
(b) The Diophantine problem of the Borel group itself is **open**: the published decidability of equations in BS(1, k) was withdrawn, and only quadratic equations are proved decidable (KLM arXiv 1903.10068v3, Thm 1). So "the problem e-interprets the infinite Borel group" cannot by itself give undecidability.
(c) Unit gadgets give nothing over ℤ[1/p] or real quadratic O_K: the unit-gate problem is decidable over every finitely generated domain of characteristic 0 (companion round-2 analysis).
(d) The neighbouring **single-use** fragment of H_3(R), i.e. (R, +, |), *is* undecidable at exactly these rings, and decidable at ℤ and imaginary quadratic O_K (Martínez-Ranero Thm 1.1, Cor 1.2; HeisenbergFragmentLaw Thm B). This is the one proved instance known to us where a finitely generated infinite unit group flips a bilinear fragment from decidable to undecidable.

**Sharpened Borel criterion.** For rank-two completion (the pinned fragment) over a PID R with finite residue rings, the problem is exactly the B(R)-constrained transfer problem of Theorem 1. When B(R) is virtually abelian and SL_2(R) is virtually free (R = ℤ) or virtually special (imaginary quadratic), it is decidable. The criterion's remaining content is a claim about B(R)-constrained transfer systems in SL_2(R) for B(R) ≅ ±BS(1, p²) (ℤ[1/p]) or a Sol lattice (real quadratic O_K). Of the three neighbouring problems, one (DP of the Borel subgroup) is open. The other two (exponent equations in the Borel subgroup; divisibility over R) are undecidable, but both use full readable addition, which completion lacks.

| cell | Borel B(R) | rank-2 completion | DP(B(R)) | ExpEq(B(R)) | (R, +, \|) |
|---|---|---|---|---|---|
| ℤ | ±ℤ | decidable, NP-complete | decidable | decidable | decidable |
| imaginary quadratic O_K | finite ⋉ ℤ² | decidable (round 2, modulo Lohrey–Zetzsche, Wise) | decidable | decidable | decidable |
| ℤ[1/p] | ±BS(1, p²) | **open** | open | undecidable | undecidable |
| real quadratic O_K | ±Sol lattice | **open** | not found | not found | undecidable |
| ℚ (not f.g.) | ℚ^× ⋉ ℚ | undecidable | — | — | decidable |

**Open.** The two cells. Our assessment: the evidence is genuinely split. The Borel prediction is supported by the S-integer divisibility theorem. The opposite prediction ("decidable", from the tameness of unit gadgets) is supported by the absence of any three-term readout in rank-two completion (Proposition 2.2 of ThreeMechanismsPhaseDiagram). Neither argument transfers.

**Credits.** Ganardi, Lohrey, Zetzsche; Büchi, Senger; Kharlampovich, López, Miasnikov; Martínez-Ranero; Diekert, Elder; Lohrey, Zetzsche.
