# Ordinary three-tensors over fixed finite fields

**Research status.** The unrestricted $q^{o(n)}$ algorithm remains open. The new results are proposed reductions and bounds for specified models. They have not been independently verified. We consider three independent changes of basis, a uniform first input and an arbitrary second input. The [earlier unconditional bound](../TensorMeanTime/Unmarked.md) for exact listing has mean $q^{n/2}\operatorname{poly}(n,q)$ with exponential workspace.

## Detecting random restrictions

Read [Detecting a small random restriction](Restriction.md), especially §§4–5. Take a uniform large tensor $A$ of side $n$. You see it together with a smaller cube of side $r$. The smaller cube is either a restriction to three independently hidden uniform frames or a fresh uniform cube. Each cube by itself has exactly the same distribution in these experiments.

* For $r\le(\sqrt3-\epsilon)\sqrt n$, every test has advantage $q^{-\Omega_\epsilon(n)}$. For $r\ge(\sqrt3+\epsilon)\sqrt n$, exhaustive embedding search has advantage $1-o(1)$. This is an information threshold. The upper test is expensive.
* At $r=\lceil5\sqrt n\rceil$, a constant-advantage test of worst-case time $T$ gives randomized comparison in $(1+T)q^{O_q(\sqrt n)}\operatorname{poly}_q(n)$ on a constant fraction of first inputs against every target. Only the original two tensors are supplied to the comparison algorithm. The reduction samples a restriction of one tensor and perturbs the other. A Fourier coefficient then reveals a possible image point. A second-moment estimate preserves constant coverage while using one perturbation direction per decoding step.
* A $q^{o(n)}$ test would reach the randomized source-fraction goal for ordinary cubes in [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). The reduction supplies no such test. The exact mean-time version in §3 uses stronger coverage and nonuniform advice. Neither conclusion resolves the worst-case problem.

## Other routes and limits

| Draft | What it gives |
|---|---|
| [Prediction](Prediction.md) | Recovery from a weak predictor of whether one entry of a hidden transporter is zero. It contains the Fourier decoder used in the main proof. |
| [Fixed linear sketches](Sketch.md) | Up to $n^{3/2}/1000$ fixed linear observations of one input give exponentially little information even with the other cube fully visible. |
| [Incidence](Incidence.md) | Limits on scores computed separately from the two tensors, including bounded communication and comparisons of dictionaries with bounded ambiguity. |
| [Binary matching parity](CubeAlgebra.md) | A scalar algorithm of raw uniform mean $M$ would give exact all-target mean $\operatorname{poly}(n)M+2^{O(\sqrt n)}$ with polynomial advice. The scalar algorithm is missing. |
| [Runtime certificates](ScalarTime.md) | A sufficient low-degree condition for removing advice in that binary reduction. |
| [Tensor powers](CubeLift.md) | A rank obstruction to inverting a broad class of direct square lifts, including equivariant tensor-power quotients. |
| [Point records](PointSearch.md) | Limits for an implicit random-record model and rank loss for specified symmetric and exterior constructions. |

These barriers concern their stated models. None gives a general exponential lower bound for comparison.
