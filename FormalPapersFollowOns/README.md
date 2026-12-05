# Follow-ons to Google DeepMind’s Formal Papers

The ranking weighs whether a theorem answers a stated question, gives an exact classification, or materially improves a published bound. Each entry links to a complete informal proof and its primary sources.

| Rank | Result | What the proof establishes |
|---:|---|---|
| 1 | [Sharp Tsallis heat-flow threshold](Entropy.md#1-sharp-euclidean-tsallis-cutoff) | Answers Sun's lower-endpoint question in every dimension $d\ge2$. The exact subunit cutoff is $q_d=2(d-1)^2/(2d^2+1)$, with an explicit extremizing profile and counterexamples below it. |
| 2 | [Sharp Rényi lower threshold and critical entropy power](Entropy.md#2-sharp-euclidean-rényi-cutoff-and-the-critical-entropy-power) | Rényi entropy has the same subunit cutoff. At $q_d$, $\exp(\beta H_q/d)$ has the exact cutoff $\beta=d(1-q_d)$. At order 3, concavity holds for dimensions 1–4 and [fails in every dimension at least 9](RenyiOrderThree.md). |
| 3 | [Gaussian convex hull compactness and convergence](GaussianHulls.md) | Gives an exact summability test for almost-sure Hausdorff precompactness and a deterministic formula for the support-function limits. |
| 4 | [Larger and smaller quasi-kernels](Combinatorics.md#larger-closed-out-neighborhoods-of-quasi-kernels) | Improves Spiro's closed out-neighborhood constant from $1/64$ to $54^{-1/3}$. For source-free digraphs it improves the small-quasi-kernel saving from $n^{3/4}/768$ to about $0.152 n^{3/4}$. |
| 5 | [Exact Lights Out nullspace compression](Combinatorics.md#exact-compression-of-binary-grid-nullspaces) | For every binary rectangle, caps the odd prime exponents of the two side indices while preserving the entire nullspace by a unique reflection tiling. |
| 6 | [Bipartite hypotraceable graphs](Hypotraceable.md) | Confirms the 150-vertex construction and proves existence at every even order from 154, lowering the published every-order threshold of 200. The finite block proof uses an exact path recurrence. |
| 7 | [Sharper Erdős–Ko–Rado codegree bounds](Codegree.md) | Settles the $k=4,d=3$ slice at all $n\ge9$, gives the $d=3$ bound for all $n\ge2k+2$, and lowers the general threshold for the $(k-1)$-codegree bound. |
| 8 | [Perfectness of $n$-total graphs](Algebra.md#1-exactly-when-a-product-n-total-graph-is-perfect) | Gives an exact criterion for products of fields and the corresponding graphs defined by maximal ideals. Every imperfect case contains an induced 5-cycle. |
| 9 | [An explicit range for Konoike's $m$-index question](Combinatorics.md#an-explicit-linear-range-for-konoikes-minimal-matroid-question) | Proves the proposed $m$-index $n-k$ when $n\ge2k+1$ and $n-k\ge\varphi(k-1)$, where $\varphi=(1+\sqrt5)/2$. |
| 10 | [Weighted heat flow and sharp flat-torus thresholds](Entropy.md#3-weighted-curvature-dimension-extension-and-sharp-flat-tori) | Extends both entropy bounds to compact weighted curvature-dimension spaces and shows sharpness on each flat torus. |

The [algebra notes](Algebra.md) also prove an exact criterion for when a special-fibre isomorphism lifts, an all-pairs distance formula, a unit-graph spectrum and coloring formula, exact Smith invariant factors for polynomial functions of a Fibonacci–Lucas matrix, and optimal composition bounds for rough relations. The [combinatorics notes](Combinatorics.md) include the corrected classification of even translation-invariant binary polynomials.

The proofs are informal. Each result concerns the hypotheses and parameter range stated in its proof. The cited prior work supports the comparisons above.
