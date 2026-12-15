# How much does revealing a Gaussian residue help?

Let $X\sim N(0,\sigma^2)$, $V\sim N(0,1)$ independently, and $k>0$. The effort multiplier here is $k$. With $f$ the intermediate state and $g$ the second estimate the cost is
$$
 J=\mathbb E[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2].
$$
Write $J_*$ for its minimum. Give the second controller the additional observation $X\bmod d$, $d>0$, and call the resulting infimum $G_d$. The first controller already knows this observation.

[Section VI of Mergen's preprint](https://www.gokhanmergen.com/agentic-information-theory/papers/witsenhausen-certified-lower-bound.pdf) conjectures convergence to $J_*$ along successively halved spacings. We obtain the following for **all** sufficiently small spacings.

**Theorem.** For fixed $k,\sigma>0$ there is an effective constant $C$ such that
$$
 0\le J_*-G_d\le C d^2.
$$
If any optimal first state has a jump in its monotone representative then
$$
 \limsup_{d\downarrow0}(J_*-G_d)/d^2>0.
$$
The second assertion uses a sequence of spacings chosen for the proof. It need not follow along an arbitrarily prescribed sequence. The jump hypothesis at the benchmark follows from the separate manuscript *Large jumps recur on both tails of optimal Witsenhausen encoders*.

## 1. Uniform quadrature on the optimization problem

Write $p$ for the source density. For a function $H$ write
$$
 L_{d,r} H=d\sum_{j\in\mathbb Z}H(r+jd),\qquad 0\le r<d.
$$
For a continuous absolutely continuous-on-compacts $H$ decaying to zero, with integrable $H,H'$ and distributional second derivative a finite signed measure, the trapezoid estimate is
$$
 |L_{d,r}H-\int H|\le (d^2/8)\,|H''|(\mathbb R). \tag{1}
$$
Indeed on each interval $[a,a+d]$ the trapezoid integral minus the integral is the pairing of $H''$ with $(x-a)(a+d-x)/2$ on the interval. Endpoint atoms have coefficient zero. Sum over the lattice and pass to the limit.

Apply (1) to $p$ and $x^2p(x)$. For all small $d$ and every shift $r$ the mass $L_{d,r}p$ lies in $[1/2,2]$ and $L_{d,r}(x^2p)\le2\sigma^2$. After normalization, the chain law thus has second moment at most $4\sigma^2$. For any pair costing at most the zero pair plus one under this law the first state has norm at most $B=2\sigma+\sqrt{4\sigma^2+1/k}$. Its posterior decoder $g$ has $|g(y)|\le2|y|+B$, since reweighting by $\exp(-(y-f)^2/2)$ decreases the mean squared residual. Replacing the decoder by this posterior can only decrease cost.

For any such continuous decoder put
$$
 m(x)=\min_t\{k(t-x)^2+\mathbb E(t-g(t+V))^2\},\qquad H(x)=p(x)m(x).
$$
The comparison $t=0$ gives $0\le m(x)\le kx^2+D$, $D=8+2B^2$. All minimizers have $|t|\le2|x|+\sqrt{D/k}$. They exist by continuity and coercivity and are ordered in $x$ by addition of two comparison inequalities. Let $a(x)$ be the largest one. It is monotone and right continuous by compactness. Since $m(x)-kx^2$ is an infimum of affine functions it is concave. Its derivative at each differentiability point is $-2ka(x)$ by comparison with that affine function. Hence
$$
 H''=p''m+4kp'(x)(x-a(x))+2kp-2kp\,da.
$$
This is an identity of measures, with densities understood in the first three terms. The bounds above control the integrals of their absolute values by fixed Gaussian moments. For the last term use $\int p\,da=-\int p'a$ by integration by parts. Thus a possible bound on $|H''|(\mathbb R)$ is
$$
 \int \left[|p''|(kx^2+D)+k|p'|(16|x|+6\sqrt{D/k})+2kp\right]\,dx .
$$
All other hypotheses of (1) follow from the same bounds.

Conditional on the residue, use the chain probabilities proportional to $p(r+jd)$. After posterior replacement, the unnormalized conditional cost is at least $L_{d,r}H$. Here and below the normalization factor is $L_{d,r}p$. Since $\int H\ge J_*$ by the measurable response $a$, (1) gives the result for every shift. If a starting conditional pair exceeded the zero pair plus one, use the zero pair and its posterior for that shift instead. Averaging with $dr/d$ gives $G_d\ge J_*-Cd^2$. Ignoring the extra information gives the opposite inequality. This argument needs no measurable selection of exact chain optimizers.

In particular for each shift, solving its normalized chain to excess $\epsilon$ and taking the resulting posterior with its continuous-source best response gives an original-model policy of excess at most $2\epsilon+O(d^2)$ for $0<\epsilon\le1$. To see the upper comparison for the chain optimum, test the continuous optimum's posterior and apply (1) to its minimized conditional cost, which has the same bounds. The lower comparison above then controls the cost after transferring back. This is a cost guarantee only.


## 2. Detecting a jump from the extra observation

Keep the first policy of a fixed optimum, using the monotone representative and the continuous posterior $g$. For any bounded real function $b$ with $|b|\le1$, put
$$
 H_b(x)=p(x) B(f(x)),\qquad
 B(t)=\int (t-g(y)) b(y)\phi(y-t)\,dy .
$$
Here $\phi$ is the standard normal density. The function $B$ and its first derivative have at most linear growth by Gaussian integration and the decoder bound. Thus $H_b$ is integrable and of bounded variation on the line. Indeed on each unit interval its variation is bounded by a fixed polynomial in the distance from the origin times the maxima of $p,|p'|$ there. Use the linear bound and monotonicity of $f$ to bound its variation on that interval.

At a jump with limits $t_-<t_+$, one can choose $b$ with $B(t_-)\ne B(t_+)$. The two functions $(t_\pm-g(y))\phi(y-t_\pm)$ are different at the midpoint, where the Gaussian factors coincide. Use the indicator of a small interval there by continuity. Therefore $\mu=H_b'$ has a nonzero atom.

Write $Y=f(X)+V$ and $\omega=2\pi/d$. The random variable $b(Y)e^{-i\omega X}$ is measurable with the augmented information and has norm at most one. By conditional projection followed by Cauchy–Schwarz,
$$
 J_*-G_d\ \ge\
 \|\mathbb E[f(X)-g(Y)\mid Y,X\bmod d]\|_2^2
 \ \ge\ |\widehat H_b(\omega)|^2
 =|\widehat\mu(\omega)|^2/\omega^2 .
$$
The complex test is used only to bound a real conditional expectation. The Fourier convention is integration against $e^{-i\omega x}$.

Finally the average of $|\widehat\mu(\omega)|^2$ over $[0,T]$ tends to $\sum_x|\mu(\{x\})|^2$. Expand the square and use dominated convergence for the product measure. The average exponential tends to zero off the diagonal and equals one on it. This proves the claimed positive limsup. In particular a uniform improvement to little-oh of the square of the spacing would fail in the presence of a jump.
