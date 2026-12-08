# Decidable subfamilies of the quartic del Pezzo core (Δ): rationality criteria and the genus census

**Status: informal written proofs, for review. Not independently audited. Prior art was searched for
(repository code search; standard references) and two sibling packages on the same core were found and are
cited below; the search was not exhaustive.**

Core **(Δ)** of [QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/README.md)
(`3fac23e`): does `V = V(q₁,q₂) ⊂ A⁴` have an integer point, `W̄ ⊂ P⁴` a normal non-conical quartic del
Pezzo? `V = W̄ ∖ H_∞`, `H_∞ = W̄ ∩ {x₀=0}`.

**Relation to the two sibling packages (prior art, cited, not re-proved):**
- [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md)
  gives *boundary-geometry* decidable subfamilies (Runge bound when the boundary splits into two conics
  meeting at non-real points; a rational singular point at infinity with no surface-line entering `V`).
- [FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores](../FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores/README.md)
  proves that the hyperplane-pencil elliptic fibration and the conic-bundle fibration express `V(Z)` as a
  `P¹(Q)`-indexed union of **unconditionally** decidable (Baker–Coates / Pell) fibral problems, and that the
  `∃t ∈ P¹(Q)` quantifier is irreducible — a **semi-decision, not a finite reduction** of (Δ) to the other
  cores; all conditional hardness sits in the surface-level integral Brauer–Manin set.

This package contributes **complementary, interior-geometry** material: (i) rationality criteria that make
`V(Z)` *fully, finitely* decidable (not merely r.e.); (ii) the exact genus census of pencils, which proves
core (Σ) **cannot** arise from the surface core; (iii) the observation that the resolution input is
unconditional over `Q`. The integral Brauer–Manin set that
[FibrationsAndNonReductions](../FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores/README.md)
isolates as the seat of all hardness is computed in the companion
[IntegralBrauerManinForLogQuarticDelPezzo](../IntegralBrauerManinForLogQuarticDelPezzo/README.md).

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | **A `Q`-rational line.** If `W̄` contains a line over `Q`, the conic class `C = ℓ − eᵢ` (`C²=0`, `C·(−K)=2`, `C·ℓ=1`) is a `Q`-rational conic bundle with `ℓ` as a section; `W̄` is `Q`-rational; `V(Z)` is **finitely** decided by the parent's bounded-denominator (Lemma 2) + Thue–Pell (Lemma 3) engine. | PROVED, **unconditional** |
| 2 | **A `Q`-rational conic bundle with a section** (a `Q`-line, or a `Q`-point on a smooth fibre of a `Γ`-fixed conic bundle not on a line). Same conclusion: `W̄ ≅_Q` a rational ruled surface; `V(Z)` finitely decidable. | PROVED, **unconditional** |
| 3 | **Singular (ADE) dP4 with a `Q`-rational singular point.** Projection from it gives a `Q`-rational surface with a `Q`-point (a quadric, or a del Pezzo of degree `≥3` with a conic bundle), hence `Q`-rational; `V(Z)` finitely decidable. Distinct from the sibling's Runge/Nullstellensatz singular-point criterion. | PROVED, **unconditional** |
| 4 | **Genus census.** On a smooth dP4, the only *base-point-free* pencils are the ten conic classes (`p_a=0`); the genus-one structure is the anticanonical hyperplane pencil, which has `(−K)²=4` base points and becomes an elliptic fibration only after blowing them up. **No pencil or fibration of a dP4 has arithmetic genus `≥ 2`.** Hence the fibral problems are always genus `≤ 1`, decided unconditionally (Pell / Baker–Coates), and **core (Σ) never arises from the surface core (Δ)** — (Σ) is confined to the curve components of QS(4). | PROVED |
| 5 | **Resolution is unconditional over `Q`.** Computing `Br` / running descent on a singular log dP4 needs the minimal resolution; over `Q` this is Hironaka's theorem. So the resolution-conditional caveat of [ResolutionConditionalSemistableDecidability](../ResolutionConditionalSemistableDecidability/README.md) (`d9e82e5`) does **not** bind (Δ) over `Q`; it binds only the `F_q((t))` analogue of QS(4). | Observation, with proof sketch |
| 6 | **Decidability map.** `V(Z)` is **unconditionally and finitely** decidable whenever `W̄` is `Q`-rational (detectable from `q₁,q₂` by the Galois action on the 16 lines and 10 conic classes plus a point search) or has a `Q`-rational singularity. The residual smooth non-`Q`-rational case is the semi-decision of [FibrationsAndNonReductions](../FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores/README.md), with hardness in the integral BM set computed in the companion package. | PROVED (assembly) |

See [`Proof.md`](Proof.md) for the geometry and parametrisations; [`ConicCensus.md`](ConicCensus.md) for the
enumeration of the 10 conic classes and the genus census.

## The upshot

> The **interior** of a smooth quartic del Pezzo contributes no curve difficulty beyond genus one, and none
> of genus `≥ 2` at all (Result 4): so (Δ) never invokes core (Σ). When `W̄` is `Q`-rational or has a
> `Q`-rational singular point, `V(Z)` is finitely decidable by the parent's unconditional engine
> (Results 1–3). What remains — the smooth, non-`Q`-rational case — is exactly the semi-decision of the
> sibling fibration package, whose sole hardness is the integral (log Calabi–Yau) Brauer–Manin set of the
> companion package. This localises (Δ)'s genuine content to a single, explicitly computed finite object.

## Named hypotheses

- Results 1–6 are **unconditional** (Result 5 uses Hironaka resolution, a theorem over `Q`). No `Ш`, abc, or
  BM-sufficiency hypothesis is used in this package; those enter only the residual case, handled in the
  companion and sibling packages.

## Open questions

- Smooth non-`Q`-rational dP4 with a `Γ`-fixed conic bundle but **no** section (generic fibre a pointless
  conic): is "∃ a fibre carrying an integer point" decidable by effective conic local–global along the
  integral base, or is it genuinely obstructed? Not resolved.
- Can the `Q`-rationality test (Result 6) be read off `q₁,q₂` without a point search — purely from the
  Galois action on the lines plus a Hasse-principle certificate? Not written out.

## Credits

Lane W3, 2026-12-07. Parent engine: QuadraticSystemsInFourUnknownsThreeHardCores (`3fac23e`),
QuadraticSystemsInThreeUnknownsAreDecidable. Sibling packages (same campaign, cited):
AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics; FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores.
Rationality of del Pezzo surfaces with a conic bundle / rational point: Enriques, Manin (*Cubic Forms*),
Iskovskikh. Resolution over `Q`: Hironaka. Resolution-conditional decidability over `F_q((t))`:
ResolutionConditionalSemistableDecidability (`d9e82e5`). Conic/genus census: Dolgachev
(*Classical Algebraic Geometry*).

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
