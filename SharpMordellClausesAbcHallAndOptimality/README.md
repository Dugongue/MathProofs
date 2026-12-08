# Sharp Mordell: what the announced statement says, and what each part reduces to

**Status: written proof, not independently audited.** Results labelled PROVED (announced) use theorems announced by L. Alpöge and collaborator in December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public). Each such result names the exact statement it uses.

## The input

The announced statement SharpMordellConjecture.lean (`Statement`, a conjunction of eight parts) bounds the height of a **pointed curve with a divisor**. Such a pointed curve is a triple (C, x, Δ): a smooth proper geometrically integral curve C of genus γ over a number field F, an F-point x, and a reduced divisor Δ of degree n − 1 that avoids x. The bound reads

  height(C, x, Δ) ≤ (1 + ε) · conductor + constant,

where conductor = (Σ_{l bad} log N l + log |d_F|) / [F : Q]. A prime is bad when C ∪ (x + Δ) has no smooth model with étale boundary there. The bound applies whenever 2γ + n > 3. The explicit forms fix ε = 1/(s + 1) and the constant ack(19, s + 5) or nestedBound 24 s, where s ≥ max([F:Q], γ + n − 1). The `Rings` part (MilnorWood.PointHeightDiagonal, PairHeightDiagonal) states the same bound in terms of Laurent expansions at x, with x alone (γ ≥ 1) or with marked integral points.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Dictionary. For γ = 0 and Δ = {0, 1, λ} (x = ∞), discHeight = h(1 : λ : λ − 1), and the bad primes are exactly those where λ ≡ 0, 1 or ∞. So `DiscMordell (ack 19 (s+5))` at γ = 0, n = 4 says: h(1:λ:λ−1) ≤ (1 + 1/(s+1)) (rad_F(λ) + log|d_F|/[F:Q]) + ack(19, s+5). This is the uniform abc inequality over number fields with the discriminant term. | PROVED (reading of the Lean definitions) |
| 2 | Redundancy. Clause 1 follows from the separately announced AbcInequalityFields.lean (`SharpInequalityAllDegrees`), whose constant (a triple exponential) is far smaller than ack(19, ·). The genus-0, four-point part of Sharp Mordell adds nothing to the announced abc. | PROVED (comparison of two announced statements) |
| 3 | For a fixed curve, the higher-genus clauses give Vojta's height inequality h_K(x) ≤ (1 + ε) d(x) + O_C(1) for algebraic points of bounded degree. Up to constants that depend on C, this already follows from uniform abc (van Frankenhuijsen 2002; radicalised form 2007). What Sharp Mordell adds beyond abc is **uniformity in moduli**: one constant for all curves of given (γ, n). | KNOWN-IMPLICATION for fixed C; uniform version PROVED (announced: SharpMordellConjecture) |
| 4 | Genus 1 with one marked integral point (`MarkedHeightAt 1 1`, moduli invariance). For k ∈ O_F and an integral point (x, y) on y² = x³ + k: h(x³/k) ≤ 6(1+ε)(rad_F(6k) + log|d_F|/[F:Q]) + C(s). Over Q with gcd(x, k) = 1 and k sixth-power-free: \|x\| ≪ rad(6k)^{2+ε'}. This is Hall's conjecture with the **radical** of k in place of k. | PROVED (announced: SharpMordellConjecture, `Rings`); the same consequence of abc is KNOWN-IMPLICATION |
| 5 | Genus 1 with no marked point (`PointHeightAt 1`). For a Weierstrass model y² = x³ + ax + b: (1/12) h(a³ : b²) ≤ (1+ε)(rad of bad primes + disc term) + C. This is the modified Szpiro inequality with exponent 12 in place of 6. It is weaker than abc by a factor of 2, and the function-field truth has coefficient 1/2. | PROVED (announced); consistent, not sharp |
| 6 | Optimality of the leading coefficient. (a) The coefficient 1 on the conductor cannot be lowered (the triples 1 + (3^{2^k} − 1) = 3^{2^k}). (b) The additive constant must grow at least like c/(ε log(1/ε)) as ε → 0 (Stewart–Tijdeman). ack(19, s + 5) at ε = 1/(s+1) satisfies this. (c) In the function-field analogue (Riemann–Hurwitz, Mason–Stothers), coefficient 1 on both conductor and 2q − 2 is attained, by λ = t^m. | PROVED (consistency checks) |

No inconsistency was found between Sharp Mordell, the announced abc, Plane (EffectiveMordell.lean), and the classical lower bounds.

## Known versus new

Items 1–2, 5 and 6 are readings and comparisons of the announced Lean statements; no claim of new mathematics. The implications in 3 and 4 (abc ⇒ Vojta for curves, abc ⇒ Hall) are classical. The new observations are these: the genus-0 clause of Sharp Mordell is strictly implied by the announced abc; the uniform-in-moduli bound is the only part not reducible to abc by known arguments; and the genus-1 clauses are weaker than abc by an explicit factor 2.

## Weakest step

Item 4 converts the Laurent-expansion height (`MarkedHeightLe`) into the weighted height max(h(k)/6, h(x)/2). The lower bound uses the product formula on the order-(−2) monic element at each place (Proof.md §4). Archimedean constants from the growth of formal-group coefficients are absorbed into O(1) and not made explicit.

## Open questions

1. Is the genus-0 clause with n − 1 ≥ 4 points (whole-configuration height with coefficient 1 + ε) implied by abc? Applying abc to each cross-ratio gives only coefficient (n − 4)(1 + ε).
2. Is the uniform-in-moduli bound (Item 3) implied by uniform abc through a Kodaira–Parshin construction with controlled conductor?

## Credits

L. Alpöge and collaborator, announced statements, December 2026, alpo.ge/statements_only.tar.gz (SharpMordellConjecture.lean, AbcInequalityFields.lean, EffectiveMordell.lean). Masser and Oesterlé (abc); Elkies (abc ⇒ Mordell); P. Vojta (height inequality for algebraic points, "A more general abc conjecture", 1998); M. van Frankenhuijsen ("The ABC conjecture implies Vojta's height inequality for curves", J. Number Theory 95 (2002); radicalised version 2007); C. L. Stewart and R. Tijdeman (1986); M. Hall; L. Szpiro; Mason and Stothers.

Proofs: [Proof.md](Proof.md).
