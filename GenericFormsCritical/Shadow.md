# Mixed degrees after a complete intersection of points, with unrestricted generator counts

We work over any infinite field, including positive characteristic. Fix $m$ degrees $d_i\ge2$ and let $A$ be the quotient of a polynomial ring in $m+1$ variables by a general sequence of these degrees. Write
$$
N=\prod_i d_i,\qquad \sigma=\sum_i(d_i-1),\qquad
\sum_{j\ge0}H(j)z^j=\frac{\prod_i(1+z+\cdots+z^{d_i-1})}{1-z}.
$$
Set $H(j)=0$ for $j<0$. We give conditions on $D$ ensuring the following conclusion for **every finite list** of degrees $e_j\ge D$, without any count restriction. General forms $f_j$ of these degrees have maximal rank simultaneously in all maps
$$
\bigoplus_j A_{T-e_j}\longrightarrow A_T,\qquad (g_j)\mapsto\sum_j f_jg_j,
$$
and their quotient has Hilbert series
$$
\left[\frac{\prod_i(1-z^{d_i})\prod_j(1-z^{e_j})}{(1-z)^{m+1}}\right]_+ .
$$
Brackets truncate starting at the first nonpositive coefficient. Generality is taken separately for each finite degree list.

**Theorem 1.** Suppose $2D\ge\sigma+1$. A sufficient condition is
$$
2H(t)H(a+1)\le H(D)
\quad\text{for every }a,t\ge1,\quad a+t\le\sigma-1-D. \tag{1}
$$
A sharper sufficient test, in place of (1), is
$$
H(t)\big[H(i)-1+H(a+i)-H(a)\big]\le H(D)H(i-1)
\quad (1\le i\le t) \tag{2}
$$
for the same $a,t$.

**Theorem 2.** For $m$ initial quadrics let $h(u)=-u\log_2u-(1-u)\log_2(1-u)$ on $[0,1]$, extended at the endpoints by continuity, and write $I$ for the inverse of its restriction to $[0,1/2]$. Put
$$
B_*=\min_{I(1/2)\le u\le1/2}
\big\{u+I(2(1-h(u)))-I(1-h(u))\big\}.
$$
For every $0\le B<B_*$ and all sufficiently large $m$ the conclusion holds with $D=\lceil(1-B)m\rceil$. The threshold $B_*$ is approximately $0.28147$. Only the displayed variational definition is used. Neither threshold is claimed optimal.

Condition (1) alone gives $B<2I(1/2)$, about $0.22005$, by concavity of entropy. The gain comes from controlling an entire sequence of kernels rather than a single deficient rank. We give the shared argument first.

## Shadows and ranks

Work over the algebraic closure. By [the uniform position lemma and its application to complete intersections](Points.md), we may identify $A_j$ with the degree-$j$ evaluation space of $N$ points. Any $s$ coordinates on this space have rank $\min(s,H(j))$. Also $H(j)+H(\sigma-1-j)=N$. We will use the following further property for $0\le i\le j\le\sigma$ and every subspace $W\subset A_i$,
$$
\frac{\dim(A_{j-i}W)}{H(j)}\ge\frac{\dim W}{H(i)}. \tag{3}
$$

For fixed dimensions a lower bound on product dimension for every $W$ is open in the regular sequence locus. The spaces form vector bundles there by constant ranks. The failure locus is the image of a closed rank condition on a relative Grassmannian under its proper projection. Thus it suffices to check the monomial specialization $x_1^{d_1},\ldots,x_m^{d_m}$ with one free variable $z$. Monomials form a product of chains, capping the exponent of $z$ at $\sigma$ in the range used. Take a basis of $W$ with distinct leading monomials. Every surviving multiple of a leading monomial remains a leading monomial in the product, since terms killed by the monomial relations disappear. It suffices to couple a uniform monomial in level $j$ to a uniform divisor in level $i$.

Here are details of the coupling. Counts in consecutive levels of a product of finite chains form a log-concave sequence without internal zeros. Indeed interval indicators have this property and convolution preserves it. For the latter fact, the Toeplitz matrices $(a_{v-u})_{u,v}$ have nonnegative minors of order two by decreasing successive ratios and interval support. Their product corresponds to convolution, so Cauchy–Binet proves the claim. All relevant sums are finite. For adjacent levels $s,s+1$, the first exponent in a chain $[0,c]$ has masses proportional to $b_{s-v}$ and $b_{s+1-v}$ on $0\le v\le c$, where $b$ counts levels of the remaining chains. The ratio of the second mass to the first increases with $v$ on their common support and both support endpoints move weakly right. Thus by single crossing the second law stochastically dominates the first. It is also stochastically bounded by the first shifted one place right, since the latter weights are $b_{s+1-v}$ restricted to $[1,c+1]$. Common quantiles therefore couple the exponents with increase zero or one. Recursing on the remaining coordinates with their conditional uniform laws proves the coupling, starting from a single chain. Composition gives arbitrary levels and proves (3).

Fix $D\le T\le\sigma-2$ and an active degree $e\in[D,T]$. Set
$$
a=\sigma-1-T,\qquad t=T-e.
$$
For $\lambda\in A_T^*$ put
$$
K_j=\{g\in A_j: \lambda(gA_{T-j})=0\},\qquad r_j=\operatorname{codim}K_j.
$$
The ranks satisfy $r_j=r_{T-j}$, and $A_{j-i}K_i\subset K_j$ for $i\le j\le T$. Hence $r_j/H(j)$ is nonincreasing by (3). In particular if $r=r_t$, then
$$
r_i=r_{T-i}\le rH(T-i)/H(e)\qquad(0\le i\le t). \tag{4}
$$

We seek to bound the dimension of each affine stratum of nonzero functionals with prescribed ranks by
$$
r H(T)/H(t). \tag{5}
$$
This is automatic at full rank $r=H(t)$, including $t=0$. Otherwise let $i$ be the first deficient index through $t$. It is positive since $\lambda\ne0$. There exists a nonzero $g\in K_i$. By uniform position it vanishes in at most $H(i)-1$ coordinates. As $T-i\le\sigma-1-i$, we have $H(T-i)\le N-H(i)$, so multiplication by $g$ is injective on $A_{T-i}$ by uniform position again. Parameterizing the projective choice of $g$ and the annihilator of its products bounds the stratum dimension by
$$
H(i)-1+H(T)-H(T-i)=H(i)-1+H(a+i)-H(a). \tag{6}
$$
By (4), $H(i-1)\le rH(T)/H(e)$. Thus (2) gives (5). Since products span each graded piece, $H(a+i)\le H(a+1)H(i-1)$, proving that (1) implies (2).

## From strata to mixed degrees

For fixed $T$ the finitely many rank strata above control every active degree at once. Write $cH(T)$ for a nonzero stratum's affine dimension. Its projectivization has dimension $cH(T)-1$ by conicality. On that stratum (5) implies rank at least $cH(T-e_j)$ for each active $e_j$. For fixed projective $\lambda$, asking that it annihilate every $f_jA_{T-e_j}$ imposes that many independent linear conditions on each $f_j$, in separate coefficient spaces. Thus the incidence dimension is at most
$$
P-1+c\left(H(T)-\sum_j H(T-e_j)\right),
$$
where $P$ denotes total parameter dimension. If the sum is at least $H(T)$, a general tuple has no such projective functional. Otherwise $c\le1$ and the fiber dimension theorem bound the generic projective annihilator dimension by $H(T)-\sum_jH(T-e_j)-1$, giving injectivity. This proves maximal rank in these degrees.

For $T\ge\sigma-1$ maximal rank follows from [Proposition 3 of the companion proof](Points.md), independently of (1) or (2). These are finitely many open tests since for a nonempty list a single form nonzero at every point fills all degrees from $\min_j e_j+\sigma$ onward. The empty list is immediate. When there are at least two extras with smallest degrees $e_1,e_2$, we have $e_1+e_2\ge\sigma+1$, so $H(e_1-1)+H(e_2-1)\ge N$. The quotient vanishes by degree $e_1+e_2-1$, before any pair term from the extras. Maximal rank therefore gives the stated truncation, also immediate with only one extra. All open tests descend to general tuples over any infinite ground field. This proves Theorem 1.

## A second dimension estimate for quadrics

Now $d_i=2$ for every $i$, so $\sigma=m$, $H(j)=\sum_{k\le j}\binom mk$ and $N=2^m$. Assume $2D\ge m+1$ so that $H(e)\ge N/2$. For $t\ge1$ put
$$
L(m,t,T,r)=r+\sum_{k=t+1}^T\binom mk
 \min\left(1,\left(\frac{r}{\binom mt}\right)^{k/t}\right).
$$
We claim the stratum dimension is at most
$$
4t(m+1)r^2+L(m,t,T,r). \tag{7}
$$

First, for any codimension-$r$ subspace $W\subset A_t$ the product $WA_{T-t}$ has codimension at most $L(m,t,T,r)$ in $A_T$. As for (3), specialize to the monomial sequence and consider leading monomials. A degree-$j$ standard monomial corresponds to a subset $X\subseteq\{1,\ldots,m\}$ of size at most $j$ by filling the rest of its degree with $z$. If $|X|\le t$ and its degree-$T$ monomial is missed by the upper shadow, its degree-$t$ monomial must be one of the $r$ missing pivots. For $k=|X|>t$ every $t$-subset of $X$ must be a missing pivot.

We record the subset estimate used here. If a family $\mathcal F$ of $k$-subsets has all its $t$-subsets in a family of size at most $r$, then
$$
|\mathcal F|/\binom mk\le (r/\binom mt)^{k/t}.
$$
For a nonempty family take a uniform member in uniformly random order $X_1,\ldots,X_k$. Write $s_j$ for the conditional entropy of $X_j$ given its predecessors, in bits. The numbers $\log_2(m-j+1)-s_j$ are nondecreasing. Indeed after any prefix of length $j-1$ the next two entries are exchangeable with common distribution $p$ on at most $m-j+1$ symbols. Their joint law avoids the diagonal, which has mass $\sum p_i^2\ge1/(m-j+1)$ under the product law. Its relative entropy from the product law is therefore at least $\log_2((m-j+1)/(m-j))$ by conditioning the product on the off-diagonal and using nonnegativity of relative entropy. Averaging gives this lower bound for $s_j-s_{j+1}$ by the conditional mutual information identity. The sum of the first $k$ deficits equals $\log_2(\binom mk/|\mathcal F|)$ by the entropy chain rule. The sum of the first $t$ is at least $\log_2(\binom mt/r)$ since there are at most $r\,t!$ ordered prefixes. Comparing the two averages proves the estimate. Summing over $k$ proves the product bound.

To prove (7), parameterize the successive kernels $K_0,\ldots,K_t$. The initial kernel is zero. Given the preceding kernels, $K_i$ must contain $A_1K_{i-1}$. The quotient by this product has dimension at most $(m+1)r_{i-1}$ since it is spanned by products with representatives of $A_{i-1}/K_{i-1}$. Choosing a subspace of codimension $r_i$ in that quotient costs at most $(m+1)r_i r_{i-1}$ dimensions by the Grassmannian dimension formula. This is at most $4(m+1)r^2$ by (4). These fiber bounds apply successively, stratifying by product dimensions if necessary. Once $K_t$ is fixed, $\lambda$ belongs to the annihilator of $K_tA_{T-t}$, of dimension at most $L(m,t,T,r)$. This proves (7).

## Proof of Theorem 2

Since $B_*\le1/2$ by taking $u=1/2$, the condition $2D\ge m+1$ holds for all sufficiently large $m$. If (5) fails for arbitrarily large $m$, choose a sequence of such failures. As before we need only consider $1\le t$, $a\ge1$, $t+a\le m-1-D$. Pass to a subsequence with
$$
t/m\to u,\qquad a/m\to v,\qquad m^{-1}\log_2 r\to x.
$$
Thus $u+v\le B<1/2$. Stirling's formula gives $m^{-1}\log_2 H(j)\to h(w)$ for $j/m\to w\in[0,1/2]$. Above the midpoint the limit is one. In particular $0\le x\le h(u)$, and the exponent of the proposed bound (5) is $x+y$ where $y=1-h(u)>0$. All exponents below refer to base-two logarithms divided by $m$.

Since $i\le t$, the estimate (6) has upper exponent at most $h(u+v)<1$. This rules out $x=h(u)$, so $u>0$ and $x<h(u)$. Put $\Delta=h(u)-x>0$. The upper exponent of $L(m,t,T,r)$ is at most
$$
\max\left\{x,\ \max_{u\le w\le1}\left[h(w)-\frac{w}{u}\Delta\right]\right\}<1-\Delta=x+y.
$$
Indeed there are at most $m+1$ terms, and taking a convergent subsequence of maximizing indices divided by $m$ gives the displayed upper estimate. Equality with $1-\Delta$ in the inner maximum would require $w=u$ and $h(w)=1$, impossible since $u<1/2$. Thus (7) rules out $x<y$.

We now have $y\le x<h(u)$, so $I(1/2)<u<1/2$. By (4), $H(i-1)\le2r$. Passing to a further subsequence on which $i/m$ converges, its limit is at most $I(x)$. Estimate (6) therefore has upper exponent at most $h(v+I(x))$, since $I(x)\le u$. For fixed $v\ge0$, the function $h(v+I(s))-s$ is nonincreasing where $v+I(s)\le1/2$, by concavity of $h$. But
$$
v\le B-u<I(2y)-I(y)
$$
by the definition of $B_*$. Consequently
$$
h(v+I(x))-x\le h(v+I(y))-y<y .
$$
This last contradiction proves (5) for all sufficiently large $m$. The argument bounds every individual rank stratum independently of the number of other degrees, so the threshold on $m$ is uniform in the list. All estimates were characteristic independent. The mixed incidence argument completes the proof.

## Context

The normalized matching property of products of chains and shadow inequalities are classical. The subset bound used above is a density consequence of the Kruskal–Katona theorem, with a direct entropy proof included. The method combines these inequalities with uniform position and simultaneous kernel constraints. For the geometric ingredient and references concerning degree restrictions in Fröberg's conjecture see [Generic forms after a complete intersection of points](Points.md). These results cover a range of mixed degrees and leave unrestricted degree lists open.