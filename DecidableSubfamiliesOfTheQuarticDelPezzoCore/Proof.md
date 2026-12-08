# Decidable subfamilies of (Δ): rationality criteria, the genus census, and the resolution input

Informal mathematics, for review. Notation as in the parent `3fac23e` and the companion
`IntegralBrauerManinForLogQuarticDelPezzo`. `W̄ ⊂ P⁴` is the projective closure of `V = V(q₁,q₂) ⊂ A⁴`,
a normal non-conical quartic del Pezzo (smooth, or with ADE singularities); `H_∞ = W̄ ∩ {x₀ = 0}`.

The fibrewise structure of (Δ) and its non-reduction to the other cores are established in the sibling
`FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores`; we cite it and do **not** re-prove it. This
package adds *rationality criteria* that make (Δ) finitely decidable on explicit subfamilies, the *genus
census* that excludes core (Σ) from the surface core, and the *resolution* observation.

## 0. The engine we reuse

The parent decides every **`Q`-rational** surface occurring in QS(4) (cubic scrolls, cones over twisted
cubics, projected quartic scrolls, cones over rational quartics) via:

- **(L2)** bounded denominators (parent Lemma 2): primitive integer points of a `Q`-rational scroll pull
  back to parameter vectors of bounded content;
- **(L3)** fibre-linear decidability (parent Lemma 3): `u·A(s,t) + v·B(s,t) = δ` in prescribed residues is
  decidable (Thue–Baker + Pell).

So it suffices to exhibit a `Q`-rational `(s,t,u,v)`-parametrisation of `W̄`.

## 1. A `Q`-rational line gives finite decidability (Result 1)

Suppose `W̄` contains a line `ℓ ≅ P¹_Q` defined over `Q`; as a `(−1)`-curve, `ℓ = eᵢ` in suitable geometric
coordinates (the enumeration in `ConicCensus.md`). The class `C = ℓ₀ − eᵢ` (with `ℓ₀` the pullback of a
general `P²`-line, always `Q`-rational) satisfies
```
C² = 0,   C·(−K) = 2,   C·eᵢ = (ℓ₀ − eᵢ)·eᵢ = 0 − (−1) = 1,
```
so `|C|` is a `Q`-rational conic bundle `π: W̄ → P¹_Q` and `ℓ = eᵢ` is a **section** (`C·ℓ = 1`). A conic
bundle with a section is birational over `Q` to `P¹ × P¹`: the section pins a point on each smooth fibre, so
the generic fibre is a conic with a rational point, i.e. `≅ P¹`, and the bundle is `Q`-rational. Hence `W̄`
is `Q`-rational and carries an integral `(s,t,u,v)`-parametrisation of the parent's scroll shape (`deg W̄=4`,
matching the two defining quadrics). The boundary `H_∞` pulls back to a `Q`-divisor (a product of binary
forms) = a finite set of excluded parameter conditions. By (L2)+(L3), `V(Z) ≠ ∅` is **finitely decidable,
unconditionally** — a genuine decision, not an enumeration. ∎(Result 1)

## 2. A `Q`-rational conic bundle with a section (Result 2)

Generalise §1: a `Q`-rational conic class `C` (`C²=0`, `C·(−K)=2`, `Γ`-fixed) *with a `Q`-rational section*
makes `W̄ ≅_Q`-birational `P¹×P¹`, decidable by (L2)+(L3). A section exists when there is a `Q`-line
(§1), or a `Q`-rational point on a smooth fibre lying on no line (a rational point off the 16 lines, pushed
to a section by the conic-bundle structure, Enriques–Manin–Iskovskikh). **Unconditional, finite.**

**Detection.** `W̄` is `Q`-rational iff some conic class is `Γ`-fixed and the bundle has a `Q`-section; this
is read from the Galois action on the 16 lines and 10 conic classes (`ConicCensus.md`), plus a bounded
search for a `Q`-point off the lines (Manin's theorem: a dP4 with a conic bundle over `Q` and a `Q`-point
not on a line is `Q`-rational).

## 3. Singular (ADE) dP4 with a rational singular point (Result 3)

Let `W̄` be normal with rational double points (parent case (iv)) and let `p₀` be a singular point over `Q`.

- If `p₀ ∈ A⁴ ∩ Z⁴`, then `p₀ ∈ V(Z)`: done.
- Otherwise project from `p₀`: `proj_{p₀}: W̄ ⇢ P³`. A quartic del Pezzo with a double point projects
  birationally, over `Q` (centre `p₀` is `Q`-rational), onto a `Q`-rational surface carrying a `Q`-point
  (the image of a general `Q`-line through `p₀`): a quadric surface, or a del Pezzo of degree `≥ 3` with a
  conic bundle. Either is `Q`-rational with a `Q`-point, hence `Q`-rational; by Results 1–2 / the parent's
  degree-3 and scroll cases, `V(Z)` is **finitely decidable, unconditionally**.

This is distinct from the sibling `AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics`, which treats a
singular point *at infinity* with no surface-line entering `V` by a Nullstellensatz bound; here the singular
point is anywhere and the mechanism is `Q`-rationality via projection. ∎(Result 3)

**The resolution input (Result 5).** Computing `Br(V)` and running the Colliot-Thélène–Xu descent for a
*singular* log del Pezzo requires the minimal resolution `W̃ → W̄`. Over `Q` (characteristic 0) this is
**Hironaka's theorem — unconditional**. The package `ResolutionConditionalSemistableDecidability` (`d9e82e5`)
makes a decidability statement conditional on resolution; that conditionality is a **positive-characteristic
/ `F_q((t))`** phenomenon (no Hironaka; one invokes the Bhatt–Kollár machine). For core (Δ) over `Z`/`Q` the
resolution is free, so `d9e82e5`'s caveat does **not** bind here. It would bind the function-field analogue
of QS(4) over `F_q[t]`, where resolving ADE points of a quartic del Pezzo over `F_q((t))` is exactly the
statement `d9e82e5` isolates as conditional. ∎(Result 5, resolution clause)

## 4. The fibral structure, correctly stated (Result 4, citing the sibling)

For completeness we record the fibrewise picture, as proved in
`FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores` (we do not re-prove it):

- **Elliptic (genus-one) fibration.** A `Q`-rational pencil of hyperplanes through a fixed `Q`-rational `P²`
  cuts `W̄` in genus-one quartic curves `E_t = W̄ ∩ H_t ⊂ H_t ≅ P³`, with base locus `W̄ ∩ P² =` 4 points
  (`= (−K)²`); blowing up gives `π: W̃ → P¹_Q`. Then
  `V(Z) = ⋃_{t ∈ P¹(Q)} E_t°(Z)`, each `E_t°(Z)` decided by **Baker–Coates, unconditionally**.
- **Conic-bundle (genus-zero) fibration.** A `Γ`-fixed conic class gives `ρ: W̄ → P¹_Q` with conic fibres;
  `V(Z) = ⋃_{t ∈ P¹(Q)} F_t°(Z)`, each decided by **Pell, unconditionally**.

**Correction to an earlier framing.** The fibres are decided *unconditionally* (Baker–Coates / Pell); they
are **not** instances of core (Γ) (which is *rational* points, with congruence, on the genus-one base of a
*cone* — the conical case §3.2(iii) of the parent). And the union is over the **infinite** set `P¹(Q)`, so
this is a **semi-decision (r.e. for the YES answer), not a finite truth-table reduction** of (Δ) to any
core. The irreducibility of the `∃t ∈ P¹(Q)` quantifier is the sibling's Theorem 2; all conditional hardness
of (Δ) therefore lives in the surface-level integral Brauer–Manin set, computed in the companion
`IntegralBrauerManinForLogQuarticDelPezzo`, not in any fibre. ∎(Result 4)

## 5. Genus census: no fibration of genus ≥ 2 (Result 4, the new structural content)

The one genuinely new structural statement here: **the surface core (Δ) never produces a curve of genus
`≥ 2`, so core (Σ) is never invoked by fibring a smooth dP4.**

A base-point-free pencil on `W̄` has generic fibre class `F` with `F² = 0`; adjunction gives
`p_a(F) = 1 − ½ F·(−K)`. The dP4 lattice `Pic W̄_{Q̄}` has signature `(1,5)`, `−K` spanning the positive
line and `K^⊥` negative definite (type `D₅`). For `F ≠ 0` with `F² = 0`:

- `F·(−K) = 0 ⟹ F ∈ K^⊥ ⟹ F² < 0`, contradiction. **No genus-one base-point-free pencil.**
- `F·(−K) = 2 ⟹ p_a = 0`: the ten conic classes (`ConicCensus.md`). **Conic bundles.**
- `F·(−K) ≥ 4` with `F² = 0` is possible only for imprimitive multiples of conic classes (e.g. `F = 2C`),
  which are not reduced pencils of irreducible curves.

So every *base-point-free* pencil is a conic bundle (`p_a = 0`). The genus-one structure (§4) is the
anticanonical hyperplane pencil, whose fibre class is `−K` with `(−K)² = 4 ≠ 0`: it has 4 base points and is
an honest pencil of genus-one curves *with base locus*, becoming a fibration only on the blow-up. In all
cases
```
every pencil / fibration of a smooth dP4 has arithmetic genus  p_a ∈ {0, 1}.
```
There is **no** `F` of any kind giving `p_a(F) ≥ 2`: a genus-`g` fibre needs `F·(−K) = 2 − 2g ≤ −2 < 0`
(if `F² = 0`) which is impossible for an effective `F` against the ample `−K`; and the base-point case
`F = −K` already saturates at `g = 1`. Hence:

> **Proposition (genus census).** The curves arising by fibring a smooth quartic del Pezzo over `Q` have
> genus `≤ 1`. Core (Σ) (geometric genus `2 ≤ g ≤ 5`) **cannot** arise from the dP4 surface core (Δ); it
> occurs in QS(4) only through one-dimensional (curve) components. The three-core decomposition is, in this
> precise sense, genus-stratified: (Σ) is a pure curve phenomenon, (Γ)/(Δ) the surface/cone phenomena.

This complements the sibling's non-reduction results: not only does (Δ) not finitely reduce to (Γ); it also
does not *touch* (Σ) at all. ∎(Result 4, census)

## 6. Combined decidability map (Result 6)

1. Compute the Galois action on the 16 lines and 10 conic classes from `q₁,q₂` (finite, via the degree-16
   line resolvent).
2. If `W̄` is `Q`-rational (a `Γ`-fixed conic class with a `Q`-section — e.g. a `Q`-line, or a `Q`-point off
   the lines): **decide `V(Z)` finitely and unconditionally** by (L2)+(L3) (Results 1–2).
3. If `W̄` is singular with a `Q`-rational singular point: **decide finitely and unconditionally** (Result 3).
4. Otherwise (smooth, non-`Q`-rational): the sibling fibration package gives a semi-decision; the YES answer
   is r.e. via (§4), and deciding the NO answer is equivalent to emptiness of the integral Brauer–Manin set
   computed in the companion package, under its named hypotheses (H1)+(H2)+(H3).

**Headline.** `V(Z)` is **unconditionally and finitely decidable whenever `W̄` is `Q`-rational or has a
`Q`-rational singularity**; the residual case carries no genus `≥ 2` difficulty (Result 4) and reduces to
the finite integral BM object of the companion package. ∎(Result 6)

## 7. What was not obtained

- Decidability of the smooth non-`Q`-rational case with a `Γ`-fixed conic bundle but no section
  (pointless-conic family over an integral base): open.
- A `Q`-rationality test reading directly off `q₁,q₂` without a point search: not written.
- An effective bound making the sibling's semi-decision a decision in any new case: not obtained (that is the
  content of the companion package's conditional theorem, not this one).
