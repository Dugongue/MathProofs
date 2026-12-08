# The mapping argument

This note classifies the input preprint's mechanism against a weak-BSD route inventory. We argue each assessment statement A1–A5. Nothing here proves a new case of weak BSD; the point is placement and honest accounting of what the input does and does not add. All references to the input are CONDITIONAL on it (unaudited).

Notation follows the inventory: `E/Q` of rank `r = rank E(Q)` and analytic rank `a = ord_{s=1} L(E,s)`; `Ш = Ш(E/Q)`; `L_p` the `p`-adic `L`-function; `Reg_p` the `p`-adic regulator; `COMP_p` the comparison `ord_T L_p = ord_{s=1} L`.

---

## A1 — the mechanism is candidate 31

Candidate 31 of the inventory reads: *"For CM `E` with rank 2 and `Ш[p^∞]` finite, Rubin's two-variable main conjecture gives `ord L_p = 2` iff the `2×2` `p`-adic regulator is nonzero. Can `p`-adic transcendence prove `Reg_p ≠ 0` for CM rank 2? Even then `COMP_p` remains."*

The input works with exactly this object: a **rank-two CM** elliptic curve, a **two-variable** (`cyclotomic × anticyclotomic`) `p`-adic measure (the Katz measure — the CM instance of the two-variable `p`-adic `L`-function appearing in Rubin's main conjecture), and the **quadratic term** of that measure. Claim (I) identifies this quadratic term with a pencil of `p`-adic heights — i.e. with the `2×2` `p`-adic regulator. The CM ordinary main conjecture it invokes is Rubin's. Hence the mechanism is candidate 31, not a distinct route. ∎(A1)

---

## A2 — it is not prior-killed

The inventory's "routes that do not work" (Section 6) kill, for rank `≥ 2`: Heegner-point corank-two converses (route 1), the Iwasawa chain *as a route to the complex `L`* absent `COMP_p` (route 2), base change / Artin formalism (route 6), density theorems (route 7), and several congruence routes (routes 9, 11, 14) — all because they either need the rank-`r` regulator (hence the points and `Ш`) or factor through `COMP_p`. Candidate 31 is **not** among the killed routes; it is listed as an open candidate, with the explicit question "can `p`-adic transcendence prove `Reg_p ≠ 0`?" and the explicit remaining obstruction `COMP_p`.

The input does not fall to any Section-6 kill: it is CM (so route 10's "holds for CM curves" applies, rather than the non-CM obstruction), and it does not attempt to produce the complex-`L` comparison. Therefore it is neither new nor killed: it is the known-open CM route of candidate 31. ∎(A2)

---

## A3 — (III) is the algebraic direction, so `a ≤ r` is untouched

Weak BSD is `r = a`, with halves (UP) `r ≤ a` and (LOW) `a ≤ r`. The inventory records that for `a ≥ 2` the half `a ≤ r` is the hard, open one: it requires producing `r` independent points (or equivalently a nonzero rank-`r` regulator) from analytic vanishing.

The input's corollary (III) assumes **two independent rational points** and a nonzero cyclotomic quadratic coefficient, and concludes **rank exactly two** and **finite `Ш[p^∞]`**. Schematically:

  `(two independent points) ∧ (Reg_p-type ≠ 0) ∧ (CM main conj.) ⟹ (r = 2) ∧ (Ш[p^∞] finite).`

This is the **algebraic/control** direction: from points (lower bound on rank) plus a nondegeneracy, one controls the Selmer/Iwasawa module to pin the rank at two and finiteness of `Ш`. It is the CM, rank-two analogue of the control arguments behind Theorem 3.6(a)'s chain `r ≤ s_p ≤ ord_T f_E ≤ ord_T L_p`. It does **not** run from an order-two vanishing of `L` to the existence of two independent points; that would be the corank-two converse, which Section 6 route 1 and candidate 1 record as the genuinely blocked step. Hence `a ≤ r` for rank two is untouched. ∎(A3)

---

## A4 — net contribution: the CM regulator-nonvanishing ingredient

Candidate 31 asked whether the `2×2` `p`-adic regulator can be shown nonzero for CM rank two, noting that `p`-adic transcendence (the `p`-adic analytic subgroup theorem) reaches logarithms but not heights, and that in rank two the regulator is quadratic in logarithms (Section 6 route 10). The input offers a different source for the same ingredient: it computes the **quadratic term of the Katz measure** and identifies it with the height pencil (claim I). A nonzero cyclotomic quadratic coefficient is then precisely `Reg_p ≠ 0` in the relevant direction. So the input supplies candidate 31's missing ingredient for CM curves — conditionally on the CM main conjecture and modulo auditing — and claim (II) extends it by an explicit isogeny formula to the four non-maximal orders of discriminants `−12, −16, −27, −28`.

What is **not** supplied is `COMP_p`: the identification of `ord_T L_p` with the order of the complex `L(E,s)` at `s = 1`. Candidate 31 flags `COMP_p` as remaining even after `Reg_p ≠ 0`; the input does not address it. So the contribution is exactly one of the two missing pieces of candidate 31 (the regulator), not the comparison. ∎(A4)

---

## A5 — a CM rank-two analogue of Theorem 3.6(b)

Theorem 3.6(b) of the inventory states, for non-CM `E` and suitable `p`:

  `ord_T f_E = ord_T L_p`,  and  `ord_T L_p = r ⇔ (Ш[p^∞]` finite and `Reg_p ≠ 0)`,

built on Burungale–Castella–Skinner (`char = (L_p)`) and Schneider–Perrin-Riou. The entire non-CM `p`-adic BSD chain of Theorem 3.6 assumes `E` non-CM (recorded explicitly in the inventory).

The input provides the CM counterpart in rank two: with Rubin's main conjecture in place of Burungale–Castella–Skinner, and the Katz quadratic term in place of the height regulator, it controls `ord L_p = 2` by finiteness of `Ш[p^∞]` and nonvanishing of the quadratic Katz coefficient (`= Reg_p ≠ 0`). This fills, conditionally and in rank two, the CM gap that Theorem 3.6 leaves. It does not upgrade to the complex `L` (that is `COMP_p`, open). ∎(A5)

---

## Summary table

| Ingredient of candidate 31 | Before the input | After the input (conditional) |
|---|---|---|
| `2×2` `p`-adic regulator `≠ 0` for CM rank 2 | open; `p`-adic transcendence reaches only logarithms | supplied by the Katz quadratic term (claims I–II), for class-number-one maximal orders and the four non-maximal orders `−12,−16,−27,−28` |
| rank `= 2` and `Ш[p^∞]` finite | needs the points | obtained from two given points + nonzero quadratic coefficient + CM main conjecture (claim III) |
| `COMP_p` (`ord L_p = ord_{s=1} L`) | open, the real rank-two obstruction | still open |
| hard half `a ≤ r` (points from analytic vanishing) | open | still open |

**Conclusion.** The input is candidate 31 realized partially for CM rank two, conditional on the ordinary CM main conjecture: a genuine contribution of the regulator-nonvanishing ingredient and an isogeny extension to four non-maximal orders, but not a new route, not a killed one, and not progress on the hard half `a ≤ r` or on `COMP_p`. Weak BSD remains open.
