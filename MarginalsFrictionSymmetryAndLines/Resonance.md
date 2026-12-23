# One sine observable and infinitely many optimality reversals

Consider two independent unit-mass Langevin oscillators with natural frequencies $1,\omega$ and a common scalar friction $z>0$. Use the same bounded real analytic observable for every $\omega>0$,

$$
f(x_1,x_2)=\sin(x_1+x_2).
$$

It extends to an entire function of the complexified coordinates. Write $H_\omega(z)$ for half the stationary asymptotic variance. The dependence on $\omega$ creates a distinction between measure and category.

**Theorem 1.**

* For Lebesgue-almost every $\omega>0$ we have $H_\omega(z)\sim c_\omega z$ as $z\downarrow0$, with $0<c_\omega<\infty$.
* For a dense $G_\delta$ set of irrational $\omega>0$,
  $$
  \liminf_{z\downarrow0} H_\omega(z)=0,\qquad
  \limsup_{z\downarrow0} H_\omega(z)=\infty .
  $$
  There are infinitely many strict local minima and strict local maxima accumulating at zero, and no global minimum on $(0,\infty)$.
* For $\omega=p/q$ in lowest terms, the linear asymptotic holds if $p,q$ are both odd. If they have opposite parity, $H_\omega(z)\sim b_\omega/z$ with $b_\omega>0$, and a positive global minimizer exists.

More precisely, for any two fixed positive envelopes $L,U$ with $z/L(z)\to0$ and $zU(z)\to0$ at zero, the residual set can be chosen so the profile goes below $L$ and above $U$ arbitrarily close to zero. For example take $L(z)=z\log(1/z)$ and $U(z)=1/(z\log(1/z))$ near zero.

The phenomenon concerns a fixed two-dimensional Gaussian equilibrium once $\omega$ has been selected. It is distinct from prescribing infinitely many **global** minimizers with a countable family of oscillators in [the inverse theorem](InfiniteFriction.md).

## 1. Resonances of a general Gaussian observable

Take finitely many natural frequencies $\omega_i>0$, with stiffnesses $\omega_i^2$ in the equations

$$
dx_i=v_i\,dt,\qquad
dv_i=-\omega_i^2 x_i\,dt-zv_i\,dt+\sqrt{2z}\,dW_i .
$$

The $W_i$ are independent. Write $y_i=\omega_i x_i$, so $y_i,v_i$ are independent standard normals at equilibrium. Use the expansion $f=\sum_{\alpha\ne0}c_\alpha h_\alpha(y)$ of a nonzero centered real square-integrable observable in orthonormal probabilists' Hermite polynomials. Put $n=|\alpha|$ and

$$
K_\alpha=\{k\in\mathbb Z^d: |k_i|\le\alpha_i,\ k_i\equiv\alpha_i\pmod2\}.
$$

Call a mode resonant if $k\cdot\omega=0$ for some $k\in K_\alpha$, including $k=0$. Set $\delta_\alpha=\min_{k\in K_\alpha}|k\cdot\omega|$.

**Theorem 2.** For every such $f$,

$$
\lim_{z\downarrow0} z H_f(z)
=\sum_{\alpha\ne0} c_\alpha^2 \frac{2}{|\alpha|}
\sum_{\substack{k\in K_\alpha\\ k\cdot\omega=0}}
2^{-|\alpha|}\prod_i\binom{\alpha_i}{(\alpha_i+k_i)/2}. \tag{1}
$$

Any nonzero coefficient on a resonant mode therefore gives a positive optimal friction. In the absence of such coefficients, the sufficient condition

$$
\sum_{c_\alpha\ne0}c_\alpha^2\,|\alpha|\,\delta_\alpha^{-2}<\infty \tag{2}
$$

gives $H_f(z)\sim cz$ with $0<c<\infty$. If all frequencies are integer multiples of a common positive number, absence of resonance gives $H_f(z)\to0$ for **every** such $L^2$ observable without condition (2).

In particular in one dimension a nonzero centered square-integrable position observable has a positive minimizing friction if and only if its even part is nonzero. In several dimensions even an odd polynomial may have a positive minimizing friction, for example $h_2(y_1)h_1(y_2)$ at frequencies $1,2$. Compare [Chak, Kantas, Lelièvre and Pavliotis, Section 4.2](https://arxiv.org/pdf/2112.06844#page=15), including the one-dimensional odd-polynomial result.

## 2. Proof of the resonance criterion

We use the Hermite covariance and Stieltjes formulas of [Section 4 of the inverse theorem](InfiniteFriction.md). In particular $H_f=\sum c_\alpha^2 H_\alpha$, where for sufficiently small $z>0$,

$$
H_\alpha(z)=\int_0^\infty \prod_i r_i(t)^{\alpha_i}\,dt,\qquad
r_i(t)=e^{-zt/2}\left(\cos(\xi_i t)+\frac{z}{2\xi_i}\sin(\xi_i t)\right),
\qquad \xi_i=\sqrt{\omega_i^2-z^2/4}.
$$

For all $z>0$ the Stieltjes formula gives $0\le H_\alpha(z)\le z/(\sum_i\alpha_i\omega_i^2)+1/z$ by its mass bound. Expanding the trigonometric powers and integrating gives

$$
H_\alpha(z)=
\sum_{k\in K_\alpha}\frac{b_{\alpha,k}(z)}{nz/2-i k\cdot\xi},
$$

where $b_{\alpha,k}(0)$ is the binomial weight in (1) and

$$
\sum_k |b_{\alpha,k}(z)|
\le \prod_i(1+z^2/(4\xi_i^2))^{\alpha_i/2}
\le e^{C n z^2}.
$$

Indeed the two exponential coefficients for coordinate $i$ are $(1\mp iz/(2\xi_i))/2$. For each fixed $k$, $k\cdot\xi=k\cdot\omega+O_k(z^2)$. Multiplying by $z$ and taking the limit retains exactly the terms in (1). The Stieltjes bound allows passage through the sum over modes. A positive limit gives divergence at zero. At infinity the slope is positive, so continuity gives an attained minimum.

Suppose all nonzero coefficients avoid resonance. In standardized position and velocity variables the Hamiltonian generator is

$$
A=\sum_i\omega_i(v_i\partial_{y_i}-y_i\partial_{v_i}).
$$

Its flow rotates each plane. The orbit of $h_\alpha(y)$ therefore has temporal frequencies in $\{k\cdot\omega:k\in K_\alpha\}$ by the polynomial parity of each factor. These finitely many frequency components are mutually orthogonal after grouping equal frequencies, since the rotations act unitarily. They belong to the joint Hermite space of degree $\alpha_i$ in each pair $(y_i,v_i)$, because rotations preserve polynomials of degree at most $\alpha_i$ and the orthogonal complement of lower degrees within that space. Spaces belonging to different multi-indices are orthogonal.

On each active mode solve $-Aw_\alpha=h_\alpha$ by dividing its components by the corresponding nonzero imaginary eigenvalues of $-A$. This gives $\|w_\alpha\|_2\le1/\delta_\alpha$. The Gaussian Hermite derivative identity implies $\|\nabla_v w_\alpha\|_2^2\le n\|w_\alpha\|_2^2$. For each fixed velocity derivative the different modes remain orthogonal since their pair degrees are lowered in the same coordinate. Thus (2) gives a real solution $w=\sum c_\alpha w_\alpha$ in $L^2$ with finite velocity energy, by passage to the limit in the weak equation. By [the transport variational formula (2)](Spectral.md) and (1), $H_f(z)/z$ has finite limit, positive by the Stieltjes slope.

For commensurable frequencies every nonzero $k\cdot\omega$ has magnitude bounded below by a common $\gamma>0$. For $n\le1/z$ the perturbation in this number is $O(n z^2)=O(z)$, so the exponential expansion bounds every nonresonant $H_\alpha(z)$ uniformly. For $n>1/z$ use
$|r_i(t)|\le\exp(Cz^2-zt/2)$ and $|r_i(t)|\le1$. On $t\ge4Cz$ the first bound is at most $e^{-zt/4}$, so the integral in absolute value is at most $4Cz+4/(nz)$. These bounds are uniform in the mode. Each individual nonresonant mode tends to zero by (2), hence the same is true of the full sum by dominated convergence. This proves Theorem 2.

## 3. The fixed sine

For $a=(1,1/\omega)$ the observable is $\sin(a\cdot y)$. The Hermite generating function gives

$$
c_\alpha=e^{-|a|^2/2}\sin(\pi|\alpha|/2)\frac{a^\alpha}{\sqrt{\alpha!}}.
$$

Thus exactly the odd total degrees occur and the squared coefficients summed at degree $n$ are bounded by $|a|^{2n}/n!$. At rational ratio $p/q$, a resonance requires $k$ to be a multiple of $(p,-q)$. Such a vector can have odd coordinate sum precisely when $p,q$ have opposite parity. In that case the mode $(p,q)$ contributes positively in (1). In the other case (2) holds by the frequency gap and factorial decay.

For almost every $\omega$, $|k_1+\omega k_2|\ge c(\omega)(1+|k_1|+|k_2|)^{-2}$ for every nonzero integer pair. Indeed in a fixed bounded interval of ratios and for $|k_2|=j>0$, only $O(j)$ integers $k_1$ can violate the bound with constant one, each on an interval of length at most $2j^{-3}$. Apply Borel–Cantelli and exclude the rational ratios, then lower the constant for finitely many exceptions. Thus (2) holds almost everywhere.

For fixed $z>0$, $H_\omega(z)$ is continuous in $\omega>0$. The single-mode covariance integrals are continuous by the locally uniform integrable bound in [the inverse theorem](InfiniteFriction.md), and the factorial estimate and Stieltjes bound give local uniform convergence. For each integer $j\ge1$, each of the following sets of ratios is open,

$$
\begin{aligned}
&\{\omega:\exists\,0<z<1/j,\ H_\omega(z)<L(z)\},\\
&\{\omega:\exists\,0<z<1/j,\ H_\omega(z)>U(z)\}.
\end{aligned}
$$

Each is dense by the rational cases. Odd numerators over large odd denominators are dense and both remain odd on reduction. Odd numerators over powers of two are also dense. Baire's theorem gives a dense $G_\delta$ intersection after also excluding every rational. Intersect with the same construction for the example envelopes in Theorem 1 to obtain the oscillations. On successively smaller intervals, three alternating low and high values force an interior extremum. These extrema are strict locally by real analyticity and nonconstancy from the Stieltjes representation. Positivity and the zero lower limit exclude an attained minimum.

## 4. Almost every frequency vector for rough observables

There is a further measure-theoretic conclusion without smoothness. Fix any centered nonzero $L^2$ observable in **standardized** position variables, independently of the frequencies. For almost every positive frequency vector, a positive minimizing friction exists precisely when some nonzero Hermite coefficient has **all** indices even. In that case the mode is resonant for every vector. Otherwise $\liminf_{z\downarrow0}H_f(z)=0$ almost everywhere.

To prove this last assertion integrate over a compact frequency box inside the positive orthant. For each nonzero multi-index under consideration $0\notin K_\alpha$. We claim $\int H_\alpha(z)\,d\omega$ is bounded uniformly in the mode and all sufficiently small $z$. This will control the tails of the Hermite expansion in measure. The uniform bound for $n>1/z$ was already proved. For $n\le1/z$ set $s=nz/2$ and $\tau=k\cdot\xi$. Each coefficient has modulus at most $C b_{\alpha,k}(0)$ and its imaginary part has magnitude at most $C b_{\alpha,k}(0) z\sum_i |k_i|$, by taking arguments in the two exponential coefficients. The absolute value of the real part of its term is therefore bounded by

$$
C b_{\alpha,k}(0)
\left(\frac{s}{s^2+\tau^2}
+z\sum_i |k_i|\frac{|\tau|}{s^2+\tau^2}\right).
$$

Integrate first in a coordinate of largest $|k_i|=J\ge1$. The change to $\tau$ has Jacobian in absolute value at most $1/J$, and $|\tau|\le Cn$. The two integrals inside the parentheses are bounded respectively by $\pi/J$ and $Cz\log(1+C/z^2)$. Summing the binomial weights proves the uniform integral bound.

For each fixed mode $H_\alpha(z)\to0$ pointwise off a null set of resonant hyperplanes by (2). Thus finite partial sums tend to zero in measure. The integral of the nonnegative tail is bounded by a uniform constant times the tail sum of $c_\alpha^2$. Markov's inequality gives convergence in measure of the entire profile to zero. A subsequence converges almost everywhere, proving the lower-limit assertion on the box. Countably many boxes suffice. This argument makes no claim of convergence of the integrals of individual modes to zero.
