# Real border rank and tensor catalysts

A real tensor can have a known optimal complex decomposition and still pose a difficult decision problem over the reals. Even when all real tensor powers fail to attain their flattening bounds, their ranks can approach the bounds in the asymptotic exponent. Over the rationals, the same failure can be invisible over every completion.

These are **written proofs for independent review**. No claim of priority is made. The central tensor theorems are not Lean-certified.

| Proof | Main conclusion |
|---|---|
| [Real border rank](Real.md) | Thresholding real Euclidean border rank is complete for the existential theory of the reals. The reduction supplies independent symmetric slices and an optimal Gaussian-rational decomposition. |
| [Every positive power](Powers.md) | The strict real gap persists at every positive power. An arithmetic variant encodes rational polynomial systems over all characteristic-zero fields. The minimum dimension of a returned auxiliary tensor in each mode is the least solution-field degree. |
| [Local and global ranks](Fields.md) | Three-entry tensors of dimensions $O(n^2)$ admit exact restrictions locally and over all finite commutative rings. Over the rationals the exact catalyst cost at every positive power is $2^{2n-3}$ in each mode. |
| [Group codes](GroupCodeCatalysts.md) | Shared catalyst costs for Galois multiplication tensors coincide with projection cardinalities of finite group codes. The ratio of separate to shared costs across a cut equals the flattening rank. |

The first two proofs use a symmetric matrix section. The third uses a smaller asymmetric construction, which also bounds the one-copy rational rank by one above the flattening bound. The fourth treats reversible conversions. In all four, tensors of order three are grouped mode by mode when taking products.

The real reduction uses the established ETR-INV and distance-zero theorems. All other named dependencies and their roles are given in the individual notes. Effective abc is used only to choose factorial centers in the third note. Schanuel's conjecture is used only for the optional one-logarithm parameters in the fourth. Neither hypothesis is needed for the four conclusions in the table.

