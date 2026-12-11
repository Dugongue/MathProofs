# Consequences of the Qiao–Zhang transporter theorem for graph, group and tensor isomorphism

Status: informal, not independently audited. Every result here is conditional on the Qiao–Zhang manuscript, which is unrefereed.

## The problem and the literature event

Y. Qiao and C. Zhang, "Testing isomorphism of finite groups in time polynomial in the group order" (manuscript dated 3 November 2026, submitted to STOC 2027; cited as [1] in arXiv:2611.18084) claims:

- **Theorem 1.1 / 9.1.** Isomorphism of finite groups of order N given by Cayley tables (GpI-Table) is decidable in time poly(N), and the full coset Iso(G, H) can be computed in that time.
- **Theorem 1.2 / 8.1.** For U_i = F_q^{n_i}, tensors T, T′ ∈ U₁ ⊗ U₂ ⊗ U₃ and *any* subgroup Γ ≤ GL(U₁) × GL(U₂) × GL(U₃) given by generators, a deterministic algorithm computes the transporter Trans_Γ(T, T′) (empty, or one element together with generators of Stab_Γ(T)) in time q^{O(n₁+n₂+n₃)} poly(input size).
- **Theorem 1.3.** Matrix tuple congruence and quadratic form tuple isometry over F₂ in 2^{O(n)} poly(n, m).

The manuscript states that its main results were generated with an AI system and rewritten by the authors. We have read the statements (Theorems 1.1–1.3, 8.1, 9.1, Corollary 1.4 and §1.6), not the 270-page proofs. Below, "modulo QZ" means "assuming Theorems 8.1 and 9.1 of that manuscript".

Before this, the best bounds were q^{Õ(n^{1.5})} for 3-tensor isomorphism (Ivanyos–Mendoza–Qiao–Sun–Zhang, FOCS 2024, after Sun, STOC 2023) and N^{(1/4+o(1)) log N} for GpI-Table (Rosenbaum).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every decision problem L (in particular GI, or isomorphism on any graph class): L ≤_p GpI-Table ⟺ L ∈ P. So the 1978 question "GI ≤ GpI?" becomes the question "GI ∈ P?". | proved modulo QZ Thm 9.1 (trivial) |
| 2 | Given T and generators of Γ ≤ ∏ GL(U_i) over F_q (for alternating matrix spaces the time bound already follows from Grochow–Qiao counting-to-decision plus QZ), the orders \|Γ\|, \|Stab_Γ(T)\|, the orbit size \|Γ·T\| and the number of Γ-transporters T → T′ are computable deterministically in q^{O(n₁+n₂+n₃)} poly(input). In particular \|Aut T\| for ordinary 3-TI. | proved modulo QZ Thm 8.1 |
| 3 | \|Aut G\| and the number of isomorphisms G → H for Cayley-table groups are computable in poly(N). | proved modulo QZ Thm 9.1 |
| 4 | Special-linear, orthogonal (odd q), symplectic and monomial 3-tensor isomorphism over F_q (TI_SL, TI_O, TI_Sp, monomial TI), and the isometry group of any given bilinear form, are all computable in q^{O(n)}. (Unitary and characteristic-2 orthogonal cases: encoding not checked, not claimed.) So TI and TI_SL have the same singly exponential complexity; the open question of a polynomial-time reduction TI_SL ≤ TI (Chen–Grochow–Qiao–Tang–Zhang, Open Question 1.9) is unaffected. | proved modulo QZ Thm 8.1 |
| 5 | Our own TI-complete problems inherit q^{O(n)} algorithms with linear dimension blow-up: instance equivalence of homogeneous bilinear systems over F_q (package BilinearSystemInstanceEquivalence), alternating matrix space isometry, matrix code equivalence. | proved modulo QZ Thm 8.1 and the cited reductions |
| 6 | Nothing here changes: TI ∈ NP ∩ coAM; "box Manin ≤_T TI ⇒ PH = Σ₂ᵖ" (package ManinSolvabilityVersusTensorIsomorphism); NP-completeness of lex-leader canonical forms (package TensorLexLeaderNPComplete); the structure-query lower bound for TI_SL ≤ TI (package TensorStructureQueriesSeeOnlyDeterminants). QZ is not a polynomial-time reduction, so none of these statements is touched. | checked |

## What becomes open or sharper

- **Canonical forms.** Lex-leader canonical forms for 3-tensors are NP-hard (package TensorLexLeaderNPComplete) while isomorphism is in q^{O(n)} (QZ). Is there a canonical form for n × n × n tensors computable in q^{O(n)}? Matrix tuples have polynomial-time canonical forms under the left-right and conjugation actions (Qiao–Sun, arXiv:2409.12457, FOCS 2024).
- **Mathon analogue for TI.** Item 2 computes \|Aut T\| in the same q^{O(n)} time as isomorphism, but whether \|Aut T\| ∈ FP^TI (a polynomial-time Turing reduction) remains open. Related reductions are known for groups (Skresanov, arXiv:2503.01180: GpI reduces to group automorphism and automorphism counting) and for codes (Biasse–Hostetler–Jaindungarwal, arXiv:2609.25483: code equivalence is polynomially equivalent to counting and generating permutation automorphism groups).
- **ETH for TI** (QZ §1.6): can 3-TI be solved in q^{o(n)}? No conditional lower bound is available: the NP-hardness of lex-leaders does not transfer to isomorphism (TI is not NP-hard unless PH collapses), and QZ itself notes that ETH for k-SAT has been claimed refuted.
- **GI ∈ P.** QZ §1.6 names tournament isomorphism as the next obstacle. The companion package FaithfulGraphToGroupReductionsAreExponential shows that a reduction GI ≤ GpI-Table cannot be automorphism-faithful, so it cannot follow the Baer–Lovász–Tutte shape.

## Prior art and credit

All algorithmic content is due to Qiao and Zhang (manuscript, November 2026). Item 1 is their own remark in different words (QZ §1.4: GpI-Table no longer blocks GI ∈ P). Items 2–3 are routine combinations with deterministic Schreier–Sims (Sims; Furst–Hopcroft–Luks 1980). The running-time statement of item 2 also follows from known counting-to-decision reductions: Grochow–Qiao (CCC 2021, Proposition 17) and Grochow–Qiao, arXiv:2306.16317, Theorem 1.5 and §7.4, compute \|Aut\| of an alternating matrix space with q^{O(n)} overhead and decision-oracle calls, by Mathon's subgroup-chain method. With QZ as the oracle that gives the same q^{O(n)} bound; our route through the stabiliser generators is a direct alternative, and it handles an arbitrary subgroup Γ. Item 4 is a direct reading of the subgroup clause of QZ Theorem 8.1. The application of QZ to rings and to bilinear maps over finite commutative rings is in Zhang–Wang–Zhuang, arXiv:2611.18084.

## Credits

Y. Qiao, C. Zhang; W. Zhang, Z. Wang, J. Zhuang; J. A. Grochow, Y. Qiao (TI class); X. Sun; G. Ivanyos, E. J. Mendoza, Y. Qiao, X. Sun, C. Zhang; Z. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang; S. V. Skresanov; J.-F. Biasse, A. V. Hostetler, A. Jaindungarwal; C. C. Sims; M. Furst, J. Hopcroft, E. Luks.

See [Proof.md](Proof.md).
