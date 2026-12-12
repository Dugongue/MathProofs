# A product bound for prime powers admitting short tensor networks

**Conditional written theorem.** Assume the [adelic comparison theorem for tensors](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L386-L414) from OpenAI's December 12 release. The general comparison is outside the [listed formalization scope](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md). This derivation bounds the product of all moduli where a short exact network exists, even with different wiring diagrams at every prime. All logarithms are natural.

Let $S$ be a finite planar placement of positive diameter and $W$ half the perimeter of its convex hull, with the length convention for segments. Let $T$ be a nonzero integer tensor at $S$. Suppose its geometric value $H(T)$ in the comparison theorem is at least $w$. A sufficient certificate is a restriction over $\mathbb Q$ from $T$ to a product of shared indices of value $w$, since a label of size $d$ shared on $I$ contributes $W(I)\log d$.

A branch of a network consists of a product of wires followed by linear maps acting separately at each site. A wire contributes its length times the logarithm of its alphabet size. For a sum of branches of costs $c_j$ use total cost $W\log\sum_j\exp(c_j/W)$, which bounds the geometric value by the direct sum rule.

For distinct primes $p$ suppose $T\bmod p^{e_p}$ has a network over $\mathbb Z/p^{e_p}$ of cost at most $w-D_p$, with $e_p\ge1$ and $D_p>0$. The zero network is allowed at cost $-\infty$. Write $h(a)=-a\log a-(1-a)\log(1-a)$ and choose $0<a_p<1$ such that
$$
W h(a_p)<(1-a_p)D_p .
$$
Then
$$
\boxed{\displaystyle \sum_p a_p e_p\log p\ \le\ \log\|T\|_F .} \tag{1}
$$
For a fixed saving $D>0$ there is always a positive admissible $a$. Thus only finitely many primes admit that saving, and the product of their highest admissible prime powers is at most $\|T\|_F^{1/a}$. One may take a limit to the positive boundary root of $Wh(a)=(1-a)D$. The function $h(a)/(1-a)$ increases strictly from zero to infinity, so this coefficient tends to one as $D/W$ tends to infinity.

## Proof

Use the comparison theorem over $\mathbb Q(i)$, and put $b=H(T)$. We use four rules from it. Geometric values are additive on products and satisfy the same soft maximum bound on sums as the networks above. At finite places the local values $P_v$ satisfy these same product and sum rules, with
$$
P_v(X)\le H(X)+\lambda\log\|X\|_v
$$
for the maximum coefficient norm. At infinity the same upper bound uses the Frobenius norm. Finally the local-degree-weighted sum of $\mathbb E P_v(T)-b$ is nonnegative for every $\lambda>0$.

Fix one prime and omit its subscript. Lift the coefficients of the local network to integers without changing its graph. Its output $U$ satisfies $H(U)\le b-D$ and $T-U$ is entrywise divisible by $p^e$. For $n$ copies put $k=\lceil an\rceil$. Expand $T^{\otimes n}=(U+(T-U))^{\otimes n}$ and let $B_n$ be the sum with fewer than $k$ occurrences of $T-U$. The residual $R_n=T^{\otimes n}-B_n$ is divisible by $p^{ek}$.

The point is to expand $B_n$ a second time, writing each $T-U$ as a difference. After grouping identical words, it is a linear combination of words in $T,U$ with fewer than $k$ occurrences of $T$. The integer coefficients can be large, but $H$ ignores nonzero scalar multiples. Consequently
$$
H(B_n)\le nb+ W\log\left(\sum_{j<k}\binom nj
                   \exp(-(n-j)D/W)\right).
$$
The function $h(x)-(1-x)D/W$ is strictly negative on $[0,a]$ by the monotonicity above. The binomial entropy bound therefore gives $H(B_n)\le n(b-\eta)$ for some $\eta>0$ and all sufficiently large $n$. This remains true when $U=0$. Applying the sum bound to the difference defining the residual yields
$$
H(R_n)\le nb+W\log(1+\exp(-n\eta/W)).
$$
This estimate avoids charging for the full ambient tensor format.

At every $v$ above $p$, integrality of $B_n$ and divisibility of $R_n$ now give
$$
\begin{aligned}
P_v(B_n)&\le n(b-\eta),\\
P_v(R_n)&\le nb+o(1)-\lambda ek\log p .
\end{aligned}
$$
Apply the local sum rule to $T^{\otimes n}$ and divide by $n$. Letting $n$ tend to infinity gives
$$
P_v(T)\le b-\min(\eta,\lambda ae\log p).
$$
All bounds hold throughout the support of the comparison distribution.

For any finite list of primes choose a common $\lambda>0$ small enough that each minimum equals its second term. At every unlisted finite place $P_v(T)\le b$ by integrality. At infinity the total possible surplus is at most $\lambda\log\|T\|_F$. Each rational prime has total local weight one. Summing and cancelling $\lambda$ proves (1) for the list, hence for all such primes by taking finite partial sums.

## Full flattening ranks can conceal the entire saving

Use the unit equilateral triangle, so $W=3/2$, and set $N=d^2$. Give every site indices $0,\ldots,N$. On indices $1,\ldots,N$ place the matrix multiplication tensor $Y=\sum_{i,j,k=1}^d e_{ij}\otimes e_{jk}\otimes e_{ki}$, using a fixed bijection between pairs and positive indices. Put
$$
U=\sum_{s=1}^N(e_0\otimes e_s\otimes e_s+
e_s\otimes e_0\otimes e_s+e_s\otimes e_s\otimes e_0),
\qquad T=U+mY
$$
for an integer $m\ge1$. This uses the three-wire pattern in the [arithmetic tensor manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L309-L329).

Every nontrivial flattening has full rank $N+1$ over every field. Indeed the positive rows have distinct pivot columns with one zero index, where the zero row vanishes. The zero row is nonzero on the positive diagonal. In contrast, projecting away the zero indices recovers $mY$ in characteristic zero and certifies $w=3\log d$. Modulo every prime power dividing $m$, the remaining $U$ costs at most $2\log d+\tfrac32\log 3$. Thus a saving growing as $\log d$ is present with **no rank loss on any cut**.

Here $\|T\|_F^2=3d^2+m^2 d^3$. For instance take $m=2^{d}$ and choose admissible coefficients tending to one as $d$ grows. The contribution from this one prime is $(1-o(1))\log\|T\|_F$. Thus the leading factor one on the right of (1) cannot be reduced uniformly even for tensors whose flattening ranks never drop.
