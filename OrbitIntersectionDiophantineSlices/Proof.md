# Orbit-intersection Diophantine slices and a fixed-geometry source for Hilbert's Tenth Problem

*Written proof, self-checked once, not independently audited.*

## 0. Setup and the cited input

Fix a field `k` (we take `k` a number field unless stated otherwise). Let `X ⊆ A^d` be an
affine variety over `k` and `φ : X → X` a morphism given in coordinates by polynomials of
degree `≤ D`. For subvarieties `Y, Z ⊆ X` write

        S(Y,Z) = { n ∈ ℕ : φ^n(Y) ∩ Z ≠ ∅ }.

**Cited input (Bell, arXiv:2610.22123, "An undecidable problem in dynamics").**
There is a *fixed* ambient variety `X` and *fixed* morphism `φ` together with a computable
assignment `e ↦ (Y_e, Z_e)` of pairs of subvarieties such that the family `{ S(Y_e, Z_e) }_e`
is undecidable; concretely the construction (extending Lee–Nam) encodes recursively enumerable
sets into orbit-intersection sets with the geometry `(X, φ)` held fixed and only the subvariety
data varying. We use this as a black box and build the Diophantine/Manin crossover ourselves.

Throughout, "the undecidability lives in `(Y,Z)`" is exactly the content of *fixed* `(X, φ)`.

## 1. Each fixed-time slice is a Diophantine system (Lemma 1)

**Lemma 1 (per-slice existential form).**
For every fixed `n ∈ ℕ`,
`n ∈ S(Y,Z)` iff the system

        y ∈ Y,     φ^n(y) ∈ Z                                   (∗)

is solvable in `y` over `k̄` (equivalently over the field of definition of `Y, Z`). Writing the
orbit as a straight-line program

        y_0 = y,     y_{i+1} = φ(y_i)   (i = 0, …, n−1),     y_n ∈ Z,

the slice is an existential system in `nd` coordinate variables with: the defining equations of
`Y` on `y_0`; for each `i`, the `d` degree-`≤D` equations `y_{i+1} = φ(y_i)`; and the defining
equations of `Z` on `y_n`. Its total size is `O(n·(size of φ, Y, Z))`, i.e. **polynomial in n**,
even though `φ^n` written out has degree `D^n`.

*Proof.* `φ^n(Y) ∩ Z ≠ ∅` means there is a point `w` of `X` lying in both `φ^n(Y)` and `Z`;
`w ∈ φ^n(Y)` means `w = φ^n(y)` for some `y ∈ Y`. Substituting `w` and introducing the
intermediate orbit points `y_1,…,y_n` as auxiliary existentially-quantified variables converts
the `D^n`-degree condition `φ^n(y) ∈ Z` into `n` coupled degree-`≤D` blocks, a standard
straight-line encoding; the systems are equivalent because the auxiliary equations force
`y_i = φ^i(y)`. ∎

**Remark (intersection ≠ emptiness).** Lemma 1 is about membership `n ∈ S` for a *given* `n`.
Bell's hardness may be read either as the membership relation `{(e,n) : n ∈ S(Y_e,Z_e)}` or as
the emptiness relation `{e : S(Y_e,Z_e) ≠ ∅}`; the latter adds one existential quantifier over
`n`. Both are consumed below.

## 2. A fixed-geometry source of Hilbert's Tenth Problem (Prop 2)

**Proposition 2.** With `(X, φ)` as in the cited input and `e ↦ (Y_e, Z_e)` computable:

(a) The two-parameter relation `R = { (e, n) : n ∈ S(Y_e, Z_e) }` is recursively enumerable and
    undecidable, and by Lemma 1 it is defined by a *single uniform* existential formula
    `∃ y_0 … y_n  Φ(e, n; y_•)` over `k`, in which the dynamics `φ` enters only as fixed,
    program-free scaffolding (the `n` identical blocks `y_{i+1} = φ(y_i)`). The r.e. program is
    carried entirely by the subvariety data `(Y_e, Z_e)`.

(b) Consequently the system (∗) is a **fixed-geometry presentation of Hilbert's Tenth Problem
    over `k`**: there is no algorithm deciding solvability of (∗) over `k` as `(e,n)` range,
    yet every instance is cut out inside the one total space `X × X` by equations whose only
    non-uniform part is the `(Y_e,Z_e)` data. Taking projective closures `V_{e,n} ⊆ X̄ × X̄`,
    each slice is a projective `k`-scheme whose `k`-solvability is undecidable.

*Proof.* (a) r.e.: enumerate `(e,n)` and search for a solution of the finite system (∗) over `k`;
undecidability and r.e.-completeness are the cited input (projected through Lemma 1, which is a
computable equivalence, so the arithmetical degree is preserved). Uniformity of `Φ` is Lemma 1:
the only parts depending on the instance are the equations of `Y_e, Z_e` (data) and the repetition
count `n`; `φ` is literally the same polynomial map in every block. (b) is (a) read as a scheme
family; projective closure does not change solvability of the affine system because an affine
solution is a point of the closure not at infinity, and the undecidability of the affine family
transfers. ∎

**Corollary 2.1 (consumption by the master theorem).** The project's master theorem reduces
solvability of projective schemes over all number fields to Hilbert's Tenth Problem over those
fields. Proposition 2(b) supplies such a family *geometrically and uniformly* from one fixed map,
so the master theorem's input hypothesis is witnessed by a single dynamical system rather than by
an external Diophantine oracle: the "program" has been absorbed into the choice of `(Y,Z)` inside
a fixed `(X,φ)`.

## 3. The linear boundary is sharp (Prop 3)

**Proposition 3 (Skolem–Mahler–Lech tameness of the linear case).**
If `φ` is affine-linear and `Y = {y}` a point with `Z` a linear subvariety, then

        S({y}, Z) = { n : φ^n(y) ∈ Z }

is a finite union of a finite set and finitely many infinite arithmetic progressions; in
particular it is eventually periodic, hence its membership problem is decidable and its structure
is explicitly describable.

*Proof.* `φ^n(y)` is the value at time `n` of a linear recurrence sequence (the coordinatewise
orbit of an affine-linear map is a `ℂ`-linear recurrence after homogenising), and `φ^n(y) ∈ Z`
is the vanishing of finitely many linear forms in the orbit, i.e. the simultaneous zero set of
finitely many linear recurrence sequences. By the Skolem–Mahler–Lech theorem each such zero set
is a finite union of arithmetic progressions; a finite intersection of finite-unions-of-
progressions is again eventually periodic. ∎

**Interpretation.** Proposition 3 shows Bell's undecidability *cannot* come from the
`n`-dependence of a linear map: that direction is SML-tame. The hardness in Lemma 1 is carried
by the **compositional degree growth** of a nonlinear `φ` — the slice (∗) at time `n` has
intrinsic degree `D^n` even though its straight-line size is `O(n)`. Thus the escalating resource
is Diophantine degree/height along the orbit, not quantifier count over `n`. This isolates
*where* a fixed system must be nonlinear to be universal.

## 4. Structural analogy with fixed-shape encodings (remark, not a theorem)

The signature of Proposition 2 — fixed scaffolding, data-carried program — is the same pattern as
this project's fixed-shape Diophantine encodings (a fixed number of product/recurrence blocks,
varying coefficients). Here the "shape" is the pair `(X, φ)` and the "coefficients" are the
subvarieties `(Y_e, Z_e)`. We record this as a structural parallel only; we do not claim a formal
reduction between the orbit family and any particular three-product normal form.

## 5. Status and open questions

- **Proved here:** Lemma 1 (slices are uniform existential systems, `O(n)` size), Proposition 2
  (fixed-geometry r.e.-complete Diophantine family and its projective-scheme form), Corollary 2.1
  (master-theorem consumption), Proposition 3 (SML tameness of the linear case).
- **Cited, not reproved:** the r.e.-completeness/undecidability of `S(Y_e,Z_e)` for fixed `(X,φ)`
  (Bell, arXiv:2610.22123); the Skolem–Mahler–Lech theorem; the project master theorem.
- **No AI-generated (unaudited) input is used.**

**Open questions.**
1. Can the degree-`D^n` slice be compressed so that a *single* fixed projective scheme over a
   one-dimensional base (with `n` the base coordinate) realises the whole family? This would turn
   the family into one geometric object and sharpen Corollary 2.1.
2. Over which number fields `k` is the fixed `(X,φ)` of Bell already definable, so that the
   master theorem applies without base change?
3. Minimal `(dim X, deg φ)` for the fixed universal system, given Proposition 3 forces
   nonlinearity — a dynamical analogue of unknown-count/degree records for Hilbert's Tenth Problem.
