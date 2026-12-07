# Continuous germ problems at singular points of dimension at least three

Status: written proof, not independently audited. See [Proof.md](Proof.md).

Question: H10 for germs of continuous functions at a point p of a semialgebraic set X is decidable when
dim_p X ≤ 2 and undecidable at nonsingular points of dimension ≥ 3. Is some singular point of local dimension ≥ 3
(cone point, isolated singularity, point where the top-dimensional part is a thin horn) still decidable?

Answer: no. Undecidability holds at every point of local dimension ≥ 3.

## Results

| Statement | Status |
|---|---|
| Theorem 1: X semialgebraic over the real algebraic numbers, p real algebraic, dim_p X ≥ 3, arbitrary singularity: H10 for continuous germs at p is undecidable (one computable family of systems per (X, p)) | proved |
| Corollary 2: for continuous germs, decidable iff dim_p X ≤ 2, at every point; singular points are never exceptional | proved (with the earlier surface-singularity package) |
| Horn tubes: the round-cone construction is replaced by a tube of radius τ^{m+1} around a Puiseux arc in the good region of a finite projection, with τ = \|π_d\|^{1/e} defined by equations | proved |
| Real algebraic constants and continuous roots are uniquely definable by equations, so they can serve as constants | proved |

## Open questions

- C^k germs (1 ≤ k < ∞) at singular points of dimension ≥ 3: the construction uses the non-smooth function
 \|π_d\|^{1/e}; is there a C^k version, or a decidable singular point for C^k germs?
- C^k germs at 0 ∈ R² (still open).

## Credits

- The undecidability ingredient is Theorem 8 of `RealFunctionRingsDimensionDichotomy` in this repository, built on the
 unsolvable word problem of Novikov and Boone.
- R. Hardt (semialgebraic triviality); J. Bochnak, M. Coste, M.-F. Roy (local conic structure, curve selection,
 triangulation, semialgebraic Tietze).
- Builds on `ContinuousGermProblemsInThePlane` and `ContinuousGermProblemsOnSurfaceSingularities` in this repository.
