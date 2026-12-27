# Stability at the origin of homogeneous quartics with bounded complete orbits

**Theorem.** There are two fixed homogeneous quartic vector fields $F_0,F_1$ with integer coefficients in a fixed finite dimension for which
$$
 \{a\in\mathbb N:0\text{ is Lyapunov stable for }\dot X=F_0(X)+aF_1(X)\}
$$
is $\Sigma^0_2$-complete under computable many-one reductions. For **every** input all solutions exist and are individually bounded on the entire real time axis. There is a common conserved positive semidefinite quadratic form of corank one. The exceptional coordinate is a scalar additive integral over the other coordinates with finite total variation on each complete orbit.

This is stability at the origin, with no linear terms. Even-degree dynamics reverse under the antipodal map. This earlier quartic argument respects the reversal. For the subsequent quadratic construction see [Reversal](Reversal.md). See [Shevchenko, Liu and Liu, §§5 and 11.3](https://arxiv.org/abs/2610.12434) for the Veronese method and the even-degree difficulty, and [Lu, Theorem 1.1](https://hexagonmath.org/2612.08900v1#page=2) for a four-dimensional odd-degree result. No simulation theorem for differential equations is assumed. The arithmetic input is the Davis–Putnam–Robinson–Matiyasevich theorem.

## 1. An integral on a sphere

We first build a rational polynomial field $V_a(x)=A_a(x)x$ and an observable $G(x)$ on a Euclidean unit sphere. The skew matrix $A_a$ is homogeneous of degree $2m$ with integer-parameter affine dependence and $G$ is a sum of squares of forms of degree $m$. For all inputs, the integral of $G$ on each complete orbit is finite. Its supremum over all orbits is finite exactly on a $\Sigma^0_2$-complete set.

Let $W_a$ be the computably enumerable subsets of $\mathbb N$ in a standard enumeration. Finiteness of $W_a$ is $\Sigma^0_2$-complete. Indeed boundedness of the enumeration has this form, and given $\exists k\,\forall t\,R(a,k,t)$ with decidable $R$, enumerate each $n$ for which every $k<n$ has a counterexample. Choose an integer polynomial $P$ of degree $d\ge1$ whose integral zeros $(a,n,\ldots)$ project precisely onto $n\in W_a$, requiring $a,n\ge0$ by four squares. Use its homogenization $P^h(r,b)$, with $b=(b_0,b_1,\ldots)$.

Freeze real coordinates $r,c,b$. Take complex oscillator coordinates (pairs of reals), each satisfying $\dot z=i\omega z$ at its indicated frequency. A common oscillator $w$ has frequency $rc$. For each coordinate $b_j$ take an oscillator of frequency $2b_jc$ and signal
$$
 q_j=\frac{\operatorname{Re} z_j}{2-(\operatorname{Re} w)^2}.
$$
Add two further oscillators with frequencies $(b_0-ar)c$ and $P^h(r,b)^2$, using their real parts directly as signals. Use the index $j$ for the entire finite signal list. On the sphere every signal has magnitude at most one.

Use a clock pair and write $g=y^2$:
$$
 \dot x_0=c y^4,\qquad \dot y=-c x_0 y^3 .
$$
For a separate pair $(u_j,v_j)$ per signal prescribe
$$
 \dot u_j=g v_j^2(q_j-u_j),\qquad
 \dot v_j=-g u_j v_j(q_j-u_j),\qquad J=\prod_j u_j^2 v_j^2.
$$
Finally take a pair $(s,t)$, where $t$ now denotes a coordinate. Put $L=2d+4$ and set
$$
 \dot s=c r^{L+2}gJt^2,\qquad
 \dot t=-c r^{L+2}gJst,\qquad
 G_0=c^2 r^L b_1^2 gJt^2 .
$$
Every pair has constant norm. These rational equations are smooth and complete on the sphere. We use $\theta$ for time.

If $cr=0$, the observable vanishes. Otherwise its integral over any time interval is exactly
$$
 |c| (b_1/r)^2\,|\Delta s|\ \le\ 2 |c| (b_1/r)^2. \tag{1}
$$
This proves individual two-sided finiteness. It remains to distinguish uniform boundedness.

## 2. Mismatches give a uniform bound

When $cr\ne0$, each signal of the first group has a primitive bounded by $2/\Delta$ if
$\Delta=2|c|\,\operatorname{dist}(b_j,r\mathbb Z)>0$.
Indeed the reciprocal denominator has an absolutely convergent Fourier expansion supported on multiples of $2rc$ with coefficient absolute sum at most one. Expand by the geometric series and use the binomial formula for powers of cosine. Multiplication by the real oscillator shifts frequencies by $\pm2b_jc$. For the last two signals use the absolute frequency as $\Delta$.

For any signal with positive separation, on any finite interval,
$$
 \int gJ\,d\theta
 \le\int g u_j^2 v_j^2\,d\theta
 \le 1+\left|\int g u_j v_j^2 q_j\,d\theta\right|
 \le 1+\frac{C}{|c|\Delta}. \tag{2}
$$
The middle inequality follows by differentiating $u_j^2/2$. For the last one integrate by parts. The total variation of $g$ is at most two since $x_0$ is monotone and $g$ is a constant minus $x_0^2$. The derivative of $u_jv_j^2$ is bounded by $6g$, and $\int g^2\,d\theta\le2/|c|$ by the clock equation. The constant $C$ is absolute.

Fix a sufficiently small positive constant $\eta$ depending on $P,a$. If any separation is at least $\eta |c||r|^L$, (2) bounds the entire integral of $G_0$ by $1+C/\eta$. Otherwise there is an integer tuple $k$ with
$$
 \|b-rk\|_\infty\le\eta |r|^L,\qquad
 |b_0-ar|\le\eta |r|^L,\qquad
 |P^h(r,b)|\le\sqrt{\eta}|r|^{d+2}.
$$
Thus $k_0=a$. On the fixed box of coordinate magnitudes at most two the derivative of $P^h$ is bounded, and therefore
$$
 |r|^d |P(k)|\le \sqrt{\eta}|r|^{d+2}+C_P\eta |r|^L.
$$
Taking $\sqrt\eta+C_P\eta<1$ forces $P(k)=0$. If $W_a$ is finite then $k_1$ is bounded, so (1) bounds the remaining cases uniformly.

## 3. Exact tuples give arbitrarily large gain

For $n\in W_a$ take an integral witness $k=(a,n,\ldots)$ and set $b=rk$ for some sufficiently small $r>0$. Give $c$ and the initial $t$ fixed positive values independent of $k$, with $s=0$. Start the oscillators at small positive real amplitudes, and start $u_j=0$ with each $v_j$ fixed positive and greater than twice the amplitude of the corresponding signal oscillator. These constants can be chosen simultaneously with total squared norm less than $1/2$ before including $r,b$ and the clock. Use the remaining norm on the clock with $x_0=0,y>0$.

Every signal has positive time mean. For the first group the geometric expansion contains the strictly positive cosine coefficient at harmonic $2|k_j|$ of the common oscillator, and no coefficient of opposite sign, with constant coefficient positive as well. The remaining oscillators are stationary.

The clock has $\int_0^\infty g\,d\theta=\infty$, since $y^{-2}$ has derivative $2cx_0\le2c$ and $y$ never reaches zero at a finite time. In the resulting time $\tau=\int_0^\theta g\,d\theta$ each $u_j$ stays within the absolute signal bound by the inward sign of its derivative. Thus $v_j^2$ stays bounded away from zero. Write $\bar q_j>0$ for the signal mean. In ordinary time,
$$
 (u_j-\bar q_j)'=-g v_j^2(u_j-\bar q_j)+g v_j^2(q_j-\bar q_j).
$$
The last term has a converging improper integral. Indeed the mean-zero periodic factor has bounded primitive, $g$ tends to zero by clock monotonicity and square integrability, and $g v_j^2$ has finite variation by the same estimates as in (2). Consequently $u_j\to\bar q_j$. To see this directly, variation of constants kills the initial contribution since $\int g v_j^2=\infty$, and convolution of the late forcing against the increasing exponential kernel is bounded by twice the supremum of its late interval integrals, by integration by parts.

It follows that $\int_0^\infty gJ\,d\theta=\infty$. Hence $s$ increases to its pair radius, the chosen initial value of $t$, since $t^2$ is that squared radius minus $s^2$. By (1) the forward integral of $G_0$ is a fixed positive constant times $n^2$. This gives the required unboundedness.

Multiply the vector field and the observable by the same positive square $(2-(\operatorname{Re}w)^2)^2$ to clear denominators without changing integrated values. All pair rotations have even polynomial angular speeds, and the new observable is a polynomial square. Homogenize the skew entries to a common even degree $2m$, and the square root of the observable to degree $m$, choosing $m$ sufficiently large with the correct parity, using powers of the squared norm. The square root is a monomial times the even denominator. This gives $A_a,G$ as asserted, preserving all sphere conclusions.

## 4. A conservative quartic lift

Let $V=\operatorname{Sym}^m(\mathbb R^N)$ for the sphere dimension $N-1$ in Section 1, with the tensor metric and rational orbit-sum basis. Write $v(x)=x^{\otimes m}$ and $M=v(S^{N-1})$ on the unit sphere of $V$. Choose a quadratic skew matrix $\widetilde A_a(z)$ on the original space by lifting each degree $2m$ monomial in $A_a$ to the product of two degree $m$ coordinates, preserving skew symmetry. Its sum of infinitesimal actions in the $m$ slots gives a skew operator $B_a(z)$ on $V$ with
$$
 B_a(v(x))v(x)=Dv_x V_a(x).
$$
Similarly $G(x)=Q(v(x))$ for a nonnegative quadratic form $Q$ by lifting its square root linearly.

Take $E$ to be the sum of squares of the two-rowed minors of the first flattening of $z$. On the unit sphere its zero set is $M$ for odd $m$, and $M\cup(-M)$ for even $m$. Indeed rank one forces each slot into the same line by symmetry. These are smooth embedded loci, using the projective quotient for even $m$, by injectivity modulo the indicated signs and injectivity of the derivative on sphere tangents. The spherical Hessian of $E$ is positive definite normal to the zero locus. At $e_1^{\otimes m}$ the linearized minors force every entry with first index different from 1 and at least one further index different from 1 to vanish. Symmetry leaves just radial and first derivative directions. This calculation transports by orthogonal basis change, since the minors transform by exterior powers. At common zeros the Hessian is twice the sum of squares of the linearizations.

With $K$ a large positive integer consider the cubic
$$
 U_a(z)=B_a(z)z-K(1+a)\nabla E(z).
$$
Here the gradient is for the ambient tensor metric. On the unit sphere the angular equation is
$$
 u'=B_a(u)u-K(1+a)\nabla_S E(u).
 \tag{3}
$$
We take $m$ even throughout this lift. To arrange this **before** homogenization, replace $L$ by $L+2$ throughout Sections 1–3 if the square root has odd parity. The proof is unchanged since it uses only even $L\ge 2d+4$. There is now a linear form $\ell$ with $\ell(v(x))=|x|^m$.

Add two real variables $h,Y$ and use the homogeneous quartic system
$$
 \dot z=hU_a(z),\qquad
 \dot h=4K(1+a)E(z),\qquad
 \dot Y=h\ell(z)Q(z). \tag{4}
$$
The identity $z\cdot\nabla E=4E$ proves conservation of $|z|^2+h^2$. In particular the base is complete and $Y$ exists at every finite time. The coefficient dependence is affine and a common positive integer factor clears all denominators.

On a piece with $h>0,z\ne0$, set $R=|z|,u=z/R$ and $d\theta=h R^2\,dt$ in physical time $t$. Then (3) holds and
$$
 R'=-4K(1+a)R E(u),\qquad Y'=R\ell(u)Q(u).
$$
For $h<0$ read the piece backwards and use the same formulas with increasing $\theta$ in that orientation. Because $h$ is nondecreasing, any segment splits into at most two such pieces and a possible zero interval where $Y$ is constant. The case $z=0$ is stationary.

## 5. Tracking and integral control

Write $M_0=M\cup(-M)$. In a sufficiently small fixed closed tube about $M_0$ use intrinsic distance $d_0$ and nearest-point projection $\pi$. The normal Hessian calculation and Taylor expansion give
$$
 E=O(d_0^2),\qquad
 \langle\nabla_S d_0^2,\nabla_S E\rangle\ge c_0d_0^2,\qquad
 D\pi\,\nabla_S E=O(d_0^2)
$$
with $c_0>0$. The last estimate holds because the first-order term is normal and is killed by the projection differential at the base point. Since $b(u)=B_a(u)u/(1+a)$ is tangent to $M_0$ there, $b(d_0^2)=O(d_0^2)$. All bounds are uniform in $a\ge0$ by affine dependence after division by $1+a$.

In time $s=(1+a)\theta$, for sufficiently large $K$ the tube is forward invariant with $d_0(s)\le d_0(0)e^{-\lambda s}$ from entry, where $\lambda$ can be made arbitrarily large. For $y=\pi(u)$ one has $|y'-b(y)|\le C_K e^{-\lambda s}$ in this time. The flow $\phi_s$ of $b$ on $M_0$ has derivative bounded by $e^{J|s|}$ with $J$ uniform by the variational equation. Choose $K$ so $\lambda>J+1$. Then for $t\ge s$ the curve $\phi_{s-t}(y(t))$ has speed at most $C_K e^{J(t-s)-\lambda t}$. The limit is a true orbit by the flow law, within $C_K e^{-\lambda s}/(\lambda-J)$ of $y(s)$. This argument uses the complete forward angular extension from entry even when the physical piece covers only a finite angular interval.

On $M_0$ the true orbits are the Veronese images or negatives of the Section 1 trajectories with the prescribed time scaling, by uniqueness and oddness of $B_a(u)u$. Thus $Q$ is integrable on each tracked forward trajectory in $\theta$ time, uniformly over starting points when $W_a$ is finite. The exponentially small distance gives the same conclusion within the tube by Lipschitz continuity. Multiplying by $R|\ell(u)|$ costs at most a constant times the starting radius.

Outside the tube $E$ has a strictly positive minimum. Thus $\int R\,d\theta$ before entry is at most a fixed multiple of the starting radius, by the radial differential equation. For finite $W_a$ these estimates on arbitrary finite pieces give a uniform bound by a constant times $\sqrt{|z(0)|^2+h(0)^2}$ for the total variation over the entire time axis. This gives Lyapunov stability at zero.

For individual finiteness with infinite $W_a$, a piece with finite lower endpoint in angular time is covered by the same argument, extending the angular solution to that endpoint if necessary. If instead the angular interval extends to $-\infty$, fix any interior angular time $\theta_0$. The integral of $E$ from $-\infty$ to $\theta_0$ is finite by integrating the logarithmic radial derivative and using $0<R(\theta_0)\le R(\theta)\le\sqrt{|z(0)|^2+h(0)^2}$ for earlier times. Thus there are arbitrarily early times in the tube. Its forward exponential contraction forces $u(\theta_0)\in M_0$. The entire piece is then in $M_0$, where (1) gives individual integrability in both directions. This proves the two-sided assertion even for an unstable origin.

Conversely take $h=1$ and $z=v(x)$ with $|x|=1$. Then $R=1$, $h$ stays fixed and $\ell(u)=1$. Thus the shear realizes precisely the original integrals. For infinite $W_a$ these give unbounded amplification from bounded initial data, implying instability by homogeneous rescaling. Finally the general upper bound is $\Sigma^0_2$: stability of a homogeneous field is equivalent to one integer bound on all trajectories from the unit ball. For each proposed bound, a strict violation is enumerable by rational starts and rational times using effective finite-interval approximation with a Lipschitz cutoff outside a larger ball. A finite-time blowup would cross every bound. This proves completeness.

