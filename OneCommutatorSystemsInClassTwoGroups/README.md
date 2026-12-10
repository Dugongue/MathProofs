# Prescribed commutators in class-two groups: symplectic rank two is decidable, rank four is universal

Status: informal, not independently audited. Theorems 1, 2, 3, 4, 5 are proved in full in `Proof.md`. Theorems 1 and 2 use one published theorem (Diekert–Elder, arXiv 1701.03297, Theorem 14.2: Boolean combinations of equations and rational constraints over a finitely generated virtually free group are decidable). Theorems 3 and 4 use only the DPRM theorem.

## Why this matters outside logic

In a group of nilpotency class two the commutator [x, y] depends only on the images of x and y in G/Z(G), and it is an alternating bilinear form there. So "find elements with prescribed commutators" is the same as "find lattice vectors with prescribed symplectic products". In the Heisenberg group this means finding plane lattice vectors with prescribed pairwise signed areas. The results below show that this geometric problem changes nature exactly between symplectic rank 2 and symplectic rank 4. In rank 2 it is decidable, because the configuration space is controlled by the virtually free group SL_2(ℤ). In rank 4 one fixed list of prescribed products already encodes every Diophantine equation.

## Definitions

A *commutator-value system* (CV-system) over G is a finite set of equations [U, V] = c, where each U, V is an unknown or a constant of G, and c is a constant. CV(G) is the problem of deciding whether a given CV-system has a solution. h(·) is the Hirsch length (torsion-free rank).

## Main results

**Theorem 1 (determinant systems in the plane).** It is decidable whether vectors u_1, …, u_m ∈ ℤ² exist satisfying a given finite set of conditions of three kinds: det(u_i, u_j) = c_ij for any pairs, det(u_i, g) = c with g ∈ ℤ² fixed, and congruences u_i ≡ r_i (mod M). The pairs can form an arbitrary graph, not only a bipartite one.

**Theorem 2 (rank two is decidable).** Let G be a finitely generated group of class ≤ 2 with h(G/Z(G)) ≤ 2. Then CV(G) is decidable. This holds with any torsion. Examples are H_3(ℤ), the groups ⟨a, b | [a, b] = z^d central⟩, H_3(ℤ) × A for A finitely generated abelian, and finite extensions of these by central torsion.

**Theorem 3 (rank four is universal).** Let G be a finitely generated group of class 2 with γ_2(G) infinite cyclic and h(G/Z(G)) ≥ 4. Then there is one fixed CV-system over G in which every right side is a fixed constant except two right sides w^{e} and w^{n} (w a fixed element of γ_2(G)), which is solvable iff n ∈ W_e. In particular CV(G) is undecidable, and for this one system "the solution set in n is finite / cofinite / decidable" is Σ⁰₂-, Σ⁰₃-, Σ⁰₃-complete in e.

**Corollary (Heisenberg groups).** For H_{2n+1}(ℤ), CV is decidable for n = 1 and fixed-system universal for every n ≥ 2. By contrast, H_3(ℤ) × H_3(ℤ) has decidable CV. Both groups have G/Z(G) ≅ ℤ⁴. They differ only in the target of the commutator form (ℤ² versus ℤ).

**Theorem 4 (the fragment is sharp; one commutator per equation is not an invariant).** In H_3(ℤ) there is one fixed system, universal in the sense of Theorem 3, in which every equation is either a commutator-value equation [U, V] = z^c or a commutator-free product equation P = Q·R^{±1}, where P is an unknown that is the left side of no other product equation. So every equation contains at most one commutator. CV-systems alone are decidable (Theorem 2). Product equations of this form alone are always solvable. Their union is universal. In matrix language, the product equations add linear relations between rows, and that is exactly the multi-term case of Theorem B of the rank-two package.

**Theorem 5 (free nilpotent class two).** For every r ≥ 2, CV(N_{r,2}) is decidable, where N_{r,2} is the free nilpotent group of class 2 and rank r. By contrast, finite systems of arbitrary equations are undecidable in every N_{r,2} (Duchin–Liang–Shapiro, arXiv 1401.2471, Theorem 4).

**Proposition 6 (rings).** For a ring O whose additive group is finitely generated, CV(H_3(O)) is computably equivalent to systems of determinant conditions det(u_i, u_j) = c_ij and det(u_i, g) = c with u_i ∈ O². The bipartite part of this problem is rank-two matrix completion over O, restricted to completions that factor through O². So the ring-dependence of the rank-two matrix threshold transfers verbatim to Heisenberg groups over rings.

## The phase diagram for prescribed commutators in class 2

| group | CV-systems | single equations | general systems |
|---|---|---|---|
| virtually abelian | decidable | decidable | decidable, semilinear answer sets |
| h(G/Z) = 2 (H_3 type) | **decidable (Thm 2)** | decidable (DLS) | universal, one fixed system |
| γ_2 ≅ ℤ, h(G/Z) ≥ 4 (H_5, …) | **universal, one fixed system (Thm 3)** | decidable (DLS) | universal |
| N_{r,2}, r ≥ 3 | **decidable (Thm 5)** | open in general (one variable decidable, Repin) | universal |
| Roman'kov's group (J. Group Theory 19 (2016)) | undecidable, already one equation [X_1, X_2] = g | undecidable | undecidable |

The controlling invariant is not the number of commutators per equation, and it is not the rank of γ_2. For cyclic γ_2 it is the symplectic rank of the commutator form: 2 is decidable and ≥ 4 is universal. This is the group form of "rank-two integer matrix completion is decidable, rank three is universal". The bipartite part of a rank-2n symplectic form is a rank-2n pairing, so the first universal case corresponds to matrix rank 3 ≤ 4.

## Corrects

- RankTwoIntegerMatrixCompletionIsDecidable, Corollary 3.2 (Heisenberg group, one commutator per equation decidable). The statement is true, but the proof there covers only bipartite systems without constants. Theorem 2 here covers arbitrary unknown graphs, constant arguments, torsion and the integral Heisenberg variants. It does **not** extend to general class-2 groups (Roman'kov 2016), nor to systems that also contain commutator-free equations (Theorem 4).
- CommutatorInterfaceForGroupEquations, Theorem 1.3. "Torsion is handled in the cited compiler" is replaced by an explicit reduction (see FixedSystemUniversalityInNilpotentGroups, Lemma 2.2: replace a by a^m, where m kills torsion). The audit of Theorem 1.2 found it correct: the coefficient-free left sides, the central right sides, the substitution y ↦ Jy and the index-set table all check out.

## Prior art and relation

| Prior result | Relation |
|---|---|
| Duchin–Liang–Shapiro, arXiv 1401.2471: single equations decidable in class 2 with rank-one commutator (Thm 3); systems undecidable in all N(p, q) (Thm 4, Prop 6) | Theorem 3: in H_5 single equations are decidable while one fixed CV-system is universal. Theorem 5: in N_{r,2} the CV-fragment is decidable, so DLS's undecidability needs equations with several commutators. |
| Levine, arXiv 2009.10651: single equations decidable in virtually class-2 groups with virtually cyclic commutator subgroup | consistent with the table (single-equation column) |
| Roman'kov, J. Group Theory 19 (2016), as quoted by Levine: a class-2 group with undecidable [X_1, X_2] = g | shows that Theorem 2 cannot be extended to class 2 without hypotheses on γ_2 |
| Durnev; Truss; Repin (as quoted by DLS) | free nilpotent systems and single equations; credited in the table |
| Diekert–Elder, arXiv 1701.03297, Thm 14.2 | the decision procedure behind Theorems 1, 2 |
| RankTwoIntegerMatrixCompletionIsDecidable (rank-2 method); FixedObjectUniversalityForDecisionProblems Thm 4.3 (rank-3 carriers) | Theorem 1 extends the first; Theorem 3 adapts the second to a non-unimodular symplectic form with values d_1, d_2 |

We found no earlier statement of Theorems 2–5.

## Open questions

1. CV(G) for class-2 G with γ_2 of rank ≥ 2 in general. Which property of the vector-valued form β separates N_{r,2} (decidable) from Roman'kov's group (undecidable)? A natural candidate is the maximal symplectic rank of a "cyclic block" {g : [g, G] ⊆ ℚw}. It is 2 in every N_{r,2} and 2n in H_{2n+1}.
2. CV(H_3(O_K)) for real and imaginary quadratic O_K. By Proposition 6 this is the same as the rank-two determinant problem over O_K.
3. Theorem 3 with torsion in γ_2. The decidable side (Theorem 2) allows torsion. On the universal side the torsion part of a commutator depends on residues of the solution, and we have not removed this obstruction.

## Credits

Duchin, Liang, Shapiro; Levine; Roman'kov; Repin; Truss; Durnev; Diekert, Elder; Lohrey, Sénizergues; Dahmani, Guirardel; DPRM (Davis, Putnam, Robinson, Matiyasevich).
