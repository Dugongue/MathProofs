# Two product constraints cannot cut out N (τ_+ = 3)

**Status: written proof, not independently audited.** See [Proof.md](Proof.md).

Question: how many product constraints l·l′ = l″ (on top of linear equations over Z) does a system need for its
projection to one unknown to be exactly N = {0, 1, 2, …}? Three suffice (u = a² + b² + c² + c). Earlier packages
excluded two products except for one case: a single genuine equation α p₁ + β p₂ = ψ whose four factors are linearly
dependent (squares, shared factors: a² − db² = ψ, a² + βbb′ = ψ, a² ± b² = ψ, …). This package closes that case.

## Results

| Statement | Status |
|---|---|
| One genuine equation, factor rank ≤ 3: the projection contains a negative integer or has density 0 | proved (written) |
| Hence two product constraints never define N: **τ_+ = 3** | proved (written), with the earlier packages for the other cases |
| Rank ≤ 2: integer points on conics (ellipse, parabola, Pell orbits, lines) | proved |
| Rank 3: in a coordinate along the common null direction of two factors, constraint and output are linear, reducing to a core quadric sk = b v² + c | proved |
| Core, affine output: split quadric (rational lines) → slopes vanish; one sheet → negatives (lattice orbit directions); two sheets → a sieve over primes inert in one quadratic field and split in another, possible exactly because −bc is not a square | proved |
| Core, quadratic output: cubic families, lattice-orbit negativity, divisor-bound counting, and a coordinate change sending the rank-one borderline case back to the λ·sk case | proved |

## Method in one paragraph

Pick one factor from each product with independent linear parts and a rational direction v₀ killing both. Both
products are then affine along v₀, so the constraint and the output are linear in the v₀-coordinate. Eliminating it
leaves an affine quadric sk = g(v). Low-degree g gives quadratic images of planar lattice cosets (Bernays–Landau). For
sk = bv² + c, families with s or k fixed are two-sided progressions on which the output is a polynomial in v, which
forbids all odd and negative leading terms; a lattice of integral isometries makes the integral points approach every
light-cone direction, which forbids every negative direction of the output's quadratic part; what survives is counted
with the divisor bound, except affine outputs on two-sheeted hyperboloids, which are handled by a prime sieve.

## Open questions

- The same question for other one-sided sets (e.g. the set of values of a positive definite ternary form) with two
 products.
- Exact counting: for affine outputs on two-sheeted quadrics the image can have about X/(log X)^{1/2} or fewer elements
 up to X; determine the true order.

## Credits

C. F. Gauss and A.-M. Legendre (three squares); P. Bernays and E. Landau (density of values of binary forms); A. Borel
and Harish-Chandra (arithmetic lattices); E. Witt; P. G. L. Dirichlet. Builds on the packages
MultiplicativeComplexityThresholds, ProductThresholdSignSavings (Proposition B), CubicFormsNeedFourProducts (§4) and
TwoProductPositivityGenericCase in this repository.
