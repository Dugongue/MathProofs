# Ordinary Shannon capacity and the information in stationary couplings

For a nonempty finite simple graph $`G`$, consider a stationary source $`\mu`$ on its vertices. Two letters are confusable if equal or adjacent. Let $`D_G(\mu)`$ be the minimum mutual information rate between two stationary copies required to be confusable at every time. Then

```math
\log_2\Theta(G)=\sup_\mu D_G(\mu).
```

The supremum can be recovered using mixing finite-state sources with exact independent readings on prescribed uniformly sparse sets. A separate question asks which values can occur **inside** this supremum for computable sources.

On a single 64-vertex graph every lower semicomputable real in $`[0,1]`$ occurs at a computable stationary ergodic source of entropy one bit. One may require uniform independent symbols simultaneously on every set meeting each interval of length $`n`$ in at most $`\lceil2\sqrt n\rceil`$ sites, or use any fixed computable sublinear bound. This includes sources whose coupling value encodes halting. The graph has ordinary capacity 16 and the unrestricted supremum is four bits. The existence of a finite graph with ordinary Shannon capacity of halting degree remains unresolved here.

## Main proofs

1. [Sparse observations and stationary self-couplings](Sparse.md) proves the capacity formula, a constant-composition version and a separated finite-state realization.
2. [Degrees on four squares](Degrees.md) realizes every computably enumerable degree with a uniform one-letter law on 16 vertices. It also proves the general upper semicomputability statement for maximum joining entropy.
3. [Closed sets of relative phases](Phases.md) realizes every lower semicomputable value in the unit interval by prescribing exactly the feasible phase offsets of a coupling.
4. [Zero-entropy masks](Masks.md) preserves all feasible joining entropy rates while making every permitted sparse observation uniform product. Combining this with the phase construction gives the 64-vertex theorem.

## Additional transfers

* [Equilibria](Equilibria.md) recovers ordinary capacity from the minimum pair cost in finite symmetric games and extracts ordinary codes from arbitrary profiles.
* [Independent sources and matching](Grids.md) gives a finite criterion for product-source realizations, exponential concentration and a local optimality criterion for equality with ordinary graph capacity.
* [Entropy and flow constraints](Costs.md) realizes a class of rationally constrained entropy maxima in ordinary capacities of diameter-two graphs, up to integer scale, with polynomial finite-length losses.
* [Total tests and shared linear state](Tests.md) gives a test formulation of ordinary capacity and a separate halting-degree example with a shared hidden state. The latter model has memory.

The arguments are mathematical proofs in prose. External inputs and their roles are identified in the relevant sections.
