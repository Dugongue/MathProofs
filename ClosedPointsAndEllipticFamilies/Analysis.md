# What distant windows of Frobenius traces determine

## 1. Main results

Fix an elliptic curve $E/\mathbb Q$ of conductor $N$, and write $a_p=p+1-\#E(\mathbb F_p)$ at good primes. For a real, even window $w$, consider the trace sum
$$
 X_{E,w}(y)=\sum_{p\nmid N}\frac{a_p\log p}{p}\,w(\log p-y).
$$
An observation with window supported on $[-h,h]$ uses only primes in $[e^{y-h},e^{y+h}]$. Write $b_h=(2/h)\mathbf 1_{[-h/4,h/4]}$ and $w_h=b_h*b_h*b_h*b_h$. This nonnegative cubic spline integrates to one, vanishes outside $[-h,h]$ and is strictly positive in the interior.

**Theorem 1.** The following statements are equivalent.

1. All zeros of the completed $L$-function of $E$ have real part one in arithmetic normalization.
2. For some $h>0$, $X_{E,w_h}(y)$ is bounded below as $y\to\infty$.
3. For every $h>0$, $X_{E,w_h}(y)$ is bounded as $y\to\infty$.

Under these conditions let $B_E(h)=\liminf_{y\to\infty}X_{E,w_h}(y)$. For any $H>0$, the function $B_E$ on $0<h\le H$ determines exactly the following data in the sense of mutual determination.

* The conductor $N$.
* The Euler factors at all primes $p<e^H$, including the bad primes.

In fact one width below $\log 2$ and one suitably chosen additional width per prime of interest suffice. For every $h>0$,
$$
 \lim_{Y\to\infty}\frac1Y\int_0^Y X_{E,w_h}(y)\,dy
 =\frac12-\operatorname{ord}_{s=1}L(E,s).
 \tag{1}
$$
Consequently under the rank conjecture the mean at any single width determines the Mordell–Weil rank.

**Theorem 2.** Assume statement 1 for each curve under consideration. Take $g(u)=(2\pi)^{-1/2}e^{-u^2/2}$. On any nonempty open interval $I$, a single locally uniform subsequential limit of $t\mapsto X_{E,g}(y+t)$, as $y\to+\infty$, determines the rational isogeny class of $E$. Such limits always exist. The result still holds if the observation at $y+t$ is truncated to $|\log p-y-t|\le 2\sqrt{y+t}$.

In particular, given a finite set of pairwise nonisogenous curves and any infinite sequence of distinct offsets with a limit point inside $I$, there are a finite initial segment $t_1,\dots,t_d$, a number $\delta>0$ and a threshold $Y$ such that for distinct members $E,F$ and **independent** $y,z\ge Y$,
$$
 \max_{1\le j\le d}
 |X_{E,g}(y+t_j)-X_{F,g}(z+t_j)|\ge\delta .
 \tag{2}
$$
The same assertion holds for the truncated observations. This is a uniform separation result for a specified finite collection. It gives no effective bound on the sample count or the threshold.

The equivalence in Theorem 1 and its symmetric-power extension below use classical analytic properties of these $L$-functions. The universal applications are conditional on the following proposed theorems from OpenAI's 19 December 2026 release, family 386, revision `25d68c071b4859f800ddbe07a3d51f37830104d2`.

* [RH] *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, Theorems 1.1 and 1.2.
* [Rank] *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, Theorem 1.1.

Only [RH] is used for the universal assertions about the prime sums, their minima and the isogeny classes. Identifying the order in (1) with algebraic rank uses [Rank]. No leading-term formula is assumed. For context, [Fité and Guitart](https://arxiv.org/abs/1703.03182) relate central orders and Frobenius–Schur indicators to the convergence of Sato–Tate averages. Here we use simultaneous extrema of moving windows and the information retained by an arbitrary local limit of translates. We impose no independence or simplicity condition on the zeros.

## 2. Symmetric powers and the explicit formula

Use unitary normalization $L_m(s)=L(\operatorname{Sym}^m E,s+m/2)$, $m\ge1$, with completion
$$
 \Lambda_m(s)=N_m^{s/2}G_m(s)L_m(s).
$$
Here $N_m$ is the conductor and $G_m$ is the product of $\Gamma_{\mathbb C}(s+(m-2k)/2)$ over integers $0\le k<m/2$, with the additional factor $\Gamma_{\mathbb R}(s+\epsilon)$ for even $m$, where $\epsilon\in\{0,1\}$ is the parity of $m/2$. Use $\Gamma_{\mathbb C}(s)=2(2\pi)^{-s}\Gamma(s)$ and $\Gamma_{\mathbb R}(s)=\pi^{-s/2}\Gamma(s/2)$. Write
$$
 -L_m'/L_m(s)=\sum_{p,j\ge1} c_m(p,j)(\log p)p^{-js}
 \quad(\Re s>1)
$$
with $p$ ranging over primes. The coefficients are power sums of the local reciprocal roots, bounded in magnitude by $m+1$. At good primes they are $\chi_m(U_p^j)$, where $U_p$ has eigenvalues $e^{\pm i\theta_p}$ with $2\cos\theta_p=a_p/\sqrt p$ and $\chi_m$ is the character of the $m$-th symmetric power of the standard representation of $\mathrm{SU}(2)$.

We use the classical functional equation about $1/2$, reality, and entireness of order at most one after clearing simple poles at 0 and 1 when $e_m=1$. Here $e_m=1$ if $E$ has complex multiplication and $4\mid m$, and $e_m=0$ otherwise. In the non-CM case these analytic inputs follow from modularity and [Newton–Thorne, Theorem A](https://arxiv.org/abs/2009.07180). In the CM case induction from the CM character decomposes the symmetric power into pairs of opposite nonzero weights and, for even $m$, the quadratic CM character raised to $m/2$ on the middle line. Thus the factors are Hecke $L$-functions, with one zeta factor precisely when $e_m=1$. For local conventions see [RH], §1.1.

For a spline $w_h$ or the Gaussian $g$, put
$$
 P_{m,w}(y)=\sum_{p\nmid N}\frac{\log p}{\sqrt p}c_m(p,1)w(\log p-y)
 -e_m\int_{\mathbb R} e^{u/2}w(u-y)\,du.
 \tag{3}
$$
For $m=1$ this is $X_{E,w}$. Our Fourier transform is $\widehat f(t)=\int f(u)e^{itu}\,du$. Define
$$
 A_m(f)=\frac1\pi\int_{\mathbb R}\Re\frac{G'_m}{G_m}(1/2+it)\,\widehat f(t)\,dt,
 \qquad
 d_{p,j}=c_m(p,j)(\log p)p^{-j/2}.
$$
If all zeros of $\Lambda_m$ lie on $\Re s=1/2$, denote their ordinates by $\gamma$, repeated with multiplicity. Then for $f(u)=w(u-y)$,
$$
\begin{aligned}
 \sum_\gamma\widehat f(\gamma)
 &=e_m\int_{\mathbb R}(e^{u/2}+e^{-u/2})f(u)\,du
 +(\log N_m) f(0)+ A_m(f)\\
 &\quad-\sum_{p,j\ge1} d_{p,j}\{f(j\log p)+f(-j\log p)\}.
 \tag{4}
\end{aligned}
$$

For clarity, integrate $(\Lambda'_m/\Lambda_m)(s)\int f(u)e^{(s-1/2)u}\,du$ on a line $\Re s=c>1$ and subtract the integral on $1-c$, both oriented upwards and divided by $2\pi i$. The functional equation pairs the two integrals on the right line, replacing $f(u)$ by $f(u)+f(-u)$. Fourier inversion gives the prime terms. The conductor and gamma terms move to $1/2$ without crossing a gamma pole and give the displayed constants. Residues count zeros positively and poles negatively.

Here the transforms decay as $O((1+|t|)^{-4})$ or faster in every fixed horizontal strip of the Fourier variable. To justify the contour shift, order at most one gives $O_\eta(T^{1+\eta})$ zeros of modulus at most $T$ by Jensen's formula. In $[T,2T]$ choose a height at distance at least $T^{-1}$ from all ordinates, possible for large $T$ with $0<\eta<1$. The genus-one logarithmic derivative after clearing poles is $O_\eta(T^{2+\eta})$ on the horizontal segments. Indeed zeros of modulus at most $4T$ each contribute $O(T)$ there, and the tail is bounded by a constant times $T\sum_{|\rho|>4T}|\rho|^{-2}$. The same argument applies at negative heights. This proves (4) and absolute convergence of its zero sum.

For each fixed $m$ set
$$
 \nu_m=\begin{cases}
 (-1)^m,& E\text{ without CM},\\
 \big(\mathbf 1_{2\mid m}+(-1)^m(m+1)\big)/2,&E\text{ with CM}.
 \end{cases}
$$
This is the prime average of $c_m(p,2)$. Indeed Sato–Tate equidistribution averages $\chi_m(U^2)$ over $\mathrm{SU}(2)$ in the non-CM case and the normalizer of its diagonal circle in the CM case. In the first case integration of $\sum_{k=0}^m e^{2i(m-2k)\theta}$ against $2\sin^2\theta\,d\theta/\pi$ gives the stated sign. In the second case integration on the circle retains only the zero weight and every element of the other component squares to $-I$. See [Sutherland, *Sato–Tate distributions*](https://arxiv.org/abs/1604.01256).

Under the zero hypothesis for this $m$, (4) implies
$$
 P_{m,w}(y)=-\frac{\nu_m}{2}
 -\sum_\gamma\widehat w(\gamma)e^{i\gamma y}+o(1)
 \qquad (y\to+\infty).
 \tag{5}
$$
Indeed the conductor term vanishes in the limit and $A_m(f)\to0$ by the Riemann–Lebesgue lemma and Stirling's bound. The negative prime arguments tend to zero in total by support or Gaussian decay, as does the negative pole term. The terms with $j\ge3$ are absolutely summable before smoothing, and the finitely many bad primes contribute $o(1)$. For the squares, partial summation of $\sum_{p\le x,\ p\nmid N}c_m(p,2)\log p=\nu_m x+o(x)$ yields the limit $(\nu_m/2)\int w=\nu_m/2$ after $u=2\log x-y$. For the Gaussian, passage from compact intervals in $u$ follows because the absolute mass of the square terms on every unit $u$-interval is uniformly bounded by the Chebyshev estimate $\sum_{p\le X}\log p=O(X)$. This proves (5).

## 3. A one-sided criterion at a single scale

For every $m\ge1$, statements 1–3 of Theorem 1 hold with $P_{m,w_h}$ in place of $X_{E,w_h}$ and the critical line of $\Lambda_m$ at $1/2$. The forward direction follows from absolute convergence in (5). For the converse suppose $P_{m,w_h}$ is eventually bounded below. Its bilateral window transform is
$$
 W(z)=\int w_h(u)e^{zu}\,du
 =\left(\frac{\sinh(hz/4)}{hz/4}\right)^4 .
$$
This is strictly positive on the real axis and has no zeros in the open right half-plane.

Take the Laplace transform on $y\ge0$. For $\Re z>1/2$ absolute convergence gives
$$
 \int_0^\infty P_{m,w_h}(y)e^{-zy}\,dy
 =-W(z)\frac{L'_m}{L_m}(1/2+z)
 -\frac{e_mW(1/2)}{z-1/2}+D(z),
 \tag{6}
$$
where $D$ is holomorphic on $\Re z>0$. Extending the prime window integrals to negative $y$ affects only finitely many primes on a compact interval. The omitted bad primes and the terms of power at least two in the logarithmic derivative give absolutely convergent series on compact subsets of $\Re z>0$. The displayed polar correction cancels the only possible pole of $L_m$ in this region. The gamma factors are regular and nonzero there. Thus the only possible singularities of (6) in the open right half-plane come from zeros, with residue $-kW(z)$ at a zero of multiplicity $k$.

Add a constant to the continuous function $P_{m,w_h}$ to make it nonnegative everywhere on $[0,\infty)$. Its transform changes by a function holomorphic on $\Re z>0$. If the new transform had abscissa of convergence $\sigma>0$, it would be singular at the real point $\sigma$. In fact, regularity there would give a Taylor series about a real $b>\sigma$ close enough to $\sigma$ with radius greater than $b-\sigma$. Evaluating leftward, all terms are nonnegative moments divided by factorials, so monotone convergence would give convergence of the integral to the left of $\sigma$. But every possible real singularity in (6) is a simple pole of strictly negative residue, incompatible with nonnegativity as $z\downarrow\sigma$. Hence the transform is holomorphic on $\Re z>0$. As $W$ has no zero there, $\Lambda_m$ has no zero to the right of $1/2$. The functional equation proves the converse.

## 4. Simultaneous minima and the arithmetic they retain

For both windows $\widehat w(t)\ge0$ on $\mathbb R$. Equation (5) gives
$$
 \liminf_{y\to\infty}P_{m,w}(y)
 =-\frac{\nu_m}2-\sum_\gamma\widehat w(\gamma),
 \qquad
 \lim_{Y\to\infty}\frac1Y\int_0^Y P_{m,w}(y)\,dy
 =-\frac{\nu_m}2-\operatorname{ord}_{s=1/2}L_m(s).
 \tag{7}
$$
The mean follows by termwise averaging. For the minimum the lower bound follows from the triangle inequality. To see sharpness, enumerate the ordinates of all curves and powers considered, a countable set. From the sequence of phase vectors $(e^{in\gamma})_\gamma$, extract a coordinatewise convergent subsequence of integers $n_j$. Then $y_j=n_{2j}-n_j\to+\infty$ gives convergence of every phase to one. Absolute summability for each window proves simultaneous convergence to all the displayed minima along this same sequence, even for all widths at once. This also proves (1), since $\nu_1=-1$.

Apply (4) to the untranslated window. If $B_m(h)=\liminf_{y\to\infty}P_{m,w_h}(y)$, then
$$
 \begin{split}
 B_m(h)+\frac{\nu_m}2+A_m(w_h)
 +e_m\int (e^{u/2}+e^{-u/2})w_h(u)\,du
 =-(\log N_m)w_h(0)+2\sum_{p,j\ge1}d_{p,j}w_h(j\log p).
 \end{split}
 \tag{8}
$$
This identity converts minima arbitrarily far out in the primes into exact local data near the origin. For known CM status and fixed $m$, any $0<h\le\log 2$ determines the conductor since the sum vanishes and $w_h(0)>0$. List the prime powers $q=p^j<e^H$ in increasing order and choose, for each, a width strictly greater than $\log q$ and no larger than $H$ or the logarithm of the next prime power. Each new coefficient has a strictly positive multiplier, and all earlier coefficients are already known. The converse follows immediately from (8).

At $m=1$ the correction terms are independent of CM status. The prime coefficients are $d_{p,1}=a_p(\log p)/p$, with $a_p=0,1,-1$ at additive, split multiplicative and nonsplit multiplicative reduction, respectively. Once $N$ is known one knows whether the local polynomial is quadratic or of degree at most one. Thus the observation at a prime determines all its powers, and widths for higher powers can be omitted. A prime at exactly $e^H$ does not contribute because the spline vanishes at its endpoints. This proves Theorem 1.

## 5. Information in a single local limit

For $m=1$, write $k_\gamma$ for the multiplicity of a distinct ordinate $\gamma$. Equation (5) and compactness of the countable product of phase circles imply that every sequence of centers tending to infinity has a subsequence for which the profiles converge uniformly on compact real intervals to
$$
 D(t)=\frac12-\sum_{\gamma\ {\rm distinct}}
 k_\gamma e^{-\gamma^2/2}\omega_\gamma e^{i\gamma t},
 \qquad |\omega_\gamma|=1,\quad \omega_0=1.
 \tag{9}
$$
The error in (5) tends uniformly to zero under bounded shifts. The Gaussian series is absolutely and locally uniformly convergent on $\mathbb C$, by the zero count used in §2. Thus a restriction to any open real interval uniquely determines the entire function. This argument applies also to an initially given converging sequence on just that interval by passing to a further subsequence.

For each real $\lambda$, the absolute value of
$$
 \lim_{T\to\infty}\frac1{2T}\int_{-T}^T
 \left(D(t)-\frac12\right)e^{-i\lambda t}\,dt
$$
is $k_\lambda e^{-\lambda^2/2}$, interpreting absent frequencies as having multiplicity zero. This follows by absolute convergence and averaging the individual exponentials. In particular the loss of the phase vector loses no zero multiplicities. Formula (7) now recovers the spline minima for every width, and Theorem 1 recovers all Euler factors. Equality of the good factors implies rational isogeny by [Faltings's isogeny theorem](https://geodesic.mathdoc.fr/item/IM_1983__73_143051/). This proves the uniqueness assertion.

The moving truncation does not affect the limits. Put $s=y+t$ and group primes by unit intervals $[j,j+1)$ of $\log p$. Hasse's bound and the Chebyshev estimate give an absolute unsmoothed weight $O(e^{j/2})$ in each interval. For the omitted primes the contribution is bounded by a constant times
$$
 e^{s/2}\sum_{\substack{j\ge0\\ |j-s|\ge2\sqrt s-1}}
 \exp\!\left(\frac{|j-s|}{2}
 -\frac{(\max\{|j-s|-1,0\})^2}{2}\right)=o(1).
$$
The exponent including $s/2$ at the boundary is $-3s/2+O(\sqrt s)$, and the remaining tails decrease at least geometrically for large $s$.

Finally, if (2) failed, for each $n$ there would be distinct curves from the fixed set and centers at least $n$ giving discrepancies less than $1/n$ on the first $n$ offsets. Pass to a fixed pair of curves and then to simultaneous convergent phase subsequences. The two entire limits agree on a set with an accumulation point and are equal. The uniqueness just proved contradicts the choice of curves. The truncation estimate gives the same conclusion for the finite windows. This proves Theorem 2.

