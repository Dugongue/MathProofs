# Fidelity audit of eight Left to Solve logic and Busy Beaver results

We audit eight Lean results accepted on Left to Solve, all pending statement verification, on Busy Beaver, incompleteness and decidability. Of the eight:

- **one is vacuous**: the formal statement is only the undecidability of the halting problem;
- **one is vacuous for its intended instances**: an ω-rule in the abstraction forces every countable instance to be finite, so no theory of arithmetic qualifies;
- **three are weakened to trivial lemmas**;
- **one is faithful but trivial**;
- **two are faithful and substantive**. These are treated in separate packages.

## Main theorems

**Theorem 1 (MathOverflow 363473).** In the `ProvabilitySystem` abstraction of the Lean statement, the Lindenbaum algebra is always a *complete* Boolean algebra, because `forall_intro` is an ω-rule over all meta-functions `Form → Form`. Hence every instance with countably many formulas has a *finite* Lindenbaum algebra.

**Corollary 2.** No consistent recursively axiomatized theory containing arithmetic is an instance. The universal half of the Lean theorem says nothing about the systems the question asks about. The Lean witness is the 8-element Magari algebra of a 3-point Gödel–Löb frame.

**Propositions 3–5 (Math Stack Exchange 4932367).**

- `Σ(n+1) ≥ Σ(n) + 1`.
- Every computable checker that accepts the true values of `Σ` also accepts false values at infinitely many `n`.
- A sound c.e. theory proves values of `Σ(n)` for only finitely many `n`.

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| MathOverflow 515596 | halting problem undecidable (`ComputablePred.halting_problem`) | **vacuous**: no state counts, no Busy Beaver | a universal machine's size gives no BB independence, because BB uses blank-tape runs; the known ZF/ZFC threshold is 159 states (ZF159) | answer classical |
| Math Stack Exchange 4932367 | an unused state preserves runs, so weak BB monotonicity | **weakened**, trivial | strict monotonicity; no computable self-consistency checker is eventually sound; a sound theory fixes only finitely many values | written proof, not independently audited |
| MathOverflow 363473 | Gödel II and `S ⊬ D` for all `ProvabilitySystem`s, plus a witness | **vacuous for intended instances** (Theorem 1) | countable instances have finite Lindenbaum algebras; arithmetic is excluded | written proof, not independently audited |
| MathOverflow 257015 | exhaustive search decides existence of `srg(3250,57,0,1)` | faithful as an example; trivial | none needed; Moore graph of degree 57 still open | known (Elkies) |
| MathOverflow 225204 | meta-decidability of finite Hilbert systems is undecidable | faithful | **Σ⁰₃-complete** (package HilbertSystemDecidabilityIsSigma3Complete) | written proof, not independently audited |
| MathOverflow 452326 | some decidable `(ℕ;+,A)` is not finitely axiomatizable over induction | faithful | short proof with `A = {2^{k!}}`; Q2 needs nonstandard models (package DecidablePlusExpansionNotFinitelyAxiomatizableOverInduction) | written proof, not independently audited |
| MathOverflow 325219 | repeated-squaring table vs computation in a free semigroup | **weakened** toy instance | none; succinct-input blowup is classical (Galperin–Wigderson, Papadimitriou–Yannakakis) | known |
| MathOverflow 57828 | Shannon counting plus binary searches, for an abstract measure | **weakened**: no classes, no `P = NP` hypothesis | none; Kannan and Miltersen–Vinodchandran–Watanabe | known |

## Status

Written proof, not independently audited.

## Open questions

1. Is there a natural repair of the MathOverflow 363473 abstraction? For example: `forallForm` restricted to a countable family of definable `P`, with `forall_intro` replaced by a single internal axiom. Gödel II and `F ⊬ D` should still be provable, and PA should be an instance.
2. Which Lean-accepted Left to Solve statements quantify over structures with infinitary closure rules, and so collapse in the same way?

## Credits

- **MathOverflow 515596** (Adam Wegert). Left to Solve contributor @cdev9, PR #183705.
- **Math Stack Exchange 4932367** (mavzolej). Left to Solve contributor @DanielZagaynov, PR #201484. The statement header credits the formalization to @Genbox.
- **MathOverflow 363473** (Ivan Meir). Left to Solve contributor @kent234535, PR #235931.
- **MathOverflow 257015** (example suggested by Noam Elkies). Left to Solve contributor @IvanWest33, `mo-257015.lean`.
- **MathOverflow 225204** (J Marcos; answer by Lin Jin). Left to Solve contributor @mjkang-estrella, PR #232733.
- **MathOverflow 452326** (Noah Schweber; comment by Fedor Pakhomov). Left to Solve contributor @Toolbloxindex, `mo-452326.lean`.
- **MathOverflow 325219** (ACGT). Left to Solve contributor @AndrewG179, `mo-325219.lean`.
- **MathOverflow 57828** (answer by Emil Jeřábek). Left to Solve contributor @vadimloginov, PR #249875.
- ZF159: E. Glazer's archived busy-beaver constructions.
- Church's system P₂; Rado (1962) on Busy Beaver.
