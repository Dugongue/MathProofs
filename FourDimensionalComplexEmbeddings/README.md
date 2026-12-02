# PL embedding of finite two-complexes in four dimensions

The decision problem takes a finite simplicial complex of dimension at most two and asks whether some subdivision admits a linear embedding in four-space. The literature proves NP-hardness and leaves decidability open. The results below give exact changes of representation, sufficient conditions and relative arithmetic constructions. [Matoušek–Tancer–Wagner](https://doi.org/10.4171/JEMS/252) · [Arone–Krushkal, Section 8](https://arxiv.org/html/2101.10995#S8)

## Three incidences suffice for the full decision problem

Every complex with at most two incident triangles at an edge PL embeds in four-space. An arbitrary complex has an embedding-equivalent replacement of linear size with at most three incident triangles at every edge. NP-hardness therefore already holds at the first nontrivial edge bound, even with a fixed bound on vertex degree. The construction lets future decision and undecidability work restrict attention to three pages per edge. [Incidence theorem](EdgeIncidence.md) · [Exact finite checker](check_incidence.py)

## Gluing and structured embeddability

A graph can be used as a common interface between every pair of embeddable two-complexes exactly when it is a forest. The positive construction also handles cyclic arrangements when distinct interfaces in a piece are disjoint. For induced tree decompositions with forest overlaps and bags of at most seven vertices there is a polynomial-time algorithm to find the decomposition and decide embeddability on the decomposable class. [Forest gluing](Whitney.md)

A chordal graph is 4-flat exactly when its clique number is at most six and every five-clique lies in at most two six-cliques. This gives a polynomial-time classification on chordal graph inputs. Every graph of treewidth at most four is also 4-flat. In particular every two-complex over such a graph PL embeds in four-space. The bound is sharp at five. The proof keeps a clean spare tetrahedron at each four-clique during the recursive construction. A planar cone can also be kept while adding faces incident to either of two fixed vertices. This gives a positive answer for the published arXiv version's family of complexes based on K3 joined to a clique. A separate theorem proves that clique sums of two-apex graphs along arbitrary four-cliques are 4-flat, so all two-complexes with those underlying graphs embed. The analogous universal conclusions fail at five and six. These are restricted results for the relative-cone and graph clique-sum questions of Georgakopoulos and Winter. [Relative cones and clique sums](Handles.md)

## Linking numbers and multiplication

The capped anchor and a further annulus force each marked torus to satisfy xy = λz with a single odd linking coefficient λ shared by all gates. In the canonical embedding λ = 1, and every list of integer products has simultaneous PL witnesses. Additional annuli share first inputs among arbitrary specified groups of gates. [The capped anchor](LinkGadgets.md) · [Pinned multiplication](PinnedGates.md) · [Sharing first inputs](FirstInputWires.md)

For a common arrangement of any number of Hopf spheres, the periods of a marked torus are realizable exactly when the differences of the winding rows span a rational line or vanish. Any finite collection of compatible tuples has disjoint simultaneous realizations. [Simultaneous winding data](HopfArrangements.md)

## The unrestricted problem

The new constructions leave one central obstacle to a halting reduction. An absolute input is a finite abstract complex. It has no numerical linking declarations. The multiplication pieces already have a common nonzero scale. First-input readings can already be shared within arbitrary specified groups. A full reduction still needs output-to-input and second-input attachments with simultaneous PL witnesses for an arbitrary connected arithmetic network.

The geometric theorems are written proofs. The Lean file covers the determinant identity for affine winding rows and the numerical size bound of the edge replacement. The finite incidence checker checks triangulations and counts rather than deciding embeddability. [Supporting Lean source](EmbeddingArithmetic.lean)
