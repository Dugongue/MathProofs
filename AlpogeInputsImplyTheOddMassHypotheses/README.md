# Alpöge's inputs imply the odd-mass hypotheses (WM, OM, SD) and LT6

**Summary.** The conditional "ℤ is Diophantine in ℚ" records of the ℤℚ Diophantine Project use several auxiliary hypotheses: weighted odd mass (WM), bounded odd mass (OM), simple-denominator mass (SD), the fixed-polynomial squarefree height bound LT6, fixed-curve effective-Mordell bounds, and weak abc. We arrange them by implication. Abc over ℚ(√2) gives SD, SD gives OM, and OM gives WM. Ordinary rational abc gives LT6. Effective Mordell gives LT6 and the genus-seven twist bound. So Alpöge et al.'s announced theorems (named inputs) imply all of them, and every row that uses them becomes a valid result in the Alpöge regime, dominated there by the 11/43/33 rows. **No variable count, degree or coefficient record moves.** This is a negative/organizing result, reported as such.

## Main theorems

- **Theorem 1.** abc over K = ℚ(√2) ⇒ weak abc over K (any κ > 1) ⇒ (SD) for κ < 3/2 ⇒ (OM₁) ⇒ (WM) with s = 5. Hence Alpöge's ⇒ WM, OM, SD.
- **Theorem 2.** Ordinary rational abc ⇒ LT6, with any A > 1/2. Effective Mordell (superelliptic, with discriminant dependence) ⇒ LT6.
- **Theorem 3.** Under Alpöge's, the WM 16, OM 20/18, SD/weak-abc-over-K 19–23, LT6 14, genus-seven 95 and weak-abc 11 rows all hold, and each is dominated by the Alpöge 11 (unrestricted), 43 (quartic) or 33 (sextic). Under ordinary abc alone, LT6 14 and the weak-abc rows are dominated by the ordinary-abc 11.

Theorems 1 and 2 assemble steps already proved in the project's packages (the duplication-mass theorem, the OM ⇒ WM valuation argument, the abc ⇒ LT6 sketch). We re-checked every step and wrote the LT6 denominator bookkeeping in full. Composing the chain with the field-abc statement of Alpöge's bundle is the only new step, and it is a short one.

## Comparison with the records

| Regime | Their best | Ours | Status |
|:--|--:|--:|:--|
| Alpöge's, unrestricted | 11 | 11 (WM 16, OM 20, LT6 14 now also valid here) | no change |
| Alpöge's, quartic / sextic | 43 / 33 | 43 / 33 (genus-seven 95 also valid here) | no change |
| Ordinary abc, unrestricted | 11 (deg ≤ 63,745) | 11; LT6 14 re-filed as dominated | no change |
| WM / OM / LT6 / weak abc, as stand-alone regimes | 16 / 20 / 14 / 11 | unchanged | no change |
| abc over K only, number fields, no rank premise | no row | finite, unevaluated (Bhargava–Burungale 2612.08971) | new regime, no count |
| Ordinary abc, eleven variables, degree | 63,745 | the denominator-prime discard does not transfer with the published estimates | method limit |

## Kills (checked before writing)

- "No cubic and no two-variable definition": already proved in the project's lower-bound paper (lower_bounds_20261109_v15). The proof uses Siegel's theorem and Kollár's Theorem 2 (arXiv math/0005146).
- Lowering 11 under abc or Alpöge's: the 10-variable route needs a rational realization theorem for one-parameter pole fibres, and none of the 41 statements supplies one. The project's finite-norm-menu obstruction shows that fixed conic menus fail.
- Coordinate lower bound 4 under Bombieri–Lang/Vojta: not reached. Genus-one and conic fibrations over the input line survive Vojta's inequality, because K + D is a multiple of a fibre.

## Status

Written proof, not independently audited. Theorem 1 inherits the exact form of the field-abc statement in the supplied bundle. If that statement is narrower than abc over ℚ(√2), replace "Alpöge's" by "abc over ℚ(√2)".

**Score: 2/10.** This re-files existing rows by implication. It is not a record.

## Open questions

1. Does ordinary rational abc imply (WM) or (OM) on the ℚ(√2) carrier?
2. Is there an explicit count for ℤ in an arbitrary number field K under abc over K alone, without a rank-stability premise?
3. Can any of the 41 statements supply a rational realization for a one-parameter pole fibre (the 10-variable route)?
4. Is there a coordinate lower bound of 4 under Bombieri–Lang?

## Credits

The ℤℚ Diophantine Project contributors (S. Baranczuk, J. Brox, G. Conant, S. Farhangi, J. Freitag, E. Glazer, J. Park, C. Terry), the improvements repository of J. Brox, and in particular its duplication-mass, odd-mass and statement-bundle audit notes, on which Theorems 1–2 rest. Z.-W. Sun and C. Li (Hexagon 2612.00115) for the carrier. Bhargava–Burungale (2611.16130, 2612.08971). Alpöge et al.'s announced theorems (named inputs). J. Kollár (unirationality of cubic hypersurfaces). The bbchallenge wiki for context.
