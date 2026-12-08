# OperatorInstrumentsForEntireAndRationalFunctionFields

**Status:** partial / conditional / structural. No undecidability or decidability of the
two open problems is claimed to be *settled* here. Theorem 1 is a **conditional reduction**
(plus an exhaustion-of-alternatives argument) for `H10(O(C))` one variable. Theorem 2 is a
**structural exhaustion + operator reframing** for `H10(C(t))`, ending in a conjecture.
Informal, not independently audited. No Lean.

This package *uses* the instrument tier map (companion `InstrumentTierMapForHilbertTenth`)
to attack the two headline open problems both sitting on the map's `ACF₀`-blockaded row:
Hilbert's Tenth Problem over the entire functions of one complex variable, `O(C)`, and
over the rational function field `C(t)`.

**Theorem 1 (`O(C)`, conditional).** With the coordinate `z` and `e^{2πiz}` named,
`H10(O(C))` is `Σ¹₁`-hard — hence undecidable — *provided* there is a Zariski-dense entire
curve `γ : C → C²` realizing a nonlinear polynomial dynamical orbit with the
exponential integer-pin, i.e. a transcendence-degree-2, non-torus, non-hyperbolic entire
witness carrying the integer-per-factor + Diophantine-shift structure of 2612.00734. The
tier map shows this is the *unique surviving route*: every coordinate-local (Axis-A) pin is
blocked over `C`, and the two previously-tried witness families are excluded — torus
witnesses are non-rigid (trdeg ≤1, Noguchi/Skolem), hyperbolic witnesses force algebraic
degeneration — leaving exactly the nonlinear-dynamics operator. We identify the precise
analytic bridge (a Brody/Nevanlinna existence statement) and do **not** cross it.

**Theorem 2 (`C(t)`, structural).** For `C(t)` (constant field `C = C̄`, char 0): every
coordinate-local ignition is unavailable — Daans' hypothesis `[K̄:K]=∞` fails, Anscombe's
`t`-adic `Z`-largeness ignition is off, DPRM needs a finite constant field, and even the
full-theory CM and complex-absolute-value shortcuts are blocked (Scanlon; Fehm–Touchard).
By the tier map, `H10(C(t))` can leave the decidable tier only through an operator (Axis-B)
instrument, whose sole char-0 candidate is the derivation `∂ = d/dt` (constants `= C`,
definable). Conjecture: plain `H10(C(t))` is decidable (all ignitions off), while the
differential enrichment `H10((C(t),∂))` is the true locus of the open "middle" — exactly
the Witt dichotomy (constant inert, operator active) exported to `C(t)`.

See `Proof.md`.

## Credits / inputs (what this combines)
- Companion **`InstrumentTierMapForHilbertTenth`** (this round) — the two-axis map and the
  `ACF₀` blockade used throughout.
- **2612.00734** (this project) — `Σ¹₁`-completeness of `O(C²)` with coordinates and
  `e^{2πiz₁}, e^{2πiz₂}` named, and the integer-per-factor + shift + Kleene-tree mechanism
  that Theorem 1 transports to one variable.
- **8490f97** `OrbitIntersectionDiophantineSlices` — the nonlinear-orbit degree-growth
  `D^n` candidate for the second-variable shift.
- **cb4cae9** `GASVectorFieldTierPlacement` — the cubic-ODE realization giving entire
  (finite-order) flow witnesses.
- **6d6646a** `WittClassConstantCannotReplaceFrobenius` — the constant-inert / operator-
  active dichotomy that Theorem 2 exports to `(C(t),∂)`.
- **85a89b9** `DefinableStructuresInCtAndTheDecidabilityBoundary`, **3870c2f**
  `ExistentialValuationsAndFunctionFieldHilbertTenthTrichotomy`, **388eb52**
  `GlobalFunctionFieldDPRMAndBilinearFeasibility` — the blocked-shortcut and
  constant-field-lever facts for `C(t)`.
- Project `O(C)` loop (index deca3ea, items T02/T15/T21/T22, cac0b2f/c1cbea8) — the
  "needs trdeg ≥2 non-torus non-hyperbolic witness" obstruction and the non-rigidity of
  torus/exponential witnesses.
- Classical: Noguchi–Borel, big Picard, Brody, Nevanlinna second main theorem; Scanlon
  (2508.17485); Fehm–Touchard (2603.24720); Daans (2512.04896); Anscombe (2603.27612).

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
