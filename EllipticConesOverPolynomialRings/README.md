# Elliptic cones over polynomial rings

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem over C[z] is decidable in generic fibre dimension ≤ 1 and undecidable in fibre dimension 11 (9 conditional on a preprint), via products of Pell tori in which each fibre dimension carries one free integer. Can the threshold be lowered, and can one at least show that the integer-counting method cannot be beaten? What happens with abelian-scheme factors?

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1.1 / Cor 1.2 | The weighted cone Y² = X³ + aXZ⁴ + bZ⁶ over an elliptic curve E/C(z) is a fibre-dimension-2 component whose polynomial points (Z ≠ 0, modulo scaling) are exactly E(K) ∖ {O}. With Shioda's curve y² = x³ + z³⁶⁰ + 1 this is a free group of rank 68 | proved |
| Consequence | "One fibre dimension carries one integer" holds for tori only; counting integers gives no lower bound for the undecidability threshold | KILLED (the heuristic) |
| Prop 2.1 | At each point of A¹ a cone point is seen through its Néron-model jets: one linear form (additive reduction), one monomial (multiplicative) or one point of a complex elliptic curve (good reduction), plus higher jets polynomial in linear forms | proved |
| Prop 2.2 | Cones with integrality conditions on reductions only are decidable (Presburger after Masser) | proved, generators assumed given |
| Threshold | No value below 9 obtained. The exact missing ingredient is identified (two cones with prescribable rational reductions at many additive places would encode quadratic systems over Z); within products of tori the method is limited to fixed-base exponential-polynomial equations in r unknowns | OPEN, reduction stated |
| Abelian factors | Non-isotrivial elliptic affine models: fibre dimension 1, decidable (known). E° × curve: decidable (degree principle, product classification). Abelian surface minus ample divisor: conditional on effective function-field Vojta | status table |

## Known vs new

Known: Lang–Néron, Shioda's rank-68 curve, Greenberg's functor, Masser's relations theorem, the repository's Pell-tori bounds. New here (not found in the literature, light search): the observation that a fibre-dimension-2 component of an H10 instance over C[z] carries the full Mordell–Weil group, the per-point visibility analysis, and the decidable reduction-only class.

## Open questions

1. Is H10 over C[z] restricted to elliptic cones (fibre dimension 2) decidable?
2. Can cones plus few Pell tori give undecidability in fibre dimension < 9?
3. Is there an undecidable fixed-base exponential-polynomial problem in at most 8 integer unknowns?

## Credits

S. Lang, A. Néron; T. Shioda; M. Greenberg; D. Masser; J. Denef; Z.-W. Sun (unknown counts over Z).

Proofs: [Proof.md](Proof.md).
