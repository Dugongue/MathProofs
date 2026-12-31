# Isomorphism certificates and short descriptions of permutation group orders

These are informal mathematical proofs. Throughout, a comparison asks if two objects belong to the same orbit. The principal examples are graph isomorphism and isomorphism of dense finite-field tensors with ordered modes, under either general or special linear changes of basis. The field and the tensor order may vary. The chapters specify their additional input conventions.

## Simulations for unrestricted inputs

Let an original polynomial-time computation make adaptive calls for comparisons and exact stabilizer orders. The simulations allow nondeterminism in that computation. Each row gives a different guarantee.

| Final oracle access | Guarantee for each original accepting path | Proof |
|---|---|---|
| Two parallel classical questions to a total language in $\mathsf{EP}\cap\mathsf{coAM}$ | Exactly one accepting extension | [Positive, Sections 1–2](Positive.md) |
| One classical question to a total language in $\mathsf{EP}\cap\mathsf{coNISZK}$, requiring a negative answer | A known common number of extensions, which may be set to one modulo any supplied integer greater than one | [Positive, Section 5](Positive.md) |
| One coherent bit query to a total language in $\mathsf{NP}\cap\mathsf{coNISZK}$ | One orthogonal perfect quantum witness per accepting path, with exponentially small acceptance on the remaining space | [Fullness](Fullness.md) and [Simulation](Simulation.md) |

The coherent query can also use an oracle in $\mathsf{EP}\cap\mathsf{coNISZK}$ by [Positive, Sections 3–4](Positive.md). In particular a deterministic computation, for either decision, has a unique perfect state when it accepts and zero acceptance when it rejects. The query is part of the verifier. These results leave oracle-free $\mathsf{UP}\cap\mathsf{coUP}$ open.

The proof in Positive also puts any polynomial-time joint predicate of factored stabilizer orders and comparison bits, increasing under divisibility and bitwise increase, in $\mathsf{EP}\cap\mathsf{coAM}$. The verifier can use powers of any common supplied integer base at least two.

## Structural and quantitative results

* [Smart](Smart.md) gives an asymptotically optimal $\Theta(\sqrt{n/\log(n+2)})$ worst-case description length for orders of permutation subgroups of degree $n$, even for graph automorphism orders. Decoding uses only $n$ and the code. It also gives bounds on smart Unique-SAT calls and on the number of affirmative replies.
* [Lines](Lines.md) gives a single final classical question to a language in $M\cap\mathsf{coNISZK}$ with exactly one accepting extension per path for tensor systems with intrinsic lines, even when their common splitting degree is superpolynomial. It also gives smart Unique-SAT decision bounds independent of the field size. A scalar-centroid nonsplit family over $\mathbb F_2$ is already GI-hard.
* [Systems](Systems.md) reduces arbitrary ordered dense tensor systems with ordinary basis changes to one concise scalar-centroid cube under three special linear groups in uniform $\mathsf{TC}^0$. It preserves every transporter and its composition law. The chapter gives separate scope and count formulas for determinant constraints.
* [Order](Order.md) places conjugacy of implicitly specified tensor stabilizers in $\mathsf{SPP}$ and recovers transporter spans and structural subgroup data in $\mathsf{FP}^{\mathsf{SPP}}$.
* [Mixtures](Mixtures.md) proves a tight trade-off between sample count and output length for a single entropy test on hidden uniform sets with one known size. It gives a promise $\mathsf{NISZK}$ result for nonisomorphism.

## Dependencies

[Power-of-two witnesses for graph and tensor isomorphism](https://hexagonmath.org/pdf/2612.11552v1) is a substantial external input to Positive and Order for unrestricted tensors. Those chapters identify the places requiring the internal construction as well as its stated theorems. Fullness and Simulation give the version with an $\mathsf{NP}\cap\mathsf{coNISZK}$ oracle independently of that preprint. The short description theorem uses classification of finite simple groups. The sample lower bound applies to hidden sets and permits no inspection of an underlying graph or tensor. No claim of priority or formal verification is intended.
