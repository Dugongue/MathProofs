# Ordinary Chowla and finite decisions

How much of a random experiment survives when the bits come from one arithmetic sequence? Seven notes study this question for diagonal extraction, hidden sampling times, decentralized control and zero-error communication.

## Results

* [Tensor restrictions](Tensors.md) and [rigidity](Rigidity.md). One binary array works over all fields simultaneously. It degenerates to the full diagonal, yet every restriction of sufficiently large slice rank has large border rank. For order-three arrays the exact subrank has order $\sqrt n$. Even changing a small constant fraction of entries and removing a small linear number of slices together leaves border rank of order $n^2$.
* [Hidden renewal times](Deletion.md). Sampling separates exponentially mixing source laws exactly when the gap generating function is one-to-one in the open disk. Every interior collision hides a dependent finite-state binary source behind a fair independent trace. For gaps one and $m$, the sharp threshold for all stationary sources is $1/(m+1)$ on the probability of the long gap.
* [A lattice channel in decentralized control](Control.md). The signal and noise can approach independent Gaussians while the limiting Witsenhausen cost takes any value from zero to the Gaussian optimum. A channel on the circle determines the limit. We classify the endpoint laws and give sharp asymptotics for Gaussian jitter.
* [Affine arithmetic graphs](Affine.md). A single sequence of permutations matches the deterministic signs to a random model while asymptotically preserving all fixed affine relations. Finite arithmetic tests can imitate arbitrary global colorings in local statistics.
* [Zero-error design](Capacity.md). On hyperfinite graph families the finite-power approximation to Shannon capacity converges uniformly per vertex. On affine arithmetic graphs the optimized limit has a minimax formula and is approachable by fixed arithmetic rules, even at arbitrary diverging code lengths.

* [A single random card](Cards.md). A uniform induced sample of size $N^{1-o(1)}$ suffices for consistent recovery up to a vanishing fraction of edge edits on bounded-degree hyperfinite families. Any fixed power saving can prevent recovery of even normalized Shannon capacity on unions of cycles.

## Hypotheses and checks

The arithmetic input is Vlado Vojdanovski, [Ordinary Chowla correlations of all orders](https://hexagonmath.org/2612.02033v2), developed with OpenAI Codex. We use the conditional statement of Theorem 1, corresponding to OrdinaryChowla.affine at revision eb022d3b81880c295389e55757edebb56e03eb8d. It assumes the generalized Riemann hypothesis for primitive Dirichlet characters of all positive moduli. We use cancellation of products of Liouville signs on fixed positive-slope integral affine forms with distinct rational roots, allowing periodic weights and extra squarefree indicators. The cutoff tends to infinity with each test fixed.

The probability and algebra results for independent bits, the stationary sampling criterion, the Gaussian channel analysis and the hyperfinite finite-power and sampling theorems do not require GRH. Applying them to the specified Liouville experiments uses the arithmetic hypothesis. The permutation and arithmetic decision results use that hypothesis directly.

These are written proofs for review. The source formalization concerns the arithmetic input. No formal verification of these extensions or claim of priority is intended. [Finite checks](Checks.md) includes reproducible small cases and explains their limits.
