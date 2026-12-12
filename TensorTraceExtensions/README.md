# Further tensor comparison results

These research drafts give exact search under additional hypotheses and probability bounds for intrinsic constructions. All time bounds use a fixed finite field.

## Search

* [Trace separation](Separate.md) recovers pointed transporters when the second trace radical is small. The separation failure probability can be made smaller than $q^{-Bn}$ for any fixed $B$ on the specified first-radical strata. The time still depends exponentially on the dimension of the second radical.
* [Growing image spaces](Growing.md) proves subexponential mean time with polynomial workspace if the supplied label operator has an eigenvalue of degree growing faster than $\sqrt n\log n$. A second bound trades space for time. Both algorithms list all solutions on every pair.

## The determinant gradient in characteristic two

* [Third moments](ThirdMoment.md) gives a lower bound above $n/3$ for every gradient slice with probability tending to one exponentially fast.
* [Homogeneous products](Generate.md) shows that the products of original and dual slices span a full matrix algebra at a fixed word length.
* [Joint Fourier estimates](GradientBias.md) bounds linear tests of the input and its gradient together, including tests after conditioning on part of the input.
* [Partial contractions](Orthogonal.md) handles two arbitrary prescribed nonscalar matrix coefficients. It also gives an intrinsic nonscalar operator with high probability on the space of matrices of a mode.

That last operator acts on a space of dimension $n^2$. Extracting the needed constraints on the original $n$-dimensional space remains a separate problem. The unmarked uniform classical exact square-root bound with polynomial working space remains open.
