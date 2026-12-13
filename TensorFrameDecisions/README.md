# Frame decisions and prediction for ordinary three-tensors

These are research drafts for review. The target is an algorithm taking $q^{o(n)}$ time for ordinary three-tensor isomorphism over a fixed finite field, with a uniform first input and an arbitrary second input. **The target remains open.**

## Three rows at the information threshold

Choose three independent labels in the first mode and hidden bases in the other two modes. Observe two entire matrices and three rows of the third. A frame realizes the observation if all these entries agree in the chosen bases.

* [Exact frame testing](FrameTest.md) gives a deterministic search with polynomial workspace. Its mean time is $q^{2n}\operatorname{poly}_q(n)$ on both planted and independent data. The threshold extends to any prescribed linear measurements of the third matrix. With $3n$ independent measurements there is constant statistical advantage. With $3n-\omega(1)$ the advantage tends to zero.
* [The conditional Poisson law](PencilSearch.md) describes the three-row case more closely. Extra symmetries occur with positive probability. After dividing out the visible stabilizer, the count is close to a Poisson variable under independence and one plus that variable under planting, in conditional total variation averaged over observations. The parameter can be computed in polynomial mean time from the observation. This does not decide whether a specific cube contains a match.
* [Deterministic comparison from decision](SpanDecision.md) uses only polynomially many nonadaptive yes-or-no queries on first-mode hyperplanes. With an exact oracle it lists every isomorphism on every pair. For a uniform source the overhead has polynomial mean even when the presentation and target are adversarial. The oracle must handle arbitrary queries. The distributional cost estimates for the first paper do not give that guarantee.

The [earlier three-row reduction](../TensorRestrictionThresholds/ThreeRows.md) also accepts tests with two-sided errors and a small statistical gap. Its randomized and advice guarantees differ from the deterministic result here.

## A binary prediction route

[Decoding noisy matching parity](WeakParity.md) asks for 58 percent success on a uniform binary tensor. The proposed reduction would turn a predictor of cost $T$ into randomized listing in $(1+T)2^{O(\sqrt n)}$ time for a $1-O(1/\sqrt{\log n})$ fraction of sources. It supplies neither a fast predictor nor an exact mean bound at that accuracy. The [earlier perturbation argument](../TensorRestrictionThresholds/BinarySearch.md) obtains an exact mean guarantee with advice under a stronger accuracy assumption.
