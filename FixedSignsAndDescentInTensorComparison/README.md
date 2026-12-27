# Fixed signs and descent in tensor comparison

Given a pair of diagrams over the ternary field, suppose every source automorphism has positive determinant on a designated vertex. Fixed-sign comparison asks whether there is a positive transporter. After an ordinary comparison succeeds, every transporter gives the same answer. The promise does not identify that answer. The complementary reversal problem asks whether a negative source automorphism exists.

These research notes give exact structural results and conditional algorithms. They do not settle the unrestricted reduction of special-linear to ordinary tensor isomorphism.

## Results

1. [The orientation double cover](fifteen-geometry.md) proves that fixed sign forces a square-root character on the geometric identity component. It gives the correction for a geometric transporter and identifies the remaining finite-component issue.
2. [Descent through large odd primes](fifteen-descent.md) shows how to preserve all quadratic determinant characters simultaneously outside a polynomially bounded number of exceptional prime degrees. No geometric transporter is needed to choose a list of degrees. Computing the extension sign sets is a separate problem.
3. [The two-part of the index](fifteen-algebra.md) bounds the surviving natural dimensions of every fixed sign by three times the two-adic valuation of an ambient unit-group index. A logarithmic bound suffices for polynomial recovery with ordinary tensor decisions, allowing Las Vegas finite algebra preprocessing. This index bound is a promise.
4. [Coupled scalar equations](fifteen-arithmetic.md) tests whether supplied determinant relations force a requested sign using the full two-primary scalar groups. It handles some unbounded dimensions even when taking norm signs first loses information.
5. [Coupled hidden comparisons](fifteen-probes.md) proves that access to both a hidden comparison and its inverse through arbitrary bounded-width tensor constraints still requires exponentially many queries in the singleton model. It also treats simultaneous independent choices for reversal. This result concerns hidden matrices, without access to the original input tables.

The descent theorem and the scalar test can be combined. After a positive ordinary comparison, if any odd extension test certifies a singleton, that value is the ground-field sign. For simultaneous sign sets, intersect sufficiently many exact extension answers as specified in the descent theorem. The unresolved case includes large surviving matrix factors where the index is uncontrolled, the available scalar equations leave sign ambiguity and no suitable geometric comparison data are available.
