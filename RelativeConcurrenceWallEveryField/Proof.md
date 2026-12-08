# Relative concurrence wall — proofs

Informal, not independently audited. Notation as in README. The faithful realisation of a
scheme `S` is written as a system: vectors `x_p`, covectors `y_ℓ`, bilinear equations
`⟨x_p, y_ℓ⟩ = 0` for incidences, and inequations for non-incidences and distinctness.

## 1. Relative concurrence theorem (#1)

**Upper bound, every field.** Faithful realisability of `S` is an existential sentence
`φ_S` with integer coefficients:

- incidences are bilinear equations;
- non-incidences are inequations;
- "nonzero vector" and "distinct directions" say that some minor of a matrix is nonzero, a
  finite disjunction of inequations.

Disjunctions and inequations are existential by the Rabinowitsch trick:
`u_1 ≠ 0 ∨ … ∨ u_m ≠ 0 ⟺ ∃w Σ u_i w_i = 1`. Hence `Real(K) ≤_m Th_∃⁰(K)` for every field
`K`.

**Lower bound, infinite fields.** BoundedDegreeConcurrenceUniversality, Theorem 1, gives a
`K`-independent map `F ↦ S_F` with `D(S_F) ≤ 4` and `S_F ∈ Real(K) ⟺ F` solvable in `K`.
Every sentence of `Th_∃⁰(K)` is effectively equivalent, uniformly in `K`, to the
solvability of one finite system `F` over ℤ. Hence
`Th_∃⁰(K) ≤_m Real_{≤4}(K) ≤ Real(K) ≤_m Th_∃⁰(K)`.

**Degree at most 2.** By `3efa3e5`, Theorem 1, over any infinite field a scheme of degree
at most 2 is realisable exactly when no two points share two lines. The test does not
depend on `K`.

**Finite fields.** `P²(F_q)` is finite, so every `Real_{≤d}(F_q)` is decidable by search.
For degree at most 2, consider the generic-choice proof of `3efa3e5`. The covectors must
avoid finitely many explicit hypersurfaces, each a nonzero polynomial over ℤ with
coefficients `±1`, hence nonzero modulo every `p`. So their product `Δ_S` is nonzero over
every `F_p`. By Schwartz–Zippel, a point with `Δ_S ≠ 0` exists over `F_q` once
`q > deg Δ_S =: q_0(S)`. ∎

## 2. Domains (#2)

Let `R` be a domain with `K = Frac R`.

- A realisation over `R` is in particular one over `K`.
- Conversely, given a realisation over `K`, multiply each `x_p` and each `y_ℓ` by a common
  denominator. Every equation and inequation is homogeneous in each vector separately, so
  nothing changes, and the result is a realisation over `R`. ∎

Realisability is a projective notion and only sees fraction fields. This is why, for
example, the wall over ℤ is H10(ℚ), which is undecidable (Σ⁰₁-complete) by
Bhargava–Burungale (arXiv:2611.16130). By contrast, the first-order theory of `ℤ^tr` is
undecidable (J. Robinson), yet `Real(ℤ^tr) = Real(ℚ^tr)` is decidable (§4).

## 3. Existential classification (#3)

- (⇐) Suppose `Th_∃⁰(K) ⊆ Th_∃⁰(L)` and `S ∈ Real_{≤4}(K)`. Then `φ_S ∈ Th_∃⁰(K)`, hence
  `φ_S ∈ Th_∃⁰(L)`, so `S ∈ Real(L)`.
- (⇒) Let `ψ ∈ Th_∃⁰(K)` and let `F_ψ` be its system. Then `S_{F_ψ} ∈ Real_{≤4}(K)`. By
  hypothesis `S_{F_ψ} ∈ Real_{≤4}(L)`, so `F_ψ` is solvable in `L` and `ψ ∈ Th_∃⁰(L)`.

Both directions use that the map `F ↦ S_F` is the same for `K` and `L`. ∎

## 4. Fields with no wall (#4)

By #1, it suffices that `Th_∃⁰(K)` is decidable.

- **Algebraically closed fields.** `ACF_p` is complete and decidable (Tarski, Chevalley).
- **Fields containing an algebraically closed field `k`.** `ACF` is model complete, so
  `k ≼ L̄`. An existential sentence true in `L` is true in `L̄ ⊇ L`, hence in `k`; the
  converse holds because `L ⊇ k`. So `Th_∃⁰(L) = Th_∃⁰(k)` is decidable. Examples: `ℂ(t)`,
  `ℂ((t))`, `ℂ(t_1, …, t_m)`.
- **Real closed fields** (Tarski), and **formally real fields `L` containing a real closed
  `k`**. Here `L` embeds in a real closure `L^{rc}`, and `k ≼ L^{rc}` by model completeness
  of RCF. Example: `ℝ(t)`.
- **`ℚ_p` and its finite extensions.** Ax–Kochen and Ershov.
- **`F_q((t))`.** Anscombe–Fehm (2016) prove that the existential theory of `F_q((t))` in
  the language of rings, with no constant for `t`, is decidable. This is unconditional; it
  needs no resolution of singularities.
- **`ℚ^tr`.** Fried–Haran–Völklein (1994) prove that the full theory `Th(ℚ^tr)` is
  decidable, and so is `Th(ℚ^tr(i))`, a finite extension interpreted in it.

Combining with §2 gives `ℤ^tr`, `F_q[[t]]` and `ℂ[t]`. ∎

## 5. Where the wall is undecidable and where it is open (#5)

**Lemma 5.1.** Let `K` be a number field, or an algebraic extension of ℚ that is Galois
over ℚ. Then H10(K) with coefficients in `K` is many-one equivalent to `Th_∃⁰(K)`.

*Proof.* One direction is trivial. For the other, take a system `f(ᾱ, X) = 0` with
coefficients `ᾱ` in `K`, and let `α` generate `ℚ(ᾱ)`, with minimal polynomial `m` over ℚ.
Then `f` is solvable in `K` if and only if the integer sentence
`∃y ∃X (m(y) = 0 ∧ f'(y, X) = 0)` holds in `K`, where `f'` writes `ᾱ` as polynomials in `y`.

- (⇒) Take `y = α`.
- (⇐) Let `β ∈ K` be a root of `m`, so `β = σ(α)` for an embedding
  `σ : ℚ(α) → K`. Extend `σ` to an automorphism of `K`:
  - *number field:* any self-embedding of `K` over ℚ is onto, by dimension;
  - *Galois case:* `K/ℚ` is normal.

  Then `X ↦ σ⁻¹X` turns a solution for `β` into a solution for `α`. ∎

Combine with #1:

- **ℚ.** By Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv:2611.16130), `Th_∃⁰(ℚ)` is
  Σ⁰₁-complete. Hence `Real_{≤4}(ℚ)` is undecidable, Σ⁰₁-complete.
- **Totally real number fields `K`.** The totally-real form of that theorem, as recorded in
  TotallyRealUniformDiophantineAndTheMasterTheorem `e66b2d4`, defines ℤ in `K` by an
  integer-coefficient system. Hence `Real_{≤4}(K)` is undecidable, Σ⁰₁-complete.
- **ℚ^ab, ℚ^{ab,+}, general number fields.** The wall is equivalent to H10 there, which is
  open.
- **`F_p(t)`.** The wall is `Th_∃⁰(F_p(t))`. Pheidas and Videla use `t` as a constant, so
  their undecidability does not transfer. We know of no decision of the parameter-free
  problem.

## 6. Characteristic sets (#6)

**Every scheme has a characteristic set of the stated form.** Let `S` be a scheme. If `S`
is realisable over a field of characteristic `p`, it is realisable over that field's
algebraic closure, hence `ACF_p ⊨ φ_S`. The converse is immediate. By the Lefschetz
principle (compactness), `ACF_0 ⊨ φ_S` holds exactly when `ACF_p ⊨ φ_S` for all
sufficiently large `p`. So the set of characteristics is either a finite set of primes
(when `0` is not in it) or a cofinite set of primes together with `0`.

**Every such set occurs at degree 4.**

- *Finite set `P` of primes.* Use `F = {N}` with `N = ∏_{p∈P} p`. It is solvable in an
  infinite `K` exactly when `char K ∈ P`.
- *Cofinite set: all characteristics except a finite set `P` of primes.* Use
  `F = {N·x − 1}`, solvable exactly when `char K ∉ P`.

Apply BoundedDegreeConcurrenceUniversality, Theorem 1. ∎

## 7. Corrections (#7)

**(a) `aa09927`.** Its decidable tier over `F_q((t))` was made conditional on `EmbRes_p`
via Denef–Schoutens, which concerns the existential theory **with** `t`. Incidence
realisability is parameter-free (§1), so Anscombe–Fehm decides it unconditionally, at every
point-degree. The claim that resolution "buys exactly degree 2" conflates two problems:

- the parameter-free problem, decidable at all degrees with no hypothesis;
- the master theorem with coefficients, conditional, with no link to point-degree.

**(b) `d869ea2`.** Its pivot `IFU(ℚ^tr)` asserts a finite integer system defining ℤ in the
field `ℚ^tr`. That would make H10(ℚ^tr) Σ⁰₁-hard, contradicting the decidability of
`Th(ℚ^tr)` (Fried–Haran–Völklein). So `IFU(ℚ^tr)` is false, and Theorem 1 of `d869ea2` is
vacuous. For every subfield `F` with `ℚ ⊆ F ⊆ ℚ^tr`, `IFU(F)` is still not refuted by this
argument, because decidability does not pass to subfields. So `ℚ^{ab,+}` remains open, and
the field-level open middle becomes `{ℚ^{ab,+}, ℚ^ab}`. At the ring level, `ℤ^tr` has an
undecidable first-order theory (J. Robinson). Existential H10(ℤ^tr) is not settled here.
