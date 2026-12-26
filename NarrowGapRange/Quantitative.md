# A quantitative speed obstruction for finitely dependent circle paths

Use angular distance on the unit circle. Recall the [limiting constants for narrow gaps](Phase.md). We prove that both constants, with and without reflection symmetry, satisfy

$$
\rho>1.00001.
$$

The number displayed is a lower bound. Its optimal value is unknown here.

**Theorem.** Let $Z$ be a continuous unit-circle process on the real line with uniform one-point laws and dependence range at most one. Suppose each time translation preserves its law up to a deterministic common rotation of the path. Then the paths cannot almost surely be Lipschitz with angular speed at most $\pi c$, where $c=1.00001$.

An admissible path of range at most $c$ and speed at most $\pi$ would give such a process by evaluating it at $ct$. Since the minima in [the limiting theorem](Phase.md) are attained, this proves both strict lower bounds.

## Covariance and the first sine mode

The one-dimensional minimum-curvature formula for compactly supported correlations used in the equality case is due to H. Bohman, *Approximate Fourier analysis of distribution functions*, Ark. Mat. 4 (1960), 99–157, and A. Papoulis, *Minimum-bias windows for high-resolution spectral estimates*, IEEE Trans. Inform. Theory 19 (1973), 9–12. See the discussion after Theorem 5.1 on p. 4680 in [Ehm, Gneiting and Richards, Convolution roots of radial positive definite functions with compact support](https://doi.org/10.1090/S0002-9947-04-03502-0). We need an estimate for nearly extremal correlations and then use the independence of endpoint velocities.

Suppose the stated speed bound holds. The correlation $r(t)=\mathbb E[Z(t)\overline{Z(0)}]$ depends only on the time difference because common rotations cancel. It vanishes for $|t|\ge1$ by continuity and independence. We use a complex-valued function $f$ on $[0,1]$, extended by zero, with

$$
r(t)=\int_{\mathbb R} f(x+t)\overline{f(x)}\,dx,\qquad
\|f\|_2=1,\qquad \|f'\|_2\le\pi c,
$$

where $f$ is absolutely continuous with zero endpoints.

Here are details of the factorization with this energy bound. For $N\ge2$, Fejér–Riesz factorization as in [the covariance calculation](Phase.md) gives a vector $v$ supported on indices $1,\dots,N$ with $\sum_j|v_j|^2=1$ and $\sum_j v_{j+l}\overline{v_j}=r(l/N)$ for every integer $l$. With zero extension,

$$
N^2\sum_j|v_{j+1}-v_j|^2=2N^2(1-\operatorname{Re}r(1/N))\le\pi^2c^2.
$$

Interpolate the values $\sqrt N v_j$ at $j/N$ linearly. The resulting functions have squared derivative norm given by the left side, support in $[0,1+1/N]$, and a uniform modulus of continuity $\pi c\sqrt{|x-y|}$ by Cauchy–Schwarz. A subsequence converges uniformly on $[0,2]$, with derivatives converging weakly in $L^2$. Integrating the derivatives on intervals shows that the limit $f$ is absolutely continuous with the asserted derivative bound and vanishes off $[0,1]$. The step functions using the same left-endpoint samples converge to the same limit in $L^2$. Their correlations at shifts $l/N$ are exactly $r(l/N)$. Approximating each real shift by these shifts and using continuity of translation in $L^2$ proves the factorization.

Write $e(x)=\sqrt2\sin(\pi x)$ on $[0,1]$, zero elsewhere. Choose the overall phase so that $f=ae+h$, $a\ge0$, $h\perp e$. Put $d=c^2-1<0.00002001$. The sine expansion and zero endpoints give

$$
\|f'\|_2^2=\pi^2 a^2+\|h'\|_2^2,\qquad
\|h'\|_2^2\ge4\pi^2\|h\|_2^2.
$$

Thus $\|f'\|_2^2\ge\pi^2$, $\|h\|_2^2\le d/3$, and $\|h'\|_2^2\le4\pi^2 d/3$. Since $1-a\le1-a^2=\|h\|_2^2$,

$$
\|f'-e'\|_2/\pi\le\sqrt{4d/3+d^2/9}<0.0052.
$$

For $0\le s\le 1/100$ a direct integration of the cosine gives

$$
\frac{\|e'(\cdot+s)-e'\|_2^2}{4\pi^2}
=\frac{1-(1-s)\cos(\pi s)+\sin(\pi s)/\pi}{2}
\le s+\pi^2s^2/4\le1.025s .
$$

## Velocity signs at a short separation

Differentiability holds almost surely at every fixed time by almost-everywhere differentiability, Fubini and invariance up to rotations. Write

$$
V(t)=Z'(t)/(i\pi c)=A(t)Z(t),\qquad -1\le A(t)\le1,
\qquad \sigma(t)=\operatorname{sign}A(t),
$$

taking sign $+1$ at zero and defining the velocity as zero at exceptional times. These quantities are jointly measurable using limits of difference quotients at differentiability points. The scalar process $A$ is stationary since common rotations cancel.

By the covariance identity every finite linear combination of $Z(t)$ has squared mean-square norm equal to the squared $L^2$ norm of the corresponding combination of $f(\cdot+t)$. This passes to derivatives by bounded convergence for $Z$ and $L^2$ convergence of the difference quotients for $f$. Hence

$$
\beta=\mathbb E|V(0)|^2=\frac{\|f'\|_2^2}{\pi^2 c^2}\ge c^{-2},\qquad
\frac{\mathbb E|V(s)-V(0)|^2}{4}
\le \left(\sqrt{1.025s}+0.0052\right)^2
$$

on the indicated short interval, using the triangle inequality on translates of $f'-e'$.

Put $W=\sigma Z$ and $q(s)=\Pr(\sigma(s)\ne\sigma(0))$. On a sign change, $1-\operatorname{Re}(W(s)\overline{W(0)})$ is at least $2\cos^2(\pi cs/2)$. Elsewhere it is nonnegative. Replacing $W$ by $V$ in the expected product changes it by at most

$$
\mathbb E[1-|A(s)||A(0)|]\le2(1-\beta).
$$

Since $1-\operatorname{Re}\mathbb E[V(s)\overline{V(0)}]=1-\beta+\mathbb E|V(s)-V(0)|^2/2$, we obtain

$$
q(s)\le\frac{\tfrac32(1-\beta)+(\sqrt{1.025s}+0.0052)^2}{\cos^2(\pi cs/2)}
\le 1.001\left(1.025s+0.01054\sqrt{s}+0.000058\right).
$$

Here $1-\beta<0.00002001$ and $0\le s\le1/100$. Evaluation and integration give

$$
q(1/100)<0.0115,\qquad 100\int_0^{1/100}q(s)\,ds<0.00591.
$$

## Counting changes on a fixed mesh

Let $J$ count sign changes between consecutive samples at $0,1/100,\ldots,1$. Then $\mathbb EJ<1.15$. The endpoint pairs $(Z(0),\sigma(0))$ and $(Z(1),\sigma(1))$ are independent. Indeed the values and derivatives can be recovered almost surely using only samples at times strictly below zero for the first pair and strictly above one for the second. Any two finite lists of such samples are separated by more than one, hence the two countable lists needed for these limits are independent.

In particular the two endpoint signs are independent with identical laws, so have probability at least $1/2$ of agreeing. Agreement with at least one change requires at least two changes. Consequently, with $E=\{J=0\}$,

$$
\mathbb E J\ge 1+\Pr(\sigma(0)=\sigma(1))-2\Pr(E)\ge1.5-2\Pr(E).
$$

Let $D$ be the angular distance from $Z(1)$ to $-Z(0)$ divided by $\pi$. It is uniform on $[0,1]$ by independence and uniformity of the endpoints. Put $S(t)=\sigma(\lfloor100t\rfloor/100)$ on $[0,1]$. On $E$ this is a constant sign. Integrating the angular velocity $\pi c A(t)$ and comparing to the half-turn in that sign gives

$$
D\le(c-1)+c\int_0^1|A(t)-S(t)|\,dt\qquad\text{on }E.
$$

Now $|A(t)-S(t)|\le1-|A(t)|+2\mathbf1_{\{\sigma(t)\ne S(t)\}}$. Thus stationarity and the integrated sign estimate give

$$
\mathbb E[D\mathbf1_E]\le(c-1)+c\left(1-\beta+200\int_0^{1/100}q(s)\,ds\right)<0.012.
$$

For a uniform random variable $D$ the left side is at least $\Pr(E)^2/2$, by integrating $\Pr(E\cap\{D>u\})\ge\Pr(E)-u$ over $0\le u\le\Pr(E)$. Hence $\Pr(E)<0.155$ and $\mathbb EJ>1.19$, contradicting the upper bound. This proves the theorem.

## A finite-gap consequence

In the notation of [the limiting theorem](Phase.md), the interpolated and rotating path obtained from any stationary process with gaps in $(a,b)$ and range $R$ is invariant up to common rotations, has speed at most $\pi$, and has range at most $\delta(R+2b)$. Its one-point law is uniform. Indeed, before deterministic rotation, each complete gap contributes exactly its length times the uniform circle average to the time integral of any continuous test function. At most two partial gaps contribute a bounded error on a long interval. Taking expectations and using stationarity before rotation proves the uniform marginal claim. Rescaling time by $c$ in the theorem therefore gives $\delta(R+2b)>c$. Passing to the infimum yields

$$
R_*(a,b)\ge\frac{1.00001}{1/a-1/b}-2b .
$$
