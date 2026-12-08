# InstrumentTierMapForHilbertTenth

**Status:** synthesis / organizing framework. Every *individual* instrument placement
quoted here is a theorem of a cited source (refereed-track arXiv or a prior package of
this project) and is used as a black box. The **two-axis organizing principle** that
unifies them is a synthesis: it is verified on all known placements and is stated as a
structural conjecture where it reaches beyond them (the two headline open placements,
`O(C)` one variable and `C(t)`). Nothing here is independently audited. No Lean.

A single map for where Hilbert's Tenth Problem sits — decidable, `Σ⁰₁`-complete,
`Σ⁰₂`-complete, `Π⁰₁`, or `Σ¹₁`-complete — across five "instruments" this project built
or imported this week: the Witt+Frobenius operator, nonlinear orbit dynamics, the GAS
cubic-ODE, the algebraic-matroid line scheme, and the entire-function / sequence-ring
`Σ¹₁` results of our paper 2612.00734.

The map has **two independent axes**:

- **Axis A (arithmetic ignition → `Σ⁰₁`).** A setting ignites to `Σ⁰₁`-complete exactly
  when it existentially defines, using only *coordinate-local, finite-support* terms, a
  single listable copy of a base ring with its full multiplication. The five ignition
  mechanisms we collected are one phenomenon: von Staudt concurrence (matroid point-degree
  3), the exponential zero-set pin (`e^{2πiz}−1` vanishes exactly on `Z`), DPRM over a
  global function field with *finite* constant field, orbit degree-growth `D^n` of a
  nonlinear map, and a cubic polynomial flow.
- **Axis B (operator coupling → `Σ¹₁`).** On top of one such copy, an admissible
  **operator** that couples infinitely many copies/coordinates with a Diophantine shift,
  so that its iteration encodes an ill-founded recursive tree, lifts the problem to
  `Σ¹₁`-complete by Kleene's theorem. The three witnesses — Frobenius/Verschiebung on
  `W(Z)`, the second complex variable with named exponentials in `O(C²)`, and the shift on
  sequence rings — are the single mechanism named in 2612.00734 (integer-per-factor +
  Diophantine shift + Kleene tree).

**Consequence we care about.** Over an algebraically closed constant field of
characteristic 0 (`ACF₀`), Axis A is *blocked* — this is the common reason the
one-variable function rings `C(C,C)`, `C^∞`, `C^ω` are decidable, and the structural
reason the two famous open problems, `H10(O(C))` one variable and `H10(C(t))`, resist:
both lie in the `ACF₀`-blockaded zone, so each is precisely the question *"is there an
operator (Axis B) instrument?"* — the subject of the companion package
`OperatorInstrumentsForEntireAndRationalFunctionFields`.

See `Proof.md` for the full development, the lattice diagram, and the per-instrument
placement table.

## Credits / inputs (what this combines)
- **2612.00734** (this project, *Polynomial equations at the top of the analytical
  hierarchy: entire functions, Witt vectors and sequence rings*) — the `Σ¹₁`-complete
  placements of `O(C²)`+exp, `W(Z)`+Frobenius and sequence difference equations, the
  `Σ⁰₂`-completeness of growth-bounded entire rings, the `Π⁰₁` compact/`p`-adic branch,
  the ACF decidability of Ovchinnikov–Pogudin–Scanlon, and the named integer-per-factor +
  shift + Kleene-tree mechanism. Used as the backbone.
- **6d6646a** `WittClassConstantCannotReplaceFrobenius` — the constant-vs-operator
  dichotomy (naming a class keeps `W(Z)` coordinate-local/`Σ⁰₁`; only the Frobenius
  *operator* lifts to `Σ¹₁`). This is Axis A vs Axis B in one ring.
- **8490f97** `OrbitIntersectionDiophantineSlices` — nonlinear orbit degree-growth `D^n`
  as a `Σ⁰₁` ignition; linear dynamics Skolem–Mahler–Lech-tame (decidable).
- **cb4cae9** `GASVectorFieldTierPlacement` — the cubic-ODE instrument, `Σ⁰₁`-complete,
  placed strictly between the decidable function-field tier and the `Σ¹₁` tier.
- **63180ad** `AlgebraicMatroidLineSchemeBoundary` — point-degree-3 von Staudt
  coordinatization as the exact `Σ⁰₁` ignition floor; point-degree ≤2 decidable island.
- Placement inputs for the open zone: **85a89b9** `DefinableStructuresInCtAndThe
  DecidabilityBoundary`, **3870c2f** `ExistentialValuationsAndFunctionFieldHilbertTenth
  Trichotomy`, **388eb52** `GlobalFunctionFieldDPRMAndBilinearFeasibility`.
- Classical: MRDP/DPRM, Kleene's ill-founded-tree theorem, von Staudt's algebra of throws,
  Skolem–Mahler–Lech.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
