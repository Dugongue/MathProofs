# Bounded systems of equations in nilpotent groups

Status: written proof, not independently audited.

Feasible (box-bounded) versions of solvability of systems of equations in finitely generated nilpotent and virtually nilpotent groups, and in finite nilpotent groups. Details in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| A | For every infinite f.g. nilpotent group (more generally every polycyclic group with a surjection onto Z), bounded solvability of systems in a fixed Mal'cev box [−N, N], N ≥ 1, is NP-complete, already coefficient-free with right sides in a fixed 5-element set of powers of one element. | PROVED (elementary; for G = Z it is bounded integer programming) |
| B | Bounded dichotomy for f.g. nilpotent G with constants: P iff G is finite abelian; NP-complete otherwise. No threshold in class or Hirsch length beyond Hirsch length 0 versus ≥ 1. | PROVED; finite part KNOWN (Goldmann–Russell) |
| C | For every f.g. virtually nilpotent, not virtually abelian G: a polynomial-time family of coefficient-free systems with right sides in a fixed finite set of central elements of a finite-index subgroup on which solvable ⟺ solvable in a constant word ball ⟺ the input 3-CNF is satisfiable. Bounded coefficient-free solvability is NP-complete for every radius ≥ R_G. | PROVED, given the cited bilinear packages |
| D | For every finite nilpotent non-abelian group of class c: coefficient-free systems with right sides in a fixed finite subset of γ_c(G) are NP-complete, already for two-commutator equations. | PROVED, given the finite bilinear trichotomy; not found in the literature |

## Known versus new

- Known: NP-completeness of bounded integer linear feasibility (Karp); systems over finite groups with constants (Goldmann–Russell 2002); single subset-sum equations are polynomial in virtually nilpotent groups (Myasnikov–Nikolaev–Ushakov; König–Lohrey–Zetzsche); the unbounded virtually-abelian / not dichotomy (Garreta–Miasnikov–Ovchinnikov with Koymans–Pagano).
- Not found in the literature: Theorems C and D as stated (coefficient-free, central right sides). Theorem A is presumably folklore.

## Weakest steps

- Theorem C inherits the exact-value-lattice words of ManinThresholdCompanions/GroupEquations and the frame lemma of FeasibleManinBilinearSystems; the new step is that satisfying solutions use a fixed finite set of classes.
- Theorem D inherits the finite branch of Top10CrossoverProofs/BilinearComplexityTrichotomy.
- Theorem A uses the Mal'cev box. For word balls the argument does not transfer verbatim.

## Open questions

- Word-ball version of Theorem A for non-cyclic infinite nilpotent groups (expected NP-complete).
- Coefficient-free with central right sides for finite non-nilpotent, non-abelian groups.
- Exact counting versions in groups: the inversion symmetry that blocks parsimony for bilinear systems on symmetric boxes is not a box symmetry in Mal'cev coordinates of a non-abelian group.

## Credits

M. Goldmann, A. Russell; A. Myasnikov, A. Nikolaev, A. Ushakov; D. König, M. Lohrey, G. Zetzsche; A. Garreta, A. Miasnikov, D. Ovchinnikov; P. Koymans, C. Pagano; R. J. Lipton, Y. Zalcstein; T. J. Schaefer; R. M. Karp; F. Manin (Conjecture 7.2).
