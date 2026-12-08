# Counting solutions of fixed-form bilinear systems over finite fields

Status: written proof, not independently audited.

This is the finite-field counterpart of the counting part of feasible Manin 7.2. Fix a nonzero bilinear map B over F_q and count solutions of B-systems, which are Manin's bilinear systems with shared unknowns.

| # | Statement | Status |
|---|---|---|
| 1.1a | Every B-system has #Sol ≡ [all right sides 0] (mod q − 1) | PROVED |
| 1.1b–d | Radicals force q^r \| #Sol. A prime-order symmetry g with zero (or, for order p, degenerate) fixed-space restriction forces a congruence mod its order. Iterable. | PROVED |
| 1.2 | A parsimonious reduction #SAT → #Sol(B-systems) is impossible unless NP ⊆ RP, whenever q ≥ 3, B is degenerate, or a descent as in 1.1 applies. In the order-p cases it is impossible outright for outputs with an unknown. | PROVED |
| 2.2 | #Sol(S_φ) = \|Aut(β)(F_q)\|·q^{(radical lifts)}·#SAT(φ) for every B and q. Parsimonious when the symmetry group G_B is trivial (the converse is open over F_2, row 4); triviality forces q = 2 and B nondegenerate (example: uv over F_2). | PROVED |
| 2.4 | Counting orbits of G_B ⋉ (radical translations) on solutions is in #P and #P-complete under parsimonious reductions, for every B and every q | PROVED |
| 4 | Over F_2: does G_B ≠ 1 always rule out parsimony? | OPEN |
| 4 | Is computing \|Aut(T)\| for 3-tensors over F_q in FP^{TI}? (Mathon analogue) | OPEN |

Known versus new. The free-action congruence is elementary. The orbit-parsimony theorem is the finite-field form of the orbit-count statement in the feasible Manin package. #P-completeness of counting zeros of polynomial systems over finite fields is classical (Ehrenfeucht–Karpinski). The fixed-form bilinear statements, the F_2 exception and the descent criterion were not found in the literature.

Weakest step. The transplant of the integer compiler (frame lemma, centre compiler, primitive idempotent) to F_q. The two lemmas it needs are re-proved for fields, but the adjoint and centre rows are taken from the source compiler without a line-by-line re-derivation.

Credits. Manin (bilinear systems, Conjecture 7.2 of arXiv:2007.10632). Valiant–Vazirani (isolation). Mathon (#GI ∈ FP^{GI}, for the open analogue). Ehrenfeucht–Karpinski.

[Proof](Proof.md)
