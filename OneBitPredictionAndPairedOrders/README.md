# One-bit prediction and paired orders

These four research notes study the [first-negation prediction problem](../SparseSliceChartsAndNegationComplexity/structure.md#2-predicting-one-gate-on-one-input). P versus NP remains open. The reductions and lower bounds are proposed proofs for independent review. No historical priority is claimed.

## The main result

Let $n=2M-1$ with $M=2^r\ge8$. A target and two candidate circuits are given. Both candidates use at most $r$ NOT gates, the target requires exactly $r$, and at least one candidate computes it. The problem asks for the first NOT output at $p=1^M0^{M-1}$ in **any** correct implementation within budget. It need not identify a candidate.

[One-bit prediction on sparse implications](structure.md) gives a threshold **inside 2-CNF**.

| Maximum occurrences per variable | Deciding if the budget suffices | Predicting one gate under the promise |
|---|---|---|
| Two | Polynomial time, including construction when feasible | Polynomial time |
| Three | coNP-complete | Polynomial time if and only if P = NP |

The hard targets consist of precedence implications and one isolated negative unit. They all have a satisfying assignment. The problem is whether there is a chain of assignments along which the output changes in a specified way. Two candidates can be supplied whose first NOT gates differ on precisely two fixed inputs. The number of inputs where each candidate's **final** output disagrees with the target equals the number of satisfying assignments of the corresponding source formula.

The key construction orders vertices in consecutive pairs. Each pair is joined by an arc and every completed prefix is an ideal. Equivalently, one seeks a perfect matching of the underlying graph such that contracting its edges and removing internal arcs leaves a DAG. [Section 6](structure.md#6-counting-matchings-with-acyclic-contraction) gives a parsimonious reduction for counting such matchings. All perfect matchings before this last test consist of independent local choices. The contraction condition alone makes their count #P-complete on the constructed family. The underlying graph can be bipartite with maximum degree three. The associated matching polynomial is VNP-complete under projections in every characteristic.

## Changing the notion of an answer

[Exact counting classifications](counting.md) analyzes the same forced bit. Here are selected equivalences for the full promise, including instances with two correct candidates.

| Existence of a uniform prediction procedure | Equivalent assertion |
|---|---|
| Deterministic polynomial time | $\mathsf P=\mathsf{NP}$ |
| Nonempty polynomially verifiable certificates giving only valid bits | $\mathsf{NP}=\mathsf{coNP}$ |
| Exactly one valid certificate pair in the verifier's support | $\mathsf{NP}=\mathsf{coNP}=\mathsf{UP}$ |
| Exact GapP value | $\mathsf{NP}\subseteq\mathsf{SPP}$ |
| Exact ratio of GapP values, denominator nonzero on promised inputs | $\mathsf{NP}\subseteq\mathsf C_{=}\mathsf P$ |
| Exact parity value | $\mathsf{NP}\subseteq\oplus\mathsf P$ |
| Globally bounded dyadic GapP estimate with the stated accuracy | $\mathsf{NP}\subseteq\mathsf{AWPP}$ |

The proof uses a signed weight at each branch of a SAT search. Two live branches may break the promise, yet their coefficients still sum to one. This is why the hypothesis of an exact signed predictor is as strong as an SPP test for all of NP. Existing signed algorithms for particular isomorphism problems or [geometrically structured witness sets](../SparseSliceChartsAndNegationComplexity/counting.md) do not supply that hypothesis.

Removing ties makes certificates and exact ratios easy. Deterministic prediction still characterizes P = NP. Requiring the supplied output functions to differ at most once instead gives the deterministic promise-Unique-SAT question. Distinguishing these restrictions matters because a pair of circuits can differ very little at the first gate and widely at the output.

## What the circuit and algebraic lower bounds measure

[The cost of the first negations](circuits.md) characterizes partial circuits through their first several NOT gates by separators on selected layers of the cube. Even when one correct implementation is supplied, deciding whether a particular first-gate value can be reversed is coNP-complete. A separate result uses explicit description templates in which the variable slots contain only uncomplemented parameter bits. With one variable odd layer below the observation, the forced first inputs capture all of $\mathsf{NP}\cap\mathsf{coNP}$. Parity alone forces $\log_2 n-O(1)$ NOT gates in the predictor regardless of size, where $n$ is target arity. The quantitative size tradeoff in Section 5 uses an external sparse matching theorem. A weaker estimate from Rao is stated separately.

[Formal complexity of predicting the first negation](algebra.md) fixes two candidates and lets only the target description vary. On a fully promised subcube the forced answer is a linear-size Boolean predicate. Nonetheless its table has exponential rank across every balanced split of the free coordinates over every field. The multilinear polynomial of the restricted answers is VNP-complete under projections over fields of size greater than two. The note gives an extension-field circuit reduction over the two-element field. The same table occurs in the local algebra of a fixed optimal tensor tuple. Its formal difficulty coexists with an easy Boolean rule. The quantitative general arithmetic circuit consequence uses the external Hamiltonian-cycle preprint cited there.

## What remains

The positive construction at degree two works because each path or cycle has at most two possible perfect matchings. At degree three the choices are still local in the hard family, but the acyclicity condition couples them. A general polynomial-time selector in this family would decide SAT. A lower bound excluding every such selector would separate P from NP. The proven restrictions on negations, tensor factorizations, signed query models and formal polynomials each constrain a different resource. None excludes general polynomial-time selection.
