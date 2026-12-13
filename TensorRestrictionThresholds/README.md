# Information thresholds and reductions for ordinary three-tensors

These research drafts concern three independent changes of basis over a fixed finite field. They have not been independently verified. The aim is $q^{o(n)}$ comparison for uniform first inputs against arbitrary targets. **The running-time question remains open.** The results distinguish the statistical evidence available in a restriction from the time needed to extract it.

## What information is sufficient?

A test sees a uniform cube of side $n$ and a smaller array. Under planting, the smaller array is obtained by restricting the cube along independent hidden frames. Under independence, the smaller array is uniform and unrelated. Advantage is the absolute difference of acceptance probabilities.

* [The balanced threshold](BoxLaw.md) treats small cubes of side $r$ near $\sqrt{3n}$. At $r^2=3n$ the number of embeddings up to scalar symmetries approaches a Poisson law of mean $(q-1)^{-2}$ under independence. Under planting the limit is one plus that same variable. The optimal distinguishing advantage approaches $\exp(-(q-1)^{-2})$, which is $1/e$ over the binary field.
* [Two matrices and three rows](ThreeRows.md) studies a different observation. Keep two entire slices in hidden bases and some rows of a third. Two extra rows give exponentially little signal. Three give advantage at least $1-1/q^2$ by exhaustive membership. Within those three rows, the advantage vanishes if the number of missing independent linear measurements tends to infinity.

## What would give fast comparison?

| Hypothesis | Consequence |
|---|---|
| A test at ambient side $2n$ with gap $q^{-o(n)}$ on a box of sides $a,b,c$ with $a=o(n)$ and $a\le b,c\le n$ | [Random extension](BoxRecovery.md) gives almost-every-source randomized listing at side $n$, with time overhead $q^{O_q(a+\sqrt n)}$ times polynomial factors in $n$ and the inverse gap. |
| A test at side $n$ with gap $q^{-o(n)}$ for two matrices and three rows | [A polynomial in a noise operator](ThreeRows.md) gives the same type of recovery at side $n$ with overhead $q^{O_q(\sqrt n)}$ times polynomial factors in $n$ and the inverse gap. |
| A binary predictor with sufficiently small constant error on matching parity or one specified bit of a marked vector | [Correction by perturbations](BinarySearch.md) gives exponentially small raw error with $2^{O(n^{2/3})}$ overhead. |

The first two reductions give exact all-target mean and root mean square bounds with advice fixed for each dimension. The binary reduction gives exact mean bounds with polynomial advice for deterministic predictors. The proposed proofs rely on existing pointed comparison estimates. Neither an efficient construction of the advice nor the necessary fast tests or predictors are supplied. Exhaustive statistical tests do not give the target running time.

The earlier [restriction argument](../TensorCubeRestrictions/Restriction.md), [point recovery by Fourier coefficients](../TensorCubeRestrictions/Prediction.md) and [running-time estimates for ordinary cubes](../TensorMeanTime/Cubes.md) give the main background.
