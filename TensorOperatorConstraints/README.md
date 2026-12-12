# Constraints and intrinsic operators in tensor comparison

These are research drafts. They study ways of finding or using constraints on one of the three maps in ordinary tensor isomorphism.

* [Comparison with a small common centralizer](Commutant.md) treats a tuple of matrices with an affine family of possible conjugates. Bounded parameter dimension and bounded common centralizer dimension give deterministic polynomial mean time and polynomial space. The last section allows propagation to another mode by polynomial operations.
* [Quadratic rank bounds](SharpSpectrum.md) and [restrictions and symmetries](Macroscopic.md) analyze two operators on the space of matrices in characteristic two. For unequal coefficients a nonscalar in the Lie centralizer would give an intrinsic line on the stated high-probability event. Existence of such a nonscalar remains a separate condition.
* [A quadratic trace pairing](Twist.md) constructs a generically nonscalar operator on a mode. Sections 5 and 6 analyze the raw determinant separately. Over the binary field the sum of the labels of invertible slices gives a covector that is nonzero except with probability $O(2^{-n})$, including conditional on either value of the mixed discriminant.

The binary covector currently costs $2^n\operatorname{poly}(n)$ to evaluate. Even a useful mark must be obtained within the time budget for unrestricted comparison. These results leave the uniform classical square-root bound with polynomial workspace open.
