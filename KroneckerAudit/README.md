# Kronecker coefficients after the tiling audit

**Status.** The finite tiling interpretation survived our audit. We found no error in the proofs or solver claims we checked. Selecting a root in a globally chosen tiling still lacks a polynomial-time verifier. We do not claim a general $\#\mathrm P$ solution of [ProofAtlas 273](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). These are written arguments and computational checks for independent review.

## New results

* [Two layers above the simplex](AuditBinary.md) counts a single binary table, sometimes with two marked hits. This covers all inputs up to two energy units above the minimum, including repeated moves excluded by the earlier proof. The witness uses $O(n\log(n+1))$ bits. All 25,619 comparisons passed.
* [A common cut](AuditRec.md) gives a positive reduction to smaller triples with total size at most the input size in each term. Bounded row blocks give polynomial verification. The two-row block family is $\#\mathrm P$-complete under deterministic polynomial-time Turing reductions using [Panova's unary hardness theorem](https://hexagonmath.org/pdf/2611.01117v1).
* [A one-sided first row](AuditDet.md) uses a skew minor and an injection on ballot tableaux to absorb a negative term, even when the other diagram has a long plateau. The reduction can leave one smaller coefficient.
* [An interior row](Rows.md) gives another one-sided reduction. In the disjoint-row case the verifier uses just ordinary tableaux and intermediate shapes. A counterexample shows where the gap test matters.
* [Square obstructions](Squares.md) proves that the earlier modular test requires superpolynomially many explicitly listed vertices on an infinite positive family. Local elimination by connected components encounters a similar obstruction in both the symmetric and exterior models.

The counting complexity statements use unary size. A positive reduction containing smaller Kronecker coefficients needs a verified way of counting those coefficients before it yields membership. Repeated reductions are useful because the sizes shrink, but the hypotheses need not hold at the next step.

## Audit trail

[Independent checks of tilings and ballot tableaux](AuditPrior.md) gives a way to select roots by elimination without backtracking. This can still require a very large matrix. Sections 7–8 of the binary note and Sections 5–6 of the common-cut note give further checks of the tiling, matching search, ballot rule and earlier local binary proof. The solver returned the correct root counts in 287 independent tests.

For the earlier directed-edge proof we checked the following points.

* The smaller row and column totals at each vertex give the deficit of the reconstructed inner partition. Their sum bounds every individual deficit, including at the last row. This is needed for the converse from tables to skew shapes.
* In the binary forcing construction, the first column bounds total repeats. Saturation at the source and at the cut entering the targets forces all repeats into their intersection. The remaining net sum on the row vertices then exhausts every remaining position. Sorting the resulting multiplicities gives precisely the tableau shape, so each binary completion contributes once.
* In the signed determinant algorithm the two selected column orders must be reversed together. All omitted complete functions exceed the retained weighted degree. Clearing denominators with the squared factorial before Newton iteration makes the integral principal-minor bound applicable even after truncation.
* In the earlier shared-row reduction the common subset of the two marked rows acts trivially. The inverse changes only the first inner part. Its lower bound is the intersection's first part less the total allowed deficit, so the inverse preserves containment and the partition order. The common-cut proof generalizes the four-region calculation.

Section 4 of the interior-row note reports 8,917 independent checks of the edge formula and 277,942 checks of the new formula. Counts across different suites overlap and should not be added as numbers of distinct triples. No finite check establishes the general identities.
