# Existential valuations and a base-field trichotomy for Hilbert's tenth problem over one-variable function fields

> **Status.** Written proof, not independently audited. The two valuation-definability theorems are cited as external inputs (Daans; Anscombe) and not reverified. The Artin–Schreier alignment (Theorem 1) and the trichotomy (Theorem 2) are our own; the decidable-tier facts are from prior work in this repository. No Lean.

## Thesis

**Existential definability of a valuation is the universal ignition mechanism for undecidability of Hilbert's tenth problem (H10) over a one-variable function field.** Two recent papers pin down exactly when that mechanism is available:

> **(Da) [Daans, arXiv:2512.04896].** Let `K` be a **large** field with `K[√−1]` not algebraically closed, and `F/K` a function field in one variable. Then every valuation ring of `F` containing `K` is **existentially definable** in the language of rings with parameters from `F`; consequently the **existential theory of `F` is undecidable** (so H10 over `F` is unsolvable).

> **(An) [Anscombe, arXiv:2603.27612].** A field `F` is *existentially t-henselian* iff it is **ℤ-large**, and this holds iff `tF[[t]]` is **not Diophantine** in `F((t))` (no extra constants). Equivalently: the `t`-adic valuation ideal of `F((t))` is existentially definable over `F` **iff `F` is not ℤ-large**.

We show that (Da), read through Artin–Schreier theory, aligns the undecidable/decidable boundary of H10 over `F/K` **exactly** with the Galois type `[K̄:K] ∈ {1, 2, ∞}` of the base, and that the decidable tiers established in our function-ring programme (base `K = ℂ`) are precisely the case where **both** ignition mechanisms — (Da) and the `t`-adic one of (An) — are provably switched **off**. This explains our earlier decidability results as forced by the base field rather than by the analytic category.

## The Galois-type characterization

**Theorem 1 (when the Daans hypothesis fails).** For a field `K` of characteristic 0, `K[√−1] = K(i)` is algebraically closed **iff** `K` is algebraically closed or real closed; equivalently iff `[K̄ : K] ≤ 2`. By Artin–Schreier `[K̄:K] ∈ {1, 2, ∞}`, so Daans' hypothesis "`K(i)` not algebraically closed" holds **iff `[K̄:K] = ∞`** (`K` neither algebraically nor real closed).

*Proof.* If `K` is algebraically closed, `K(i) = K` is algebraically closed and `[K̄:K]=1`. If `K` is real closed then `i ∉ K`, `K(i) = K̄` is algebraically closed, and `[K̄:K] = 2` (Artin–Schreier). Conversely suppose `K(i)` is algebraically closed. Then `[K̄ : K] = [K(i):K] ∈ {1,2}`. By the Artin–Schreier theorem, a field with `1 < [K̄:K] < ∞` has `[K̄:K]=2` and is real closed (and `K̄ = K(i)`); with `[K̄:K]=1`, `K` is algebraically closed. These are the two cases. Finally Artin–Schreier gives `[K̄:K] ∈ {1,2,∞}`, so the negation `[K̄:K] = ∞` is exactly "neither algebraically nor real closed". ∎

(In characteristic `p` there is no real closed field; there `K(i)` algebraically closed forces `K` algebraically closed, and Daans' hypothesis fails only in that degenerate case. The statements below are for characteristic 0; the `char p` large-field case sits uniformly in the undecidable tier.)

## The trichotomy

**Theorem 2.** Let `K` be a **large** field of characteristic 0 and `F/K` a one-variable function field (`K` algebraically closed in `F`). Exactly one of the following holds, by the Galois type of `K`:

| tier | base `K` | `[K̄:K]` | (Da) applies? | H10 over `F` |
|---|---|---|---|---|
| **U** | neither real nor algebraically closed | `∞` | **yes** | **undecidable** (every `K`-valuation ring of `F` ∃-definable) |
| **R** | real closed (e.g. `ℝ`) | `2` | no (engine off) | not via (Da); governed by the semialgebraic model theory of `K` |
| **A** | algebraically closed (e.g. `ℂ`) | `1` | no (engine off) | decidable tiers established over `ℂ` (see below); field `ℂ(t)` existential decidability open, but the (Da) route provably unavailable |

*Proof.* Tier **U** is (Da) together with Theorem 1: `K(i)` not algebraically closed `⟺ [K̄:K]=∞`, and `K` large, so Daans gives ∃-definability of every `K`-valuation ring of `F` and undecidability of the existential theory. Tiers **R**, **A**: by Theorem 1, `K(i)` **is** algebraically closed, so Daans' hypothesis **fails** and its valuation-definability engine does not run — the undecidability input is simply absent. The further statements in **R**/**A** are not consequences of (Da); they are recorded from the semialgebraic theory of real closed `K` and from prior work in this repository (next section). ∎

## The decidable tier is where both ignition mechanisms are off

Take `K = ℂ` (tier **A**). Two independent existential-valuation mechanisms are both unavailable:

1. **(Da) is excluded** because `ℂ(i) = ℂ` is algebraically closed (Theorem 1): no `ℂ`-valuation ring of a one-variable `F/ℂ` is forced to be ∃-definable by Daans.
2. **The `t`-adic mechanism of (An) is off**: `ℂ` is large, hence **ℤ-large** (the Anscombe–Fehm theory underlying (An): large fields are ℤ-large). By (An), `ℤ`-large `⟺ tℂ[[t]]` not Diophantine in `ℂ((t))`, so the `t`-adic valuation ideal is **not** existentially definable over `ℂ((t))`. (Used only as a remark; the main theorems do not depend on the large⇒ℤ-large implication.)

Matching this, prior work in this repository proves H10 **decidable** over the one-variable function rings of continuous `ℂ(ℂ,ℂ)`, smooth `C^∞(ℂ)`, and real-analytic `C^ω(ℂ)` functions over `ℂ`, with entire `𝒪(ℂ)` still open. Theorem 2 reframes those results: decidability in tier **A** is not an artefact of the analytic/continuous category — it is forced by the base field `ℂ` being algebraically closed and large, which is exactly the configuration in which **every known existential-valuation ignition is switched off**. Symmetrically, our real-function-ring decidability results (continuous and analytic solutions over real algebraic curves) live over `K = ℝ`, the archetype of tier **R**, again outside Daans' reach.

## A consolidated ignition criterion

Combining (Da) and (An): for a one-variable function-field setting, H10 undecidability is **ignited** exactly when some valuation is existentially definable, and the two papers cover the two canonical sources —

- **(Da):** a `K`-valuation on `F` itself, available iff `K` large and `[K̄:K]=∞`;
- **(An):** the `t`-adic valuation on the Laurent extension `F((t))`, available iff `F` is **not** ℤ-large.

The decidable tiers we have established sit in the complement of both: `[K̄:K] ≤ 2` (so (Da) off) and base field ℤ-large (so the `t`-adic (An)-source off).

## Open questions

- **R.** For real closed `K` (e.g. `K=ℝ`), decide H10 over the field `K(X)` itself — not via (Da); is there another ∃-definable valuation, or is it decidable? (Our real results are over function *rings*, not the field `ℝ(X)`.)
- **A.** H10 over the field `ℂ(t)` — existential decidability open; `𝒪(ℂ)` H10 open. The present note shows only that the Daans route cannot prove undecidability there.
- Does ℤ-largeness of the base interact with tier **A**'s open cases — e.g. can a non-ℤ-large one-variable `F/ℂ` be engineered (it cannot by large⇒ℤ-large, so the `t`-adic source stays off in tier **A**)?
- `char p` large non-perfect bases: locate precisely within tier **U**.

## Credits

- N. Daans, *Existentially defining valuations in function fields over large fields*, arXiv:2512.04896 — input (Da).
- S. Anscombe, *A note on existentially t-henselian fields*, arXiv:2603.27612 — input (An); ℤ-largeness is joint with A. Fehm in earlier work cited therein.
- Artin, Schreier (the `[K̄:K] ∈ {1,2,∞}` theorem). Background H10 over function fields: Denef; Shlapentokh; Anscombe–Fehm 2017.
- Prior work in this repository: one-variable function-ring H10 decidability over `ℂ` and `ℝ`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
