# Triple-point slicewise realisability — proofs

Informal mathematics, self-checked once, not independently audited. Models and notation
as in the companion package `ConcurrenceTwoStratumFieldFreeAndFeasible`: incidence model
(prescribed lines, exact incidences, injective) and matroid model (simple rank-3 matroid,
lines = flats with `≥ 3` points, exact collinearity). For a point `p`, `d(p)` is the number
of lines through it; `T = {p : d(p) ≥ 3}` and `τ = |T|` (the number of concurrence points).
`REAL_K` is realisability over the field `K`; `REAL_K^{≤k}` its restriction to `τ ≤ k`.

## 1. Structure of an instance relative to `T`

Fix an instance with `τ = k`. Each line `ℓ` has an *attachment* `ℓ ∩ T`:

- **determined** if `|ℓ ∩ T| ≥ 2` (the line is the span of two of its `T`-points);
- **pencil** if `ℓ ∩ T = {t}` (a free line through `t`);
- **free** if `ℓ ∩ T = ∅`.

Each point `p ∉ T` has `d(p) ≤ 2` and is: the intersection of its two lines (`d = 2`), a free
point of its line (`d = 1`), or free (`d = 0`).

Let `C ⊆ (P²)^T` be the closed set of maps `c : T → P²` such that, for every line with
`|ℓ ∩ T| ≥ 3`, the points `c(ℓ ∩ T)` are collinear. `C` depends only on the
*`T`-pattern* `σ` = the set system `{ℓ ∩ T : |ℓ ∩ T| ≥ 3}` on `T`. For fixed `k` there are
finitely many `σ`.

**The tower.** Over `c ∈ C` with the `T`-points distinct, let `F_c` be: (lines) for each
determined line the span of two of its `T`-points (a point); for each pencil line a `P¹`
(the pencil through `c(t)`); for each free line a `P²`; restricted to the open set where
the lines are pairwise distinct; then (points) each `d = 2` point is the intersection of its
two lines (a point), each `d = 1` point ranges over its line (`P¹`), each `d = 0` point over
`P²`. `F_c` is an iterated bundle with fibres `P⁰, P¹, P²`, hence irreducible, and it is
`K`-rational whenever `c ∈ C(K)` (all centres and lines are `K`-rational). Its total space
`E → C°` (`C°` = distinct `T`-points) is a composite of Zariski-locally trivial bundles with
smooth irreducible fibres, so the projection is open.

Every realisation of the instance is a point of `E(K)`: the lines and points are as
prescribed by construction, and conversely a point of `E(K)` is a realisation iff a finite
list of **open conditions** holds:

- distinctness of two points, distinctness of two lines (and nonvanishing of the vectors);
- non-incidence of a point and a line not incident in the instance;
- (matroid model only) non-collinearity of a triple not contained in a line;
- the collinearities forced in `C` are the only closed conditions; the incidence of a
  `T`-point with a line is built into `C` and the attachment.

Each open condition `g` involves at most three points and the at most six lines that
define them, so it is a polynomial in `c` and in the fibre coordinates of at most nine
objects.

**Lemma 1 (local type).** For an open condition `g`, the set
`W_g = {c ∈ C° : g|_{F_c} ≢ 0}` is open in `C°` and depends only on the *local type* of `g`:
the incidence pattern among the (≤ 9) objects involved, which of them coincide, and their
attachments as subsets of `T`. For fixed `k` there are finitely many local types.

*Proof.* `g` depends only on the coordinates of the involved objects, which are functions of
`c` and of their own fibre coordinates; the fibre is a product in which the other factors
do not occur. `g|_{F_c} ≢ 0` iff some coefficient of `g` as a polynomial in those fibre
coordinates is nonzero at `c` — an open condition determined by the local type. The number
of local types is bounded by a function of `k` (≤ 9 objects, each attachment a subset of the
`k`-set `T`, finitely many coincidence/incidence patterns). ∎

**Lemma 2 (reduction to the `T`-configuration).** Let `K` be infinite. The instance is
realisable over `K` iff `C(K) ∩ W ≠ ∅`, where `W = ⋂_g W_g` over all open conditions `g`
of the instance.

*Proof.* A realisation lies over some `c ∈ C(K)` with `g|_{F_c} ≢ 0` for all `g`. Conversely
if `c ∈ C(K) ∩ W`, then `U_c = F_c ∩ {all g ≠ 0}` is a finite intersection of nonempty
Zariski-open subsets of the irreducible `F_c`, hence a nonempty open subset of a
`K`-rational variety, hence has a `K`-point since `K` is infinite. ∎

So the instance is determined, as far as realisability over `K` goes, by the pair
`(σ, S)`, where `S` is the *set* of local types occurring. For fixed `k` the set of
possible pairs is finite.

## 2. Theorem A (slicewise first-order definability)

> **Theorem A.** For every infinite field `K` and every `k`, the problem `REAL_K^{≤k}`
> (incidence or matroid model) is defined by a first-order sentence `φ_{k,K}` over
> incidence structures, hence lies in DLOGTIME-uniform `AC⁰`; in particular it is decidable
> in time `O((n + m)³ · poly(k))` given the finite table `Tab_{k,K}` of answers on pairs
> `(σ, S)`.

*Proof.* By Lemma 2, `REAL_K` on `τ ≤ k` is a function of `(σ, S)`. "`τ ≤ k`", "the
`T`-pattern is `σ`" and "local type `s` occurs" are first-order properties of the incidence
structure (quantify over at most `k` points of degree `≥ 3` and at most nine further
objects). `φ_{k,K}` is the finite disjunction, over the pairs `(σ, S)` with answer "yes" in
the table, of the conjunction "pattern `σ`, exactly the types in `S` occur". For the
running time: compute degrees and `T`, the attachments, and enumerate the `O((n+m)³)`
tuples of at most three points (or a point and a line, or two lines) that index open
conditions; the local type of each is computed in `poly(k)`. ∎

**Remark (maximal concurrence degree is irrelevant).** The slice `τ = 1` contains
configurations with one point on arbitrarily many lines; they are all decided by
`φ_{1,K}`. Hardness is not created by a high concurrence degree, only by many concurrence
points.

## 3. Theorem B (uniformity: where the arithmetic lives)

> **Theorem B.** (i) For `K = ℝ` or `K` algebraically closed of characteristic 0 (and more
> generally any infinite `K` with decidable existential theory), the map `k ↦ Tab_{k,K}` is
> computable; so `REAL_K` is **fixed-parameter tractable** in `τ`, in time
> `f(k) + O((n+m)³ poly(k))`. This holds although `REAL_ℝ` is `∃ℝ`-complete.
> (ii) For `K = ℚ`: `k ↦ Tab_{k,ℚ}` is computable **iff** `H10(ℚ)` is decidable. Since
> `H10(ℚ)` is undecidable (`ℤ` is Diophantine in `ℚ`, Bhargava–Burungale, arXiv:2611.16130),
> the tables over `ℚ` are **not** uniformly computable: rational realisability is slicewise
> `AC⁰` in `τ` but the slices are not uniformly computable (non-uniform fixed-parameter tractability that is not
> fixed-parameter tractability in the computable sense).
> (iii) (No finite hardness kernel.) There is no `k` for which rational realisability with
> at most `k` concurrence points is undecidable. Every computable many-one reduction from
> `H10(ℚ)` (or from any undecidable problem) to `REAL_ℚ` has unbounded `τ` on every
> undecidable subfamily of its domain.

*Proof.* (i) The table entry for `(σ, S)` is the existential sentence
"`∃c ∈ C_σ(K) ∩ W_S`" with integer coefficients, effectively written down from `(σ, S)`;
decide it in the existential theory of `K` (Tarski for `ℝ`; elimination for algebraically
closed fields). `REAL_ℝ` is `∃ℝ`-complete by Mnëv's universality theorem and Shor's
normal form (see also Kim–de Mesmay–Miltzow, arXiv:2301.03221).

(ii) If `H10(ℚ)` is decidable then the existential theory of `ℚ` is decidable (`x ≠ 0` iff
`∃y xy = 1`), and the entries are existential sentences over `ℚ`. Conversely, if the tables
are computable then `REAL_ℚ` is decidable (compute `τ` of the input and look it up), and by
Sturmfels' theorem (Bull. AMS 17 (1987)) rational realisability of rank-3 matroids decides
`H10(ℚ)`. For the incidence model, a matroid `M` is realisable iff the incidence structure
whose lines are *all* rank-2 flats of `M` (including two-point lines) is realisable — the
exact non-incidences of the two-point lines enforce non-collinearity — so the incidence
model is equally hard.

(iii) Each slice is decidable by Theorem A. If a computable reduction `r` mapped an
undecidable set `D` into `τ ≤ k`, then `D` would be decided by `φ_{k,ℚ} ∘ r`. ∎

**Comparison.** For Diophantine equations the number of unknowns has a finite hardness
kernel: `H10(ℤ)` restricted to 11 unknowns is undecidable (Sun Zhi-Wei, refining
Matiyasevich–Robinson). For configurations, the analogous resource — the number of
concurrence points — has none: every bounded slice is first-order, because bounding `τ`
bounds simultaneously the number of variables and the degree of the residual arithmetic
(finitely many `σ`), whereas bounding unknowns leaves the degree free.

## 4. Theorem C (the first slices)

> **Theorem C.** Let `K` be infinite.
> (i) For `τ ≤ 6` the answer depends only on `char K` and is computable: realisable over
>     `K` iff `C°_σ ∩ W_S` is nonempty over an algebraic closure.
> (ii) At `τ = 7` the answer depends on the characteristic: the Fano configuration
>     (7 points, 7 lines, every point on 3 lines) is realisable iff `char K = 2`.
> (iii) At `τ = 8` the answer depends on the arithmetic of `K` beyond the characteristic:
>     the Möbius–Kantor configuration `8_3` is realisable over `K` iff `x² − x + 1` has a
>     root in `K` (for `char K ≠ 3`); so it is realisable over `ℂ` and `ℚ(√−3)` but not over
>     `ℚ` or `ℝ`.

*Proof.* (i) With at most six `T`-points, a `T`-point on three distinct `T`-lines (lines with
`≥ 3` `T`-points) would need `1 + 3·2 = 7` `T`-points, since distinct lines through it share
no other point. So in the `T`-pattern every point is on `≤ 2` lines, and the open part of
`C_σ` where the `T`-lines are distinct is parametrised exactly as in the companion package
(choose the `T`-lines, then the `T`-points): it is an open subset of a `K`-rational tower,
so its `K`-points are Zariski-dense. Hence `C_σ(K) ∩ W_S ≠ ∅` iff `C°_σ ∩ W_S` is
nonempty over `K̄`; both are defined over the prime field, so the answer depends only on the
characteristic and is decided by elimination. (ii), (iii) are classical (Fano: the three
diagonal points of a complete quadrangle are collinear iff `char = 2`; Möbius–Kantor: the
standard coordinatisation forces `x² − x + 1 = 0`; see Grünbaum, *Configurations of Points
and Lines*). ∎

So the arithmetic of the base field first enters the realisability problem at no more than
eight concurrence points (eight for arithmetic beyond the characteristic, seven for the
characteristic), and is absent at six or fewer.

## 5. Proposition D (the peelable stratum is identity testing)

Call an element (point or line) *peelable* if it has at most two incidences in the
current structure; removing peelable elements repeatedly leaves a unique **3-core**
(every remaining point on `≥ 3` remaining lines and every remaining line through `≥ 3`
remaining points). The `τ = 0` stratum and the class of ruler constructions from free
data have empty 3-core.

> **Proposition D.** For configurations (incidence or matroid model) with empty 3-core,
> realisability over a field `K` of characteristic 0 does not depend on `K`, and is in
> `RP`: it reduces in polynomial time to the non-vanishing of polynomially many
> arithmetic circuits over `ℤ` (and its complement, "some condition vanishes
> identically", is a disjunction of polynomial-identity-testing instances).

*Proof.* Reverse the peeling order to get a construction order in which every element has
at most two incidences with earlier ones. Construct with free vectors: a line through two
earlier points is their cross product, a point on two earlier lines is their cross product,
a point on one earlier line `ℓ` is `ℓ × u` with `u` a free vector, a line through one
earlier point `p` is `p × u`, and free elements are free vectors. This realises every
prescribed incidence identically, and every realisation arises for some choice of the free
vectors. The open conditions (distinctness: `x × y ≠ 0`; non-incidence: `p·ℓ ≠ 0`;
non-collinearity: `det ≠ 0`; nonzero vectors) are coordinates of polynomial-size
arithmetic circuits. The instance is realisable over an infinite `K` of characteristic 0
iff every condition is a nonzero polynomial (pick one nonzero coordinate per vector
condition; a product of nonzero polynomials is nonzero, and an infinite field contains a
non-root). Polynomial identity testing for circuits is in `coRP` (Schwartz–Zippel with
evaluation modulo random primes, Ibarra–Moran), so "every condition is nonzero" is in
`RP`: evaluate all circuits at one random point modulo a random prime and accept iff all
values are nonzero; a non-realisable instance has an identically vanishing condition and is
never accepted. Whether the peelable stratum is also hard for identity testing is left
open (the obstacle is that ruler constructions require auxiliary points to stay distinct,
which identically-coinciding intermediate gates violate). ∎

Hence the arithmetic of `K` can only enter through a nonempty 3-core, and (Theorem B(iii))
only through 3-cores with unboundedly many points.

## 6. Relation to the base packages

The base theorem places `MT_{=3}` (some point on three lines) at the `H10`-hard wall. The
refinement here: the hardness of `MT_{≥3}` is carried entirely by the **number** of
concurrence points and by a nonempty 3-core; every fixed number of concurrence points gives
a first-order (hence `AC⁰`) slice over every infinite field; over `ℝ` and `ℂ` the problem
is fixed-parameter tractable in that number; over `ℚ` the slices are uniformly computable
exactly when `H10(ℚ)` is decidable, hence (Bhargava–Burungale) they are not. Undecidability
over `ℚ` lives only "at τ = ∞".

## 7. Dependency map

- Unconditional: Lemmas 1–2, Theorems A, B(i), B(ii), B(iii), C, Proposition D.
- B(ii) is proved as an equivalence with the decidability of `H10(ℚ)`; the conclusion that
  the tables over `ℚ` are not uniformly computable, and that rational realisability is
  undecidable, uses that `H10(ℚ)` is undecidable, which holds by Bhargava–Burungale.
- Cited: Sturmfels (1987) rational realisability ≡ `H10(ℚ)`; Bhargava–Burungale
  (arXiv:2611.16130) `ℤ` is Diophantine in `ℚ`, so `H10(ℚ)` is undecidable; Mnëv (1988), Shor (1991) for
  `∃ℝ`-completeness; Lee–Vakil (Mnëv–Sturmfels universality over `ℤ`) as background for general fields;
  Sun (11 unknowns); Grünbaum for Fano and Möbius–Kantor;
  Nazir–Yoshinaga (arXiv:1009.0202) for inductively connected arrangements (realisation
  spaces of such ruler-type constructions are connected).
