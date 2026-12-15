# Almost sure uniqueness and finite action certificates near a Gaussian source

## 1. A family of analytic source densities

Take $\sigma,k>0$, with $k$ multiplying squared effort directly. Use standard Gaussian observation noise. For $0<\delta\le\sigma/100$ put

$$
 \alpha_j=\delta\,2^{-j-1},\qquad
 X_\theta(u)=\sigma\Phi^{-1}(u)+\sum_{j=0}^\infty\alpha_j\theta_j u^j,
 \qquad 0<u<1 .
$$

Here $\Phi$ is the standard normal distribution function. The coefficients $\theta_j$ are independent uniform random variables on $[0,1]$. They are drawn once to specify the prior and are known as part of its description. The control problem for that prior has the usual information structure. Its source is $X_\theta(U)$ for a fresh uniform $U$, independent of the observation noise. All action distances use the same underlying $U$ and noise.

**Theorem.** Every source in this family has an everywhere positive real analytic density $p$ with $(\log p)''\le-1/(2\sigma^2)$, and is within $\delta$ of the reference Gaussian under the displayed coupling, even pointwise. With probability one in the choice of the prior there is a unique globally optimal pair up to null sets.

For any requested $L^2$ accuracy $\rho>0$ and failure probability $0<\beta<1$, a fixed finite collection of scalar optimal values at nearby sources suffices to certify a first state within $\rho$ of **all** optimal first states with probability at least $1-\beta$. For computable parameters and tolerances, the number of calls and the precisions needed are computable in advance. A failed test reports failure. A passing test gives a valid bound regardless of the draw. The two actions can then be approximated on coupled runs. The construction does not require observing any optimal policies.

The theorem applies for arbitrarily small perturbations. It gives no conclusion about uniqueness at $\delta=0$. The finite bounds below can be very large.

### Regularity of the sources

Write $X_\theta(\Phi(z))=h(z)=\sigma z+\delta r(\Phi(z))$. The series defining $r$ converges for arguments of modulus less than two. On $[0,1]$ its first three derivatives are nonnegative and bounded by $1,2,6$ respectively, by differentiating the geometric majorant. With $\phi=\Phi'$ we get

$$
 h'=\sigma+\delta r'\phi,\qquad
 h''=\delta(r''\phi^2-zr'\phi),\qquad
 h'''=\delta(r'''\phi^3-3zr''\phi^2+(z^2-1)r'\phi).
$$

Using $\phi,|z|\phi,z^2\phi\le1$ gives

$$
 \sigma\le h'\le \sigma+\delta,\qquad
 |h''|,\ |zh''|\le3\delta,\qquad |h'''|\le14\delta.
$$

Thus $h$ is an analytic diffeomorphism onto the real line. The density satisfies $p(h(z))=\phi(z)/h'(z)$ and

$$
 (\log p)''(h(z))
 =\frac{-1+zh''/h'-h'''/h'+2(h''/h')^2}{(h')^2}
 \le -\frac1{2\sigma^2}.
$$

The pointwise distance bound follows by summing $\alpha_j$. One may also center each source by subtracting its mean. The translation preserves first effort and estimation error if the first state and the decoder's input and output are translated together. The centered displacement from the reference Gaussian is still bounded by $\delta$, since the original displacement and its mean lie in $[0,\delta]$. For the centered family one can run the procedure before centering and translate the resulting estimates.

## 2. The measurements supplied by scalar values

On $L^2(0,1)$ write $\langle\cdot,\cdot\rangle$ for the inner product. For a first state $H$ let $R(H)$ be the minimum mean squared error of estimating $H$ from $H+V$, where $V$ is independent standard Gaussian. Put

$$
 M(k,X)=\inf_H\left(k\|H-X\|^2+R(H)\right),\qquad
 W(X)=\frac{k\|X\|^2-M(k,X)}{2k}
 =\sup_H\left(\langle X,H\rangle-\frac{\|H\|^2}{2}-\frac{R(H)}{2k}\right).
$$

The common-space lemma of *Certifying optimal Witsenhausen actions and a discontinuous choice on smooth priors* gives attainment, agreement with the original observable-input problem and computability of the value from an $L^2$ name of the source. In the present family the quantile is strictly increasing, so $U$ itself is determined by $X_\theta(U)$. Comparison with zero bounds the norm of any optimal first state by $2\|X\|$.

For a fixed $j$, hold the other coordinates fixed and write $w(t)=W(X_\theta)$ with $\theta_j=t$. On $[-1,2]$ this is convex and $\alpha_j L$-Lipschitz, with $L=2(\sigma+2\delta)$. Indeed any maximizing state at either endpoint of a chord gives a supporting slope $\alpha_j\langle u^j,H\rangle$ of magnitude at most $\alpha_j L$. A convex function on a real interval is differentiable except at countably many interior points, since distinct open intervals between its left and right derivatives are disjoint. Conditional on the other coordinates, the derivative at the uniform draw therefore exists almost surely. The exceptional event is measurable by the difference quotient criterion and continuity of $W$ in the coefficients. Intersecting over $j$ gives almost surely

$$
 \langle u^j,F\rangle=w'(\theta_j)/\alpha_j
 \quad\text{for every optimal first state }F,\quad j=0,1,\ldots,
$$

where each derivative uses its own coordinate. Polynomials are dense in $L^2(0,1)$, so all such states coincide. The posterior mean then determines the second action almost surely.

### An interval for each measurement

For $0<h\le1$ and $t=\theta_j$, the two numbers

$$
 \frac{w(t)-w(t-h)}{\alpha_j h},\qquad
 \frac{w(t+h)-w(t)}{\alpha_j h}
$$

enclose the $j$th moment of every optimal first state. Denote their difference, upper minus lower, by $D_j(t)$. It is nonnegative, and

$$
 \mathbb E[D_j(\theta_j)\mid(\theta_i)_{i\ne j}]\le 2Lh. \tag{1}
$$

Indeed put $q(t)=(w(t+h)-w(t))/(\alpha_j h)$. Integrating $q(t)-q(t-h)$ on $[0,1]$ leaves the integral on $[1-h,1]$ minus that on $[-h,0]$, and $|q|\le L$. This bound works without any smoothness of the optimal policy.

## 3. A uniform polynomial tail bound

The following estimates are deliberately loose. Set

$$
 D=8+8(\sigma+\delta)^2,\qquad
 C=2(3^{1/4}\sigma+\delta)+\sqrt{D/k}.
$$

For any optimal first state $F$, its posterior mean is bounded at input $y$ by $2|y|+2(\sigma+\delta)$. This follows by bounding the posterior second moment of the residual by its prior counterpart, since the likelihood decreases in the squared residual. Trying first state zero against the optimal decoder then gives

$$
 |F|\le 2|X_\theta|+\sqrt{D/k},\qquad \|F\|_4\le C .
$$

Here the comparison holds conditionally almost everywhere by optimality. Also $F$ has a nondecreasing representative in $u$, by adding the two conditional optimality inequalities at ordered source inputs.

Let $P_N$ be orthogonal projection onto polynomials of degree at most $N$. Clip $F$ to $[-B,B]$ for $B>0$, giving a monotone function $f$ extended to the endpoints by one-sided limits. The $L^2$ clipping error is at most $C^2/B$. For $K$ conditionally binomial with parameters $N,u$, the Bernstein polynomial of $f$ is $\mathbb E[f(K/N)\mid u]$. For $0<b\le1$ we have

$$
 \int_0^1\mathbb E[|f(K/N)-f(u)|\mid u]\,du
 \le 4Bb+\frac{2B}{4Nb^2}.
$$

On $|K/N-u|\le b$ use $f(u+b)-f(u-b)$ with constant extension outside the interval and integrate by translation. The complement has conditional probability at most $1/(4Nb^2)$. Since the absolute difference is at most $2B$, Jensen's inequality and the best approximation property give

$$
 \|F-P_NF\|\le C^2/B+2B\sqrt{2b+1/(4Nb^2)}. \tag{2}
$$

Choose $B$ with $C^2/B<\rho/4$, then $N=m^3$ and $b=1/m$ for an integer $m$ large enough that the second term is below $\rho/4$. These choices are uniform in the coefficients and in the optimal pair.

## 4. A finite test with a probability bound

Set $G_{ij}=1/(i+j+1)$ for $0\le i,j\le N$, the Gram matrix of the monomials. It is positive definite because a polynomial zero almost everywhere has all coefficients zero. Compute its rational inverse and put $S=\sum_{i,j}|(G^{-1})_{ij}|$. Take positive rational $\gamma$ with $\gamma\sqrt S<\rho/2$. Choose a positive rational $h\le1$ satisfying

$$
 2Lh(N+1)<\beta\gamma.
$$

By Markov's inequality, (1) and a union bound, all $D_j(\theta_j)$ for $0\le j\le N$ are at most $\gamma$ with probability at least $1-\beta$.

Compute the $2N+3$ values of $W$ at the center and the two perturbations of each coordinate, using absolute errors no larger than $\alpha_N h\gamma/32$. Thus each difference quotient has error at most $\gamma/16$ from these values. With rounding of other operations included one can obtain rational approximations to each endpoint with error at most $\gamma/8$ by interval arithmetic. Expand each approximate interval outwards by $\gamma/8$ at each end. Reject if any expanded width exceeds $2\gamma$. Otherwise take its midpoint as $\widehat m_j$. On the preceding event each expanded width is at most $3\gamma/2$, so rejection has probability at most $\beta$. Whenever the procedure accepts, each midpoint is within $\gamma$ of the true moment for **every** optimum.

Return the polynomial $A$ with coefficient vector $G^{-1}\widehat m$. For $m_F$ the true moment vector of any optimum, the coefficient vector of $P_NF$ is $G^{-1}m_F$. Consequently

$$
 \|A-P_NF\|^2=(\widehat m-m_F)^\mathsf{T}G^{-1}(\widehat m-m_F)
 \le S\gamma^2.
$$

Inequality (2) proves $\|A-F\|<\rho$. The first control estimate is $A-X_\theta$. For the second action approximate $A$ by a rational step function of $u$ to error below $\rho$ and evaluate its finite Gaussian posterior on the corresponding coupled run. By the estimate in *Sharp stability of Gaussian estimates and finite changes of Witsenhausen policies*, its $L^2$ error against the optimal second estimate is at most

$$
 256(2\rho)\big(1+\log_+(1/(2\rho))\big)^{3/4},
$$

before numerical evaluation error, where $\log_+ x=\max(0,\log x)$. This tends effectively to zero. One may therefore choose $\rho$ for a desired tolerance in both actions.

For clarity, finite scalar calls suffice even with the infinite coefficient stream. Comparison at two optimal states gives $|W(X)-W(Y)|\le 2\max(\|X\|,\|Y\|)\|X-Y\|$. The tail after index $n\ge N$ has norm at most $\delta2^{-n-1}$, and common coefficient errors at most $\zeta$ on the retained terms contribute at most $\delta\zeta$. Clip rational approximants to the allowed coordinate intervals. With $n$ and coefficient precision chosen so $L\delta(2^{-n-1}+\zeta)$ is below half the value tolerance, evaluate $W$ on the truncated sources to the remaining tolerance. The polynomials and the Gaussian quantile are computable in $L^2$, the latter by truncating its Gaussian tails. All inequalities for choosing precisions may use strict upper bounds on constants and strict lower bounds on positive denominators.

The probability statement refers to the prior draw. Once the prior has been specified, the accepted certificate is deterministic. At almost every draw the tests can also be repeated with $h$ tending to zero until acceptance at each requested precision, because the relevant finitely many derivatives exist. This yields computability relative to that draw's coefficient sequence, without a prior bound on the last unsuccessful trial.

## 5. Reproducible algebra checks

The following Python 3 block uses SymPy to check the log-density identity, its sufficient numerical bound and the moment reconstruction on a rational example. It does not test optimality of a numerical controller.

~~~python
from sympy import Matrix, Rational as Q, Function, Symbol, diff, log, simplify

z = Symbol("z")
g = Function("g")(z)
p = diff(g,z)
a = -z**2/2-log(p)
lhs = diff(diff(a,z)/p,z)/p
rhs = (-1+z*diff(p,z)/p-diff(p,z,2)/p+2*(diff(p,z)/p)**2)/p**2
assert simplify(lhs-rhs) == 0
t = Q(1,100)
assert -1+17*t+18*t**2 < -(1+t)**2/2
N = 7
G = Matrix(N+1,N+1,lambda i,j: Q(1,i+j+1))
M = G.inv()
e = Matrix([Q((-1)**i,i+2) for i in range(N+1)])
d = M*e
assert G*d == e
assert (d.T*G*d)[0] <= sum(abs(x) for x in M)/4
print("Density curvature and moment reconstruction passed.")
~~~
