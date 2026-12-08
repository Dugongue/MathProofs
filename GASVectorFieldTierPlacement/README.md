# GASVectorFieldTierPlacement

**Status:** written proof, not independently audited. One step (explicit limit-cycle witnesses)
is CONDITIONAL on an unaudited AI-produced preprint and is flagged in place.

Global asymptotic stability (GAS) of homogeneous polynomial vector fields is recursively
enumerable-complete (Shevchenko–Liu–Liu). We place this exactly in the arithmetical hierarchy
relative to this project's decidability tiers: GAS is `Σ⁰₁`-complete, hence many-one equivalent
to Hilbert's Tenth Problem over `ℤ`, strictly above the decidable one-variable function-field
tier and strictly below the `Σ¹₁`-complete infinite-object-ring tier. We also record that
certified-limit-cycle lower bounds for Smale's 13th problem are `Σ⁰₁`-witnessable while the
upper-bound side is not known to be arithmetical, and that the reduction yields a cubic
vector-field "ODE instrument" for Hilbert's Tenth Problem.

See `Proof.md`.

## Credits / inputs
- **arXiv:2610.12434**, Ivan O. Shevchenko, Jun Liu, Xinzhi Liu, *Global asymptotic stability of
  homogeneous polynomial vector fields is undecidable* — the `Σ⁰₁`-completeness of GAS (both the
  membership and the hardness direction) and the degree-3 reduction are cited as inputs.
- **arXiv:2612.00701** (AI-produced, unaudited), *Certified Explicit Limit Cycles and Algebraic
  Obstructions for Smale's 13th Problem* — used only to illustrate that explicit interval-arithmetic
  certificates exist; every step relying on it is marked CONDITIONAL.
- MRDP/DPRM (Matiyasevich–Robinson–Davis–Putnam) and the arithmetical hierarchy, classical.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
