# Local agreement and global subspaces

On **one fixed smooth rational affine cubic**, consider rational mixed Hodge substructures of the first positive homology with fixed graded dimensions, including a line of bottom weight. An integral linear functional tests whether that line's lattice maps onto the integers. The only input is an integer $t$ specifying the functional along one unipotent orbit.

For every $t$, two global witnesses give the images $4\mathbb Z$ and $9\mathbb Z$. In particular one can pass the test at every prime. Yet existence of a single witness giving $\mathbb Z$ can encode any computably enumerable set. The same test works with global Galois stability and on the lines of one smooth projective hypersurface.

## Geometry and arithmetic

* [One cubic and an undecidable primitive pairing](OneCubic.md) gives the reduction, including the exclusion of spurious solutions at infinity.
* [Everywhere locally isomorphic cohomology](Cubics.md) constructs families with identical local representations at every place and every coefficient prime. Distinct inputs have zero global Hom in the first positive degree, even after arbitrary finite extension, yet each representation is a subquotient of finitely many copies of any other. Their global invariant-subspace schemes can be prescribed, including their nilpotents.
* [Curves of every genus over any field](Curves.md) puts any projective scheme inside a smooth hypersurface preserving maps of bounded image degree even under arbitrary covers and infinitesimal variation. The bound grows with the hypersurface degree. In particular every projective scheme over every field occurs as the entire scheme of lines of a smooth hypersurface.
* [The same obstruction to lifting lines and Galois subspaces](Lifting.md) combines the two constructions. One can prescribe exactly when lifts cease to exist at a finite list of primes. The relative plane construction alone works even at two.

## Evolution equations

* [A sharp relative heat profile](Heat.md) gives one heat trajectory approximating both the velocity and gradient of any finite-energy Leray–Hopf solution on $\mathbb R^3$, with relative error $o(t^{-1/4})$ in each norm. The converse characterizes possible joint energy and dissipation laws. The proof treats the late regular part and makes no assumption about a blowup construction.
* [Newtonian escape exponents](Escape.md) compares the full joint laws of lower and upper exponents in different regimes after restriction and rescaling. Even the diffuse law of exact limiting powers distinguishes the Turing degrees of the jumps of the mass data.

These informal mathematical proofs draw on four series in [OpenAI's December 31 release](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#december-31-2026). The Newtonian application assumes the stated dynamical inputs of Newtonian Paper IV. The vacuum interpretation in the curve note assumes Vacuum Paper IV. The simultaneous-realization refinement in Section 7 of the cubic note invokes arithmetic Paper XVI.B. The primitive pairing theorem is independent of those three assumptions.
