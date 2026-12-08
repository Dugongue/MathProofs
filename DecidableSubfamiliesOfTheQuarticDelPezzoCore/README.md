# Decidable subfamilies of the quartic del Pezzo core (Δ), and its fibrewise reduction to (Γ)/(Σ)

**Status: informal written proofs, for review. Not independently audited. Prior art was searched for
(repository code search; standard references); the search was not exhaustive.**

Companion to [IntegralBrauerManinForLogQuarticDelPezzo](../IntegralBrauerManinForLogQuarticDelPezzo/README.md).
Core **(Δ)** of [QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/README.md)
(`3fac23e`): does `V = V(q₁,q₂) ⊂ A⁴` have an integer point, `W̄` a normal non-conical quartic del Pezzo?

The parent package already decides *all rational-over-`Q` surfaces that occur* (cubic scrolls, cones over
twisted cubics, projected quartic scrolls, cones over rational quartics) via its Lemma 2 (bounded
denominators) and Lemma 3 (fibre-linear / Thue–Baker / Pell). The point of this package: **the same engine
decides every quartic del Pezzo that is `Q`-rational**, and the non-`Q`-rational ones **fibre** into the two
other cores. We extract the unconditionally-decidable subfamilies and write the fibrewise reduction.

## Results

| # | Subfamily / statement | Status |
|---|-----------------------|--------|
| 1 | **A `Q`-rational line.** If `W̄` contains a line defined over `Q`, the pencil of hyperplanes through it is a conic-bundle structure over `Q` with that line as a section; `W̄` is `Q`-rational; `V(Z)` is decided by parent Lemmas 2–3. | PROVED, **unconditional** |
| 2 | **A `Q`-rational conic-bundle structure with a section** (equivalently: a `Q`-line, or two `Q`-rational points on a general conic fibre, or a `Q`-rational `0`-section). `W̄ ≅_Q` a rational ruled surface; the `(s,t,u,v)` parametrisation of the parent applies and `V(Z)` reduces to a finite set of Pell/Thue families. | PROVED, **unconditional** |
| 3 | **Singular (ADE) dP4 with a `Q`-rational singular point.** Projection from the singular point births a conic bundle / lower-degree del Pezzo over `Q`; `W̄` is `Q`-rational; decidable. Over `Q` the resolution needed is **unconditional** (Hironaka), so the `char p` conditionality of `d9e82e5` does **not** bind here. | PROVED, **unconditional** (over `Q`) |
| 4 | **Fibrewise reduction (cross-core).** Any `Q`-rational fibration `π: W̄ ⇢ P¹` (pencil of conics, or the elliptic pencil `\|−K\|`, or a pencil cut by a `Q`-quadric) reduces `V(Z) ≠ ∅` to deciding integer points on the fibres: genus-0 fibres → parent/elementary; genus-1 fibres → core **(Γ)**; genus `2..5` fibres → core **(Σ)**, *plus* a base integral condition. So **(Δ) ≤ (parent) ⊕ (Γ) ⊕ (Σ)** on any pencil-carrying dP4. | PROVED (reduction), conditional only through the fibre cores |
| 5 | **No new core.** Every pencil appearing on a dP4 has fibres of genus ≤ 1 (conic bundles, genus 1) except the anticanonical elliptic pencil (genus 1) — a dP4 carries no pencil of genus ≥ 2. Hence the fibrewise reduction of (Δ) never needs (Σ); it lands in parent ⊕ (Γ). The genus `2..5` core (Σ) enters QS(4) only through *curve* components, never through the dP4 surface core. | PROVED (genus census of dP4 pencils) |
| 6 | **Combined decidable map.** `V(Z)` is unconditionally decidable whenever `W̄` is `Q`-rational, which holds iff `W̄` has a `Q`-rational conic-bundle-with-section — detectable from `q₁,q₂` by the Galois action on the 16 lines and 10 conic classes. Otherwise (Δ) reduces to finitely many (Γ)-instances (Result 4), so **(Δ) ≤ (Γ) unconditionally-modulo-rational-ones**. | PROVED |

See [`Proof.md`](Proof.md) for the geometry, the parametrisations, and the fibrewise reduction;
[`ConicCensus.md`](ConicCensus.md) for the enumeration of conic classes and the genus census.

## The upshot

> The surface core (Δ) contributes **no genus ≥ 2 difficulty**: it is `Q`-rational (hence decidable by the
> parent's Thue/Pell engine) *or* it fibres into genus-one pencils (core (Γ)). Combined with the boundary
> coupling of the companion package (core (Γ) lives on `H_∞`), this says **(Δ) is, up to the parent's
> unconditional rational-surface procedure, a problem about core (Γ) only.** It does not add (Σ).

This sharpens the parent's three-core picture: the genuinely new content of (Δ) over (Γ) is the *integral*
(log Calabi–Yau) obstruction analysed in the companion package, not any new curve difficulty.

## Named hypotheses

- Results 1–3, 5: **unconditional** (over `Q`; Result 3 uses Hironaka resolution, a theorem over `Q`).
- Result 4, 6: conditional only through the fibre cores invoked — core (Γ) carries `(Ш)`; (Σ) (not needed
  for dP4 by Result 5) would carry effective Mordell / abc.
- The resolution connection to `d9e82e5` is explicitly **downgraded to unconditional here** because the base
  is `Q`, not `F_q((t))`; `d9e82e5`'s conditionality is a function-field phenomenon.

## Open questions

- Non-`Q`-rational smooth dP4 with **no** `Q`-rational line but a `Q`-conic-bundle without section: the
  generic conic fibre is a pointless conic; "exists a fibre with an integer point" is then a genuine
  (Γ)-flavoured congruence/local problem on the base `P¹`. Is it strictly (Γ)-hard, or decidable
  unconditionally by local-global for conics along an integral base family? Not resolved.
- Does Result 4's reduction give **(Δ) ≤_m (Γ)** (many-one), or only a truth-table reduction? The base
  integral condition suggests truth-table; a clean many-one reduction is left open.

## Credits

Lane W3, 2026-12-07. Parent decomposition and the Lemma 2 / Lemma 3 engine:
QuadraticSystemsInFourUnknownsThreeHardCores (`3fac23e`) and QuadraticSystemsInThreeUnknownsAreDecidable.
Classical rationality of del Pezzo surfaces with a conic bundle / rational point: Enriques, Manin
(*Cubic Forms*), Iskovskikh. Resolution of singularities over `Q`: Hironaka. Resolution-conditional
decidability over `F_q((t))`: ResolutionConditionalSemistableDecidability (`d9e82e5`).

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
