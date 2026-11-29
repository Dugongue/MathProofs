# Exact arithmetic representations for Hamiltonicity and proof search

This second pass on the Boolean separation route establishes sufficient conditions for exact symbolic compilation and arithmetic proof search. The uniform P versus NP question remains open.

- [Determinant partition certificates](HcPartitionCertificate.md) give an output-sensitive compiler when few different cycle partitions occur, even with exponentially many cycle covers. The complete host requires exponentially many terms in this determinant dictionary. Lean independently checked the [finite-poset uniqueness lemma](PartitionCertificate.lean) used in the argument.
- [Sign filters](HcSignFilter.md) give a separate compiler through parity checks on closed walks. One check can remove exponentially many different defects. The complete host requires all \(2^{n-1}\) terms in this sign dictionary when the characteristic is odd and does not divide \(n\).
- [Low-rank witness cuts](ExactCutRankCompiler.md) give exact counting and symbolic aggregation. Under P = NP, the algorithm can find an unknown polynomial-width decomposition tree, given the promise that one exists.
- [Orbit aggregation](OrbitAggregateCompiler.md) compiles a low-dimensional orbit span, including a version that uses bounded orders of vanishing in place of bounds on parameter degree.
- [IPS template completion](IPSCompletion.md) characterizes affine scalar slots by polynomial identity testing and gives an NP-completeness result for quadratic slots. [Matching reciprocals](IPSMatchingReciprocal.md) gives scoped lower bounds for certificates of concrete unsatisfiable polynomial systems.
- [Sparse denominator cost](IPSSparseDenominators.md) proves an exact exponential lower bound for a family of IPS refutations over the rational-function field with explicitly sparse scalar denominators. The measured resource is scalar encoding size.

The written mathematics and the cited arithmetic lower bounds are separate from the independently checked Lean uniqueness lemma. None of the sufficient compiler conditions has been derived for unrestricted directed Hamiltonicity under P = NP.
