# QS4SigmaCoreAbcEffectiveMordellSiegel

**Status: written proof, not independently audited.** Informal mathematics. No AI-produced
input relied on. Completes the (Σ)-core analysis of
`QuadraticSystemsInFourUnknownsThreeHardCores` (Dugongue/MathProofs, commit `3fac23e`),
with `QS4SigmaCoreGenusCensus` and `QS4SigmaCoreDecidabilityByMethod`. No priority claimed
over Elkies, Belyi, or the abc conjecture.

## Question

The (Σ) core of QS(4) is effective Siegel in genus ≤ 5 — integer points on a geometrically
irreducible affine curve `C ⊂ A^4` of geometric genus `2 ≤ g ≤ 5`, classically open. [3C]
Corollary 2(b) asserts it "follows from effective Mordell, e.g. from explicit abc by
Elkies' argument." This package **writes that chain out in full**, names every hypothesis,
and determines exactly which link each genus `2…5` uses — then isolates the single stratum
where abc is unavoidable.

## Results

| Claim | Status |
|---|---|
| **Thm 1 (the chain).** Explicit/effective abc ⇒ (Σ) decidable for all `g ≥ 2`: algorithm outputs an effective box `max_i\|x_i\| ≤ B` containing `C(Z)` | PROVED conditional on (abc_eff) |
| **Chain links (L1–L4).** instance → smooth model `X/Q`, `g≥2` (L1); effective Mordell via Belyi+abc, Riemann–Hurwitz surplus `2g−2>0` the only genus input (L2, Elkies); height→`Z⁴` box (L3); enumerate+test (L4) | PROVED |
| **Remark 1.** Effective **Mordell** alone suffices (`C(Z) ⊆ C̄(Q)`); no separate effective Siegel input needed; "genus ≤5" is only the (Σ) range | PROVED |
| **Thm 2 (layered).** (Σ) is: unconditional on Runge + all hyperelliptic (⊇ genus 2) + Thue/S-unit strata; conditional on Sha-type rank finiteness on the Chabauty strata; conditional on abc otherwise — abc needed **only** on the high-rank canonical genus-5 stratum | PROVED (assembles companions) |
| **Cor 3.** Sharpened [3C] Cor 2: QS(4) decidable under (a) Sha[2^∞] finite (Γ), (b') explicit abc (⇒ effective Siegel genus ≤5), (c) (Δ) decidable; and (b') is replaceable off one stratum | PROVED |

## Method

Belyi's theorem (unconditional) gives a map `β: X → P¹` ramified only over `{0,1,∞}` of
effective degree/height; for `P ∈ X(Q)`, `β(P)` is an abc-triple and the Riemann–Hurwitz
ramification surplus `2g−2 > 0` (`∈{2,4,6,8}` for `g∈{2..5}`) makes the radical small, so
effective abc bounds the height — Elkies' "ABC implies Mordell". Height functoriality
through the computable normalisation `X → C̄ ⊂ P⁴` turns the bound into an explicit box in
`Z⁴`; enumerate and test.

## The isolated hard kernel

Cross-referencing the census and method map, the **only** stratum requiring a conjecture as
strong as abc is the smooth **canonical genus-5 complete intersection of three quadrics**
(`d=8, g=5, gonality 4`) of Mordell–Weil **rank ≥ 5** (Chabauty–Coleman fails), with no
elliptic quotient, qCC out of present reach, and irreducible boundary divisor (Runge fails).
All other (Σ)-curves are decided unconditionally (Runge/Baker) or under Sha-type rank
finiteness (Chabauty family).

## Open questions

1. An unconditional effective height bound on the high-rank canonical genus-5 stratum
   (would remove abc from (Σ) entirely).
2. Tabulated effective constants `B_X` for `g = 2,3,4,5` from an explicit abc constant.
3. Whether the Sha-type hypotheses on the Chabauty strata can be discharged for the specific
   Jacobians arising from quadric complete intersections.

## Credits

- N. D. Elkies, *ABC implies Mordell* (IMRN 1991); G. Belyi (1979) and effective Belyi
  (Khadjavi); the abc conjecture (Masser–Oesterlé); Vojta's height inequality; Baker–Coates,
  Runge/Bombieri, Chabauty–Coleman and (quadratic/elliptic) Chabauty via the companions.
- Recent corroborating inputs: abc ⇒ `Z` Diophantine over number fields (arXiv `2611.16130`,
  `2611.17124`, `2611.24748`); repository package
  `RationalDistanceProblemsAndCuboidsModuloRanks` (same effective-Siegel engine).
- `QuadraticSystemsInFourUnknownsThreeHardCores` (`3fac23e`); companions
  `QS4SigmaCoreGenusCensus`, `QS4SigmaCoreDecidabilityByMethod`.

See [Proof.md](Proof.md).
