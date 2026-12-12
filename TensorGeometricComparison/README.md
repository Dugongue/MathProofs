# Tensor comparison over the algebraic closure

The first three research drafts treat exact comparison of ordinary three-tensors over a fixed finite field with a supplied constraint. The remaining two give quantitative estimates used to investigate how such constraints might arise.

* [Geometric comparison](Geometric.md) proves a single event controlling every independent tuple of a fixed number of labels over the algebraic closure. This yields deterministic polynomial mean time for listing under a bounded-dimensional affine constraint on their images. The ambient field extension can have polynomial degree.
* [Moving eigenmatrices](Eigenmatrix.md) allows the conjugate of a label operator to vary in an affine space. A differential argument removes redundant variables in the search.
* [Short invariant flags](Jordan.md) extends this comparison to eigenvectors and Jordan chains together. With bounded target dimension it suffices to have a constant number of eigenvalue occurrences of bounded geometric multiplicity. There is no restriction on the remaining elementary divisors.
* [A rational pencil of trace pairings](Parameter.md) gives polynomial-time pointed recovery on a range of intermediate trace radical dimensions, with estimates strong enough to apply to every invertible point simultaneously in that range.
* [Rank-sensitive Fourier estimates](SharpBias.md) proves that in characteristic two the contraction with the determinant gradient is injective modulo scalars on a prescribed subspace of dimension up to $2n$ with exponentially high probability.

The supplied-constraint theorems include the exceptional source costs. They do not bound the probability of obtaining such constraints from an unmarked input. The Fourier estimates concern prescribed spaces, so a space chosen after inspecting the tensor needs its own analysis.
