# Polynomial packing functions on planar lattice sectors

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.** Results labelled PROVED (cond.) use the announced statements `PolynomialValues.lean` (part `Sectors`) and
`FueterPolyaConjecture.lean` (part `PairingUnique`) of L. Alpöge and coauthor (announced statements, December 2026,
alpo.ge/statements_only.tar.gz; full proof not yet public).

## Question

A packing polynomial on a set I of lattice points is a real polynomial mapping I bijectively onto N₀. Fueter and Pólya
(1923) showed the Cantor polynomials are the only quadratic ones on N₀² and conjectured there are no others of any
degree. For sectors S(α) = {0 ≤ y ≤ αx}, Nathanson asked about irrational α, higher degree, and classification;
Gjaldbæk and Sury–Vsemirnov excluded irrational α in degree 2, and Brandt–Gjaldbæk (Integers 25, 2025) classified
all quadratic packing polynomials on rational sectors, leaving open higher degree and sectors with two irrational
rays. The announced `Sectors` statement says: on every sector Sec(s, t) of Z² (any opening, including half-planes,
non-convex sectors and the whole plane) every packing polynomial is quadratic, and on S(α) moreover α ∈ Q. What is
the resulting complete picture?

## Results

| # | Statement | Status |
|---|---|---|
| Fidelity | `SectorPacking`: packing on I(α) ⇒ degree 2 and α ∈ Q (α > 0 real, f ∈ R[x, y]); `AnySector.DegreeTwo`: packing on Z² ∩ Sec(s, t) ⇒ degree 2, for all s < t (opening may be ≥ π) | reading |
| Thm 4 | No QUADRATIC packing polynomial on: all of Z²; the lattice points of ANY closed half-plane through 0 (any boundary slope); any non-convex sector (opening in (π, 2π)) with algebraic boundary slopes | PROVED (unconditional) |
| Thm 5 | On a convex sector, a quadratic packing polynomial with degenerate quadratic part forces both boundary rays rational | PROVED (unconditional) |
| Cor 6 | Convex sectors with algebraic, not both rational, boundary slopes carry no quadratic packing polynomial (answers Brandt–Gjaldbæk's Question 4 in degree 2 for algebraic rays) | PROVED (unconditional) |
| Thm 7 | Every α > 0: packing polynomials of ANY degree on I(α) exist iff α = n/m satisfies the Brandt–Gjaldbæk conditions, and are exactly their quadratic list; on N₀² exactly the Cantor pair | PROVED (cond. `Sectors`, `PairingUnique`) |
| Thm 8 | All sectors of Z²: no packing polynomial of any degree on half-planes, the plane, or non-convex sectors with algebraic slopes; convex sectors with a rational or two algebraic boundary slopes: exactly the transported Brandt–Gjaldbæk list | PROVED (cond. `Sectors`) |
| Open | Sectors with a transcendental boundary slope (none rational): degree 2, nondegenerate quadratic part, area identity φ = √Δ (non-convex: 10 ≤ Δ ≤ 39) or log(m₂/m₁) = 2γJ; existence OPEN | OPEN |

## Known versus new

Known: Fueter–Pólya, Lew–Rosenberg (degrees 3, 4 on N₀²), Nathanson, Stanton, Gjaldbæk, Sury–Vsemirnov,
Brandt–Gjaldbæk (quadratic classification on rational sectors and the reduction of any sector with one rational ray to
S(α)). New here: the half-plane, whole-plane and non-convex sectors (the literature treats convex sectors only); the
column argument showing a degenerate quadratic part forces rational rays on any convex sector; the Lindemann /
Hermite–Lindemann exclusion of all algebraic irrational sectors in degree 2; and, with the announced statements, the
classification in every degree for all sectors except those with a transcendental boundary slope.

## Weakest step

Theorem 5, step (c): the tiling identity between consecutive columns of one residue class, which needs that the
successor column is x + c for x in a fixed residue class and all large x. The announced statements enter only as
"degree 2", and their conjunct "α ∈ Q" is already a theorem in degree 2 (consistent, redundant).

## Open questions

- Quadratic packing polynomials on sectors with a transcendental boundary slope (Brandt–Gjaldbæk Question 4 in its
  remaining form). Lattice-point discrepancy along transcendental edges is the natural next tool.
- Higher-dimensional cones in Z^k, where packing polynomials of higher degree do exist (compositions of Cantor
  polynomials), so no degree statement can hold.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. G. Cantor; R. Fueter and
G. Pólya; J. S. Lew and A. L. Rosenberg; M. B. Nathanson; C. Stanton; K. S. Gjaldbæk; B. Sury and M. Vsemirnov;
M. Brandt and K. S. Gjaldbæk; F. Lindemann, K. Weierstrass, C. Hermite.

Proofs: [Proof.md](Proof.md).
