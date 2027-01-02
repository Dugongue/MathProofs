# Graph and tensor isomorphism in the Complexity Zoo

**The common decision bound** is
$$
 G,\ T,\ S\ \in\ \mathsf{SelfNP}\cap\mathsf{NP}\cap\mathsf{coAM}
              \cap\mathsf{SZK}\cap\mathsf{Low}_2^p .
$$
Here $G$ is graph isomorphism, $T$ is dense three-tensor isomorphism under three independent invertible linear maps, and $S$ is the same comparison with determinant **one in each slot**. The SelfNP statement uses the explicit self-delimiting encodings of [Reciprocal witnesses](Witnesses.md). This bound and the signed span and determinant results below use no earlier tensor counting claims.

**With the earlier tensor counting inputs** the common bound also includes
$$
 \mathsf{EP}\cap\mathsf{MNP}\cap\mathsf{SPP}\cap\mathsf{PostBPP}.
$$
The stronger earlier tensor theorem on unique maximum records additionally gives $\mathsf{UAP}$. For graphs these statements have separate proofs. MNP here specifies positive accepting counts $2^k-1$, and UAP permits alternating moves. Neither means one accepting NP path.

These are mathematical arguments for review. We distinguish cited results, deductions here and results relying on earlier informal proofs. We make no priority claim. A full determination of every class containing each problem would in particular decide whether each belongs to P. The tables give inclusions, some exclusions and explicit implications where exact placement remains unsettled.

## What is being classified?

The [Complexity Zoo](https://complexityzoo.net/Complexity_Zoo) entries for [GI](https://complexityzoo.net/Complexity_Zoo%3AG#gi) and [TI](https://complexityzoo.net/Complexity_Zoo%3AT#ti) also name entire classes of problems with polynomial-time Turing reductions to the corresponding comparison. We write $\mathsf P^G,\mathsf P^T,\mathsf P^S$ for those closures. An algorithm in one of these classes may ask later questions based on earlier replies and may reverse an answer. A witness for positive comparison alone need not certify its whole calculation.

Use simple labeled graphs and three ordered tensor slots with arbitrary positive dimensions, including rectangular and nonconcise inputs. Use the same finite field within a comparison. A field may be fixed, or specified by a prime in binary and a dense monic irreducible polynomial. Dimensions and all entries are explicit. Reject malformed comparisons. The parallel and workspace bounds assume valid field representations as specified in [Resources](Resources.md). No assertion here treats succinct tensors or comparison over arbitrary infinite fields.

Write $A$ for the richer oracle giving the number of actual maps, with sorted prime factors on positive answers, for any of the three problems. A self-comparison gives an automorphism order. The following arrows hold with each field fixed and for the indicated varying-field models.

$$
 G\le_m T\le_m S,\qquad
 \mathsf P^G\subseteq\mathsf P^T\subseteq\mathsf P^S
 =\mathsf P^{G,T,S}\subseteq\mathsf P^A .
$$

For the first arrow [Resources, §6](Resources.md) uses diagonal slices and one adjacency matrix. For the second append one zero coordinate in each slot. Extend any comparison by the reciprocal determinants on those lines. Conversely a padded comparison identifies the intrinsic contraction supports. Its restrictions extend to invertible maps of the original spaces by choosing complementary bases. This proves the reverse implication of that reduction for nonconcise tensors too. Over $\mathbb F_2$ the two tensor actions agree identically. We do not infer the general reverse reduction $S\le_T T$. See [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and [Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135).

## 1. The individual decision problems

| Question | Graphs | Ordinary tensors | Special-linear tensors |
|---|---|---|---|
| Polynomial certificates | Permutation | Three invertible matrices | Three determinant-one matrices |
| Reciprocal certificates | One neighbor per map | One neighbor per map | One neighbor per map |
| Positive perfect simulation | Strict polynomial time | Strict polynomial time | Strict polynomial time |
| Negative perfect simulation | Expected polynomial time | Expected polynomial time | Expected polynomial time |
| Program checker | Decision and exact counts | Map-returning solver | Map-returning solver |
| Deterministic time | Quasipolynomial | $2^{O(\sqrt N)}$ over fixed fields | $2^{O(\sqrt N)}$ over fixed fields |
| Work space, separate algorithm | $O(v\log(2v))$ | $O(N^{2/3})$ over fixed fields | $O(N^{2/3})$ over fixed fields |
| Unambiguous alternation | UAP | UAP via full-order theorem | UAP via full-order theorem |
| Ordinary UP | Unresolved here | Unresolved here | Unresolved here |

Here $N$ denotes input bits and $v$ denotes vertices. The fixed-field tensor times invoke [Qiao and Zhang, Theorem 8.1](https://arxiv.org/pdf/2612.33273#page=77), a preprint. For binary field size parameter $l=\lceil\log_2 q\rceil$ replace $\sqrt N$ by $\sqrt{Nl}$ in the time exponent and multiply the space bounds by $l^{1/3}$. The [resource analysis](Resources.md) also gives parallel verification after guessing the smallest ordinary slot, parameterized bounds and a direct reduction even on one-slice tensors from modular counting of input bits. For every prime $p$ all three problems lie outside nonuniform $\mathsf{AC}^0[p]$. They are hard for NL, PL, fixed modular logspace and DET in the sense given there. These exclusions do not resolve membership in NC or P.

* **Certificates.** [Reciprocal witnesses](Witnesses.md) constructs a single relation on triples of instances. Two vertices of different types determine at most one incident triple, recognizable in polynomial time. Each actual isomorphism at any vertex has a distinct incident triple. In a single language this gives SelfNP. For any one of these problems membership in UP is equivalent to membership in PermUP, even with a fixed-point-free involution of its yes-instances.
* **Protocols.** [Exact simulation](Protocols.md) proves the stated time bounds against deviating verifiers. Both polarities belong to $\mathsf{SZK}=\mathsf{NISZK}^{h}$, with help as in [Theorem 1.2 of Chailloux et al.](https://people.seas.harvard.edu/~salil/research/NIZKhelp-eprint.pdf). Positive instances admit strict perfect simulation. The negative expected-time result is stated separately to avoid any strict-time PZK convention. Plain NISZK does not follow from the help model.
* **Checking.** [Program checking](Checks.md) proves $\mathsf{cofrIP}$ for all three positive problems and $\mathsf{compIP}$ for their complements. GI and every language in its polynomial-time Turing degree belong to Check and have competitive proofs in both directions. This covers the graph count and order bit languages. A valid tensor search response can be randomized into a uniform genuine map even when the proposed solver sometimes fails. A general tensor decision checker does not follow just from this search guarantee.
* **Further inclusions.** Explicit certificates give MA with perfect completeness and therefore QCMA and $\mathsf{QMA}_1$ by reversible verification of a measured certificate. They give SBP by doubling the positive count and comparing with one. They also put each comparison in coUS. For the complement use one unconditional accepting word plus one word per map, so exactly one occurs on the complement. US permits more than one accepting path on a negative input. Statistical zero knowledge gives computational zero knowledge and, by viewing the statistical difference reduction as a pair of diagonal quantum states, the usual quantum state distinguishability formulation of QSZK. The quantum conclusion uses Watrous's [state distinguishability theorem](https://arxiv.org/abs/quant-ph/0202111) and [extension to general verifiers](https://arxiv.org/abs/quant-ph/0511020).

## 2. Combining comparisons

The columns below describe **upper bounds**. A narrower row can have additional guarantees. All sizes are polynomial unless specified.

| Use of answers | Without the earlier tensor counting inputs | Additional results with the indicated inputs |
|---|---|---|
| Monotone span test on a list of bits | NP, strict positive and expected negative perfect simulation, SZK | EP and MNP by the monotone count theorem |
| Arbitrary polynomial-time monotone function on a list of bits | NP and coAM | EP and MNP, including prime-exponent counts |
| Signed span test, integer path sums or determinant bits on a list | SZK for either answer | All fixed-batch bounds below |
| Fixed number of adaptive batches of comparison bits | $\Theta_2^p$, AM and coAM | Exact conditional laws, PostBPP and SPP |
| Polynomial adaptive depth, comparison bits | $\Delta_2^p$, $\mathsf S_2^p$, AM and coAM, existential NISZK certificates for either answer | SPP and its consequences. UAP under the stronger record theorem |
| Polynomial adaptive depth, actual factored counts | AM and coAM with the lowness and advice bounds below | $\Delta_2^p$, $\mathsf S_2^p$, SPP and the corresponding UAP result |

Here is how to read the changes in strength.

**Statistical composition.** [Span tests and integer path sums](Span.md) gives a general SZK closure theorem. One may combine both signs of the input bits, use signed counts of logarithmic-space computations reading a specified list of answer bits and evaluate constant-depth circuits with determinant gates. For graphs one may include exact count bits and sorted prime factorizations as inputs to all these combinations by encoding the product of orbit lengths as one path count. The proof uses a probability bound on samples that admit two openings. A gap in total variation by itself would be insufficient for the proof. This is distinct from a claim for every polynomial-time truth table.

**Arbitrary adaptive depth.** The [order and orbit tests](Protocols.md) give $\mathsf P^A\subseteq\mathsf{AM}\cap\mathsf{coAM}$. For any language $L$ in this closure the oracles in the following equations can be omitted.

$$
 \mathsf{AM}^{L}=\mathsf{AM},\qquad
 (\Sigma_2^p)^L=\Sigma_2^p,\qquad
 \mathsf{ZPP}^{\mathsf{NP}^{L}}=\mathsf{ZPP}^{\mathsf{NP}} .
$$

Every such $L$ lies in $\mathsf{NP}/\mathrm{poly}\cap\mathsf{coNP}/\mathrm{poly}$ by [fixing public tapes](Checks.md). This advice assertion permits two different verifiers which need agree only on good advice. A monotone truth table of comparison bits is in NP by guessing enough true inputs and their maps. Its complement has the AM test for the adaptive computation. For comparison bits alone the [entropy certificate](../IsomorphismAndRestrictedCounts/Entropy.md) gives $\exists\mathsf{NISZK}$ for both outputs at arbitrary adaptive depth, with an unambiguous outer choice for graphs. Under the stronger [full-order consequences](../TensorUniqueMaxima/Consequences.md) even an adaptive computation with $A$ can use an unambiguous machine with one final negative answer to a fixed language in coNISZK.

**The polynomial hierarchy.** Comparison bits have NP tests. Under [the reported order hypotheses](../TripleCounts/Orders.md), every bit of $A$ is recoverable using one parallel batch of NP tests as well. For a constant number of batches of NP queries, guess positive answers with witnesses, assigning zero freely. Score by the vector of numbers of yes answers per batch, in lexicographic order. At the first deviation the score drops. Use a polynomial-range mixed radix and append the output bit as a final low bit. Binary search on the maximum by NP threshold queries gives $\mathsf P^{\mathsf{NP}[O(\log n)]}=\Theta_2^p$. With polynomially many individual queries use the full answer string ordered lexicographically, preferring yes. Now the maximum string can be long, but in the simultaneous game for $\mathsf S_2^p$ each player can offer a legal transcript with evidence for all yes answers. Use the result of the larger legal transcript, or the sole legal one. Break ties consistently and set a default if neither is legal. The player offering the truthful transcript forces the correct result. This also explains the direct $\Delta_2^p=\mathsf P^{\mathsf{NP}}$ bound by oracle simulation.

## 3. Counts and quantum access

The tensor **counting input** is the signed source and prime-record pair in [Counts, §1](Counts.md). The **stronger record input** is the separate uniqueness proof in [FullOrder](../TensorUniqueMaxima/FullOrder.md). Neither is independently reconstructed here. No such matrix-group assumption is needed in the graph-only versions.

| Consequence | Access allowed |
|---|---|
| EP, Mersenne acceptance, factorial counts | Positive comparisons and increasing predicates on lists of factored counts in the divisibility order |
| $\mathcal D\cap\mathcal O=\mathcal D\cap\mathsf{SPP}$ | Either polarity in a fixed number of adaptive batches, with the locally defined exact postselection classes |
| $\mathsf{SPP}\subseteq\mathsf{LWPP}\subseteq\mathsf{WPP}$, also AWPP, APP, PP, $\mathsf C_{=}\mathsf P$ and its complement | Any decision in $\mathsf P^A$ |
| Both polarities in every $\mathsf{Mod}_k\mathsf P$, $k\ge2$, including $\oplus\mathsf P$ | Any decision in $\mathsf P^A$ |
| $\mathsf{GapP}^{A}=\mathsf{GapP}$ | Even polynomial adaptive branching in a signed count |
| $\mathsf{NQP}\cap\mathsf{coNQP}$ and exact zero-error postselected quantum decisions | Any decision in $\mathsf P^A$ |
| Smart Unique-SAT access and UAP | Polynomial adaptive depth with the stronger record input |

[Counts, §3](Counts.md) couples two guarantees in one verifier. With $2^p-1$ surviving words for a prime $p$, it reports a whole bounded-round transcript with arbitrarily small conditional error. At the same time the counts for specified labels recover unrestricted adaptive gap statistics modulo any supplied binary modulus. All candidate totals can be chosen coprime to that modulus. The output probabilities and the exact counts give different ways of reading information.

[Coherent queries](Quantum.md) proves lowness for quantum postselection and restricted variants. For either $\mathcal C=\mathsf{postBQP}_{\exp}$ or $\mathsf{postBQP}_{\mathrm{size}}$ it also gives $\mathsf{BQP}^{\mathcal C}=\mathcal C$. An ordinary bounded-error circuit using approximate swaps or reflections about uniform states of genuine isomorphisms lies in $\mathsf{postBQP}_{\exp}$ at the stated precision. The sharp arithmetic criteria for exact clean implementations there use a specified gate set and scale. None of this removes postselection to give a BQP algorithm.

## 4. Transfers and unresolved placements

* The earlier support-three results give two applications to projective comparison of spans of ordered squares of coordinate axes and triples of ones. Over prime fields the [linear triple restriction](../SupportThree/Equivalence.md), where each pair occurs at most once, has the graph many-one degree. [General triples](../SupportThree/Cycle.md) have the ordinary tensor degree in the stated prime-field model. Decision bounds closed under many-one reductions therefore transfer. Exact counts, reciprocal witness encodings and bounds in terms of input length need their own arguments.
* [Flag table coverage](../UniqueComparison/Coverage.md) gives UP on a fixed-field domain with certifiable bounds on orbit steps and degrees of exclusion proofs. [Graph normalizer tests](../UniqueComparison/Graphs.md) give further sufficient conditions. The [joint implications](../IsomorphismWorlds/Implications.md) distinguish UP from coUP. For instance coUP for GI would give UP by certifying the impossibility of every earlier choice along the first isomorphism. For each of the three problems, membership in $\mathsf{NP}\cap\mathsf{coNP}$ is equivalent to NP membership of its full deterministic Turing closure. In the forward direction guess answers with evidence of either sign. The reverse follows by asking one question and negating its answer. Replacing NP throughout this last equivalence by UP works by unique padding of the one truthful transcript and all evidence.
* NP-hardness of any of the comparisons even under polynomial-time Turing reductions would give $\Sigma_3^p=\Sigma_2^p$, since adjoining that oracle to $\Sigma_2^p$ preserves it and would allow an NP oracle. Thus the polynomial hierarchy would collapse. A classification as NP-intermediate would additionally require exclusion from P and exclusion of NP-completeness without assuming the collapse impossible.
* This analysis leaves **P, unrestricted UP, FewP, coNP, BPP and BQP** unresolved for the general problems. GI is in QP and hence in the Zoo version of SUBEXP. The displayed fixed-field tensor time by itself proves neither that SUBEXP bound nor QP. No separation of the three Turing classes is claimed. Parameterized, promise, function and communication classes require their respective input conventions. A bound on a decision problem alone cannot assign it a communication partition or a search output.
