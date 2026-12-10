# One-commutator systems in class-two groups, and the fibre form of the law

Status: informal, not independently audited. Decidability statements proved modulo Diekert–Elder (arXiv 1701.03297, Theorem 14.2).

**Question.** In a nilpotent group of class 2, systems of equations each of which prescribes one commutator, [x_i, y_j] = c_ij. When are they decidable?

| Theorem | Statement | Status |
|---|---|---|
| 1.1 | γ_2(G) infinite cyclic: one-commutator systems decidable iff G/Z(G) ≅ ℤ²; for rank of the commutator form ≥ 4 one fixed coefficient-free one-commutator system realises every c.e. set; two-commutator systems always have such a system | proved (from the rank law and the two-term theorem) |
| 2.1 | One-commutator systems decidable in every free nilpotent class-2 group N_{n,2}, every rank n (a nonzero x ∧ y = c confines x, y to the plane of c; reduce to independent determinant systems per plane) | proved mod Diekert–Elder |
| 2.2 | Two-commutator systems over N_{n,2} (with constants): a fixed universal system | proved |
| 2.3 | H_5(ℤ) is a central quotient of N_{4,2}: decidable group, universal quotient | proved (remark) |
| 3.1 | "Decidable iff the automorphism group is virtually free" refuted (N_{3,2}: GL_3(ℤ) symmetry, decidable); what matters is the stabiliser of a nonzero fibre | proved |
| 3.3 | Fibre form of the law for vector-valued forms | question, with evidence (∧, direct sums, M_2, Roman'kov's single-equation example) |

**The resulting picture for groups with cyclic commutator subgroup.** Single equations: decidable (Duchin–Liang–Shapiro; Levine for virtually cyclic). Systems of one-commutator equations: decidable iff G/Z(G) ≅ ℤ² (H_3(ℤ) yes; every H_{2m+1}(ℤ) with m ≥ 2 no). Systems of two-commutator equations: universal. So the higher Heisenberg groups sit strictly between: single equations decidable, the simplest systems already universal.

**Prior art.** Duchin–Liang–Shapiro, arXiv 1401.2471 (single equations in class 2 with rank-one commutator subgroup decidable; systems undecidable in every N(2, q), with many commutators per equation, Theorem 4); Levine, arXiv 2009.10651 (virtually cyclic commutator subgroup); Roman'kov, J. Group Theory 19 (2016) (single [X_1, X_2] = g undecidable in some class-2 group; quoted from Levine's introduction, not opened); Garreta–Miasnikov–Ovchinnikov (Diophantine problems in nilpotent groups). The commutator interface: CommutatorInterfaceForGroupEquations.

**Why it matters outside logic.** Lattices in nilpotent Lie groups (Heisenberg groups, free nilpotent groups) are basic objects of geometric group theory; this gives a sharp decidability map for their simplest systems of commutator equations and shows a free nilpotent group is better behaved than its Heisenberg quotient.

**Open.** Question 3.3; one-commutator systems in class-2 groups with γ_2 of rank ≥ 2 other than N_{n,2} and direct sums (Roman'kov shows some are undecidable already for a single equation).

**Credits.** Duchin, Liang, Shapiro; Levine; Roman'kov; Diekert and Elder.
