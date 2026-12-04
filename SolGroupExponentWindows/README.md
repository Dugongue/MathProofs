# Exponent windows for equations in the Sol lattice

**Status: informal written proofs, for review. Not independently audited, not formalised.**

Setting: G = Z[φ] ⋊ ⟨t⟩, where t acts by multiplication by u = φ². Gray and Levine
([arXiv 2512.07690](https://arxiv.org/abs/2512.07690), §6.1) ask about solvability of equations in
Sol-manifold groups. **This folder does not settle that question.**

It builds on [Lucas-modular arithmetic and equations in Sol lattices](../Top100InformalProofs/82/sol-logic.md),
which shows how to multiply "virtual integers" modulo Lucas numbers and reduces multiplication on
exponents to one divisibility relation.

## Results

| Item | Statement | Status |
|---|---|---|
| Lemma ER | Lucas and Fibonacci residues b/a ≡ L_n, F_n (mod L_a), with the parity of n fixed, are definable by systems over G | written proof |
| Corollary L′ | Congruences P(q, F_n, L_n) ≡ 0 (mod L_a) reduce to equations over G | written proof, from Lemma ER and earlier results |
| Proposition C′ | A definable "exponential window" makes equations over G undecidable | written proof |
| Theorem W | Multiplication on exponents is definable ⇔ an exponential window exists (⇔ the divisibility relation of the earlier note is definable) | written proof |
| Norm bound | One divisibility atom bounds the norm of the divisor by that of the dividend | elementary |
| Conjecture LB | Every definable relation on exponent pairs that is bounded in each fibre is linearly bounded | **open** |

## Open questions

1. Prove Conjecture LB, or construct an exponential window. LB would rule out definable
   multiplication on exponents. No converse is claimed.
2. Even with LB, undecidability of equations over G could come from the module sort by a different
   method. LB alone does not give decidability.
3. A decision procedure for G must decide, for a polynomial P and a Presburger set C of odd numbers,
   whether some a ∈ C has a root of P modulo L_a (Corollary L of the earlier note).

See [Proof.md](Proof.md).
