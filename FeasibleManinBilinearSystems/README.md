# Feasible Manin bilinear systems

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Manin's Conjecture 7.2 (proved in BilinearDiophantineUndecidability) says that for every fixed nonzero bilinear map B: Z^m × Z^n → Z^p, integer systems Σ a_ij B(u_i, v_j) = c_q are undecidable. This package gives the feasible and counting versions: what happens when witnesses are bounded, and how solution counts behave.

| # | Statement | Status |
|---|---|---|
| 2.1 | For every nonzero B there is a constant N_B such that "does the system have a solution with all coordinates in [−N_B, N_B]?" is NP-complete under deterministic polynomial-time (AC⁰) reductions; same with the bound N in unary or binary | PROVED |
| 2.1(a) | A polynomial-time map φ ↦ S_φ from 3-CNF to B-systems with: φ satisfiable ⟺ S_φ has an integer solution ⟺ S_φ has one in the constant box | PROVED |
| 3.1 | Box counts: #solutions of S_φ in [−N, N] = κ_{B,N}(n, k) · #SAT(φ), κ ≥ 1 computable in polynomial time; so box counting is #P-complete (one query, one division) | PROVED |
| 3.2 | Seed "counts are #P-complete under parsimonious reductions" is false for symmetric boxes unless NP ⊆ RP: the count of every system is ≡ [all right sides 0] mod 2 | KILLED (seed as stated); no-go PROVED |
| 3.3 | For B = d·uv: solutions in [0, 1] are exactly the satisfying assignments; all integer solutions number exactly 2·#SAT. Parsimonious #P-completeness holds for the one-sided box | PROVED |
| 3.4 | For every B the solutions of S_φ form exactly #SAT(φ) orbits of the isometry group Aut(β); for nondegenerate B with finite Aut(β) the total number of integer solutions is |Aut(β)|·#SAT(φ) | PROVED (the finite-group count with a homomorphism C → Z was KNOWN in this repository) |

## Idea

The source proof names fixed vectors with a frame of unknowns and compiles arithmetic of the centre C of the adjoint ring into bilinear rows. A primitive idempotent e of C makes the Boolean encoding rigid: X² = X and Xe = X force X ∈ {0, e}. With dual rails (every ring variable paired with its complement), the multiset of values carried by the unknowns is the same for every satisfying assignment, so the box count factors as (a number depending only on B, N and the formula size) × #SAT. The sign involution (u, v) ↦ (−u, −v) shows that a factor 2 can never be removed on a symmetric box.

## Known versus new

KNOWN: Manin's conjecture and the frame and centre compiler (BilinearDiophantineUndecidability, ManinBilinearManuscript); NP-completeness of the unbounded problem for finite value modules, by the same Boolean encoding (Top10CrossoverProofs/BilinearComplexityTrichotomy); the identity #solutions = |Aut(B)| × #ring solutions when Aut(B) is finite and C → Z exists (ManinThresholdCompanions/HomogeneousBilinear, Theorem 5(b)); Cook, Valiant, Valiant–Vazirani. Not found in the literature or in this repository: the constant-box NP-completeness over Z for every B, the counting identity with an explicit polynomial-time factor, the parity no-go, and exact parsimony for rank-one forms on the one-sided box. Each is short given the source compiler.

## Weakest step

The frame lemma and the centre compiler of the source proof, used verbatim. Within this package: the claim that the multiset of carried classes is independent of the assignment (Theorem 3.1), checked gate by gate in §4 of the proof.

## Open questions

1. For which B does some box (a product of intervals) give κ = 1, that is, an exactly parsimonious reduction? Degenerate B always carry radical-lift factors.
2. Counting all integer solutions when Aut(β) is infinite: is "number of Aut(β)-orbits of solutions" a #P-complete function on systems with finitely many orbits, i.e. can canonical orbit representatives be chosen in polynomial time?
3. With N in binary, is κ_{B,N} polynomial-time computable (a lattice-point count in an arithmetic group)?

## Credits

F. Manin (Conjecture 7.2); B. Koymans and C. Pagano (Hilbert's tenth problem over finitely generated rings, used by the source proof); S. A. Cook; L. G. Valiant; L. G. Valiant and V. V. Vazirani.
