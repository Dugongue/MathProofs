# Rational Shannon capacities, imperfect feedback and one-column tensor sections

## How much of Shannon capacity is visible in the first powers?

For a graph $F$, write $\alpha_j(F)$ for the independence number of its $j$th strong power. Its Shannon capacity is the supremum of $\alpha_j(F)^{1/j}$.

**Many rational answers to the same initial data.** For every sufficiently large $N$, graphs on $N$ vertices agreeing on the first $\Omega(\log N)$ independence numbers realize at least $N^{\Omega(\log N)}$ different rational capacities in one unit interval. These capacities have a common reduced denominator of size at least $N^{\Omega(\log N)}$. This holds even for connected diameter-two graphs.

The [capacity proof](Capacities.md) uses disjoint unions and strong products of two complementary symplectic graphs. In this class the maximum number of capacities and the largest rational denominator at order at most $N$ are both $N^{\Theta(\log N)}$. Agreement of the first $O(\log^2 N)$ independence numbers within this class forces agreement at all powers. The upper bounds concern this class.

**Prescribed values.** For each fixed prime $p$, every rational of reduced denominator $k=p^e$ above a threshold $\exp(O_p(\sqrt{\log k}))$ occurs. Three specified edge additions cut capacity by at least $1/1000$ while preserving independence number. A related single critical edge exists. The [dynamic application](Dictionary.md) uses only constantly many edits per dictionary operation even when the denominator exceeds every fixed polynomial in graph order.

## What does a nearly correct deletion report cost?

A sender learns a private signal after each transmission. The receiver sees the surviving letters concatenated without positions. Deletions are driven by a finite stationary Markov chain with strictly positive transitions. Let $\alpha$ be the largest, over input letters, of the optimal error probabilities for predicting survival from that letter and its current signal.

**Two different scales.** The [survival feedback theorems](Survival.md) show that any positive ambiguity strictly decreases capacity and worsens the optimal list success exponent at every net rate above the weaker capacity. As $\alpha$ tends to zero with fixed channel dynamics and alphabet, capacity loss is of order $\alpha\log(1/\alpha)$. At the perfect-feedback capacity the new success exponent is of order $\alpha^2\log^2(1/\alpha)$.

For disclosure of a dictionary seed over $b\log_2 N$ uses, the saving in the infimum seed coefficient at failure target $N^{-c}$ has order

$$
 b\alpha\min\{\log(1/\alpha),\max(1,\sqrt{b/c})\}.
$$

The constants are uniform over positive $b,c$ in the comparison of the limiting coefficients. The [finite-block argument](Feedback.md) proves the underlying exponent and coding statements. The [dictionary lemma](Dictionary.md) supplies the common traces and the matching upper construction using the results of [Yingchareonthawornchai and Zuzic](https://arxiv.org/abs/2612.15100v1) and [Kuszmaul](https://arxiv.org/pdf/2209.06038#page=8).

## How much can one column of one rank-one slice encode?

All three constructions use an identity slice and independent rank-one matrices supported in a common strictly upper corner. Every product among the latter matrices vanishes. All tensors are concise.

* [Coordinate sections](Column.md) realize any nonempty finite affine scheme over an algebraically closed field. Each parameter occurs once in the same column. Border rank and border cactus rank give the prescribed ideal with all multiplicities, including after every positive grouped power.
* [Degree in one entry](Degree.md) gives binary examples for every dimension $q\ge7502$ in every characteristic. To separate the indicated tensor from the minimum border locus, a polynomial must have degree $2^{\Omega(\sqrt q)}$ in one prescribed entry alone. In characteristic two the line meets the locus at a single point of high multiplicity.
* [Quantitative separation](Separation.md) encodes graph three-colorability on binary tensors with at most sixteen ones per nonidentity slice. For a negative instance of grouped dimension $Q=q^a$, the entire closed ball of radius $Q^{-200}$ in maximum entry norm misses complex border cactus rank at most $Q$. Any approximation within that radius by $Q$ simple tensors yields a coloring. The perturbations can change arbitrary entries.

The geometric starting point is the slice method of David Ganz in [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1). The [corner lemmas](Corner.md) give the degeneration, the obstruction for powers, and the binary construction needed in the three proofs.
