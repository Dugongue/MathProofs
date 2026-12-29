# Periodicity of translation sets and spectra for finite-measure sets on the line

**Theorem.** Let $\Omega\subset\mathbf R$ be measurable with $0<|\Omega|<\infty$. Each of the following sets $\Lambda$ is periodic.

1. A translation set for a tiling by $\Omega$ of multiplicity one almost everywhere.
2. A spectrum of $\Omega$, meaning that $|\Omega|^{-1/2}e^{2\pi i\lambda x}$ for $\lambda\in\Lambda$ form an orthonormal basis of $L^2(\Omega)$.

For $|\Omega|=1$ there is an integer period $m>0$ with exactly $m$ representatives modulo $m$. No boundedness of $\Omega$ or finite local complexity of $\Lambda$ is assumed.

The tiling assertion gives a negative answer to the level-one indicator question in [Kolountzakis and Lev, §6.2](https://arxiv.org/pdf/2009.09410#page=21). Higher multiplicities and general functions are outside the assertion. This addresses the unbounded case of [ProofAtlas 471](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). Periodicity by itself does not establish the spectral-set conjecture. See [Lagarias and Wang on tilings](https://www.math.hkust.edu.hk/~yangwang/Reprints/tiling-1d-inv.pdf), [Iosevich and Kolountzakis on spectra](https://arxiv.org/abs/1108.5689), and [Kolountzakis and Lev on function tilings](https://arxiv.org/abs/1505.06833). The latter give periodicity under finite local complexity and show why one cannot freely extend it to general positive integrable functions.

We construct rapidly decaying functions interpolating single sites, with Fourier support compactly contained in the open set where a tiling equation can be inverted. Integration over displacements between nearby configurations removes the linear term at every site except the chosen one. A small enlargement of the Fourier support turns the resulting quadratic estimate into exponential decay.

## 1. A common Fourier equation

Scale to $|\Omega|=1$, rescaling the translation set directly or the spectrum inversely. Write
$$
 \widehat u(\xi)=\int_{\mathbf R}u(x)e^{-2\pi i x\xi}\,dx,\qquad
 \delta_\Lambda=\sum_{\lambda\in\Lambda}\delta_\lambda .
$$
Take $f=\mathbf1_\Omega*\mathbf1_{-\Omega}$ for a tiling and $f=|\widehat{\mathbf1_\Omega}|^2$ for a spectrum. In either case $f$ is even, nonnegative, continuous and integrable, $f(0)=\int f=1$, and
$$
 f*\delta_\Lambda=1 .
 \tag{1}
$$
For a tiling this follows by convolving with $\mathbf1_{-\Omega}$ and using Tonelli, and for a spectrum by Parseval applied to $e^{2\pi i t x}$ on $\Omega$ for every $t$. The sites have positive separation since $f$ is positive near zero and vanishes at nonzero differences.

Let $S=\{\xi:\widehat f(\xi)>0\}$, a symmetric open neighborhood of zero. The transform is $|\widehat{\mathbf1_\Omega}|^2$ in the first case and $\mathbf1_\Omega*\mathbf1_{-\Omega}$ in the second. If $g$ is Schwartz with Fourier support compact in $S$, there is $h\in L^1$ with $g=h*f$. Indeed fix $\xi_0\in S$, $c=\widehat f(\xi_0)$ and let $k_\eta(x)=\eta e^{2\pi i\xi_0x}k(\eta x)$ where $k$ is Schwartz and $\widehat k$ equals one near zero. Then $\|k_\eta*f-ck_\eta\|_1\to0$ as $\eta\downarrow0$ by translation continuity in $L^1$ and dominated convergence against $|f|$. The measure $c\delta_0+k_\eta*f-ck_\eta$ is invertible by geometric series for small $\eta$, and its Fourier transform equals $\widehat f$ near $\xi_0$. Use a finite smooth partition of unity on $\operatorname{supp}\widehat g$ subordinate to these neighborhoods, convolving each inverse transform with the corresponding inverse measure.

Consequently
$$
 g*\delta_\Lambda=\int g .
 \tag{2}
$$
Associativity is justified by the absolute convolution with $|h|*f$ using (1), and the left side is continuous by separation. Fix such a Schwartz $\psi\ge0$ of integral one by squaring the modulus of the inverse transform of a nonzero smooth function supported sufficiently close to zero and normalizing.

## 2. A compact family of configurations

Equation (2) gives bounded discrepancy
$$
 \left|\#(\Lambda\cap [u,v))-(v-u)\right|\le C .
$$
Indeed integrate $\psi*\delta_\Lambda=1$ over this interval and compare with the untranslated count. A shift by $t$ changes the count by at most $C'(1+|t|)$ by separation, integrable against $\psi$. Index the sites in increasing order by $i\in\mathbf Z$. Then $\lambda_i-i$ is bounded and so is
$$
 F_\Lambda(x)=i-x\qquad(\lambda_i\le x<\lambda_{i+1}).
$$
Its distributional derivative is $\delta_\Lambda-1$, so $F_\Lambda*\psi$ is constant. Translating all sites by $t$, keeping their indices, subtracts $t$ from this constant. Translate once to set it to zero.

Take the closure $\mathcal X$ of the bilateral shifts of $(\lambda_i-i)_{i\in\mathbf Z}$ in the product of copies of a fixed compact interval. Each $b\in\mathcal X$ represents the sites $\lambda_i=i+b_i$, with the same separation. Index shifts correspond to translations by integers and relabeling, preserving the normalization of $F$. This passes to the closure by dominated convergence, because these functions are uniformly bounded and converge pointwise off the limiting sites. Equation (2) passes to every member by rapid decay. Even (1) passes distributionally since for compactly supported smooth tests the tail is bounded by a constant times a tail integral of $f$ by separation. Furthermore in the tiling case the translates of $\Omega$ by the new sites remain pairwise disjoint up to null sets, and in the spectral case the new exponentials remain orthogonal, by continuity at each nonzero difference.

For two configurations let $D=F_\Lambda-F_{\Lambda'}$. For every Schwartz $g$ with Fourier support compact in $S$,
$$
 D*g=0 .
 \tag{3}
$$
Indeed its derivative is zero by (2). Convolution with $\psi$ shows the constant is zero by normalization. In particular $\widehat D$ vanishes on an open interval about zero. Writing $\lambda_i'=\lambda_i+\delta_i$, for any Schwartz function $h$ we have
$$
 \int D(t)h(t)\,dt=\sum_i\int_{\lambda_i}^{\lambda_i+\delta_i}h(t)\,dt .
 \tag{4}
$$
This follows from the difference of the two step counts, with oriented intervals. Overlap multiplicity is uniformly bounded by the displacement and separation bounds.

## 3. Interpolation inside the open set

We claim there is an even nonnegative $\rho\in C_c^\infty(S)$ with
$$
 \int \rho(\xi)|P(\xi)|^2\,d\xi\ge c\sum_i |a_i|^2,\qquad
 P(\xi)=\sum_i a_i e^{2\pi i\lambda_i\xi},
 \tag{5}
$$
for a fixed $c>0$, every member of $\mathcal X$ and all finitely supported complex coefficients.

**Spectra.** Choose a compact set $K$ of density points of $\Omega$ lying in $\Omega$ with $\kappa=|K|>1/2$. Then $K-K\subset S$, since small intervals of the same length around any two such points each have more than half their length in $\Omega$. Take $\rho$ majorizing $\mathbf1_K*\mathbf1_{-K}$. With this latter weight the Gram entries are $|\widehat{\mathbf1_K}(\lambda_i-\lambda_j)|^2$. Their row sums are at most $\kappa$ by Bessel applied on $\Omega$ to $\mathbf1_K(x)e^{2\pi i\lambda_i x}$. The diagonal is $\kappa^2$, so bounding the off-diagonal part by the row sums off the diagonal gives lower bound $2\kappa^2-\kappa>0$.

**Tilings.** Write $\|a\|^2=\sum|a_i|^2$. For every measurable $U\subset\Omega$, disjointness and Plancherel yield
$$
 \int |\widehat{\mathbf1_U}(\xi)|^2 |P(\xi)|^2\,d\xi=|U|\|a\|^2 .
$$
The signs in $P$ do not matter since reflected translation sets also give pairwise disjoint translates, by symmetry of the difference condition.

There is a uniform bound $\int_I |P|^2\le C\|a\|^2$ for unit intervals $I$. Majorize their indicators by translates of one smooth compactly supported function. Its rapidly decaying Fourier transform has uniformly bounded absolute row sums on the separated sites.

Choose a bounded measurable $K\subset\Omega$ with $|\Omega\setminus K|<1/16$. The sum over integer unit intervals of the suprema of $|\widehat{\mathbf1_K}|^2$ is finite, by the one-dimensional Sobolev inequality on each interval and Plancherel for $\mathbf1_K$ and $x\mathbf1_K$. The unit interval bound therefore makes the integral for $K$ outside a fixed large compact interval at most $\|a\|^2/16$. The part for $\Omega\setminus K$ obeys that bound even on the whole line. Thus the tail for $\Omega$ is at most $\|a\|^2/4$ by the squared triangle inequality. On the compact interval the region where $|\widehat{\mathbf1_\Omega}|^2<\eta$ contributes at most $\|a\|^2/4$ for small fixed $\eta>0$ by the same unit interval bound. On the remaining compact subset of $S$ choose $\rho$ at least one. This gives (5) since $|\widehat{\mathbf1_\Omega}|\le1$.

**Cardinal functions.** Put $G=\widehat\rho$. The matrix $M_{ji}=G(\lambda_j-\lambda_i)$ defines a uniformly bounded operator on $\ell^2(\mathbf Z)$ by rapid decay, and (5) gives a uniformly bounded inverse. For every integer $r\ge0$,
$$
 |(M^{-1})_{ji}|\le C_r(1+|j-i|)^{-r}.
$$
Indeed conjugate $M$ by the diagonal unitary with entries $e^{ijt}$. This gives a smooth family in operator norm, since after any number of derivatives the entries still have summable uniform diagonal bounds. The inverse family is smooth with uniformly bounded derivatives of each order by the inverse differentiation rule. Its entries are $e^{i(j-i)t}(M^{-1})_{ji}$, proving the estimate.

Therefore
$$
 h_i(x)=\sum_j (M^{-1})_{ji}G(x-\lambda_j)
$$
is Schwartz, has Fourier support in $\operatorname{supp}\rho$, and satisfies $h_i(\lambda_j)=\mathbf1_{i=j}$. For all $r,s\ge0$ integral we have uniformly
$$
 |h_i^{(s)}(x)|\le C_{r,s}(1+|x-\lambda_i|)^{-r}.
 \tag{6}
$$
This follows by summing the two rapidly decreasing bounds and using the uniform bound on $\lambda_j-j$.

## 4. Rigidity from a nearby right half

Suppose two members satisfy $|\delta_i|\le\epsilon$ for every $i\ge0$, with $\epsilon>0$ to be chosen. Write $r_n=\sup_{i\ge n}|\delta_i|$. We prove that for constants independent of the pair,
$$
 r_n\le C_1 r_{\lfloor 3n/4\rfloor}^2+C_2 e^{-c_2 n}
 \qquad(n\ \text{sufficiently large}).
 \tag{7}
$$

Choose an even nonnegative smooth probability density supported in $[-\eta,\eta]$ with $\eta$ so small that $\operatorname{supp}\rho+[-2\eta,2\eta]\subset S$, and write $w$ for its Fourier transform. Thus $w(0)=1$, $|w|\le1$, and $\sup_{|x|\ge1/8}|w(x)|<1$ by strictness of the triangle inequality away from zero and decay. For large integers $i$ use
$$
 H_i(t)=h_i(t)w((t-\lambda_i)/i)^{2i}.
$$
It retains the interpolation values, is Schwartz with Fourier support compact in $S$ by convolution, and still satisfies (6) at derivative orders zero and one, since $2i/i$ is bounded. By (3), including reflection since $S$ is symmetric, its integral against $D$ vanishes.

In (4) the term of index $i$ is $\delta_i+O(\delta_i^2)$ by the derivative bound. Every other term of index $j\ge\lfloor3i/4\rfloor$ is
$$
 O\big((1+|i-j|)^{-2}\delta_j^2\big)
$$
by the zero at $\lambda_j$, using the uniform bounds on all displacements from the integer labels. For earlier indices all points in the oriented intervals are at distance at least $i/8$ from $\lambda_i$ for large $i$. The power of $w$ is then exponentially small in $i$. The integrals of $|h_i|$ over all these intervals have bounded sum by (6) and bounded overlap. Taking the supremum over $i\ge n$ proves (7).

Choose $\epsilon<1/(2C_1)$. Taking limits in (7) first gives $r_n\to0$. For clarity this improves to $r_n=O(e^{-\beta n})$ for some $\beta>0$. Choose $A>0$ with $C_1 A<1/4$ and take $N$ large with $r_N<A/2$ and $C_2 e^{-c_2 n/2}\le A/2$ for $n\ge N$. For small $0<\beta\le c_2/2$ we have $r_n\le A e^{-\beta n}$ on $[N,2N]$. Induct for $n>2N$ by (7), using $2\lfloor3n/4\rfloor\ge n$ and $\lfloor3n/4\rfloor\ge N$.

Consequently $D$ is bounded and $\int_0^\infty e^{c t}|D(t)|\,dt<\infty$ for some $c>0$ by (4)'s interval description. We give the one-sided Fourier uniqueness argument. The function
$$
 L(z)=\int_{\mathbf R}\frac{D(t)}{1+t^2}e^{-2\pi i zt}\,dt
$$
is holomorphic for $0<\Im z<c/(2\pi)$ and continuous up to the real axis. On the open interval where $\widehat D=0$, its boundary values satisfy $L''=4\pi^2 L$ distributionally, hence are a linear combination of $e^{2\pi x},e^{-2\pi x}$. Subtract the corresponding entire function. The difference has zero boundary values on this interval, so extends by Schwarz reflection and vanishes identically by analytic uniqueness. On the full real line $L$ tends to zero at both ends, forcing both coefficients to be zero. Fourier uniqueness gives $D=0$ almost everywhere. The indexed sites agree, since their step counts agree. This proves the claimed rigidity.

## 5. Finiteness of the configurations

Section 4 says that two distinct sequences of $\mathcal X$ differ by more than $\epsilon$ in some nonnegative coordinate. We include the compactness argument for this form of positive expansivity.

There is a fixed $N$ such that closeness within $\epsilon$ on coordinates $0,\ldots,N$ implies closeness within $\epsilon$ at $-1$. Otherwise a limiting pair would agree by Section 4 but differ by at least $\epsilon$ at $-1$. By shift invariance we can propagate this implication backwards from any block of length $N+1$.

For any finite collection of distinct members take $T$ large enough that each pair differs by more than $\epsilon$ somewhere in $[0,T]$. Then each pair must differ by more than $\epsilon$ somewhere in $[T,T+N]$ by backward propagation. These blocks belong to a fixed compact cube, so the size of the collection is bounded independently of $T$. This proves that $\mathcal X$ is finite.

The bilateral shift permutes this finite set. In particular for some positive integer $m$ we have $\lambda_{i+m}=\lambda_i+m$ for the original sequence. This proves both assertions.

For spectra the result also yields rationality in the usual normalization. If $|\Omega|=1$ and $0$ belongs to the spectrum, write it as $\{\lambda_1,\ldots,\lambda_m\}+m\mathbf Z$ with $\lambda_1=0$. For almost every $x\in[0,1/m)$ the set $\{a\in\mathbf Z:x+a/m\in\Omega\}$ has $m$ elements by orthogonality at multiples of $m$ and Fourier uniqueness. The other frequency differences yield the finite orthogonality relations on the same fibres for phases $e^{2\pi i\lambda_j/m}$, again by Fourier uniqueness applied to integrable periodizations. The finite theorem of [Fu and Song](https://arxiv.org/abs/2607.19858) makes all these phases roots of unity, hence all frequencies rational.

