# Dynamic dictionaries, noisy observations and sparse tensor sections

Three questions lead to different uses of the same dictionary lower bound. What if an input selector learns part of a random seed? Can a small edit decide whether a tensor reaches its flattening bound? Can it change Shannon capacity while the first several independence numbers stay fixed?

These are written mathematical proofs. The [dictionary argument](Dynamic.md) states the two external dictionary inputs and derives the common witnesses, including their quantifiers. The structural results on graph capacity and algebraic sections can also be read independently.

## Randomness under observation

**A criterion for all channels.** A dictionary selects a deterministic procedure from a polynomial-size alphabet. An observer sees a noisy signal and chooses the operations. For a whole-input failure target to be attainable with some constant probe deadline, it is necessary and sufficient that an observer listing $N^\eta$ seed labels have success probability at most that target for some fixed $\eta>0$, with rounding as in [Theorem A](Information.md). The upper construction works for all signal laws simultaneously. A conversation of $t$ additional binary answers multiplies the relevant list size by $2^t$. The proof also gives an application to the randomness in perfect secret sharing.

**The exact seed coefficient for unmarked deletions.** Suppose each uniform seed bit survives with probability $p$, the observer sees the surviving bits in order, and then may ask $\lfloor v\log_2 N\rfloor$ questions. Let $\lambda_p(R)$ be the exponential decay rate of the best list-guessing probability at rate $R$. For whole-input failure at most $N^{-c}$ the infimum number of seed bits per $\log_2 N$ is the unique positive $a$ satisfying

$$
a\lambda_p(v/a)=c .
$$

No fixed deadline attains the infimum. The [list exponent proof](ListExponent.md) gives finite-block bounds of width $\log_2(m+1)/m$ uniformly in $R$. The [hidden-state extension](Memory.md) handles correlated deletions and bounded variable-length emissions. The model uses free nonuniform computation with charged persistent memory. The exponent concerns guessing a uniform input. Average-error coding capacity optimizes a different quantity, as in [Zhang and Yang's deletion-channel work](https://hexagonmath.org/2612.02064v1).

## Tensor geometry

**One exceptional slice.** A branching program with $n+1$ vertices and arbitrarily many designated vertex outputs yields a tensor of side $50n+1$. Every slice except one is supplied in rank-one form. The last has matrix rank at most two. The output ideal is exactly the inverse image of the reduced border-rank locus at the flattening bound, also for border cactus rank and every grouped power. The construction works in all characteristics and permits binary specializations. [Linear-size sections](LinearSections.md) proves the ideal equality, sparse dependence on the input and the dynamic distinction between ranks $r$ and $r+1$.

**Special-linear orbit closures.** The [determinant tests](Algebra.md) compute the scheme on an invertible matrix slice for concise cyclic trilinear tensors and irreducible cubics. The ordinary equivalence is supplied. Two tests per equation give a global realization of any finite-type complex affine scheme in a product-group orbit closure. The product group and the role of the invertible open set are explicit.

## Shannon capacity

**Identical initial powers.** The [two-value construction](Capacity.md) gives diameter-two graphs on $n$ vertices with identical independence numbers through $\Omega(\sqrt{\log n}/\log\log n)$ strong powers. Two hypothetical edge deletions suffice to test which of two capacities occurs. Distinguishing the templates dynamically requires superconstant amortized probes. The growing-prefix gap can shrink with $n$. The proof uses modular graph methods related to [Alon and Lubetzky's work on independence sequences](https://arxiv.org/abs/cs/0608021).

**An edge critical at a rational value.** The [Kneser graph construction](CriticalEdges.md) gives every sufficiently large nonintegral rational of each fixed denominator. A single edge addition strictly lowers the capacity but preserves independence number. For denominator two the smallest example from the construction has capacity $13/2$. The gap follows from rigidity at equality in the [Lovász bound](https://www.sfu.ca/~mdevos/notes/semidef/lovasz-theta.pdf).

## Limits of the claims

The dynamic lower bounds concern online access with linear storage and allow free preprocessing of a fixed initial object. They do not imply lower bounds for static arithmetic circuits. The graph thresholds compare promised families and require no general algorithm for Shannon capacity. The proofs do not establish priority, formal verification or the optimal exponent for each prescribed probe deadline.
