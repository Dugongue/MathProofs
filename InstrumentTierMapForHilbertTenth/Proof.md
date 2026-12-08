# The instrument tier map for Hilbert's Tenth Problem

Synthesis round, 2026-12-07. Informal, self-checked once, not independently audited.
Recombines the five `Σ⁰₁`/`Σ¹₁` "instruments" produced or imported this week into one
classification, and uses it to locate the two headline open problems. No Lean.

Throughout, for a ring `R` with a named finite list `L` of distinguished elements and/or
operators, write `H10(R;L)` for the set of (coded) finite systems of polynomial equations
with coefficients in `Z[L]` that have a solution in `R`. "Decidable", `Σ⁰₁`, `Σ⁰₂`,
`Π⁰₁`, `Σ¹₁` refer to the position of `H10(R;L)` in the arithmetical/analytical hierarchy;
"complete" is many-one completeness at that level.

---

## 0. The raw placements (cited, used as black boxes)

| Instrument | Setting `H10(R;L)` | Level | Source |
|---|---|---|---|
| none (base) | `Z` | `Σ⁰₁`-complete | MRDP |
| none (base) | finite ring; algebraically closed field | decidable | classical; Ovchinnikov–Pogudin–Scanlon (via 2612.00734) |
| matroid / line scheme | point-degree ≤2 realisation over any field | decidable island | 63180ad |
| matroid / line scheme | point-degree ≥3 (char 0 = HTP/`Q`, char `p` = `F_p(x)`) | `Σ⁰₁`(-hard) | 63180ad |
| orbit dynamics | linear `(X,φ)` orbit intersection | SML-tame / decidable | 8490f97 |
| orbit dynamics | nonlinear `(X,φ)`, degree growth `D^n` | `Σ⁰₁`-complete | 8490f97 |
| GAS cubic ODE | GAS of homogeneous poly vector fields | `Σ⁰₁`-complete | cb4cae9 |
| global function field | `F_q(t)` / finite separable `K/F_q(t)` (DPRM) | `Σ⁰₁`-complete | 388eb52 |
| Witt, no operator | `W(Z)` in pure ring language (any named *class*) | `Σ⁰₁`-complete | 6d6646a |
| Witt + operator | `W(Z)` with one Frobenius `F` or Verschiebung `V` | `Σ¹₁`-complete | 2612.00734 |
| entire, 2 variables | `O(C²)` with coords and `e^{2πiz₁}, e^{2πiz₂}` named | `Σ¹₁`-complete | 2612.00734 |
| sequence shift | polynomial difference equations in sequences over `Z,Q,R` | `Σ¹₁`-complete | 2612.00734 |
| entire, growth bound | entire functions with a prescribed growth bound | `Σ⁰₂`-complete | 2612.00734 |
| compact / `p`-adic | sequence problem over compact rings; `Z_p`; `W(Z_p)+V` | `Π⁰₁`(-complete) | 2612.00734 |
| function ring, 1 var / `C` | `C(C,C)`, `C^∞(C)`, `C^ω(C)` one complex variable | decidable | mho index deca3ea |

The claim of this package is that the *shape* of this table is not a coincidence: it is
governed by two independent switches.

---

## 1. Axis A — arithmetic ignition to `Σ⁰₁`

**Definition.** Say a setting `(R;L)` has an **Axis-A pin** if there is an existentially
definable (over `R`, with parameters from `L`), *coordinate-local* copy of a base ring
`B ∈ {Z, F_q[t], …}` carrying `B`'s full ring structure `(+,×)`, where *coordinate-local*
means the defining formula uses no operator that couples infinitely many coordinates of an
element of `R` (it may use the ring operations, finitely many named constants, and
finite-support data).

**Proposition A (one phenomenon, five faces).** The five `Σ⁰₁`-ignitions in the table are
each an Axis-A pin, and conversely an Axis-A pin forces `H10(R;L)` to be `Σ⁰₁`-hard (and
`Σ⁰₁`-complete when `R` is itself listable).

*The five faces.*

1. **von Staudt (63180ad).** At point-degree 3 the first forced concurrence
   (`det = 0` of a `3×3` incidence) is von Staudt's "algebra of throws": the incidence
   pattern of three concurrent lines reconstructs addition and multiplication of the
   coordinate field. Below degree 3 (point-degree ≤2) only *linear* relations are forced,
   which are field-independent (realisable over every field, in all characteristics
   simultaneously, with prime-field coordinates — 63180ad), so no multiplication is pinned:
   decidable island. Degree 3 is the exact floor because it is the first place a
   multiplication is *definable from incidences alone*.

2. **Exponential zero-set (2612.00734 mechanism, ingredient 1).** `e^{2πiz}−1` is an
   entire function whose zero set is exactly `Z`. Naming it pins "an integer attached to
   each factor": the value of a solution at the `n`-th zero is indexed by `n ∈ Z`. This is
   the analytic face of the pin.

3. **DPRM over `F_q(t)` (388eb52).** Over a global function field with *finite* constant
   field, a Diophantine set is intrinsically listable (DPRM for function fields,
   Pasten–Vidaux), so `QBLIN(B_K)` is `Σ⁰₁`-complete with no `[KP]`-style model needed.
   The finite constant field is doing the pinning: `F_q` supplies a definable, listable
   arithmetic.

4. **Orbit degree growth (8490f97).** For a *nonlinear* fixed `(X,φ)` the iterate `φ^n`
   has degree `D^n`; the `n`-th orbit slice `φ^n(Y)∩Z≠∅` is a uniform `O(n)`-size
   existential system, and the iteration counter `n` becomes a definable integer variable —
   one pinned copy of `Z` (the 2-parameter solvability relation is r.e.-complete). A
   *linear* `φ` grows only polynomially and is Skolem–Mahler–Lech-tame (eventually
   periodic zero set): no pin, decidable side.

5. **Cubic flow (cb4cae9).** GAS of a fixed-dimension homogeneous cubic vector field is
   many-one equivalent to `H10(Z)`: the flow is an ODE-instrument whose trajectory data
   pins one copy of `Z`.

*Converse.* In each case the pinned `(B,+,×)` lets MRDP/DPRM embed arbitrary r.e. sets, so
`H10(R;L)` is `Σ⁰₁`-hard. ∎ (modulo the cited sources, which supply each face)

**Proposition A′ (the `ACF₀` blockade).** If the constant/coefficient field of `R` is
algebraically closed of characteristic 0 and `L` contains no infinite-coupling operator,
then there is **no** Axis-A pin, and the known decidable settings are exactly these.

*Why each face fails over `ACF₀`.*
- von Staudt reconstructs only the coordinate field's *own* arithmetic, and over an
  algebraically closed field that arithmetic is decidable (Tarski/Robinson); no copy of
  `Z` appears (63180ad: the char-0 face is HTP over `Q`, not over `C`).
- No exponential zero pin: `e^{2πiz}−1` is not in the ring of *rational* or *algebraic*
  functions, and over `C` the only definable discrete subring one might hope for is absent
  — `C` has no definable copy of `Z` (this is the Ovchinnikov–Pogudin–Scanlon decidability
  of `H10` over algebraically closed fields, used in 2612.00734).
- DPRM needs a finite constant field; `C` is not finite.
- Orbit/flow pins need the base field to carry the integer arithmetic they transport; over
  `C` the "counter" `n` is not definable from the field alone.

Hence `C(C,C)`, `C^∞(C)`, `C^ω(C)` one variable are decidable (mho index deca3ea): the
free/`generic`-fibre decoupling in those proofs is the geometric shadow of "no Axis-A pin."
This is the single explanation for the whole decidable column. ∎

---

## 2. Axis B — operator coupling to `Σ¹₁`

**Definition.** An **Axis-B operator** for `(R;L)` is a named operator `T : R → R` such
that (i) `T` couples infinitely many coordinates/components of an element (an index shift,
not a coordinate-local map), and (ii) there is a Diophantine *shift relation* between
`x` and `Tx` letting a system force, for a prescribed recursive tree `S ⊆ ω^{<ω}`, that a
solution exists iff `S` is ill-founded.

**Proposition B (one phenomenon, three faces).** An Axis-B operator on top of an Axis-A
pin makes `H10(R;L)` `Σ¹₁`-complete, by Kleene's theorem that ill-foundedness of a
recursive tree is `Σ¹₁`-complete. The three `Σ¹₁`-placements in the table are its faces:

1. **Frobenius/Verschiebung on `W(Z)` (6d6646a + 2612.00734).** In pure ring language
   `W(Z)` has the *same* Diophantine problem as `Z` (`Σ⁰₁`): every ring term in variables
   and named classes is coordinate-local (6d6646a, Thm A), so naming even a nontrivial
   class — the Fermat/ghost class, `Θ_p`, the defect `Δ_{q,l}` — keeps it `Σ⁰₁`. Adding a
   *single* `F` or `V` supplies the index shift (6d6646a, Thm B: `F_m/V_m` are the unique
   index-shift symbols); the Diophantine shift between Witt coordinates realizes the tree.
   `Σ¹₁`-complete. This is the cleanest demonstration that the jump is a property of the
   *operator*, not of any constant.

2. **Second variable + exponentials in `O(C²)` (2612.00734).** The two named exponentials
   give the integer-per-factor pin (Axis A), and the *second complex variable* is the
   Diophantine shift between factors; the infinite product over factors plus Kleene's tree
   gives `Σ¹₁`. Here the "operator" is the extra dimension itself.

3. **Shift on sequence rings (2612.00734).** Polynomial difference equations are governed
   by the shift `(a_n) ↦ (a_{n+1})`; integer-per-factor + shift + tree ⇒ `Σ¹₁`-complete
   over `Z, Q, R`.

All three are literally the one mechanism of 2612.00734: *integer attached to each factor,
Diophantine shift between factors, Kleene ill-founded recursive tree.* ∎

**The intermediate rungs.** The map also explains why some neighbours stop short.
- **Growth-bounded entire rings are `Σ⁰₂`-complete** (2612.00734): Axis A fires (exp pin)
  but the growth bound *truncates* the infinite product — the tree search becomes a
  "for every bound there is a witness" quantifier alternation, i.e. `Σ⁰₂`, not the
  unbounded `Σ¹₁` existential over an infinite object.
- **Compact / `p`-adic rings are `Π⁰₁`** (2612.00734): compactness replaces the existential
  tree search by a *universal* one (König's lemma makes ill-foundedness fail by a universal
  obstruction), flipping the quantifier to `Π⁰₁`; `Z_p` and `W(Z_p)+V` are `Π⁰₁`-complete.

So the operator's *effect* depends on the topology of `R`: unbounded + discrete fibres →
`Σ¹₁`; growth-bounded → `Σ⁰₂`; compact → `Π⁰₁`.

---

## 3. The map

```
                 Axis B (operator: index-shift + Kleene tree)
                 off                      bounded/compact                  on
            ┌───────────────────┬──────────────────────────────┬───────────────────────┐
 Axis A on  │  Σ⁰₁-complete     │  Σ⁰₂-complete (growth bound)  │  Σ¹₁-complete         │
 (arith.    │  H10(Z); matroid  │  entire, finite order        │  W(Z)+Frobenius;      │
  pin)      │  deg 3; orbit Dⁿ; │  ───────────────             │  O(C²)+exp; sequence  │
            │  GAS cubic; F_q(t)│  Π⁰₁ (compact / p-adic):     │  difference equations │
            │  DPRM; QBLIN      │  Z_p, W(Z_p)+V               │                       │
            ├───────────────────┴──────────────────────────────┴───────────────────────┤
 Axis A off │  DECIDABLE: finite rings; ACF; C(C,C), C^∞(C), C^ω(C) one variable;       │
 (ACF₀      │  linear dynamics (SML); point-degree ≤2 matroids.                         │
  blockade) │  === the two OPEN problems live on this row, awaiting an Axis-B operator  │
            │      with no Axis-A pin: H10(O(C)) one variable, and H10(C(t)). ===       │
            └───────────────────────────────────────────────────────────────────────────┘
```

**Theorem (organizing principle).** Every placement in the table of §0 is predicted by its
`(Axis A, Axis B)` coordinates via Propositions A, A′, B: the level is
- decidable iff Axis A is off and Axis B is off;
- `Σ⁰₁`-complete iff Axis A is on and Axis B is off;
- `Σ⁰₂`-complete iff Axis A is on and Axis B is present but growth-bounded;
- `Π⁰₁` iff Axis B is present and `R` is compact;
- `Σ¹₁`-complete iff Axis A is on and Axis B is on and unbounded with discrete fibres.

The individual rows are theorems (cited). The *equivalence* — that these two switches
suffice to determine the level in general — is proposed as a structural conjecture,
confirmed on every case we have and used below to locate the open problems. ∎ (framework)

---

## 4. Where the two open problems sit

Both `O(C)` (entire functions, one variable) and `C(t)` have an `ACF₀` constant field, so
by Proposition A′ they have **no coordinate-local Axis-A pin**. They therefore sit on the
bottom row of the map, and the only way either can be undecidable is an **Axis-B operator
with no Axis-A pin underneath it** — a possibility the map isolates as a single question
per problem:

- **`O(C)` one variable.** The `Σ¹₁` result of 2612.00734 lives over `O(C²)`; collapsing
  it to one variable asks for the second-variable shift to be *simulated inside a single
  variable* by a transcendence-degree-2 family of entire functions that is neither torus
  (torus = trdeg ≤1 after the exponential relation, Skolem/Noguchi-non-rigid) nor
  hyperbolic (hyperbolic forces algebraic degeneration). The nonlinear-orbit instrument
  (8490f97) and the cubic-ODE instrument (cb4cae9) propose exactly such a trdeg-2
  non-torus candidate. Developed in the companion package, Theorem 1.

- **`C(t)`.** All coordinate-local ignitions are off (Daans needs `[K̄:K]=∞`, false for
  `C=C̄`; Anscombe's `t`-adic `Z`-largeness off; DPRM needs finite constant field; even the
  full-theory CM and absolute-value shortcuts are blocked — 85a89b9/3870c2f/388eb52). The
  only candidate operator is the derivation `∂ = d/dt`, the char-0 analogue of Frobenius,
  whose constants are the definable subfield `C`. Developed in the companion package,
  Theorem 2.

The map's contribution is to show these are not two unrelated gaps but the *same* question
asked of two operators: *does a pure Axis-B operator (no Axis-A pin) exist?* — the Witt
lesson (6d6646a) that only an operator, never a constant, can cross a tier, exported to the
`ACF₀` world.

---

## 5. Honest status

- §0 table rows: theorems of the cited sources, used verbatim.
- Propositions A, A′, B and the intermediate-rung analysis: a reorganization of those
  theorems. Each "face" is a faithful reading of its source; the claim that they are *one
  phenomenon* is the synthesis and is argued, not independently audited.
- §3 Theorem (organizing principle): proved on the known rows, conjectural as a general
  equivalence.
- §4: a *placement*, not a resolution. Neither open problem is decided here.

## Open questions
1. Is the organizing principle a metatheorem? I.e. is there a model-theoretic invariant of
   `(R;L)` (a "coupling rank") that provably equals the hierarchy level?
2. Does a pure Axis-B operator — one lifting the level *without* a coordinate-local Axis-A
   pin — exist at all? Both open problems ask this; §4 and the companion package pursue it.
3. Exact boundary between the `Σ⁰₂` (growth-bounded) and `Σ¹₁` (unbounded) rungs for entire
   rings: which growth classes already suffice for `Σ¹₁`?
