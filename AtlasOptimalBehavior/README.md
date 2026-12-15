# How finite observations determine optimal behavior

Five research notes apply ideas from Witsenhausen control to the [December 13 ProofAtlas list](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The most direct transfer asks whether finite measurements of a value determine the optimizer. In the deletion channel, a perturbation of the reward reveals the probability of any input word. A switching argument shows why two distinct stationary optimizers cannot coexist.

## Results and scope

- [172 · Binary deletion channel](Deletion.md). A proposed proof of uniqueness and computability of the stationary maximizing input, including arbitrary finite-window rewards. Integrating the probability of a one against its price recovers capacity with a certified tail. For every sufficiently high-rate code, the probability of correct decoding together with atypical local input frequencies is exponentially small. An earlier series for capacity is cited in the note.
- [223 · Real Grothendieck constant](Alphabet.md). A sharp asymptotic for the first Hermite weight retained by a finite Gaussian quantizer yields a finite-matrix approximation with explicit error. Sharpness concerns the quantizer. The exact constant remains open here.
- [316 · Square-lattice site percolation](Crossings.md). A coin choosing between short and long crossings gives a rational series whose error can be certified by comparing two independent draws. The same experiment gives confidence intervals. A different certified series was already available.
- [402 · Plurality Is Stablest](PosteriorVoting.md). Low-degree posterior scores recover near-optimal rules with a quantitative disagreement bound. A finite algorithm encloses the gap above plurality. It need not decide equality.
- [493 · Regular tetrahedra](Tetrahedra.md). A rational packing attains the supremum with density error of order at most the inverse radius uniformly over all centers. On arbitrary grid regions the discrepancy is bounded by a constant times the exposed area. The construction does not identify an optimal periodic packing or yield a new numerical record.

These are mathematical manuscripts for independent review. We claim no priority or new full Atlas resolution. The [finite checks](Checks.md) test particular calculations, including two applications of the Universal Engine graph solver. The general arguments have not been formally verified.

## How the control arguments transfer

In Gaussian control the second decision can be optimized after conditioning on the observation. A finite description of that conditional estimate then constrains the first decision. In voting the analogous score is the conditional distribution of the other vote. In Gaussian rounding the loss separates into fluctuations of the length of a linear prediction and the information needed to quantize its direction.

Two other ideas concern convergence. Comparing perturbed optimal values tests whether all near-optimal inputs agree on an observation. This becomes a two-sided estimate for cylinder probabilities in the channel. Choosing a single optimizer consistently across scales becomes a construction on expanding shells in the packing problem. For percolation a pair of finite observations supplies its own stopping test.

The proofs state the ingredients they use. None requires accepting a proposed solution of the original control problem.
