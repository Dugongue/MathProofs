# NP-hard membership in two central orbit closures

Two separate reductions address complex orbit-closure membership for the determinant and for matrix multiplication. Each uses an explicit target, and the tensor reduction uses a binary target. We also give an exact complexity classification for fixed tensor network graphs.

## The determinant

[The determinant proof](DeterminantClosure.md) starts with Boolean clauses requiring both truth values. It produces a sparse polynomial of degree $d$ with integer coefficients. In yes instances a rational homogeneous linear substitution in the size-$d$ determinant gives the polynomial. In no instances even a coefficientwise limit of size-$d$ affine determinants cannot give it.

The central step keeps two complementary subspaces distinct in a limit. At a smooth zero, the quadratic term on the tangent space saturates its rank bound. A directional derivative of the cubic term separates the coordinates into two-dimensional spectral spaces. On each such plane a nondegenerate quadratic has two distinct isotropic lines. This recovers both sides of the assignment. In the construction, elementary interpolation makes the polynomial independent of which assignment is used.

[The degree-four proof](Quartic.md) gives hardness even for a dense coefficient list of a polynomial of degree at most four, with size bound growing independently of degree. Two nilpotent operators separate coordinate spaces, and a cancellation identity keeps all the terms within degree four. This is an affine complexity statement.

## Matrix multiplication

[The tensor proof](MatrixClosure.md) produces a fully specified multiplication table of dimension $N^2$. Its membership in the three-factor orbit closure of size-$N$ matrix multiplication is equivalent to its membership in the closure for a single basis change acting on algebra laws. Both problems are NP-hard.

In the constructed algebras, lifting a system of orthogonal idempotents converts the question into comparisons of projective matrix products. A single anchor pair fixes a common coordinate system. Auxiliary projections then encode a homogeneous bilinear system, including the possibility that a product loses scale in the limit.

## Graph classification

For each fixed finite simple graph with a cycle, [exact tensor network realization](Cycles.md) on fully specified binary inputs is equivalent to polynomial feasibility over the chosen field. Over the complex numbers, [membership in the closure](MatrixClosure.md) is NP-hard. Both statements hold with one common bound on every bond dimension. For forests the usual flattening test handles both versions.

## Scope and literature

For the general orbit-closure problem in algebraic complexity see [Bläser, Ikenmeyer, Lysikov, Pandey and Schreyer](https://arxiv.org/abs/1911.02534). For network ranks see [Ye and Lim](https://arxiv.org/abs/1801.02662). The fixed source families, input conventions and groups are specified in each proof. In particular the determinant input uses a list of nonzero coefficients, while the matrix multiplication input uses a dense array. None of these reductions establishes a lower bound on the determinantal complexity of the permanent.

These are informal proofs for independent review. No priority claim is made.
