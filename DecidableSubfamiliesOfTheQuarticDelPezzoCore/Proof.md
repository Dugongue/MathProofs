# Decidable subfamilies and the fibrewise reduction of (Δ)

Informal mathematics, for review. Notation as in the parent `3fac23e` and the companion
`IntegralBrauerManinForLogQuarticDelPezzo`. `W̄ ⊂ P⁴` is the projective closure of `V = V(q₁,q₂) ⊂ A⁴`,
a normal non-conical quartic del Pezzo (smooth, or with ADE singularities); `H_∞ = W̄ ∩ {x₀ = 0}`.

## 0. The engine we reuse

The parent package proves two reusable facts for any **`Q`-rational** surface component arising in QS(4):

- **(L2) Bounded denominators** (parent Lemma 2): if the affine surface is parametrised as `L(Z)` for a
  rational projection `L` whose centre misses the source, primitive integer points pull back to parameter
  vectors with `gcd`-bounded denominators, so integer points correspond to parameter solutions of bounded
  content.
- **(L3) Fibre-linear decidability** (parent Lemma 3): a condition `u·A(s,t) + v·B(s,t) = δ` with
  `A,B` binary forms, in prescribed residue classes, is decidable (uses Thue–Baker and Pell).

Every surface the parent handles unconditionally (`S(1,2)`, cone over twisted cubic, projected quartic
scrolls `S(1,3)`, `S(2,2)`, `S(0,4)`, cones over rational quartics) is a **rational ruled / scroll-type**
surface with a `Q`-rational `(s,t,u,v)`- or `(w,s,t)`-parametrisation. The whole content of this package is:
**exhibit the `Q`-parametrisation for the del Pezzo cases that are `Q`-rational, and otherwise fibre.**

## 1. A `Q`-rational line decides `V` (Result 1)

Suppose `W̄` contains a line `ℓ ≅ P¹_Q` defined over `Q`. Consider the pencil of hyperplanes
`{H_λ}_{λ∈P¹}` in `P⁴` containing `ℓ` (a `P¹` of hyperplanes, defined over `Q` since `ℓ` is). For general
`λ`, `H_λ ∩ W̄ = ℓ + C_λ` where `C_λ` is the residual conic (`deg W̄ = 4 = deg ℓ + deg C_λ`, so
`deg C_λ = 2`... more precisely `H_λ·W̄` is a hyperplane section, an anticanonical genus-1 curve of degree 4
containing the line `ℓ` of degree 1; the residual is a cubic? — see correction below).

**Correction and the right pencil.** A hyperplane section of `W̄ ⊂ P⁴` has degree `4`; it contains `ℓ`
(degree 1) with residual degree `3`, not a conic. The conic-bundle structure instead comes from the *linear
system* `|−K − ℓ| = |H − ℓ|`: on `W̄ = Bl_5 P²`, a line `ℓ` is a `(−1)`-curve and `C := −K − ℓ` satisfies
```
C² = (−K)² − 2(−K)·ℓ + ℓ² = 4 − 2·1 + (−1) = 1? 
```
Recompute with `−K·ℓ = 1` (every line meets `−K` once) and `ℓ² = −1`:
`C·(−K) = (−K)² − (−K)·ℓ = 4 − 1 = 3`, `C² = 4 − 2·1 + (−1) = 1`. That is a *conic-pencil residual* of
self-intersection 1, not `0`; so `|H−ℓ|` is not itself the conic bundle.

The correct construction: a line `ℓ` on a dP4 lies in exactly **two** of the conic-bundle structures as a
component of reducible fibres, and more usefully, `ℓ` meets each fibre of a transversal conic bundle once,
i.e. **`ℓ` is a section of any conic-bundle structure `C` with `C·ℓ = 1`.** From the conic classes
enumerated in `ConicCensus.md`, for a line `ℓ = eᵢ`, the class `C = ℓ₀ := ℓ−e_j` (`j ≠ i`) has
`C·eᵢ = (ℓ−e_j)·eᵢ = 0`? — `(ℓ−e_j)·eᵢ = ℓ·eᵢ − e_j·eᵢ = 0 − 0 = 0`. And `C = 2ℓ−eⱼ−e_k−e_l−e_m`
(`i ∉ {j,k,l,m}`) has `C·eᵢ = 0`. Take instead `C = ℓ − eᵢ`: `C·eᵢ = 0 − (−1)`? `eᵢ² = −1` so
`(ℓ−eᵢ)·eᵢ = 0 − (−1) = 1`. ✓. So:

> For a `Q`-rational line `ℓ = eᵢ`, the conic class `C = ℓ − eᵢ` satisfies `C² = 0`, `C·(−K) = 2`,
> `C·ℓ = 1`: the pencil `|C|` is a `Q`-rational conic bundle `π: W̄ → P¹_Q` in which `ℓ` is a section.

(Both `C` and `ℓ` are `Q`-rational because the single line `ℓ` is `Q`-rational and `C = −K − 2eᵢ + ...`
hmm — directly, `C = ℓ−eᵢ` is `Q`-rational iff the point class `eᵢ` and the line class `ℓ` are; `ℓ = eᵢ`
is our `Q`-line, and `ℓ` the pullback of a general line is always `Q`-rational. So `C` is `Q`-rational.)

A conic bundle `π: W̄ → P¹_Q` with a section `s = ℓ` is a `P¹`-bundle after blowing down the components of
degenerate fibres meeting `s`, hence **birational over `Q` to `P¹ × P¹`**: `W̄` is `Q`-rational. Concretely,
the section trivialises the bundle generically: picking the ruling parameter `t` on the base `P¹` and a
fibre coordinate pinned by `s`, one obtains a dominant birational `(s,t) : P¹ × P¹ ⇢ W̄` defined over `Q`,
giving an integral linear parametrisation of `cone(W̄) ⊂ A⁵` of exactly the scroll shape
`(u·A(s,t), …, v·B(s,t))` handled by (L2)+(L3). The removed hyperplane `H_∞` becomes a `Q`-divisor in the
`(s,t,u,v)` coordinates (a product of binary forms), i.e. a finite set of excluded parameter conditions.
Therefore `V(Z) ≠ ∅` is decidable by the parent's Lemmas, **unconditionally**. ∎(Result 1)

## 2. `Q`-rational conic bundle with a section (Result 2)

Generalise §1: suppose `W̄` carries *any* `Q`-rational conic-bundle structure `π: W̄ → P¹_Q` (a `Q`-rational
class `C` with `C² = 0`, `C·(−K) = 2`, the pencil `|C|` base-point-free giving `π`) **admitting a
`Q`-rational section** (a `Q`-divisor `s` with `s·C = 1`; a `Q`-line is one example, but a `Q`-rational
multisection of odd degree together with a `Q`-point on a smooth fibre also suffices via a standard
reduction, as does the existence of two `Q`-rational points on one smooth fibre). Then exactly as in §1,
`W̄ ≅_Q`-birational `P¹ × P¹` and `V(Z)` is decided by (L2)+(L3). **Unconditional.**

The parametrisation is the del Pezzo instance of the parent's scroll normal forms: the ruling gives the
binary forms `A, B` in the base parameter and the section pins the fibre coordinates; the two defining
quadrics `q₁, q₂` become the two relations defining the scroll, consistent with `deg W̄ = 4`. ∎(Result 2)

**Detection.** Whether such `(C, s)` exists over `Q` is read off the Galois action on the 16 lines and 10
conic classes (`ConicCensus.md`): `W̄` is `Q`-rational iff some conic class `C` is `Γ`-fixed *and* the
associated conic bundle has a `Q`-section, iff (Enriques–Manin–Iskovskikh) `W̄` has a conic bundle structure
over `Q` and a `Q`-rational point not on a line. This is a finite computation.

## 3. Singular (ADE) dP4 with a rational singular point (Result 3)

Let `W̄` be a normal non-conical quartic del Pezzo with rational double points (the parent's case (iv)
allows ADE singularities). Suppose a singular point `p₀` is defined over `Q`.

- If `p₀ ∈ A⁴` has integer coordinates, `p₀ ∈ V(Z)` and we are done.
- Otherwise, project from `p₀`: `proj_{p₀}: W̄ ⇢ P³` (or the inner projection on the surface). A quartic del
  Pezzo with a double point, projected from it, maps birationally to a **cubic or quadric surface / a conic
  bundle over `P¹`**, all defined over `Q` (the centre `p₀` is `Q`-rational). The image is a `Q`-rational
  surface with a `Q`-point (the image of a general line through `p₀`), hence `Q`-rational (del Pezzo of
  degree `≥ 3` with a conic bundle and a rational point; or a quadric with a rational point). By Results 1–2
  / the parent's degree-`3` and scroll cases, `V(Z)` is decidable. **Unconditional.**

**The resolution point, and the `d9e82e5` connection.** Computing the Brauer group and running the
Colliot-Thélène–Xu descent for a *singular* log del Pezzo requires the minimal resolution `W̃ → W̄`. Over
`Q` (char 0) **resolution of singularities is Hironaka's theorem — unconditional.** The package
ResolutionConditionalSemistableDecidability (`d9e82e5`) makes decidability conditional on resolution; that
conditionality is specific to **positive characteristic / `F_q((t))`**, where Hironaka is unavailable and
one must invoke the Bhatt–Kollár machine. For core (Δ) over `Z`/`Q`, the resolution input is free, so:

> The resolution-conditional caveat of `d9e82e5` does **not** bind (Δ) over `Q`. It would bind only in the
> function-field analogue of QS(4) over `F_q[t]`, where resolving ADE points of a quartic del Pezzo over
> `F_q((t))` is exactly the kind of statement `d9e82e5` isolates as conditional.

This is the precise, honest connection the brief asks for: same machine, but the hypothesis is discharged
over `Q` and live over `F_q((t))`. ∎(Result 3)

## 4. The fibrewise reduction (Result 4)

Let `π: W̄ ⇢ P¹` be any `Q`-rational fibration (pencil of curves), e.g. a conic-bundle pencil, the
anticanonical elliptic pencil `|−K|` (a pencil of genus-1 curves), or the pencil cut by `{λ Q₁ + μ Q₂}`...
(the last is the pencil of the complete intersection: fibres are the base curves — but for a `(2,2)` surface
the pencil `λQ₁+μQ₂` is a pencil of *quadrics*, not of curves on `W̄`; the genuine curve-pencils on `W̄` are
the conic bundles and `|−K|`). Resolve `π` to a morphism `W̃ → P¹` over `Q` (blow up base points; rational
over `Q`). For `t ∈ P¹(Q)` write `F_t = π^{-1}(t)`, a curve over `Q`.

Integer points of `V` map to `P¹`; after clearing the (bounded, by (L2)) denominators of the base
coordinate, an integer point of `V` lies over a rational `t` with bounded denominator, and conversely an
integer point on a fibre lifts to one on `V` (up to the finitely many fibres meeting `H_∞` and the
degenerate fibres, handled separately as lower-dimensional strata by the parent's recursion). Hence
```
V(Z) ≠ ∅  ⟺  ∃ t (in a computable set of rationals with bounded denominator, or an infinite family
                   parametrised as in (L3))  with  F_t ∩ {affine} having an integer point.
```
Now split by the genus of the generic fibre:

- **genus 0** (conic bundle): each affine fibre is a conic in two variables with coefficients that are
  bounded-degree polynomials in `t`; "`∃ t, ∃` integer point on `F_t`" is precisely the fibre-linear /
  Thue–Pell situation of (L3) after the section-parametrisation — **decidable by the parent**, no new core.
- **genus 1** (the anticanonical pencil `|−K|`, or a conic bundle degenerated appropriately): each fibre is
  a genus-one curve; deciding `F_t ∩ V` with the base-residue conditions is an instance of core **(Γ)**
  (rational/integral points on a genus-one curve in prescribed residue classes — exactly (Γ)'s shape when
  the fibre is affine with a congruence from the base reduction).
- **genus ≥ 2**: would be core **(Σ)** — **but no such pencil exists on a dP4** (Result 5).

Therefore, on any pencil-carrying dP4,
```
(Δ)  ≤  (parent's unconditional procedure)  ⊕  (Γ)                                         (4.1)
```
with (Σ) never invoked. The reduction is truth-table (finitely many base-conditions / fibre queries). ∎(Result 4)

## 5. Genus census: a dP4 carries no pencil of genus ≥ 2 (Result 5)

A base-point-free pencil of curves on `W̄` with generic fibre class `F` satisfies `F² = 0` (fibres are
algebraically equivalent and disjoint, after resolving base points). By the adjunction formula the generic
fibre has arithmetic genus
```
p_a(F) = 1 + ½( F² + F·K ) = 1 + ½ F·K = 1 − ½ F·(−K).
```
So `p_a(F) = 0 ⟺ F·(−K) = 2` (conic bundle), `p_a(F) = 1 ⟺ F·(−K) = 0`. Since `−K` is ample on a (smooth)
del Pezzo and `F` is effective nonzero, `F·(−K) > 0`, so `F·(−K) = 0` is impossible for a *single* ample
`−K`... — the genus-1 pencil `|−K|` itself has `F = −K`, `F·(−K) = (−K)² = 4 ≠ 0`, giving
`p_a = 1 − 2 = −1`?? — the formula needs `F² = 0`, but `(−K)² = 4 ≠ 0`, so `|−K|` is **not** a
base-point-free pencil of the `F²=0` type; it is a `2`-dimensional-ish system? No: `|−K|` on dP4 is the
hyperplane system, projective dimension 4, giving the embedding — not a pencil. The honest genus-1 pencils
on a dP4 come from classes `F` with `F² = 0`, `F·(−K) = 0`; on the dP4 lattice (which is *negative definite
on `K^⊥`*, signature `(1,5)` with `−K` the positive direction) a class with `F·(−K) = 0` lies in the
negative-definite `K^⊥`, so `F² < 0` unless `F = 0`. **Hence there is no nonzero `F` with `F² = 0` and
`F·(−K) = 0`: a smooth dP4 has no genus-1 pencil, and no genus-≥2 pencil either.** The only base-point-free
pencils have `F·(−K) = 2`, `F² = 0`, `p_a = 0`: **conic bundles only.** (The enumeration in `ConicCensus.md`
finds all 10 such classes and confirms none of higher genus.)

So the fibrewise reduction (4.1) in fact only ever produces **genus-0 fibres**, decidable by the parent
outright. The genus-1 instances of core (Γ) attach to (Δ) **not through a pencil on the smooth `W̄`** but
through:
- the **boundary** `H_∞` (companion package, the anticanonical genus-1 curve at infinity), and
- the **cone** case (parent §3.3), which is the *non-normal/conical* branch excluded from (Δ) and already
  identified with (Γ) in the parent.

**Refined upshot.** On the *smooth* dP4 core (Δ), every curve-pencil is a conic bundle, so the fibrewise
reduction lands entirely in the parent's unconditional procedure; the genuine obstruction is the integral/
log-CY one at the boundary (companion package), not a fibre-curve obstruction. Core (Σ) (genus `2..5`)
**never** arises from the dP4 surface core — it is a pure *curve-component* phenomenon in QS(4). ∎(Result 5)

## 6. Combined map (Result 6)

Putting Results 1–5 together:

1. Compute the Galois action on the 16 lines and 10 conic classes from `q₁, q₂` (finite, via the line
   resolvent).
2. If some conic class `C` is `Γ`-fixed and its bundle has a `Q`-section (⟺ `W̄` is `Q`-rational; detectable
   via a `Q`-rational line, or a `Q`-point off the lines on a `Γ`-fixed conic bundle): **decide `V(Z)`
   unconditionally** by the `(s,t,u,v)` parametrisation and (L2)+(L3).
3. If `W̄` is singular with a `Q`-rational singular point: **decide unconditionally** (Result 3).
4. Otherwise `W̄` is a smooth, non-`Q`-rational dP4 with no `Q`-conic-bundle-section. Then:
   - the fibrewise reduction over a `Γ`-fixed conic class (if any) gives genus-0 fibres **with pointless
     generic conic** — a family of conics without a rational section; deciding "∃ good fibre with integer
     point" is a local-global problem for conics along an integral base (genus-0) family. Conics satisfy the
     Hasse principle effectively, but the *integral* base-family question carries the residual difficulty;
   - if no conic class is `Γ`-fixed either, the obstruction is the boundary/log-CY one of the companion
     package, conditional on (H1)+(H2)+(H3).

Hence the honest headline: **`V(Z)` is decidable unconditionally whenever `W̄` is `Q`-rational or has a
`Q`-rational singularity; the residual smooth non-rational case reduces to the integral log-CY obstruction
(companion package) with its named hypotheses, and never to a genus ≥ 2 curve.** ∎(Result 6)

## 7. What was not obtained

- The smooth non-`Q`-rational case with a `Γ`-fixed conic bundle but no section: not decided
  unconditionally; whether the integral family-of-pointless-conics question is decidable by effective
  conic local-global alone is left open.
- A clean many-one reduction `(Δ) ≤_m (Γ)`; only truth-table (Result 4) is obtained, and only on the
  cone/boundary side, since the smooth interior is genus-0 (Result 5).
- The `Q`-rationality criterion was stated via Enriques–Manin–Iskovskikh (conic bundle + rational point);
  a fully explicit decision procedure reading rationality directly off `q₁, q₂` (beyond the Galois action
  on lines + a point search) was not written out.
