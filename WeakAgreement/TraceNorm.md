# Trace norm from one vertical velocity record

Can the angles in the [approximation theorem for observation fibers](../ObservationFibers/Phase.md) be read from the fluid itself? We give one realization in which the same velocity record determines the fibers, the angles, and even the trace norm of the difference between second moments of statistical mixtures of inputs.

The new measurement is a positive average over a dyadic interval of time. It uses the actual nonlinear solution at the original input amplitude. Its normalization can grow arbitrarily slowly. Some growth is essential for mixtures. In fact, without amplification two mixtures at maximal trace-norm separation can have vertical velocities within $O(1/n)$ of each other **at every point of space and every positive time**, where $n$ is the number of states per mixture.

## 1. Results

Use unforced incompressible Navier–Stokes at viscosity one in $\mathbb R^3$. Take a small bounded linear map $L$ from the real Hilbert space $E=\ell^2(\mathbb N;\mathbb R)$ into horizontal solenoidal initial fields in $B^1_{2,\infty}$. Here the norm is the low-frequency $L^2$ norm below radius one plus the supremum of $2^j$ times the $L^2$ norm on the Fourier shell $2^j\le|\xi|<2^{j+1}$, $j\ge0$. Write $u_x$ for the global solution from $Lx$, $\|x\|\le1$, and $v_x(t)=u_{x,3}(t,0)$. The free vertical heat flow is identically zero.

Choose a positive attenuation $b$ near time zero in either of the following classes.

* $b(t)=t^\alpha$ for any $0<\alpha<1/2$.
* $b(t)=\ell(-\tfrac12\log t)$, where $\ell$ is smooth, positive, at most one, tends to zero at $+\infty$, has bounded derivatives of every order, and $(\log\ell)'\to0$ there. Take $\ell$ constant on the negative half-line.

For a scalar record $v$ set

$$
A_n v=
\frac{\displaystyle\int_{2^{-n-1}}^{2^{-n}}v(t)\,\frac{dt}{t}}
{\displaystyle\int_{2^{-n-1}}^{2^{-n}}b(t)\,\frac{dt}{t}},
\qquad
\mathcal D(v)=\limsup_{n\to\infty}|A_n v|.
\tag{1}
$$

Thus a normalized logarithmic time average is multiplied by the reciprocal average attenuation. In the second class this multiplier can diverge more slowly than any prescribed diverging sequence. Indeed take $\ell$ decreasing in successive smooth steps from $2^{-j}$ to $2^{-j-1}$, with flat ends, lengths tending to infinity, and each step starting sufficiently late that all dyadic intervals meeting the step and following it have prescribed bound at least $2^{2j+2}$. Stretching a fixed smooth transition gives the derivative conditions.

Let $I_j$ be any countable list of homogeneous real quadratics on $E$, each involving finitely many coordinates, and let $P_j$ be another such list. In the approximation application the $I_j$ are block masses and the $P_j$ are the admissibility equations.

**Theorem 1.** For every choice above there is one $L$ of arbitrarily small norm with the following properties.

1. The fields are smooth off the origin. At almost every Fourier radius $r$ their angular $L^2$ norm is $a(r)\|x\|$ for a fixed function $a$. In particular $L$ is a positive scalar times an $L^2$ isometry.
2. For all inputs in the unit ball,

$$
\begin{aligned}
v_x(t)-v_y(t)\to0\quad(t\downarrow0)
&\iff I_j(x)=I_j(y)\quad\text{for all }j,\\
v_x(t)=O(t^{-2})\quad(t\to\infty)
&\iff P_j(x)=0\quad\text{for all }j.
\end{aligned}
\tag{2}
$$

3. For any absolutely summable real weights $w_i$ and inputs $x_i$ in the unit ball,

$$
\boxed{\displaystyle
\mathcal D\left(\sum_i w_i v_{x_i}\right)
=\left\|\sum_i w_i\,x_i\otimes x_i\right\|_1 .}
\tag{3}
$$

Here $(x\otimes x)y=\langle y,x\rangle x$, and the norm on the right is the trace norm, the sum of singular values. More precisely the cluster set of the signed averages in (3) is the entire interval from minus the right side to plus that value. The formula also holds for integrals against finite signed Borel measures on the unit ball.

These mixtures are averages of records from separate initial states. They need not be the record from the average initial field. Formula (3) removes all dependence on the presentation of the second moment, including the choice of signs in a decomposition.

**Theorem 2.** For **every** sufficiently small map $L$ as above and every orthonormal family $(e_i)$ in $E$,

$$
\sup_{t>0,\ z\in\mathbb R^3}\sum_i |u_{e_i,3}(t,z)|
\le C\|L\|^2 .
\tag{4}
$$

Consequently the two uniform mixtures on the first and next $n$ states have second moments at trace-norm distance two, but their averaged vertical fields differ by at most $C\|L\|^2/n$ in the full space-time uniform norm. Thus even measurements on the entire vertical field with bounded uniform-norm gains cannot give a uniform lower Lipschitz bound in (3). Theorem 1 exhibits the transition for the dyadic averages. On every finite-dimensional subspace a finite set of these averages already controls all projective distances to fixed relative error. Section 9 proves matching exponential upper and lower bounds in the dimension for the number of readings with the maximum norm. The conclusion about necessary amplification concerns unrestricted mixtures.

## 2. Physical scores and stability

For unit inputs put $d(x,y)=\mathcal D(v_x-v_y)/2$. The two possibly nonzero eigenvalues of $x\otimes x-y\otimes y$ are $\pm\sqrt{1-|\langle x,y\rangle|^2}$ by restriction to their span. Hence

$$
d(x,y)^2
=1-|\langle x,y\rangle|^2
=1-\frac{|\langle Lx,Ly\rangle_{L^2}|^2}{\|Lx\|_2^2\|Ly\|_2^2}.
\tag{5}
$$

The last equality also holds with any radial Fourier weight giving finite nonzero norms. The pseudometric on the sphere is a metric on directions. It is equivalent to the quotient of the ordinary sphere distance since $d^2=(1-|\langle x,y\rangle|)(1+|\langle x,y\rangle|)$.

Take the coordinate list and equations in [Phase, §2](../ObservationFibers/Phase.md) and [Cancellation, §1](../ObservationFibers/Cancellation.md). Keep the same permissions. By (2) the whole real fibers $M_S$ and path components $N_S$ in that construction are unchanged, including the unit-sphere topology. For either $D=M$ or $D=N$, the two scores there are exactly

$$
F_D(y,S)=1-\inf_{z\in D_S}d(y,z)^2,\qquad
G(y,y')=\sqrt{1-d(y,y')^2}.
$$

These formulas apply also to outputs outside the admissible locus. Therefore the entire threshold table in Phase holds with the two scores defined through the scalar records, or through the kinetic inner products in (5). The same equations, fields, and one point of observation serve both problems. This is an identity of the criteria on the explicit input and output format of that theorem. It makes no finite-time measurement assumption.

For additive record errors $e$ the absolute error in (3) is bounded by $\mathcal D(e)$ by the triangle inequality. In particular pointwise error bounded eventually by $\epsilon b(t)$ gives error at most $\epsilon$, and $o(b(t))$ errors have no effect. If both records in (5) have errors bounded by $\epsilon b(t)$, clipping the measured $d$ to $[0,1]$ gives an error at most $\epsilon$ in $d$ and $2\epsilon$ in $d^2$. This also bounds the error in the fidelity score by $2\epsilon$ if the target class is fixed and its comparison records satisfy the same error bound.

## 3. A bound on the sum of vertical velocities

Write $H_t=e^{t\Delta}$ and use the mild bilinear operator

$$
\mathcal B(v,w)(t)=\int_0^t K_{t-s}*(v\otimes w)(s)\,ds,\qquad
K_t*=-H_t\mathbb P\operatorname{div}
$$

with the Leray projection $\mathbb P$. The kernel satisfies $|K_t(z)|\le C(\sqrt t+|z|)^{-4}$, from the first Gaussian derivative and the integral of third Gaussian derivatives from $t$ to infinity.

The data space embeds in $H^{9/10}$. For small data the global smooth positive-time solution and its forward Picard iterates satisfy

$$
\sup_{t>0}\sqrt t\,\|u(t)\|_\infty\le C\|L\|
\tag{6}
$$

on the parameter unit ball. One proof, as in [the initial trace estimates](../CubicChainsAndFluidTraces/Trace.md), uses the Fourier envelope $\sup_{t>0} e^{\sqrt t|\xi|}|\widehat u(t,\xi)|$. Its bilinear bound is $C|\xi|^{-1}$ times convolution of the input envelopes by absorption of the excess exponential in half the heat decay. In the weighted $L^2$ norm with weight $|\xi|^{1/2}$ use $\dot H^{1/2}\hookrightarrow L^3$ and its dual on the product of inverse transforms. In unweighted $L^2$ use $L^2\cdot L^3\subset L^{6/5}\hookrightarrow\dot H^{-1}$. This yields contraction, positive-time smoothing, and (6) by Fourier Cauchy–Schwarz.

At each $(t,z)$ the free map $x\mapsto (H_t Lx)(z)$ has norm at most $C\|L\|t^{-1/4}$. For $t\le1$ sum the high shells with factors $2^{j/2}e^{-t2^{2j}}$ by Fourier Cauchy–Schwarz and bound the low ball directly. For $t\ge1$ use $L^2$ to uniform smoothing. The target is three dimensional, so the square sum on any orthonormal family is at most three times the squared bound.

Apply Picard iteration simultaneously for a finite orthonormal family. For the norm

$$
\sup_{t,z}t^{1/4}\left(\sum_i|u_{e_i}(t,z)|^2\right)^{1/2}
$$

the nonlinear step costs at most the previous norm times

$$
C\|L\|\,t^{1/4}\int_0^t(t-s)^{-1/2}s^{-1/2-1/4}\,ds
$$

by Minkowski and (6) on the other factor. For sufficiently small $\|L\|$ this multiplier is below $1/2$. The norm of the solution family is consequently at most $C\|L\|$. Now the vertical component has no free term. Sum its absolute values directly, using the square sum just proved on the tensor products. The bound is

$$
C\|L\|^2\int_0^t(t-s)^{-1/2}s^{-1/2}\,ds=C'\|L\|^2 .
$$

Taking the supremum over finite subfamilies proves Theorem 2.

## 4. The short-time accuracy needed for inversion

Let $R$ denote rotation through $\pi/3$ about the vertical acting on both the spatial argument and the vector value. Our fields will satisfy $Rf=-f$. For a unit input write $v=H_t f$, $w=\mathcal B(v,v)$ and $z=\mathcal B(v,w)+\mathcal B(w,v)$. From §3 the uniform norms of $u,v$ are $O(t^{-1/4})$. In the mild identity $u=v+\mathcal B(u,u)$, convolution with the kernel costs $C(t-s)^{-1/2}$. Successive subtraction thus gives

$$
u-v=O(1),\quad u-v-w=O(t^{1/4}),\quad
u-v-w-z=O(t^{1/2})
$$

in uniform norm as $t\downarrow0$. Indeed the last difference is the sum of $\mathcal B(u-v,u-v)$ and both products of $v$ with $u-v-w$. Rotation gives $Rz=-z$, killing its vertical part at the origin. Thus

$$
u_3(t,0)=w_3(t,0)+O(t^{1/2}).
\tag{7}
$$

In the quadratic term we may also omit bounded low-frequency pieces of the same rotation character with bounded first spatial derivatives, at cost $O(t^{1/2})$. Their heated values vanish at the origin because rotation by $\pi/3$ has no eigenvalue $-1$ on ordinary vectors. Hence they are bounded by $C|y|^{1/2}$ at $y$, using both bounds. The absolute half-moment of $K_{t-s}$ costs $C(t-s)^{-1/4}$ and the other free field costs $Cs^{-1/4}$. This proves the claim, also for low-frequency pieces given by absolutely integrable Fourier profiles. All estimates will be uniform on the input unit ball.

## 5. Pressure interactions at prescribed frequencies

We need a refinement of [the angular construction, §§3–4](../OneCubicAndOneSensor/Sensor.md). The period of the leading signal must be **exactly** compatible with dyadic averages, and we will need zero logarithmic frequency at the next order. Here is a nonvanishing proof for these prescribed frequencies.

Use spherical Fourier coordinates $r=|\xi|$, $p=\xi_3/r$, azimuth $\theta$, and horizontal unit tangent $e_\theta=(-\sin\theta,\cos\theta,0)$. For any positive odd multiple $m$ of three consider

$$
r^{\beta-3+i\mu} a(p)e^{im\theta}e_\theta,\qquad
r^{\beta-3+i\nu} b_0(p)e^{-im\theta}e_\theta .
\tag{8}
$$

Take smooth real angular functions supported away from the poles, respectively even and odd. These horizontal solenoidal profiles have rotation character $-1$. Complex interactions are taken bilinearly. We use the following two cases, with $\Lambda=\mu+\nu$.

* $\beta=1/2$ and arbitrary prescribed real $\Lambda$.
* $0<\beta<1/2$ and $\Lambda=0$.

In each case we can choose the angular functions and split $\Lambda$ so that the sum of the two ordered cross interactions in the vertical quadratic reading is

$$
D\,t^{1/2-\beta-i\Lambda/2},\qquad D\ne0 .
\tag{9}
$$

Here the full homogeneous profiles are used only in the heat and quadratic expressions. Absolute convergence at time one follows from the Fourier $L^1$ bounds $C s^{-\beta/2}$ for each heated profile and the multiplier bound $C(1-s)^{-1/2}$. This remains valid with any fixed powers of the absolute log radii and small changes of the radial exponents. Scaling gives the stated power of $t$.

To verify nonvanishing, let the second radius be $l$, its vertical cosine $q$ and the difference of azimuths $\psi$. With $k=\xi+\eta$ the pressure correction supplies the multiplier, up to a nonzero factor,

$$
-i(rp+lq)\frac{rl\sqrt{1-p^2}\sqrt{1-q^2}\sin^2\psi}{|k|^2}.
$$

Indeed both vertical input components vanish, leaving the product of the two tangents dotted into $k$ and the vertical component of $k$. The two orders add. The heat factor is $\int_0^1 e^{-\tau |k|^2-(1-\tau)(r^2+l^2)}\,d\tau$.

First take $p=0$, $q=1/2$ and put $r=\rho l$, with $\rho>0$ small. Set

$$
B=\frac{2\rho\sqrt{1-q^2}}{1+\rho^2},
\qquad \zeta=\beta+\tfrac12+i\Lambda/2 .
$$

After including radial volume and using $d\log\rho\,d\log l$, the power of $l$ including the multiplier is $l^{2\zeta}$. Integrating in $l$ gives the nonzero factor $\Gamma(\zeta)(1+\rho^2)^{-\zeta}/2$ and leaves, up to other nonzero factors independent of $\psi$, the angular expression

$$
\sin^2\psi\, F(B\cos\psi),\qquad
F(x)=\frac{1}{1+x}\int_0^1(1+\tau x)^{-\zeta}\,d\tau .
$$

The coefficient of $x^n$ in $F$ is

$$
(-1)^n\sum_{j=0}^n\frac{(\zeta)_j}{(j+1)!},
$$

with rising factorials. For real $\zeta>0$ the sum is positive. For $\operatorname{Re}\zeta=1$ and $\zeta\ne1$ the sum telescopes to

$$
\frac{(\zeta)_{n+1}/(n+1)!-1}{\zeta-1}\ne0
$$

because each factor $\lvert\zeta+j\rvert/(j+1)$ exceeds one. Thus the angular Fourier coefficient of order $m\ge3$ has a nonzero term of lowest order $B^{m-2}$, from $\sin^2\psi\,\cos^{m-2}\psi$. It is nonzero for sufficiently small $\rho$.

Changing $q$ to $-q$ reverses the sign. Taking a narrow even bump near zero and opposite bumps near $\pm1/2$ gives a nonzero angular integral after the common-radius integration on an open interval of ratios by continuity. There is no denominator singularity at these small ratios. The remaining integral in $\log\rho$ is the Fourier transform at $\mu$ of a nonzero $L^1$ function, because the frequency factor is $\rho^{i\mu}l^{i\Lambda}$. Absolute convergence was proved above. Fourier uniqueness gives a real $\mu$ with nonzero value, and $\nu=\Lambda-\mu$ proves (9).

For real data add the reflected conjugate $\overline{\widehat f(-\xi)}$ to each weighted profile. Different absolute orders cannot interact in the vertical value at the origin by rotation invariance. The two inputs of the same reflection parity cannot contribute there by reflection in the horizontal plane. Thus if the weights on the profiles in (8) are $c x_i,c' x_j$, the surviving terms give

$$
2x_i x_j\,t^{1/2-\beta}\operatorname{Re}\!\left(cc'D\,e^{-i\Lambda\log t/2}\right).
\tag{10}
$$

In particular one can assign distinct orders to the finitely many monomials of **any** real finite-coordinate quadratic and prescribe its real cosine coefficient freely.

## 6. Fitting the equations and the measurements together

Let $T=\log2$ and $\omega=2\pi/T$. At radii above one we will use two disjoint collections of absolute orders, leaving a third infinite collection unused. Overall scaling is handled below.

For the first collection use $\beta=1/2$ and $\Lambda=-2j\omega$ for each monomial of $I_j$. By (10) choose the profile

$$
r^{-5/2}A(\log r)x
$$

so the homogeneous quadratic reading is exactly

$$
H_x(\log t)=\sum_{j\ge1}c_j I_j(x)\cos(j\omega\log t),\qquad c_j>0 .
\tag{11}
$$

Angular dependence is suppressed in the notation. Choose $c_j$ small enough for absolute uniform convergence on the unit ball and for the operator norm of $A$ into angular $L^2$ to be uniformly small. We can further make the $j$th contribution bounded by $2^{-j}$ in all derivatives of order at most $j$ in log radius and on the sphere. Indeed scaling both profiles for that equation by a positive number scales its coefficient by the square. Then $A$ has bounded derivatives of every order, and the absolute estimates of §5 justify passage to the series.

For the second collection, write $b(t)=t^\alpha\ell(-\tfrac12\log t)$, taking $\alpha=0$ in the slow case and $\ell=1$ in the power case. Set $\beta=1/2-\alpha$. Choose a sequence $(B_j)$ of finite-coordinate real symmetric contractions containing a norm-dense list in the symmetric contraction ball of each initial coordinate space, with each list member recurring infinitely often. Each acts by zero outside that space. By (10) with $\Lambda=0$ choose a finite angular profile $A_j(z)$ at each index so

$$
r^{\beta-3}A_j(\log r)x
\quad\text{has quadratic reading}\quad
t^\alpha\langle B_j x,x\rangle .
$$

No bound on the sizes of these profiles as $j$ varies is assumed. The operators $A_j$ map $E$ to angular $L^2$, and each is a finite trigonometric sum in $z$ with smooth angular coefficients.

Take disjoint finite intervals in $(1,\infty)$ tending to $+\infty$ in $y=\log r$, with smooth cutoffs $0\le\chi_j\le1$ supported inside, equal to one on intervals of length at least $j+2$. Define

$$
C(y,z)=\sum_j\chi_j(y)A_j(z),\qquad
\widehat f^{\,\mathrm{test}}(r\vartheta)=
r^{\beta-3}\sqrt{\ell(\log r)}\,
\big(C(\log r,\log r)x\big)(\vartheta).
\tag{12}
$$

Put $D(y)=1+\sup_z\|C(y,z)\|$. We require

$$
D(y)\sup_z\|\partial_y C(y,z)\|\to0,\qquad
D(y)^2|(\log\ell)'(y)|\to0\qquad (y\to\infty).
\tag{13}
$$

First stretch the transitions so $|\chi_j'|\le1/[j(1+\sup_z\|A_j(z)\|)^2]$, with all higher derivatives bounded uniformly for each order. Then move each interval far enough right to ensure the second condition with bound $1/j$. Also require throughout this interval

$$
e^{-\alpha y}\sqrt{\ell(y)}\,\sup_z\|A_j(z)\|\le\epsilon ,
\tag{14}
$$

with $\epsilon$ arbitrarily small, possible in both cases. We may additionally require the derivatives of the angular factor $e^{-\alpha y}\sqrt{\ell(y)}C(y,y)$ in $y$ and on the sphere through order $j$ to be bounded by $e^{y/8}$ on the interval. To see this for the slow case use
$\ell(y)^{-1}=\exp(o(y))$ and the bounded derivatives of $\ell$ to obtain subexponential bounds for each derivative of $\sqrt\ell$. Thus this requirement too can always be met by moving the interval.

## 7. Freezing one variable and completing the energy spectrum

The quadratic reading of (12) is

$$
b(t)\left(\langle B(Y)x,x\rangle+o(1)\right),\qquad
Y=-\tfrac12\log t,\qquad B(Y)=\sum_j\chi_j(Y)^2 B_j .
\tag{15}
$$

The error is uniform on the unit ball. To prove this rescale both frequencies by $t^{-1/2}$ and input time by $t$, extracting $t^\alpha$ as in (9). For a log radius $u$ in rescaled variables the remaining angular operator after dividing each profile by $\sqrt{\ell(Y)}$ is

$$
\sqrt{\ell(Y+u)/\ell(Y)}\, C(Y+u,Y+u).
$$

Replace it by $C(Y,Y+u)$ in the quadratic integral. For the two log radii $u,v$, vary the first arguments and numerator arguments from $Y$ to $Y+\tau u,Y+\tau v$ simultaneously, $0\le\tau\le1$, keeping the last arguments of $C$ fixed. The derivative of the product of the two angular factors tends to zero in angular tensor norm for fixed $u,v$ uniformly in $\tau$. Indeed $D$ is uniformly Lipschitz, so at the two arguments its values differ by at most $C_0|u-v|$. Both differentiated profiles and differentiated square-root factors are then controlled by (13). For any small $\eta>0$ the two square-root ratios together are bounded by $C_\eta e^{\eta(|u|+|v|)}$ since $(\log\ell)'\to0$ at both ends. The derivative is consequently bounded by

$$
C_\eta (1+|u|+|v|)^3 e^{\eta(|u|+|v|)}
$$

uniformly in $Y$. The absolute convergence estimates of §5 apply by choosing $\eta$ small, using angular Cauchy–Schwarz. Dominated convergence proves the replacement. Only one index can then contribute, and the remaining radial phases give exactly its homogeneous expression at time $t$, proving (15).

Use the first profile and (12) on $r>1$, with the first profile cut off sharply below that radius. For the first profile the removed Fourier piece and its first frequency moment are integrable, so the error in (11) is $O(t^{1/2})$ by §4. Denote the combined angular operator after removing $r^{-5/2}$ by $U(r)$. It has norm at most $2\epsilon$ by construction, taking the first profile sufficiently small too. Its two parts have zero cross reading by their disjoint absolute orders.

We now impose the spectral equality in Theorem 1. Use reserved orders in the third collection, all positive odd multiples of three. At each radius choose an isometry $J_r$ of the real parameter space into real-field angular profiles spanned by normalized even-parity tangential modes and their reflected conjugates, of distinct absolute orders **at least $e^r$**. Use a fixed even smooth angular bump supported away from the poles and choose the orders measurably, for instance by enumerating the eligible orders in increasing order and assigning them in sequence. Add to $U(r)$ the operator

$$
J_r\left(4\epsilon^2 I-U(r)^*U(r)\right)^{1/2}.
\tag{16}
$$

The square root is in the real Hilbert space. Its measurability follows by uniform polynomial approximation on the bounded spectral interval. The columns added in (16) take values in an orthogonal angular subspace. The resulting angular norm before removing the radial factor is exactly $2\epsilon r^{-5/2}\|x\|$. The added field has zero quadratic vertical reading by even reflection parity, and zero cross reading against the first two collections by rotation. These cancellations pass to the infinite sums by angular projection and the absolute integral bounds of §5. All these fields have character $-1$ under $R$.

The growing orders ensure spatial smoothness of the added field even though the angular isometry need have no radial smoothness. Indeed for any spatial derivative of order $l$ and on a fixed bounded spatial set, integrate the plane wave with its derivative factor and the tangential vector by parts $N$ times in azimuth against an order $m$. The bound is $C_{l,N}(1+r)^{l+N}m^{-N}$. Cauchy–Schwarz on the coefficients leaves the square root of $\sum_{m\ge e^r}m^{-2N}$, exponentially small for $N\ge1$. Thus the inverse Fourier integral with the radial volume factor is locally smooth to all orders, by first truncating in radius and passing to the limit. For the other high-frequency profiles, the derivative bounds of §6 give Fourier derivatives of order $l$ bounded at large $r$ by $C_l r^{-5/2+1/8-l}$. Repeated integration by parts on smooth dyadic shells therefore gives smoothness off the origin. A bounded frequency region causes no difficulty.

For $r\le1$ take the data realizing $P_j$ by the [periodic quadratic construction, §§1–4](../OneCubicAndOneSensor/Sensor.md), with a small amplitude $\kappa$. Its angular norm is exactly $\kappa r^{-6/5}\|x\|$, its rotation character is $-1$, and it is horizontal and solenoidal. The low and high pieces together define $L$. Their prescribed radial norms give the small $B^1_{2,\infty}$ bound by shell integration and the scaled $L^2$ isometry by polarization. In particular the amplitude of the second-order measurement in (15) stays fixed as $\epsilon$ is reduced. Its intervals in §6 can start arbitrarily far out.

## 8. The two limits and trace duality

Since $t^{1/2}=o(b(t))$ in both cases, (7), (11) and (15) give the actual scalar observation

$$
v_x(t)=H_x(\log t)+b(t)\big(\langle B(Y)x,x\rangle+o(1)\big)
\quad(t\downarrow0).
\tag{17}
$$

Here and below the short-time errors are uniform on the unit ball. The low-frequency data make only an $O(t^{1/2})$ change to the quadratic term by §4. A periodic difference tending to zero vanishes identically, and Fourier uniqueness in (11) proves the first equivalence of (2).

At infinity the low-frequency construction alone gives $t^{-13/10}$ times a continuous periodic function of log time, with nonzero coefficient multipliers on all the $P_j$, and error $O(t^{-2})$. This statement is [the periodic quadratic theorem](../OneCubicAndOneSensor/Sensor.md). We detail why the error remains $O(t^{-2})$ after adjoining these high frequencies. Write $v,w,z$ as in §4. For $i=1,2,3$ use the late norm

$$
\sup_{t\ge1}t^{a_i}(\|v(t)\|_2+t^{3/4}\|v(t)\|_\infty),\qquad
a_i=3/20+(i-1)2/5,
$$

and label its space $X_i$. At input times below one, $v,u,w$ and the differences needed below have bounded small $L^2$ norms. For $w$ this follows by putting one free factor in $L^2$ and one in uniform norm with cost $O(s^{-1/4})$. All these fields are uniformly bounded on $[1/2,1]$.

The part of each bilinear integral from input times below one is $O(t^{-5/4})$ in $L^2$ and $O(t^{-2})$ in uniform norm for $t\ge2$ by the kernel bounds on products in $L^1$. On $1\le t\le2$ split at input time $1/2$ and use the integrable kernel on the late part. At input times at least one, $\mathcal B$ maps $X_i\times X_j$ into $X_{i+j}$ when $i+j\le3$. Indeed on the first half of the time integral the product in $L^1$ costs $O(s^{-a_i-a_j})$, integrating to $O(t^{1-a_i-a_j})$ since $a_i+a_j<1$. On the second half use the uniform norm on one factor, the desired output norm on the other and $\|K_{t-s}\|_1\le C(t-s)^{-1/2}$. These give the asserted exponents. When $i+j=4$ the first-half integral of the product bound is bounded since $a_i+a_j=11/10$, and the late uniform estimate is $O(t^{-21/10})$, hence the full uniform cost is $O(t^{-2})$.

The free field is small in $X_1$ by radial integration on the low frequencies and exponential decay of the high frequencies in both norms. The late contraction in $X_1$ with the early integral as a small source gives $u\in X_1$, agreeing with the solution by mild uniqueness on compact positive time intervals. Substitution gives $u-v\in X_2$, $u-v-w\in X_3$, and the last difference of §4 is $O(t^{-2})$ by the $i+j=4$ bound. Rotation kills the cubic term at the origin. In $w$ the terms involving any high-frequency free factor are $O(t^{-2})$ since the product of the two free $L^2$ norms is integrable and the later uniform bound has an exponential gain. Thus the same periodic leading term and error hold for the full solution, proving the second equivalence of (2).

Every dyadic interval in (1) runs through one full period of (11) and that function has zero mean. It follows from (17) that

$$
A_n v_x=\langle T_n x,x\rangle+o(1),\qquad
T_n=\frac{\displaystyle\int_{2^{-n-1}}^{2^{-n}}b(t)B(-\tfrac12\log t)\,\frac{dt}{t}}
{\displaystyle\int_{2^{-n-1}}^{2^{-n}}b(t)\,\frac{dt}{t}} .
\tag{18}
$$

These are symmetric contractions. Every member of the dense list in §6 occurs as $T_n$ for arbitrarily large $n$, since a whole averaging interval fits on each sufficiently long plateau. For a finite signed measure $\mu$ on the unit ball put $Z=\int x\otimes x\,d\mu(x)$. This is a self-adjoint trace-class operator by the unit norm bound. Integration of (18) gives $\operatorname{tr}(T_n Z)+o(1)$, using the uniform remainder. Integration and time averaging commute by the short-time uniform bounds.

These traces are bounded by $\|Z\|_1$. Compress $Z$ to the first $m$ coordinates. These compressions converge in trace norm, by finite-rank approximation. On the compressed space testing against the sign of the compression gives its trace norm, and scalar multiples of that sign by factors in $[-1,1]$ fill the symmetric interval of that radius. Density and recurrence of the tests give the claimed full cluster interval in the limit, proving (3).

## 9. Finitely many averages on a finite-dimensional family

The recovery need not be merely pointwise in pairs of inputs. Suppose $V\subset E$ has dimension $d\ge2$ and $0<\varepsilon<1$. Given any minimum index, there is a set $\mathcal N$ of at most $(1+16/\varepsilon)^d$ larger indices such that **simultaneously for all unit vectors in $V$**,

$$
(1-\varepsilon)d(x,y)
\le \frac12\max_{n\in\mathcal N}|A_n(v_x-v_y)|
\le (1+\varepsilon)d(x,y).
\tag{19}
$$

Here $d(x,y)$ denotes the distance in (5). The exponential dependence on dimension is necessary at fixed distortion for the maximum norm, even if arbitrary differentiable scalar functions on the sphere are allowed in place of the averaged observations.

First the uniform error $r_n(x)$ in (18) has Lipschitz constant $o(1)$ on the unit ball. Indeed all the short-time arguments through (18) hold on a complex parameter ball of radius two with complex bilinear extension of the equations and quadratic forms. Choose the original smallness constants to allow this ball. The reality operation in §5 was on the fixed basis profiles before complexifying the parameters, so the quadratic identities extend by polarization. The estimates used absolute bounds and the complexified angular operators remain bounded. The mild solution is holomorphic in each complex line by locally uniform convergence of its Picard polynomials. The same holds after integration on a fixed positive time interval. Thus $r_n$ tends uniformly to zero there on the radius-two ball, and the one-variable Cauchy estimate on circles of radius $1/2$ about unit-ball points gives the Lipschitz assertion.

Furthermore $v_{-x}=v_x$ exactly by equivariance under $R$. Thus $r_n$ is even. For unit vectors the distance to the nearer sign of $y$ is at most $\sqrt2\,d(x,y)$, giving

$$
|r_n(x)-r_n(y)|\le o(1)\,d(x,y)
$$

uniformly in the whole sphere. In particular all sufficiently large indices satisfy the upper bound in (19) individually by trace duality.

Take an $\varepsilon/8$-net of the unit sphere in $V$ of cardinality at most $(1+16/\varepsilon)^d$ by packing disjoint balls of half that radius. For each net vector $h$ prescribe on $V$ the contraction $2h\otimes h-I_V$, extended by zero on $V^\perp$. This finite-rank operator is approximable in operator norm by the finite-coordinate list, by compression and density. Use one sufficiently large index from (18) per vector, with approximation error below $\varepsilon/4$ and normalized remainder difference below $\varepsilon d(x,y)/4$ after division by two.

For a nontrivial pair let $Z=x\otimes x-y\otimes y$, and take a unit eigenvector $e$ for the eigenvalue $d(x,y)$. Then $\operatorname{tr}((2e\otimes e-I_V)Z)=2d(x,y)$. Replacing $e$ by a net point $h$ changes the contraction in operator norm by at most $2\|e-h\|\le\varepsilon/4$, using the two-projector formula (5). Bounding both operator errors against $\|Z\|_1=2d(x,y)$ proves the lower bound of (19).

Conversely let $N$ differentiable real functions give maximum absolute differences between $a\,d(x,y)$ and $b\,d(x,y)$ with $0<a\le b$. At a fixed point of the sphere, along every unit tangent direction the metric speed in (5) is one, by the great circle formula. Differentiation therefore gives $N$ linear forms of norm at most $b$ on a $(d-1)$-dimensional Euclidean space, with maximum absolute value at least $a$ on every unit vector. Test them on independent random signs in an orthonormal basis divided by $\sqrt{d-1}$. For each form the probability of reaching $a$ in magnitude is at most $2\exp(-(d-1)a^2/(2b^2))$, by the exponential moment bound $\cosh u\le e^{u^2/2}$ and optimization. The union covers every sign vector. Hence

$$
N\ge \tfrac12\exp\!\left(\frac{(d-1)a^2}{2b^2}\right).
$$

This is an estimate on the number of scalar readings. The construction allows the selected dyadic intervals to be arbitrarily close to zero and gives no uniform lower bound on their physical duration.

## 10. Stability under changes to the initial fields

There is also stability on the data side. Replace $L$ by $L+J$, where $J$ is a bounded linear map to horizontal solenoidal fields of character $-1$ under $R$, supported in a fixed ball. Assume both the original and total maps are sufficiently small, depending on the ball, in $B^1_{2,\infty}$. In the power case assume $J$ bounded into $H^{1+2\alpha}$. In the slow case any $H^{1+\sigma}$ with $\sigma>0$ suffices. Then (2) and (3) persist exactly, including the cluster interval. This assertion does not require $J$ to preserve the radial energy spectrum. The kinetic isometry itself can change.

At infinity use §8 with the extra free field. Its mean is zero by solenoidality and integrability, as seen by testing $\xi\cdot\widehat{Jx}(\xi)=0$ along every ray at the origin. Its first absolute moment is uniformly bounded by fixed support. Thus its free $L^2$ and uniform norms decay as $O(t^{-5/4})$ and $O(t^{-2})$, by subtracting the unshifted heat kernel. These estimates still make the first-half quadratic products integrable in time in $L^1$ since $5/4+3/20>1$, and give $O(t^{1/2-2-9/10})$ on the second half in uniform norm. They also suffice for the late contraction, with small constants by taking the smallness bound for the total and original maps sufficiently small depending on the fixed ball.

At zero take the power case first. By (7) it suffices to bound the quadratic terms containing the extra field. For a fixed $x$ put $g=Jx$ and let $d_j=2^{(1+2\alpha)j}\|\Delta_j g\|_2$ on the high dyadic shells. Then $d_j\to0$. Every shell has the rotation character, so its heated field vanishes at zero. Fourier Cauchy–Schwarz with and without a derivative gives

$$
|H_s\Delta_jg(y)|
\le C d_j 2^{j(1/2-2\alpha)}e^{-s2^{2j}}\min(1,2^j|y|).
$$

Use the other factor in uniform norm $O(s^{-1/4})$. By the absolute moment of order $3/4$ of the kernel as well as its $L^1$ bound, the shell costs at most

$$
C d_j t^{1/4}2^{j(1/2-2\alpha)}
\min(1,h^{3/4})\min(1,h^{-3/2}),\qquad h=2^j\sqrt t .
$$

Indeed the first minimum follows by integrating the spatial factor at scale $\sqrt{t-s}\le\sqrt t$. The second follows by scaling the time integral to $[0,1]$ and bounding the integral of $(1-a)^{-1/2}a^{-1/4}e^{-a h^2}$ separately on the two halves. After division by $t^\alpha$ the powers of $h$ are summable geometrically at both ends since $0<\alpha<1/2$. The sum tends to zero by first removing a finite initial segment and then bounding the tail by its supremum of $d_j$. The low ball costs $O(t^{1/2})$ by §4.

This gives $o(t^\alpha)$ for each fixed input, with the normalized change bounded uniformly on the unit ball. In the slow case use any positive exponent below both $\sigma/2$ and $1/2$, since every such power is $o(b(t))$. Dominated convergence now applies to every signed mixture in (3). In particular the prescribed observation classes and the scores defined by the records survive these perturbations.

For $0<\alpha<1/4$ there is a sharp distinction at the Sobolev order in this stability statement. Even arbitrarily small perturbations in $B^{1+2\alpha}_{2,\infty}$ can change (3). Here the Besov norm uses the shell weight $2^{(1+2\alpha)j}$. We give the example, which also excludes every lower Sobolev order as a general substitute.

Reserve one more absolute order in §6. In the original high-frequency field include just the even profile of (8) at this order with parameter factor $x_1$, radial exponent $\beta_1=1/2$, small nonzero amplitude, and the reality partner. Cut it off below one. It contributes nothing to the quadratic reading by parity and the disjoint orders. Allow room for it in the bound on $U$ before completing (16). Use as perturbation the odd profile at the same order with factor $x_1$, with $\beta_2=1/2-2\alpha$, the opposite log frequency and the reality partner. The choices of phases, angular bumps and frequencies can be made jointly so the homogeneous cross term is $c x_1^2 t^\alpha$ with $c>0$. Indeed the proof of §5 is unchanged with $\zeta=(\beta_1+\beta_2+1)/2>0$ and zero total frequency. Both exponents are positive, the absolute convergence bounds hold, and the additional real power of the radius ratio does not change nonvanishing.

Cut the perturbation off smoothly near zero frequency. This costs $O(t^{1/2})$ in the reading by §4. Its scaled shell norms at order $1+2\alpha$ are bounded by radial integration. It can also be made compactly supported. Divide the tangential Fourier coefficient by $-ir\sqrt{1-p^2}$ to obtain a horizontal stream function, so the velocity is $(\partial_2\psi,-\partial_1\psi,0)$. The Fourier symbol is smooth away from the removed low ball, with derivatives of order $k$ bounded at infinity by $C_k r^{\beta_2-4-k}$. By repeated integration by parts on smooth dyadic shells the stream is smooth off zero and rapidly decreasing at infinity with all derivatives. Multiplying it by a smooth radial spatial cutoff equal to one near zero therefore changes the field by a Schwartz function of the same rotation character, with quadratic cost $O(t^{1/2})$ by the moment estimate of §4. This preserves the Besov bound. The perturbation may be multiplied by any sufficiently small positive scalar. Its self-interaction before spatial cutoff vanishes by parity, and all other high orders are disjoint. Thus for $x=e_1$ the interval of cluster values in (3) is translated from $[-1,1]$ to $[-1+c,1+c]$ with the correspondingly scaled $c>0$. This proves the asserted failure of stability at the larger endpoint space.
