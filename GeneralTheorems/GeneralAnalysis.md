# Phase moments, Hilbert space inequalities and minimal failures of curvature

Let $\mu$ be a probability law on the $n$-torus, let $H$ be product Haar measure, and let $v_i$ belong to a complex Hilbert space. Put

$$
 F_{\mu,p,v}(x)=\mathbb E_\mu\Big\|\sum_i x_i^{1/p}\xi_i v_i\Big\|^p,
 \qquad x\in[0,\infty)^n,\quad p>0.
$$

Write $F_{\mu,p}$ for $v_i=1$. The expected curvature means convexity below $2$ and concavity above $2$, with concavity as the convention at $2$. A minimal failure is a coordinate face lacking that curvature while every proper subface has it.

We prove three linked facts. Independent phases give the expected curvature for arbitrary Hilbert vectors. A single non-even exponent with complex scalar coefficients determines the entire law modulo common rotation. For real nonnegative amplitudes, every antichain of sets of size at least three can occur as the minimal failures at any fixed non-even $p>1$, even with arbitrarily many initial even moments held fixed. The last assertion admits a simultaneous version on intervals of exponents.

## 1. Independent phases and a directional identity

For $\varepsilon>0$ replace the power of the norm by $\phi(S)=(\varepsilon+\|S\|^2)^{p/2}$. On an interior line $x+th$ write

$$
 a_i=(x_i+th_i)^{1/p},\quad b_i=a_i',\quad
 S=\sum_i a_i\xi_i v_i,\quad B=\sum_i b_i\xi_i v_i,
 \quad T=\varepsilon+\|S\|^2.
$$

Then

$$
 \frac{d^2}{dt^2}\mathbb E_H\phi(S)
 =p(2-p)\mathbb E_H T^{(p-4)/2}
 \left(T\|B\|^2-|\langle S,B\rangle|^2+
 p(\operatorname{Im}\langle S,B\rangle)^2\right).
$$

Indeed, at each fixed $t$ rotate phase $i$ through angle $s b_i/a_i$. Haar invariance makes the expectation constant in $s$. Twice differentiating at $s=0$ yields

$$
 \mathbb E_H D^2\phi(S)[iB,iB]
 =\mathbb E_H D\phi(S)\left[\sum_i(b_i^2/a_i)\xi_i v_i\right].
$$

All differentials are real and the regularized integrands are smooth on compact parameter neighborhoods. Since $a_i''=(1-p)b_i^2/a_i$, the required second derivative is the expected Hessian on $B$ plus $1-p$ times that on $iB$. Substitution of

$$
 D^2\phi(S)[U,U]=p T^{(p-4)/2}
 \left(T\|U\|^2+(p-2)(\operatorname{Re}\langle S,U\rangle)^2\right)
$$

gives the formula. Cauchy–Schwarz gives the sign. Passing to the limit in the chord inequalities as $\varepsilon\downarrow0$ and then using continuity on the closed orthant proves the assertion. At $2$ the answer is $\sum_i x_i\|v_i\|^2$.

For complex scalar functions $f_i$ with finite $p$-moments on a probability space, write $r_i=(\int|f_i|^p)^{1/p}$. Absorb their arguments into the phases pointwise and apply Jensen to $(|f_i|^p)_i$. For $0<p\le2$ this gives

$$
 \mathbb E_H\int\Big\|\sum_i\xi_i f_i v_i\Big\|^p
 \ \ge\ \mathbb E_H\Big\|\sum_i\xi_i r_i v_i\Big\|^p,
$$

with the reverse inequality for $p\ge2$. Integrability follows from the finite sum bound by $\max(1,n^{p-1})\sum_i|f_i|^p\|v_i\|^p$. Taking all $v_i=1$ recovers the full complex Hanner inequality for many functions, including the range asked about by Jonathan Jenkins and Tomasz Tkocz in [Complex Hanner’s inequality for many functions](https://arxiv.org/abs/2207.09122).

There is also strict curvature between nonproportional endpoints after discarding zero vectors, for $p\ne2$. Work on the union of the endpoint supports. At an interior point some $b_i/a_i$ differ, since otherwise $h$ is proportional to the current point. If two such indices have nonorthogonal vectors, the Fourier coefficient of $\operatorname{Im}\langle S,B\rangle$ at their difference of phase frequencies is nonzero. If all such pairs are orthogonal, partition the sum into mutually orthogonal groups by the ratio. There exist phases where every group sum is nonzero, by independence and positive expected squared norms. Then $S,B$ are linearly independent. In either case the bracket at $\varepsilon=0$ is strictly positive on an open phase set where $S\ne0$. Shrinking to a compact subset of positive measure gives an absolute second derivative bounded below on a short interval uniformly for small $\varepsilon$, by continuity and the common sign. Integrating twice there gives a strict midpoint inequality in the limit. Equality on the original chord at any interior point would force affinity throughout, a contradiction.

## 2. Which frequencies does a moment see?

For an integer vector $k$ put $\widehat\mu(k)=\mathbb E_\mu\xi^k$. Call $k$ balanced if $\sum_i k_i=0$ and put $q(k)=\sum_i k_i^+$, where $k=k^+-k^-$ uses disjoint nonnegative parts. Two laws give the same $\mathbb E|\sum_i z_i\xi_i|^p$ for every complex $z$ precisely when their balanced coefficients agree

* at $q(k)\le m$ for $p=2m$ an even integer,
* at every $q(k)$ otherwise.

To see necessity fix $z_j=1$ and $\sum_{i\ne j}|z_i|<1$. Expand the two conjugate binomial factors of $|1+\sum_{i\ne j}z_i\xi_i/\xi_j|^{2\alpha}$, $\alpha=p/2$. The series converge absolutely and locally uniformly. For multi-indices $r,s$ off $j$, the coefficient of $z^r\bar z^s$ equals

$$
 \frac{(\alpha)_{\underline{|r|}}(\alpha)_{\underline{|s|}}}{r!s!}
 \widehat\mu(k),\qquad
 k_{-j}=r-s,\quad k_j=|s|-|r|,
$$

where the factorials in the numerator are falling and $|r|=\sum r_i$. These coefficients are unique by the invertible linear change from real and imaginary parts. Use $r=k^+_{-j},s=k^-_{-j}$. The prefactor never vanishes in the claimed ranges. Sufficiency at even orders follows by multinomial expansion. Otherwise the balanced coefficients determine the distribution of $(\xi_i/\xi_j)_{i\ne j}$ by density of trigonometric polynomials, and common rotation leaves every response invariant.

For nonnegative real amplitudes at order $2m$, let $B(a)=\sum_{|k_i|=a_i,\ \sum k_i=0}\widehat\mu(k)$, where $a$ is a nonnegative integer vector. The exact difference from Haar is

$$
 (m!)^2\sum_{a\ne0} B(a)
 \sum_{|\gamma|=m-|a|/2}
 \frac{z^{a+2\gamma}}{(a+\gamma)!\gamma!}.
$$

Indeed the two multinomial indices with difference $k$ are $k^++\gamma,k^-+\gamma$. Thus agreement through $2m$ is equivalent to vanishing of all groups with $0<|a|\le2m$, by induction in $m$ and comparison of the remaining distinct monomials at each step.

## 3. Prescribing all minimal failures

Fix a finite antichain $\mathcal A$ of subsets of $[n]$ of size at least three. Given any integer $L\ge1$, there is a smooth strictly positive density arbitrarily uniformly close to $1$ relative to $H$ with the following properties.

* All complex-amplitude even moments through $2L$ agree with Haar.
* Every marginal on a set containing no member of $\mathcal A$ is product Haar.
* The minimal failures are exactly $\mathcal A$ simultaneously for every $p$ in any one prescribed interval $(1,2)$ or $(2d,2d+2)$ with integer $d\ge1$.

For each $A$ choose distinct $i,j\in A$ and a charge $k$ supported exactly on $A$ with $k_j=-q$, all other entries there positive, $k_i=1$, and total sum zero. Choose $q\ge |A|-1$ larger than $L$. Form the density

$$
 1+\sum_{A\in\mathcal A} c_A\operatorname{Re}(\xi^{k(A)}),
 \qquad \sum_A |c_A|<1.
$$

The first two assertions follow from Section 2 and integration of nonconstant characters. On $A$ only its own perturbation survives. Put $z_j=1$, $z_i=u$, and all other amplitudes on $A$ equal to a small $r>0$. At $u=0$ the derivative of the moment in $u$ has expansion

$$
 c_A\frac{(p/2)_{\underline q}}{\prod_{h\ne j} k_h!}r^{q-1}
 +O(r^{q+1}).
$$

Indeed the independent term has no linear power. The frequencies $\pm k$ each contribute half the displayed leading term by the two binomial expansions, and extra matched powers increase degree by at least two. The falling factorial has constant nonzero sign throughout the chosen interval. Choose $c_A$ to make the derivative positive below $2$ and negative above $2$ for sufficiently small $r$, which may depend on $p$. In the coordinate $t=u^p$ the leading increment is then a nonzero multiple of $t^{1/p}$. Its chord slope from zero tends to positive infinity below $2$ and negative infinity above $2$, impossible for the respective expected curvatures. Section 1 handles every face containing no member, and failure passes to containing faces by restriction.

**Even orders.** At $p=2m$, $m\ge2$, the same conclusions hold with $L=m-1$ and $3\le |A|\le2m$. Split each set into two nonempty parts of size at most $m$, at least one of size at least two. Assign positive weights totaling $m$ in each part with one unit weight in the larger part, then negate the other part. Use these charges with $c_A<0$. On the corresponding face Section 2 gives just one correction

$$
 c_A\frac{(m!)^2}{\prod_h |k_h|!}\prod_{h\in A} x_h^{|k_h|/(2m)}.
$$

Set the unit-weight coordinate to $t$ and the others to one. Every varying Haar term has exponent at least $1/m$, so the negative infinite chord slope again proves failure. In particular this gives every $2m$-uniform antichain while fixing all $(2m-1)$-coordinate marginals.

**Pairs.** For completeness the exact two-coordinate criterion extends to all real $p>1$. Write $T=\operatorname{Re}(\xi_i\overline{\xi_j})$. Expected curvature holds exactly when $(p-2)\mathbb ET\ge0$ for $p\ne2$, and when $\mathbb ET\ge0$ at $2$ under our convention. Necessity follows from the leading coefficient $p\mathbb ET$ in the amplitude at zero. At $2$ the response is $x_i+x_j+2\sqrt{x_ix_j}\mathbb ET$. Otherwise put $A=1+u^2+2uT$ and $f(u)=\mathbb E A^{p/2}$. For $u>0$, $u\ne1$, differentiation gives

$$
 (p-1)f'-uf''=p\left[
 (p-2)u\mathbb E((1-T^2)A^{p/2-2})
 +(p-1)\mathbb E(T A^{p/2-1})\right].
$$

The left side has the opposite sign to the second derivative in $u^p$. The covariance of $T$ with $A^{p/2-1}$ has the sign of $p-2$ or is zero, by multiplying differences for independent copies and taking expectations. Thus both terms have the required weak sign. The first derivative is continuous across $u=1$ since $|\cdot|^p$ is continuously differentiable for $p>1$ with bounded derivative on compact sets. Homogeneity extends the slice to the two-variable perspective by weighting the convex combination by the second coordinates, and continuity includes the axes. Consequently fixing just the second moments excludes all pair failures throughout the stated range.