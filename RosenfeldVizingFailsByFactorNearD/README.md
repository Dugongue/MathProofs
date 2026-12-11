# Rosenfeld's generalization of Vizing's theorem fails for every d ≥ 10^8, by a factor d/log²d

Status: written proof, not independently audited.

## Summary

Rosenfeld's conjecture (Open Problem Garden): a simple d-uniform hypergraph in which every (d−1)-set lies in at most r edges has an (r+d−1)-edge-colouring in which edges sharing d−1 vertices get different colours. For d = 2 this is Vizing's theorem. Left to Solve accepted a Lean refutation (by bufoproover, submitted by @deetilya) at d = 2^128.

This package:

1. **Fidelity.** The Lean statement is the OPG conjecture: `(e ∩ e').card = d - 1` is the same as "share d−1 vertices" because distinct d-sets meet in at most d−1 points; `Finset (Finset V)` rules out multi-edges (simple); the palette is `Fin (r + d - 1)`; `2 ≤ d`, with d = 2 being Vizing. No gap found.
2. **Reconstruction.** The Lean proof, in clean mathematics: edges are the words x ∈ [n]^d, conflicts are Hamming-adjacent words, the codegree is the maximum line load; a random half of the grid has line loads ≈ n/2 while, by a Kleitman–Winston container argument and Cauchy–Schwarz supersaturation, its independent sets have size ≲ 0.59·n^{d−1}. Parameters: d = 2^128, n = 2^192, r = 3·2^190, and χ ≥ (16/19)·2^192 ≈ 1.12 r.
3. **Reformulation (Lemma 0.1).** The colouring number is the chromatic index of the *facet hypergraph*: a linear d-uniform hypergraph of maximum degree r.
4. **Theorem A (new).** For every d ≥ 10^8 there is a d-uniform hypergraph of codegree r with colouring number at least d·r/(54000 ln²d), which is more than r + d − 1. Greedy gives at most d(r−1)+1, so the true worst case is d·r up to a factor O(log²d).
5. **What survives.** The conjecture holds for d = 2 and for r ≤ 2. For fixed d, Pippenger–Spencer gives (1+o(1))r; Theorem A shows the o(1) cannot be uniform in d.
6. **Complexity.** Deciding colourability with k = r colours is NP-complete for each fixed d ≥ 2 (a cone over Holyer's cubic graphs). The threshold k = r + d − 1 is open for d ≥ 3.

## Main theorem

**Theorem A.** Let d ≥ 10^8, n = d^4, p = 1200 ln(10n) ln(e n d)/d. A p-random subset A ⊆ [n]^d exists with all line loads < 1.1pn and χ(H(d,n)[A]) ≥ 0.737n. The hypergraph with vertex set [d]×[n] and edges {(i, x_i)}, x ∈ A, has codegree r < 1.1pn and colouring number ≥ d r/(54000 ln²d) > r + d − 1.

## Comparison

| Question | Previous best | Ours | Status |
|---|---|---|---|
| Is the Lean statement Rosenfeld's conjecture? | "statement being verified" | Yes, faithful on every point checked (overlap, simplicity, palette, d range) | written check |
| Smallest d known to fail | d = 2^128 (Lean, Left to Solve) | every d ≥ 10^8 | written proof |
| Size of failure | χ ≥ 1.12 r at one (d, r) | χ ≥ d r/(54000 ln²d) for every d ≥ 10^8 | written proof |
| General upper bound | d(r−1)+1 (greedy) | tight up to O(log²d) | written proof |
| Fixed d, r → ∞ | — | (1+o(1))r by Pippenger–Spencer; not uniform in d | cited + written |
| Holds for | d = 2 (Vizing) | also r ≤ 2, with equality at K_{d+1}^{(d)} | written proof |
| Complexity at k = r | — | NP-complete for every fixed d ≥ 2 | written proof |
| Complexity at k = r + d − 1, d ≥ 3 | — | open | open |
| Explicit counterexample | none (counting proof) | none (probabilistic proof) | open |

## Open questions

- d = 3, and every d below 10^8: does (R) hold? Both known refutations need d large, because the container slack εd must beat the fingerprint entropy.
- An explicit (non-random) counterexample, e.g. an algebraic subset of [q]^d whose independent sets are below n^{d−1}·(density).
- Remove the log²d: is max χ/r = Θ(d)?
- For fixed d ≥ 3, is χ ≤ r + O_d(1)? Is it r + d − 1 + O(1)?
- Complexity of deciding colourability with r + d − 1 colours, d ≥ 3; hardness of approximation within d^{1−δ} when d is part of the input.

## Credits

- Conjecture: Moshe Rosenfeld, as recorded in the Open Problem Garden, "A generalization of Vizing's Theorem?" (openproblemgarden.org/op/a_generalization_of_vizings_theorem).
- Lean refutation: proof by GitHub user bufoproover (open-math-agents PR #198341), submitted by @deetilya in PR github.com/lefttosolve2/open-math-agents/pull/252142; formal statement by ishaanzee; accepted on Left to Solve (lefttosolve.com/p/opg-a-generalization-of-vizings-theorem).
- V. G. Vizing (1964); N. Pippenger and J. Spencer, J. Combin. Theory Ser. A 51 (1989); I. Holyer, SIAM J. Comput. 10 (1981); the container method of Kleitman–Winston.
