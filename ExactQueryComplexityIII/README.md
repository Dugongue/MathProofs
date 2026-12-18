# Exact query complexity III: evasiveness beyond graphs, parity trees for matrix rank, and halfspace queries

**Status.** Written proofs, not independently audited. Closed forms and small cases were compared with exhaustive enumeration (fast Walsh–Hadamard transforms on general matrices up to 4 x 4, symmetric matrices up to 6 x 6 and alternating matrices up to 7 x 7; all graphs on at most 7 vertices; exact decision-tree search on small inputs), with no mismatch. Each file marks every statement PROVED, PARTIAL or OPEN and lists enumeration-only data separately. No systematic literature search was made; known results that were recognised are marked as known where they are used.

**What this is.** Three files that extend recent preprints on Hexagon using results of the companion packages [ExactQueryComplexity](../ExactQueryComplexity/) and [ExactQueryComplexityII](../ExactQueryComplexityII/). All matrices are over F_2.

## Files

| File | Extends | Contents |
|---|---|---|
| [EvasivenessBeyondGraphs.md](EvasivenessBeyondGraphs.md) | Ruilin Shi, *Eventual Evasiveness of Subgraph Containment* (Hexagon 2612.02780) | 9 proved results, 1 open: evasiveness for k-way 0/1 arrays, digraphs, vertex-coloured graphs; a near-evasive bound and an obstruction for k-uniform hypergraphs |
| [RankFunctionSpectraAndParityTrees.md](RankFunctionSpectraAndParityTrees.md) | Luo (Hexagon 2612.02635), Song–Zhang (Hexagon 2612.01226), Xiu (Hexagon 2610.00308) | 14 items: Fourier spectra, exact parity decision tree depth and communication complexity of functions of the rank on general, symmetric and alternating matrices |
| [HalfspaceQueriesAndQuadraticForms.md](HalfspaceQueriesAndQuadraticForms.md) | Timothy Werby (Hexagon 2612.02955 and 2612.03622) | 17 items (15 proved, 2 open): halfspace and exact-threshold queries against quadratic polynomials and against singularity of A + B |

## Selected results

| Result | File, item |
|---|---|
| **Digraphs.** For every finite family of digraphs, each with an arc (digons allowed), being F-free is evasive on n vertices for all large n. The proof uses the same arithmetic input as Shi's theorem and a three-state weight for internal orbits. | Evasiveness, 7 |
| **Arrays.** Every nontrivial monotone property of n_1 x ... x n_k 0/1 arrays invariant under S_{n_1} x ... x S_{n_k} is evasive whenever at most two primes divide more than one side; this covers every format with fewer than 900 cells. Containment of a fixed pattern with sides at most c is evasive for all sides at least 6c^2, with no number theory. | Evasiveness, 1, 2, 4 |
| **Coloured graphs.** For a vertex-coloured graph H, containment is eventually evasive (balanced class sizes) if H has an edge of every colour type, and is never evasive otherwise. | Evasiveness, 8 |
| **Hypergraphs.** For strongly k-colourable H, containment needs C(n,k) - O(n^{k-1}) queries. For k >= 3 the internal-orbit step of the graph proof fails for complete H, for every group to which the fixed-point congruence applies with blocks of prime size. | Evasiveness, 5, 6 |
| **Parity trees for rank.** For every nonconstant function phi of the rank of an m x n matrix, the parity decision tree depth is exactly mn - C(k+1, 2), k the first place where phi changes; it equals the Fourier granularity. Singularity of an n x n matrix needs exactly n(n+1)/2 parity queries; of an alternating matrix (n even), n^2/4; of a symmetric matrix, floor((n+1)^2/4). | Spectra, 6, 7, 9, 10 |
| Every Fourier coefficient of [rank <= r] on m x n matrices has 2-adic valuation exactly C(r+1, 2), whatever the character; every nonconstant function of the rank has full Fourier support, so its XOR function has communication complexity exactly N + 1 = log_2(rank) + 1. | Spectra, 1, 12 |
| On symmetric matrices, [rank <= 2r+1] has Fourier support of density tending to 0.5606 (n even) or 0.4396 (n odd), and [rank <= 1] is the first rank function whose parity depth (N - 1) exceeds its granularity (N - ceil(n/2)). | Spectra, 3, 10 |
| **Halfspaces against quadratic polynomials.** A decision tree of k halfspace queries has correlation at most Pr[Bin(floor(rho/2), 1/2) <= k] with a quadratic polynomial whose graph has maximum cut-rank rho; exact computation needs ceil(rho/2) queries. Rank cannot replace cut-rank: the complete graph has rank 2h, cut-rank 1, and its form is computed by ceil(log_2(n+1)) halfspace queries. | Halfspaces, 3, 5 |
| rho <= mr <= 3·rho for every graph over every field, where mr is the minimum rank over all choices of the diagonal; mr <= 2·rho for bipartite graphs, attained by odd paths. | Halfspaces, 6 |
| Exact-threshold decision lists computing a quadratic polynomial need at least ((rho - 20)/50)^3 queries. For singularity of A + B: sign-rank at least 2^n - 1 and at least ((n - c)/25)^3 exact-threshold queries in a list. | Halfspaces, 10, 15 |

## Open

Eventual evasiveness of H-containment in k-uniform hypergraphs for k >= 3; whether mr <= 2·rho for every graph (true up to 7 vertices); the parity depth of [rank <= 2r+1] on symmetric matrices for r >= 1 and n >= 2r+3 (first case: 5 x 5, rank <= 3, depth 10 or 11); the zeros of the indicator [rank = 2r] on symmetric matrices beyond two proved families (checked for n <= 40); whether halfspace depth is of order rho.
