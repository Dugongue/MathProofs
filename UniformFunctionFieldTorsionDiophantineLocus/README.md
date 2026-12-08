# A uniform function-field torsion bound makes the torsion locus uniformly Diophantine

**Status: written proof, not independently audited.** Informal mathematics only; nothing here is formalised. The uniform torsion bound used as input is a recent, **unaudited** preprint result; every statement below is CONDITIONAL on it and is labelled accordingly.

## Input (CONDITIONAL, unaudited)

**(UTB)** For every prime power `q` and every integer `g ≥ 1` there is an integer `B = B(q, g)` such that for every `g`-dimensional abelian variety `A` over the global function field `F_q(T)`,

  `#A(F_q(T))_tors ≤ B(q, g)`,

including the characteristic-`p` primary part; the same holds uniformly over extensions of bounded degree. This is exactly the statement of the input preprint (uniform boundedness of rational torsion over `F_q(T)`).

## What it buys the decidability/Manin picture

A uniform bound turns torsion-detection — an *a priori unbounded* search "`∃ n : [n]P = O`" — into a **single fixed multiplier**, uniformly across an entire family of abelian varieties. This removes an unbounded quantifier from torsion predicates in function-field Manin / Mordell / Pell encodings, and supplies an effective cutoff separating the finitely many periodic (torsion) solutions from the infinite-order ones.

## Results (all CONDITIONAL on (UTB))

| # | Statement | Status |
|---|-----------|--------|
| Prop 1 | Let `N₀ = N₀(q,g) = lcm(1,…,B(q,g))`. For every `g`-dim `A/F_q(T)` and every `P ∈ A(F_q(T))`: `P` is torsion ⇔ `[N₀]P = O`. The single multiplier `N₀` works for all such `A` simultaneously. | PROVED from (UTB) |
| Cor 2 | In any family `{A_s}` of `g`-dim abelian varieties over `F_q(T)` with a definable group law and `s` ranging over a parameter space, the torsion predicate "`P ∈ (A_s)_tors`" is defined by the **single equation** `[N₀]P = O`. Torsion is uniformly Diophantine (quantifier-free in the multiplier). | PROVED from (UTB) |
| Thm 3 | For such a family, "`A_s(F_q(T))` is infinite" ⇔ "`∃ P ∈ A_s(F_q(T)) : [N₀]P ≠ O`" ⇔ "`rank A_s(F_q(T)) > 0`". The unbounded search over torsion orders is replaced by the fixed `N₀`; the `Σ⁰₂`-shaped "infinitely many solutions" condition drops to `Σ⁰₁` relative to a point-search / rank oracle. | PROVED from (UTB) |
| Cor 4 | In any Diophantine encoding over `F_q(T)` whose solution set is `A_s(F_q(T))` (e.g. Mordell/Pell-type and three-product `H_n` encodings built from abelian varieties), the finite set of degenerate (torsion) solutions is cut out uniformly by `[N₀]P = O`; a non-degenerate solution is certified by the single inequation `[N₀]P ≠ O`. | PROVED from (UTB) |
| — | What it does **not** give | — |

## What it does not give (honest limits)

- It does **not** make Hilbert's tenth problem over `F_q(T)` decidable: `H10(F_q(T))` is undecidable (Pheidas and successors), and (UTB) removes only the *torsion* quantifier, not the rank/infinite-order content.
- It does **not** compute ranks, and does not by itself decide "`A_s(F_q(T))` infinite" — that still needs a point search or a rank input; (UTB) only certifies infinitude from a single produced non-torsion point via one inequation.
- `N₀ = lcm(1,…,B)` is crude; the sharp exponent divides the torsion group order and is `≤ B`, so `[B!]P = O` already suffices. Any explicit exponent bound from the input preprint sharpens `N₀`.

## Reading

Finiteness of `A(F_q(T))_tors` for a *single* `A` is classical, and torsion is then already computable. The payoff of a **uniform** bound is uniformity *across a family*: one multiplier `N₀(q,g)` detects torsion on every `g`-dim abelian variety at once. In a Manin-style reduction where `A` varies with the Diophantine parameter, this is precisely what lets the torsion locus be written as one equation rather than an unbounded disjunction — the standard obstacle to making the torsion/rank dichotomy effective in encodings over `F_q(T)`. The characteristic-`p` primary part being included in (UTB) is what makes the single multiplier legitimate in positive characteristic, where `p`-power torsion would otherwise escape any `prime-to-p` multiplier.

## Known versus new

- KNOWN: finiteness and computability of `A(F_q(T))_tors` for fixed `A` (Lang–Néron, Mordell–Weil over function fields); undecidability of `H10(F_q(T))` (Pheidas et al.); the elementary fact that a group of order `≤ B` has exponent dividing `B!`.
- NEW (conditional): the packaging of (UTB) into a single uniform torsion multiplier `N₀(q,g)`, the uniform Diophantine definition of the torsion locus across a family, and the resulting effectivization of the torsion/rank dichotomy for function-field Manin/Mordell/Pell encodings (Cor 2, Thm 3, Cor 4).

## Open questions

1. The sharp uniform exponent (not just order) `e(q,g)` with `A(F_q(T))_tors` killed by `e(q,g)`; the input preprint may yield it directly.
2. Does (UTB) combine with a uniform *height* bound for generators to make "`rank > 0`" semi-decidable with an explicit search region, closing Thm 3 to an unconditional decision procedure for the infinitude predicate on a given family?
3. The isotrivial vs non-isotrivial split: for constant `A` the rational points are finite, so Thm 3 is vacuous there; delineate the families where the dichotomy is non-trivial.

## Credits

Pheidas (undecidability of `H10` over function fields); Lang, Néron, Mordell, Weil; the uniform torsion bound over `F_q(T)` is the recent unaudited preprint used as input and is credited there.

See [Proof.md](Proof.md).
