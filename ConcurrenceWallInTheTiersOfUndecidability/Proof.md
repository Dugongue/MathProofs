# The concurrence wall in the tiers of undecidability — proofs

Informal mathematics, self-checked once, not independently audited. Notation (incidence
systems, weak realisation, point-degree `Δ`, total von Staudt gadgets) from
InfiniteConcurrenceAnalyticalHierarchy `fd386c0`. "Fragment" and the five axes (ladder above
`Σ₁`, below `0′`, source, uniform versus fixed shape, thresholds) are those of
FineGrainedUndecidabilityIIGenuinePartitions `09a6809` with the published corrections of
that series (in particular: "11 unknowns and degree 4" is not a known shape; the
universal-system unknown counts over `ℤ` are Sun's, 9 or 11 depending on the version; over
pseudo-finite fields `H10 ≡_T X` with no interpretation of `ℤ`).

For a field `k` write `Real_k` for the set of finite incidence systems realisable over `k`,
`Real_k^{≤n}` for those with at most `n` symbols, and `Real_k^{Δ≤2}`, `Real_k^{Δ≥3}` for the
two strata.

## 1. Transparency

**Theorem 1.1 (filtered equivalence).** For every field `k` there are computable maps, not
depending on `k`,

```
γ : systems S ↦ existential sentences φ_S,     κ : polynomial systems f ↦ incidence systems C_f
```

with `S ∈ Real_k ⟺ k ⊨ φ_S` and `f solvable in k ⟺ C_f ∈ Real_k`, such that
(i) `|S| ≤ n` implies `φ_S` has at most `c·n` unknowns and degree `≤ 3`;
(ii) if `f` has `v` unknowns and degree `≤ d` (and coefficient height `≤ h`), then `|C_f|` is
bounded by a computable function of `(v, d, h)`;
(iii) every `C_f` has `Δ ≥ 3`.
In particular `Real_k^{Δ≥3} ≡_m Real_k ≡_m H10(k)` (positive-existential equations with
integer coefficients) for every field.

*Proof.* `γ`: homogeneous coordinates, incidences as bilinear equations, non-vanishing of
coordinate vectors and separations by an inverse witness of a linear form, a cross-product
coordinate or a dot product: `O(n)` unknowns, degree `≤ 3`. `κ`: flatten `f` into
`O(size of f)` equations `x = y + z`, `x = yz`, `x = 1`; one frame; one point on the frame line
per unknown; one addition or multiplication gadget per equation (Lemmas 1.1, 1.2 of `fd386c0`,
total over every field, including finite fields). Each gadget's auxiliary point lies on three
required lines, so `Δ ≥ 3`. ∎

(This is the uniform form of the von Staudt / Sturmfels equivalence. The equivalence of
degree-3 realisability with `H10(k)` for every field is also the subject of a companion
package of this round; what is used here is the size control (i)–(ii).)

**Corollary 1.2 (concurrence degree is a presentation invariant, not a set invariant).** For
every field `k`, `Real_k^{Δ≥3}` occupies on each of the five axes exactly the position of
`H10(k)`:
- *degree*: same Turing, many-one and (if `H10(k)` is creative) 1-degree; when `H10(k)` is
  1-complete, `Real_k^{Δ≥3}` is computably isomorphic to the halting set (Myhill), so as a set it
  carries no trace of geometry;
- *ladder*: `Σ⁰₁` for computable `k`;
- *uniformity*: `Real_k` is undecidable on some bounded-size piece `Real_k^{≤n}` iff `H10(k)` is
  undecidable on some bounded fragment (by (i)–(ii));
- *source*: whatever makes `H10(k)` undecidable (a model of `ℤ`, Galois data, residue field) is
  what makes the wall undecidable;
- *threshold*: see Theorem 3.1.

*Proof.* (i)–(ii) make `γ, κ` fragment-preserving reductions in both directions. ∎

## 2. Every c.e. degree is the height of a concurrence wall; soft walls exist

**Theorem 2.1.** (a) For every c.e. Turing degree `a` there is a computable field `K` with
`Real_K^{Δ≥3}` of degree `a` and `Real_K^{Δ≤2}` decidable. (b) For every computable field `K`,
`Real_K^{Δ≥3}` is c.e. and its degree is that of `H10(K)`; so the possible heights of the wall
over computable fields are exactly the c.e. degrees.

*Proof.* (b) Theorem 1.1; realisability over a computable field is c.e. (search for
coordinates). (a) HilbertTenthDegreesOfComputableFields `5f66670` gives a computable field `K`
with `H10(K)` of degree `a`; its construction is infinite (an algebraic extension of a prime
field or a PAC field), so Theorem 3.2 of `fd386c0` makes `Real_K^{Δ≤2}` decidable; Theorem 1.1
gives the degree of `Real_K^{Δ≥3}`. For `a = 0` take any field with decidable `H10`, e.g. `ℝ_alg`
or `ℚ̄`. ∎

**Theorem 2.2 (a soft wall).** There is a computable field `K` (the computable pseudo-finite
field `F_p^{(N_A)}` of UniformVersusFixedShapeHilbertTenth `df6a4ff`, with
`H10` 1-complete and every bounded fragment decidable) such that
(a) `Real_K^{Δ≥3}` is 1-complete;
(b) for each `n`, `Real_K^{≤n}` is decidable (non-uniformly in `n`);
(c) `K` interprets no copy of `ℤ` (simple theory, Galois source).
So at the concurrence wall over `K` every configuration of bounded size is decidable, yet the
union is as hard as the halting problem, and the hardness owes nothing to a model of arithmetic.

*Proof.* (a) `H10(K)` 1-complete and Theorem 1.1. (b) By Theorem 1.1(i), `Real_K^{≤n}` reduces to
the fragment of `H10(K)` with `≤ c·n` unknowns and degree `≤ 3`, decidable by the cited result.
(c) is the cited source result (pseudo-finite fields have simple theories; GaloisSources
`a996de0`). ∎

**Corollary 2.3.** The base census "the only road to undecidability is the von Staudt road"
(GenericityAndScopeBelowTheConcurrenceWall `c311205`) is right about *geometry* (concurrence is
needed: Theorem 3.1) but not about *arithmetic*: von Staudt supplies field operations, and
whether the resulting problem is undecidable, and why, is decided by the field. Over
pseudo-finite fields the wall is undecidable through Galois data, without integers.

**Remark 2.4 (uniform walls).** Over `ℤ`-modelling fields the wall is uniform: e.g. over `ℚ`,
where `ℤ` is Diophantine by Bhargava–Burungale (arXiv:2611.16130), a universal Diophantine system with a fixed number of unknowns (Sun) composed with the
Diophantine definition of `ℤ` and `κ` gives a fixed size bound `n_0` with `Real_ℚ^{≤n_0}`
undecidable. Explicit values of `n_0` are not computed here.

## 3. The threshold law

Write `δ(S) ∈ {≤2, ≥3}` for the concurrence degree of the base packages (`Δ ≤ 2` versus
`Δ ≥ 3`).

**Theorem 3.1.** Let `k` be a field and `θ(k)` the least concurrence degree at which `Real_k`
becomes undecidable (`∞` if never).
(a) If `k` is infinite: `θ(k) ∈ {3, ∞}`, and `θ(k) = 3` iff `H10(k)` is undecidable. In
particular `θ(ℚ) = 3`, since `H10(ℚ)` is undecidable by Bhargava–Burungale (arXiv:2611.16130).
(b) If `k` is finite: `θ(k) = ∞`.
(c) For periodic chains, `θ^per(k) ∈ {3, ∞}` for infinite `k`, and `θ^per(k) = 3` iff
`H10(k^ℕ, σ)` is undecidable: `θ^per(ℂ) = θ^per(F_q) = ∞`, `θ^per(ℝ) = θ^per(ℚ) = 3` with level
`Σ¹₁`. In particular `θ(ℝ) = ∞ < θ^per(ℝ) = 3`: over `ℝ` the wall exists only for infinite
configurations.

*Proof.* (a) `Δ ≤ 2` is decidable over infinite fields (finite case of `fd386c0`, Theorem 3.2),
and `Real_k^{Δ≥3} ≡_m H10(k)` by Theorem 1.1. (b) Finite search. (c) `fd386c0`, Theorems 2.1,
3.2 and 4.1. ∎

**Remark 3.2 (bounded point-degree).** In `κ` the frame point `U` lies on the line `n3` of
every addition gadget, so `Δ(C_f)` grows with `f`. Giving each gadget its own copy of the frame
line, with copies linked by perspectivities (`fd386c0`, Lemma 1.3), bounds `Δ` by an absolute
constant: each frame point then lies on its frame line, the line `M`, at most a fixed number of
transport lines and at most one gadget line, and each centre carries the three frame transport
lines and boundedly many value lines. When a copy receives values from two parents, the two
frame transports must both be perspectivities; this is arranged by choosing the new frame line
through two points of equal coordinate on the parent lines. We have not optimised the constant
and give this only as a sketch; whether `Δ = 3` exactly (every point on at most three required
lines) already carries `H10(k)` is left open (Q4). With exact `Δ`, the threshold law would read
`θ_Δ(k) ∈ {3, …, c, ∞}` with `θ_Δ = ∞` iff `H10(k)` decidable.

So the concurrence threshold is not a new axis: it is a two-valued instance of the threshold
axis (values `3` and `∞`), determined by the decidability of `H10` of the field (finite
configurations) or of the sequence ring (periodic configurations). Everything else about the
wall — its degree, its uniformity, its source, its level — is the corresponding coordinate of
`H10`.

## 4. Proof-theoretic axis

Combining with GodelianConfigurationsAtConcurrenceThree `f26e069`: the instance profile
`T ↦ {S : T ⊢ ¬Real_k(S)}` behaves as for `H10(k)` (InstanceProfilesOfUndecidableProblems
`c925d8f`: profiles collapse via effective inseparability once `H10(k)` is creative); the
distinctive configuration phenomenon is on the periodic side over `ℝ`, where `θ = ∞` for finite
configurations (ZFC decides everything) but periodic `Δ ≥ 3` chains carry independent instances of
both polarities.

## 5. Open questions

- Q1. Is there a *natural* field (finitely generated, or a classical completion) whose
  concurrence wall is soft (bounded sizes decidable, union undecidable)? Equivalent, by
  Theorem 1.1, to the fragment-dichotomy question FD_fg of the fine-grained series for that field.
- Q2. Minimal size `n_0(k)` with `Real_k^{≤n_0}` undecidable, over `ℚ(t)` and over `ℚ`
  (both exist unconditionally; for `ℚ` by Bhargava–Burungale and Remark 2.4).
- Q3. A field `k` with `θ(k) = ∞` but `θ^per(k) = 3` and `k` not real-closed-like: is `ℚ_p` one?
- Q4. Does point-degree exactly 3 (every point on at most three required lines) already carry
  `H10(k)`? Remark 3.2 gives an absolute bound only.

## 6. Inputs

InfiniteConcurrenceAnalyticalHierarchy `fd386c0`; GodelianConfigurationsAtConcurrenceThree
`f26e069`; HilbertTenthDegreesOfComputableFields `5f66670`; GaloisSourcesOfUndecidability
`a996de0`; UniformVersusFixedShapeHilbertTenth `df6a4ff`; FineGrainedUndecidabilityIIGenuinePartitions
`09a6809`; InstanceProfilesOfUndecidableProblems `c925d8f`; MyhillCollapseForDiophantineProblems
`5530c26`; base packages `f85aaa9`, `aa09927`, `c311205`. Classical: von Staudt; Sturmfels (1987);
Myhill (1955); Sun (universal Diophantine systems); Bhargava–Burungale (arXiv:2611.16130: `ℤ` is Diophantine in `ℚ`, so `H10(ℚ)` is undecidable).
