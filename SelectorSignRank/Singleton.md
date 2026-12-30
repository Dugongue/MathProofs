# Changing a single hash threshold

Consider the [orbit test](../OrbitHitTranscripts/Hashing.md) on the correct transcript with its exact subgroup. Write $M$ for the number of domain items and $C$ for the number surviving a fixed hash threshold. Each surviving item gives its own witness. For $k=64s$ with $s\ge1$, the indicators are $k$-wise independent with common success probability $p$. Write $\mu=Mp$. We allow any threshold fixed independently of the sampled hash, even one tuned to $M$.

For $M\ge4$,

$$
\Pr(C=1)\ \le\ (1-1/M)^{M-1}+k(e/8)^k\ <\ 2/3.
$$

In particular with $k,M$ tending to infinity, the upper bound tends to $1/e$.

If $\mu\le8s$ and $p>0$, condition on any specified item surviving. The other indicators are $(k-1)$-wise independent with unchanged marginals. The even Bonferroni upper bound through order $k-2$ for no further survivor agrees with the truncated sum for independent trials. By the independent odd lower bound through order $k-1$, the excess over the independent probability is at most $\binom{M-1}{k-1}p^{k-1}$. Multiply by $p$ and sum over the specified item to obtain

$$
\Pr(C=1)\le\mu(1-\mu/M)^{M-1}+\frac{\mu^k}{(k-1)!}.
$$

The first term is maximized at $\mu=1$. The second is at most $k(e/8)^k$ since $\mu\le k/8$. The case $p=0$ is immediate.

If $\mu>8s$, pairwise independence gives variance at most $\mu$. Chebyshev gives $\Pr(C=1)\le\mu/(\mu-1)^2\le8/49<1/e$. Finally $(1-1/M)^{M-1}$ decreases to $1/e$ and is at most $27/64$ for $M\ge4$. This proves the bound in both cases.

The full orbit domain has $M\ge4s$. Even the zero hash belongs to the family and treats all items alike. A selector that must be unique for every parameter thus faces a problem already on this one parameter. The quantitative bound shows the difficulty persists on average under the specified sampling. It concerns accepting each hit individually. It does not bound strategies that choose among hits using additional graph information, correlated tests, or different hash distributions.
