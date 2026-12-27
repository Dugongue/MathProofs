# One sequence of finite-sample mechanisms for countably many interventions

[Weinstein and Blei, Discussion, p. 36](https://www.jmlr.org/papers/volume27/25-0899/25-0899.pdf#page=36) ask for completeness in the sense that failure to identify entails nonidentifiability. [Sun, Theorem 1.1](https://aixiv.online/html/2612.10717v1) gives a proposed answer for finite hierarchical graphs on standard Borel spaces, the exact limiting observation and finitely many regimes. A branch gives rival models and well-foundedness yields a Borel identifying formula by recursion. Thus this addresses semantic completeness in that setting. The test is infinitary. In particular Sun's Proposition 6.1 treats undecidability for certain program descriptions of policies. Section 6 leaves open a terminating global test with explicit rational interventions on finite alphabets and a fixed node query without a support bound.

We extend the comparison to **countably many regimes**, including the requirement of one common finite-sample approximation at each unit mechanism. Assume the kernels, regime interventions and observation of Sun §2, with a fixed countable list instead of a finite list. Keep only finitely many of the optional original mechanism positivity assignments per node. Require the finite-sample risk limits separately in every specified regime, with the same approximating kernels. There is no uniform rate requirement.

## A diagonal lifting theorem

At one unit node let $A$ denote the unit parents and $M$ the joint law of its subunit parents. In each test regime $i$ the context has law $\lambda_i$ on $(A,M)$. Given this pair draw $Y$ from the common response $K_{A,M}$ and independently draw rows $D_j$ with law $M$, conditionally iid. For a symmetric predictive kernel $L_n$ on the unit parents and $n$ rows set
$$
 d_n(A,M)=\int {\rm KL}(K_{A,M}\Vert L_n(\cdot\mid A,z))\,M^{\otimes n}(dz).
$$

**Theorem.** There is a single sequence with $d_n\to0$ almost surely and in mean under each $\lambda_i$ if and only if
$$
 \forall i\ \exists n_i<\infty\qquad I_i(Y;M\mid A,D^{n_i})<\infty .
$$

Necessity follows from the conditional relative entropy chain rule, which bounds this information by mean risk at that sample size. Conversely, by Sun's Lemma 2.1 each individual regime has predictors with mean risk tending to zero. We recall the reason. From the finite information at $n_i$, subtract the conditional information supplied by the next rows. The remainder is the conditional information at the enlarged size by conditional independence. An infinite tail recovers $M$ by empirical frequencies on a countable generating algebra, so the remainder tends to zero by convergence of relative entropy on increasing fields. The conditional law of $Y$ given the available data attains this risk.

For the first $j$ regimes take their equal mixture. At a common sufficiently large sample size all $j$ individual predictors have finite risk in their own regimes. Their equally weighted average has risk at most the corresponding individual risk plus $\log j$ in each regime by domination. The mixture therefore has finite conditional information at that size, and its optimal risk tends to zero by the same argument. Choose strictly increasing $N_j$ and a predictor $H_j$ of mixture risk at most $2^{-j}/j$ at size $N_j$. Its mean risk in each of the first $j$ regimes is at most $2^{-j}$.

For $N_j\le n<N_{j+1}$ average $H_j$ over all ordered $N_j$-subsamples without replacement. Use any fixed predictor before $N_1$. By convexity and conditional independence the resulting $d_n(A,M)$ is bounded throughout the block by the risk of $H_j$ at this context. For each fixed regime these bounds are summable in expectation from its index onward. This proves both limits and symmetry. The argument avoids interchanging the quantifiers on $i$ and $n_i$.

## Identification

For a Borel target of the countable tuple of regime laws with values in a nonempty standard Borel space, Sun's separation conclusion extends under these conventions. Here are the changes to the proof.

1. In the representation of mechanisms in Sun's Lemma 3.1 pool the input laws for each mechanism over all its uses and tests with strictly positive summable weights normalized to one. A pooled null set is null under every contributing law. Thus disintegration of the pooled input-output law recovers the same response almost surely in each regime. The same pooling works for the parent and seed laws in the finite policy-label step of that lemma. Induction in graph order applies separately to each regime. Conversely each decoded code still defines one family of mechanisms shared among all regimes.
2. The tuple of regime laws is Borel in the code by coordinatewise measurability. For the lift requirements use the displayed countable intersection of countable unions of finite-information tests. Each test is Borel by the conditional law construction and countable partition formula for relative entropy in Sun's Lemma 3.1. The diagonal theorem proves exactness of these tests even when the sample size depends on the regime.
3. For each bit of an injective Borel encoding of the target, project the admissible codes producing zero or one to their observations in the prescribed analytic domain. These are analytic sets. Their intersection witnesses rivals for that bit. If every pair is disjoint, Borel separation gives the bits of one function. Invert the encoding on its Borel image and use a default elsewhere. Equivalently apply the labelled tree construction of Sun §3.2 to these projections.

The result covers joint functionals of the countable list of laws, including limits on their Borel domain of convergence. It makes no assertion about a joint counterfactual coupling or an algorithm deciding well-foundedness.
