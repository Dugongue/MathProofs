# A decidable expansion of (ℕ, +) that is not finitely axiomatizable over induction

MathOverflow 452326 (Question 1) asks: if `𝔑_A = (ℕ; +, A)` has a decidable theory, must some finite `{+, A}`-theory `T`, together with the full induction scheme, axiomatize `Th(𝔑_A)`?

The answer is **no**. A Lean disproof was accepted on Left to Solve (lefttosolve2/open-math-agents PR for `mo-452326.lean`, contributor @Toolbloxindex, pending statement verification). That proof is about 2,600 lines. Its counterexample is the set of powers `2^{s_i}` with factorial gaps `s_{i+1} − s_i = 1 + i!`, and it proves decidability by an automaton argument built from scratch.

This package gives:

- a fidelity audit of the Lean statement;
- a short written proof, with `A = {2^{(k+1)!}}`, built from Büchi's binary interpretation, Elgot–Rabin decidability and MSO pumping;
- a proposition showing why the same method cannot reach the stronger Question 2.

## Main results

**Theorem 3.** Let `A = { 2^{k!} : k ≥ 1 }`. Then `Th(ℕ; +, A)` is decidable, and no finite `T` satisfies `T ∪ Ind ⊨ φ ⇔ φ ∈ Th(ℕ; +, A)`.

**Proposition 4.** Suppose `A` satisfies the hypothesis of Question 2: `χ_A` is strongly representable in `S₀ + Ind` for some finite true `S₀`. Then a single true sentence pins `A` down among all standard expansions `(ℕ; +, B)`. So every counterexample to Question 2 needs nonstandard models.

**Corollary 5.** For the `A` of Theorem 3, `χ_A` is not strongly representable over any finite true `S₀ + Ind`. So this `A` says nothing about Question 2.

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| MathOverflow 452326, Q1 | Lean disproof: some decidable `(ℕ; +, A)` with `A` unary is not finitely axiomatizable over induction | **faithful** (checked below) | short written proof with `A = {2^{k!}}`; same mechanism | written proof, not independently audited |
| MathOverflow 452326, Q2 | not stated in Lean | — | every standard-model argument is blocked (Prop. 4) | open |

**Fidelity check of the Lean statement.**

- The language is `{+, R}` with no constants, as in the question.
- Zero and one are defined as in the question's intent, and induction is guarded by `Zero(z) ∧ One(o)`. The guard is harmless. Adding the true sentence `∃z∃o (Zero(z) ∧ One(o))` to `T` makes the guarded scheme equivalent to the usual one, and a refutation of the guarded version for *all* finite `T` covers such `T`.
- Parameters are allowed in the scheme.
- Decidability is `ComputablePred` on Mathlib's injective sentence coding.
- "Axiomatizes" means equality of semantic consequences over nonempty models.

We found no gap.

**Novelty.** The negative answer to Q1 was sketched in a MathOverflow comment by Fedor Pakhomov (August 2023, using `B = {n²}` with MSO decidability). The comment also noted that the method does not help with Q2. The Lean proof is, to our knowledge, the first complete proof. The written proof here is a short complete version.

## Status

Written proof, not independently audited.

## Open questions

1. Question 2 of MathOverflow 452326 remains open. By Proposition 4, a counterexample must control nonstandard models of `T + Ind` for every candidate `T`.
2. Suppose `Th(𝔑_A)` is decidable and some true sentence `τ` satisfies `𝔑_B ⊨ τ ⇒ 𝔑_B ≡ 𝔑_A` for all `B`. Is `Th(𝔑_A)` then finitely axiomatizable over induction? This is the converse of the standard-model lemma.
3. Characterize the unary `A ⊆ 2^ℕ` (equivalently, exponent sets `S` with decidable MSO theory) for which `Th(ℕ; +, A)` is finitely axiomatizable over induction. The proof of Theorem 3 gives a negative case whenever `S` has unboundedly long gaps and changing one long gap by the pumping period changes the multiset of gap lengths; ultimately periodic `S` are the natural candidates for positive cases, but we have not checked them.

## Credits

- Question: MathOverflow 452326 (Noah Schweber). Comment sketching the negative answer to Q1 and the Q2 obstruction: Fedor Pakhomov.
- Lean disproof: Left to Solve contributor @Toolbloxindex, statement and proof `mo-452326.lean` in lefttosolve2/open-math-agents.
- Classical inputs: Büchi (automata for addition in base 2), Elgot–Rabin (1966, decidability of the monadic theory of `(ℕ, <, {n!})`), and the composition method (Shelah; Thomas 1997).
