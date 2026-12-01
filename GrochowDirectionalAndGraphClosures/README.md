# Geometric orbit algorithms and symmetry-characterized graph recognition

These written results build on deterministic fixed-slice orbit-closure intersection, its stable-lattice extension, and previous graph reconstruction. All finite-field closure decisions here are geometric over the algebraic closure. An explicitly presented input field is assumed. [Fixed-slice crossover proofs](../FixedSliceClosureCrossovers/README.md)

| Result | Exact scope |
| --- | --- |
| [Uniform finite-field closure intersection](UniformFiniteFields.md) | Deterministic polynomial bit time with both the field characteristic and extension degree allowed to vary. The sampler uses finite étale algebras and never needs to factor its large-characteristic exceptional polynomials. |
| [Quiver quotients over finite fields](QuiversFinite.md) | Uniform geometric comparison for fixed-vertex acyclic quivers with special-linear vertex actions, for cyclic quivers with general-linear vertex actions and unrestricted vertex count, and for specified-weight projective quiver quotients. Each allows a fixed-dimensional arrow group. |
| [Full complex directional decision](Directional.md#3-full-complex-directional-closure-membership) | Decides membership in a directed slice-orbit closure after the two large endpoint actions have been quotiented out, and produces a Laurent slice arc on positive instances. |
| [Shortest cocharacter chain](Directional.md#1-directional-reachability-by-slice-cocharacters) | Computes shortest directed chains of slice cocharacter limits in the endpoint quotient over Gaussian-rational complex inputs and in fixed finite characteristic, including nonclosed targets. |
| [Explicit quotient-limit representative](Directional.md#2-a-quotient-limit-represented-by-one-integral-pair-of-lattices) | Uses one nonzero chart to produce actual residue matrices at a regular endpoint quotient limit. This supports unrestricted subsequent determinant queries. |
| [Constructive full-group separator](Invariant.md) | Every negative complex fixed-slice instance yields a polynomial-size circuit for a scalar polynomial invariant of all three special-linear groups that separates the inputs. |
| [Classical quadrangle graphs and affine elliptic graphs](GroupsOrGraphs.md) | Recognizes the thick classical generalized quadrangle point graphs, their duals and complements, and the six-dimensional affine elliptic family from raw adjacency. Covers arbitrary second inputs to graph isomorphism under the one-input promise. |
| [All Van Lint–Schrijver graphs](CyclotomicGraphs.md) | Extends the fixed-index method to an effective uniform polynomial threshold in the index for generalized Paley graphs, yielding recognition and isomorphism for the entire Van Lint–Schrijver family and its complements. |

The uniform finite-field result strengthens the fixed-slice intersection entry. The full complex directional test and the full-group separator are strong standalone candidates for the Grochow top ten. Together the graph theorems broaden the positive cases of Grochow–Urisman Question 1.9. That question concerns a larger class than the families covered here. Publication priority beyond the cited results is unverified.

The algorithm proofs are written. Lean separately checked the support-projector identity and recovery from consecutive powers. The executable controls test 19,683 specialized rank cases and 3,700 exponent vectors. [Lean companion](Core.lean) · [Finite controls](check.py)
