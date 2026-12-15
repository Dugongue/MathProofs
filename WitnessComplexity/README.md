# Recovering witnesses in tensor and algebraic complexity

These are written proofs for independent review. The common question is what can be recovered from a proposed solution when the allowed transformations may mix coordinates, use a larger field or approach a singular limit.

| Decision problem | Result and scope |
| --- | --- |
| [Symmetric subrank and symmetric border subrank](Symmetric.md) | NP-hard over the complex numbers and $\exists\mathbb R$-complete over the reals for every fixed degree at least four. The reduction separates exact attainment from failure even in the closure. |
| [Ordinary tensor subrank](Subrank.md) | Equivalent to polynomial feasibility over each fixed field, even for binary tensors with sparse symmetric slices of matrix rank at most two and maximal geometric border subrank. The same exact decision persists in every positive grouped power. |
| [Orbit closures](Orbit.md) | Complex NP-hardness and real $\exists\mathbb R$-completeness for homogeneous forms and alternating forms of each fixed degree at least three, Lie algebras of class two, commutative algebras with zero triple products and their unitizations. The source depends only on size. |
| [Mixture compression](Mixtures.md) | $\exists\mathbb R$-complete for a fixed number of observations at least two even given a rational mixture representation. The matrix construction transfers nonnegative rank to the excess of completely positive rank over matrix rank. |
| [Matrix spaces and quantum states](Moments.md) | A Boolean circuit gives a space spanned by rank-one matrices in the positive case, with no nonzero matrix of rank at most a prescribed constant in the negative case. The moment construction also separates full separability from high Schmidt rank throughout the support. |
| [Complex border rank](Border.md) | NP-hard additive gaps at the slice bound with strictly positive integer symmetric slices. Every nonzero negative-case slice combination has high rank. The gaps persist in grouped powers. |

[Moments](Moments.md) supplies the complex reduction for [symmetric subrank](Symmetric.md) and the matrix space used in [border rank](Border.md). For the field-by-field exact result in degree at least five, [symmetric subrank](Symmetric.md) uses the affine chart in [ordinary subrank](Subrank.md). The other arguments can be read independently.

A rank test asks how few summands suffice. A subrank test asks how large a diagonal tensor can be extracted. A border test allows limits. The real results use Euclidean closure and the complex results use Zariski closure. All complexity bounds refer to explicit finite inputs. No priority or formal verification is claimed.
