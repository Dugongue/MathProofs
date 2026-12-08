# The log Calabi–Yau structure, boundary coupling, and the split-boundary regime

Companion to [`Proof.md`](Proof.md). Informal mathematics, for review.

## A. `V` is log Calabi–Yau

`W̄ ⊂ P⁴` is a smooth del Pezzo of degree 4, anticanonically embedded, so the hyperplane class is `−K_{W̄}`
and the section at infinity `H_∞ ∈ |−K|` satisfies
```
K_{W̄} + H_∞ ∼ 0.
```
Thus `(W̄, H_∞)` is a log Calabi–Yau pair and the affine surface `V = W̄ ∖ H_∞` is a log Calabi–Yau
("maximally punctured del Pezzo") surface. This is the crux: integral points on `V` are *not* governed by
del Pezzo rational-point theory but by the arithmetic of a log-CY surface, where:

- there is no reason for strong approximation to hold (the log-CY analogue of the Mordell–Weil group acting
  on integral points is a genuine obstruction);
- the Brauer group acquires a transcendental part supported on the boundary (Proof.md §4);
- the integral Hasse principle and integral Brauer–Manin sufficiency are known to fail in the log-CY /
  log-K3 range.

For `H_∞` **smooth** this is literally a (rational surface, anticanonical genus-one divisor) log-CY pair;
for `H_∞` nodal/cuspidal it is a degenerate log-CY with a `𝔾_m`/`𝔾_a` boundary.

## B. The boundary genus-one coupling, in coordinates

Choose affine coordinates so that `{x₀ = 0}` is the hyperplane at infinity. The homogenisations
`Q₁, Q₂` cut `W̄`; set `x₀ = 0` to get the two binary-quaternary quadrics in `x₁,…,x₄` whose common zero in
`P³` is `H_∞`. Generically this is a smooth **genus-one quartic curve** `E_∞ ⊂ P³` — exactly the object of
core (Γ). The transcendental Brauer classes of `V` (Proof.md §4) are the `Γ`-stable unramified characters of
`E_∞`, i.e. elements of `Hom_Γ(π₁^{ét}(Ē_∞), Q/Z)`; evaluating their local invariants `inv_p` requires the
`2^∞`-division arithmetic of `Jac(E_∞)`, the same input core (Γ) needs and that is `Ш`-conditional.

**This gives a clean conceptual statement:**

> Core (Δ) carries, on its boundary at infinity, a copy of the genus-one curve of core (Γ). The *rational-
> surface interior* of `V` is del-Pezzo arithmetic; the *obstruction at infinity* is genus-one arithmetic.
> Hypothesis (H3) is precisely "core (Γ)'s input, applied to `E_∞`".

The companion package [DecidableSubfamiliesOfTheQuarticDelPezzoCore](../DecidableSubfamiliesOfTheQuarticDelPezzoCore/README.md)
turns a *different* occurrence of this coupling (fibrations of `V`, not its boundary) into an actual
fibrewise reduction (Δ) → (Γ)/(Σ).

## C. Known insufficiency of integral BM (hypothesis (H1) can fail)

Integral Brauer–Manin is the only obstruction in several positive cases (Colliot-Thélène–Xu for integral
points on homogeneous spaces and for representation of quadratic forms by quadratic forms; principal
homogeneous spaces of semisimple simply connected groups with strong approximation). These positive cases
all have a *group* acting with strong approximation. Log Calabi–Yau surfaces do **not**:

- The integral points of a log-CY surface, when infinite, are typically governed by an infinite discrete
  automorphism/monodromy group acting on a fundamental domain; the failure to reach every adelic point is an
  obstruction of infinite order, invisible to the *finite* group `Br(V)/Br(Q)`.
- Thus `V(A_Z)^{Br(V)} ≠ ∅` can hold with `V(Z) = ∅`. This is the standard expectation for log-K3 and is the
  reason (H1) is listed as a hypothesis, not a lemma.

We therefore do **not** claim integral BM suffices. The honest content of Result 5 is a *reduction*: under
(H1)+(H2)+(H3), the (otherwise non-effective) condition `V(Z) ≠ ∅` becomes the effectively-testable
condition `V(A_Z)^{Br} ≠ ∅`.

## D. The split-boundary regime (II): the one hopeful unconditional case

If `H_∞` degenerates to a **cycle of lines** (a `Γ`-stable anticanonical cycle, e.g. a square of four lines
`D₁+D₂+D₃+D₄`), the pair `(W̄, H_∞)` is a *maximal* log-CY with a toric/cluster structure:

- extra units appear: `Q̄[V̄]^× / Q̄^×` is nonzero (the differences of boundary components give invertible
  functions), so (2.1) fails and the Brauer analysis of Proof.md §3 gains a unit contribution
  `H¹(Γ, Q̄[V̄]^×/Q̄^×)` — a permutation-module `H¹` computed from how `Γ` permutes the boundary lines;
- the transcendental part (§4) **vanishes**: `π₁^{ét}` of a cycle of rational curves is toric, so
  `Br(V̄)` is replaced by the character group of a torus, which is *algebraic*; hypothesis (H3) becomes
  trivial;
- the Gross–Hacking–Keel theory of cluster varieties and theta functions applies to `V`, and integral
  points sit inside a cone with an explicit integral structure.

This is the regime where one may hope to *prove* (H1) unconditionally (no transcendental obstruction, a
genuine group action with strong approximation on the open torus part). We record it as the most promising
route to an unconditional subfamily of (Δ) but do not carry out the GHK computation here. When the four
lines are individually defined over `Q`, `V` contains a `Q`-rational open torus `𝔾_m²` and the decidable-
subfamily methods of the companion package apply directly (rational lines ⇒ rational surface ⇒ parent
Lemmas 2–3). So the split, rational-boundary case is already decidable by the companion package,
unconditionally; the interesting open case is the split boundary with lines conjugate over `Q`.

## E. Summary table of the Brauer pieces

| piece | lives in | size | computed from | hypothesis to evaluate |
|---|---|---|---|---|
| `Br(W̄)/Br(Q)` | rational-point obstruction | `0, Z/2, (Z/2)²` | Galois action on 16 lines (KST) | none (finite table) |
| vertical `𝒱` | `Br₁(V)/Br₁(W̄)` | finite ⊆ `Hom(Γ,Q/Z)` | `χ ∪ (−K) = 0` in `H²(Γ,Pic W̄)` | none (finite) |
| transcendental `Br(V)/Br₁(V)` | over boundary `E_∞` | ⊆ `(Q/Z)²` | `Γ` on `H¹(Ē_∞, Q/Z)` | (H3), `Ш`-conditional |
| unit `H¹(Γ, 𝒪^×)` | only regime (II) | permutation `H¹` | `Γ` on boundary lines | none (finite) |

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
