# Graph and tensor isomorphism from the bilinear Diophantine programme: index

Status: informal, not independently audited. This is an index of seven packages written together. It also records the literature and prior-art checks behind them.

## The question

How far do the bilinear Diophantine tools go towards graph isomorphism (GI) and tensor isomorphism (TI)? The tools are Manin Conjecture 7.2, the bilinear undecidability compiler, box Manin NP-completeness, and the identification of bilinear-system instance equivalence with 3-TI. The test applied to each target: is it already known, is it a renaming, and does the reduction respect the right group action?

## The literature event that reshapes the question

Y. Qiao and C. Zhang, "Testing isomorphism of finite groups in time polynomial in the group order" (manuscript, 3 November 2026; submitted to STOC 2027; unrefereed; its own methodology statement says the main results were generated with an AI system) claims two things:
- Cayley-table group isomorphism (GpI-Table) in poly(N) (Theorems 1.1 and 9.1).
- 3-tensor transporters over F_q, within any subgroup given by generators, in q^{O(n)} (Theorem 8.1).

If correct, the 1978 question "GI ≤ GpI?" becomes the question "GI ∈ P?". All statements below that use it say so.

## Packages

| Package | Track | Headline | Status |
|---|---|---|---|
| [FaithfulGraphToGroupReductionsAreExponential](../FaithfulGraphToGroupReductionsAreExponential/README.md) | GI side | If A_n acts faithfully on a finite group G, then \|G\| ≥ 2^{(1−o(1))√(n log n)}, and \|G\| ≥ 2^{⌊n/4⌋} with the classification. So every automorphism-faithful reduction GI → GpI-Table (faithful functorial, Baer–Lovász–Tutte-shaped) is exponential. Tight. | proved (exponential form uses the Schreier conjecture) |
| [IsomorphismReflectingMapsToCayleyGroups](../IsomorphismReflectingMapsToCayleyGroups/README.md) | GI side | Any isomorphism-reflecting map from a class with t isomorphism types to groups has order 2^{Ω((log t)^{1/3})}, and this is sharp. So there is no polynomial kernel reduction to GpI-Table from GI, from tournaments, or from unions of cycles. Kernel routes through 3-TI plus a q^{O(n)} algorithm cost 2^{Ω(n^{2/3})}. | proved for solvable targets; all groups modulo Pyber's enumeration theorem |
| [RelabellingIsomorphismOfDiophantineInstances](../RelabellingIsomorphismOfDiophantineInstances/README.md) | GI side | Diophantine, bilinear and point–line instances up to renaming: relabelling and signed or monomial changes are GI-complete. The (GL,GL,S) and (GL,GL,Mon) cells lie between code equivalence and TI, and their lex-leaders are NP-complete. Isomorphism at the degree-3 wall is in P (Luks) although realisability there is universal. | proved; TI-hardness of the 3-mode monomial cell open |
| [TensorRestrictionDecidabilityLadder](../TensorRestrictionDecidabilityLadder/README.md) | infinite rings | TI (all modes invertible) is decidable over Q and Z. Freeing one mode is Σ⁰₁-complete over Q and Z, already for a fixed format and source, and NP-complete over F_q. Freeing all modes is Shitov. | proved; GGG and MMM ends prior art; one pattern (SPAN-R1) open |
| [RationalNilpotentEpimorphismUndecidable](../RationalNilpotentEpimorphismUndecidable/README.md) | infinite rings | Epimorphism of finite-dimensional class-2 nilpotent Lie algebras over Q is Σ⁰₁-complete, even onto a fixed Heisenberg ⊕ abelian target. Isomorphism is decidable. This is the rational counterpart of Remeslennikov (1979, over Z). | proved, using recalled Malcev facts |
| [PinnedSystemEquivalenceIsTensorIsomorphism](../PinnedSystemEquivalenceIsTensorIsomorphism/README.md) | complexity | Equivalence of bilinear systems with right-hand sides is 3-TI-complete with the number of right-hand-side columns in the input; quadratic systems with constants as well. Closes the open remark of BilinearSystemInstanceEquivalence. Alternating version only up to a scalar. | proved |
| [QiaoZhangTransporterConsequences](../QiaoZhangTransporterConsequences/README.md) | literature | Modulo Qiao–Zhang: GI ≤_p GpI-Table ⟺ GI ∈ P. \|Aut T\|, orbit sizes and transporter counts in q^{O(n)} for any subgroup. TI_SL, TI_O (odd q), TI_Sp and monomial TI in q^{O(n)}. Lists what is untouched. | proved modulo the manuscript |

## Strongest results, ranked

1. **The two GI → GpI-Table barriers, read together.**
   - Every polynomial kernel reduction is ruled out, unconditionally for solvable targets (IsomorphismReflectingMapsToCayleyGroups).
   - Every automorphism-faithful reduction needs exponential order (FaithfulGraphToGroupReductionsAreExponential).
   - Under Qiao–Zhang, any polynomial reduction at all would prove GI ∈ P. So no gadget of ours (Baer correspondence, Baer–Lovász–Tutte groups, height-bounded class-2 groups, group-equation compilers) can yield GI ≤_p GpI-Table.
2. **The one-mode decidability line** (TensorRestrictionDecidabilityLadder, RationalNilpotentEpimorphismUndecidable).
   - Over Q and Z: isomorphism is decidable, but freeing one mode, or passing to epimorphisms of class-2 nilpotent Lie algebras, is undecidable.
   - Over F_q the same step goes from NP ∩ coAM to NP-complete.
3. **Pinned bilinear-system equivalence ≡ 3-TI**, uniformly (PinnedSystemEquivalenceIsTensorIsomorphism).

## Prior-art audit (what is not new)

- Tensor rank, and so tensor restriction, is undecidable over Z: Shitov, arXiv:1611.01559, Theorem 2 and Corollary 4. Over Q it follows from the same theorem and Bhargava–Burungale.
- TI over Q and number fields is decidable via Sarkisyan's orbit algorithm (stated in arXiv:2512.21182, Theorem 4.3 / Corollary 4.4). TI over Z is decidable by Grunewald–Segal. 2×2×2 TI over Z is equivalent to the principal ideal problem (Grochow–Qiao–Stange–Sun, arXiv:2611.00735). Integral 2×3×3 TI is in BQP (Huffstutler, arXiv:2611.23186). The stock residual "TI over Q (general)" was stale.
- Epimorphism of f.g. class-2 nilpotent groups is undecidable (Remeslennikov 1979, seen through secondary sources). The Diophantine problem in non-virtually-abelian nilpotent groups interprets rings of integers (Garreta–Miasnikov–Ovchinnikov, arXiv:1805.04085). Epimorphism testing for Cayley-table groups: Grochow–Srivastava–Thakkar, arXiv:2609.07429.
- Fixing two modes invertible and freeing one is MinRank-type (Buss–Frandsen–Shallit, Corollary 20).
- Search- and counting-to-decision for TI over F_q in q^{O(n)} are known, as are polynomial-time versions for class-2 exponent-p groups in the Cayley-table model (Grochow–Qiao CCC 2021; arXiv:2306.16317, Theorem 1.5, §§7.3–7.4). Mathon-type reductions are known for groups (Skresanov, arXiv:2503.01180) and for codes (Biasse–Hostetler–Jaindungarwal, arXiv:2609.25483). Search-to-decision for linear code equivalence: arXiv:2609.31517, arXiv:2608.10967.
- A faithful functorial TI → GI reduction needs q^{n−1} vertices. This is already in the earlier package ComplexityLensIsomorphism (Graph.md).
- Bounded-degree point–line configurations have isomorphism in P (Luks 1982). Lex-least graph forms are NP-hard (Babai–Luks 1983).
- GI ≤ TI and GI ≤ class-2 exponent-p group isomorphism in the generator model: Grochow–Qiao, arXiv:1907.00309, Corollary 3.7.
- Both GI → GpI-Table counting barriers are short. They may be folklore, but we found neither stated in print. Chattopadhyay–Torán–Wagner (no AC⁰ reduction) is the closest published result.

## Hexagon audit (D. Ganz, Hexagon 2612.00981, "Invariants versus Canonical Forms")

This is the only Hexagon work in the catalogue window with GI/TI content.
- Theorem II.1, the order-13 obstruction to equivariant line frames for tr(XYZ) over F_3: checked, correct.
- Theorem II.6(1), one-sided matrix-code equivalence in polynomial time: this is left–right equivalence of the slice tuple (module isomorphism), already known. Polynomial-time canonical forms are in Qiao–Sun, arXiv:2409.12457.
- Theorem II.4 (almost-all ordinary TI in every even order d ≥ 4, answering Problem 1.7 of Li–Li–Qiao–Tao–Wang, arXiv:2604.00591) is given only as a proof sketch, and its d = 4 singular branch is not written out. Unverified.
- Under Qiao–Zhang, the decision part of II.1 is also covered in q^{O(n)} time, but not in the polynomial time that II.1 claims.

## Open cells

- GI → GpI-Table: polynomial conjunctive or disjunctive-truth-table reductions; kernel-tolerant faithful barriers; an isomorphism-reflecting map of order 2^{O(n^{2−ε})}.
- TI-hardness of the 3-mode (GL, GL, Mon) cell (D'Alconzo has it only for at least 4 modes).
- SPAN-R1 over Q: is a rational matrix space spanned by its rank-one members? This is also the one-invertible-mode restriction pattern and the embedding problem for class-2 nilpotent Lie algebras.
- Exact pinned alternating equivalence ≤ 3-TI. TOCI ⊆ TI (Lysikov–Walter Question I.11). \|Aut T\| ∈ FP^TI in polynomial time. Search-to-decision over Q.
- A canonical form for 3-tensors in q^{O(n)}. Lex-leaders are NP-hard; isomorphism is q^{O(n)} modulo Qiao–Zhang.
- Complexity of TI over Q (no elementary bound known). Q[ε]-degeneration.

## Errors found in earlier packages

No mathematical errors. Closed or stale items:
- The open Remark 1.4 of BilinearSystemInstanceEquivalence is closed by PinnedSystemEquivalenceIsTensorIsomorphism.
- The residual "TI over Q (general)" is decidable (prior art).
- Follow-ups on TI over Z should credit Huffstutler (arXiv:2611.23186).

## Corrections (added after the follow-up round; see QiaoZhangCrossoverIndex)

- **Scope of the kernel barrier.** "Every polynomial kernel reduction is ruled out" holds for reductions to *unmarked* Cayley-table groups. Point marks (as in Zhang–Wang–Zhuang, arXiv 2611.18084, Lemma 2.6) can carry extra information; for marked targets the mark-dependent bound is in CayleyTableAlgebraIsomorphismLandscape.
- **Tightness.** GraphIsomorphismWithLinearDimensionTensors gives a polynomial-time, automorphism-faithful map from graphs to groups of order p^{3n+1}. So the exponential bound of FaithfulGraphToGroupReductionsAreExponential is tight for actual graph-to-group maps, not only for abstract A_n-actions, and the least order of an isomorphism-reflecting map lies between 2^{Ω(n^{2/3})} and 2^{O(n)}.
- **Stale open cells.** The exact-marks and characteristic-2 items of PinnedSystemEquivalenceIsTensorIsomorphism are closed by ExactMarkedCommutatorIsomorphism and QuadraticMapEquivalenceInCharacteristicTwo.

## Credits

Y. Qiao, C. Zhang; J. A. Grochow, Y. Qiao, K. E. Stange, X. Sun; X. Sun; Y. Shitov; Sarkisyan; F. Grunewald, D. Segal; V. N. Remeslennikov; A. Garreta, A. Miasnikov, D. Ovchinnikov; J. Buss, G. Frandsen, J. Shallit; S. V. Skresanov; J.-F. Biasse, A. V. Hostetler, A. Jaindungarwal; L. Babai, E. M. Luks; G. L. Miller; A. Chattopadhyay, J. Torán, F. Wagner; L. Pyber; G. D'Alconzo; V. Lysikov, M. Walter; T. Huffstutler; Bhargava–Burungale; D. Ganz (Hexagon 2612.00981).

See [Proof.md](Proof.md) for how the packages fit together.
