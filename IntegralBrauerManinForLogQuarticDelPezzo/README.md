# The integral Brauer–Manin picture for the quartic del Pezzo core of QS(4)

**Status: informal written proofs, for review. Not independently audited. Prior art was searched for (repository code search; standard references); the search was not exhaustive.**

This package treats the third residual core **(Δ)** of
[QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/README.md)
(commit `3fac23e`): given `q₁, q₂ ∈ Z[x₁,…,x₄]` of degree 2 whose projective closure `W̄ ⊂ P⁴` is a
normal non-conical complete intersection of two quadrics — a (possibly ADE-singular) **quartic del Pezzo
surface** — decide whether `V = V(q₁,q₂) ⊂ A⁴` has an integer point. Here `V = W̄ ∖ H_∞`, the affine
surface, where `H_∞ = W̄ ∩ {x₀ = 0}` is the hyperplane section at infinity.

The one structural fact that organises everything: the hyperplane class of the anticanonical embedding
`W̄ ⊂ P⁴ = P(H⁰(−K))` equals `−K_{W̄}`, so `[H_∞] = −K` and

> **`K_{W̄} + H_∞ ∼ 0`: the pair `(W̄, H_∞)` is log Calabi–Yau, and `V` is a log Calabi–Yau surface.**

So (Δ) is not "rational points on a del Pezzo surface" (that is the projective problem); it is **integral
points on a log Calabi–Yau surface**, the regime where the integral Brauer–Manin obstruction is known to
be *insufficient* in general. This package makes the Brauer computation explicit and states the honest
conditional decidability.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | For smooth `W̄`, `Br(W̄)/Br(Q) = Br₁(W̄)/Br₀ ≅ H¹(Q, Pic W̄_{Q̄})` is one of `0, Z/2, (Z/2)²`, classified by the Galois action on the 16 lines (its image in `W(D₅)`); it is computable from `q₁,q₂`. | Re-derivation + citation (Kunyavskiĭ–Skorobogatov–Tsfasman 1989) |
| 2 | For `H_∞` geometrically integral, `Q̄[V̄]^× = Q̄^×` and `Br₁(V)/Br₀(V) ≅ H¹(Q, Pic W̄_{Q̄}/Z·K)`; the projective group `Br₁(W̄)/Br₀` injects into it, and the quotient (the **vertical** classes with a residue along `H_∞`) embeds into `Hom_cont(Γ_Q, Q/Z)`. All groups finite and computable. | PROVED (Hochschild–Serre + purity) |
| 3 | The geometric Brauer group `Br(V̄)` is a quotient of `(Q/Z)²` carried by the genus-one anticanonical curve `H_∞`; a transcendental class of `V` therefore restricts to a class on the genus-one curve at infinity. **The genus-one (core Γ) arithmetic re-enters (Δ) through the boundary `H_∞`.** | PROVED (purity residue into `H¹(H̄_∞, Q/Z)`) |
| 4 | **Integral BM is insufficient in general**: because `V` is log Calabi–Yau, the known failures of the integral Hasse principle / integral BM for punctured anticanonical surfaces apply; (Δ) is not unconditionally reducible to a finite BM test. | Honest negative; cites known log-CY insufficiency |
| 5 | **Conditional decidability (c).** For smooth `W̄` with reduced `H_∞`, under **(H1)** integral-BM-is-the-only-obstruction for `Br(V)` off `∞`, **(H2)** strong approximation off `∞` for the Néron–Severi-torus torsors (Colliot-Thélène–Xu / Colliot-Thélène–Wittenberg style), and **(H3)** effective computability of the finite transcendental part over `H_∞` (a core-Γ computation, hence `Ш`-conditional), the integral adelic BM set `V(A_Z)^{Br}` is effectively decidable, so **(Δ) is decidable** on this subfamily. | PROVED given (H1)+(H2)+(H3) |
| 6 | The **rational**-point BM for `W̄` is itself only conditional: BM is the only obstruction to `W̄(Q) ≠ ∅` by Wittenberg 2007, conditional on finiteness of `Ш` and Schinzel's Hypothesis (H). The integral problem (Δ) is strictly harder and sits above it. | Citation + placement |

See [`Proof.md`](Proof.md) for the Brauer computation; [`LogCalabiYau.md`](LogCalabiYau.md) for the
log-CY structure, the insufficiency discussion, and the boundary genus-one coupling.

## The named hypotheses

- **(Ш)** finiteness of `Ш(J/Q)[2^∞]` (resp. of the relevant Jacobian), inherited from core (Γ);
- **(Schinzel)** Schinzel's Hypothesis (H), used by Wittenberg for the rational-point statement;
- **(H1)** `V(A_Z)^{Br(V)} ≠ ∅ ⟹ V(Z) ≠ ∅` (integral BM is the only obstruction), **known to fail for some
  log Calabi–Yau surfaces** — this is a genuine hypothesis, not a theorem;
- **(H2)** strong approximation off the archimedean place for the descent torsors;
- **(H3)** effective finiteness/computability of the transcendental Brauer classes supported over `H_∞`.

No claim is made that (Δ) is unconditionally decidable, nor that integral BM suffices.

## Open questions

- Is integral BM + a finite Brauer–Manin set ever *provably* sufficient for a non-trivial subfamily of log
  dP4 (e.g. when `H_∞` is a split union of lines, so `V` is "toric-like")? The split-boundary case is where
  the log-CY cluster methods (Gross–Hacking–Keel) might give an unconditional answer; not carried out here.
- Does the boundary genus-one coupling (Result 3) give a *reduction* (Δ) → (Γ), or only a shared input? The
  sibling [FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores](../FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores/README.md)
  shows the fibrewise decomposition is a **semi-decision, not a finite reduction** (the `∃t ∈ P¹(Q)`
  quantifier is irreducible), and that all hardness sits in the integral Brauer–Manin set computed here. See
  also the companion [DecidableSubfamiliesOfTheQuarticDelPezzoCore](../DecidableSubfamiliesOfTheQuarticDelPezzoCore/README.md)
  for the `Q`-rational decidable subfamilies and the genus census excluding core (Σ).

## Credits

Method and exposition by the MathProofs grind (lane W3, 2026-12-07). Brauer-group classification for quartic
del Pezzo surfaces: Kunyavskiĭ–Skorobogatov–Tsfasman, *Del Pezzo surfaces of degree four*, Mém. Soc. Math.
France 37 (1989). Integral Brauer–Manin for integral points: Colliot-Thélène–Xu (Compositio 2009),
Colliot-Thélène–Wittenberg. Rational-point BM for intersections of two quadrics: O. Wittenberg,
*Intersections de deux quadriques et pinceaux de coniques* (LNM 1901, 2007). Log Calabi–Yau surfaces:
Gross–Hacking–Keel. Parent decomposition: QuadraticSystemsInFourUnknownsThreeHardCores (`3fac23e`).

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
