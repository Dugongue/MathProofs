# Finite decision rules from logical compactness

[Proofs in Lean](LogicCompactness.lean) · Lean 4.33.0 with Mathlib

Suppose a theory T describes the allowed worlds. Each question q asks whether a formula holds. Each action a has a formula saying when it is valid. A world may have many valid actions.

**Finite reduction.** Suppose that for each world satisfying T, one action works for every T-world with the same full record of answers. Then there are finite lists of axioms B from T, questions S and actions R such that every record on S realized under B has a common valid action in R. This applies even to worlds violating some omitted axioms.

The lists are represented by finite sets. The conclusion gives a lookup table on realized records by choosing one witness per record. No effective bound or algorithm for finding the sets is asserted.

## Why three finite sets suffice

1. Fix a world x and its action. If no finite set of answers forced validity, every finite fragment of the signed record of x together with the negation of validity would have a model. Compactness would produce a counterexample agreeing with x everywhere.
2. Package each resulting finite test as a conjunction. Their negations have no common model. A finite subfamily already has no model by compactness. Take the union of the selected tests' questions and keep their actions. Any world passing a selected test shares that action with every world agreeing on the union.
3. To handle T, temporarily ask about each axiom too. Permit a fallback action reporting a violated axiom. Retain both the axioms asked by the finite tests and the axioms named by selected fallback actions. The first group makes all retained axiom answers constant. The second rules out every selected fallback.

The converse needs only questions about axioms and actions reporting their failure. For an unsatisfiable theory every world can report a failed axiom, and this choice works throughout its full record. A finite action range gives a finite unsatisfiable subtheory. Thus the restricted panel principle in `compact_iff_panels` characterizes compactness.

## Specialization to first-order deduction

The starting point is [aiju's EFOC development](https://gist.github.com/aiju/ae2fff70177953ce036aaeaac15880ef/5177706d7f1b32b01b830a5f1cd8e341600eff38), especially `compactness` and `proves_iff_entails`. The common-action condition comes from the finite decision tree argument in `EngineCoverage.compactCoverage` (UEGeo1216Compact). The proof here uses logical compactness directly, without a topology on structures.

Take worlds to be pairs of a structure and valuation. Interpret formulas by satisfaction, use negation and conjunction, and take truth to be the negation of falsity. EFOC compactness supplies the semantic hypothesis. For a target formula P determined on T by the full question record, use the two actions P and its negation. Disjoin the signed conjunctions of the retained records classified true, taking the empty disjunction to be falsity. The resulting formula D satisfies P ↔ D in every B-world, so EFOC completeness gives a deduction of P ↔ D from B. This last deduction is a mathematical application. The Lean file proves the abstract results independently and does not import the gist.

## A second application

`induced_diagram` starts with fixed names and formulas encoding separation and both truth values of each ordered pair of a relation. If every finite set of names admits an induced realization over a base theory, some single model realizes all names injectively and preserves and reflects the relation. Finite realizations may live in unrelated structures. An infinite index set forces an infinite model. The coding hypothesis matters because compactness alone does not supply names or formulas for arbitrary relations.
