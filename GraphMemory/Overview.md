# What a maximizing source can encode

Equal or adjacent graph letters are confusable. Write $`D_G(\mu)`$ for the least mutual information rate between two jointly stationary copies of a source $`\mu`$ constrained to be confusable at every time. With binary logarithms the unrestricted supremum is $`\log\Theta(G)`$.

**Main theorem.** There is one connected graph of diameter two on 4033 vertices and one fixed computable mixing maximizer for which the losses under commuting reversible finite-window recodings, after known rational rescalings, exhaust the upper semicomputable reals in $`[0,1]`$. The graph has no finite-state maximizer. Deciding whether a recoding in the family preserves optimality is $`\Pi^0_2`$-complete. The graph and initial source stay fixed even when the desired value changes.

The graph's ordinary capacity is $`32\sqrt{63}`$. Thus halting information occurs in a response of an actual optimizer. The construction leaves open whether an unrestricted ordinary capacity itself has halting degree.

## Main argument

1. [The orbit of one maximizer](Orbit.md) proves the simultaneous theorem. A single finite-window involution can give a value of halting degree. The observation on every fixed short window can be held exactly constant throughout the family, with the window length chosen before the common source.
2. [One edge](Edge.md) gives two graphs differing by one edge. All their strong-power independence numbers agree even after tensoring with any auxiliary graph, yet a computable maximizer on the first graph can have a value of halting degree on the second.
3. [Pointer lengths](Tails.md) classifies the information required to evaluate these responses with effectively summable pointer tails. A reciprocal inspection bound already allows all computably enumerable degrees.
4. [Information across cuts](Coding.md) proves the stationary coupling formula and a lower bound on shared information for every optimizer. One graph admits both a mixing maximizer with sharp square-root order and others with arbitrarily slow sublinear convergence.

## Recovering the unrestricted value

* [Visits to a leaf](Processes.md) forces an independent process with bias $`1/(1+\Theta(G))`$ at every optimal weak limit on a connected extension of $`G`$. It gives the exact cost of prescribing the process and an oracle equivalence for countable-state approximations.
* [One-letter frequencies](Transfer.md) recovers ordinary capacity from independently chosen one-bit observations across rational changes of a single vertex multiplicity. It also identifies the information shared by all optimal weak limits on one graph.
* [Bounded windows](Windows.md) realizes the unrestricted supremum by deterministic finite-window readings of one independent source. Bounds on the required radii have exactly the oracle strength of ordinary capacity.

In particular a hard ordinary value would force information into every sufficient window-radius bound and into a single observable vertex of the extension. The proofs distinguish the cost of optimizing from the cost of representing any particular optimizer. All arguments are mathematical proofs in prose.
