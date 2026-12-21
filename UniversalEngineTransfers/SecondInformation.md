# The sharp second-order information constant on an interval

For a probability measure $\nu$ on $[0,1]$, let $I_2(\nu)$ be the best constant in

$$
 \left|\int\phi''\,d\nu\right|^2\le I_2(\nu)\int\phi^2\,d\nu
 \qquad(\phi\in C_c^\infty(\mathbb R)).
$$

The derivatives use the whole line, including boundary effects. For sufficiently regular densities extended by zero this gives $\int (f'')^2/f$. For general background on these functionals see [Bobkov, Fisher-type information involving higher order derivatives](https://arxiv.org/abs/2412.10200).

**Theorem.** Set

$$
 T(a)=\int_0^\infty\frac{du}{\sqrt{u(1+a^2+au+u^2/3)}}.
$$

Then

$$
 \boxed{J_2=\min_\nu I_2(\nu)=16\left(\max_{a\in\mathbb R}T(a)\right)^4.}
$$

Both extrema are attained uniquely. Below we give the minimizing density by an ordinary differential equation. In particular, for fixed finite probability lists with identical entropies but information variances differing by $\Delta\ne0$, the [optimal sorted overlap](InformationMoments.md) with a common auxiliary of length at most $N$ satisfies

$$
 \lim_{N\to\infty}(\log N)^4(1-B_N)=\frac{\Delta^2}{2}\left(\max_a T(a)\right)^4.
$$

## The dual test

Let $y_a$ solve

$$
 2y''=y^2+1,\qquad y(0)=a,\qquad y'(0)=0.
$$

It is even, strictly convex and on the positive half of its domain satisfies

$$
 y_a'=\sqrt{P_a(y_a)},\qquad
 P_a(z)=(z^3-a^3)/3+z-a.
$$

Separation gives precisely $T(a)$ for the time to reach infinity, after putting $z=a+u$. The quadratic form $a^2+au+u^2/3$ is positive definite, so the integral is finite, tends to zero at either infinity by dominated convergence, and is differentiable in $a$ by local domination of the differentiated integrand. Fix a maximizer $a$, write $T=T(a)$ and let $b=2T$.

For every smooth test $v$ the dual inequality implies

$$
 I_2(\nu)\ge\int (2v''-v^2)\,d\nu.
$$

For $0<c<b$ take $v_c(x)=c^2y_a(c(x-1/2))$ on a neighborhood of $[0,1]$, cutting off smoothly beyond. This gives the lower bound $c^4$ for every measure. Send $c$ up to $b$.

## Constructing the density

Write $y=y_a$ and $w(t)=\partial_a y_a(t)$ evaluated at the maximizer, defined on $(-T,T)$ by smooth dependence for ordinary differential equations. Thus $w''=yw$, $w(0)=1$, $w'(0)=0$. We need positivity and boundary decay. For $0<t<T$ differentiate

$$
 T(a)-t=\int_{y_a(t)}^\infty P_a(z)^{-1/2}\,dz .
$$

Since $T'(a)=0$, the result is

$$
 w(t)=\frac{1+a^2}{2}\sqrt{P_a(y(t))}
             \int_{y(t)}^\infty P_a(z)^{-3/2}\,dz >0.
$$

Here the lower limit stays strictly above $a$ locally and the integrands and their parameter derivatives have integrable tails. By $P_a(z)\sim z^3/3$ the tail formula for $T-t$ gives $y(t)\asymp (T-t)^{-2}$ and then $w(t)\asymp y(t)^{-2}\asymp (T-t)^4$. Also $y'(t)=O((T-t)^{-3})$ and $w''=yw=O((T-t)^2)$. Thus $w'$ has a finite limit at the end, necessarily zero by the decay of $w$, and $w'=O((T-t)^3)$. Evenness gives the other end.

Normalize $w(b(x-1/2))$ to have integral one on $(0,1)$, calling the density $f$. On the interior it satisfies $f''=vf$ where $v=b^2y(b(x-1/2))$. The endpoint estimates give $\int v^2f<\infty$, and both $f$ and $f'$ vanish at the ends. Hence integration by parts against smooth tests gives $I_2(f\,dx)\le\int v^2 f$. A second integration by parts, now with the singular $v$, gives

$$
 b^4=\int (2v''-v^2) f=\int (2vf''-v^2 f)=\int v^2 f.
$$

Indeed $v'f$ and $vf'$ tend to zero at each end and all integrands are integrable. This proves attainment and the value.

## Uniqueness

Let $\nu$ attain the minimum. There are no atoms, since testing at any point $x_0$ with $t^2\psi((x-x_0)/t)$ for smooth compactly supported $\psi$ with $\psi''(0)=1$ gives a vanishing right hand side as $t\downarrow0$, and bounded convergence detects the atom on the left.

For any $\phi\in C_c^\infty(0,1)$ use $v_c+\lambda\phi$ in the dual test and send $c$ up to $b$. The constant term tends to $b^4$ and the linear coefficient must vanish, since the inequality holds for both signs and all magnitudes of $\lambda$. Thus $\nu''=v\nu$ on the interior as distributions. To see directly that this is a classical density, on any compact subinterval with nonempty interior take the continuous function

$$
 g(x)=\int (x-t)_+ v(t)\,d\nu(t)
$$

integrated over that subinterval. Its second derivative there is $v\nu$ in the interior. The distribution $\nu-g\,dx$ therefore has affine density there, by integrating twice. This gives a continuous density, then a classical twice differentiable one by the equation.

Two independent solutions on the interval are $f$ and $y'(b(x-1/2))$, by differentiating the equation for $y$. Their parity and nonzero initial data give independence. The second solution is not integrable at either end, so only the first can occur. Normalization gives uniqueness. Finally, another maximizer of $T$ must give this same positive density, and its value is recovered as $f''(1/2)/(b^2 f(1/2))$. This proves both uniqueness claims. $\square$

As a consequence the scaled log measures of every asymptotically optimal auxiliary for an order-two pair converge weakly to $f\,dx$, by the subsequence lower bound in the [shared catalyst theorem](SharedCatalysts.md).
