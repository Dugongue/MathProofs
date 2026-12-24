# Applications of observation and realization

These proofs address questions about representations of elementary abelian groups and the cohomology of contextuality. They use two forms of observation. For a family of operators one can take the image of a simultaneous action or the common kernel of those actions. For a cover of measurements one can ask which compatible formal observations extend to actual assignments. In each problem we determine what can be prescribed independently and what must persist under restriction.

## Modules and Grassmannians

The starting points are the questions on [page 3](https://arxiv.org/pdf/1106.4474#page=3) and the two conjectures in [J. Carlson's appendix](https://arxiv.org/pdf/1106.4474#page=58) to Carlson, Friedlander and Pevtsova's *Representations of elementary abelian p-groups and bundles on Grassmannians*.

* [Splitting independence](Extrema.md) extends Theorem 2.9 to all powers. A polynomial matrix has the same maximal-rank behaviour along every lift of a tuple modulo the square of a commutative nilpotent algebra. The exceptional sets for radical and socle ranks are intrinsic. Their usual determinantal thickenings can change, with examples at every admissible dimension and power.
* [Simultaneous realization](Profiles.md) prescribes every proper closed jump scheme for both tests, in every subspace dimension and power, with **one module**, uniformly over all splittings. The only forced identifications are when the observed power has dimension one. The proof uses a degree-wise Grassmannian embedding, a space of exterior relations, extra summands for larger observations and a dual module to control lower powers.
* [Quantum complete intersections](Quantum.md) proves the proposed extension of Proposition 9.2 to every prime greater than three, and gives the exact degree range in the final nonconstancy question. This includes all the proposed two-plane degrees for at least four variables and truncation order at least three. The statement requires qualification for smaller parameters. The largest socle schemes in the varying range are reduced unions of products of projective spaces indexed by noncrossing partitions.

The realization theorem recovers the topology via the higher radical or socle tests. For the different question of higher-order support and rank varieties defined by homological conditions, see [Bergh and Jorgensen, Sections 3–4](https://arxiv.org/abs/1511.03991). No new solution of that earlier support-variety problem is claimed here.

## Contextuality

[Carù's Conjecture 9.1](https://arxiv.org/pdf/1807.04203#page=44), also [Conjecture IV.41 of his thesis](https://www.cs.ox.ac.uk/people/aleks.kissinger/theses/caru-thesis.pdf#page=110), asks whether iteration of the joint model eventually makes the cohomological test complete.

* [Joint cohomology](Joint.md) disproves the conjecture. It characterizes detection at every level by the induced graph of contexts assigned basis vectors in a compatible formal family. One counterexample has a contextual square through every section, addressing Proposition 8.2 and Theorem 8.4 as well. Another answers the [question about failure of the cyclic contextuality property](https://www.cs.ox.ac.uk/people/aleks.kissinger/theses/caru-thesis.pdf#page=204).
* [Quantum measurements](Bell.md) realizes failure at every original section and every level with a pure entangled state in local dimension four. The construction uses an existing 18-ray parity configuration and a common choice of quaternionic frame giving exact control of the measurement supports.
* [Complete covers](Covers.md) gives a converse theorem with sharp detection levels. For finite connected measurement covers, completeness for all models holds exactly for covers with a join tree, intersection graphs that are cycles, and triangles with at most one pendant path per corner. The obstruction outside these cases uses signed compatible assignments with a distinguished exceptional constraint.

The model-level and cover-level statements concern the iterated joint construction and the quantifier over all descendants in Definition 7.1. They leave the separate result for a single cyclic scenario intact.
