# Cycles, canonical forms and exact tensor search

These research drafts concern ordinary three-tensor isomorphism over finite fields. Unless stated otherwise, the first tensor is uniform on three spaces of dimension $n$, the target is arbitrary and the three basis changes are independent.

## Main result

**[Longer cycles and canonical forms](LongCycles.md)** gives deterministic, oracle-free search in $q^{o(n)}$ bit operations on a recognizable class of probability $1-o(1)$ whenever $q=q(n)\to\infty$. This includes arbitrarily slow growth. The algorithm canonizes the input and lists every isomorphism to any target. It also applies to uniform $n$-dimensional subspaces of $M_n(\mathbb F_q)$ under left-right equivalence.

An edge joins two projective points in different modes when contraction against both vanishes. An isomorphism transports every closed walk of such edges. Simple cycles can be found by solving quadratic systems with only linearly many variables per unit of period. Enough marked slices then recover bases by linear algebra. The good cycles of each fixed period $s\ge3$ have limiting mean $1/s$ up to rotation. Combining periods makes the probability of finding one tend to one. Sections 4 and 6 give a second-moment proof and a sharper distributional estimate.

The algorithm can decline. Its density bound alone gives no subexponential mean for a total algorithm. The fixed-field question in [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14) remains open, as do the corresponding questions for cubic and alternating forms.

## Supporting papers and separate bounds

* **[Isolated six-cycles](NextSelection.md)** gives the simple-root enumeration procedure used in the main result. It also gives a geometric test with decline probability at most $n^{O(1)}729^n/q$.
* **[Rational six-cycles](SixCycles.md)** gives a single-period test with acceptance probability at least $1/3-O(1/q)-q^{-n+O(1)}$. Both six-cycle algorithms use $2^{O(n)}q^{O(1)}$ bit operations with absolute constants.
* **[Uniform exact comparison](UniformSearch.md)** proves the deterministic total listing bound $q^{n/2+O(\sqrt n)}\operatorname{poly}(n,\log q)$ in mean, uniformly in the field size. The maximum over presentations and targets is taken before averaging over sources.
* **[One extra dimension](NextRectangular.md)** gives an explicit recognition test for $m=n+1$. It extends total deterministic mean-time listing to dimensions $m,n,n$ for fixed $q$ and $m=n+\delta$ with $1\le\delta=o(n)$, at cost $q^{m/2+O_q(\sqrt n+\delta)}$.
* **[Quantum search with polynomially many qubits](NextQuantum.md)** gives bounded-error listing on every pair with mean gate and classical work $M^{2/5}\operatorname{poly}(n,\log q)$ using sequential reads of $M^{1/5}\operatorname{poly}(n,\log q)$ classical bits, where $M=(q^n-1)/(q-1)$. With coherent table access the exponent becomes $1/3$. The paper accounts for exceptional sources and distinguishes the memory models.

The cryptographic connection is distribution-specific. For background on the differing tensor shapes and symmetry requirements of MEDS and ALTEQ see [Strong Keys for Tensor Isomorphism Cryptography, §1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/LIPIcs.MFCS.2025.78/LIPIcs.MFCS.2025.78.pdf#page=2). These asymptotic results give no concrete security estimate for either proposal.
