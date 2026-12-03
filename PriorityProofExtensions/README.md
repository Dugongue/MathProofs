# Extensions to the MathProofs priority proofs

> **Status of the Rademacher Hanner results in this repository.** Four functions, all \(p\): complete, in [RademacherHannerFour](../RademacherHannerFour/README.md). Every finite length: \(p\ge2.587\), in [RademacherHannerMomentBounds](../RademacherHannerMomentBounds/README.md). Five signs: \(p\ge49/20\); six signs: \(p\ge5/2\), in [PriorityProofsSecondRound](../PriorityProofsSecondRound/HannerFiveSix.md). The Hanner note here (five signs at \(p\ge8/3\), per-length widening below \(3\)) is superseded by the results above.

- [Cup-polynomial extension](CupPolynomialExtension.md) classifies the relative extension problem at the first obstruction for homogeneous cup polynomials over \(\mathbb Z/m\). Formal additivity gives polynomial time. Every nonadditive polynomial in the stated family gives NP-completeness.
- [Imaginary quadratic completion](ImaginaryQuadraticCompletion.md) proves NP-completeness at rank two for every fixed imaginary quadratic order, with polynomial-bit witnesses. Rank three is the first undecidable rank.
- [The reverse embeddability reduction](EmbeddingReverse.md) uses the Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\) stated by Bhargava and Burungale. It gives a fixed quartic encoding and, in the previously proved forward range, conditional polynomial-time equivalence.
- [Dimension-seven embeddability](DimensionSevenEmbedding.md) proves unconditional rational Diophantine hardness at \((4,7)\) and \((5,7)\). It uses an arbitrary-degree Whitehead-product cylinder with two separate exits, and assembles whole rows by connected-sum cobordisms.
- [Rademacher–Hanner exponents](HannerExponent.md) lowers the unrestricted five-sign endpoint to \(8/3\) and widens the high-exponent interval for \(n\) signs below \(3\), from exponentially small width to order \(1/n\).

These are written proofs. The cup and rank proofs were checked with separate finite arithmetic controls. The Hanner argument uses Harper's vertex-isoperimetric theorem. The general extension trichotomy and the full Rademacher–Hanner range remain open.
