# Conic classes and genus census on a smooth quartic del Pezzo

Companion computation for [`Proof.md`](Proof.md) Results 4–5. Informal, self-contained.

`W̄ ≅ Bl_5 P²` over `Q̄`, `Pic = Z⟨ℓ, e₁,…,e₅⟩`, form `diag(1,−1,−1,−1,−1)`, `−K = 3ℓ − Σᵢ eᵢ`, `(−K)² = 4`.

## A. The 16 lines (`(−1)`-curves: `L² = −1`, `L·(−K) = 1`)

- `eᵢ`, `i = 1..5` — 5 classes;
- `ℓ − eᵢ − eⱼ`, `i < j` — `C(5,2) = 10` classes;
- `2ℓ − e₁ − e₂ − e₃ − e₄ − e₅` — 1 class.

Total `16`. `Γ` permutes them through a subgroup of `W(D₅)` (order `1920`), computed from `q₁, q₂` by
factoring the degree-16 resolvent cutting the lines of the `(2,2)` complete intersection.

## B. The conic classes (`C² = 0`, `C·(−K) = 2`, i.e. `p_a = 0` fibre classes)

Write `C = aℓ − Σ bᵢ eᵢ`, `bᵢ ≥ 0`. Conditions: `a² − Σ bᵢ² = 0` and `3a − Σ bᵢ = 2`.

- `a = 1`: `Σ bᵢ² = 1`, `Σ bᵢ = 1` ⟹ one `bᵢ = 1`. Classes `ℓ − eᵢ`: **5**.
- `a = 2`: `Σ bᵢ² = 4`, `Σ bᵢ = 4` ⟹ four `bᵢ = 1`. Classes `2ℓ − eᵢ − eⱼ − e_k − e_l` (omit one index):
  **5**.
- `a = 0`: forces all `bᵢ = 0`, then `C·(−K) = 0 ≠ 2`. None.
- `a ≥ 3`: `Σ bᵢ = 3a − 2 ≥ 7` while `Σ bᵢ² = a² ≥ 9`; minimising `Σ bᵢ²` at fixed `Σ bᵢ = 3a−2` over 5
  nonnegative integers gives `Σ bᵢ² ≥ (3a−2)²/5`, which exceeds `a²` for `a ≥ 3` (e.g. `a=3`:
  `49/5 = 9.8 > 9`). No solutions.

**Total: 10 conic classes**, in two orbits of 5 under the standard geometry (`ℓ−eᵢ` ↔ pencil of lines
through `pᵢ`; `2ℓ − (4 of the eⱼ)` ↔ pencil of conics through 4 of the 5 points). Each class `C` gives a
conic-bundle structure `π_C: W̄ → P¹`; `Γ` permutes the 10, and a conic bundle is defined over `Q` iff its
class is `Γ`-fixed. Note the pairing `C ↦ −K − C`: `−K − (ℓ − eᵢ) = 2ℓ − Σ_{j≠i} eⱼ`, matching an `a=2`
class — so the two orbits are interchanged by `C ↦ −K−C`, and `C·(−K−C) = C·(−K) − C² = 2`.

## C. Genus census: base-point-free pencils are genus 0, and nothing is genus ≥ 2

A base-point-free pencil of curves on `W̄` has generic fibre class `F` with `F² = 0`. Adjunction:
`p_a(F) = 1 + ½(F² + F·K) = 1 − ½ F·(−K)`.

The lattice `Pic W̄_{Q̄}` has signature `(1, 5)`, with `−K` spanning the positive part and `K^⊥` negative
definite of type `D₅`. A class `F` with `F² = 0`:

- if `F·(−K) > 0`: writing `F = λ(−K) + F₀` with `F₀ ∈ K^⊥`, `F² = 4λ² + F₀² = 0` forces `F₀² = −4λ² ≤ 0`
  (consistent, `K^⊥` negative definite) and `F·(−K) = 4λ`. For `F` effective and primitive the smallest is
  `λ = ½`, `F·(−K) = 2`: **the conic classes of §B**, `p_a = 0`.
- `F·(−K) = 0` ⟹ `F ∈ K^⊥` ⟹ `F² < 0` unless `F = 0`: **no genus-1 pencil**.
- `F·(−K) < 0`: not effective (`−K` ample).

Hence the *only* base-point-free pencils on a smooth dP4 are the conic bundles (`p_a = 0`); **there is no
base-point-free pencil of genus `≥ 1`.** The genus-one structure of (Δ) is instead the anticanonical
hyperplane pencil, whose fibre class is `−K` with `(−K)² = 4 ≠ 0`: it is a genuine pencil of genus-one
curves but carries `4` base points, and becomes a morphism (elliptic fibration `W̃ → P¹`) only after blowing
them up (this is the fibration of `FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores`; its fibres
are decided by Baker–Coates, unconditionally).

**Nothing is genus `≥ 2`.** A curve of arithmetic genus `g` as a fibre needs `F·(−K) = 2 − 2g`; for `g ≥ 2`
this is `≤ −2 < 0`, impossible for an effective `F` against the ample `−K`. The genus-one case
`F·(−K) = 0` is realised only with base points (`F = −K`, `(−K)² = 4`). So **every pencil / fibration of a
smooth dP4 has arithmetic genus `≤ 1`.** The genus-`2..5` core (Σ) of QS(4) therefore cannot arise by
fibring the smooth dP4 surface core (Δ); it is confined to the one-dimensional (curve) components of the
parent decomposition. The boundary `H_∞` is itself one genus-one anticanonical curve, carrying the
transcendental Brauer classes analysed in the companion package.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
