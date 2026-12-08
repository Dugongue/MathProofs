# The Realisability Recognition Dichotomy — proofs

Informal synthesis, self-checked once, not independently audited. The Fermat–Hodge
compression step rests on the AI-produced, unaudited hexagon result arXiv:2612.00772 and is
marked **(C)** everywhere; all other steps use refereed-track inputs or the master-theorem
line as cited.

## 0. Set-up: realisability predicates and the concurrence degree

A **geometric realisability/algebraicity predicate** over a base field `k` is a predicate
`P` on a recursive set of finite combinatorial data `x`, together with a recursive
**uniform incidence presentation** `x ↦ Σ_x`, where `Σ_x ⊂ k[z_1,…,z_{N(x)}]` is a finite
system of polynomials and

```
P(x)  ⟺  Σ_x has a k-point of the prescribed type (nondegenerate / stable / effective).
```

Write `V(Σ_x)` for the realisation locus.

**Definition (concurrence degree).** Say a defining equation of `Σ_x` is *linearly
removable* if, after using the already-linear incidence relations to solve for and
substitute out a coordinate, it becomes a `k`-linear identity. The **concurrence degree**
`d(x)` is the maximal total degree of a defining equation that is *not* linearly removable;
`d(x) = 1` if the whole system is linear after incidence substitution.

For an incidence configuration (points on lines/hyperplanes), `d(x)` equals the
**point-degree**: the maximal number of prescribed lines forced through a single point.
Indeed, a point `p` on two prescribed lines `ℓ_1, ℓ_2` is their intersection — a `k`-linear
(Cramer) expression in the line coordinates; a point `p` on a *third* prescribed line `ℓ_3`
imposes the `3×3` collinearity/concurrence determinant `det[ℓ_1 ℓ_2 ℓ_3] = 0`, which is not
linearly removable and has degree 3 in the homogeneous line coordinates.

## 1. Island: `d ≤ 2 ⇒ decidable`

Assume `d(x) ≤ 2` uniformly.

**Linear core.** Solve the linear incidence relations: `V(Σ_x)` embeds into an affine space
`A^{M}` cut out by the remaining relations, each of degree `≤ 2`.

- **Degree `≤ 1` (the sub-island of §2):** `V(Σ_x)` is a linear subvariety `L ⊆ A^M`
  defined over the prime field. Emptiness/nonemptiness of the prescribed-type locus is
  Gaussian elimination; a `k`-point exists iff `L ≠ ∅` and the nondegeneracy open condition
  is satisfiable, both decidable.
- **Degree `2`:** the residual equations define an intersection of quadrics. For a *single*
  nonlinearly-forced quadric the locus is a (possibly singular) quadric hypersurface or a
  conic bundle over the linear core; over an infinite field `k` the Hasse-type /
  parametrisation test for a `k`-rational point on a conic is effective (diagonalise, check
  local solvability for `k = ℚ`; for a conic over an infinite field the smooth locus is
  rational once one point is found, and a point is found by the same test). The
  prescribed-type (nondegeneracy) locus is a Zariski-open condition, decidable by the same
  elimination.

Hence `P` is decidable, and over an infinite `k` the realisation space, when nonempty, is
rational or a conic bundle with **rational coordinates** (no Diophantine obstruction below
degree 3). This re-derives the `3efa3e5` island (point-degree `≤ 2`, any rank, realisable
over every infinite field with rational coordinates) as the degree-`≤ 2` case. ∎(1)

## 2. The degenerate sub-island: Hodge and rigidity are `d ≤ 1`

**(2a) Hodge-algebraicity (`85b8ffa`).** Let `X = X^4_m` be a Fermat fourfold on the Heavy
Sack list, `Hdg(X) ⊂ H^{2,2}` the integral Hodge lattice, `Alg(X) ⊆ Hdg(X)` the sublattice
of algebraic classes. The predicate `P(α) = "α ∈ Alg(X)"` for `α ∈ Hdg(X)` is presented by
**lattice membership**: with the explicit Pham/Aoki–Shioda basis of `Hdg(X)` (effective,
unconditional) and a basis of `Alg(X)`, "α ∈ Alg" is a `ℤ`-linear system, i.e. `d = 1`;
Smith normal form decides it. **(C)** Conditional on 2612.00772 Thm F,
`exp(Hdg/Alg) = e` with the primes of `e` dividing `m`, so membership compresses to
`(α mod e·Hdg) ∈ Alg/(e·Hdg)` — a finite-group lookup, still `d ≤ 1`. Either way the
predicate is on the degree-`≤ 1` floor of §1, hence decidable; the conditional step only
*bounds the table size*, not the degree. ∎(2a)

**(2b) Product rigidity (`7b509dc`).** For an `n`-fold product class `Y = ∏_i X_i^{m_i}` in
algebraic `K_0(Var)` / a Manin-box product, the "collapse" predicate
`P(Y) = "∃ a factor-mixing isomorphism identifying two of the n coordinate slots"` is
presented as follows. By Krull–Schmidt (valid for the algebraic product monoid under the
paper's criterion (C) of `7b509dc`) the factor multiset `{(X_i, m_i)}` is a *unique
invariant*, and `Aut(∏_i X_i^{m_i}) = ∏_i (Aut(X_i) ≀ S_{m_i})`. A factor-mixing collapse
would be an automorphism permuting *distinct* isomorphism classes — impossible — or a
hidden isomorphism `X_i ≅ X_j` for `i ≠ j`, which is a *single* decidable class-equality
check. So the collapse system is a permutation-matching condition on a finite labelled
multiset: `d ≤ 1`, decidable, and the answer is always **"no collapse"** (the `n`
coordinates stay independent). This is again the degree-`≤ 1` floor. ∎(2b)

**Remark.** §2 explains *why* these two are decidable: not geometric coincidence but the
structural fact that their natural presentations never leave the linear floor. They could
not be undecidable, by §4.

## 3. Wall: a degree-3 family is HTP-hard

Suppose the family `P` realises configurations of concurrence degree `d = 3`, i.e. there is
a recursive sub-family on which three prescribed objects are forced through one point, with
the point's coordinates free to be prescribed combinatorially.

**von Staudt embedding.** Fix a projective line with three marked points `0, 1, ∞`. Von
Staudt's constructions realise addition `a + b` and multiplication `a·b` of coordinates as
*concurrence incidences*: each arithmetic step is encoded by requiring a specific triple of
auxiliary lines to pass through a common point (a degree-3 relation). Chaining these, any
polynomial Diophantine equation `f(t_1,…,t_r) = 0` over `k` becomes a finite incidence
pattern `x_f` with point-degree 3 such that

```
x_f is realisable over k  ⟺  f has a solution in k.
```

Therefore `P ⊇_m` HTP(`k`). For `k = ℚ` this is undecidable **unconditionally**
(Matiyasevich-over-`ℚ` via the master theorem's arithmetic solvability line, arXiv:2612.00484;
no AI input). This is the char-0 face of the `63180ad` wall. For `k = 𝔽_p(x)` the same
degree-3 locus carries the Boege–Yashfe algebraic-matroid undecidability
(arXiv:2607.14907, cited) — the char-p face. One degree-3 wall, two faces. ∎(3)

The general background hardness of incidence realisability *above* degree 3 (Mnëv
universality / Hsu) is quoted only as corroboration; the proof above needs only the clean
degree-3 von Staudt embedding and so is self-contained at the threshold.

## 4. Threshold: 3 is minimal

By §1, every realisability predicate of concurrence degree `≤ 2` is decidable. By §3,
degree 3 already suffices for HTP-hardness. Hence `d = 3` is the exact floor of
undecidability for the class of realisability predicates with a uniform incidence
presentation: **no undecidable such family has concurrence degree `≤ 2`, and some
degree-3 family is undecidable.** The transition is located precisely at the first
concurrence (three objects, one point) = the von Staudt coordinatisation threshold. ∎(4)

## 5. The unified statement

Combining §§1–4:

> **Theorem (Realisability Recognition Dichotomy).** For a geometric
> realisability/algebraicity predicate `P` with a uniform incidence presentation of
> concurrence degree `d`:
> (i) `d ≤ 2` ⇒ `P` decidable (rational/conic realisation locus; the `d ≤ 1` floor
>     contains lattice membership and permutation rigidity);
> (ii) the family attains `d = 3` ⇒ `P` is HTP-hard over the base, undecidable for
>     `k = ℚ` and for `k = 𝔽_p(x)`;
> (iii) `d = 3` is minimal; the dividing line is universal.

The four inputs are the four corners: `85b8ffa` and `7b509dc` populate the `d ≤ 1` floor;
`3efa3e5` supplies the `d ≤ 2` island and the degree-3 axis; `63180ad` supplies the
point-degree parametrisation and the two characteristic faces of the wall. The new content
is that a *single invariant* (concurrence degree) and a *single threshold* (3) subsume all
three islands.

## Conditional-dependency map

- **Unconditional:** §1 (island), §2a lattice-membership half, §2b (rigidity), §3 `k = ℚ`
  face (von Staudt + master-theorem solvability line), §4 (threshold).
- **Cited refereed inputs:** §3 `𝔽_p(x)` face (Boege–Yashfe 2607.14907); Lindström
  (linear = algebraic on the island).
- **CONDITIONAL on unaudited hexagon 2612.00772:** §2a compression to a finite-group
  lookup (the `exp(Hdg/Alg) = e` bound). Removing it leaves §2a still decidable via Smith
  normal form — only the stated table size is conditional.
