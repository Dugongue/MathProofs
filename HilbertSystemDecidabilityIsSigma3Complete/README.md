# Decidability of finite Hilbert systems is Σ⁰₃-complete

MathOverflow 225204 asks whether an algorithm can decide, given a finite Hilbert-style system (finitely many axiom schemata and inference rules over a fixed finite propositional signature), whether the logic it defines is decidable. A Lean disproof was accepted on Left to Solve (lefttosolve2/open-math-agents PR #232733, pending statement verification). It shows that the meta-problem is not computable.

We determine its exact complexity: the set of finite Hilbert systems with a decidable derivability problem is **Σ⁰₃-complete**. So the meta-problem is not decidable even with an oracle for `0''`.

## Main theorem

**Theorem 1.** In the fixed signature of the Lean statement, `Dec = { h : Proves h is computable }` is Σ⁰₃-complete under many-one reductions. Its complement is Π⁰₃-complete.

**Proof outline.**

- **Upper bound.** Derivability `Proves h` is c.e. uniformly in `h`, and "a c.e. set is computable" is Σ⁰₃.
- **Lower bound.** A computable map `e ↦ h_e` turns a Turing machine into a deterministic Hilbert system. That system derives input words, the exact time-stamped configurations of the run, and `Hlt(w)` iff the machine halts on `w`. Then `Proves h_e` is computable iff the halting set of `M_e` is computable. This reduces the classical Σ⁰₃-complete set `REC`.

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| MathOverflow 225204 | Lean disproof of `ComputablePred (fun h => ComputablePred (Proves h))` | faithful: fixed finite signature, schemata with simultaneous substitution, effective codings | `Dec` is Σ⁰₃-complete, hence not computable from `0''` | written proof, not independently audited |

**Novelty.** The undecidability of the meta-problem is folklore. The MathOverflow answer sketches it, and Chagrov–Zakharyaschev, *Modal Logic* (1997), gives analogous results for modal and superintuitionistic calculi. We did not find the exact Σ⁰₃ classification for raw Hilbert systems stated, but it follows from standard tools.

## Status

Written proof, not independently audited.

## Open questions

1. Does Σ⁰₃-completeness persist for Hilbert systems of a fixed size, for example with at most `k` rules, or for single-axiom systems with modus ponens as the only rule?
2. What is the complexity of deciding whether `Proves h` is *co-finite*, or *equal to all formulas*? The second is Σ⁰₁. The first appears to be Σ⁰₃ as well.
3. Can the classification be formalized on top of the Lean disproof, using Mathlib's `ComputablePred` and an arithmetical-hierarchy layer?

## Credits

- Question: MathOverflow 225204 (J Marcos). MathOverflow answer sketching the halting-problem encoding: Lin Jin.
- Lean statement and disproof: Left to Solve contributor @mjkang-estrella, lefttosolve2/open-math-agents PR #232733.
- Classical inputs: Rogers and Yates (Σ⁰₃-completeness of `REC`), as presented in Soare, *Recursively Enumerable Sets and Degrees*.
