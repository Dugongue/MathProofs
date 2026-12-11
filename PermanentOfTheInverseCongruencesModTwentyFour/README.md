# Congruences for the permanent of the inverse of a graph matrix (mod 3, 4, 8, 24)

MathOverflow 513259 (joro, 2026) conjectures two congruences for the adjacency matrix M of a simple graph with odd determinant: per(M⁻¹) ≡ 1 (mod 8), and 2·per(M) + per(M⁻¹) ≡ 3 (mod 24). The question has no MathOverflow answer. Left to Solve lists it as **open (accepted)**, with a sorry-free Lean proof of both statements merged in lefttosolve2/open-math-agents PR #16854.

We checked the Lean statement against the question: it is faithful. This package adds three things.

1. **Short human proofs of the mod-3 and mod-4 ingredients.**
   * Over 𝔽₃, per is invariant under inversion. This is classical; we give a moment proof.
   * New in this form: **per(B) ≡ 1 (mod 4) for every symmetric integer matrix B with even diagonal and odd determinant.** The off-diagonal entries are arbitrary, and the proof is a one-page Ryser argument.
2. **The reduction "Conjecture 2 ⇐ Conjecture 1 + mod 4 + mod 3",** and an example showing the factor 2 is needed: two triangles joined by a bridge have per = 5.
3. **A generalization of Conjecture 1** (Conjecture E): per(A⁻¹) ≡ 1 (mod 8) for every symmetric integer A with diagonal ≡ 0 (mod 4) and odd determinant. It is checked exhaustively at n = 4 over ℤ/8 (1 835 008 matrices) and for all graphs on ≤ 6 vertices, and it fails if the diagonal is merely even.

**Status: written proof, not independently audited.** Theorems 1 and 2 and Proposition 3 are proved in full in Proof.md. The mod-8 congruence (Conjecture 1) rests on the Lean certificate. We prove its face-expansion reduction (Lemma 5) by hand, but not the final mod-8 evaluation.

## Main statements

* **Theorem 1.** A ∈ GL_n(𝔽₃) ⇒ per(A⁻¹) = per(A).
* **Theorem 2.** B symmetric in M_n(ℤ), with B_ii even and det B odd ⇒ per(B) ≡ 1 (mod 4). Consequently, a graph with odd adjacency determinant has a number of cycle covers ≡ 1 (mod 4).
* **Proposition 3.** Conjecture 1 + Theorem 1 + Theorem 2 ⇒ Conjecture 2.
* **Theorem 4 (named input: Lean, PR #16854).** Conjecture 1: per(M⁻¹) ≡ 1 (mod 8) for graph matrices with odd determinant.
* **Lemma 5.** per(M⁻¹) mod 8 is a sum over the Boolean faces y ∈ {0,1}ⁿ with at most two zeros, with explicit summands.

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| mo-513259 Conjecture 1 | per(A⁻¹) = 1 in ℤ/8 for graph matrices A over ℤ/8 with unit det | faithful. "Invertible mod 8" is IsUnit det over ZMod 8, and the inverse is the ring inverse | reduction to faces (Lemma 5); generalization Conjecture E with evidence | PROVED (Lean, others); human proof partial |
| mo-513259 Conjecture 2 | 2per(A) + per(A⁻¹) − 3 = 0 in ℤ/24 | faithful (the factor 2 is in the question) | Proposition 3 reduces it to Conjecture 1, with full proofs of the other inputs | PROVED (Lean, others; reduction by hand) |
| optional "even diagonal" extension in the question | not formalized (the statement file says so) | n/a | **false as stated**: [[2,1],[1,2]] gives per(A⁻¹) ≡ 5 (mod 8). True form conjectured: diagonal ≡ 0 (mod 4) | counterexample + Conjecture E |
| novelty | open (accepted) | no MathOverflow answer; the mod-3 identity is classical; the mod-4 statement follows from MathOverflow 513095 | first proof of the mod-8 statement is the Lean one | new (Lean authors) |

## Open questions

1. A human proof of Conjecture 1, that is, of the face evaluation in Lemma 5.
2. Conjecture E: symmetric, diagonal ≡ 0 (mod 4), odd determinant ⇒ per(A⁻¹) ≡ 1 (mod 8).
3. For symmetric B with even diagonal and odd determinant, per(B) ∈ {1, 5} (mod 8) by Theorem 2. Which invariant of B decides the residue? Neither the Arf invariant of the induced quadratic form nor e₂ of the diagonal parities of B⁻¹ fits the data for n ≥ 4.
4. Is there a mod-16 statement for some subclass, for example per(A⁻¹) mod 16 for graphs?

## Credits

* Question: joro, MathOverflow 513259 (and the companion MathOverflow 513095).
* Left to Solve: `@cjchaffin` (Lean proof, PR #16854); statement by `@con123-gif`.
* Characteristic-3 identity: see arXiv 1710.01783. Ryser's formula: H. J. Ryser.
