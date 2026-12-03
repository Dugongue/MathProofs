# Cut continuity of two-root homomorphism densities

See also: [GraphCounting/RootedGraphonCutContinuity.md](../GraphCounting/RootedGraphonCutContinuity.md) treats the same cut-continuity question for rooted densities.

Let F be a finite simple graph with two labeled roots. For symmetric measurable kernels U and W on the unit interval taking values in [-1, 1], the rectangular cut norm of the difference of their rooted densities is at most 4 times the number of edges of F times the rectangular cut norm of U-W. Both norms are in common coordinates.

The proof telescopes by replacing one edge factor at a time. Conditioning on every coordinate except the endpoints of the current edge factors the other weights into one function of each endpoint. The signed testing estimate then bounds that term. Fubini converts the resulting weighted estimate into the rooted rectangle estimate. The proof includes a product-box estimate for any finite root set. [MathOverflow question](https://mathoverflow.net/questions/407316)

The supplement proves the L1 estimate with the same constant for an arbitrary finite independent root set. It also gives a two-root edge whose rooted density changes at a fixed pair of points while the two kernels have cut distance zero.

Compile RootedGraphonCut.lean, RootedGraphonSupplement.lean, and their audit files in a Lean 4.33.1 project with Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. The proof uses only propext, Classical.choice, and Quot.sound. Adaptation credit and the Apache-2.0 license are included in the proof source.
