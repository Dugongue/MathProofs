# Proofs

All statements are CONDITIONAL on the input bound **(UTB)**: for every prime power `q` and `g ≥ 1` there is `B = B(q,g)` with `#A(F_q(T))_tors ≤ B` for every `g`-dimensional abelian variety `A` over `F_q(T)` (characteristic-`p` primary part included).

Throughout, `A(F_q(T))` is a finitely generated abelian group (Mordell–Weil / Lang–Néron over the function field `F_q(T)`), so `A(F_q(T)) ≅ Z^{r} ⊕ T` with `T = A(F_q(T))_tors` finite.

---

## Proposition 1 (single torsion multiplier)

*Put `N₀ = N₀(q,g) = lcm(1, 2, …, B(q,g))`. For every `g`-dim `A/F_q(T)` and `P ∈ A(F_q(T))`:*

  `P ∈ T ⇔ [N₀]P = O`.

**Proof.** (⇐) If `[N₀]P = O` then `P` has finite order, so `P ∈ T`.

(⇒) If `P ∈ T`, its order `d` divides `#T ≤ B` (Lagrange), so `d ≤ B`, hence `d | lcm(1,…,B) = N₀`, giving `[N₀]P = O`. The same `N₀` serves every `g`-dim `A` because `B = B(q,g)` is uniform by (UTB). ∎

(The sharper `N₀ = B!` or `N₀ = exp(T)` also works, since `exp(T) | #T | B!`; we keep `lcm(1,…,B)` as the cleanest closed form.)

---

## Corollary 2 (uniform Diophantine torsion locus)

*Let `{A_s}_{s∈Σ}` be a family of `g`-dimensional abelian varieties over `F_q(T)` with a group law definable uniformly in `s` (e.g. a Weierstrass/abelian scheme over a base `Σ`). Then the ternary predicate `Tors(s, P) :≡ P ∈ (A_s)_tors` is defined by the single equation `[N₀]P = O_{A_s}`, with `N₀ = N₀(q,g)` independent of `s`.*

**Proof.** By Proposition 1 applied to each `A_s` (all `g`-dimensional, so the same `N₀`), `Tors(s,P) ⇔ [N₀]P = O`. Multiplication-by-`N₀` is given by the group-law morphism iterated a fixed `N₀` times, hence is a fixed Diophantine condition in `(s, P)`; no quantifier over the order is needed. ∎

---

## Theorem 3 (effective torsion/rank dichotomy)

*For a family as in Corollary 2 and each `s`:*

  `A_s(F_q(T))` is infinite  `⇔`  `∃ P ∈ A_s(F_q(T)) : [N₀]P ≠ O`  `⇔`  `rank A_s(F_q(T)) > 0`.

*Hence "infinitely many `F_q(T)`-points" is certified by a single produced point together with the single inequation `[N₀]P ≠ O`; relative to a point-search oracle the predicate is `Σ⁰₁` rather than the a-priori `Σ⁰₂` "for every bound there is a larger solution".*

**Proof.** `A_s(F_q(T)) ≅ Z^{r} ⊕ T` with `T` finite. It is infinite `⇔ r > 0`. If `r > 0`, any `P` of infinite order has `[N₀]P ≠ O` (Proposition 1), and such `P` exists. Conversely if `[N₀]P ≠ O` for some `P` then `P ∉ T` (Proposition 1), so `P` has infinite order and `r > 0`. The chain of equivalences follows.

For the complexity clause: the naive "infinite point set" reads "`∀M ∃ P : ht(P) > M`" (`Σ⁰₂` in a height search). The equivalence replaces it by "`∃ P : [N₀]P ≠ O`" — one existential point search followed by a *single* group-law computation and inequality test — which is `Σ⁰₁` relative to the ability to enumerate `F_q(T)`-points. The unbounded search over torsion orders is eliminated because `N₀` is fixed. ∎

---

## Corollary 4 (degenerate solutions in encodings)

*Suppose a Diophantine system `S` over `F_q(T)`, with parameter `s`, has solution set `Sol(S, s) = A_s(F_q(T))` for a `g`-dim family `{A_s}` (as arises in Mordell/Pell-type and three-product `H_n` encodings whose solutions are the rational points of an abelian variety). Then:*

- *the degenerate (torsion/periodic) solutions are exactly `{P : [N₀]P = O}`, a uniformly Diophantine finite set of size `≤ B`;*
- *`Sol(S, s)` is infinite iff it contains a point `P` with `[N₀]P ≠ O`, a single-inequation certificate.*

**Proof.** Immediate from Corollary 2 and Theorem 3: the torsion subgroup is the degenerate locus, cut out uniformly by `[N₀]P = O` and bounded by `B` via (UTB); infinitude is certified by one non-torsion point. ∎

---

## Remark (why characteristic-`p` inclusion matters)

In characteristic `p`, the `p`-primary part of `A(F_q(T))_tors` can be nonzero and is invisible to any multiplier prime to `p`. A torsion bound that *excluded* the `p`-part would force `N₀` to be the prime-to-`p` multiplier only, and `[N₀]P = O` would then fail to detect `p`-power torsion `P`, breaking Proposition 1. Because (UTB) bounds the **entire** torsion group including its `p`-primary part, `N₀ = lcm(1,…,B)` (which is divisible by the needed `p`-powers once `B ≥ p^k`) annihilates all of `T`. This is the single place where the positive-characteristic strength of the input is used.
