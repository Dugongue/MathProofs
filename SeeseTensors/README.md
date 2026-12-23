# Seese's conjecture through tensor width, coloring and finite 3-SAT

**Status.** These are informal mathematical proofs for review. They give exact reformulations of Seese's conjecture and sufficient conditions. The unrestricted conjecture remains open here. No claim of priority is made.

The question is whether every class of finite graphs with decidable common ordinary vertex-set MSO theory has bounded clique-width. Universal means able to produce all finite graphs by a fixed such transduction with bounded copying and unary advice. Decidability excludes universality by [finite satisfiability and backward translation](../SeeseBoundaries/Logic.md). Some results use only nonuniversality.

## Exact reformulations

* [Terminal colorings and tensor cuts](Cuts.md) gives a rank-width test with a factor-three gap. It shows that constant positive squared overlap with tree networks of bounded bond dimension already forces uniformly bounded exact dimension for the graph tensors considered here.
* [Size schedules](Envelopes.md) gives an explicit family of finite 3-CNF instances. Seese is equivalent to the statement that for every computable nondecreasing schedule, some prefix produces an unsatisfiable instance. The schedule bounds small representatives for successive logical types. Every fixed finite length can be passed by taking sufficiently large bounds.
* [One computable graph](OneGraph.md) gives a graph of maximum degree four which is three-colorable. It admits a computable proper three-coloring if and only if Seese is false. The graph is countably infinite.
* [Finite certificates](Bridge.md) joins the reductions. For each computable schedule one can test a fixed finite collection of proposed Gram factorizations, local recipes or partition descriptions over the entire associated graph class by a finite SAT instance.

## Structural theorems

* [Tensor probes](Probes.md) detects all nonzero members of a supplied family of bounded-degree Boolean functions with boundedly many common inputs. Under nonuniversality the width question is equivalent to a supplied binary Gram representation by essential variables. Linear functions suffice.
* [Ball localization](Balls.md) gives a coloring that localizes width to induced radius-two balls. A second coloring supplies stable partitions from arbitrary auxiliary graphs without requiring stability of the original neighborhoods.
* [External colors](Colors.md) recovers external owners from unbounded lists and gives a polynomial-size 3-SAT test for a sufficient laminar coloring condition at fixed thresholds.
* [Connected parts](Connected.md) removes the diameter bound in the recovery theorem. It derives a chromatic bound for contact graphs of externally chosen small connected sets in terms of their clique number.

The local proofs build on [one-direction parity](../SeeseOneSided/Operators.md), [bounded overlap and joint interpretation](../SeeseOneSided/Covers.md), [sparse graphs](../SeeseOverlap/Foundations.md) and [simultaneous transversals](../SeeseCovers/Both.md). [Courcelle and Oum](https://www.sciencedirect.com/science/article/pii/S0095895606000463) treat the variant with parity in the logic. [Siebertz's decomposer](https://arxiv.org/abs/2611.36387) supplies the bounded-width expression trees used in the reverse Gram construction.

The remaining existence problem has two equivalent forms. One needs a successful finite certificate on each computable schedule, or a proof that every infinite schedule keeping all terminal instances satisfiable escapes all computable upper bounds. A graph of diameter two may already be its own radius-two ball. The coloring and tensor results therefore do not on their own force termination.
