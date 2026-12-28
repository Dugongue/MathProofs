# Graph isomorphism and joint map readings

A comparison can lose a global equation even when each short list is tested against its **exact** projected image. The problem is that the same unobserved part of a map may have to serve many lists. We give a family where no bounded number of abelian steps per separate map suffices, yet reading each map together with one shared point takes just one step.

Our main positive result reduces simultaneous restoration on actual address paths to conditions on **pairs of subgroups**. It applies to nonnormal stabilizers and allows a different reference at each key. These are written proofs for review. Applications use specified structural results from [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1). We have not independently verified the full algorithm.

## The bound on actual paths

Let $T$ be the group of passing tuples in Chapter 61. A fresh record $y$ reads a left coset of $K_y\le T$. Use the bounded lists of fresh records and initial positions, together with the entering keys on each path. Let $m\ge1$ bound the number of distinct keys in one such test. Write $w_0$ for the rank increment at a single fresh point. Suppose that on every distinct pair occurring together,

$$
 T^{[b]}\subseteq K_yK_z,\qquad b\ge1,
$$

where brackets denote derived groups and the right side is a set product. Then a sufficient number of abelian steps per variable is

$$
 b+2w_0+(3e^2-3e+1)(1+\lceil\log_2 m\rceil),
 \qquad e=1+2w_0 .
$$

The smaller defect parameter $e$ is available because the fresh point and its entering address both determine the preceding physical path. A second argument combines pairwise factorizations into one representative for **all** readings on each list, respecting the same choices across lists. The proof does not assume that pairwise consistency alone implies global consistency.

One can also group records around shared references. Each key may use a bounded set of earlier or current records as a single reference. Require that fixing the reference determines the key inside $T^{[b]}$, and impose the pair condition only on **different** references used together. Keeping the joint quotient of key and reference then costs at most $6e^2 h$ more steps, where $h$ is the physical height. For a single common reference neither this charge nor the pairwise argument is necessary.

## Reading guide

| Note | Main result |
| --- | --- |
| [Pair bound on paths](Paths.md) | The quantitative theorem, including skipped blocks and changes of component. |
| [Counterexample](Central.md) | A central involution hides a global parity equation. A joint reading recovers it. Includes a simple graph realizing the actions. |
| [Recognition](Recognition.md) | Fresh lists suffice on the actual domains. Some affine errors can be discarded while preserving the full translation constraints. |
| [Shared references](Reference.md) | A common quotient can preserve relative readings even when it moves bare addresses. |
| [Comparison theorem](Comparison.md) | Coset actions, cuts, coefficient bounds and the locality recurrence for joint variables on one path. |
| [Joint lifting](Relations.md) | The subnormal intersection lemma, alternative pair tests, a criterion for dependent residual values and a sharp six-point bound for affine plane dependencies. |
| [Relative corrections](Tails.md) | With every original prerequisite retained, one can charge relative correction costs along a chain and process incomparable keys together. |

## What remains open

In the field regime of Chapter 54, a uniform $b=O_A(x^{3/2})$ in the reference theorem with bounded reference size would give a log locality multiplier of $O_A(x^3/\sqrt z)$ per block, where $z=\log_2(2q)$ for field size $q$. The corresponding allowance in Lemma 60.8 is $O_A(x^{7/2}/\sqrt z)$. Over a physical path the new multipliers alone would contribute $O_A(x^{7/2})$ to the log radius. External floors and entry allowances must still be included.

We have no proof that references meeting that bound exist in every graph comparison. In particular, an action shared by several records may survive deep in the derived series, and different shared actions can overlap. The example rules out a particular way of discarding them independently. It is not a lower bound for graph isomorphism. **The unrestricted running-time exponent remains unchanged, and polynomial time remains open in this approach.**
