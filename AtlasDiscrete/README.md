# Four problems on discrete optimization and reconstruction

These informal proofs refer to the [December 13, 2026 ProofAtlas edition](https://www.proofatlas.ai/open-problems/) and its [v36 status correction 5 statements](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). **None of the four full targets is settled here.** Two arguments have explicit external conditions, described below. There is no claim of priority or external peer review.

## 397 · Listing minimal hypergraph transversals

[Proof and algorithms](trans/Proof.md). For each fixed maximum edge size $r\ge3$, the total time has optimal output exponent $r-1$ under the Strong Exponential Time Hypothesis (SETH), allowing polynomial dependence on input size. The upper bound is unconditional. The matching lower bound under SETH applies even to uniform inputs and rules out polynomial delay at rank three. This addresses the boundary in [Mary, Remark 6.4](https://arxiv.org/pdf/2610.28012#page=8). The proof uses a polynomial code and a separate clause witness for each block. It also gives a corresponding threshold for maximum minimal hitting set. The original unrestricted problem remains open unconditionally.

## 309 · P-matrix linear complementarity

[Graph equivalence](lcp/Proof.md). A single unweighted graph rule on oriented graphs of maximum total degree three captures arbitrary rational P-matrix complementarity. Even an answer within $1/3$ of each true vertex value suffices to recover the exact solution. The graph can have arbitrarily large fixed girth. The reduction also shows coNP-completeness of recognizing the matrix promise on these graphs. This separates recognition from the still unresolved task of finding a solution efficiently under the promise.

## 282 · Packing and integral flows

[Weighted incidence bound](pack/Proof.md). A reciprocal-weight count gives a smaller upper bound on the size of a minimal obstruction after replication. For cuboids of dimension ten it is sufficient to check the specified balanced tests through cover value seven, improving the ceiling of nine from [Abdi and Schwarcz, Theorem 3](https://arxiv.org/pdf/2606.16543v2#page=4). The bound alone does not rule out the remaining obstructions.

## 407 · Edge reconstruction

[Density bound](edge/Proof.md). Assuming the specified structural arguments of the [Google Research Cogentic manuscript](https://raw.githubusercontent.com/google-research/google-research/master/cogentic_research_papers/edge_reconstruction/paper.pdf), a revised count gives reconstruction for at least $40n$ edges on $n$ vertices, compared with $1000n$ there. The argument uses intermediate results of that preprint, including their application at smaller scales. This is the most dependent on outside work of these four notes. It leaves sparse graphs untreated.

## Verification

Run the four Python scripts with assertions enabled and Python 3.10 or newer. They check [small hypergraphs](trans/Check.py), [unweighted constructions and minors](lcp/Check.py), [weighted packing estimates](pack/Check.py) and [edge-deck counts and density constants](edge/Check.py). See [recorded results](Results.txt). These finite checks complement the written arguments and internal review. They cannot validate a complexity hypothesis, an external preprint or a general theorem by enumeration.
