# Optimal Gaussian mixtures for derivative information

For an integer $d\ge1$ and probability measure $\nu$ on $[0,B]$ put $g=\varphi*\nu$ with $\varphi$ the standard normal density. Minimize

$$
 A_d(B,1)=\min_\nu \mathcal I_d(g),\qquad
 \mathcal I_d(g)=\int_{\mathbb R}\frac{(g^{(d)})^2}{g}.
$$

These are the constants in the [square-root scale theorem](GaussianMoments.md) for $d\ge3$. Changing variables gives $A_d(\beta,V)=V^{-d}A_d(\beta/\sqrt V,1)$. For background on the first-order problem and support bounds see [Barletta and Dytso](https://arxiv.org/abs/2610.21726). We give a proof for all derivative orders.

**Theorem.** For every $B>0$ there is a unique minimizing mixing measure. It is symmetric about $B/2$, has finite support and charges both ends. For sufficiently small positive $B$ it puts mass one half at each end. For large $B$ its number $m$ of atoms satisfies

$$
 c_d B\sqrt{\log B}\le m\le C_d B^2 .
$$

The minimum is strictly decreasing in $B$, and $B^{2d} A_d(B,1)\to J_d$ as $B\to\infty$, where $J_d$ is the unsmoothed [interval constant](InformationMoments.md).

## A contact condition

Write $P=\varphi^{(d)}/\varphi$, a polynomial of degree $d$ with leading coefficient $(-1)^d$. Let $r=g^{(d)}/g$. At every $x$, $r(x)$ is a weighted average of $P(x-t)$ with $0\le t\le B$. In particular $|r(x)|\le C_d(1+|x|+B)^d$. Existence follows by compactness and the integrable Gaussian envelope for the energy on bounded shift intervals.

For a candidate measure put

$$
 H(z)=\int_\mathbb R
 (2r(x)P(x-z)-r(x)^2)\varphi(x-z)\,dx .
$$

This is entire by domination on compact sets. A necessary and sufficient condition for minimality is

$$
 H(t)\ge\mathcal I_d(g)\quad (0\le t\le B).
$$

Indeed perturb toward a point mass at $t$. The right derivative of the energy is $H(t)-\mathcal I_d(g)$ by the quotient rule. Differentiation under the integral is justified by the polynomial bound on the scores of all mixtures and Gaussian tails. Conversely for any other mixing law $\rho$ in the interval, completing a square gives

$$
 \mathcal I_d(\varphi*\rho)\ge \int H\,d\rho,
$$

with equality exactly when the scores coincide everywhere. Also $\int H\,d\nu=\mathcal I_d(g)$, so at a minimum the entire support is in the equality set.

For fixed $B$, $H(t)/t^{2d}\to-1$ as $t\to+\infty$, by putting $x=t+y$ and using the polynomial average formula and Gaussian domination. Thus the equality set in the compact interval is finite.

## Uniqueness

Two optimizers must have the same score, by the contact inequality and equality criterion. If they are discrete laws $\rho,\nu$, clearing denominators in the score identity and removing the common Gaussian factor yields

$$
 \sum_{a,b}\rho_a\nu_b e^{-(a^2+b^2)/2}
 e^{(a+b)x}\big(P(x-a)-P(x-b)\big)=0
$$

over their respective atoms. The largest exponent comes from the two largest atoms alone. Its polynomial must vanish by dividing out that exponential and sending $x$ to infinity. Since $P$ is nonconstant the two largest atoms coincide. Subtract a multiple of $\nu$ from $\rho$ cancelling this last atom. The same identity holds with the signed difference in place of $\rho$. Any remaining largest atom would again have to coincide with the one just removed. Thus the measures are proportional and hence equal. Reflection gives symmetry.

If a minimizer failed to charge an endpoint, it could be translated a small distance while staying in the interval, contradicting uniqueness. The same argument shows strict decrease on enlarging the interval, since otherwise both the old law and a translate would minimize there.

## Two atoms at small widths

As $B\downarrow0$ the score tends pointwise to $P$ for every sequence of candidate measures. The contact functions converge locally uniformly in the complex plane to

$$
 H_0(t)=\mathbb E\big[2P(Y+t)P(Y)-P(Y+t)^2\big]
       =\mathbb E P(Y)^2-\mathbb E(P(Y+t)-P(Y))^2
$$

on the real line, with $Y$ standard normal. The complex convergence follows in the original integral by domination uniformly on compact sets. Consequently second derivatives converge locally uniformly as well. Since $H_0''(0)=-2\mathbb E P'(Y)^2<0$, for all sufficiently small widths the contact function is strictly concave on the entire interval. Its minimum is then reached only at the ends. Symmetry and the endpoint requirement prove the assertion.

## Counting contact points

There is a constant $K_d>2$ such that $H(T)\le -T^{2d}/2$ at $T=K_d(1+B)$ for all $B$. In fact, using the polynomial average description at $x=T+y$ gives

$$
 |r(T+y)-(-1)^d T^d|
 \le C_d (1+B+|y|)(T+B+|y|+1)^{d-1}.
$$

In Gaussian square norm in $y$, the right side is at most $C'_d T^d/K_d$. The cross term with $P(y)$ is $O_d(T^d)$. Choosing $K_d$ large proves the estimate.

For $|z-T|\le4T$ the absolute value of $\varphi(x-z)$ is $e^{(\operatorname{Im}z)^2/2}\varphi(x-\operatorname{Re}z)$. Integrating the polynomial bound yields

$$
 |H(z)-\mathcal I_d(g)|\le C_d(1+T)^{2d}e^{8T^2},
$$

using also $\mathcal I_d(g)\le\mathbb E P(Y)^2$ by the mixture inequality. Jensen's formula on a circle with radius between $3T$ and $4T$ avoiding zeros now bounds the number of zeros within $2T$ of $T$ by $O_d(T^2)$. Indeed each such zero contributes at least $\log(3/2)$, and at the center the modulus is at least $T^{2d}/2$. This covers $[0,B]$.

## The large-width limit and lower support bound

Take any admissible smooth interval density of the moment law, dilate to $[0,B]$ and convolve with $\varphi$. Convolution cannot raise the derivative energy, by the pointwise weighted Cauchy–Schwarz inequality applied to the translated densities and their derivatives. Thus $A_d(B,1)\le B^{-2d}J_d$. Conversely scale minimizing laws back to the unit interval. Along any weakly convergent subsequence their Gaussian convolutions in this scale have the same weak limit, since the added variance is $1/B^2$. The dual derivative inequality for smooth compactly supported tests passes to this weak limit with constant at most the lower limit of the rescaled energies, by taking a further subsequence. The dual formula for $J_d$ proves the limit.

Finally let $\widehat\nu(t)=\int e^{itx}\,d\nu(x)$. Since $\|g^{(d)}\|_1\le\sqrt{\mathcal I_d(g)}$, the Fourier transform gives

$$
 |\widehat\nu(t)|^2\le \min(1,J_d B^{-2d}|t|^{-2d}e^{t^2}).
$$

For $B$ large set $R=\sqrt{\log B}$. Integrating on $[-R,R]$ gives $O_d(1/B)$. Use the trivial bound up to $1/B$, the power bound with $e^{t^2}\le e$ up to one, and $e^{t^2}\le B$ beyond one, where the integral of $t^{-2d}$ is bounded.

On the other hand

$$
 \int_{-R}^R(1-|t|/R)|\widehat\nu(t)|^2\,dt
 \ \ge\ R\sum_a \nu_a^2\ \ge\ R/m.
$$

Indeed the triangular weight has Fourier transform $R(\sin(Rx/2)/(Rx/2))^2$, so all off-diagonal terms are nonnegative. This proves the lower bound. $\square$

For the original power problem at fixed positive $\beta$, every asymptotically optimal auxiliary sequence has its scaled log laws converging to the unique mixing measure, by the lower bound there. These atoms describe limiting logarithmic scales. They do not prescribe repeated exactly equal entries within a finite auxiliary.
