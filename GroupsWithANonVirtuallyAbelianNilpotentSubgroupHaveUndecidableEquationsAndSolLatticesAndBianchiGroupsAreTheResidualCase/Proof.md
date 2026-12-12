# Groups with a non-virtually-abelian nilpotent subgroup have undecidable equations, and Sol lattices and Bianchi groups are the residual case: proofs

Status: written proof, not independently audited. Theorem 1.1 is a promotion: it combines a published e-interpretation theorem with the now-proved undecidability of H10 over rings of integers. For finitely generated virtually nilpotent groups the same combination is already recorded in the literature (see §4). The new content is the uniform statement for the class N_max, and Theorem 2.1, which shows that the remaining open group rows are exactly the groups this method cannot reach.

## 0. Definitions and inputs

DP(G) is the Diophantine problem of G: decide finite systems of equations with constants. N_max (Garreta–Miasnikov–Ovchinnikov, arXiv 1805.04085, §4.3) is the class of groups in which, for every c, every set of c-nilpotent subgroups has a maximal element; equivalently all abelian subgroups are finitely generated.

Inputs.
- [GMO] Garreta–Miasnikov–Ovchinnikov, *Diophantine problems in solvable groups*, Bull. Math. Sci. 10 (2020), arXiv 1805.04085.
  - Theorem 4.16: if G ∈ N_max contains a nilpotent subgroup that is not virtually abelian, then a ring of algebraic integers O is e-interpretable in G, so D(O) ≤_m DP(G) (polynomial-time).
  - Theorem 4.28: N_max contains all polycyclic groups, all subgroups of GL_n(O) for every ring of algebraic integers O, all discrete subgroups of GL_n(ℝ), free and torsion-free hyperbolic groups, and limit groups. It is closed under direct and free products, extensions, and quotients by abelian normal subgroups.
- [KP/ABHS] Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman: ℤ is Diophantine in every ring of integers O_E of a number field E. With HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, H10 is Σ⁰₁-complete over every subring of a number field, orders included.

## 1. The promotion

**Theorem 1.1.** Let G be a finitely generated group in N_max with solvable word problem, containing a nilpotent subgroup that is not virtually abelian. Then DP(G) is Σ⁰₁-complete.

*Proof.* By [GMO] 4.16, D(O) ≤_m DP(G) for a ring O of algebraic integers (finitely generated as a ring, a subring of a number field). D(O) is Σ⁰₁-hard by [KP/ABHS], via H10(ℤ) ≤_m D(O). Membership in Σ⁰₁: enumerate assignments of words to the variables and check the equations with the word problem. ∎

**Corollary 1.2.** DP(G) is Σ⁰₁-complete for each of the following groups, whenever G contains a nilpotent subgroup that is not virtually abelian:
- (a) every virtually polycyclic group, in particular every virtually polycyclic group that is not virtually metabelian ([GMO] Theorem 4.31);
- (b) every finitely generated subgroup of GL_n(O_{K,S}), for every number field K, every finite S and every n. For example: arithmetic subgroups of K-groups whose unipotent radical of a minimal parabolic is not abelian; SL_n(O_{K,S}) and Sp_{2n}(O_{K,S}) with n ≥ 3, or n ≥ 2 respectively, which contain the Heisenberg group; Heisenberg groups over O_{K,S};
- (c) every finitely generated discrete subgroup of GL_n(ℝ), for example lattices in Lie groups containing a non-virtually-abelian discrete nilpotent subgroup;
- (d) free products and direct products of finitely many such groups with groups in N_max that have solvable word problem.

*Proof.* Each group lies in N_max ([GMO] 4.28) and has solvable word problem (linear over a number field, or polycyclic, or built from such by free or direct products). Apply Theorem 1.1. For (a), [GMO] Theorem 4.31 shows that a virtually polycyclic group which is not virtually metabelian contains a non-virtually-abelian nilpotent subgroup. ∎

## 2. The residual case

**Theorem 2.1.** In each of the following groups every nilpotent subgroup is virtually abelian, so Theorem 1.1 gives no lower bound:
- (i) G_U = O ⋊ U for every subring O of a number field F and every subgroup U ≤ O^× acting by multiplication. This includes every Sol lattice up to commensurability, and the Borel subgroups of SL_2(O).
- (ii) Every subgroup of SL_2(F) and of GL_2(F), for F a number field. This includes every Bianchi group SL_2(O_K) and every SL_2(O_{K,S}).
- (iii) Every subgroup of D^× for D a division algebra over a number field.

*Proof.* (i) In G_U, [(y, 1), (x, u)] = ((1 − u)y, 1). Let N ≤ G_U be nilpotent of class c. If N contains (x, u) with u ≠ 1 and (y, 1) with y ≠ 0, the c-fold iterated commutator [(y, 1), (x, u), …, (x, u)] = ((1 − u)^c y, 1) is nonzero because 1 − u is invertible in F, contradicting nilpotency. So either every element of N has u = 1, and N ⊆ O × {1} is abelian, or N ∩ (O × {1}) = 1, and N embeds into the abelian group U. Being virtually abelian for all nilpotent subgroups passes to subgroups and to finite-index overgroups (intersect a nilpotent subgroup with the finite-index subgroup). A Sol lattice ℤ² ⋊_A ℤ is commensurable with G_U for F real quadratic, O an order and U = ⟨ε⟩.

(ii) and (iii). Let N be a nilpotent subgroup of GL_2(F) or of D^× ⊂ GL_1(D)(F), and H its Zariski closure, a nilpotent algebraic F-group. Its identity component is H° = H_s × H_u (maximal torus times unipotent radical, commuting), and N ∩ H°(F) has finite index in N. We show that H° is abelian.
- In D^×: H_u is defined over F and, in characteristic 0, H_u(F) is Zariski dense in H_u. Elements of H_u(F) are unipotent elements of the division algebra D, so they equal 1 ((u − 1)^n = 0 forces u = 1). Hence H° = H_s is a torus.
- In GL_2: if H_u ≠ 1, it is a one-dimensional unipotent group, and its centraliser is (scalars)·H_u. So H_s is central and H° ⊆ (scalars)·H_u is abelian. Otherwise H° = H_s is a torus.

In both cases N ∩ H°(F) is abelian of finite index in N. ∎

**Remark 2.2 (the open group rows are exactly the residual case).** The remaining open group rows of the atlas are:
- Sol lattices (ELM);
- full Bianchi groups SL_2(O_K);
- SL_1(D) and D^× of odd degree.

These are precisely groups of type (i)–(iii). For every such group the GMO nilpotent route is unavailable, and hardness, if true, must come from a different interpretation. For SL_1(D) of even degree, hardness comes from quaternion subalgebras (the sandwich lemma); this route is unavailable in odd degree. For Sol lattices the one-variable fragment is decidable (SolLatticeEquationsWithOneVariableOutsideTheFibreAreDecidableOverEveryNumberField).

## 3. What is new and what is not

- The virtually nilpotent case of Theorem 1.1 is stated in the literature: Gray–Levine, arXiv 2605.30535, combine [GMO] Corollary 4.29 with the recent solutions of H10 over rings of integers. A related wreath-product statement appears in arXiv 2610.22719.
- The N_max form, Corollary 1.2(b)–(d) and Theorem 2.1 are recorded here.

## 4. Open

1. DP of groups in the residual case: Sol lattices beyond one free variable, SL_2(O_K) (with torsion, or with infinitely many units), D^× and SL_1(D) of odd degree.
2. Virtually polycyclic groups in the residual class other than Sol-type: for example ℤ^d ⋊_A ℤ with A semisimple without eigenvalue-one Jordan blocks. They reduce to ELM-type problems with several units, by the argument of SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations Theorem 1.1.

## References

A. Garreta, A. Miasnikov, D. Ovchinnikov, Diophantine problems in solvable groups, Bull. Math. Sci. 10 (2020), arXiv 1805.04085. P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (Hilbert's tenth problem over rings of integers). R. D. Gray, A. Levine, arXiv 2605.30535. arXiv 2610.22719 (Diophantine problem in wreath products). Companion packages: HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations, SolLatticeEquationsWithOneVariableOutsideTheFibreAreDecidableOverEveryNumberField, AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField.
