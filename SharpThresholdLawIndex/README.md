# The sharp threshold for bilinear and commutator decision problems: index and synthesis

Status: informal, not independently audited. This is an index. It states the law as best supported, the phase diagram, the status of every theorem in the ten packages of this round, what is prior art, and the open cells. Proofs are in the individual packages; `Proof.md` here contains only the short arguments that connect them and the reconciliation of overlapping results.

## 1. The law, as best supported

**Setting.** A *bilinear decision problem* asks for unknown vectors u_i, v_j (or group elements) satisfying prescribed linear conditions on pairing values B(u_i, v_j) (or on commutators [x_i, y_j]). A *one-term* system prescribes single values; a *multi-term* system prescribes linear combinations.

**The affine-readout law.** Such a problem is universal (Σ⁰₁-complete, and then automatically with one fixed object whose answer sets are all c.e. sets) exactly when the interface allows an *affine readout of a product*: a product of two unknowns can be transported, by conditions that are linear in the unknowns, into a slot where it can be compared with another unknown. Over ℤ there are exactly three known sources of such a readout:

- **(M1) a second term**: one linear relation between two pairing values (two-term systems are universal already in rank one, over every integral domain);
- **(M2) a third free coordinate**: rank ≥ 3 pairings, symplectic rank ≥ 4 commutator forms, the third mode of a 3-tensor, a non-abelian unipotent radical (the Heisenberg group inside SL_3(ℤ));
- **(M3) invertibility**: an infinite supply of units, which turns a pairing xu = 1 into a copy of a scalar across the bipartition (fields, local rings with large residue field).

When none of the three is present (one value per equation, rank two, finitely many units) the problem reduces to equations with rational constraints over SL_2(ℤ), which is virtually free, and is decidable (NP-complete for the standard pairing).

**What is a theorem and what is not.** The law is proved cell by cell for the families listed in §2 (all integral bilinear forms over ℤ, one or two terms; class-two groups with cyclic commutator subgroup; the single commutator equation in graph groups and one fixed affine group; 3-tensors; local rings and fields). It is not proved as a single metatheorem, and two candidate formulations of the invariant were refuted on the way (§4).

## 2. Phase diagram

### 2a. Scalar bilinear forms (rank r of the form, terms t per equation, ring R)

| R | t = 1, r = 1 | t = 1, r = 2 | t = 1, r ≥ 3 | t ≥ 2 |
|---|---|---|---|---|
| ℤ, every integral form | decidable | **decidable** (every form; NP-complete for the standard one) | **universal, one fixed table**, every form | universal (r ≥ 1) |
| ℚ, every field with POLY undecidable | decidable | **universal** (M3) | universal | universal |
| ℤ_(p), p ≥ 11 (local, residue field ≥ 8) | decidable | **universal** (M3) | universal | universal |
| ℚ[t], coordinate rings of ℚ-varieties with a rational point | decidable | **universal** (M3, retraction) | universal | universal |
| ℤ[i] and the other imaginary quadratic PIDs | decidable | decidable (modulo Lohrey–Zetzsche Thm 18 and Wise) | universal | universal |
| ℤ[1/p], real quadratic O_K | decidable | **open** (predicted universal) | universal | universal |
| F_q[t], ℤ[t] | decidable | **open** (predicted decidable) | universal | universal |
| finite fields | P | NP-complete | NP-complete | NP-complete |

### 2b. Arrays over ℤ (completion of partial arrays)

| object | rank 1 | rank 2 | rank 3 |
|---|---|---|---|
| matrices | P | NP-complete | universal |
| 3-tensors (and d-tensors, d ≥ 3) | decidable | **universal, one fixed tensor** (M2: third mode) | universal |

### 2c. Class-two nilpotent groups

| group | systems of one-commutator equations [U, V] = c | single equations | general systems |
|---|---|---|---|
| virtually abelian | decidable | decidable | decidable, semilinear answer sets |
| G/Z(G) of rank 2 (H_3(ℤ), ⟨a, b ∣ [a, b] = z^d⟩, any torsion) | **decidable** | decidable | universal, one fixed system |
| γ_2 ≅ ℤ, G/Z(G) of rank ≥ 4 (H_5(ℤ), …) | **universal, one fixed system** (M2: symplectic rank 4) | decidable | universal |
| free class-two N_{r,2}, every r; H_3 × H_3 | **decidable** | open (one unknown: decidable) | universal |
| graph groups N_Γ (one-term commutator relations) | the single equation [X, Y] = g **decidable** for every graph; systems open | open | universal |
| one fixed G_λ with three-term commutator relations | universal already for **one equation in two unknowns** [X, Y] = g_0 h_1^e h_2^n (M1 inside one equation) | universal | universal |

### 2d. Other groups

| group | Diophantine problem |
|---|---|
| every finitely generated nilpotent group, not virtually abelian | one fixed system with two exponent parameters realises every c.e. set; virtually abelian: semilinear answer sets |
| SL_2(ℤ), GL_2(ℤ) (virtually free) | decidable |
| SL_n(ℤ), GL_n(ℤ), n ≥ 3 | one fixed universal system (explicit equational Heisenberg subgroup ±H_{2n−3}(ℤ)) |
| hyperbolic, CAT(0), right-angled Artin, mapping class, braid groups | contain no H_3(ℤ): the commutator interface is unavailable |
| BS(1, k), lamplighters, Sol lattices (centreless) | open; outside the central interface |

## 3. Every theorem of this round, with status

| package | theorem | status |
|---|---|---|
| CorrectionsToRankTwoIntegerMatrixCompletionIsDecidable | audit: Theorem A correct; prior art (public ManinAIFrontiers/completion, also NP-complete); Verification EXPSPACE claim wrong; ℤ-vs-field conflict resolved (division in the scalar gadget xu = 1) | proved (audit), modulo Diekert–Elder Thm 14.2 |
| RankTwoCompletionAndTheUnitsOfTheRing | unit gates embed in rank-2 completion over every commutative ring; local rings with residue field ≥ 8: COMPL_2 ≡ POLY; r*(ℤ_(p)) = 2; imaginary quadratic PIDs decidable; "virtually free SL_2 ⇔ decidable" refuted; unit-law conjecture for S-integers | proved; the imaginary quadratic theorem modulo Lohrey–Zetzsche Thm 18 and Wise; unit law conjecture |
| TensorRankTwoCompletionIsUndecidable | rank-≤2 completion of partial 3-tensors ≡ POLY(R) over every domain; one fixed integer tensor with one varying entry; rank 1 decidable | proved (elementary) |
| OneCommutatorSystemsInClassTwoGroups | CV-systems: decidable for h(G/Z) = 2; universal for γ_2 ≅ ℤ, h(G/Z) ≥ 4; decidable in N_{r,2}; CV plus commutator-free product equations universal in H_3 | proved; decidable side modulo Diekert–Elder |
| FixedSystemUniversalityInNilpotentGroups | second-centre interface; Conjecture 4.1 of the commutator package (every non-virtually-abelian f.g. nilpotent group has a fixed universal system); nilpotent dichotomy | proved modulo the general bilinear compiler (Manin 7.2 + Koymans–Pagano); DPRM-only in many cases |
| RankLawForIntegralBilinearForms | one-term realisation: decidable for every integral form of rank ≤ 2, fixed universal table for every form of rank ≥ 3; intersection forms (b_2 ≤ 2 vs ≥ 3; torus vs genus ≥ 2; K3 Picard number 2 vs 3) | proved modulo Diekert–Elder |
| ThreeMechanismsPhaseDiagram | (rank, terms, ring) diagram; two terms universal in rank one (Robinson's identity); rank 2 ∃Th(k)-hard over domains retracting onto a field k with ≥ 8 elements; rank-2 gadget obstruction; Borel criterion | proved; Borel criterion conjecture |
| OneCommutatorSystemsAndFibres | cyclic γ_2: one-commutator systems decidable iff G/Z ≅ ℤ²; N_{n,2} decidable; H_5 a universal central quotient of the decidable N_{4,2}; automorphism-group law refuted; fibre law | proved modulo Diekert–Elder; fibre law a question |
| SingleCommutatorEquationAndPluckerSections | [X, Y] = g in class two ⇔ integral decomposable bivector in an affine section of Λ²ℤ^N; coordinate sections (graph groups) decidable; one fixed group, one equation, two unknowns universal | proved; decidable side modulo Diekert–Elder |
| FixedSystemsInArithmeticGroupsAndMinimality | explicit equational ±H_{2n−3}(ℤ) ⊂ SL_n(ℤ), fixed universal system for n ≥ 3; transfer principle and its failure for bare containment; one-value completion patterns never universal; smallest universal equation shapes | proved (undecidability itself prior art: Myasnikov–Sohrabi) |

## 4. Candidate laws refuted

1. **"Decidable iff SL_2(R) is virtually free."** False: rank-2 completion is decidable over ℤ[i] (modulo the cited theorems), where SL_2(ℤ[i]) contains ℤ²; and it is universal over ℤ_(p), whose SL_2 is not finitely generated. The invariant on the ring axis is the unit group.
2. **"Decidable iff the automorphism group O(B) is virtually free / of rank one."** False: O(B) is finite for definite forms of every rank, yet rank ≥ 3 is universal. False also for groups: N_{3,2} has GL_3(ℤ) symmetry and decidable one-commutator systems.
3. **"One commutator per equation is decidable, two are universal" (class two).** False in general: one commutator equation in two unknowns is universal in a suitable class-two group (Roman'kov 2016; fixed-object form in SingleCommutatorEquationAndPluckerSections); and in H_3(ℤ), commutator-value equations plus commutator-free product equations are universal.
4. **"The rank of γ_2 controls the commutator equation."** False: graph groups have γ_2 of every rank and decidable [X, Y] = g; H_5 has γ_2 ≅ ℤ and universal one-commutator systems.

## 5. Strongest new results

1. **Rank law for every integral bilinear form**, with its topological corollary: realising a partial table of intersection numbers is decidable iff b_2 ≤ 2 (closed 4-manifolds) or genus 1 (surfaces), and otherwise one fixed table is universal.
2. **Tensor rank two is undecidable over ℤ** while matrix rank two is NP-complete: the threshold depends on the order of the array.
3. **The unit group, not the field property or SL_2, decides the ring dependence**: r*(ℤ) = 3, r*(ℤ_(p)) = 2 for p ≥ 11.
4. **Symplectic two versus four** for prescribed commutators (H_3 versus H_5), and **every non-virtually-abelian nilpotent group carries a fixed universal system**.
5. **One commutator equation in two unknowns** suffices for fixed-object universality in class two, and the dividing line for that equation is one-term versus multi-term commutator relations (Plücker coordinate sections versus affine sections).

## 6. Prior art (do not reclaim)

| result | source |
|---|---|
| integer rank-2 completion decidable and NP-complete | public package ManinAIFrontiers/completion |
| rank-2 completion over ℚ undecidable (ℤ-vs-ℚ contrast) | public packages RankTwoRationalMatrixCompletionIsUndecidable, RankTwoGeometricUniversality (now unconditional by Bhargava–Burungale) |
| rank-3 completion ≡ polynomial systems over any commutative rings R ⊂ S | Shitov, arXiv 1611.01559, Thm 7 (= rxiv 2107.0049, Thm 3.3, Cor 6.10) |
| equations with rational constraints in virtually free groups | Diekert–Elder, arXiv 1701.03297, Thm 14.2, Cor 15.1; Lohrey–Sénizergues; Dahmani–Guirardel |
| multi-term bilinear systems e-interpret a ring | Garreta–Miasnikov–Ovchinnikov, arXiv 1805.02573, Thm 1.9, 1.10 (with Koymans–Pagano, arXiv 2412.01768) |
| single equations in class two with (virtually) cyclic γ_2 decidable; systems undecidable in every N(p, q) | Duchin–Liang–Shapiro, arXiv 1401.2471; Levine, arXiv 2009.10651, Thm 4.7 |
| a class-two group with undecidable [X_1, X_2] = g | Roman'kov, J. Group Theory 19 (2016) |
| one-unknown equations in class two decidable; class-3 single equations undecidable | Repin; Repin/Truss (as quoted by DLS and Levine) |
| DP of GL_n(ℤ), SL_n(ℤ), UT_n(ℤ), n ≥ 3 undecidable; root subgroups Diophantine | Myasnikov–Sohrabi, Thm 4.1, 7.1; GMO, Bull. Math. Sci. 10 (2020) |
| equations in Nil-type Seifert 3-manifold groups undecidable, single equations decidable | Gray–Levine, arXiv 2512.07690 |
| PSD rank-k completion (all-ones diagonal) NP-hard for k ≥ 2 | Eisenberg-Nagy–Laurent–Varvitsiotis, arXiv 1203.6602 |
| realisation spaces universal as the object varies | Mnëv; Vakil, Invent. Math. 164 (2006) (contrast: here the object is fixed) |
| universal Diophantine equation (fixed polynomial) | Matiyasevich; Jones, J. Symbolic Logic 47 (1982) |

## 7. Open cells

1. Rank-2 one-term completion over ℤ[1/p], real quadratic O_K (predicted universal), over F_q[t], ℤ[t] (predicted decidable), over imaginary quadratic O_K of class number > 1, and over ℤ_(p) with p ≤ 7.
2. Same-set Gram systems for non-unimodular binary forms (equations twisted by a partial isomorphism of finite-index subgroups of SL_2(ℤ), the group shape of SL_2(ℤ[1/n])).
3. Class two with γ_2 of rank ≥ 2: the *Plücker conjecture* — CV-systems are decidable iff, in some basis of G/Z(G), the commutator relations are spanned (over ℚ) by Plücker basis vectors (graph groups), and have a fixed universal system otherwise. Proved for cyclic γ_2, for free N_{r,2}, for H_3 × H_3, and for the single equation [X, Y] = g; open in general.
4. The least rank of γ_2 for which [X, Y] = g can be undecidable (≥ 2; is it 2?).
5. Border rank and symmetric tensor rank two over ℤ; the smallest universal fixed tensor and matrix.
6. Centreless solvable groups (BS(1, k), lamplighters, Sol lattices) and arithmetic groups of ℚ-rank ≥ 2 other than SL_n (Sp_{2g}(ℤ), g ≥ 2).
7. A finitely generated group with decidable Diophantine problem that contains H_3(ℤ).

## 8. Assessment

The threshold "rank two decidable, rank three universal" is real and robust over ℤ: it holds for every integral bilinear form, has clean topological and lattice-theoretic corollaries, and reappears with the right shifts in groups (symplectic 2 versus 4; SL_2(ℤ) versus SL_3(ℤ)), in tensors (shifted down to 2 by the third mode) and across rings (shifted down to 2 by infinite units). The three-mechanism explanation (second term, third coordinate, units) accounts for every cell that was settled and predicts the open ones. But the individual endpoints are largely known — integer rank-2 decidability and NP-completeness, the ℤ-versus-ℚ contrast, rank-3 universality (Shitov), multi-term universality (Garreta–Miasnikov–Ovchinnikov), undecidability for SL_3(ℤ) and for nilpotent groups — and the law is a classification of specific families rather than a single theorem with a checkable hypothesis. The genuinely new content (the rank law for all forms with its 4-manifold corollary, tensor rank two, the unit-group dependence with ℤ_(p), symplectic 2 versus 4, the nilpotent fixed-system dichotomy, and the single-equation Plücker picture) is enough for one solid paper in combinatorial group theory and computability, organised around the three mechanisms. Calling it a *fundamental law* would overstate it until the open ring cells (ℤ[1/p], F_q[t]) and the Plücker conjecture for class two are settled, because those are exactly the cases where the three-mechanism explanation makes a prediction that could fail.

## Credits

See the individual packages. Principal external inputs: Diekert, Elder; Shitov; Garreta, Miasnikov, Ovchinnikov; Myasnikov, Sohrabi; Duchin, Liang, Shapiro; Levine; Roman'kov; Repin; Lohrey, Zetzsche; J. Robinson; Bhargava, Burungale; Koymans, Pagano; DPRM.
