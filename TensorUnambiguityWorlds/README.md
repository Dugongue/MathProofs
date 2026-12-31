# Unambiguous comparison of tensors, graphs and groups

These are informal mathematical proofs for review. They classify implications of hypothetical complexity placements. They do not establish unrestricted unambiguous tensor comparison or a separation of standard complexity classes. The fixed-target epimorphism and counting arguments are separate proposed theorems that require none of the hypotheses about tensors. No formal verification or claim of priority is made.

## The nine tensor profiles

Let $G$ be ordinary and $S$ special-linear comparison of dense three-tensors in named slots over an explicit common finite field. Use independent transformations in the three slots, with determinant one in **each** slot for $S$. Allow rectangular formats, arbitrary prime powers and nonconcise inputs. Fields are specified by a prime and a monic irreducible polynomial, with coordinates in its polynomial basis. Use the explicit bit length and reject malformed comparisons. Validity is polynomial-time checkable by primality testing and finite-field polynomial arithmetic. All reductions here are uniform unless stated otherwise.

Write $U=\mathsf{UP}\cap\mathsf{coUP}$. A positive polarity means membership in UP and a negative polarity means membership in coUP. Both require polynomial-time verification with exactly one accepting proof on the respective side and none on the other. Use **both**, **yes**, **no**, **neither** for the four exact statuses, with yes and no meaning only that polarity. [Padding](Queries.md) gives $G\le_m^p S$. Thus every polarity of $S$ is present for $G$. Seven of the sixteen ordered pairs are impossible.

| Profile | Ordinary $G$ | Special $S$ | Forced consequences |
|---|---|---|---|
| A | both | both | Both are low for unsigned path counting. GI, even GI and the graph automorphism questions below all have both polarities. |
| B | yes | yes | UP differs from coUP. Even a single specified homogeneous determinant problem has only the positive polarity. The order ratio is outside total FUP. |
| C1 | both | no | $S\notin\mathsf P^G$. GI has both polarities. $\mathsf P\subsetneq\mathsf{UP}\subsetneq\mathsf{NP}$. |
| C2 | both | neither | $S\notin\mathsf P^G$. GI has both polarities. $\mathsf{UP}\subsetneq\mathsf{NP}$. Equality of UP and coUP is not ruled out by these polarity facts. |
| C3 | yes | neither | $\mathsf P\subsetneq\mathsf{UP}\subsetneq\mathsf{NP}$. GI has positive proofs. A reverse many-one reduction is impossible. |
| D1 | no | no | Both tensor problems lie outside $\mathsf P^{\mathsf{GI}}$ while GI has both polarities. Neither admits a many-one reduction of its own binary witness-prefix problem back to itself. |
| D2 | no | neither | GI has both polarities. Both tensor problems lie outside $\mathsf P^{\mathsf{GI}}$. A reverse many-one reduction is impossible. |
| D3 | neither | neither | UP is properly contained in NP. The graph polarities have the most freedom here. |
| E | both | yes | $S\notin\mathsf P^G$. Even the homogeneous one-tensor question is outside $\mathsf P^G$. The order ratio is outside total FUP. |

A and B are the first two original cases. C1–C3 are the only way exactly one comparison has positive certificates. D1–D3 are the cases where neither does. E is the additional case in which both have positive certificates and only ordinary comparison has negative certificates. None of these nine rows is asserted realizable for actual tensors.

### Further exclusions

* Every row except A forces $\mathsf P\ne\mathsf{NP}$. Any status with just one polarity forces $\mathsf P\subsetneq\mathsf{UP}$ and $\mathsf{UP}\ne\mathsf{coUP}$. Missing a positive polarity forces $\mathsf{UP}\subsetneq\mathsf{NP}$ and $\#\mathsf P\subsetneq\mathsf{SpanP}$. Both tensor languages are in NP by matrix witnesses.
* $\mathsf{UP}=\mathsf{coUP}$ allows only A, C2 and D3. $\mathsf{UP}=\mathsf{NP}$ allows only A, B and E. Both equalities together force A. A alone does not give either equality by these arguments.
* In E, C1 and C2 even deterministic polynomial-time adaptive access to $G$ cannot decide $S$. In the five rows with different statuses there is no reverse many-one reduction, including one with total unambiguous preprocessing. This bears on [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) in the finite-field model. No equivalence of reduction degrees is inferred from equal statuses.
* Adding GI and even GI leaves at most 15 combinations. Adding odd vertex automorphism gives 17 and adding nonidentity graph automorphism gives 26. [The graph table](EvenGraphs.md) derives the counts. These are upper lists under the proved implications, with no independence claim.

## Guide to the proofs

| Chapter | Result |
|---|---|
| [Queries](Queries.md) | Exact elimination of unambiguous oracle transcripts, strict counting degrees and composition of positive tensor comparisons |
| [Determinants](Determinants.md) | Power constraints over arbitrary finite fields, a prime-by-prime negative verifier, smooth indices and relative invariants |
| [Ratio](Ratio.md) | $G\le_m^p A_{\rm det}\le_m^p S$ for a homogeneous automorphism test. Assuming $S$ in UP, its missing negative polarity is equivalent to the missing negative polarity of $A_{\rm det}$. Three padded ratios recover all successive image orders. |
| [Channels](Channels.md) | One stabilizer order stores simultaneous residues of comparison bits. Even one polarity of a fixed nonconstant residue test suffices for both ordinary polarities. |
| [Counting](Counting.md) | Consequences of taking $G,S\in M$ as premises, including strict signed versus unsigned behavior, promise classes and bounded smart rounds |
| [Coverage](Coverage.md) | One sequence of positive inputs must evade multiple projection, parity and inverse methods simultaneously in a failing profile. Stronger full-order dependencies are isolated. |
| [Graphs](Graphs.md) | Negative graph certificates yield both answers and exact search. Projective frames yield parameterized tensor search and counts. |
| [Even graphs](EvenGraphs.md) | Parity of isomorphisms, odd automorphisms, rigid GI and simultaneous sign tests with small image dimension |
| [Compact groups](CompactGroups.md) | Explicit group tables versus compact class-two groups. The latter model has exactly the ordinary tensor polarities, including binary characteristic. |
| [Oracles](Oracles.md) | One oracle realizes all nine abstract profiles with unique maxima on both sides and positive circuit composition. The constructed languages are not tensor problems. |
| [Epimorphisms](Epimorphisms.md) | Surjections from finite presentations onto each fixed finite nonabelian group are NP-complete. One construction gives a gap simultaneously over bounded-size targets. |
| [Counting epimorphisms](EpimorphismCounts.md) | A decomposition over the central quotient gives an exact count as a strictly increasing function of the circuit solution count. |
| [Small quotients](SmallQuotients.md) | Compact finite sources, rank-one matrix lines and retractions onto fixed groups and local rings, including targets of order 27 |

The notation $A_{\rm det}$ here is abbreviated $A$ within the determinant chapters. Polynomial-range unique maxima are assumptions only where stated. Other dependencies, especially earlier diagram constructions, are linked at the point of use. The proposed arguments for general finite-target epimorphisms and counts are self-contained apart from standard complexity and elementary group facts.
