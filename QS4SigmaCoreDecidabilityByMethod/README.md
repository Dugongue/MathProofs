# QS4SigmaCoreDecidabilityByMethod

**Status: written proof, not independently audited.** Informal mathematics. No AI-produced
input relied on. Companion to `QS4SigmaCoreGenusCensus`; sharpens the (Σ) core of
`QuadraticSystemsInFourUnknownsThreeHardCores` (Dugongue/MathProofs, commit `3fac23e`). No
priority claimed over the classical inputs.

## Question

Core **(Σ)** of QS(4) asks for an integer point on a geometrically irreducible affine curve
`C ⊂ A^4` of geometric genus `2 ≤ g ≤ 5` — effective Siegel in genus ≤ 5, classically open.
This package gives the **complete method-by-method map of decidable subfamilies**, with
every conditional hypothesis named, and isolates the single stratum that no classical
method reaches.

## Results

| Claim | Status |
|---|---|
| **Thm 1 (Runge).** If `C̄·H_∞` splits into ≥2 Galois orbits over Q (incl. ≥2 rational points at ∞), `C(Z)` is finite and effectively computable; Runge condition `#orbits > \|S\|=1` | PROVED, UNCONDITIONAL |
| **Thm 2 (Baker, hyperelliptic).** Every hyperelliptic (Σ)-curve — in particular **all** genus-2 strata `(6,2),(7,2),(8,2)` — is decided: Z-integrality in `A^4` pulls back to `S`-integrality on `y²=f(x)`, effective by Baker (linear forms in logs) | PROVED, UNCONDITIONAL |
| **Thm 3–4 (Baker, Thue / S-unit shapes).** Instances whose elimination yields a Thue form `F(s,t)=c` (≥3 distinct roots) or an `S`-unit equation are decided | PROVED, UNCONDITIONAL on those subfamilies |
| **Thm 5 (Chabauty–Coleman).** `r = rank J(Q) < g` ⟹ `C(Z) ⊆ C(Q)` effectively bounded (`#X(Q) ≤ #X(F_p)+2g−2`) | PROVED conditional on `r<g` and provable rank comp. (Sha-type) |
| **Thm 6 (quadratic Chabauty).** `r=g` with `ρ(J)≥2` and Selmer inequality `dim Sel₂ < g+ρ−1` ⟹ decided | PROVED conditional (hypotheses named) |
| **Thm 7 (elliptic Chabauty, Bruin).** Map `φ:X→E/k` with `rank E(k) < [k:Q]` ⟹ decided; typical for trigonal/bielliptic strata | PROVED conditional (hypotheses named) |
| **Rank profiles.** QS(4) origin imposes NO constraint on `r`; all ranks occur; CC fires on `{r<g}`, qCC on `{r=g,ρ≥2}` | PROVED |
| **Hard kernel.** The smooth canonical `(8,5,γ=4)` stratum with `r≥5` escapes Runge, Baker, CC, qCC, elliptic Chabauty | PROVED (needs abc companion) |

## Method

Each classical effective tool is matched to the census strata of `QS4SigmaCoreGenusCensus`.
Runge uses the Galois splitting of the boundary divisor (`|S|=1` ⟹ ≥2 orbits suffice,
Bombieri's form). Baker handles hyperelliptic/superelliptic models after transferring
integrality to `S`-integrality via an effective denominator bound. Chabauty–Coleman,
quadratic Chabauty and elliptic (covering) Chabauty handle the rank-restricted subfamilies,
with the Mordell–Weil rank computation conditioned on Sha-finiteness exactly as the (Γ) core
of [3C].

## The map (summary)

- **Unconditional:** Runge (reducible boundary) ∪ all hyperelliptic strata (⊇ every
  genus-2 (Σ)-curve) ∪ Thue/`S`-unit-reducible trigonal instances.
- **Conditional on a provable rank computation (⇐ Sha-finiteness):** CC `{r<g}`,
  qCC `{r=g,ρ≥2}`, elliptic Chabauty `{elliptic quotient, rank < [k:Q]}`.
- **Residual hard kernel:** smooth canonical `(8,5)`, gonality 4, rank ≥ 5 — handed to the
  abc / effective-Mordell companion.

## Open questions

1. Unconditional decision of the high-rank canonical `(8,5)` stratum (needs effective
   Mordell).
2. Removing the Sha-type hypothesis from the Chabauty rank computations on the genus
   `3,4,5` strata.
3. Pushing qCC to genus 4–5 as a routine decision procedure.

## Credits

- Runge (1887), Bombieri, Bombieri–Gubler (*Heights in Diophantine Geometry*); Baker (1969),
  Sprindžuk, Brindza, Bilu, Bugeaud, Győry, Evertse (effective integral/`S`-unit and
  hyperelliptic/superelliptic theory); Chabauty, Coleman; Balakrishnan–Dogra,
  Balakrishnan–Dogra–Müller–Tuitman–Vonk (quadratic Chabauty); N. Bruin (elliptic Chabauty).
- `QuadraticSystemsInFourUnknownsThreeHardCores` (`3fac23e`); companion
  `QS4SigmaCoreGenusCensus`.

See [Proof.md](Proof.md). Companion: `QS4SigmaCoreAbcEffectiveMordellSiegel`.
