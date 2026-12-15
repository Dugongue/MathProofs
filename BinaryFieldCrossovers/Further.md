# Extension degrees, code equivalence and modular tensors

A determinant-constrained diagram can need an exponentially large extension field degree even when all its vertex spaces have dimension at most three. A rank-two completion pattern can enforce such a degree using only zero and one pins. These are two realizations of the same arithmetic operation, powering by a large exponent with a small circuit.

The six written proofs below build on the [first set of results](README.md). Each reduction specifies its input and output. None of the proofs requires the correctness of the proposed binary-field logarithm algorithm.

## Field extensions and proof complexity

* [Extension degrees for determinant-constrained diagrams](Degrees.md) gives the full set of successful degrees for any fixed coset of allowed base-field determinants. It is empty or consists of the multiples of one integer. For a single prescribed tuple, computing the first degree is polynomial-time equivalent to finding multiplicative orders. This holds even for special-linear comparison. Vertex dimension two always permits descent when any solution exists. Dimension three permits exponential delay.
* [Binary rank-two completion and exceptional fibers](Completion.md) gives two explicit families with a marked entry. Degree-two Polynomial Calculus suffices at every inconsistent fiber. Static Nullstellensatz needs linear degree at the generic fiber, even with all minors and all unused entries. There is an exponential monomial bound in the coordinate system and a degree-dependent tradeoff in the full system.
* [A binary completion scheme that is a field](Tower.md) constructs a square pattern of order $6k+7$ over $\mathbb F_2$ whose coordinate ring is a field of degree $2\cdot3^k$. Its geometric points form one Frobenius orbit. It retains the dynamic and static degree separation.

## Moving coordinates

[Code equivalence with coupled multipliers](Codes.md) allows unknown permutations inside any number of coordinate blocks. If the multiplier and determinant subgroup respects those permutations, bounded dimension or bounded codimension suffices for exact counts and witnesses with binary-field order and logarithm queries. Arbitrary multiplier constraints already give NP-complete decision and #P-complete counting for dimension-one full-support codes over $\mathbb F_4$. This hardness concerns the additional subgroup constraints.

## Tensor isomorphism over prime-power rings

* [Lifting and counting isomorphisms](Lifting.md) identifies the torsion images a comparison must preserve after quotienting out the radicals of a multilinear form. It gives the exact number of lifts and a reduction without enlarging the free modes when two factors are free and the entries generate the third.
* [A small free tensor for an arbitrary third module](Free.md) removes the generation hypothesis by adjoining repeated one-row diagrams. The resulting single comparison preserves the minimum number of generators in the third mode, permits recovery from every witness, and has a computable count conversion.

## Scope of the field input

Kaiyi Zhang’s [withdrawn preprint](https://hexagonmath.org/2612.02048v1) motivated the separation between order queries, logarithm queries and direct computations. The [earlier review](README.md) records the scope of the kernel replay. Accepting the exported bit-level theorem discharges the binary-field queries in the diagram and code algorithms by polynomial-time composition. No sharper bit exponents are used. The arguments here are informal, with no claim of priority.
