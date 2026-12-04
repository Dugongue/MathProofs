# Consequences of P = BQP

The language equality is used as a hypothesis. No public proof of that equality was available in the sources examined on December 4, 2026. The December 3 simulation theorem of Çakan, Khurana and Tomer concerns the number of queries on random oracle inputs. The oracle of Miloschewsky, Podder and Rudolph has P = BQP even with AWPP equal to P, while PromiseBQP has no polynomial-size classical circuits relative to that oracle. These results make the distinction between ordinary languages and promise problems consequential. [Çakan–Khurana–Tomer, Theorem 1.1 and §9](https://arxiv.org/html/2612.06198v1) · [Miloschewsky–Podder–Rudolph, Theorem 4.6](https://arxiv.org/abs/2609.07945)

## Ranked candidates

| Rank in this run | Result and hypotheses | Assessment |
| --- | --- | --- |
| 1 | **Exact bounded-degree, bounded-height minimal polynomials of radical-circuit values**, including exact rational outputs and bounded zero-test programs. Runs in randomized polynomial time using the cited Hexagon identity-testing and prime-sampling theorems, and in deterministic polynomial time under language P = BQP. | Best candidate for a portfolio entry. The result certifies a canonical algebraic relation or returns a failure status on every input. Priority for the extension is open and the source preprint is informal. |
| 2 | **Exact centralized sampling for the six-player Hexagon XOR game** with five fair bits, a parity-only description on all but a $62\cdot2^{-2n}$ fraction of draws, and a linear trade-off in distributed classical communication and log local dimensions. | Strongest self-contained extension of a Hexagon result, using its correlation bound. No collapse hypothesis. Independent priority remains open. |
| 3 | **Deterministic closest-stabilizer recovery for uniformly preparable quantum states**, under language P = BQP and a known inverse-polynomial fidelity gap and a constant fidelity floor. This includes exact recovery above a fixed fidelity threshold greater than $(1+1/\sqrt2)/2$. | Transfers a quantitative quantum tomography result to exact canonical output. Sharp application of the language equality. Priority remains open. |
| 4 | **A precision theorem for normalized Fibonacci Turaev–Viro.** Inverse-polynomial additive estimation is equivalent to the promise collapse. Every fixed stretched-exponential accuracy in genus or input size supports a one-query #P-hardness reduction. | Written proof with Lean-checked rounding lemmas. The underlying synthesis and exponential-accuracy hardness techniques are established. |
| 5 | **Compression of quantum interactive proofs by the entropy of accepting transcripts.** Logarithmic conditional entropy suffices for a polynomial classical witness specifying prover responses, hence a QCMA verifier and, under the promise collapse, an NP verifier. | General sufficient theorem. A natural new protocol application and priority check would determine its portfolio weight. |
| 6 | **Deterministic Exact Matching and fixed-group satisfiability.** Language P = BQP transfers RP decision to P and admits witness recovery. This covers bounded weights, polynomial-order abelian labels, ordered-label matching on even cycles for the specified groups, and three order-24 cases of the Idziak–Kawałek–Krzaczkowski–Weiß problem. Their broader positive family additionally uses the Constant Degree Hypothesis. | Important direct consequences of known randomized algorithms. |

This ranking weighs scope, the amount of new mathematics, and verification, using the portfolio's existing criteria. No candidate takes an established Top 20 slot on the evidence available here.

## Proofs and literature

- [Hexagon papers and proofs](Hexagon.md)
- [Transfer theorems for distributions and exact output](Transfers.md)
- [Complexity theory and proof-system consequences](Complexity.md)
- [Normalized Turaev–Viro precision theorem](Topology.md)
- [Lean proofs of rational rounding inequalities](RoundingProof.md)
