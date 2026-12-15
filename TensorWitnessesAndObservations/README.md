# What survives a tensor construction?

The same asymptotic subrank can hide an undecidable difference at every finite power. Identical entanglement spectra can hide any finite system of observations. In both cases the decisive information is which choices remain possible together.

## A starting example

Over $\mathbb F_q$ the equation $u(z^q-z)=1$ has a solution over every proper finite extension and none over the base. The [restriction construction](Arithmetic.md) turns it into one tensor. Over the base, **no finite power** reaches the largest possible subrank, yet the asymptotic subrank is maximal. Over every proper finite extension every power reaches the maximum. The [extension-degree classification](Spectra.md) proves that no pair of ordinary tensors can have precisely this pattern for isomorphism.

## Five proofs

| What to retain | What follows |
| --- | --- |
| [All witnesses to restriction](Arithmetic.md) | An arbitrary affine scheme occurs up to explicit unit and permutation factors. A product formula tracks every witness after adjoining any tensor with two equal specified sides. One-entry integral undecidability persists at every finite power despite local solvability and maximal asymptotic subrank. |
| [Components of an isomorphism space](PathTensors.md) | Path substitutions give integral schemes, finite-ring counts and Galois forms. Two tensors of format $25\times25\times25$ can become isomorphic over both quadratic and cubic extensions yet differ over the base. |
| [Fields of definition of the pieces](Spectra.md) | Isomorphism allows finite unions of multiples. Full subrank allows precisely finite unions of tails of multiples. The latter can be prescribed simultaneously at all positive powers. |
| [Every possible set of truthful replies](AdaptiveRecovery.md) | Dimension bounds give exact adaptive query prices for rank-one tensors, real phase retrieval and sparse interpolation, including lies and erasures. |
| [The entire view of every coalition](Coalitions.md) | A family of pure states realizes any finite monotone observation system with the same decision costs. Commuting actions give sharp local storage bounds for independent bits on any hypergraph. |

## How the arguments fit together

A decision procedure only needs one answer valid on every remaining possibility. In adaptive sensing one can force that set to be a singleton. In the coalition construction one can prescribe the entire partition into indistinguishable cases, even with all cut spectra fixed. In arithmetic, the remaining possibilities are solutions to equations, and their fields of definition matter. Keeping the equations for the witnesses allows a further tensor product without losing that information.

For a direct connection, take the finite grid of possible probes in the adaptive theorem over a sufficiently large finite field. Give each probe its own leaf and a shared central site. On the corresponding pair encode its truthful value by a phase state as in the coalition construction. Acquiring the center is free and each leaf costs one. The partition of a coalition containing the center records precisely its probe responses. Consequently the noiseless sharp adaptive bound for pure tensors is also the minimum worst-case acquisition cost in this family, even allowing joint measurements and quantum memory. The upper bound uses the finite grid and the lower bound holds for all probes. This transfer counts acquisitions only and can require many registers.

These are written proofs for independent review. Only the commutation lemma reproduced in the coalition note has been checked in Lean. No claim of priority is made. The quantitative results concern the particular cost models and tensor operations defined in the proofs.
