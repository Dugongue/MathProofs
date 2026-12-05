# Unbounded face-minimal three-face bridge obstructions

The three-face bridge property has no finite forbidden-face bound under paired ordinary exchange through distance three. In **every dimension at least nine**, both output fibers can satisfy ordinary exchange through distance three while the full cube fails the bridge property and every proper coordinate face satisfies it. Reachability is recomputed after pinning the coordinates of a face.

The constructions color only odd-parity vertices red. The red distance-two graph controls cut components, and a common red direction supplies a short bridge for an even blue pair. The proof reduces each possible failure to red parents at distance four. Local bridges handle nearby pieces, and the remaining parent pair can be connected only when every coordinate is free. The odd and even constructions make the local joins in different ways. [Odd dimensions](OddBridge.md) · [Even dimensions](EvenBridge.md)

The nine-dimensional example has 48 red points and 12 globally bad bridge pairs, including the pair of blue masks $0,3$. Its proper-face checks recompute ambient cut connectivity and test short bridges by literal graph search. A separate ten-dimensional example comes from the even construction. Lean verifies the ordinary exchange hypotheses and the explicit globally bad blue pair for the nine-dimensional example. The construction proofs establish the every-proper-face conclusion in arbitrary dimension. [Nine-dimensional verifier](NineWitnessSource.md) · [Ten-dimensional verifier](EvenBridgeSource.md) · [Lean witness](LeanWitness.md)

The first possible dimension above seven is eight. The constructions give a nine-dimensional upper bound for the least such face-minimal obstruction. Dimension eight remains open.
