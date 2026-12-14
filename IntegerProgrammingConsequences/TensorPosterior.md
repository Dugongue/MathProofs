# The full Gaussian posterior after reduction modulo a tensor lattice

Observing a Gaussian modulo a lattice leaves a discrete posterior. Nevertheless, for tensor powers this entire posterior admits a coupling to a Gaussian on a particular affine subspace. The approximation error has an exponential moment bound, and the mean squared transport cost has a sharp order even after allowing perturbations of the prior.

## 1. A nonasymptotic posterior theorem

Let $D$ be any rank-$N$ Euclidean lattice and write $a_i$ for the logarithms of the normalized covolumes of its Harder–Narasimhan blocks, repeated by rank. Let $U$ be the primitive initial member comprising the blocks with $a_i<a$, and let $P$ be orthogonal projection onto its span. Set

$$
t=e^a,\qquad Y=\frac{X}{\sqrt{2\pi}\,t}\pmod{D^*},\qquad
\Psi=\sum_{i=1}^N e^{-|a_i-a|}.
$$

Let $H(Y)$ be the shortest lift of the projected observation in source units. Thus it is a shortest vector in the coset $PX+\sqrt{2\pi}\,tU^*$. Use a fixed measurable tie rule. This is observable because projection of $D^*$ onto the span of $U$ gives $U^*$. Denote standard Gaussian measure on $\ker P$ by $\gamma_\perp$. All constants below are absolute.

**Theorem 1.** If $X$ is standard Gaussian, there is a coupling with $Z\sim\gamma_\perp$ independent of $(Y,PX)$ such that

$$
\mathbb E\exp\!\left(c\|X-H(Y)-Z\|^2\right)\le \exp(C\Psi).
\tag{1}
$$

More generally take a joint distribution $\mathcal P$ of $X$ and additional information $B$ in a standard Borel space. Write

$$
\Delta=D_{\rm KL}(\mathcal P_X\|\gamma_N)+I_{\mathcal P}(X;B)<\infty .
$$

Then for quadratic Wasserstein distance,

$$
\mathbb E_{\mathcal P}
W_2^2\!\left(\mathcal L_{\mathcal P}(X\mid Y,B),\,H(Y)+\gamma_\perp\right)
\le C(\Psi+\Delta).
\tag{2}
$$

Here $H(Y)+\gamma_\perp$ denotes translation of the Gaussian by $H(Y)$. In the standard Gaussian case, Jensen applied conditionally in (1) gives the same exponential moment bound for the squared posterior Wasserstein distance given $Y$.

**Tensor specialization.** Take $D=L^{\otimes m}$ with the Hilbert tensor metric, $N=(\operatorname{rank}L)^m$, where the log block scales of $L$ have mean $\mu$ and positive standard deviation $\sigma$. Uniformly in $a$,

$$
\Psi=O_L(N/\sqrt m).
$$

At $a=m\mu+\sigma\sqrt m\,z$, the rank of $P$ divided by $N$ is $\Phi(z)+O_L(m^{-1/2})$, where $\Phi$ is the standard normal distribution function. Thus the posterior can be replaced in normalized mean squared transport by a Gaussian on the unrecovered coordinates translated by the observable first component, with error $O_L(m^{-1/2}+\Delta/N)$. For the Gaussian prior the probability that the squared transport cost exceeds any fixed positive multiple of $N$ decays exponentially in $N$. This deals with the full conditional distribution in the setting of [Gaussian compression with modulo side information](TensorCoding.md).

## 2. A Gaussian coupling estimate

We use the [Brownian drift representation of Gaussian transport](https://arxiv.org/abs/1006.3028). If $f$ is smooth, bounded above by $K$, bounded away from zero, has bounded first derivatives and integrates to one under $\gamma_d$, there is a coupling of $A\sim f\gamma_d$ and $G\sim\gamma_d$ with

$$
\mathbb E\exp(\|A-G\|^2/8)\le\sqrt K.
\tag{3}
$$

For a proof, tilt standard Brownian motion $B_s$ on $[0,1]$ by $f(B_1)$. Set $h(s,x)=\mathbb E f(x+\sqrt{1-s}\,G_0)$ with $G_0$ standard Gaussian. The density martingale is $h(s,B_s)$ and its logarithmic gradient $u_s=\nabla\log h(s,B_s)$ is bounded. By Itô's formula and Girsanov's theorem, under the tilted law $W_s=B_s-\int_0^s u_v\,dv$ is standard Brownian motion and

$$
\log f(B_1)=\int_0^1 u_s\cdot dW_s+\frac12 Q,\qquad
Q=\int_0^1\|u_s\|^2\,ds.
$$

The exponential martingale with integrand $-u_s/2$ gives

$$
\mathbb E e^{Q/8}
=\mathbb E\left[\sqrt{f(B_1)}
\exp\left(-\tfrac12\int_0^1u_s\cdot dW_s-Q/8\right)\right]\le\sqrt K.
$$

Take $A=B_1$, $G=W_1$ and use Cauchy–Schwarz. This proves (3). For covariance $\Sigma$ instead of the identity, a linear change of variables replaces $8$ by $8\|\Sigma\|_{\rm op}$. For smooth positive densities depending measurably on a parameter, the construction defines measurable coupling kernels by its explicit change of measure and path integral.

## 3. Smoothing only at the relevant block scales

Write $X_1=PX$, $V=(I-P)X$ and $S=D/U$ with its orthogonal quotient metric. Given $X_1$, observing $Y$ is equivalent to observing

$$
Y_2=\frac{V}{\sqrt{2\pi}\,t}\pmod{S^*},
$$

since $D^*\cap\ker P=S^*$. In the Gaussian case $V$ and $X_1$ are independent. Write $p$ for the density of $Y_2$ relative to Haar probability.

Use the orthogonal decomposition of $\ker P$ into the successive real block subspaces of the filtration of $S$. On a block of gap $g=a_i-a\ge0$, let $E$ act as multiplication by $e^{-g}$. Then $0<E\le I$ on this space and $\operatorname{tr} E\le\Psi$. Take an independent $G_0\sim\gamma_\perp$ and set

$$
W=V+E^{1/2}G_0,\qquad \Sigma=I+E,\qquad C_0=E(I+E)^{-1}.
$$

The conditional distribution of $V$ given $W$ is Gaussian with covariance $C_0$, by completing the square. The conditional density of $Y_2$ given $W$ is therefore a translate of a wrapped Gaussian whose Fourier coefficients before translation are $\exp(-\pi\langle v,C_0 v\rangle/t^2)$ for $v\in S$. Its maximum is

$$
K_0=\Theta_{C_0^{1/2}S/t}(1),\qquad
\Theta_\Gamma(b)=\sum_{v\in\Gamma}e^{-\pi\|v\|^2/b^2}.
$$

The needed estimates are

$$
\log K_0+\log\Theta_{tU^*}(\sqrt8)\le C\Psi .
\tag{4}
$$

Indeed the [local theta estimate](TensorTheta.md) bounds the log theta of a stable rank-$l$ lattice at width $u\le1$ by $Cl e^{-c/u^2}$ and at bounded $u\ge1$ by $O(l)$. This uses the [Letwin–Reis–Rothvoss logarithmic Sobolev inequality](https://arxiv.org/abs/2610.29238) and the [stable covering bound](https://hexagonmath.org/2612.01564v1). Along a primitive filtration theta is at most the product of the block theta functions, since the maximum of a translated Gaussian sum occurs at zero. The scaling on the real block subspaces preserves the filtration subspaces and scales the quotient metrics accordingly. Thus on gap $g$ the new normalized covolume in $C_0^{1/2}S/t$ is

$$
e^g\sqrt{e^{-g}/(1+e^{-g})}\ \ge\ e^{g/2}/\sqrt2 .
$$

The theta contribution in logarithms is at most $Cl e^{-g}$. In the reversed dual filtration of $tU^*$ the normalized covolumes are $e^{a-a_i}$ for $a_i<a$, and the same reasoning at width $\sqrt8$ proves (4).

## 4. Coupling the posterior

By Bayes' rule, conditional on $Y_2=y$, the density of $W$ with respect to its unconditioned Gaussian law of covariance $\Sigma$ is bounded by $K_0/p(y)$. The density ratio is smooth, positive, bounded away from zero with bounded derivatives for each fixed lattice and $y$, since it is a translated positive heat kernel evaluated at an affine image of $W$, divided by $p(y)$. As $\|\Sigma\|_{\rm op}\le2$, (3) couples $W$ to $\Sigma^{1/2}Z$ with $Z$ standard on $\ker P$ given $y$ and

$$
\mathbb E\left[\exp(\|W-\Sigma^{1/2}Z\|^2/16)\mid Y_2=y\right]
\le\sqrt{K_0/p(y)}.
$$

Integrating gives at most $\sqrt{K_0}$ by Cauchy–Schwarz against Haar probability. Glue this coupling to the original law using the conditional kernel of $Z$ given $W,Y_2$. Since $X_1$ is independent of the original pair $(W,Y_2)$ and the kernel uses only that pair, $Z$ is independent of $(X_1,Y_2)$ and hence of $(X_1,Y)$.

Both $V-W$ and $(\Sigma^{1/2}-I)Z$ are centered Gaussians with covariance bounded by $E$. For either such vector $J$, $\log\mathbb E e^{\|J\|^2/8}\le C\operatorname{tr} E$ by diagonalizing its covariance. On the first component,

$$
\mathbb E\exp(\|X_1-H(Y)\|^2/16)\le\Theta_{tU^*}(\sqrt8).
$$

Indeed error $v\in\sqrt{2\pi}\,tU^*$ requires $\langle X_1,v\rangle\ge\|v\|^2/2$, of probability at most $e^{-\|v\|^2/8}$. Summing after weighting proves the bound. The total error is the sum of these four vector errors. Using $\|\sum_{j=1}^4 e_j\|^2\le4\sum_j\|e_j\|^2$, Hölder's inequality and (4) yields (1), for example with $c=1/256$. Zero-dimensional components may simply be omitted.

## 5. Arbitrary priors and the tensor rate

Adjoin an independent $B$ with law $\mathcal P_B$ to the Gaussian coupling and change measure by the density of $\mathcal P_{X,B}$ relative to $\gamma_N\otimes\mathcal P_B$. The divergence on the enlarged space is exactly $\Delta$. The entropy inequality and (1) bound the new mean squared error $\mathbb E\|X-H(Y)-Z\|^2$ by $C(\Psi+\Delta)$. This already gives a conditional transport bound to the translated **new** conditional law of $Z$.

In the reference law $Z$ is independent of $(Y,B)$. By data processing and the chain rule the expected divergence of its new conditional law from $\gamma_\perp$ is at most $\Delta$. The Gaussian transport inequality $W_2^2(\nu,\gamma_\perp)\le2D_{\rm KL}(\nu\|\gamma_\perp)$, also a consequence of the [Brownian drift formula](https://arxiv.org/abs/1006.3028), bounds the cost of this second change. The triangle inequality on each fiber, squared and averaged, proves (2).

For tensor powers the [Chen–Yuan tensor filtration theorem](https://arxiv.org/abs/2611.28474) identifies the empirical distribution of the $a_i$ with the $m$-fold convolution of the initial law. Berry–Esseen gives the asserted rank estimate and bounds the mass of every unit interval by $O_L(m^{-1/2})$, including endpoints. Summing the geometric tails proves the bound on $\Psi/N$.

The rate in (2) for the standard prior is sharp in general. Take $L=\mathbb Z\oplus e\mathbb Z$, $m$ even and $a=m/2$. There are $\binom m{m/2}$ orthogonal coordinates with block scale exactly $e^a$. They lie in $\ker P$. Conditional on $Y$, each such coordinate is supported on a translate of $\sqrt{2\pi}\mathbb Z$. The squared transport cost from a standard Gaussian to any measure on this translate is at least the expected squared distance of a standard Gaussian to the translate. This has positive minimum over translations by continuity, periodicity and positivity for every translation. Summing across these coordinates gives a lower bound of order $N/\sqrt m$ for every observation, as claimed.
