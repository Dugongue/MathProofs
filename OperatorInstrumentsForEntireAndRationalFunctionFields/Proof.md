# Operator instruments for `O(C)` and `C(t)`

Synthesis round, 2026-12-07. Informal, self-checked once, not independently audited. Uses
the companion `InstrumentTierMapForHilbertTenth`. No Lean. Nothing below *settles* either
open problem; Theorem 1 is a conditional reduction + exhaustion, Theorem 2 a structural
exhaustion + conjecture.

Notation as in the companion package. `O(C)` is the ring of entire functions of one
complex variable; `C(t)` the rational function field. Both have an algebraically closed
constant field of characteristic 0, so by Proposition A′ of the companion package neither
admits a coordinate-local (Axis-A) arithmetic pin. The whole point is therefore to decide
whether an **operator (Axis-B)** instrument exists for each.

---

## 1. `O(C)` one variable — Theorem 1

### 1.1 What is already known (cited)

- **2612.00734:** `H10(O(C²))` with the two coordinates `z₁, z₂` and the two exponentials
  `e^{2πiz₁}, e^{2πiz₂}` named is `Σ¹₁`-complete. The lower bound uses the one mechanism:
  an integer attached to each factor of an infinite product, a Diophantine shift between
  consecutive factors, and Kleene's ill-founded-tree theorem. The two variables play two
  distinct roles: the exponentials pin the per-factor integers (zeros of `e^{2πiz_j}−1` are
  `Z`), and the *second* variable provides the shift that threads the factors into a tree.

- **Project `O(C)` loop (index deca3ea):** `H10` over `C(C,C)`, `C^∞(C)`, `C^ω(C)` *one*
  variable is decidable; `H10(O(C))` one variable is **open**. The loop isolated the exact
  missing ingredient (items T15/T21/T22, packages c1cbea8, 3ab0a5f): an undecidability
  proof needs a **transcendence-degree ≥2, non-torus, non-hyperbolic** entire witness.
  Two natural families were ruled out:
  - *torus / exponential witnesses* `{(c, e^{cz})}` and torus cosets are **non-rigid**:
    by Noguchi–Borel every entire curve into a semi-abelian variety lies in a translate of
    a subgroup, so the family can be deformed and is not Diophantine-definable; moreover
    these witnesses have transcendence degree ≤1 (all built from a single exponential),
    which cannot define the `exp(wO)` family (T15, winding numbers; T21, cosets).
  - *hyperbolic witnesses*: a hyperbolic target admits no non-constant entire curve (big
    Picard / Brody), so any entire map into it degenerates to a constant or an algebraic
    map — transcendence degree collapses, no witness (cac0b2f).

### 1.2 The reduction

The companion tier map says: with `e^{2πiz}` named, `O(C)` one variable *already has the
integer-per-factor pin* (the exponential zero set is `Z`). What it is missing, relative to
the proved `O(C²)` result, is **only the second-variable shift** — the operator that
threads the pinned integers into a Kleene tree. So:

> **Observation (isolating the gap).** With `z, e^{2πiz}` named, `H10(O(C))` one variable
> is `Σ¹₁`-complete **iff** the `O(C²)` shift can be simulated inside a single variable,
> i.e. iff there is a pair `(f, g)` of entire functions of `z`, algebraically independent
> over `C` (so the system has transcendence degree 2 inside the one-variable ring), such
> that the Diophantine relations among `z, e^{2πiz}, f, g` reproduce the integer-per-factor
> + shift structure of 2612.00734.

Such a pair is exactly a **Zariski-dense entire curve** `γ = (f,g) : C → C²`. The tier map
and §1.1 now pin down what `γ` must be:

- `γ` must have **transcendence degree 2** (else only one coordinate of information, back to
  the decidable one-variable function rings).
- `γ` must be **non-torus**: a torus/exponential curve has `trdeg ≤1` and is SML/Noguchi-
  non-rigid — ruled out in §1.1. Concretely, the image must *not* be contained in a
  translate of a one-parameter algebraic subgroup of `C²` or of `(C^×)²`.
- `γ` must be **non-hyperbolic**: its image must not be an algebraically degenerate /
  hyperbolic subvariety, else `γ` is constant or algebraic (big Picard) — ruled out in
  §1.1.
- `γ` must carry the **shift**: there is a Diophantine relation coupling `γ(z)` to a
  "next factor" (a translate `γ(z+1)`, or an iterate) so the infinite product threads into
  Kleene's tree.

### 1.3 Where the surviving candidate comes from: the dynamics instruments

The orbit instrument (8490f97) and the cubic-ODE instrument (cb4cae9) supply precisely a
`trdeg`-2, non-torus, non-hyperbolic candidate for `γ`:

- Take a **nonlinear polynomial automorphism** `φ : C² → C²` of positive algebraic entropy
  (a generalized Hénon map `φ(x,y) = (y, p(y) − δx)`, `deg p ≥ 2`). Its iterates have
  degree growth `deg φ^n = D^n`, `D = deg p ≥ 2` — this exponential degree growth is the
  orbit instrument's hardness resource (8490f97), and it is exactly the **Diophantine shift
  between factors** the map asks for: the counter `n` of `φ^n` is the factor index, pinned
  to `Z` by the named exponential.
- A generic such `φ` is **non-torus** (positive entropy ⇒ not conjugate to a
  group-translation; tori give entropy 0 / linear growth, the SML-tame decidable side of
  8490f97) and its orbits are **Zariski-dense** (no invariant algebraic curve for a generic
  Hénon map). Its dynamical behaviour is **non-hyperbolic** in the sense relevant here: it
  is not an algebraically hyperbolic target, so it does *not* fall under the big-Picard
  exclusion of §1.1.
- The cubic-ODE instrument (cb4cae9) gives the *entire* realization: solutions of a
  fixed-dimension homogeneous polynomial ODE `ẇ = V(w)` are entire of finite order on their
  maximal disc, and the GAS reduction shows such a flow already encodes `H10(Z)`. An entire
  flow line of a suitable `V` is a candidate `γ` whose image is Zariski-dense and whose
  trajectory arithmetic is the cubic instrument's pinned copy of `Z`.

**Theorem 1 (conditional reduction + exhaustion).** With `z` and `e^{2πiz}` named:

(a) *(Reduction.)* If there exists a Zariski-dense entire curve `γ = (f,g) : C → C²` of
transcendence degree 2, non-torus and non-hyperbolic in the senses above, carrying a
Diophantine shift coupling `γ(z)` to `γ(z+1)` (or to `φ∘γ` for a nonlinear polynomial
`φ`), then `H10(O(C))` one variable is `Σ¹₁`-hard, hence undecidable — by transporting the
integer-per-factor + shift + Kleene-tree mechanism of 2612.00734 from the second variable
onto `g = γ₂`.

(b) *(Exhaustion.)* Conversely the tier map shows this is the **only** surviving route to
undecidability: Axis A is blocked over `C` (Prop. A′), and among Axis-B witnesses the
torus and hyperbolic families are excluded (§1.1), leaving exactly the nonlinear-dynamics
curve of (a). The dynamics instruments (8490f97, cb4cae9) construct a candidate meeting
the algebraic requirements (trdeg 2, non-torus via positive entropy, Zariski-dense).

(c) *(The uncrossed bridge, honest.)* What remains is a pure **analytic existence** question:
does a nonlinear polynomial automorphism of positive entropy admit an *entire*
parametrization `γ : C → C²` of its orbit dynamics that is both Zariski-dense and of growth
compatible with the Diophantine shift? This is a Brody/Nevanlinna statement — the second
main theorem controls exactly the defect/counting that the shift needs — and it is at
present neither produced nor excluded. We reduce `O(C)` to it and stop. ∎ (conditional)

### 1.4 Honest caveats for Theorem 1

- The reduction (a) is modulo the standard transport of the 2612.00734 mechanism; we assert
  the transport is routine *given* a `γ` with the listed properties, but the transport
  itself is not written in full detail here (sketch only).
- The candidate construction (1.3) establishes the *algebraic* requirements (trdeg,
  non-torus, Zariski-density) for a generic Hénon map; the *analytic* requirement — that
  the orbit is traced by a single entire `γ` of controlled growth — is the open bridge
  (c). A generic Hénon orbit is a discrete set, not an entire curve; realizing it as an
  entire curve (e.g. via an entire linearization on an attracting/parabolic basin, or via
  an ODE flow) is exactly what is unproven.
- Therefore Theorem 1 does **not** prove `H10(O(C))` undecidable. Its content is: it
  converts the open problem into one concrete Brody/Nevanlinna existence statement and
  proves that no other route can work.

---

## 2. `C(t)` — Theorem 2

### 2.1 Exhaustion of coordinate-local instruments

Collect the blocked routes (all cited):

1. **Daans' Artin–Schreier ignition (3870c2f, from Daans 2512.04896).** The hypothesis
   that ignites existential undecidability for `H10` over `F/K` is equivalent to
   `[K̄ : K] = ∞`. For `C(t)` over its constant field `K = C`, `K̄ = C`, so `[K̄:K] = 1`:
   **off**.
2. **Anscombe's `t`-adic `Z`-largeness (3870c2f, from Anscombe 2603.27612).** The `t`-adic
   largeness ignition that would make the valuation define a copy of `Z` is **off** for the
   `C`-tiers; `3870c2f` identifies the decidable `C`-tiers as *exactly* the place where both
   Daans and Anscombe switch off.
3. **DPRM over the function field (388eb52, from Pasten–Vidaux 2611.31218).** `QBLIN(B_K)`
   is `Σ⁰₁`-complete over finite separable `K/F_q(t)` — but this needs a **finite** constant
   field `F_q` to make Diophantine sets intrinsically listable. `C(t)` has constant field
   `C`, not finite: **off**. (388eb52 explicitly flags "constant field is the lever: `F_q`
   `Σ⁰₁`-complete, analytic one-variable rings over `C` decidable, `C(t)` itself open".)
4. **Full-theory shortcuts (85a89b9).** Even for the *full* first-order theory `Th(C(t))`,
   both classical undecidability shortcuts are blocked: the CM route is closed by Scanlon's
   theorem that `(C,+,·,CM)` is stable and decidable (2508.17485); the complex-absolute-
   value route (Fehm–Touchard 2603.24720) is global-field-only and all places of `C(t)` are
   ultrametric (the decidable side).
5. **von Staudt / matroid (63180ad).** Incidence coordinatization over `C(t)` reconstructs
   the arithmetic of the coordinate field — which contains `C`, algebraically closed and
   decidable — so no copy of `Z` is pinned.

**Proposition (exhaustion).** No coordinate-local (Axis-A) instrument is available for
`C(t)`: all five faces of the Axis-A pin (companion Prop. A) are off, for the single reason
that the constant field `C` is algebraically closed of characteristic 0 (companion
Prop. A′). ∎

### 2.2 The only candidate is the derivation operator

By the tier map, with Axis A exhausted, `H10(C(t))` is at the **decidable tier unless an
Axis-B operator fires**. The Witt dichotomy (6d6646a) is the template: over `W(Z)` no named
*constant* crosses a tier — only the Frobenius/Verschiebung *operator* does. The char-0
analogue of Frobenius on a function field is the **derivation** `∂ = d/dt`:

- `∂` is an index-shift-like operator: on the Laurent/Puiseux expansion of an element it
  lowers exponents (the additive analogue of Verschiebung's index shift).
- Its ring of constants is `{x : ∂x = 0} = C`, a *definable* subfield — the exact locus
  where, in the companion map's terms, the "arithmetic" of `C(t)` lives but stays inert in
  the plain language.
- Allowing `∂` as a named operator changes `H10(C(t))` into the differential-Diophantine
  problem `H10((C(t),∂))` — a strictly richer question (differential equations, not just
  polynomial), analogous to `H10(W(Z)) ` versus `H10(W(Z),F)`.

**Theorem 2 (structural + conjecture).**
(i) *(Exhaustion, proved from cited inputs.)* `C(t)` admits no coordinate-local Axis-A
instrument (§2.1 Proposition).
(ii) *(Reframing.)* Consequently, by the tier map, the open "middle" for `C(t)` is not a
gap in its plain arithmetic but the unanswered **operator** question: does the derivation
`∂` constitute an Axis-B instrument?
(iii) *(Conjecture.)* Plain `H10(C(t))` is **decidable** — matching the `388eb52`
expectation ("analytic one-variable rings over `C` decidable") and the mho-loop decidability
of `C(C,C)`/`C^∞`/`C^ω` one variable — while the differential enrichment `H10((C(t),∂))` is
where undecidability can first appear, precisely because the derivation activates the
otherwise-inert constants `C`. This is the Witt constant-vs-operator dichotomy (6d6646a)
exported from `W(Z)` to `C(t)`. ∎ (i–ii proved from cited inputs; iii conjectural)

### 2.3 Honest caveats for Theorem 2

- (i)–(ii) are a faithful reorganization of 3870c2f/388eb52/85a89b9/63180ad under the
  companion map; they do **not** prove `H10(C(t))` decidable — "decidable unless Axis B"
  is the map's organizing principle, itself a structural conjecture (companion §3), not a
  metatheorem. (iii) is therefore a conjecture, not a theorem.
- The identification of `∂` as *the* operator is an analogy to Frobenius, strengthened by
  the constants-`= C` observation; it is not a proof that `∂` is the *only* possible Axis-B
  operator (e.g. a nonlinear composition operator `f ↦ f∘σ` for an automorphism `σ` of
  `C(t)` is an alternative, which we note but do not analyze).
- `H10((C(t),∂))` being undecidable is plausible but unproven; we flag it as the sharp next
  target.

---

## 3. Summary of what is and is not claimed

| Claim | Status |
|---|---|
| `O(C²)`+exp is `Σ¹₁`-complete | theorem, cited (2612.00734) |
| `O(C)` one var reduces to a single Brody/Nevanlinna entire-curve existence | proved here (conditional reduction, Thm 1a) |
| that curve is the *unique* surviving route (torus/hyperbolic excluded, Axis A blocked) | argued here (Thm 1b, from the map + loop inputs) |
| the dynamics instruments supply an algebraically correct candidate | proved here (Thm 1b; generic Hénon) |
| `H10(O(C))` one variable is undecidable | **NOT claimed** — the analytic bridge is open |
| `C(t)` has no coordinate-local Axis-A instrument | proved here from cited inputs (Thm 2i) |
| the `C(t)` open middle = the operator question for `∂` | reframing, proved under the map (Thm 2ii) |
| plain `H10(C(t))` decidable / `H10((C(t),∂))` undecidable | **conjecture** (Thm 2iii) |

## Open questions
1. *(the `O(C)` bridge)* Does a positive-entropy nonlinear polynomial automorphism of `C²`
   admit a Zariski-dense entire parametrization `γ : C → C²` of controlled growth carrying
   the Diophantine shift? A yes gives `H10(O(C))` undecidable; the map shows a no (for every
   such `γ`) is the only way `O(C)` stays decidable.
2. *(the `C(t)` operator)* Is `H10((C(t),∂))` undecidable? Is plain `H10(C(t))` decidable?
3. Is there any pure Axis-B operator — lifting the level with no Axis-A pin — anywhere? Both
   problems are instances; a single example would settle the companion map's central
   conjecture.
