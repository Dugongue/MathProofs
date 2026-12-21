# A new HypoWorld axis: BQP versus PP

Fix total languages and the standard uniform finite-gate quantum circuit model. The conjectural axis is `BQP ≠ PP`; the proved inclusion is `BQP ⊆ PP`. This axis was absent from the 116-proposition December 4 HypoWorlds ledger, although that ledger included `PostBQP = PP` and other quantum statements. A November 2026 primary research paper still treats the separation as a hypothesis, and we found no unrelativized resolution in the primary sources checked through December 21, 2026. This is a status report, not a proof of openness. [Goldin–Lombardi–Morimae (2026)](https://arxiv.org/abs/2611.05303); [Hiroka–Hsieh–Morimae (2025), Theorem 1.3](https://arxiv.org/html/2507.01292v1).

Let `Z(A)` be the integer weighted stabilizer count of the diagonal cubic tensor over `F₂` from the companion self-contained proof; it equals the `0–1` permanent. Let `QZ` mean a uniform bounded-error quantum polynomial-time algorithm that outputs the **exact integer** `Z(A)` with success probability at least `2/3` on every input. Valiant's counting completeness and amplified threshold binary search give `QZ ↔ BQP = PP`.

An equivalent quantum observable is the exact acceptance probability of an explicitly encoded Hadamard–Toffoli circuit, returned as a rational number with bounded output error. A uniform bounded-error quantum polynomial-time algorithm for this task would recover `#SAT` from the circuit that puts Boolean assignments in uniform superposition and reversibly tests the formula, so it implies `BQP = PP`. Conversely, the acceptance probability has a polynomial-bit dyadic numerator given by a difference of two `#P` path-pair counts. Under `BQP = PP`, amplified threshold queries recover that numerator by binary search. This equivalence concerns an algorithm whose **output** is an exact rational with bounded success probability, not an `EQP` algorithm.

For completeness, write `D=∑_i e_i⊗e_i⊗e_i`. If `(P,Q,R)` stabilizes `D`, its third-coordinate matrix slices satisfy `P diag(R_{k,*})Qᵀ=E_{kk}`. Since the rows of invertible `R` span all diagonals, each rank-one outer product of corresponding columns of `P` and `Q` must be diagonal. Over `F₂` it is a coordinate matrix, so `P=Q` is a permutation matrix; the slice equations force `R` to be the same matrix. Conversely common permutation triples stabilize `D`. Weighting the positions where `P` has a one by the entries of `A` gives one permanent monomial per permutation, hence `Z(A)=perm(A)`.

## True world: BQP ≠ PP

- `QZ` is false: exact integer output of this weighted stabilizer count cannot be obtained by a bounded-error polynomial-time quantum algorithm. The same holds for exact `0–1` permanent output.
- `P ≠ PP`, since `P ⊆ BQP ⊊ PP`. This excludes deterministic polynomial-time exact output of `Z`.
- `BQP ⊊ PostBQP`, by the proved equality `PostBQP = PP`.
- Agnostic quantum distribution learning with KL divergence is hard in the precise sense of Hiroka–Hsieh–Morimae, Theorem 1.3. Their result supplies a separate learning-theoretic characterization of this world.
- The existence of one-way puzzles is **not** forced: the same authors explicitly leave the converse from `PP ≠ BQP` to one-way puzzles open. Their known implication runs from one-way puzzles to this separation.

## False world: BQP = PP

- `QZ` holds. A quantum algorithm can recover each output bit by amplified `PP` threshold tests; the output is an exact integer with bounded failure probability, not an `EQP` computation.
- `BQP = PostBQP`. Postselection adds no total-language decision power in this world.
- `PH ⊆ BQP`, by Toda's `PH ⊆ P^PP` and closure of BQP under polynomially many amplified adaptive calls.
- The agnostic KL-learning hardness statement of Hiroka–Hsieh–Morimae is false; their Theorem 1.7 gives a QPT learner in the corresponding statistical-distance model from `PP ⊆ BQP`.
- One-way puzzles cannot exist, by contrapositive of their established implication from one-way puzzles to `PP ≠ BQP`.
- The QCCC key exchange, QCCC commitments, and two-round quantum key-distribution primitives that Goldin–Morimae–Mutreja–Yamakawa reduce to one-way puzzles cannot exist in their stated cryptographic models. This does not concern ordinary information-theoretic QKD.
- `P = PP` is **not** forced by these implications. The subworld `P ≠ PP` has quantum exact output of `Z` and no deterministic exact output; whether that subworld is realized is not decided by this Boolean closure.

The classical FPRAS for nonnegative permanent still approximates `Z(A)` on these inputs in both worlds. Its relative approximation guarantee does not supply exact output. Neither world is selected by the diagonal-tensor identity or by finite assignment counts alone.

Crossing the new separation axis with `P = PP` and existence of one-way puzzles gives exactly four Boolean cells compatible with the implications above:

| `BQP ≠ PP` | `P = PP` | One-way puzzles | Exact output of `Z` |
| --- | --- | --- | --- |
| false | false | false | quantum, not deterministic |
| false | true | false | deterministic and quantum |
| true | false | false | neither deterministic nor bounded-error quantum |
| true | false | true | neither deterministic nor bounded-error quantum |

These are assignments in the stated implication system. The table does not assert that all four have mathematical or oracle models. In particular, the missing implication from `PP≠BQP` to one-way puzzles remains open in the cited learning paper.

Hiroka–Hsieh–Morimae Theorem 1.1 supplies a sufficient route into the fourth row: **average-case hardness of proper quantum distribution learning in their stated model** is equivalent to the existence of one-way puzzles. Under that hardness premise, `BQP ≠ PP` follows and bounded-error quantum exact output of `Z` is excluded. This does not identify the weaker agnostic KL-learning hardness with one-way puzzles; Theorem 1.3 characterizes `BQP ≠ PP` through that different notion.

In particular, this gives a sufficient chain from a scoped learning hardness statement to a classical counting separation: proper quantum distribution learning hard on average ⇒ one-way puzzles exist ⇒ `BQP ≠ PP` ⇒ `P ≠ PP`. Every arrow has the cited scope; no claim about `P` versus `NP` follows from this chain alone.

There is an oracle witness for the class relation in the first row: Aaronson reports an oracle with `P=NP≠BQP = PP`. This shows that `BQP = PP` need not imply `P = PP` by relativizing reasoning. It does not decide the unrelativized world or, by itself, the one-way-puzzle coordinate. [Aaronson, BQP After 28 Years](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.FSTTCS.2021.1).

## Status of the older algebraic axis

The November 2026 permanent circuit lower-bound preprint reports a separation outside characteristic two. **Assuming that reported theorem in its stated circuit model**, polynomial-size integer arithmetic circuits for the permanent are ruled out: reducing any such circuit modulo three would contradict the lower bound. This run did not independently audit the preprint. The reported algebraic separation does not decide the Boolean `BQP` versus `PP` axis, because polynomial-time numerical output and polynomial-size symbolic arithmetic circuits are different assertions. [OpenAI, November 23 edition](https://github.com/openai/math/blob/main/preprints/VP-and-VNP-are-different-November-23-2026/README.md).

## Sources for inherited implications

- L. G. Valiant, [The Complexity of Computing the Permanent](https://www.cs.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf), *Theoretical Computer Science* 8 (1979), 189–201.
- L. M. Adleman, J. DeMarrais and M.-D. Huang, [Quantum Computability](https://epubs.siam.org/doi/10.1137/S0097539795293639), *SIAM Journal on Computing* 26 (1997), 1524–1540.
- L. Fortnow and J. Rogers, [Complexity Limitations on Quantum Computation](https://arxiv.org/abs/cs/9811023), *Journal of Computer and System Sciences* 59 (1999), 240–252, for the counting representation of quantum acceptance probabilities.
- S. Aaronson, [Quantum Computing, Postselection, and Probabilistic Polynomial-Time](https://arxiv.org/abs/quant-ph/0412187), *Proceedings of the Royal Society A* 461 (2005), 3473–3482.
- S. Toda, [PP is as Hard as the Polynomial-Time Hierarchy](https://epubs.siam.org/doi/abs/10.1137/0220053), *SIAM Journal on Computing* 20 (1991), 865–877.
- T. Hiroka, M.-H. Hsieh and T. Morimae, [Hardness of Quantum Distribution Learning and Quantum Cryptography](https://arxiv.org/html/2507.01292v1), arXiv:2507.01292 (2025), Theorems 1.1, 1.3 and 1.7.
- E. Goldin, T. Morimae, S. Mutreja and T. Yamakawa, [CountCrypt: Quantum Cryptography between QCMA and PP](https://arxiv.org/abs/2410.14792), arXiv:2410.14792v3 (2025), for the implication from one-way puzzles to `PP≠BQP`.

The learning and cryptographic crossover uses the cited preprints in their stated models; their proofs were not independently audited in this run.
