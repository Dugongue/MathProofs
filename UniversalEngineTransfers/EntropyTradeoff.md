# The price of nearly optimal entropy conversion

Use the dual energies $I_d$ of [shared catalysts](SharedCatalysts.md). For each integer $d\ge2$ put

$$
 T_d(\epsilon)=\min\{I_d(\nu):I_1(\nu)\le 4\pi^2+\epsilon\},
$$

over probability measures on $[0,1]$. For all sufficiently small $\epsilon>0$ there are constants $0<c_d<C_d<\infty$ such that

$$
 c_d\,\epsilon^{-(2d-3)}
 \ \le\ T_d(\epsilon)\ \le\
 C_d\,\epsilon^{-(2d-3)}.
$$

Thus permitting an additive $\epsilon$ above the best normalized entropy-loss constant costs order $\epsilon^{-1}$ in the variance-loss constant and $\epsilon^{-3}$ at the next order. The limits here concern fixed $\epsilon$ as catalyst size tends to infinity, followed by $\epsilon\downarrow0$. The same construction attains all these orders at once.

## Lower estimate

First take a smooth probability density $f$ as in the smoothing argument of the moment law. Put $w=\sqrt f$ and $s(u)=\sqrt2\sin(\pi u)$. We use only that $w$ has zero endpoints, norm one and

$$
 \|w'\|_2^2\le \pi^2+\epsilon/4 .
$$

Write $w=a s+h$ with $h\perp s$ and $a\ge0$. By the sine expansion $\|h'\|_2^2\ge4\pi^2\|h\|_2^2$. Hence

$$
 \tfrac34\|h'\|_2^2\le\|h'\|_2^2-\pi^2\|h\|_2^2\le\epsilon/4.
$$

Since $(1-a)^2\le1-a^2=\|h\|_2^2$, this gives $\|(w-s)'\|_2\le C\sqrt\epsilon$. Integrating from the left endpoint gives the stronger local control

$$
 |w(u)-s(u)|\le C\sqrt{\epsilon u}.
$$

Choose a smooth test $\psi$ supported in $(-1,1)$ with $\int_0^1 y^2\psi^{(d)}(y)\,dy\ne0$ as in [the rigidity argument](SharedCatalysts.md). Take $t=M\epsilon$ for a fixed sufficiently large $M$. Uniformly on $0\le y\le1$,

$$
 t^{-2}f(ty)=2\pi^2y^2+O(M^{-1/2}+t^2).
$$

This follows by comparing $w(ty)/t$ to $\sqrt2\pi y$ and squaring. Choosing $M$ first and then $\epsilon$ small, the integral against $\psi^{(d)}$ stays bounded away from zero. With $\phi(u)=\psi(u/t)$ the absolute derivative integral in the dual inequality is at least $c t^{3-d}$, while the square integral of the test is at most $C t^3$. This proves the lower bound for smooth profiles.

For arbitrary $\nu$ with finite energies of orders one and $d$, apply simultaneous smoothing with these energies increased by at most $\delta$. Use the smooth estimate with $\epsilon+\delta$ and send $\delta\downarrow0$. Infinite $d$th energy satisfies the lower estimate automatically.

## Matching upper estimate

Choose a smooth function $\theta$ on $(0,\infty)$ with values in $(0,1]$ equal to $e^{-1/y}$ for $y\le1/3$ and one for $y\ge1$, using a smooth cutoff between the two. Put

$$
 w_t(u)=s(u)\theta(u/t)\theta((1-u)/t),
 \qquad f_t=w_t^2/\|w_t\|_2^2 .
$$

For $t<1/3$ the discarded squared norm is $O(t^3)$. On the modified intervals $w_t'$ is uniformly bounded because $s$ there is $O(t)$ and $\theta'$ is bounded. Consequently $I_1(f_t\,du)\le4\pi^2+C t$. Integration by parts applies for every order after extension by zero, since all endpoint derivatives vanish.

On $[t,1-t]$ the $d$th derivative of $f_t$ is bounded, and $f_t$ is comparable to the squared distance to the nearer endpoint. The integral of $(f_t^{(d)})^2/f_t$ there is $O_d(t^{-1})$. On the left end write $f_t(ty)=t^2 b_t(y)$, $0<y<1$. Then

$$
 b_t(y)=\frac{2}{\|w_t\|_2^2}
 \left(\frac{\sin(\pi ty)}{t}\right)^2\theta(y)^2 .
$$

These functions have uniformly bounded integrals of $(b_t^{(d)})^2/b_t$. On $[1/3,1]$ this follows from uniform derivative bounds and a positive lower bound. Near zero the denominator is at least $c y^2 e^{-2/y}$ and the numerator at most a fixed polynomial in $1/y$ times $e^{-4/y}$, by differentiation. Scaling back gives $O_d(t^{3-2d})$ at that end and the other end is identical. Taking $t$ a sufficiently small fixed multiple of $\epsilon$ proves the upper estimate for all $d$ with one profile. Weak compactness and lower semicontinuity give the minimum. $\square$

As a consequence the minimum of $I_1+\lambda I_d$ exceeds $4\pi^2$ by order $\lambda^{1/(2d-2)}$ as $\lambda\downarrow0$. For the upper bound take $\epsilon=\lambda^{1/(2d-2)}$. For the lower bound either the order-one excess is already at least this value or the lower estimate applies at this value.
