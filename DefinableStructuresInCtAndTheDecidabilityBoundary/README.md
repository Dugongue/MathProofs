# Definable structures in ℂ(t) and the first-order decidability boundary

> **Status.** Written synthesis with one criterion lemma; not independently audited. The decidability/stability theorems used are cited as external inputs (Scanlon; Fehm–Touchard) and not reverified. The criterion lemma and the scope separation are our own. No Lean.

## What this is

Whether the first-order theory `Th(ℂ(t))` of the field of rational functions over `ℂ` is decidable is a well-known open problem. In our function-ring programme we have proved **existential** (Hilbert-tenth / Diophantine) decidability for several one-variable function rings over `ℂ` — the rings of continuous `ℂ(ℂ,ℂ)`, smooth `C^∞(ℂ)`, and real-analytic `C^ω(ℂ)` functions of one complex variable are decidable for H10, with `𝒪(ℂ)` (entire functions) still open. Those are existential-level results over function *rings*.

Two recent papers propose or bear on routes to the **first-order** problem from the *undecidable* side. This note checks both routes, finds both blocked, and records a criterion showing what any such route must look like. The upshot: the gap between our existential decidability results and the open first-order problem will **not** be closed on the undecidable side by either the CM-predicate route or the complex-absolute-value route.

## External inputs

> **(S) [Scanlon, arXiv:2508.17485].** Several countable unions of algebraic sets in `ℂⁿ` are definable in `ℂ(t)`, including the set `CM` of `j`-invariants of CM elliptic curves. It had been suggested that `Th(ℂ(t))` could be shown undecidable by showing `Th(ℂ,+,·,CM)` undecidable. On the contrary, using an effective André–Oort, the structure `(ℂ,+,·,CM)` is **stable and decidable**.

> **(FT) [Fehm–Touchard, arXiv:2603.24720].** For a **global** field `k` viewed as a `k`-vector space with a predicate for one absolute value: the theory is **decidable** for an ultrametric or real-archimedean absolute value, and **undecidable** for a complex absolute value. (With predicates for all non-complex absolute values simultaneously, an axiomatization is given.)

## Results

**Lemma 1 (what the unary-predicate route needs).** Let `P ⊆ ℂⁿ` be definable in the field `ℂ(t)` (possibly using the constant `t`), and let `ι` be the interpretation of `(ℂ,+,·,P)` inside `ℂ(t)` that this definition gives. If `Th(ℂ,+,·,P)` is **decidable**, then `ι` does not witness undecidability of `Th(ℂ(t))`. Since `(ℂ,+,·) ≡ ACF₀` is decidable and model-complete, `Th(ℂ,+,·,P)` is undecidable only if the expansion by `P` is **not** tame — concretely, a sufficient killer of the route is that `(ℂ,+,·,P)` is stable with a decidable theory. For `P = CM`, (S) supplies exactly this, so the CM route is **closed**.

*Proof.* An interpretation of a structure `M` inside `ℂ(t)` gives a computable reduction of `Th(M)` to `Th(ℂ(t))`; so if it witnessed undecidability of `Th(ℂ(t))` it would make `Th(M)` undecidable (an undecidable set reducing to a decidable one is impossible). Contrapositive gives the first claim. The ACF₀ remark is because any undecidability of the expansion must come from `P` (the reduct is decidable); a stable expansion with decidable theory cannot interpret `(ℕ,+,·)` and in particular is not undecidable, killing the route. Scanlon's (S) gives stability and decidability of `(ℂ,+,·,CM)`. ∎

**Proposition 2 (scope separation for the absolute-value route).** The Fehm–Touchard dichotomy (FT) is a statement about **global** fields (number fields and `𝔽_q(t)`); `ℂ(t)` is not global (its constant field `ℂ` is not finite), so (FT) does not directly give undecidability of any structure on `ℂ(t)`. Moreover the only absolute values on `ℂ(t)` that are trivial on `ℂ` are the **non-archimedean** place valuations `v_P` (residue field `ℂ`, value group `ℤ`); there is **no complex absolute value** among them. Hence the `ℂ(t)`-analogue of the Fehm–Touchard data lies entirely on the **decidable** (ultrametric) side of their dichotomy, not the undecidable (complex) side. The complex-absolute-value route to undecidability therefore has no target over `ℂ(t)`.

*Proof.* An absolute value on `ℂ(t)` trivial on `ℂ` is determined by a valuation of the function field `ℂ(t)/ℂ`; these are the places (points of `ℙ¹_ℂ`), all discrete of rank one with residue field `ℂ`, hence ultrametric. A complex absolute value in the sense of (FT) is an archimedean one with completion `ℂ`, which requires an archimedean place; `ℂ(t)/ℂ` has none. ∎

**Corollary 3 (the boundary, assembled).** Over `ℂ(t)`:
- existential/Diophantine decidability over the continuous, smooth, and real-analytic one-variable function rings is **established** (prior work in this repository);
- the two currently-proposed shortcuts to **first-order** undecidability — coding arithmetic through a definable unary predicate (Lemma 1), and coding it through a complex absolute value (Proposition 2) — are **both unavailable**;
- consequently `Th(ℂ(t))` decidability remains open, but any undecidability proof must use a definable configuration that is genuinely **unstable** (codes arithmetic), not a tame set like `CM` and not an absolute-value predicate.

## An expected adaptation (not proved here)

(FT)'s decidability mechanism on the ultrametric side suggests that the "linear theory" reduct of `ℂ(t)` — `ℂ(t)` as a `ℂ`-vector space with a predicate for one place valuation `v_P` — should be **decidable**, by reducing to the pair (value group `(ℤ,+,<)`, Presburger-decidable) together with the `ℂ`-vector-space data, with `v_P` a surjection `ℂ(t)^× → ℤ`. We state this only as an expectation: the global-field case is Fehm–Touchard's theorem, and transporting their quantifier elimination to the non-global base `ℂ(t)` (algebraically closed residue field) is not carried out here.

## Open questions

- Decidability of `Th(ℂ(t))` (and even of `Th(ℂ(t))` as a pure field) — open, untouched by the two routes above.
- Is the ultrametric linear theory of `ℂ(t)` at a single place decidable (the expected adaptation above)?
- Is there a definable-in-`ℂ(t)` **unstable** subset of `ℂⁿ` that does code arithmetic? Lemma 1 says this is what an undecidability proof must find; (S) rules out the CM candidate.

## Credits

- T. Scanlon, *Decidability of some complicated structures definable in `ℂ(t)`*, arXiv:2508.17485 — input (S).
- A. Fehm, P. Touchard, *Linear theories of global fields with absolute values*, arXiv:2603.24720 — input (FT).
- Background: effective André–Oort; Zilber–Pink (both discussed in (S)); our prior one-variable function-ring H10 decidability.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
