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

## Near the second-order optimum

There is a corresponding sharp tradeoff with the variance loss as the constrained quantity. For $d\ge3$,

$$
 \min\{I_d(\nu): I_2(\nu)\le J_2+\epsilon\}
 \asymp_d \epsilon^{5-2d}\quad(\epsilon\downarrow0).
$$

Write $g$ for the [second-order minimizing density](SecondInformation.md), $v=g''/g$, $J=J_2$. Using distance $x$ from the nearer endpoint on each half interval, $g(x)/x^4$ tends to a positive constant by the two tail integrals there and $P_a(z)\sim z^3/3$. Also $g^{(j)}=O_j(x^{4-j})$ for all fixed $j$. Indeed $v=O(x^{-2})$, $v'=O(x^{-3})$ and $2v''=v^2+J$ give $v^{(j)}=O_j(x^{-2-j})$ by differentiation. Now differentiate $g''=vg$ using the bounds for $g,g'$.

For smooth profiles $f$ with the high endpoint powers used in [simultaneous smoothing](SharedCatalysts.md), integration by parts gives

$$
 I_2(f\,du)-J=\int_0^1 (f''-vf)^2/f .
$$

The boundary terms vanish by those powers. Suppose this difference is at most $\epsilon<1$. Put $h=f/g$ and take $M=\sup f/(x^4+\epsilon x^3)$ over both half intervals. It is finite for these profiles. By $(g^2h')'=g(f''-vf)$ and Cauchy–Schwarz,

$$
 |g^2h'|\le\sqrt\epsilon\left(\int_0^x g^2f\right)^{1/2}
 \le C\sqrt{\epsilon M}(x^{13/2}+\sqrt\epsilon\,x^6).
$$

Here the integral starts at the nearer endpoint. Since $g$ is comparable to $x^4$, integration up to the midpoint yields

$$
 |h(x)-h(1/2)|\le C\sqrt M(\sqrt{\epsilon/x}+\epsilon/x).
$$

The midpoint value is bounded because $\|f''\|_1\le\sqrt{J+1}$ and $f,f'$ vanish at zero. Multiplying the resulting bound on $h$ by $g/(x^4+\epsilon x^3)$ gives $M\le C(1+\sqrt M)$, hence $M$ is uniformly bounded. Integrating the difference against $g$ gives $|h(1/2)-1|\le C\sqrt\epsilon$ by normalization. In particular $\|f-g\|_1\le C\sqrt\epsilon$.

Take $t=L\epsilon$ for a sufficiently large fixed $L$. Uniformly on $0<y\le1$ at the left endpoint we have

$$
 t^{-4}f(ty)=c y^4+O(L^{-1/2})+o(1),
 \qquad c=\lim_{x\downarrow0}g(x)/x^4 ,
$$

since $y^4$ absorbs the singular factors in the ratio bound. Choose a smooth test $\psi$ supported in $(-1,1)$ with $\int_0^1 y^4\psi^{(d)}(y)\,dy\ne0$. Use a nonzero nonnegative bump in $(0,1)$ for $d=3,4$ and a nonzero derivative of order $d-5$ at zero for $d\ge5$, by integration by parts. For $\psi(x/t)$ the absolute derivative integral in the dual inequality is at least a positive constant times $t^{5-d}$ and the squared test integral at most a constant times $t^5$. This proves the lower estimate, first for smooth profiles and then for measures by simultaneous smoothing.

For the upper estimate multiply $g$ by $\theta(x/t)^2$ at both ends with the same flat cutoff as above, and normalize. The removed mass is $O(t^5)$. On each end the rescaled density $t^{-4} f_t(ty)$ for $0<y<1$ is bounded below by a constant times $y^4\theta(y)^2$. Its derivatives of any fixed order in $y$ are bounded by $\theta(y)^2$ times a polynomial in $1/y$ independent of small $t$, by the derivative bounds on $g$. The rescaled energies are therefore bounded, giving endpoint costs $O_j(t^{5-2j})$. At order two the unchanged interior costs at most $J$ before normalization, so $I_2\le J+Ct$. For $d\ge3$ the interior integrand is bounded by $C_d x^{4-2d}$ with integral $O_d(t^{5-2d})$. Taking $t$ a sufficiently small multiple of $\epsilon$ proves the upper estimate.

Thus an order-two optimal auxiliary cannot have bounded normalized loss at any higher order, by the shared catalyst lower bound. Balancing the two terms also gives $\min(I_2+\lambda I_d)-J_2\asymp_d\lambda^{1/(2d-4)}$ as $\lambda\downarrow0$.
