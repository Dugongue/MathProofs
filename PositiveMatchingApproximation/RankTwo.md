# Rank two already suffices

For the permanent the sharp factor-two lower bound holds on the all-ones matrix and just
$$
X_{ij}=\exp(h s_i t_j),\qquad s_i,t_j\in\{-1,1\}.
$$
These have at most two row and column types, nonnegative rank at most two and entrywise logarithm of rank at most one. On positive ordinary rank-one inputs the exact answer is $n!\prod_i X_{ii}$. The restriction here is on input values. The circuit receives entries, without a factorization.

We also prove a sparse version with a range of radii. Sample $m\ge2$ independent uniform permutations, allowing repetitions, and average their monomials. With probability tending to one, simultaneously for $A/\sqrt n\le h\le1$, the minimum size $s$ for factor two on the center and the displayed sign tests at all radii $0<t\le h$ satisfies
$$
\log(s+1)=\Theta(\log n+\min(\log m,nh)).
$$
For the permanent only radius $h$ and the center are needed. The upper bounds follow from direct summation or [sampling](Dense.md). Size counts inputs.

## One product per multiplication gate

Normalize at the center. For the circuit monomial distribution $Q$, the target distribution $P$ and any test we have $\mathbb E_Q X^a\le4\mathbb E_P X^a$. Write $d$ for degree and $D$ for the total absolute deviation of row and column counts from one. Testing row signs and column signs separately as in the [partition principle](Principle.md) gives
$$
\mathbb E_Q D\le 2\log 4/\log\cosh h\le 8\log 4/h^2.
$$
Here $\log\cosh h\ge h^2/4$ on the stated interval. In particular $|d-n|\le D$.

At each gate separate the low degrees below $n/3$ from the high ones. Sums propagate high parts linearly. At a product with children $U,V$ the high part is
$$
U_{\rm high}V+U_{\rm low}V_{\rm high}+(U_{\rm low}V_{\rm low})_{\rm high}.
$$
Unfold the linear recurrence for high parts, grouping all paths ending at the same last summand. Inputs have no high part for $n>3$. This gives at most one product per multiplication gate, with a first factor of degrees in $[n/3,2n/3)$ and a nonnegative context. Sampling from a product independently samples its two factors.

Take $\delta=1/2000$. By choosing $A$ large, Markov ensures that products with conditional $\mathbb E D\le\delta n$ carry at least half the total mass (the low output has $D>2n/3$). Fix such a product.

## Finding its test

Color a row or column plus when the first factor hits it with probability $x\ge1/2$, minus otherwise. Let $y$ be the second factor's hit probability. Its local expected defect $b$ is at least
$$
xy+(1-x)(1-y)\ge\min(x,1-x).
$$
The probability the wrong factor hits is at most $2b$ (use $xy$ for a plus point). The expected wrong multiplicity is at most $3b$, since excess above one is charged to the defect. The expected first count differs from the plus indicator by at most $3b$ by the same bounds and $1-x\le b$ on plus points. Thus on either side the plus class differs in size from the expected first degree by at most $3\delta n$. Both class sizes lie in $[n/4,3n/4]$.

Let $C$ count edges of opposite colors with multiplicity. Each such edge has a wrong endpoint, so $\mathbb E C\le3\delta n$. Jensen gives normalized product value at least $e^{(1-7\delta)nh}$ on the corresponding sign test, whose log monomial is $h(d-2C)$.

## Uniform and empirical cuts

For a uniform permutation the number of plus rows landing in minus columns is a sample without replacement of at least $n/4$ positions from a population with at least a quarter marked. Hence
$$
\mathbb E e^{-2hC}\le (1-(1-e^{-2h})/4)^{n/4}\le e^{-nh/20}.
$$
Indeed the average product of sampled weights is at most the corresponding power of their mean. Averaging a largest and smallest weight preserves their sum and increases their product, so never decreases the elementary symmetric sum, and iteration converges to equal weights. The final bound uses concavity in $h$ of $1-e^{-2h}$. Thus the uniform target test value is at most $e^{nh-nh/20}$. Comparing and summing the retained masses gives the exponential lower bound.

For the empirical version we need a sharper estimate when $m$ is small. At $h=1$ the same calculation gives
$$
\Pr(C<n/100)\le e^{-0.03n}.
$$
If $m\le e^{0.01n}$, the probability that some balanced coloring has at least 100 exceptional samples is at most $4^n m^{100}e^{-3n}=o(1)$. If $m>e^{0.01n}$, the same binomial union bound with $k=\lceil m e^{-0.005n}\rceil$ gives $4^n(em e^{-0.03n}/k)^k=o(1)$. Thus for every coloring the exceptional fraction is at most $100/m+2e^{-0.005n}$.

For small $m$, comparison directly at $h$ could lose an exponential factor. For each retained product, the corner comparison alone bounds its mass $w$ by
$$
w\le4e^{7\delta nh}(100/m+2e^{-0.005n}+e^{-nh/50}).
$$
To use smaller radii we therefore include all sign tests of radii $0\le t\le h$ in the sparse version. The defect argument still uses $h$. Set $t=\min(h,100\log(m)/n)$ and use the last inequality with $t$ replacing $h$. Then $1/m\le e^{-nt/100}$ and $7\delta<0.005$, so $w\le412e^{-0.0015nt}$. Summing proves the claimed lower bound up to the $\log n$ term. Some retained factor has degree at least $n/3$ and expected total defect at most $\delta n$ for the whole product, so the circuit must read at least $(1-\delta)n$ distinct rows by counting permanently missed rows. This supplies the remaining term. $\square$
