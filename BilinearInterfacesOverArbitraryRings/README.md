# Bilinear interfaces over arbitrary rings

Status: informal, not independently audited. Theorem 1.1, Corollary 1.2 and Theorems 3.1, 3.2 are proved in full in `Proof.md` (3.1 and 3.2 use the standard theory of Mordell–Weil lattices of rational elliptic surfaces and the surjectivity of the K3 period map). The F_q(t) row of the table is not re-derived.

## Main results

**Theorem 1.1 (ring-independent core).** For every commutative ring R and r ≥ 1, the sets of right-side tuples for which a fixed system of linear equations in values of the standard pairing on R^r is solvable are exactly the Diophantine subsets of R^m. For r ≥ 3 this already holds for one-term systems (every equation prescribes a single pairing value). All ring constants appear only as right sides; the coefficient pattern is in {0, ±1}.

**Corollary 1.2.** Fixed-object universality through a unimodular R-pairing holds exactly when the Diophantine sets of R trace the universal relation on integer points; it holds for ℤ, ℚ (Bhargava–Burungale), every O_K (Koymans–Pagano), totally real fields, and fails for ℝ, ℂ, ℚ_p and every ring with decidable positive-existential theory. For ℂ(t) and O(ℂ) it is equivalent to the open Hilbert's tenth problems.

**Theorem 3.1 (one fixed elliptic curve over ℂ(t)).** For E : y² = x³ + t⁵ + 1 over ℂ(t), whose Mordell–Weil lattice is E_8, the existence of points P_i, Q_j with prescribed height pairings ⟨P_i, Q_j⟩ on a fixed pattern, two values e and n, is equivalent to n ∈ W_e; with all pairings prescribed it is decidable (rank ≤ 8). Through Shioda's height formula this is a statement about intersection numbers of sections (smooth rational curves) on one fixed rational elliptic surface.

**Theorem 3.2 (one fixed K3 surface).** On a K3 surface with Néron–Severi lattice U ⊕ E_8(−1)², partial intersection-number data of line bundles are universal for one fixed pattern; complete data are decidable.

## Why it matters

The undecidability of a problem on an object over a field can come from two different places: from the field (Hilbert's tenth problem over the field of definition) or from an integral discrete invariant of the object (heights, intersection numbers). Theorem 1.1 shows the first is exactly H10 of the ring; Theorem 3.1 shows the second can be universal on a single object over ℂ(t), although H10(ℂ(t)) is open. The two are independent.

## Corollary table

| Prior result | Relation |
|---|---|
| Universal Diophantine equation (Matiyasevich; Jones 1982) | R = ℤ in Corollary 1.2 |
| Shitov, arXiv 1611.01559, Thm 7 (rank-3 matrix completion over any commutative ring ≡ polynomial systems) | Theorem 1.1, one-term case, is the system form with all ring constants on the right; credit Shitov for the rank-3 phenomenon |
| Bhargava–Burungale arXiv 2611.16130; Koymans–Pagano arXiv 2412.01768; arXiv 2612.08971 | universal rows of the table |
| Tarski; Chevalley; Ax–Kochen, Ershov | decidable rows: integrality of the interface is necessary |
| Shioda's theory of Mordell–Weil lattices; Oguiso–Shioda | Theorem 3.1 input (the E_8 case is re-derived from irreducibility of fibres) |
| FixedObjectUniversalityForDecisionProblems (sha 4d86d3f) | Theorems 3.1 and 3.2 are instances of its Theorem 4.3 and §5.3 |

**New corollaries.** One fixed elliptic curve over ℂ(t) and one fixed rational elliptic surface with a universal height / intersection problem; one fixed K3 surface likewise; the equivalence "fixed-pattern universality over R ⇔ Diophantine sets of R trace the universal relation".

## Open questions

1. ℂ(t): does some Diophantine subset of ℂ(t)² trace the universal relation on (ℕ·1)²? (Equivalent to the fixed-pattern form of undecidability of H10(ℂ(t)).)
2. Characteristic p: the right coding of integer parameters for F_q(t) and the fixed-pattern form of Pheidas–Videla.
3. Which natural Z-valued invariants of a fixed variety over ℂ (Hodge classes, curve classes with effectivity constraints) keep universality when effectivity or irreducibility is imposed on the unknowns?

## Credits

Shitov; Shioda; Oguiso–Shioda; Matiyasevich; Jones; Bhargava–Burungale; Koymans–Pagano; Pheidas; Videla; Tarski; Chevalley; Ax–Kochen; Ershov; Rubel (problem on entire functions).
