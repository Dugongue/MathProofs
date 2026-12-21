# Signed pair crossing in the HypoWorlds implication atlas

The December 4 atlas has 116 named propositions and 100 named implication rules. Rules with several conclusions expand to 155 propositional clauses. I propagated every positive and negative singleton, then crossed every pair of singleton branches that survived alone. The table separates the bare rule system from the version fixing its 17 labelled evidence literals.

| Assumptions | Singleton branches without a unit contradiction | Pair conflicts detected among those branches |
| --- | ---: | ---: |
| Named rules only | 231 | 692 |
| Named rules plus 17 evidence literals | 208 | 687 |

Of the 232 signed singleton branches, 24 contradict the evidence version by unit propagation. Among unordered pairs of the 208 surviving branches, excluding a proposition paired with its own negation, 41 of the 687 conflicts assert two positive propositions. Every contradiction has a named clause at the final step. For example, `H ∧ ¬HR` contradicts rule `U01`, which records that a deterministic signed-to-ordinary tensor-isomorphism reduction is also a randomized reduction. The positive pair `H10Q ∧ ZDEF` contradicts `M10`: an existential Diophantine definition of the integers over the rationals would make decidability of rational Diophantine solvability impossible. The `¬H ∧ (P = PP)` contradiction uses the counting-collapse implications in the atlas; its mathematical force remains conditional on those rules and their exact complexity-theoretic scopes.

These are *syntactic consequences of the selected implication system*. A surviving assignment is not a model of a conjectural mathematical world, and a clause conflict only closes a mathematical branch when each premise and implication has independently justified scope. The evidence set itself includes informal results, so the aggregate counts are a research index rather than a list of 687 solved conjectures. The atlas's earlier exhaustive 14-axis projection checks were replayed, giving counts 378 and 22 for its two designated projections; those checks verify the finite counting code on those projections, not the mathematical truth of every source-labelled rule.

## A dated evidence update

The inherited evidence pins do not include the November 2026 [Bhargava–Burungale preprint on a Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). Its stated theorem supplies the `ZDEF` premise. Adding `ZDEF` to the selected evidence forces `¬H10Q` through `M10`; the number of singleton branches without a unit contradiction changes from 208 to 206, and the detected pair-conflict count changes from 687 to 686. These counts compare two *versions of the finite atlas*. The second version is explicitly conditional on the preprint's mathematical claim; this replay does not audit that proof or establish publication priority.

The immediate use of the scan is to select a small conflict, inspect its exact rule chain, and ask whether the proof survives the intended definitions. The companion permanent and depth-four notes apply that standard to concrete crossovers.

## Bounded triple crossing

I crossed both signs of 29 selected axes: `H`, `HR`, `BP`, `PBPP`, `PBQP`, `PNP`, `PPP`, `OWF`, `WEAKETH`, `SH`, `GIP`, `GINPC`, `ZDEF`, `H10Q`, `VPVNPQ`, `PERMZ`, `NONEXPLOWER`, `CIRCNEXP`, `PPBQP`, `SAMPLING`, `MP_Q`, `PPH`, `COUNT`, `POLYFACT`, `FACTOR`, `BPP_SIGNED`, `AP`, `QSIGNED`, and `QORD`. With the same evidence, 56 signed singleton branches and 1,414 unordered pairs have no unit contradiction. Among triples whose three pairs all survive, 61 yield a unit contradiction. This is a bounded scan of the displayed axes, not a claim about all atlas triples.

One such triple is `PBQP ∧ MP_Q ∧ ¬PNP`. Under the atlas's `MP_COMPLETE` premise, `G13` puts NP inside BQP from a quantum algorithm for the specified monophonic-position colouring problem. `Q10` combines that inclusion with P = BQP to yield P = NP, contradicting `¬PNP`. Each pair alone survives this particular unit check. The graph-completeness premise in the inherited evidence is an informal result, so the triple is a conditional dependency, not a new proof of P = NP.
