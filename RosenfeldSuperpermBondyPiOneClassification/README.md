# Rosenfeld, superpermutations, Bondy: three Π⁰₁ sentences, a failure interval for Rosenfeld, and where each quantity lives

Status: written proof, not independently audited.

## Summary

This package reads the three Left to Solve results of 2026-12-11 together. Each is used as a named input, stated exactly as its Lean statement says:

- **(R̄)** Rosenfeld's generalization of Vizing's theorem is false (Lean `¬ main`, PR #252142), with the parameters of the proof: d = 2^128, codegree r₀ = 3·2^190, colouring number χ ≥ (16/19)·2^192;
- **(S)** for every n > 7 there is a superpermutation on n symbols shorter than Egan's bound (PR #252005);
- **(B)** Bondy's conjecture holds for all k-connected graphs of every order (PR #197934).

The fidelity of the three statements is checked in the companion package ThreeLeftToSolveLeanStatementsAreFaithful.

**Theorem 1 (logical form).** All three statements are Π⁰₁ sentences. Two are true and one is false. Consequences: the refutation of Rosenfeld is provable already in Robinson arithmetic Q; the smallest counterexample to Rosenfeld is a computable number; and for (S) and (B) every single instance (fixed n, fixed k and n) was a finite computation before the Lean proofs, so their content is uniformity in n and in k. For Bondy with fixed k this was already true given Ma–Ning–Zhao's explicit threshold n ≥ 5k² + 7k.

**Theorem 2 (failure interval for Rosenfeld, from the Lean result alone).** Rosenfeld's conjecture fails at every (d, r) with d ≥ 2^128, r ≥ 3·2^190 and r + d ≤ (16/19)·2^192. In particular it fails for every uniformity d from 2^128 to (7/76)·2^192 ≈ 2^188.5. The tool is an apex-padding lemma that keeps the conflict graph and the codegree and raises d by one. The conjecture holds for d ≤ 2 (Vizing) and for r ≤ 2 (greedy), so every counterexample has d ≥ 3 and r ≥ 3. The smallest counterexample has at most 2^320 vertices.

**Theorem 3 (complexity placements).** (a) Given a d-uniform H of maximum codegree r, deciding whether its conflict graph is r-colourable is NP-complete for every fixed d ≥ 2. At the Rosenfeld palette r + d − 1 the problem is in NP, trivial for d = 2 and for r ≤ 2, and has "no" instances for d = 2^128; its hardness is open. (b) The Rosenfeld index ρ(d, r), the worst colouring number over d-uniform codegree-r hypergraphs, satisfies max(r, d+1) ≤ ρ(d, r) ≤ d(r − 1) + 1 for r ≥ 2 and is approximable from below by a computable sequence; (R̄) gives ρ(2^128, 3·2^190) ≥ (64/57)·r. (c) L(n), the minimum superpermutation length, is computable, and {(1ⁿ, ℓ) : L(n) ≤ ℓ} is in NEXP; by (S) and the length of the Lean word, n! + (n−1)! + (n−2)! + n − 3 ≤ L(n) ≤ n! + (n−1)! + (n−2)! + (4/5)(n−3)! + (2n−7)(n−4)!/40 for n ≥ 9. (d) Under Bondy's hypotheses with k fixed, any cycle whose complement contains a k-vertex path is certifiably not longest, and that test runs in polynomial time.

## Comparison

| Question | Previous | Ours | Status |
|---|---|---|---|
| Logical form of the three statements | not stated | all Π⁰₁; R false, S and B true | written proof |
| Proof strength needed to refute Rosenfeld | Lean (Mathlib, reals) | Robinson's Q suffices in principle (Σ⁰₁ completeness), via a witness with more than 2^{2^{135}} edges | written proof |
| Uniformities d at which Rosenfeld is known to fail, using the Lean result only | d = 2^128 | every d in [2^128, (7/76)·2^192] | written proof |
| Necessary conditions for a counterexample | d ≥ 3 (Vizing) | d ≥ 3 and r ≥ 3 | written proof |
| Smallest counterexample | unknown | computable; at most 2^320 vertices | written proof |
| Complexity at palette r | — | NP-complete for each fixed d ≥ 2 | written proof (agrees with the companion package RosenfeldVizingFailsByFactorNearD) |
| Complexity at palette r + d − 1, d ≥ 3 | — | in NP; hardness open | open |
| Class of L(n) | — | computable; L(n) ≤ ℓ in NEXP | written proof |

## Cross-overs with our other lines

- **Decidability frontier.** None of the three is Diophantine over ℚ or a ring; all sit on the Π⁰₁ side with per-instance decidability, except Rosenfeld at fixed (d, r), whose decidability is open (no bound on the size of a minimal counterexample is known as a function of (d, r)).
- **Colouring PCSPs.** The Rosenfeld problem is graph colouring restricted to conflict graphs, which are induced subgraphs of Johnson graphs (Hamming graphs in the d-partite case). Hardness of approximate colouring for general graphs (the FMW theorem) does not transfer automatically, because not every graph is such an induced subgraph (two vertices at distance 2 in a Hamming graph have exactly two common neighbours). Whether PCSP-hardness survives on this class is open.
- **Witnesses in Lean.** (S) carries its witnesses in Lean: base trails and connector cycles for n = 7, 8, 9 are explicit lists. (R̄) carries none: the set A is chosen by counting among 2^{2^{(192·2^128)}}-many subsets. (B) is universal and needs none.

## Open questions

1. Is there an explicit (non-counting) counterexample to Rosenfeld's conjecture of feasible size, say under 10^6 vertices? Is there one with d = 3?
2. Is {(d, r) : Rosenfeld holds at (d, r)} decidable? Equivalently, is there a computable bound N(d, r) on the size of a minimal counterexample?
3. Is the palette-(r + d − 1) colouring problem NP-hard for some fixed d ≥ 3?
4. Can a longest cycle be found in polynomial time under Bondy's hypotheses, for fixed k?

## Credits

Rosenfeld (conjecture, Open Problem Garden); the Lean refutation by GitHub user bufoproover, submitted by @deetilya, PR github.com/lefttosolve2/open-math-agents/pull/252142. Egan; Pantone and Raudvere; the Lean proof by @aleph-rho, PR github.com/lefttosolve2/open-math-agents/pull/252005. Bondy; Ma, Ning and Zhao (arXiv 2606.03696); the Lean proof by @zaileron, PR github.com/lefttosolve2/open-math-agents/pull/197934. Vizing; Holyer (NP-completeness of edge 3-colouring of cubic graphs).
