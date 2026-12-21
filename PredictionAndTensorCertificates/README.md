# Prediction and tensor certificates

* [Pairing](Pairing.md) gives a program-dependent constant bound on the difference between correct and incorrect predictions at every length, even for predictors that may abstain.
* [Paths](Paths.md) realizes this bound on paths of optimal decompositions of a fixed tensor at each length.
* [Degree](Degree.md) gives exponential static refutation degree for the exact decomposition equations and two-sided estimates for the best error under factor norm bounds. This is a separate family.

For partial register programs the [clarified joint theorem](Joint.md) requires certifying the answer flag as well as the output bit.

These are informal mathematical proofs. The constructions with advice and without advice have different guarantees. The existence of the requisite simulations for arbitrary polynomial-time languages remains unresolved.
