# One homogeneous quadratic vector field with a complete stability problem along a segment

**Theorem.** There is a single homogeneous quadratic vector field with integer coefficients, in fixed finite dimension, with a straight line of equilibria $E(p)$ rational affine in $p$. On the compact segment $0\le p\le1$ its Lyapunov stable points are precisely

* every point except $E(0)$ and the points $E(1/(a+1))$, $a\in\mathbb N$, together with
* those $E(1/(a+1))$ for which $a$ belongs to a fixed $\Sigma^0_2$-complete set.

In particular even for **this one field**, stability at an input rational equilibrium on the segment is $\Sigma^0_2$-complete. All those equilibria have the same quadratic part after translation. The linearization at each has no eigenvalues of positive real part.

Equivalently there are fixed integer maps $Q,L_0,L_1$, with $Q$ homogeneous quadratic and $L_i$ linear, such that stability **at zero** of
$$
 \dot x=Q(x)+(L_0+aL_1)x
$$
is $\Sigma^0_2$-complete. Here one translates by $(a+1)E(1/(a+1))$, which can be taken integral and affine in $a$. Positive scaling preserves stability of equilibria of homogeneous fields.

These statements concern nonzero equilibria of the homogeneous field. They leave open stability at the origin for homogeneous quadratics, discussed in [Shevchenko, Liu and Liu, §11.3](https://arxiv.org/abs/2610.12434). The proof uses [Haibo Lu, Theorem 1.1](https://hexagonmath.org/pdf/2612.08900v1#page=2) as a preprint input. That theorem supplies integer homogeneous fields $G,H$ of degree 143 on $\mathbb R^4$ for which stability of $G+aH$ at zero has the stated completeness. We do not need estimates on the simulation inside that theorem.

## 1. Two frequencies and a slow clock

First construct a polynomial field of higher degree. Use one constant coordinate $p$, two complex coordinates $w,z$ (pairs of real coordinates), two real coordinates $e,I$ and a vector $x\in\mathbb R^4$. The equilibrium under test has all coordinates except $p$ zero. In a neighborhood of the segment use the equations
$$
 \dot w=ipw,\qquad \dot z=i(1-p)z,\qquad
 \dot e=-e^3,\qquad \dot I=e^2(q-I),\qquad
 q=\frac{\operatorname{Re}z}{2-\operatorname{Re}w},
$$
$$
 \dot x=e^2 I^2 F_p(x),\qquad F_p=pG+(1-p)H .
$$
Multiply everything by $2-\operatorname{Re}w$ to get the actual polynomial field. This is a positive bounded change of speed with bounded inverse for $|w|<1$, so use the displayed time. All coefficients are rational and dependence on $p$ is affine.

For $e(0)\ne0$ put
$$
 \tau=\int_0^t e^2\,dt=\tfrac12\log(1+2e(0)^2t),\qquad
 s=\int_0^\tau I(v)^2\,dv.
$$
Then $x$ follows $F_p$ for time $s$. With $e(0)=0$ both $I,x$ are constant. All auxiliary coordinates stay small uniformly in time for small starting coordinates since the two moduli are constant, $|e|$ is nonincreasing and $dI/d\tau=q-I$.

For $p$ near a fixed positive $p_*$, the primitive of $q$ is uniformly bounded unless $(1-p_*)/p_*$ is integral. Indeed expand $(2-\operatorname{Re}w)^{-1}$ by the geometric series. Its Fourier coefficients at frequencies $kp$ have uniformly bounded absolute sum for $|w|\le1$, by the binomial formula. Multiplication by $\operatorname{Re}z$ shifts them by $\pm(1-p)$. All frequencies stay separated from zero locally except the resonant pair. Near $p_*=1/(a+1)$ the exceptional frequencies have absolute value $(a+1)|p-p_*|$. Thus for $0<\delta=|p-p_*|$ small,
$$
 \sup_t\left|\int_0^t q(v)\,dv\right|\le C_*/\delta .
$$
At a nonresonant point use the same bound with $\delta=1$ throughout a small neighborhood.

For initial auxiliary magnitudes at most one the variation of constants formula gives
$$
 I(\tau)=e^{-\tau}\left[I(0)+e(0)^2\int_0^{t(\tau)}
 (1+2e(0)^2v)^{-1/2}q(v)\,dv\right].
$$
By integration by parts against the decreasing weight and the elementary bound $|I|\le1$, this implies
$$
 |I(\tau)|\le\min(1,C'_* e^{-\tau}/\delta),\qquad
 s\le C''_*+\log(1/\delta).
$$

At exact resonance choose arbitrarily small positive real starting $w,z$ and nonzero $e$. The signal $q$ has strictly positive mean. Indeed the coefficient at harmonic $a$ of the reciprocal is positive by the term of order $a$ in its geometric series and nonnegativity of all Fourier coefficients, including at $a=0$. The zero-mean periodic remainder has bounded primitive, so its contribution to $I$ tends to zero by the same integration by parts. Thus $I$ tends to the positive mean and $s$ covers all nonnegative times.

## 2. Stability in the full ambient space

Exact resonance therefore transfers instability of $F_{p_*}=p_*(G+aH)$ to the indicated equilibrium, by reproducing arbitrarily small initial conditions escaping a fixed ball. This transfer uses finite escaping segments only.

Conversely suppose the resonant field is stable. In any sufficiently small ball of radius $r$ its Lipschitz constant is at most $1/2$ by homogeneity. Choose $x(0)$ so small that the reference orbit for $F_{p_*}$ remains within $r/4$. Up to first exit from the ball, the orbit for $F_p$ with the same starting point differs from this reference at time $s$ by at most
$$
 2\delta \sup_{|y|\le r}|(G-H)(y)|\,(\exp(s/2)-1)
 \le C_r\sqrt\delta.
$$
This follows from Gronwall and the clock estimate. For all sufficiently small detunings this rules out exit, and exact tuning was already covered. At a nonresonant point a uniform finite time bound and continuous dependence at zero suffice. Together with auxiliary stability these are full Lyapunov assertions, including perturbation in $p$.

At $p=0$ take resonant parameters tending to zero with unstable index. For each such parameter, homogeneity of $F_p$ lets its escaping segments reach radius one starting arbitrarily close to zero, by spatial scaling with corresponding time change. The auxiliary starts at that parameter can also be arbitrarily small. Thus $E(0)$ in this preliminary system is unstable. There are unboundedly many unstable indices by completeness.

## 3. Quadratic realization preserving stability on the segment

Here is the local reduction in detail. Write the polynomial field as $\dot u=f(p,u)$, $f(p,0)=0$, with $p$ constant. Include new variables $y_\alpha$ for all monomials in $(p,u)$ of degrees two through the degree of $f$ involving at least one $u$ and at most one $p$. Degree-one symbols mean the original coordinates. Express $f$ as a linear form $A(y)$ in the enlarged coordinates, including degree one. For each new variable choose a factorization into one original variable $x_i$ and a lower monomial $y_\beta$, where $x=(p,u)$. Write $A^*=(0,A)$, and use
$$
 \dot x=A^*(y),\qquad
 \dot y_\alpha=\sum_{j: \alpha_j>0}\alpha_j y_{\alpha-e_j}A^*_j(y)
             -K(y_\alpha-x_i y_\beta).
$$
All required lower symbols exist. These equations have degree at most two and preserve the exact graph by differentiation. All lifted segment coordinates except $p$ are zero.

Set $d_\alpha=y_\alpha-x^\alpha$, zero for degree one. Their equations are
$$
 \dot d_\alpha=-K d_\alpha+Kx_i d_\beta+
 \sum_{j: \alpha_j>0}\alpha_j d_{\alpha-e_j}A^*_j(y).
$$
In a fixed compact tube $|p|\le2, |u|\le1, |d|\le1$ all off-diagonal coefficients are bounded for each $K$. The strict triangular order by degree yields
$|d(t)|\le C_K e^{-Kt/2}|d(0)|$
while in the tube. Indeed successive integrations give an exponential times a fixed polynomial in $t$. In the base coordinates this produces an additive error of size at most $C'_K e^{-Kt/2}|d(0)|$.

Extend the base field by a smooth compact cutoff agreeing on that base tube, with global Lipschitz constant $J$ independent of $K$, and denote its flow by $\Phi_t$. Choose an integer $K>2J+2$. Up to any proposed first exit time $T$, the exact orbit ending at $x(T)$ stays within
$$
 \int_t^T e^{J(v-t)}C'_K e^{-Kv/2}|d(0)|\,dv
 \le \frac{C'_K e^{-Kt/2}}{K/2-J}|d(0)|
$$
of $x(t)$ for $0\le t\le T$, by differentiating $\Phi_{t-v}(x(v))$. If the base equilibrium is stable, this exact orbit starts close enough to stay in any prescribed small neighborhood whenever the original perturbation is sufficiently small, independently of $T$. The error bound and the defect estimate preclude first exit from a slightly larger neighborhood. This proves stability in all variables. The invariant graph gives the converse. The linearization in graph coordinates has base block with imaginary or zero spectrum and transverse block triangular with diagonal $-K$.

Finally homogenize to degree two with a constant variable $h$, taking the segment at $h=1$. In $h>0$ division of the other coordinates by $h$ gives precisely the preceding system with speed multiplied by $h$. This proves stability equivalence also under changes in $h$. Clearing denominators finishes the construction. The rational segment index set has the asserted upper bound by the classification in the theorem, since recognizing reciprocals of positive integers on rational input is decidable. Hardness follows by the displayed parametrization.

