# Frame schemes and the existential theory of a group

Status: informal, not independently audited.

## Question

The Desargues package shows that faithful point–line realisability over an infinite field K is equivalent to Th_∃⁰(K) once points lie on 3 lines, and that it is linear below that. Is there a group analogue? Take a group G instead of a field, and the Dowling geometry Q_n(G) instead of the projective plane.

## Answer

Yes, uniformly for every group. Points on prescribed coordinate sides become *darts* of a multigraph. Declared transversal lines become *declared triangles*, which must be balanced: the product of the gains around them is 1. Faithfulness says that parallel darts get distinct gains. Undeclared triangles are unconstrained, exactly as undeclared lines are in the Desargues package. The degree of a dart is the number of declared triangles containing it.

| | Statement | Status |
|---|---|---|
| Lemma 1.1 | Faithful G-realisations up to switching = homomorphisms π₁(X) → G that are nontrivial on the digon loops. Here X is the multigraph with the declared triangles as 2-cells. | proved |
| Thm 2.1 | **For every group G, frame schemes with every dart in ≤ 3 declared triangles are polynomial-time equivalent to conj-Th_∃⁰(G)** (systems of equations and inequations without constants). The reductions do not depend on G. | proved |
| Prop 3.1 | Degree 0: linear time for every G. | proved |
| Prop 3.2 | Degree 1: always realisable when G is infinite. | proved |
| Prop 3.3 | Degree 2: X is a pseudo-surface, and π₁ is a free product of closed-surface groups and a free group (the "surface fragment"). | proved |
| Cor 4.1 | Finite G: NP-complete if \|G\| ≥ 3, in P if \|G\| ≤ 2. | proved |
| Cor 4.2 | Torsion-free abelian G: P at every degree, and the theory does not depend on G. | proved |
| Cor 4.3 | Free groups: decidable at every degree, via Makanin. | cited, not re-proved |

**The gadget.** A reference star of darts is gauged to 1. Each identity dart is pinned by one triangle to the star. A three-step *move* then transports a value from one side to any other side through a private node. Each atom xy = z or x ≠ y is then built locally, and every dart lies in at most 3 declared triangles. The move gadget does what Desargues forcing does in the plane: it imposes a relation, here equality of values on different sides, without declaring it.

## Relation to the Desargues Δ = 3 theorem

| | Plane over K | Frame geometry over G |
|---|---|---|
| object | point on a line | dart on a side |
| declared incidence | declared line | declared triangle (balanced) |
| faithfulness | distinct points/lines, declared incidences exact | distinct parallel darts |
| degree ≤ 1 | trivial | trivial (G infinite) |
| degree 2 | linear | surface fragment |
| degree 3 | ≡ Th_∃⁰(K) | ≡ conj-Th_∃⁰(G) |
| forcing gadget | Desargues | reference star + move |

Whether degree 2 is strictly easier depends on G. For H₃(K) it is in P while degree 3 is Th_∃⁰(K): see HeisenbergFramesAndTheWallAtThree. For torsion-free abelian G both are in P: no wall.

## Prior art

- Dowling (1973) introduced the geometries Q_n(G), coordinatised by G.
- Zaslavsky's biased-graph series covers gain graphs, frame and lift matroids, and synthetic geometry.
- DeVos, Funk and Pivotto (arXiv 1403.7667) test group-labellability of biased graphs through a 2-cell complex of the same kind as in Lemma 1.1. Their balanced class is prescribed exactly; here undeclared triangles are free.
- Systems of equations with inequations in free groups: Makanin. Finite groups: graph colouring (folklore); equation solvability over finite groups: Goldmann–Russell.
- As far as we found, the degree-3 equivalence for every group and the degree analysis are not recorded.

## Open

1. A group G whose wall is at 2.
2. Finite G at degree 1 or 2.
3. Unprescribed sides, i.e. points free to go anywhere in Q_n(G).
4. The exact-balance (biased-graph) version.

## Credits

T. A. Dowling; T. Zaslavsky; M. DeVos, D. Funk, I. Pivotto; G. S. Makanin; Z. Sela; M. Goldmann, A. Russell; B. H. Neumann; G. Desargues.
