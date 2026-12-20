# Binary charts and bit cost for arbitrary collision-free trajectories

**Theorem.** With the parameters of [the separation estimate](Separation.md), positions at the target time to absolute error $2^{-p}$ can be computed in bit time polynomial in $N+p+B$ for nonzero centered angular momentum, or in $N+p+B_*$ using the actual inverse second separation in general, without requiring it as input. In particular, for nonzero centered angular momentum and polynomial precision, time is at most $2^{O(N)}$. A threshold problem needs a corresponding promise gap. The bound is polynomial in the **value** of the physical budget, which can be exponential in its bit length.

The regularization principle is classical. The following gives the chart, step count and precision argument explicitly. Use normalized units, replacing $p$ by $p+O(N+1)$ to restore physical units. Write $D$ for an upper estimate of the applicable budget. All polynomial constants below are uniform in $D$.

## Desingularizing a pair

Write $q,v,r,g,h,Y,V$ as in the separation proof for a fixed pair, with $r=|q|$. Denote by $F$ the difference of accelerations on the pair due to the third body and by $G$ the outer relative acceleration. The third-body vectors are $Y-m_j q/g$ and $Y+m_i q/g$ when $q=q_i-q_j$. Thus $F,G$ involve only external inverse cubes, analytic with polynomial bounds on an inverse-polynomial neighborhood. The exact equations are $\dot v=-gq/r^3+F$, $\dot V=G$.

Use a clock $dt/ds=r$ and state components
$$
 P=rv,\quad \sigma=q\cdot v,\quad
 e=(|v|^2-g/r)q-\sigma v .
$$
Primes denote $s$-derivatives. Direct differentiation gives
$$
 \begin{aligned}
 q'&=P,&P'&=2hq-e+r^2 F,\\
 r'&=\sigma,& \sigma'&=2hr+g+r q\cdot F,\\
 h'&=P\cdot F,& e'&=2(P\cdot F)q-(q\cdot F)P-r\sigma F,\\
 Y'&=rV,&V'&=rG,\qquad t'=r .
 \end{aligned}
$$
For example $e=v\times(q\times v)-gq/r$ in three dimensions, so the unforced derivative vanishes and the two force terms give the displayed formula. The identities
$$
 |P|^2=2hr^2+2gr,\qquad
 |e|^2=g^2+2h|q\times v|^2,\qquad r^2=q\cdot q
$$
bound the binary state using $|q\times v|^2\le |P|^2$. No division by the close distance occurs in this vector field. The output positions are linear combinations of $q,Y$ and the center. Choose an inverse-polynomial $\rho<\eta$ so small that on $r\le\rho$ we have $g+hr\ge g/2$ and $r''\ge g/2$, using the already established $h,F$ bounds.

## Uniform analytic steps

Use ordinary centered coordinates outside a binary episode. Enter a binary chart when a separation is below $\rho/2$ and leave when its radius exceeds $3\rho/4$. Approximate comparisons with errors less than $\rho/32$ are allowed. Deep initial data can be lifted directly with polynomially many input guard bits, since the initial nonzero rational separation is at least $2^{-O(N)}$ in normalized units. Every later chart change occurs with the active radius at least $\rho/4$ by the step bound below. All changes and their first two derivatives are polynomially bounded locally, in the sense of displacement for large position coordinates. In particular the inverse change $v=P/r$ is used only at exit.

On either chart use a common small dyadic step $\tau$ of inverse-polynomial size in its own clock. The real and complex neighborhoods needed here have inverse-polynomial radii. For ordinary charts every separation is at least $\rho/4$ and velocity is polynomially bounded by energy. For a binary chart the external separations have inverse-polynomial lower bounds, $|V|$ is polynomially bounded, and all inner variables are polynomially bounded. Absolute outer or ordinary positions can be very large. They occur in the forces only through $z/(z\cdot z)^{3/2}$ on vectors bounded away from zero, whose analytic branch and derivatives admit uniform bounds on balls of radius a small fraction of their real length. Thus large positions do not change the analytic step radius.

Explicitly, on a complex ball of radius $b$ with field bound $M$ and Lipschitz bound $K$, take $8\tau M<b/2$, $8\tau K<1/2$. The integral equation contracts on paths with displacement below $b/2$ on the disk of radius $8\tau$. Shrink the ball and step by further inverse-polynomial factors so ordinary pair lengths and binary $r$ change by less than $\rho/16$ over two steps and the binary estimates $g+hr>0$, $r''\ge g/4$ persist there. This argument supplies a constant-factor geometric Taylor tail and polynomial first and second derivative bounds for each step by Cauchy estimates. The continuation is local to the current chart.

For a final trial extending past the target time, $r$ remains nonnegative in the binary chart. The analytic identity $P\cdot P=2r(g+hr)$ extends from the physical side and the second factor is positive. For every subinterval of length $l$ in that real chart, integrate the tangent lower bound for $r$ at the midpoint to obtain
$$
 \Delta t=\int r\,ds\ge g l^3/96 .
$$
The linear part integrates to zero. This gives a uniform inverse modulus even at a near collision. A full step consumes at least $\min(\tau,g\tau^3/96)$ physical time. There are polynomially many steps and chart changes. The hysteresis rule controls the frozen exact trajectory corresponding to the computed sequence of choices, since all comparisons have slack. No search for the instant of minimum radius is needed.

## Endpoint and rounding

Fix a tolerance $\epsilon=2^{-C(p+N+\log(2+D))}$ with a sufficiently large constant. Maintain error below $\epsilon$ in states and clock, including dense output within a step. If computed step-end time is below $1-2\epsilon$, advance. Otherwise the endpoint either lies in the step or is at most $3\epsilon$ later in physical time. The doubled analytic interval covers it by the clock bound, taking $\epsilon$ small compared with the minimum step cost. Bisect on that interval with dense output, returning whenever computed time differs from one by at most $2\epsilon$. Otherwise comparisons are sound. After interval width $\epsilon$, the polynomial displacement bound suffices. The cubic inverse modulus costs at most a polynomial factor times $\epsilon^{1/3}$ in state accuracy. The construction only needs a collision-free physical solution through time one.

For $S=\operatorname{poly}(D)$ steps, local errors below $\epsilon/(2+K_1)^{S+2}$ suffice, where $K_1$ is a polynomial bound on the local maps including chart transitions. Induction along the actual branch sequence proves this even if nearby trajectories would choose different charts. This uses $\operatorname{poly}(D)+O(N+p)$ fractional bits. Whole parts require $O(N+\log(2+D))$ bits since outer speeds and binary sizes are bounded, and ordinary coordinates change by polynomially bounded increments.

Here are details of one bit implementation. Adjoin inverse external radii $u$ with $u'=-u^3 z\cdot z'$ in either clock. Recompute them at step starts. The resulting recurrences are polynomial of fixed degree, with rational coefficients after approximating the starting data by dyadics. Perturbing an initial inverse radius replaces $z\cdot z$ by $z\cdot z$ plus the constant defect $u(0)^{-2}-z(0)\cdot z(0)$. Even for large coordinates this costs at most $2^{O(N)}\operatorname{poly}(D)$ times the initial rounding error on the complex disk. Extra guard bits of order $N+\log(2+D)$ absorb it. Evaluate the Taylor recurrence exactly through degree polynomial in $D+N+p$, then round. If $Q$ clears starting denominators and coefficients, the denominator at order $k$ divides $k!Q^{1+Ck}$ by the multinomial formula and the recurrence division by $k+1$, with fixed $C$ larger than the degree. Numerators have polynomial bit length by the disk bounds. Rational convolution and bisection of square roots therefore suffice in the stated bit time. With an exponential physical budget, storing this full Taylor expansion is **not** the polynomial-space algorithm. See [the transport criterion](Transport.md).

## Removing the second-separation advice for the time bound

For arbitrary angular momentum try dyadic guesses $D=2,4,8,\ldots$ for $B_*$. This requires a **local** check on each attempt. Merely allowing a run to finish is not a success test. The following checks suffice.

First require the static summands (mass reciprocals, energy magnitude and initial outer speed) individually to be at most $2D$. Use approximations with slack, for example abort above an estimated $3D/2$ with error below $D/8$. Plan the local constants for an inverse second separation of $4D$. At the start of every step require the estimated second separation to be at least $3/(4D)$, with error less than $1/(16D)$. In a binary chart these are ordinary distances computed from $q,Y$, with the active separation obtainable as $|q|$. Shrink the uniform step so that each distance changes by less than $1/(8D)$ over two steps. This uses only a velocity bound in the active clock. The accepted step then stays above $1/(4D)$ in second separation, including the local continuation needed for endpoint interpolation.

There is no dependence on future clearance in this induction. At an accepted step start, the estimates for $V,h$ use only entries and external accelerations on the already validated prefix, by [the separation argument](Separation.md). Ordinary velocity bounds use the current energy and current pair distances. These give the local ball and displacement bounds before advancing. Approximation errors at the next check are controlled by the preceding accepted steps. Initialize exact input comparisons or their certified enclosures separately. Abort on a failed check or the corresponding polynomial step cap. Once $D\ge B_*$ the slack guarantees passage of every check, and the preceding proof guarantees termination. Any earlier successful attempt already gives the requested accuracy. Summing polynomial work through the first sufficient guess gives polynomial time in $N+p+B_*$ with no supplied bound. This doubling argument does not infer a bit-size bound for $B_*$ when angular momentum vanishes.
