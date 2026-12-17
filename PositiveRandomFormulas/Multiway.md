# Near-quadratic random formulas on a smaller box

The exponent hidden in [the matching theorem](RandomFormulas.md) can be made arbitrarily close to two for the permanent if the fixed interval is chosen correspondingly close to one. Here is a quantitative version.

**Theorem 7.** For every $\gamma>0$ there is $\eta>0$ such that on $[1,1+\eta]^{n\times n}$ the permanent has an unbiased random homogeneous syntactically multilinear formula of size $O_\gamma(n^{2+\gamma})$, depth $O_\gamma(\log(n+1))$ and relative variance at most one. Consequently any fixed positive relative tolerance and fixed failure probability in $(0,1)$ are achieved at the same size order. Conversely, every randomized method with pointwise factor-two success probability at least $2/3$ on this box must inspect $\Omega_\gamma(n^2)$ entries in the worst case, even with adaptive queries.

## Splitting into many pieces

Fix an integer $b\ge2$. At an instance of order $m\ge b$, choose uniform independent ordered partitions of the rows and columns into $b$ classes of fixed sizes $m_i$ differing by at most one, with the same sizes on both sides. Write $Q=m!/\prod_i m_i!$. A prescribed permutation respects the split with probability $1/Q$. Multiply the product of the $b$ permanents by $Q$ to get the unbiased one-step estimator $Y$.

As in the two-block proof, $\mathbb E Y^2/P^2$ equals the expected number of ordered partitions of the first matching's pairs of these sizes preserved by the second matching. Freeze part of the second matching and condition on it. With $C$ closed components and $l$ remaining paths there are at most $b^C$ assignments of closed components. For each assignment let $s_i$ be the remaining desired sizes in pairs. An assignment of paths to classes with counts $j_i$ and those sizes is preserved by the uniform completion with probability $\prod_i j_i!/l!$. This is also the probability that a random ordering of the paths lists exactly these groups consecutively in the specified class order. All successful assignments give disjoint ordering events, because the cumulative sums of the positive path sizes uniquely determine the cut points, allowing empty groups when $s_i=0$. So the conditional expectation is at most $b^C$.

For $B=1+\eta$ couple the frozen set to an initial segment of length $L\sim{\rm Bin}(m,1-1/B)$ as in the matching proof. The exposure bound now gives
$$
\mathbb E b^C\le\mathbb E\prod_{j=m-L+1}^m(1+(b-1)B^2/j)
\le \mathbb E\prod_{i=1}^d\frac{m+i}{m-L+i},
\qquad d=\lceil4(b-1)\rceil
$$
when $B\le2$. This is at most $B^d$. Indeed with $M=m-L$ and $p=1/B$,
$$
\binom mM \prod_{i=1}^d\frac{m+i}{M+i}=\binom{m+d}{M+d}.
$$
Multiplying by $p^M(1-p)^{m-M}$ and summing gives at most $p^{-d}$. In particular the second-moment bound tends to one uniformly in $m$ for each fixed $b$.

## Controlling the exponent

Choose $b$ with $\log_b(b+1)<1+\gamma$. Choose $0<v<1$ small enough that $(1+v)^b<1+(b+1)v$, possible by differentiating at zero. Then choose $1<B\le2$ close enough to one that
$$
B^d(1+v)^b\le1+(b+1)v.
$$
Recurse independently on the $b$ subinstances and average $b+1$ independent repetitions at each node, evaluating orders below $b$ exactly by expansion. The normalized second moment of one repetition is at most $B^d(1+v)^b$ by induction. Averaging gives relative variance at most $v$. There are $b(b+1)$ recursive children per node and at most $\lceil\log_b n\rceil$ splitting levels. A node uses $O_b(1)$ further gates, proving the asserted exponent.

## An input-query lower bound

Fix $B>1$ and use matrices with independent entries equal to $B$ with probability $p$ and one otherwise. Write $L=\log\operatorname{per}X$. Changing one entry from one to $B$ changes $L$ by at most $(B-1)B^2/n$. Indeed the probability of any prescribed edge under the weighted permutation law lies between $1/(B^2 n)$ and $B^2/n$ by exchanging two columns, and the ratio of the new permanent to the old is one plus $B-1$ times that probability at the old matrix. The same argument gives an increase of at least $c_B/n$ for a fixed $c_B>0$.

By bounded differences, uniformly in $p$, there is a constant $t_B$ such that $|L-\mathbb E_p L|\le t_B$ with probability at least $0.99$. Couple the two product laws at $p_0=1/2$ and $p_1=1/2+D/n$ with common uniforms. The expected number of increases is $Dn$, hence the expected logs differ by at least $c_B D$. Choose a fixed $D$ so large that this exceeds $2(t_B+\log 2)$. For all large $n$, $p_1<1$. A factor-two approximation with pointwise success at least $2/3$ would distinguish the two laws by thresholding halfway between their expected logs, succeeding with probability at least $2/3-0.01$ under each law.

Even an adaptive algorithm reading at most $t$ entries can be simulated from $t$ independent Bernoulli samples and independent internal randomness, by supplying a fresh sample for each new query and caching repetitions. For the two sample laws the likelihood ratio under $p_0$ has second moment $(1+4D^2/n^2)^t$, by multiplying the one-bit second moments. By Cauchy–Schwarz total variation is at most $\tfrac12\sqrt{(1+4D^2/n^2)^t-1}$. Thus it is below $1/4$ for $t\le c n^2$ with $c$ sufficiently small. This contradicts the success gap, proving the lower bound. The lower bound measures input queries alone.
