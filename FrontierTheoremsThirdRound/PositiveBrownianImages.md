# Positive Brownian images from subordinator passage

The method of images for Brownian first passage asks for a positive measure \(\mu\) such that \(\int \exp((\theta b(t)-\theta^2/2)/t)\,\mu(d\theta)=1\). A subordinator stopped at a parabola constructs this measure for a class that includes all downward powers of real degree greater than one.

## Theorem

Let \(a>0\), \(s_*\ge0\), and \(T_*=1/s_*\), where \(1/0=\infty\). Suppose \(\Phi:(s_*,\infty)\to\mathbb R\) is smooth, \(\Phi'\) is completely monotone there, and \(\lim_{s\to\infty}\Phi'(s)=0\). Define
\[
 b(0)=a,\qquad b(t)=a+t\Phi(1/t)\quad(0<t<T_*).
\]
Equivalently, one can check the condition on a smooth prescribed boundary by testing complete monotonicity of
\[
 s\longmapsto b(1/s)-s^{-1}b'(1/s)-a.
\]
Given the continuous initial value \(b(0)=a\), the limit of this completely monotone function is automatically zero. There is a unique positive measure \(\mu\) on \((0,\infty)\) with
\[
 \int_0^\infty \exp\!\left(\frac{\theta b(t)-\theta^2/2}{t}\right)\mu(d\theta)=1
 \qquad(0<t<T_*).
 \tag{1}
\]
It is locally finite and supported on \([2a,\infty)\).

More explicitly, for \(s>s_*\), let \(S\) under \(\mathbb P_s\) be the driftless subordinator with Laplace exponent
\[
 u\longmapsto \Phi(s+u)-\Phi(s)\qquad(u\ge0).
\]
For \(Q(r)=r^2/2-ar\), set
\[
 \Theta=\inf\{r\ge2a:S_r<Q(r)\}.
\]
Then \(\Theta<\infty\) almost surely under every \(\mathbb P_s\). For any \(s_0>s_*\), the measure in (1) is
\[
 \mu(d\theta)=e^{s_0Q(\theta)-\theta\Phi(s_0)}
                  \mathbb P_{s_0}(\Theta\in d\theta).
 \tag{2}
\]
In particular, with \(s=1/t\), the probability law obtained by weighting the image measure by the integrand in (1) is exactly \(\mathbb P_s(\Theta\in d\theta)\).

For standard Brownian motion started at zero and first passage \(\tau_b=\inf\{t\ge0:B_t\ge b(t)\}\) on the specified horizon, the density on \(0<t<T_*\) is
\[
 f_b(t)=\frac{\varphi(b(t)/\sqrt t)}{2t^{3/2}}\mathbb E_{1/t}\Theta,\qquad
 2a\le\mathbb E_{1/t}\Theta\le2\bigl(a+\Phi'(1/t)\bigr),
 \tag{3}
\]
where \(\varphi\) is the standard normal density. In particular,
\(f_b(t)\sim a\,t^{-3/2}\varphi(b(t)/\sqrt t)\) as \(t\downarrow0\).

## Construction of the positive measure

Complete monotonicity means \((-1)^k(\Phi')^{(k)}(s)\ge0\) for every integer \(k\ge0\). By the Bernstein representation theorem for completely monotone functions there is a positive measure \(\rho\) on \([0,\infty)\) such that
\[
 \Phi'(s)=\int e^{-(s-s_*)x}\rho(dx),\qquad s>s_*.
\]
The limit at infinity rules out an atom of \(\rho\) at zero. Integrating over \(s\) shows
\[
 \Phi(s+u)-\Phi(s)
   =\int_{(0,\infty)}(1-e^{-ux})e^{-(s-s_*)x}\frac{\rho(dx)}x.
 \tag{4}
\]
The measure on the right integrates \(1\wedge x\), since the integral defining \(\Phi'(s)\) is finite. A Poisson random measure of jumps with this intensity per unit time constructs the subordinator under \(\mathbb P_s\). In particular \(\mathbb E_s S_r=r\Phi'(s)<\infty\). This also follows by differentiating its Laplace transform at zero. Since \(\Phi'\) tends to zero, \(\Phi(s)/s\to0\), giving continuity of \(b\) at zero. The displayed condition on a prescribed boundary follows by differentiating \(s(b(1/s)-a)\). If this derivative is completely monotone, its limit at infinity exists, and the continuity assumption forces the limit to be zero by taking the average derivative over an interval whose upper endpoint tends to infinity.

The jump law also gives, for \(s,s_0>s_*\), the change of measure on the subordinator path up to time \(r\),
\[
 M_r=\frac{d\mathbb P_s}{d\mathbb P_{s_0}}\bigg|_{\mathcal F_r}
 =\exp\bigl(-(s-s_0)S_r+r(\Phi(s)-\Phi(s_0))\bigr).
 \tag{5}
\]
One may check this by tilting each independent increment and using (4), including when \(s<s_0\). In that case the positive exponential moment required by the tilt exists because \(s>s_*\). The product of tilted increment laws characterizes the path law, so the displayed derivatives form a positive martingale.

For each law, the strong law for the independent unit-time increments and monotonicity give \(S_r/r\to\Phi'(s)\) almost surely. The parabola eventually overtakes \(S\). Take the usual right-continuous filtration. The first strict entrance time is a stopping time, since strict entrance before a fixed time is detected by rational times and the paths are right-continuous. At \(\Theta>2a\), the left limit of \(S_r-Q(r)\) is nonnegative, and there are no negative jumps. Right continuity and the approach by strict entrances give \(S_\Theta-Q(\Theta)\le0\). Hence \(S_\Theta=Q(\Theta)\). If \(\Theta=2a\), equality follows from \(Q(2a)=0\) and \(S_\Theta\ge0\).

For every nonnegative Borel \(h\), apply (5) on \(\{\Theta\le n\}\), then condition at the stopped time and let \(n\to\infty\). Monotone convergence gives
\[
 \mathbb E_{s_0}\!\left[h(\Theta)
   e^{-(s-s_0)Q(\Theta)+\Theta(\Phi(s)-\Phi(s_0))}\right]
   =\mathbb E_s h(\Theta).
 \tag{6}
\]
Substitute \(\theta b(t)/t-\theta^2/(2t)=-sQ(\theta)+\theta\Phi(s)\). Equations (2) and (6) prove (1) and the assertion on the normalized image law. Local finiteness follows from the continuous finite weight in (2) on compact \(\theta\)-intervals.

For the moment bound, let \(0<u<s-s_*\). Then
\[
 \mathbb P_s(\Theta>R)\le \mathbb P_s(S_R\ge Q(R))
 \le \exp\{-uQ(R)+R(\Phi(s)-\Phi(s-u))\}\qquad(R\ge2a).
\]
Thus all moments of \(\Theta\) are finite. The martingale \(S_r-r\Phi'(s)\) stopped at \(\Theta\wedge n\), followed by monotone convergence of the stopped subordinator and stopped time, gives
\[
 \mathbb E_s\Theta^2=2(a+\Phi'(s))\mathbb E_s\Theta .
 \tag{7}
\]
Jensen's inequality and \(\Theta\ge2a\) give the bounds in (3).

## From the image identity to actual first passage

The following argument also proves uniqueness. Let \(\mu\) be any positive measure satisfying (1). Its mass below \(2a\) vanishes. Otherwise some compact interval in \((0,2a)\) has positive mass. On that interval \(\theta b(t)-\theta^2/2\) has a strictly positive uniform lower bound for all sufficiently small \(t\), which contradicts (1). The identity at any fixed positive time also ensures local finiteness.

Fix \(0<t<T_*\) and \(x<b(t)\), and consider the Brownian bridge from \(0\) to \(x\) over \([0,t]\). Define
\[
 v(r)=(t^{-1}+r)^{-1},\qquad
 Y_r=\frac{B_{v(r)}}{v(r)}-\frac{x}{t},\qquad
 h(r)=\frac{b(v(r))}{v(r)}-\frac{x}{t}.
\]
Under the bridge law \(Y\) is standard Brownian motion. It is centered Gaussian with covariance \(\min(r,r')\), by the Brownian bridge covariance formula, and has a continuous version. Its first passage \(\sigma\) through \(h\) corresponds to the bridge's last hit of \(b\) before time \(t\). The event \(\{\sigma<\infty\}\) is exactly the event that the bridge hits \(b\), since the bridge starts below \(b(0)>0\) and ends at \(x<b(t)\). We have \(h(0)>0\) and \(h(r)/r\to a\).

Define \(R_\theta(t,x)=\exp((\theta x-\theta^2/2)/t)\). At a finite \(\sigma\), continuity and the image identity give
\[
 \int R_\theta(t,x)\exp\bigl(\theta Y_\sigma-\theta^2\sigma/2\bigr)\mu(d\theta)
 =\int R_\theta(v(\sigma),b(v(\sigma)))\mu(d\theta)=1.
\]
For each \(\theta\ge 2a\), weighting standard Brownian motion by \(\exp(\theta Y_r-\theta^2r/2)\) gives Brownian motion with drift \(\theta\) up to time \(r\). That drifted process hits \(h\) almost surely because \(\theta>a\). Applying this change of measure by stopping first on \(\{\sigma\le n\}\) yields
\(\mathbb E[\exp(\theta Y_\sigma-\theta^2\sigma/2);\sigma<\infty]=1\).
Tonelli's theorem therefore gives
\[
 \mathbb P(\tau_b\le t\mid B_t=x)=\int R_\theta(t,x)\,\mu(d\theta).
 \tag{8}
\]
For uniqueness, fix \(t\) and \(x_0<b(t)\). Formula (8) at \(x=x_0-zt\), \(z\ge0\), determines the Laplace transform of the finite measure \(R_\theta(t,x_0)\mu(d\theta)\). Uniqueness of the Laplace transform determines this measure and hence \(\mu\). The same uniqueness holds among signed measures supported on \([2a,\infty)\) with \(\int R_\theta(t,b(t))\,|\mu|(d\theta)<\infty\) at each time in the represented interval. In that case the expectation of the absolute integral in the bridge calculation is bounded by \(\int R_\theta(t,x)\,|\mu|(d\theta)\), so Fubini gives (8) and the finite signed Laplace transform still determines the measure.

Let \(p(t,x)=t^{-1/2}\varphi(x/\sqrt t)\). Equation (8) identifies the killed density for \(x<b(t)\) as
\[
 k(t,x)=p(t,x)-\int p(t,x-\theta)\,\mu(d\theta).
 \tag{9}
\]
It vanishes at \(x=b(t)\). To justify differentiating the image term, restrict \(t\) to a compact subinterval of \((0,T_*)\) and choose \(t_1<T_*\) larger than its upper endpoint. The normalized image weight \(R_\theta(t_1,b(t_1))\) is integrable by (1). For \(x\) in a bounded interval, the image integrand and any fixed finite number of its Gaussian derivatives divided by that weight are bounded by a polynomial times \(e^{-c\theta^2+C\theta}\), with \(c>0\). For \(x\le0\) they are bounded by a polynomial in \((|x|,\theta)\) times \(e^{-c'x^2-c\theta^2+C\theta}\), since \((x-\theta)^2\ge x^2+\theta^2\). These bounds justify the derivatives, their integration in \(x\), and the vanishing of the spatial derivative at \(-\infty\). The heat equation for (9) and the zero boundary value give
\[
 \frac{d}{dt}\mathbb P(\tau_b>t)
  =\frac{d}{dt}\int_{-\infty}^{b(t)}k(t,x)\,dx
  =\tfrac12\partial_xk(t,b(t)).
\]
Differentiating (9) at \(b(t)\), the terms with \(b(t)\) cancel by (1). The remaining flux is
\[
 -\tfrac12\partial_x k(t,b(t))
 =\frac{p(t,b(t))}{2t}\int \theta R_\theta(t,b(t))\,\mu(d\theta)
 =\frac{\varphi(b(t)/\sqrt t)}{2t^{3/2}}\mathbb E_{1/t}\Theta.
\]
This proves (3) and the stated asymptotic by the moment bounds.

## Explicit boundaries

- Every boundary \(a+mt-\sum_j c_j t^{p_j}\), with a finite sum, \(c_j\ge0\) and real \(p_j>1\), is covered for all \(t>0\). Write \(\alpha_j=p_j-1\), so \(\Phi(s)=m-\sum_jc_js^{-\alpha_j}\). The tilted subordinator is a sum of independent compound Poisson subordinators, whose \(j\)-th jump rate is \(c_js^{-\alpha_j}\) and whose jump sizes have gamma shape \(\alpha_j\) and rate \(s\). To sample \(\Theta\) exactly, at current time \(r\) and height \(S_r\), compare the next scheduled jump with \(a+\sqrt{a^2+2S_r}\). Stop at that deterministic crossing if it precedes the jump. Otherwise update after the jump and repeat. The almost-sure finiteness and moment bound above imply that this algorithm terminates almost surely.
- Every \(a+mt+c t^p\) with \(c\ge0\) and \(0<p<1\) is covered for all \(t>0\), by \(\Phi(s)=m+cs^{1-p}\). The tilted process is the exponentially tilted stable subordinator. For \(a+mt-c t\log t\) with \(c\ge0\), take \(\Phi(s)=m+c\log s\), yielding the gamma subordinator with exponent \(c\log(1+u/s)\).
- The shifted square-root boundary \(b(t)=\sqrt{a^2+ct}\) with \(c>0\) is covered globally, and \(b(t)=\sqrt{a^2-ct}\) is covered on \(0<t<a^2/c\). In either case \(\Phi(s)=a(\sqrt{s(s+k)}-s)\) where \(k=\pm c/a^2\). Its derivative is \(a[(s+k/2)/\sqrt{(s+k/2)^2-k^2/4}-1]\). On the domain \(s>\max(0,-k)\), the binomial expansion expresses this derivative as a positive sum of inverse even powers of \(s+k/2\), proving complete monotonicity.
- The logarithmic boundary \(b(t)=\log(d+t)\), \(d>1\), is covered globally. In this case \(a=\log d\) and \(\Phi(s)=s\log(1+1/(ds))=\int_0^{1/d}s/(s+v)\,dv\). Its derivative is the positive integral of \(v/(s+v)^2\), so it is completely monotone and tends to zero at infinity.
- If \(\Phi(\infty)\) is finite, the atom of \(\mu\) at \(2a\) is \(e^{-2a\Phi(\infty)}\). Indeed the tilted process has finite jump rate \(\Phi(\infty)-\Phi(s)\), and \(\Theta=2a\) exactly when it has made no jump by \(2a\), up to a null event. If \(\Phi(\infty)=\infty\), the subordinator has infinite jump activity and no atom at zero at positive times, as follows by sending \(u\to\infty\) in (4). Thus \(\mu\) has no atom at \(2a\).

The reciprocal-slope condition is sufficient. It can fail for a boundary with two positive point images. For example, fix \(\theta_2>2a\) and take the image measure \(\delta_{2a}+c\delta_{\theta_2}\), \(c>0\). Its boundary has \(b(t)=a+t\Phi(s)\) with \(\Phi(s)=-H(e^{-sQ(\theta_2)})\), where \(H\) is analytic near zero by the implicit equation \(1=e^{-2aH(x)}+cx e^{-\theta_2 H(x)}\). The first two coefficients of \(H\) are \(c/(2a)\) and \((c^2/(2a))(1/2-\theta_2/(2a))\), respectively. The second is negative. The convergent expansion for large \(s\) of \(\Phi'(s)\) is therefore the Laplace transform of a signed discrete measure with a negative atom at \(2Q(\theta_2)\). Tilt both putative measures by a sufficiently large positive parameter to make them finite. Laplace-transform uniqueness shows that \(\Phi'\) cannot be completely monotone on any terminal interval.

## Relation to prior work

Christensen, Hallmann and Klein formulate the positive inverse-image problem and obtain sufficient conditions by dual linear programs. Their Proposition 2.3 gives the Brownian bridge interpretation of normalized positive images. The theorem above constructs the positive image measure directly from a condition on the prescribed boundary. In particular, it proves global representability for both of their nonlinear numerical positive cases, \(\sqrt{1+t}\) and \(\log(2+t)\), from their §5.3. Hernández-del-Valle constructs signed images for polynomial boundaries on controlled time intervals, including monomials of either sign. For polynomial boundaries with nonpositive nonlinear coefficients, signed uniqueness on the common interval identifies that image measure with the positive measure (2). Its heat potential consequently extends to every \(t>0\). The same construction also covers noninteger exponents. Classical exact formulas for certain quadratic and square-root boundaries use Airy functions, Ornstein–Uhlenbeck transformations or integral equations. The subordinator laws provide a different representation of those passages. [Christensen–Hallmann–Klein](https://arxiv.org/abs/2404.16615) · [Hernández-del-Valle, monomials](https://arxiv.org/abs/2610.30298) · [Hernández-del-Valle, polynomials](https://arxiv.org/abs/2611.31484) · [Salminen](https://www.cambridge.org/core/journals/advances-in-applied-probability/article/abs/on-the-first-hitting-time-and-the-last-exit-time-for-a-brownian-motion-tofrom-a-moving-boundary/19C2B2CA2E99B400F0B74D47A84E98F4)
