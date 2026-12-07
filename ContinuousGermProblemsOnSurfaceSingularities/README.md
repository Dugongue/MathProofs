# ContinuousGermProblemsOnSurfaceSingularities

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem for germs of continuous functions at a point p of a semialgebraic set X ⊂ R^N: given polynomial equations P(x, y) = 0 with integer coefficients, is there a continuous map F, defined on X near p, with P(x, F(x)) = 0? The package `ContinuousGermProblemsInThePlane` answers this (decidable) for X = R², p = 0. The dichotomy package `RealFunctionRingsDimensionDichotomy` proves undecidability for germs at 0 ∈ Rⁿ, n ≥ 3. Here p may be any point of a set of local dimension ≤ 2: a cone vertex, a point where several sheets cross, a Whitney umbrella, a point where surface and curve pieces meet.

## Results

| Claim | Status |
|---|---|
| Lemma 2.1: graph-valued triviality. For a semialgebraic family Z_t → L over a compact 1-dimensional base L, a finite semialgebraic partition of the parameter space on whose pieces section existence is constant and sections transport continuously | PROVED |
| Theorem A: a continuous germ solution at p exists iff there is y₀ with (p, y₀) ∈ V and, for all small ε and all r ≪ ε, the tube problem over the link L = X ∩ S(p, δ) (via the local conic structure map) has a continuous section | PROVED |
| **Theorem B: H10 for continuous germs at any real algebraic point p of a semialgebraic set with dim_p X ≤ 2 is decidable**, uniformly in (X, p, system) | PROVED (inputs: Coste's triviality theorem for families of functions over Q^rc, local conic structure, decidability of C⁰ sections over 1-dimensional bases) |
| Corollary C: semialgebraic witnesses suffice | PROVED |
| Corollary D: local dimension dichotomy. For X algebraic over Q and p rational: decidable if dim_p X ≤ 2; undecidable (C^k, every 0 ≤ k < ∞) at nonsingular points of local dimension ≥ 3 (integer linear projection + the cone construction of the dichotomy package) | PROVED |

## Method

- The local conic structure theorem identifies X near p with the cone over its link L, a compact graph. It replaces polar coordinates.
- Triangulate L and take a continuous function h: L → R that is injective on every closed edge and takes distinct integer values at the vertices. Coste's triviality theorem for the single function h ∘ τ, with the vertex and edge preimages marked, gives homeomorphisms of the fibres. If one fibre has a section, every vertex fibre is non-empty, so the homeomorphism λ_t of R fixes the integers h(v). Then λ_t induces a homeomorphism of L compatible with the projections, and sections transport.
- The apex is handled as in the plane case: a tube of radius ε around the limit value, with r ≪ ε inside one trivial cell, and a path into the apex.

## Open questions

- C^k germs (1 ≤ k < ∞) at points of 2-dimensional sets, already at 0 ∈ R²: a topological trivialisation does not control jets.
- Singular points of local dimension ≥ 3: is there a singular point (e.g. an isolated singularity with a link of dimension ≥ 2) where continuous germ problems are decidable? Undecidability at nonsingular points uses a projection that is a local diffeomorphism.
- Complexity of the decision procedure.

## Credits

- Michel Coste: definable triviality of families of functions (*An Introduction to O-minimal Geometry*, Thm 5.24).
- Robert Hardt: semialgebraic local triviality; Jacek Bochnak, Michel Coste, Marie-Françoise Roy: local conic structure, triangulation, Tarski–Seidenberg (*Real Algebraic Geometry*).
- Earlier packages in this series: `ContinuousGermProblemsInThePlane`, `RealFunctionRingsDimensionDichotomy`, `HomogeneousGermProblemsInThePlane`.

A web search found no prior decidability result for rings of continuous germs on singular semialgebraic sets.

Files: `Proof.md`.
