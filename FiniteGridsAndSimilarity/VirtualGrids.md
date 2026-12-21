# Simultaneous avoidance at all nonzero scales in a full-dimensional vector space

**Theorem.** Fix a countable family of infinite real sets and any countable subfield $K\subset\mathbb R$. There exists a $K$-linear subspace $G$ of the real line containing $K$, of Hausdorff dimension one, such that for each $\varepsilon>0$ one compact $E\subset[0,1]$ of measure greater than $1-\varepsilon$ satisfies
$$
 x+tA\not\subset E
$$
for every member $A$ of the family, every real $x$, and every nonzero $t\in G$. Moreover $G$ can be taken $\sigma$-compact and to contain a compact set of positive Hausdorff measure for any one gauge $g$ with $g(r)/r\to\infty$ at zero.

The scales are constructed with the patterns. For instance $K$ may include any prescribed countable set of scales. See [Exceptional parameters in the Erdős similarity problem](https://arxiv.org/abs/2611.15734) for results controlling the exceptional parameter sets by Fourier decay and gauges and [aiXiv 2612.00211](https://aixiv.online/abs/2612.00211) for translated measures. The conclusion here concerns every member of a large additive group of scales. It does not claim that the exceptional set has dimension less than one or settle the unrestricted Erdős problem.

## A matrix of frequencies

Ignore unbounded patterns, whose images cannot fit inside $[0,1]$. For each other $A$ choose $a$ and a sign $\sigma$ so that
$$
 U=\{u>0:a+\sigma u\in A\}
$$
accumulates at zero. Include requests for each such $U$, every $R=2^b$ with $b$ integral, every finite expression
$$
 t=c+\sum_{\ell=1}^m b_\ell z_\ell,\qquad c,b_\ell\in K,
$$
and every integer accuracy $j\ge1$. The sign has already been absorbed into the coefficients. A request asks for a deletion of cost below $2^{-j}$ hitting every configuration $\{x\}\cup(x+tU)$ contained in the unit interval, provided $R\le |t|\le2R$ and $z_\ell$ belong to one common compact set $P$ to be constructed. Take the requests in sequence.

For a request choose a large integer $n$ and put $\delta=1/(1000n)$. Select $u_1,\ldots,u_n$ in $U$ with $u_{i+1}<\delta u_i$ and form the frequencies
$$
 \lambda_i=(8Ru_i)^{-1}.
$$
Each $u_i$ may be required arbitrarily small after all preceding choices. We impose on every $z\in P$ the requirements
$$
 \|\lambda_i b_\ell u_k z\|_{\mathbb R/\mathbb Z}\le\delta/(m+1)
 \qquad(k<i,\ 1\le\ell\le m).
 \tag{1}
$$
At step $i$ this is a fixed finite list of coefficients multiplied by a common freely large frequency $\lambda_i$. We justify simultaneous satisfaction below.

View $x$ through the map $L(x)=(\lambda_i x\bmod 1)_{i=1}^n$ into the torus. The columns of $(\lambda_i t u_k)_{i,k}$ are within $2\delta$ in maximum circle distance of one of at most $4/\delta$ **lists of columns** independent of the $z_\ell$. In row $i$ use zero for $k>i$, use $\lambda_i c u_k$ for $k<i$ by (1), and use the same rounded value of $t/(8R)$ on the diagonal. Take a $\delta$-net inside $[-1/4,-1/8]\cup[1/8,1/4]$. In each list any two columns are separated by at least $1/8$, by inspecting the row of the smaller column index.

Partition the torus into half-open cubes of side $1/16$ and mark each independently with probability $p=2^{-j-3}$. Delete the marked cubes enlarged by $2\delta$ in maximum distance. Also delete each base point $y$ for which some list of columns, translated by $y$, misses all the original marked cubes. The expected Haar cost is at most
$$
 p(1+64\delta)^n+(4/\delta)(1-p)^n <2^{-j}
$$
for sufficiently large $n$. Indeed each translated list occupies $n$ distinct cubes. Fix a choice realizing this strict bound. The deletion hits $L(x)$ or one of the $L(x+t u_k)$, even after any common torus translation, by the approximation and enlargement. Pull the deletion back to $[0,1]$ after a uniform random common translation. By integration some translation has cost below $2^{-j}$, as required.

## Building the compact set

We give the details because the ratios of the available frequencies can be arbitrarily large. The general requirement at step $h$ is
$$
 \|\lambda d_i z\|\le \alpha_h
 \quad (1\le i\le m_h)
$$
for fixed reals $d_i$ and arbitrarily large available $\lambda$. List all rows of all requests in order. The numbers $m_h,\alpha_h$ can be fixed before any frequency is chosen, by the formula (1) and the preceding cost bound. Empty requirements are allowed.

In any fixed parent interval $I$, for sufficiently large available $\lambda$, the portion satisfying these inequalities with $\alpha_h/2$ in place of $\alpha_h$ has relative length at least
$$
 c_h=\tfrac12\lceil4/\alpha_h\rceil^{-m_h}.
$$
Indeed the orbit of $w\mapsto(d_iw\bmod1)_i$ averages to Haar measure on its closed subgroup over long intervals uniformly in the starting point. This follows by integration of each character, then uniform trigonometric approximation. Two independent Haar points fall in the same grid cube of side $1/\lceil4/\alpha_h\rceil$ with probability at least $2c_h$ by Cauchy–Schwarz. Their difference is Haar on the subgroup. A continuous cutoff equal to one on the smaller closed ball of radius $\alpha_h/4$ and supported inside radius $\alpha_h/2$ gives the assertion.

Start with $[0,1]$. For all finitely many parents at a level take a common sufficiently large available $\lambda$. Subdivide them equally into intervals of common length $r_h$ small enough that any child meeting the stricter good set satisfies the full requirement throughout, by continuity of the linear maps. Keep every such child. Use closed intervals and distribute each parent's mass equally over its retained children. Their total length in the parent is at least $c_h$ times its length. Thus each level-$h$ interval receives mass at most $C_h r_h$, with $C_h=\prod_{k=1}^h c_k^{-1}$.

Make $r_h<2^{-h}$ and small enough that for $0<r\le r_h$,
$$
 3C_{h+1} r\le \min\{g(r),r^{1-1/(h+1)}\}.
$$
This is possible by the gauge assumption and the advance bounds. With no requests take $P=[0,1]$. Otherwise let $P$ be the intersection of the nested unions of retained intervals. The probability on infinite descending paths pushes forward to a probability on $P$. For $r_{h+1}\le r\le r_h$ an interval of length $r$ meets at most $r/r_{h+1}+2$ grid intervals at level $h+1$, so has mass at most $3C_{h+1}r$. This argument counts all possible paths even at shared endpoints. The mass distribution inequality yields positive $g$-measure and Hausdorff dimension one. Every point of $P$ satisfies all the prescribed requirements.

## Assembly

Take $G$ to consist of all the displayed expressions evaluated on $P$. This is a countable union of compact sets, a vector space over $K$ and contains $K$ and $P$. For each pattern, expression and dyadic band choose a request with costs summing over these choices to less than $\varepsilon$. Take a compact subset of the remaining part of $[0,1]$ with measure greater than $1-\varepsilon$, by inner regularity. If it contained $x_0+t_0 A$, it would contain the base $x=x_0+t_0 a$ by closedness and the points $x+tU$ for $t=\sigma t_0$. This contradicts the chosen deletion in a band containing $|t|$. $\square$
