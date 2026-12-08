# The rank-two CM Katz-quadratic route, placed in a weak-BSD route inventory

**Status: written assessment, not independently audited.** Informal mathematics only. This is a classification note: it maps a recent, **unaudited** preprint on the quadratic term of the Katz measure and the `p`-adic BSD quotient for rank-two CM elliptic curves onto an existing inventory of routes toward the weak Birch–Swinnerton-Dyer conjecture, and determines whether the mechanism is new, prior-killed, or a known-open route. No new case of weak BSD is claimed. **Weak BSD remains open.**

## The input (CONDITIONAL, unaudited)

A recent preprint studies `E/Q` of rank two with complex multiplication, at a good split prime `p ≥ 5`. Its claims, as read from the abstract (proofs not audited):

- (I) it identifies the **quadratic term** of the central two-variable Katz measure (for maximal CM orders of class number one) with a **pencil of cyclotomic and anticyclotomic `p`-adic heights**; the weight-two reduced-theta correction changes the cyclotomic matrix by a rank-one term and cancels in the alternating entry;
- (II) an explicit isogeny formula transports the pencil and the normalized `p`-adic BSD quotient to the four non-maximal CM orders over `Q` of discriminants `−12, −16, −27, −28`;
- (III) **corollary**: from the ordinary CM main conjecture and control, *two independent rational points* together with a *nonzero cyclotomic quadratic coefficient* yield rank two and finite `p`-primary `Ш`.

## Verdict

The mechanism is **candidate 31** of the inventory (CM rank two via Rubin's two-variable main conjecture and nonvanishing of the `2×2` `p`-adic regulator). It is **neither new nor prior-killed**: it is the known-open CM route, here partially realized for a specific CM setting, conditional on the ordinary CM main conjecture. Its genuine contribution to the inventory is to **supply the "nonzero `2×2` `p`-adic regulator" ingredient** that candidate 31 asked for — obtained from the Katz-measure quadratic term rather than from `p`-adic transcendence. But (III) **imports** the two independent rational points as a hypothesis, so it does **not** advance the hard half `a ≤ r` of weak BSD, and it confirms the obstruction already recorded in the inventory.

## Mapping onto the inventory

| Inventory item | Content | Relation to the input |
|---|---|---|
| Candidate 31 | CM rank 2 via Rubin IMC + `p`-adic regulator; `ord L_p = 2 ⇔` `2×2` regulator `≠ 0`; `COMP_p` (`ord L_p = ord_{s=1} L`) remains | The input is an instance: (I) is the regulator identification; "nonzero cyclotomic quadratic coefficient" is `Reg_p ≠ 0` |
| Section 6, route 10 | `p`-adic transcendence for heights; holds for CM, "for rank two the regulator is quadratic in logarithms, beyond linear-forms methods"; "needs the points and `Ш`" | Confirmed: (III) needs the two points and gives finiteness of `Ш`, not the points |
| Theorem 3.6(b) | (non-CM) `ord_T f_E = ord_T L_p`, and `ord_T L_p = r ⇔ Ш[p^∞]` finite and `Reg_p ≠ 0` | The input is a **CM analogue** in rank two, with Rubin's main conjecture in place of Burungale–Castella–Skinner and the Katz quadratic term in place of the height regulator |
| Theorem 3.6 scope note | "The whole of [the non-CM `p`-adic BSD chain] assumes `E` non-CM" | The input fills the CM gap of 3.6, in rank two and conditionally |

## Results (assessment statements)

| # | Statement | Status |
|---|-----------|--------|
| A1 | The input's mechanism is candidate 31 (CM rank-2, two-variable main conjecture), not a distinct route. | ASSESSED |
| A2 | It is not prior-killed: candidate 31 and Section-6 route 10 flag it as the known-open CM route, with the regulator-nonvanishing as the missing ingredient. | ASSESSED |
| A3 | (III) is the **algebraic** direction (points ⇒ exact rank and finite `Ш`); it does **not** supply the **analytic ⇒ algebraic** direction that `a ≤ r` needs, so it does not close weak BSD in rank two. | ASSESSED |
| A4 | Net contribution to the inventory: the Katz quadratic term furnishes the "nonzero `2×2` `p`-adic regulator" ingredient of candidate 31 for CM curves (conditionally), and extends it by isogeny to the four non-maximal orders `−12,−16,−27,−28`. `COMP_p` (comparison with the complex `L`) remains open. | ASSESSED |
| A5 | It realizes, conditionally and for CM, a rank-two analogue of Theorem 3.6(b): `ord L_p = 2` controlled by `Ш[p^∞]` finite and `Reg_p ≠ 0`, with the quadratic Katz coefficient playing the role of `Reg_p`. | ASSESSED |

## What remains open (unchanged by the input)

- The hard half `a ≤ r` for analytic rank `≥ 2` (the two points are an input, not a conclusion).
- `COMP_p`: equality `ord_T L_p = ord_{s=1} L` for the complex `L`-function — in rank two this is the comparison the inventory isolates as the real obstruction.
- Anything beyond CM, beyond class number one maximal orders and the four listed non-maximal orders, and anything unconditional on the CM main conjecture.

## Known versus new

- KNOWN (inventory): candidate 31, Section 6 routes 2 and 10, Theorem 3.6; Rubin's CM main conjecture; the Katz two-variable `p`-adic `L`-function.
- NEW here: only the placement — the identification of the input's mechanism with candidate 31, the determination "not new, not killed, known-open CM route", and the precise statement of what it contributes (the CM regulator-nonvanishing ingredient) and what it leaves open (`a ≤ r`, `COMP_p`).

## Credits

W. Zhang; T. and V. Dokchitser; A. Burungale, F. Castella, C. Skinner; K. Rubin; N. Katz; B. Gross, D. Zagier, V. Kolyvagin; the weak-BSD route inventory this note classifies against. The rank-two CM Katz-quadratic preprint is a recent unaudited work and is credited there.

See [Proof.md](Proof.md) for the detailed mapping argument.
