# Where the determinant information goes

*Guide to four research notes with informal proofs*

Over a fixed finite field, let $D=(k^\times)^3$. The stabilizer of a tensor has a determinant image $J\le D$. If an ordinary comparison exists, the determinant triples of all comparisons form a single coset $dJ$. A special-linear comparison exists exactly when this coset contains the identity.

Over $\mathbb F_3$ one can write $D$ as three bits. Consider the scalar tensor $xyz$ and its negative. The allowed determinant triples have odd parity. Each coordinate, and even each pair of coordinates, takes every possible value. None of these projections reveals whether the all-positive triple occurs. The product character distinguishes the two parities. This elementary example persists at arbitrarily large dimensions with scalar pair adjoints by the seven-position construction.

## What can be transferred exactly?

[Algebra isomorphism](AlgebraVolume.md) replaces the tensor comparison by comparisons of unital associative algebras. For each character of the three determinant labels one builds an algebra whose isomorphisms have exactly that character as their determinant. Over the ternary field at most seven separate volume tests suffice for a prescribed triple in the concise case. Characters, unlike coordinate projections, test all correlations. In return, multiplication tensors convert determinant-one algebra comparison back to special-linear tensor comparison in one step. Both sides have corresponding ordinary comparisons. This locates the unrestricted reduction question in a class of algebras with a bounded number of simple components and bounded radical depth.

## Three different ways information can disappear

| Setting | What goes wrong | What the result leaves possible |
|---|---|---|
| [Bounded-order tensor systems](TranslationCharacteristic.md) | Small spaces carrying a prime-order sum constraint in a different characteristic automatically allow forbidden shifts under the lifting hypothesis. | A construction can discard the visible action or use extensions with unavoidable torsion. |
| [Linear measurements and additive shares](OrientationMeasurements.md) | A single active determinant label can require almost the full matrix in nonadaptive field measurements. Even the ordinary yes-promise contains a hard distributed determinant problem. | A centralized algorithm has the full tensor and can compute nonlinear functions. |
| [Linear homomorphism counts](ModularTensorProfiles.md) | Integer counts forget orientation. Modular reduction can erase even the ordinary orbit, including for all sources simultaneously. | Character-weighted counts taken before modular reduction retain the orientation data. |

## The same example tested three ways

Use the seven-position family with the one-dimensional core above, increasing the symplectic half-dimension $d$ in steps of two over the ternary field. The two signs of the core give tensor presentations in a single ordinary orbit, with disjoint determinant cosets relative to the positive one.

1. The algebra construction turns the sign distinction into one volume condition using the product character. For this character the basic three-vertex algebra already suffices since inversion equals identity on the two field units.
2. Any mode of dimension $n$ can carry the distinction alone. Randomize its basis at either determinant. All evaluations restricted to any fixed proper subspace in that mode have exactly the same law in the two cases. The linear measurement bound quantifies what happens for unrestricted linear combinations.
3. Every ordinary homomorphism count agrees even over the integers. More strongly, for any positive-total-dimension source all these counts vanish modulo $3^{2d}$ for every encoded core. The individual invertible determinant fibers vanish modulo $3^{d^2}$, even when some are empty and others are large.

The auxiliary-system lower bound addresses a different question about how a universal determinant marker would have to act. It does not assume that this particular example realizes the entire diagonal sign group.

The common issue is the order of operations. Testing all characters before forgetting the maps preserves the coset. Selecting individual coordinates, imposing local compatibility, or reducing counts modulo a divisor of their common factor can discard the correlations. Only the algebra result is an equivalence of unrestricted decision tasks. None of the restricted observations proves a separation for ordinary decision oracles.
