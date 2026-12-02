# Arithmetic and connectors for PL two-complexes in four dimensions

We give a computable reduction from rational polynomial solvability to a version of the PL embedding problem where the core and each individual connector embed, and every connector avoids the anchor. Connector intersections with other pieces may occur. Using Bhargava and Burungale's Diophantine definition of the integers in the rationals, this version is recursively enumerable complete. [Reduction and exact scope](ConnectorReduction.md) · [Arithmetic source](https://arxiv.org/abs/2611.16130v2)

- [Genus-two cap and exact interior connectors](Alternative.md) constructs a local integer Heisenberg complement. Every finite collection of disjoint interior loops with zero period sum in each group bounds disjoint genus-one connectors.
- [PL port geometry](Geometry.md) gives exact copying and affine shifts between gates with common first input, signed second-input constants, a linear-work decision test for the shift-wired family, and disjoint graph relator disks cleared by a single orientable cap handle.
- [Commutator-only compiler and nilmanifold model](Compiler.md) gives a second arithmetic formulation and independently placed torus carriers.
- [Previous anchor and multiplication construction](LinkGadgets.md) gives the universal odd linking scale used in these proofs.

The geometry is proved in writing. Four supporting determinant and denominator lemmas passed independent Lean kernel and axiom audits. The question for ordinary PL embeddings requires simultaneous attachments to the other parts of the complex with no intersections outside the abstract incidence pattern.
