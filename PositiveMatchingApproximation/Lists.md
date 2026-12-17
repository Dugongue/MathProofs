# The price of simultaneous accuracy for permutation lists

Write $Y(A)=\operatorname{per}(A)/n!$ and $Z_\pi(A)=\prod_i A_{i,\pi(i)}$. A list returns $\sum_{j=1}^L w_j Z_{\pi_j}$ with nonnegative weights. A randomized list draws its entire description independently of the input and must succeed with probability at least $2/3$ on **each** input. Length is a worst-case bound. A deterministic list must work everywhere. Fix any multiplicative factor $K>1$ on $[e^{-h},e^h]^{n\times n}$, $0<h\le1$.

**Theorem.** The minimum lengths satisfy
$$
\begin{aligned}
\log L_{\rm det}&=2nh+O_K(\log(n+1)),\\
\log L_{\rm rand}&=nD(h)+o(nh^2)\qquad(nh^2\to\infty),\\
D(h)&=r-1-\log r,\qquad r=\frac{2h}{1-e^{-2h}}.
\end{aligned}
$$
In particular $D(h)=h^2/2+O(h^4)$ near zero. The second lower bound allows arbitrary dependencies between list entries. It does not apply to general randomized circuits.

The entropy scale is related to [Chatterjee and Diaconis on importance sampling](https://arxiv.org/abs/1511.01437). We need a uniform worst-case estimate over positive matrices and a converse for arbitrary weighted lists. We give the details below.

## Simultaneous accuracy

At one the weights sum to at least $1/K$. For a listed permutation raise its entries to $e^h$ and set all others to $e^{-h}$. Its weight is at most
$$
K e^{-2nh}\mathbb E e^{2h F}\le K\exp(-2nh+e^{2h}-1),
$$
where $F$ counts fixed points of a uniform permutation. Indeed $\mathbb E\binom Fj=1/j!$ for $j\le n$ by counting fixed subsets. Sum the weight bound. Conversely average independent uniform permutations. Scaling by $e^{-nh}$ puts each term in $[0,1]$ with mean at least $e^{-2nh}$. Multiplicative Chernoff and a union bound over $2^{n^2}$ corners give length $O_K((n^2+1)e^{2nh})$. Both comparison differences are multiaffine, so interpolation suffices.

## A uniform moment bound

Let $U$ be uniform on the columns and $J$ the all-ones matrix. For $1\le s\le2$ put
$$
F(s)=\log Y(A^{\circ s}),\qquad
G(s)=\max_B\left(s\langle B,\log A\rangle-\sum_{ij}B_{ij}\log(nB_{ij})\right),
$$
over doubly stochastic matrices, using entrywise functions. Strict concavity gives uniqueness, and mixing with $J/n$ rules out zeros by the infinite entropy derivative. Lagrange multipliers give $B_{ij}=u_i A_{ij}^s v_j$ with positive scalings normalized by $\sum v_j=1$. Compactness and uniqueness give continuous dependence on $s$, so bounding difference quotients by the two optimizing slopes gives $G'=\langle B,\log A\rangle$. Substitution yields
$$
F(s)-G(s)=\log\frac{\operatorname{per}B}{n!/n^n}.
$$
This is nonnegative by van der Waerden. Every row entry lies between $e^{-2sh}v_j$ and $e^{2sh}v_j$, so column sums give $B_{ij}\le e^{4sh}/n$. For large $n$ put $k=\lfloor ne^{-4sh}\rfloor$. Each row is a convex combination of uniform distributions on $k$-subsets. Indeed a vertex of the capped simplex cannot have two coordinates strictly between zero and $1/k$, and the sum constraint excludes just one. By multilinearity and the Brégman bound for zero-one matrices with row sums $k$,
$$
\operatorname{per} B\le(k!)^{n/k}/k^n.
$$
For these classical permanent inequalities see [Barvinok, Enumerating Contingency Tables via Random Permanents, Section 5](https://kam.mff.cuni.cz/~matousek/cla/barvinok-samorodnitsky-countingtables.pdf#page=16). Stirling's formula, $k=\Theta(n)$ and $n/k-1=O(h+1/n)$ give uniformly
$$
0\le F(s)-G(s)\le O(1+h\log n)=o(nh^2)
$$
when $nh^2\to\infty$.

Writing $\mathrm{KL}(p\Vert q)=\sum p_j\log(p_j/q_j)$, column sums give
$$
sG'-G=\sum_i\mathrm{KL}(B_i\Vert v)-n\mathrm{KL}(U\Vert v)\le nD(sh).
$$
Indeed each row reweights $v$ by factors $x\in[1,e^{2sh}]$ of mean $m$ under $v$. The chord bound on $x\log x$ gives divergence at most $r_s(1-1/m)-\log m$, maximized at $m=r_s=2sh/(1-e^{-2sh})$. The maximum increases with $s$ since $r_s$ increases from above one.

For uniform $\pi$ put $T=Z_\pi/Y$. Integrating $(G/s)'$ from one to $1+\delta$, $0<\delta\le1$, gives
$$
\log\mathbb E T^{1+\delta}
=F(1+\delta)-(1+\delta)F(1)
\le n\delta D((1+\delta)h)+o(nh^2).
$$
Since $D'(x)=O(x)$ on $[0,2]$ by Taylor expansion and smoothness, for fixed $\epsilon>0$ choose $\delta$ small enough that $D((1+\delta)h)\le D(h)+\epsilon h^2/2$. Thus for $b=n(D(h)+\epsilon h^2)$,
$\mathbb E[T\,\mathbf1_{\log T>b}]=o(1)$ uniformly, by multiplying the moment bound by $e^{-\delta b}$. Average $\lceil e^{b+\epsilon nh^2}\rceil$ independent samples. The truncated average has mean $1-o(1)$ and variance at most $e^{-\epsilon nh^2}$. The discarded average is $o(1)$ in probability by Markov. The actual estimator uses full terms. This proves the upper rate.

## Converse by random inputs

Choose independent entries equal to $1$ or $e^{2h}$ with probability $p=(r-1)/(e^{2h}-1)$ for the larger value. Scale the matrix by $e^{-h}$ to enter the box. Homogeneity allows calculations before scaling. Each entry has mean $r$. Put $V=Y/r^n$. Then $\mathbb E V=1$ and
$$
\mathbb E V^2=\mathbb E (\mathbb E A_{11}^2/r^2)^F\le\exp(e^4-1).
$$
This follows by overlapping two uniform permutations. Cauchy–Schwarz gives $\Pr(V\ge1/2)\ge c_0>0$ uniformly.

For each fixed permutation put $R=Z_\pi/r^n$. Under the probability measure tilted by $R$, its $n$ entries are independent, each reweighted by its value divided by $r$. The mean log ratio per entry is exactly $D(h)$ by equality in the chord bound. Each log ratio has range length $2h$. Thus for $b=n(D(h)-\epsilon h^2)$, Hoeffding gives
$$
\mathbb E[R\,\mathbf1_{\log R<b}]\le e^{-\epsilon^2nh^2/2},\qquad
\Pr(\log R\ge b)\le e^{-b}
$$
where the second bound uses $\mathbb E R=1$ under the original law.

If $L\le e^{b-\epsilon nh^2}$, any fixed list of total weight at most $K$ has probability $o(1)$ of output at least $r^n/(2K)$, by a union bound for high terms and Markov for the weighted low terms. This estimate is uniform in the list. A randomized list exceeds total weight $K$ with probability at most $1/3$ by its guarantee at one. This event is independent of $V$. Consequently success jointly with $V\ge1/2$ has probability at most $\Pr(V\ge1/2)/3+o(1)$, contradicting the required $2\Pr(V\ge1/2)/3$. Let $\epsilon$ decrease to zero. $\square$

## At the transition

For any fixed input expose a uniform permutation successively. The log product $S$ changes by at most $4h$ under a transposition, so the conditional increments have range at most $4h$. The exponential moment bound in [Dense](Dense.md) gives $\mathbb E e^{2(S-\mathbb ES)}\le e^{8nh^2}$. Jensen then bounds relative variance by $e^{8nh^2}-1$. Chebyshev gives $O_K(e^{8nh^2})$ samples. At $h=A/\sqrt n$ for sufficiently large fixed $A$, this yields a distribution on linear-size circuits with pointwise success, while every simultaneously accurate deterministic monotone circuit requires $\exp(\Omega(\sqrt n))$ gates.
