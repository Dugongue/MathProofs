# ℤ/ℚ flips index: how the pieces fit (consistency checks)

Status: informal, not independently audited. Full proofs are in the six indexed packages. This file records the cross-checks made when assembling the index, and the short arguments that connect them.

## 1. Bounded equations sit at the ends of the sandwich

PhaseDiagramOfSubringsOfQ, Theorem A: for every existential family that sees units, S ≤_m P(R_S) ≤_1 K_S.

- *Archimedean box.* It sees units: p ∈ S ⇔ p·x = 1 has a solution in R_S ∩ [−1, 1]. AdelicCompactnessLawForBoundedEquations (ACL) Theorem 2.5 gives Box_B(R_S) ≡_m H10(R_S) ≅ K_S (DiophantineSetsOverSubringsOfQ, Corollary 2) for S ≠ ∅. So it attains the top. At S = ∅ the box is finite, and this is the one point where the box lowers the degree.
- *Height box.* ACL Proposition 4.2 gives HBox(R_S) ≡_T S, the bottom.

The two boundedness notions thus realise both extremes of the sandwich. This is consistent with Theorem A and sharpens it for bounded problems.

## 2. Units: four statements that must agree

(a) RankTwoCompletionAndTheUnitsOfTheRing, Theorem 1: UGATE(R) ≤_m COMPL₂(R) for every commutative ring R. Theorem 2: COMPL₂ ≡ POLY over semilocal rings with residue fields ≥ 8.
(b) UnitDilationLaw, Corollary G: Aff, SL₂, GL₂ over ℤ_(p) are undecidable for p ≥ 5, because every element is a sum or difference of two units.
(c) ScaleSetsAndTheMasterFlipLaw (SSM), Theorem 2.2: UGATE(R_S) is Σ⁰₁-hard for cofinite S with all non-inverted primes ≥ 7. Every element is u − v, and a sum gadget with one auxiliary unit avoids at most six residues.
(d) SSM, Theorem 2.4: UGATE(ℤ[1/S]) is decidable for finite S, modulo the effective S-unit theorem.

Agreement. (c) together with (a) gives COMPL₂(ℤ_(7)) undecidable. This lies just outside the residue-field-≥-8 range of (a), Theorem 2, and is consistent with the PhaseDiagramOfSubringsOfQ D3 cell "COMPL₂ ≡ HTP for cofinite S ⊇ {2, 3, 5, 7}", which it extends to cofinite S ⊇ {2, 3, 5}. (b) uses the same "difference of two units" idea for groups. Groups have the full additive group available, so p ≥ 5 suffices there. UGATE has only partial addition, which costs the extra residues. (d) is consistent with UnitDilationLaw Proposition H, which reduces linear S-unit equations Σ cᵢxᵢ = c to DP(Aff(ℤ[1/S])) and is not known to be decidable. In UGATE every addition x + y = z has all three terms units, so each additive atom pins x/z to the finite solution set of a + b = 1, and multi-term sums cannot be formed. Aff carries the whole additive group and can form them. So "UGATE decidable" and "Aff open" are compatible. They also show that the unit-gate embedding alone cannot settle COMPL₂(ℤ[1/p]).

## 3. Boxes: two proofs of the ℚ case

ZVersusQFlipCatalogue Theorem A uses the surjection (A, B) ↦ A/(β²/2 − B²) onto ℚ. ACL uses fractions y/z with the nonzero gadget z t = g(w). Both rest on the same mechanism: an irrational real point approximated by rationals (M4). Over R_S the one-variable surjection would need 2 to be a square modulo every denominator, which fails modulo 3. The intersective polynomial g removes that obstruction. This is why the ACL version covers every subring ℤ[U⁻¹] with U ≠ ∅.

## 4. Heisenberg: neutral and flipping at once

UnitDilationLaw Corollary F records the full Diophantine problem of the Heisenberg group as flip-neutral: it is undecidable over both ℤ and ℚ through the commutator bilinear map. The catalogue row F2 records single-commutator systems as a flip. No contradiction arises. F2 is a one-term interface, the same shape as rank-2 completion, in which a single bilinear term per equation cannot be copied. SSM Theorem 3.1 (no forward flip for rings) does not apply, because neither structure is a ring finitely generated as an abelian group.

## 5. Corrections propagated

- DP(BS(1, k)) with constants is **open**. Kharlampovich–López–Myasnikov, arXiv 1903.10068 v3, proves only quadratic equations decidable; the general claim has a gap (abstract, and arXiv 2502.09442 §1). This was checked independently in three of the indexed packages.
- The outside example "(ℝ, +, <, ℚ) undecidable" is false (dense pairs).
- arXiv 2611.06562 concerns 2 × 2 mortality, not loop termination.
- The heuristic map 2y/(1 + y²) is two-to-one, and its image is {s : 1 − s² ∈ ℚ²}.
- The entry "ℤ[1/p], real quadratic O_K: predicted undecidable" in the rank-2 phase table of RankTwoCompletionAndTheUnitsOfTheRing is unsupported. The group analogues are open, and the unit-gate fragment over ℤ[1/S] is decidable (SSM Theorem 2.4).

## 6. The master law as a chain

For a forward flip in the classes covered:
1. ℚ-side. A scale set Σ(ℚ) (units ∪ {0}, or a box) rebuilds ℚ in one positive-existential step: Σ(ℚ) = ℚ, or quotients of boxed elements with the nonzero gadget. Two keys over Λ = ℚ follow (SSM Theorem 1.1), hence Σ⁰₁-hardness by Bhargava–Burungale.
2. ℤ-side. Σ(ℤ) = {0, ±1}. A finite scale set supplies only finitely many identities. In M2 everything interpreted is finite, so key 1 fails. In M1 the read-out is v = ±u, so key 2 fails. That this is forced for arithmetic groups is UnitDilationLaw Proposition D.
3. Intermediate rings. M2 switches on at the first inverted prime (ACL Theorem 2.1). M1 switches on when units generate additively in boundedly many steps (SSM Theorems 2.2, 2.4; UnitDilationLaw's unit-Waring rings). The S-unit theorem blocks it for finite S.
4. Limits. Rings f.g. as abelian groups never flip (SSM Theorem 3.1). Arbitrary uniform constructions can flip without keys (SSM Theorem 4.1), so the law needs a class restriction.
