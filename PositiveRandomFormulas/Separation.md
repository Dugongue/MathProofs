# Deterministic, randomized and one-division approximation

Consider four families on complete hosts. The weight variables are the edges of the complete bipartite graph on $n+n$ vertices for the permanent, the unordered edges of the complete graph on $2n$ vertices for the hafnian, and the ordered nonloop arcs on $n$ vertices for directed Hamilton paths and cycles. Cycles are counted once modulo rotation. Let $P$ denote the corresponding sum of monomials. Use $n\ge2$ for cycles. Fix $B>1$ and $K>1$.

## 1. The separation

**Theorem 6.** Each family has the following properties.

1. Every deterministic circuit of binary addition and multiplication with nonnegative real constants that approximates within factor $K$ on $\{1,B\}^m$ has size $\exp(\Omega_B(n))$ for all sufficiently large $n$ depending on $B,K$.
2. A distribution of polynomial-size, logarithmic-depth monotone formulas, independent of the weights, gives factor $K$ at any fixed input of the full box $[1,B]^m$ with probability at least $2/3$. Its mean polynomial is exactly $P$.
3. With nonuniform advice the distribution can instead be supported on polynomially many formulas and sampled with $O_{B,K}(\log n)$ bits, retaining the success guarantee. The mean guarantee is dropped.
4. A deterministic nonuniform circuit with nonnegative arithmetic and one final division approximates within factor $K$ on the full box in polynomial size. In fact inverse-polynomial relative error is allowed in all three upper bounds with polynomial cost.

**Proof of the lower bound.** The complete [binary-input proof](TwoWeights.md) is included as an appendix. Its hypothesis is that matchings on $2n$ points, of size at least $n/2$, have individual normalized coefficients at most $e^{An}n^{-n}$ for some fixed $A$. The permanent has $n!$ equally weighted terms, and the hafnian has at least as many by fixing a bipartition. Split a directed vertex into an outgoing and incoming point. Map each arc to the matching edge from the outgoing point of its tail to the incoming point of its head. Directed Hamilton paths give $n!$ distinct matchings of size $n-1$. Directed cycles give $(n-1)!$ distinct matchings of size $n$. Thus the stated coefficient bound follows by $n!\ge(n/e)^n$. Apply the appendix with $q=1-1/B$, which is fixed. The proof allows unrestricted degrees and sharing.

**Proof of the upper bounds.** Use [Theorem 1](RandomFormulas.md) for perfect matchings and [Theorem 5](WideTours.md) for directed orders. Average to relative error $\epsilon$ small enough that $[1-\epsilon,1+\epsilon]\subseteq[1/K,K]$. Use the uniform list and elementary symmetric ratio of [Theorem 3](OneDivision.md) for assertions 3 and 4. These operations on the list are deterministic after the list is fixed. For any fixed accuracy the averaging and the one-division construction can separately attain it. The list guarantee for inverse-polynomial accuracy can use inverse-polynomial failure probability. $\square$

The [partial matching bound](Partial.md) and [simultaneous upper bound](AllSizes.md) extend the circuit separation to complete ordinary and bipartite $k$-matching polynomials. For $k\ge A_{B,K}\sqrt n$ the lower bound is $\exp(\Omega_B(k))$ and the upper bounds have polynomial size in $n$. Here the random circuits share coefficient arrays. The logarithmic-depth formula assertion is reserved for perfect matchings and directed orders.

## 2. How rare failures can dominate the mean

Let a distribution on $D$ monotone circuits, each of size at most $s$, succeed with probability at least $p>0$ to factor $K$ at each binary input, with $p,K$ fixed. Its mean $F$ is computable in size at most $D(s+3)$ using nonnegative constants, even for unequal probabilities. Since every output is nonnegative, $F(x)\ge pP(x)/K$. If $\log(D(s+3))=o(n)$, the appendix implies that some binary input satisfies
$$
F(x)/P(x)\ge \exp(c_B n)
$$
for all large $n$. Indeed an upper ratio everywhere below $\exp(c_B n)$ would give a two-sided comparison at that factor, contradicting the size alternative for small enough $c_B$. Hence at that input the expected output contributed by the failed branches alone is at least $(\exp(c_B n)-K)P(x)$.

In particular the small list in assertion 3 cannot replace the unbiased distribution in assertion 2 when taking a mean. The finite list may have an arbitrarily small fixed failure fraction and still exhibit this phenomenon. Taking the median or the elementary symmetric ratio avoids the outlier contribution. Conversely an exactly unbiased distribution on polynomial-size branches needs $\Omega_B(n)$ fair bits in the worst case if implemented with a bounded number of bits, since $D\le2^b$ for $b$ bits.

There is a one-sided distributional conclusion even with arbitrary randomness. Suppose every branch of size $\exp(o(n))$ is bounded above by $KP$ everywhere on the binary domain. For every single branch $G$, the mean version of the appendix gives
$$
\mathbb E_{\rm fair}G/\mathbb E_{\rm fair}P\le e^{-c_B n}
$$
for large $n$, reducing $c_B$ if necessary. This follows by applying the appendix with comparison parameter $\exp(c_B n)$. Averaging the bound over branches and using Markov, on inputs sampled proportionally to $P(x)$ from the binary cube the joint probability of returning at least $P(x)/K$ is at most $K e^{-c_B n}$. Some fixed input therefore has success probability at most this small. The randomized upper bounds crucially allow overshoot.

## 3. The denominator must vary exponentially

Suppose a quotient $N/D$ of nonnegative circuits gives a factor-$K$ approximation on the binary grid, with $D>0$. Let $R=D(B\mathbf1)/D(\mathbf1)$, its dynamic range by monotonicity. The scaled numerator $N/\sqrt{D(\mathbf1)D(B\mathbf1)}$ is a monotone circuit with just a constant scaling and factor at most $K\sqrt R$. Thus if the numerator has subexponential size, the appendix gives $R\ge\exp(\Omega_B(n))$. Since $R\le B^{\deg D}$, the denominator must have degree $\Omega_B(n)$. This lower bound requires no size assumption on the denominator. It is compatible with the polynomial-degree symmetric ratios constructed above.

For a varying upper level $1<B\le B_0$ the same proof gives $\log R\ge 2c n q^2-2\log K$ when the scaled numerator lies below the size alternative of the appendix and $nq^2$ exceeds its fixed threshold.

## 4. Adaptive choices and changes of units

Every random perfect matching formula in Theorem 1 is a weighted sum of perfect matching monomials. Thus the relative guarantee is unchanged by arbitrary positive row and column scalings of the input matrix. In the hafnian case use one positive multiplier per vertex, applied to both endpoints of each edge. Directed cycles admit independent outgoing and incoming scaling as well. These scalings require no computation by the formula. The same statement holds for the one-division estimates, since a simultaneous scalar multiplication of the list multiplies its elementary symmetric ratio by that scalar. Free Hamilton paths and partial matchings lack this general invariance because their uncovered points vary.

The model in this note does not permit the input to be chosen in response to the sampled branch when invoking a pointwise success guarantee. With the finite list, every fixed input has many good indices. No single polynomial-size monotone branch can be good everywhere in the stated parameter regime.
