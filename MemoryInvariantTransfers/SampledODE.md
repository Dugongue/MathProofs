# Undecidability of structural identifiability at prescribed times

Open Problem 6 of *Algebra, Geometry and Topology of ERK Kinetics* asks for an algorithm to determine structural identifiability of a rational ODE model from observations at prescribed times. Definition 5 uses global uniqueness, generic uniqueness, and generic finiteness of fibers. We give a negative answer for each of those three decision tasks. The construction uses a positive real parameter domain and exact samples at rational times. It does not concern a single specified biochemical model. [Open Problem 6 and Definition 5](https://link.springer.com/article/10.1007/s11538-022-01088-2)

**Theorem.** There is no algorithm deciding global identifiability, generic identifiability, or generic finiteness of observation fibers for all rational ODE models at specified rational times. This holds for autonomous polynomial systems with known rational initial conditions, trajectories defined for all real times at every parameter, and output coordinates of state variables. It holds at one sample time with vector output, or with one scalar output at a consecutive integer schedule. The generic statements hold both for the Zariski-exception convention of Definition 5 and for the Lebesgue-almost-everywhere convention. In the reduction, the entire scalar output trajectory is globally identifiable for every input instance.

The construction measures a conditional ambiguity of the observation map. After the first output coordinates pin the base parameter, the remaining observation is a one-parameter analytic function. A single scalar coefficient controls whether that last coordinate is strictly increasing or takes every observed value infinitely often. We construct this coefficient so the ambiguity is activated on an open set exactly when an integer equation is solvable.

## 1. A polynomial-weighted arithmetic detector

Start with an integer polynomial $P$ in $m\ge1$ variables and ask whether it has a zero with all coordinates in the positive integers. This is undecidable by the Davis–Putnam–Robinson–Matiyasevich theorem, with a shift of variables from nonnegative to positive integers. [Matiyasevich, *Diophantine representation of enumerable predicates*](https://doi.org/10.1007/BF01094400)

The arithmetic detector uses the integer zero-set idea of Richardson. The reduction below turns the arithmetic gap into a distinction between singleton and infinite observation fibers, and realizes it with rational ODE data at prescribed rational times. [Richardson, *Some undecidable problems involving elementary functions of a real variable*](https://doi.org/10.2307/2271358)

Write $d=\deg P$ (take $d=0$ for the zero polynomial), $P(X)=\sum_\alpha c_\alpha X^\alpha$, and define

$$
M_P(x)=\left(1+\sum_{\alpha}|c_\alpha|\sum_i\alpha_i\right)
             \left(1+\sum_i x_i^2\right)^d,\qquad
H_P(x)=P(x)^2+M_P(x)^2\sum_{i=1}^m\sin^2(\pi x_i).
$$

Use the open domain $x_i>1/2$. Take a nearest integer $z_i$ to each $x_i$, so $z_i\ge1$. Set $\delta=\max_i|x_i-z_i|\le1/2$. On the segment from $x$ to $z$, each absolute coordinate is at most $|x_i|+1/2\le1+x_i^2\le1+\sum_jx_j^2$. Termwise differentiation and integration along that segment give

$$
|P(x)-P(z)|\le M_P(x)\,\delta .
$$

If $P$ has no positive integer zero, $|P(z)|\ge1$. When $M_P(x)\delta\le1/2$, it follows that $P(x)^2\ge1/4$. When $M_P(x)\delta>1/2$, choose an index attaining $\delta$. Concavity of sine on $[0,\pi/2]$ gives $|\sin(\pi x_i)|=\sin(\pi\delta)\ge2\delta$, and the corresponding weighted sine term is greater than $1$. Thus $H_P(x)\ge1/4$ throughout the domain if there is no positive integer zero. Conversely at a positive integer zero $z$, one has $H_P(z)=0$, and by continuity $8H_P(x)<1$ on an open neighborhood of $z$.

## 2. The fibers of the sampled map

Let the unknown parameters be $\theta\in(0,\infty)^m$ and $s\in(0,\infty)$, with $x_i=\theta_i+1/2$. Consider the map

$$
(\theta,s)\longmapsto
\left(\theta,\ e^s\bigl[8H_P(x)+\sin s\bigr]\right).
$$

The base coordinates are pinned by the first $m$ observations. For a fixed base parameter the remaining fiber is the level set of $g_b(s)=e^s(b+\sin s)$ with $b=8H_P(x)$. If there is no positive integer zero then $b\ge2$, and

$$
g_b'(s)=e^s(b+\sin s+\cos s)>0 .
$$

Thus the map is injective everywhere. If there is a positive integer zero, then $0\le b<1$ on a nonempty open set of base parameters. Along the successive positive points where $\sin s=1$ and $\sin s=-1$, the values of $g_b$ go to $+\infty$ and $-\infty$, respectively. The intermediate value theorem shows that for every real output there are infinitely many positive preimages. Consequently each observation fiber above that open set of base parameters is infinite. The set of failing parameter values contains a nonempty Euclidean open set, hence has positive measure and cannot be contained in any proper real algebraic subvariety.

A decision algorithm for any of the three stated identifiability properties would decide positive-integer solvability of $P$ by reversing its answer. In the solvable case we claim failure of generic uniqueness and generic finiteness, not that every parameter fiber everywhere is infinite.

## 3. An exact rational-time implementation

Fix a positive rational $T$ and use an autonomous clock state $\tau$ with $\tau'=1$, $\tau(0)=0$. Put $q(0)=T^{-2}$ and set $q'=-2\tau q^2$. The unique trajectory is $q(t)=(T^2+t^2)^{-1}$. Use states $a_i$ with $a_i'=\theta_i$ and $a_i(0)=0$. Use a two-coordinate oscillator for each base parameter, with initial state $(u_i,v_i)=(0,1)$ and derivatives

$$
u_i'=4Tq(\theta_i+1/2)v_i,\qquad
v_i'=-4Tq(\theta_i+1/2)u_i .
$$

Its angle is $4(\theta_i+1/2)\arctan(t/T)$, so $u_i(T)=\sin(\pi x_i)$. For the hidden scalar use a separate oscillator with initial state $(u,v)=(0,1)$ and derivatives $u'=(s/T)v$, $v'=-(s/T)u$. Use an exponential state $E'= (s/T)E$ with $E(0)=1$. These give $u(T)=\sin s$ and $E(T)=e^s$. All initial conditions are known rationals, and the vector field is polynomial, affine in the unknown parameters. The explicit solutions exist on the entire real time line.

On these states define the polynomial readout using $\widetilde x_i=a_i/T+1/2$:

$$
W(z)=E\left[8P(\widetilde x)^2+
8M_P(\widetilde x)^2\sum_i u_i^2+u\right].
$$

At the single sample time $T$, the vector readout $(a_1/T,\ldots,a_m/T,W)$ is exactly the sampled map of §2. To require that all measured quantities be state coordinates, append a state for each polynomial readout $F(z)$. Give it the known rational initial value $F(z(0))$ and polynomial derivative $\nabla F(z)\cdot z'$. The chain rule and uniqueness show its trajectory equals $F(z(t))$. No additional unknown initial conditions are introduced.

## 4. A scalar schedule and the full-trajectory separation

Take $T=m+1$ and let $\ell_j$ be the rational Lagrange basis polynomials for $1,\ldots,T$. Use the scalar readout

$$
Y(z)=\sum_{j=1}^m\ell_j(\tau)a_j/j+\ell_T(\tau)W(z).
$$

It reads $\theta_j$ at time $j$ and $W$ at time $T$. It can again be measured as one state coordinate. The observation equivalence is exactly the same as in §2 at this schedule.

For the entire scalar trajectory, $\theta$ is already determined by the first $m$ sampled values. At $t=0$, all the $u_i$ vanish and $W(0)=8P(1/2,\ldots,1/2)^2$ is known. After $\theta$ is fixed, the dependence of $Y'(0)$ on $s$ is affine with coefficient

$$
\frac{\ell_T(0)}{T}
\bigl(8P(1/2,\ldots,1/2)^2+1\bigr)\ne0 .
$$

Indeed $E'(0)=s/T$ and $u'(0)=s/T$, and the derivative of the remaining detector terms is independent of $s$. The nodes defining $\ell_T$ are positive, so $\ell_T(0)\ne0$. Thus the entire output trace determines $s$ for every $P$, even in instances where its prescribed finite samples have infinite fibers on an open parameter set.

## 5. Fixed schedule, fixed dynamics, and quadratic realizations

A fixed computably enumerable but undecidable set has one Diophantine representation $P(n,x)$ of fixed degree and fixed arity, with positive integer witnesses after a shift. Use a state $n'=0$ with known integer initial value $n$. If $P(n,X)=\sum_\alpha c_\alpha(n)X^\alpha$ with $c_\alpha(n)=\sum_j c_{\alpha j}n^j$, replace the coefficient in $M_P$ by the following polynomial for $n\ge0$:

$$
1+\sum_{\alpha,j}|c_{\alpha j}|(1+n)^j\sum_i\alpha_i .
$$

The detector proof still applies, since this is an upper bound for the required coefficient at every integer seed. The oscillator dynamics, scalar readout, parameter dimension, and sample schedule are then fixed. Only the specified known integer seed varies. This gives undecidability within a single fixed model family.

For an autonomous polynomial vector field $z'=F(z)$ of degree at most $K$ in the states, including any appended output state, one may lift all monomials $z^\alpha$ of degree at most $K$, taking $K\ge1$. Their derivatives have degree at most $2K-1$ in the original states. Split each monomial on the right into a product of two of degree at most $K$ to obtain a quadratic differential equation in the lifted states. Prescribe the known lifted initial conditions as the corresponding monomials. The original trajectory and its monomials solve this quadratic system, and uniqueness makes it the measured trajectory. Degree-one coordinates retain the outputs. This keeps the time schedule, global existence of the prescribed solutions, and affine dependence of the vector field on the unknown parameters. For the one-seed formulation the lifted initial values are known monomial functions of that seed.

## 6. A constant-coefficient linear subclass

The same three decision problems are undecidable for autonomous linear constant-coefficient state equations whose matrices are affine in the unknown parameters. They again have known rational initial data, one observed state coordinate, fixed rational sampling times, and full-trajectory identifiability.

Take $x_i=\theta_i+2$ and include an observed calibration parameter $\eta\in(3,4)$. Homogenize $P$ by setting $\widetilde P(\eta,x)=\sum_\alpha c_\alpha\eta^{d-|\alpha|}x^\alpha$. For any parameters choose $z_i$ nearest to $x_i/\pi$. Each $z_i\ge1$. The maximum coordinate distance $\delta$ from $(\eta,x)$ to $(\pi,\pi z)$ is at most $\pi/2$. Throughout the intervening segment all absolute coordinates are bounded by $5+\sum_i x_i^2$. Hence for $M(x)=(1+d\sum_\alpha |c_\alpha|)(5+\sum_i x_i^2)^d$,

$$
|\widetilde P(\eta,x)-\pi^dP(z)|\le M(x)\delta .
$$

In the no-solution case $|\pi^dP(z)|\ge1$. If $M\delta\le1/2$ the squared polynomial is at least $1/4$. Otherwise the sine of a coordinate attaining the maximum distance has absolute value at least $2\delta/\pi\ge\delta/2$, by translating that coordinate by its reference multiple of $\pi$. Thus

$$
\widetilde H_P(\eta,x)=\widetilde P(\eta,x)^2+
 M(x)^2\left(\sin^2\eta+\sum_i\sin^2 x_i\right)\ge 1/16 .
$$

At a positive integer witness choose $\eta=\pi$ and $x_i=\pi z_i$. The detector vanishes there, so $32\widetilde H_P<1$ on a nonempty open neighborhood. The fiber argument of §2 now applies with $b=32\widetilde H_P$.

For the implementation use constant-frequency oscillators with frequencies $\eta/T$ and $(\theta_i+2)/T$, replacing the oscillators involving $q$. A ramp for each base parameter records that parameter at its assigned sample. The hidden oscillator and exponential state are unchanged. The shorter vector experiment can take $T=1$. For a scalar experiment the last sample is at $T=m+2$, after the $m+1$ base samples. Define the polynomial readout in the same manner as §4 using the ramp coordinates at $T$ and the new sine coordinates. The functions used in the readout are polynomial in the base states, even at time zero, because $\widetilde P$ is a polynomial rather than a division by the calibration coordinate.

Time and all ramps satisfy affine-linear constant-coefficient state equations, so introducing a constant state $1$ makes the system homogeneous linear. For such a system, the derivative of each degree-$j$ state monomial is a linear combination of degree-$j$ monomials. Lift to the finitely many monomials through the readout degree, and append the readout linear combination as one coordinate. This keeps a linear constant-coefficient system and known rational initial conditions. The initial value of the final-sample detector contribution is a known nonnegative number $B_0$. After retrospective identification of the base parameters from the scalar sample schedule, the derivative at zero still has nonzero coefficient $\ell_T(0)(B_0+1)/T$ in $s$. The fixed-seed variant of §5 also applies, since the universal polynomial can be homogenized to a fixed degree in the witness variables.

The conclusion addresses a uniform exact decision algorithm over rational models and input schedules. The proof uses unbounded positive parameter domains and makes no undecidability claim for a fixed compact parameter box, for statistical recovery from noisy samples, or for generic-time sampling. The coincidence of identifiability at finitely many sufficiently generic times and at the full trajectory is compatible with the counterexample at a prescribed schedule.
