# Tensor measurements, arithmetic and storage

How much of a mathematical object can one recover from the cost of observing it? Three examples give different answers.

* **The price determines a zeta function.** For an integer polynomial system, build one tensor with full restrictions over every finite field. The costs of identifying the actual restriction maps of its powers determine the number of solutions over every finite extension. [Counting by recovery](CountingByRecovery.md) also gives a finite precision guarantee.
* **A blank can cost as much as a new alphabet.** If at most one site can lose its symbol, each susceptible site may require its own entangled register, even for highly redundant data. [Erasure storage](ErasureStorage.md) derives the rate for all linear codes. For graph differences, twice the clean rate is the largest number of edges covered by two forests.
* **A change from six to seven can restore computability.** For four fixed tensors over the binary field, noisy station assignments exist at a sensor dimension limit of six, but no algorithm can assign them across the entire computable graph in the construction. At seven the same sensor works everywhere. [Dimension switch](DimensionSwitch.md) proves the separation for all multipliers under the stated binary reply condition.

## How the seven proofs connect

| Starting question | Result and use |
| --- | --- |
| [How much does one missing entry cost?](ErasureStorage.md) | Local transitions between symbols can be transported to different backgrounds. This gives a product lower bound and a formula using the union of two matroids. |
| [Can a storage specification express arithmetic?](StorageArithmetic.md) | With only three generating field elements, optimal dimension tests on at most three pairs of protected sites realize arbitrary polynomial systems. Normalized designs count solutions exactly. |
| [How many readings suffice over small fields?](SmallFields.md) | Arbitrary adaptive linear measurements approach the sphere bound with overhead independent of the field size. The rank allowed for each measurement can change the exponential growth rate. |
| [What does that cost count?](CountingByRecovery.md) | The same solution counts that enumerate storage designs can be recovered from noisy tensor witness identification costs in the limit, or a single sufficiently large power in the noiseless case. |
| [What can multiplying by a tensor reveal?](ExtensionMultipliers.md) | For simultaneous finite separable field observations the minimum mode dimensions equal the sum of irredundant degrees. Equality in all modes determines the multiplier. |
| [Can a network choose its sensors effectively?](UniformSensors.md) | At a critical tensor power the sensor assignments correspond to graph colorings. One extra copy gives a constant design. The critical case realizes arbitrary effectively closed binary classes up to computable reductions. |
| [Can the same separation come from dimension alone?](DimensionSwitch.md) | Galois fixed-point counts prescribe the least dimension for each binary partition. This turns the network problem into one about isomorphism classes after tensor multiplication. |

## What is being optimized

A finite decision problem specifies possible worlds, questions with prices, and acceptable answers in each world. A question partitions the surviving possibilities by its reply. A leaf succeeds exactly when the remaining worlds admit a common answer. A question succeeds within budget if its price fits and every possible child can succeed on the remaining budget. This follows in both directions by stripping or attaching the root of the tree. For lies, keep each world's remaining allowance in the state.

The proofs use this principle in different ways. A reply can be exchanged for another giving the same partition at the same price. A fixed measurement menu is a resource even when only a few measurements are ultimately read. On a countable network, solving every finite restriction need not give a computable choice of compatible questions. No running-time bound for evaluating tensor isomorphism or constructing an optimal strategy is assumed.

## Verification

These are written proofs for independent review. The normalized determinant equations in the arithmetic construction were checked in Lean 4.33.0. Two finite upper bounds in the binary example were checked by the explicit recursion in the small-field proof. The general results have no full formal certification. No claim of priority is made.
