# Subgroup membership in SL₃(ℤ): equation universality cannot reach it, and the open core is the Zariski-dense subgroups

Status: informal, not independently audited. Theorem C and the reductions in Theorem B are proved in full in `Proof.md`. Theorem A and the case algorithms in Theorem B use published decidability results, listed with the source in which we read each statement.

## The classical problem and its status

**Membership problem in SL₃(ℤ).** Given matrices h₁, …, h_k, g ∈ SL₃(ℤ), decide whether g ∈ ⟨h₁, …, h_k⟩.

- It is open. Detinko–Flannery (arXiv 1805.05984, §6.2): "it is not known whether this problem is decidable in SL(3, ℤ)". Dong's survey (arXiv 2309.10943, §3.2) calls it "one of the most outstanding open problems in computational group theory". Submonoid membership, the identity problem and the group problem are also open in SL₃(ℤ).
- SL₂(ℤ) is decidable (it is virtually free). SL₄(ℤ) is undecidable, because it contains F₂ × F₂ (Mikhailova 1966; Dong's survey, Thm 3.9(i)).
- Ko–Niskanen–Potapov (arXiv 1706.04166, Thm 11 and Cor 12): SL₃(ℤ) contains no copy of {a,b}* × {a,b}*, and no injective morphism FG × FG → ℤ^{3×3} exists for a binary group alphabet. So the Mikhailova and Post-correspondence encodings are unavailable.
- Decidable subclasses: f.g. solvable-by-finite subgroups of GL(n, ℚ) (Kopytov 1968, as reported in Detinko–Flannery §5.1); the Heisenberg group H₃(ℤ), including submonoid membership (Colcombet–Ouaknine–Semukhin–Worrell; Dong's survey Thm 3.7) and rational subset membership (Bodart, arXiv 2401.15504, Thm 3.9); the special affine group SA(2, ℤ) = ℤ² ⋊ SL₂(ℤ) (Kapovich–Weidmann–Miasnikov 2005 and Delgado 2017; Dong's survey Thm 3.8(i)); finite-index subgroups of SL_n(ℤ), n ≥ 3 (Detinko–Flannery Cor 5.5).

## The fit tested

Our package FixedSystemsInArithmeticGroupsAndMinimality (Theorem 2) gives one fixed system of equations over SL₃(ℤ) whose solvability set, as two exponent parameters vary, is every c.e. set. Over SL₂(ℤ) every system is decidable. The proposal was that the fixed system might be traded for rational constraints and so give membership hardness, or that the Heisenberg/Borel cell might give membership hardness for a natural family of subgroups.

## Results

**Theorem A (the equation hardness sits where membership is decidable).** For n = 3 the fixed universal system forces every unknown, and every auxiliary unknown, into the unitriangular group U₃(ℤ) ≅ H₃(ℤ). In H₃(ℤ), systems of equations are universal, but every subgroup-membership, submonoid-membership and rational-subset-membership instance is decidable. More generally, membership is decidable for every finitely generated subgroup of SL₃(ℤ) that is contained in a virtually solvable subgroup. In particular this covers every subgroup of the Borel subgroup. So neither the fixed system nor the Heisenberg/Borel cell can yield membership hardness.

**Theorem B (stratification).** There is a procedure which, given finitely many h_i and g in SL₃(ℤ), with H = ⟨h_i⟩, either decides whether g ∈ H or halts with a certificate that H is Zariski-dense in SL₃. The cases are:
1. H virtually solvable: decided (Kopytov).
2. H not virtually solvable and reducible over ℚ: after an explicit change of coordinates, H lies in the stabiliser of a rational line. That stabiliser contains a copy of SA(2, ℤ) with index 2, so membership is decided by the SA(2, ℤ) algorithm and a finite-extension lemma.
3. H absolutely irreducible, not virtually solvable, preserving a nonzero symmetric bilinear form M: then M is rational and indefinite, H lies in the arithmetic Fuchsian group SO(M)(ℤ), and membership is decided by local extended residual finiteness (subgroup separability) of finitely generated Fuchsian groups.
4. Otherwise: H is Zariski-dense.

The case test uses only the virtual-solvability test and linear algebra over ℚ. No Zariski-closure algorithm is needed.

**Corollary B′.** Subgroup membership in SL₃(ℤ) is decidable if and only if it is decidable, uniformly, for finitely generated Zariski-dense subgroups. Finite-index subgroups are decidable. So the open core consists of the thin subgroups, the infinite-index Zariski-dense ones. Since arithmeticity testing is open, the uniformity question remains.

**Theorem C (centralisers).** If F ≤ SL₃(ℤ) is not virtually solvable, then every element of SL₃(ℤ) centralising F satisfies c² = I. Hence SL₃(ℤ) contains no subgroup F × B with F not virtually solvable and B infinite. In particular it contains neither F₂ × ℤ nor F₂ × F₂. This is a short algebraic-group proof of the group form of Ko–Niskanen–Potapov's Corollary 12.

**Remark D (distortion).** If the word length in H of elements of H is bounded by a computable function of the matrix norm, then membership in H is decidable, by enumerating words up to the bound. Consequently Mikhailova's subgroups of F₂ × F₂ have distortion with no computable bound, and any subgroup of SL₃(ℤ) with undecidable membership must be a thin subgroup whose distortion admits no computable bound.

## Results table

| Statement | Status |
|---|---|
| A. Fixed universal system for SL₃(ℤ) lives in U₃(ℤ) ≅ H₃(ℤ) | proved (rechecked from FixedSystemsInArithmeticGroupsAndMinimality, Thm 1, n = 3) |
| A. Subgroup, submonoid and rational-subset membership decidable in H₃(ℤ); subgroup membership decidable in every virtually solvable subgroup of SL₃(ℤ) | cited: Kopytov (via Detinko–Flannery §5.1), COSW (via Dong, Thm 3.7), Bodart Thm 3.9 |
| B. Case test (virtually solvable / reducible / form-preserving / Zariski-dense) | proved (Prop. 2.1, 2.2, 2.3) |
| B. Case 1 | proved modulo Kopytov (as reported by Detinko–Flannery) and the virtual-solvability test (Detinko–Flannery §4.3) |
| B. Case 2 | proved modulo membership in SA(2, ℤ) (Dong's survey Thm 3.8(i); Delgado 2017 via Carvalho–Delgado) |
| B. Case 3 | proved modulo Scott's theorem (f.g. Fuchsian groups are subgroup separable) and computability of a finite presentation of a f.g. Fuchsian group from matrix generators. Not reopened |
| B′. Reduction of the full problem to Zariski-dense subgroups | proved modulo the above |
| C. Centralisers of non-virtually-solvable subgroups have exponent ≤ 2; no F₂ × ℤ | proved |
| D. Computably undistorted subgroups have decidable membership | proved (immediate) |

## Verdict on the fit: fails, with an exact boundary

The equation hardness and the membership question live in disjoint strata of the subgroup lattice of SL₃(ℤ). Universality of equations is a property of the solvable stratum. Our definable sets lie in the Borel subgroup, and the unknowns lie in U₃(ℤ). Membership is decidable on the whole virtually solvable stratum, on the reducible stratum and on the form-preserving stratum. It is open only for thin Zariski-dense subgroups. Two independent reasons block the trade. First, rational constraints go the wrong way: membership is the special case "x = g, x ∈ H" of equations with rational constraints, so hardness of equations transfers to equations with constraints, not to membership. Second, inside H₃(ℤ) even rational-subset membership is decidable, so no constraint language that stays in the cell can carry the universality. A membership-hardness proof for SL₃(ℤ) must therefore be built in thin subgroups (Corollary B′), and by Theorem C it cannot use any direct product with a non-virtually-solvable factor.

## Prior art

The open status and all decidable classes are due to the authors cited above. Theorem C is elementary and probably known to specialists; we did not find it stated in this form. Ko–Niskanen–Potapov prove the semigroup statement {a,b}* × {a,b}* ↛ SL₃(ℤ) by a case analysis of Jordan forms. The stratification in Theorem B assembles known algorithms. Its content is the case analysis showing that every subgroup that is not Zariski-dense falls into a decided class, and that the case can be recognised by linear algebra.

## Open questions

1. Membership for thin subgroups of SL₃(ℤ), for instance the Zariski-dense surface subgroups of Long–Reid–Thistlethwaite, or free thin subgroups. Undistorted ones are decidable by Remark D. Is every finitely generated thin subgroup of SL₃(ℤ) computably undistorted, or is there a distorted one?
2. Submonoid membership in SA(2, ℤ). Dong leaves one case, (vi), open.
3. Can a Mikhailova-type fibre product be replaced, in SL₃(ℤ), by a thin subgroup whose membership encodes a word problem? Theorem C excludes every direct-product construction.

## Credits

Kopytov; Mikhailova; Ko, Niskanen, Potapov; Colcombet, Ouaknine, Semukhin, Worrell; Bodart; Kapovich, Weidmann, Miasnikov; Delgado; Carvalho; Dong; Detinko, Flannery; Scott; Long, Reid, Thistlethwaite. The fixed universal system is from the package FixedSystemsInArithmeticGroupsAndMinimality (which credits Myasnikov–Sohrabi and Garreta–Miasnikov–Ovchinnikov for undecidability of equations in SL₃(ℤ)).
