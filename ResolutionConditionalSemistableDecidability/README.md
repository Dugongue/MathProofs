# Resolution-Conditional Semistable Models and the Existential Theory of Laurent-Series Fields

**Status.** Written proof of the logical/reduction content; the geometric existence
inputs are explicitly *conditional* and not independently audited. Mixed positive and
negative result.

## What this is

Two recent conditional theorems rest on the same large machine — the *Resolution*
development attributed to Bhatt and Kollár:

* **(S)** existence of strictly semistable formal models for smooth, quasi-compact,
  separated, locally algebraizable rigid spaces, dominating any given model
  (conditional on one ideal statement extracted from *Resolution*); and
* **(D)** decidability of the existential theory of the Laurent-series field
  `F_q((t))` (and the power-series ring `F_q[[t]]`) in the ring language with a
  symbol for `t`, by the theorem of **Denef–Schoutens**, conditional on resolution
  of singularities in characteristic `p`.

This note pins down *which facet of the resolution machine each one needs*, assembles
the positive conditional chain that (D) feeds into our decidability project, and then
records an honest **negative** finding: the narrow ideal lemma used by (S) is **not**
the embedded-resolution statement that (D) requires, so neither conditional theorem
reduces to the other. They are siblings over a common foundation, nothing stronger.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | If *Resolution* delivers strong (embedded) resolution for finite-type `F_p`-schemes, then `Th_∃(F_q((t)), t)` and `Th_∃(F_q[[t]], t)` are decidable for every prime power `q`. | PROVED given the resolution hypothesis (Denef–Schoutens), reduction re-derived |
| 2 | Under the same hypothesis, the Diophantine decision problem for the Manin projective-scheme correspondence over `F_q[[t]]`/`F_q((t))` is solvable; and a batch of our equicharacteristic-`p` conditional results (those that reduce to an `F_q((t))` existential oracle) become unconditional. | PROVED given the hypothesis |
| 3 | The ideal statement that the semistable-model theorem (S) extracts from *Resolution* does **not** entail the embedded-resolution statement needed for (D); and (S) by itself does not yield `Th_∃(F_q((t)))` decidability. | PROVED (structural, negative) |
| 4 | Over a `p`-adic base field the semistable-model theorem adds nothing to existential decidability, which already holds unconditionally; the decidability-relevant base is the equicharacteristic field `F_q((t))`. | Observation, unconditional |

See `Proof.md` for full statements and arguments.

## Open questions

* Does the specific *Resolution* ideal lemma used for semistable reduction imply, or
  follow from, Hironaka-style embedded resolution / principalization over `F_p`?
* Can strictly semistable models of affinoids over `F_q((t))` be used *directly*
  (via Greenberg's theorem on the normal-crossings special fibre) to give an
  independent decision procedure for `Th_∃(F_q((t)))`, bypassing embedded resolution?

## Credits

The semistable-model statement and its conditionality on the *Resolution* development
are due to the cited December 2026 preprint (arXiv:2612.00746); we use it only as a
black box and reproduce no part of its proof. The conditional decidability of
`Th_∃(F_q((t)))` on characteristic-`p` resolution is the theorem of Denef and
Schoutens. The existential decidability of `p`-adic fields is classical
(Ax–Kochen–Ershov, Macintyre). Errors in the matching analysis are ours.
