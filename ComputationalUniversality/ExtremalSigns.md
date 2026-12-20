# The number of extremal signs before full finite representability

Use the notation of [the dimension theorem](BidualDimension.md). In particular $M_N(X)$ counts the largest family of signs whose sums can all be made arbitrarily close to norm $N$ on the same tuple of $N$ unit vectors. Identify a sign with its global negative and put
$$
 m_k(N)=\min_{R^kX\ne0}\tfrac12 M_N(X).
$$
The minimum exists because the range is a nonempty finite set of integers. Full finite representability of $\ell_1^N$ corresponds to $2^{N-1}$ classes.

**Theorem.** For every fixed $k\ge1$, as $N\to\infty$,
$$
 \binom{k}{2}N^{k-1}-O_k(N^{k-2})
 \le N^k-m_k(N)
 \le k(k-1)N^{k-1}+O_k(N^{k-2}).
 \tag{1}
$$
In particular $m_k(N)\sim N^k$. For $k=1$ equality $m_1(N)=N$ holds at every $N$. The upper constructions can be taken separable.

Thus $k$ is also the sharp exponent forced in the growth of the number of simultaneous extremal signs. Counting only when every sign is present loses this growth law.

## 1. Lower bound via collisions

For any $k$ permutations on $N$ letters take the sum of their prefix sets modulo the all-ones vector. Its size is at most $M_N(X)/2$ for every $X$ with $R^kX\ne0$. Indeed if full finite representability holds the assertion is automatic. Otherwise the proof in [§§1–3 of the permutation theorem](BidualPrefixes.md) supplies unit tuples in iterated biduals whose normalized sign sums tend to norm one simultaneously for all signatures in this sumset. Only membership of the individual signature in the sumset is used in the merging step. Local reflexivity transfers these finite tuples back to $X$.

Choose the permutations independently and uniformly. In each use the $N$ prefixes of lengths $0,\ldots,N-1$, since the full prefix is equivalent to the empty one. Consider the $N^k$ tuples of lengths and their images in the group of sign classes. The number of distinct images is at least the domain size minus the number of unordered colliding pairs.

Fix one tuple. Index the other tuples by the changes in length modulo $N$. For a change by $d$, the difference of the two prefix indicators modulo constants is represented by a uniform random subset of size $\min(d,N-d)$, using representatives $0\le d<N$. This follows by taking the intervening segment or its complement. Different axes are independent.

Write $b$ for the largest of the $k$ subset sizes. For $b\ge2$, condition on all but one subset of size $b$. The collision probability is at most $2/\binom Nb$ since only two complementary vectors can work. There are at most $(2b+1)^k$ changes with that maximum. Therefore their total contribution is
$$
 O_k\left(\sum_{b=2}^{\lfloor N/2\rfloor}\frac{(2b+1)^k}{\binom Nb}\right)
 =O_k(N^{-2}).
$$
For the last bound treat $2\le b<k+3$ individually and use $\binom Nb\ge\binom N{k+3}$ thereafter.

For $b=1$ and $N>k$ the nonempty subsets are singletons and each label must occur an even number of times. Two nonempty subsets give $4\binom k2$ possible changes, each colliding with probability $1/N$. Four or more contribute $O_k(N^{-2})$ in total by pairing equal singletons and summing over the bounded number of pairings. Thus the expected number of unordered collisions is
$$
 \frac{N^k}{2}\left(\frac{4\binom k2}{N}+O_k(N^{-2})\right).
$$
Some permutations meet this bound, proving the right-hand side of (1).

## 2. Upper bound via adjacent choices

Define $U_0(N)=1$, $U_k(1)=1$, and for $k\ge1$, $N\ge2$ put
$$
 U_k(N)=2\lfloor N/2\rfloor U_{k-1}(N-1)
       +(N\bmod 2)U_{k-1}(N).
 \tag{2}
$$
Then $m_k(N)\le U_k(N)$ for every $k,N$.

We detail the refinement to [the common-point argument](BidualDimension.md). Given $E$, choose the parameters of that construction so that
$$
 M_N(Y)\le
 2\lfloor N/2\rfloor M_{N-1}(E)+(N\bmod2)M_N(E).
 \tag{3}
$$
To see that this is possible, suppose the bound fails along arbitrarily small $h$ for every fixed $\delta$. Take $\delta\downarrow0$, $h\downarrow0$, a fixed offending family of signs, and approximations with deficit $o(\delta h)$ as in the dimension theorem. Its single-scale estimates and marked-cell argument apply to any fixed family with these deficits.

There the left endpoint of the interval containing $P_*$ selects a complete tuple in $E$ by changing each coordinate at most once, with one coordinate fixed. Arrange the tuples in order. If several coordinates switch together, insert intermediate tuples switching one at a time. Repeat an end tuple if necessary to obtain a list of exactly $N$ tuples. Consecutive tuples agree in at least $N-1$ coordinates. The signs assigned to each tuple are witnessed by functionals taking values at least $1-N\xi$ on all its signed entries, with $\xi\to0$.

Group consecutive tuples into disjoint pairs. On each pair forget the possibly changed coordinate. The union of the restricted sign sets is witnessed on a single tuple of length $N-1$. Therefore in the limit it contains at most $M_{N-1}(E)$ distinct signs. Each has at most two lifts. An unpaired end tuple gives at most $M_N(E)$ signs. More formally pass to a subsequence fixing the finite assignment of signs to list positions and the forgotten indices. This proves (3) by contradiction. For any finite list of dimensions enforce (3) simultaneously by the same argument, fixing an offending dimension by a subsequence if simultaneous choices fail.

Start with the scalar space and apply (3) $k$ times in all dimensions up to $N$, retaining the isometric embeddings into successive quotients. This proves (2) as an upper bound. Direct induction in (2) gives
$$
 U_k(N)=N^k-\binom k2N^{k-1}+O_k(N^{k-2}).
$$
Indeed the leading contribution is $N U_{k-1}(N-1)$ and the odd correction $U_{k-1}(N)-U_{k-1}(N-1)$ is $O_k(N^{k-2})$ for $k\ge2$. For $k=1$, (2) gives $N$ exactly, matched by the distinct prefixes of one permutation. This proves (1).
## 3. How far below the counting threshold?

Let $B_k$ be the larger real root of $B_k=k\log_2 B_k$, and put $L=\log_2 k$. Let $f(k)$ denote the largest forced dimension as in the dimension theorem. Then
$$
 \frac12\le
 \liminf_{k\to\infty}\frac{(B_k-f(k))L\ln 2}{k}
 \le
 \limsup_{k\to\infty}\frac{(B_k-f(k))L\ln 2}{k}
 \le 2.
\tag{4}
$$
Thus the counting threshold misses the true value by order $k/\log k$. In particular the expansion through the next nonconstant term is
$$
 f(k)=k\left(L+\log_2 L+
 \frac{\log_2 L}{L\ln 2}-\Theta(1/L)\right).
$$
This follows from (4) by substituting into the equation for $B_k$, whose next error is $O(k(\log L)^2/L^2)$.

For the upper bound on $f$, let $(N)_k=N(N-1)\cdots(N-k+1)$. Recurrence (2) gives
$$
 U_k(N)\le (N)_k\exp\left(\frac{k^2}{(N-k+1)^2}\right)
 \quad (N\ge k).
$$
Indeed after substitution the exponential from either preceding term is at most $\exp((k-1)^2/(N-k+1)^2)$. Dividing the remaining falling factorials by $(N)_k$ gives one for even $N$ and $1+(k-1)/(N(N-k+1))$ for odd $N$. This proves the induction, with $k=1$ immediate.

Take $N$ within one of $B_k-c k/(L\ln 2)$ for fixed $c>0$. Since $B_k\sim kL$, the mean value theorem gives
$$
 k\ln N-N\ln2=(c+o(1))k/L .
$$
Now $\ln((N)_k/N^k)\le-k(k-1)/(2N)$. Thus for $c<1/2$ we have $U_k(N)<2^{N-1}$ for large $k$. This proves the first inequality of (4).

For the other end fix $c>2$ and take $N$ as before. Use the [random-prefix argument, §4](BidualPrefixes.md) with $t=\lceil L^3\rceil$, $r=k-t$. The expected missing fraction is bounded by
$$
 \sum_{s=1}^N\binom Ns b_s^r,\qquad
 b_s=\frac{N+1-s}{(N+1)(s+1)}.
$$
Use $e=L^{-1/4}$. The terms with $s<(1/2-e)N$ sum to $\exp(-\Omega(k))$ by the same first three ranges in that argument. Indeed the bounds are $N^{\sqrt N+1}2^{-r}$, $2^{0.4N}N^{-r/2}$, and $2^N(16/N)^r\exp(-2e^2N)$ respectively.

In the remaining range put $d_s=(1/2-s/N)_+$. Uniformly there,
$$
 \ln(N b_s)\le (4+O(e^2))d_s+O(1/N),
$$
by expanding $\ln((1+2d_s)/(1-2d_s))$ and using monotonicity when $s\ge N/2$. For a binomial variable $S$ of parameters $N,1/2$ and $a\ge0$,
$$
 \mathbb E \exp(a d_S)\le 1+\cosh(a/(2N))^N\le2\exp(a^2/(8N)).
$$
Hence the remaining sum is bounded by
$$
 2^{N+1}N^{-r}\exp\left((2+o(1))r^2/N+O(r/N)\right)
 =\exp\left(-(c-2+o(1))k/L\right).
$$
Fix permutations attaining this missing-fraction bound up to a constant factor. Its $t$th power multiplied by $2^N$ tends to zero. The remaining $t$ permutations can therefore cover the group by the translate argument in the same section. This gives $f(k)\ge N$ for $c>2$ and large $k$, completing (4).
