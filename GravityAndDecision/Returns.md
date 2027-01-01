# Rational reachability and the volume of returns are independent

A computably enumerable set $A$ and a left computably enumerable real $0<\alpha\le1$ may be prescribed independently. We construct a smooth incompressible shear on the unit three-torus with a fixed open strip $S$ of volume $1/4$ for which

* eventual visits to $S$ on rational starting points have exactly the Turing degree of $A$,
* the volume of eventual visits is $1/4+3\alpha/4$,
* every finite-horizon volume is uniformly computable, and the least degree of a convergence modulus is precisely the degree of $\alpha$,
* the mean positive return time for normalized volume on $S$ is $1+3\alpha$.

In particular two systems can agree on **every rational hit decision** while the volumes have different degrees. They can also have the same mean return time and different rational decision degrees.

The setting of smooth solenoidal forcing from rest occurs in [OpenAI, *Finite Instructions and Solenoidal Shear Flows*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Finite-Instructions-and-Solenoidal-Shear-Flows-September-27-2026/manuscript.pdf). The proof below is independent. The information enters through the zero set of a computably smooth function.

## An open set of prescribed length and rational trace

Work on the circle, with markers $y_n=2^{-n-2}$ and closed set $E=\{0\}\cup\{y_n:n\ge0\}$. We construct an effectively open set $U$ of length $\alpha$ containing every rational outside $E$, omitting zero and containing exactly the markers indexed by $A$.

Choose computable strictly increasing rational lengths $0<\beta_s<\alpha$ tending to $\alpha$. These can be obtained by waiting for positive rational lower estimates and approaching the current running maximum by half the remaining gap. Start with the empty set. At stage $s$ enlarge the previous finite rational open union to length $\beta_s$. Exclude zero and the markers whose indices have not yet appeared. The desired rational points are effectively enumerable since membership of a rational in $E$ is decidable. Process one more point of a fair enumeration, waiting for its eligibility if needed. If uncovered, give it a small rational interval avoiding the current exclusions and costing strictly less than the increment.

To fill the remaining length, the complement of the current closure with the excluded markers removed is open and has length one minus the current length. Enumerate rational closed intervals inside this open set and take interiors. The check is effective away from zero since only finitely many markers there need inspection. A finite disjoint list of intervals of total length strictly larger than needed exists by approximation from inside, and can be found by search. Take the shortest initial list reaching the required length and trim its final interval to fit. The excluded set only decreases. Taking the union over stages proves the assertions.

## A computably smooth realization

There is a nonnegative computably smooth $h$ with $\{h>0\}=U$ and $\|h\|_\infty<1/4$. For each enumerated interval $(a,b)$ use the product of $\phi(y-a)$ and $\phi(b-y)$, where $\phi(t)=\exp(-1/t)$ for $t>0$ and zero otherwise. Use a local lift of each arc. Derivatives of positive order on the positive half-line are $\exp(-1/t)$ times polynomials in $1/t$, by differentiation. Since $v^m e^{-v}\le m!$ on $v\ge0$, there are effective uniform derivative bounds, and all derivatives extend by zero at the endpoint. Scale the $i$th bump by a positive rational making all norms through order $i$ at most $2^{-i-4}$ for $i\ge1$. The series has an effective tail bound at every derivative order and the required positivity set.

Put $g(y,z)=h(y)\sin(2\pi z)$. Use a computably smooth cutoff $\chi$ rising from zero at time zero to one at time one and constant thereafter, for example $\phi(t)/(\phi(t)+\phi(1-t))$. For any fixed positive computable viscosity $\nu$ set

$$
u(t,x,y,z)=\chi(t)g(y,z)e_x,\qquad
p=0,\qquad f=\partial_t u-\nu\Delta u .
$$

The divergence and advective term vanish. This solves the forced incompressible Navier–Stokes equations from rest, with mean-zero velocity and force, bounded derivatives of all orders and stationary force after time one. The time-one map from any time at least one is

$$
F(x,y,z)=(x+g(y,z),y,z)\pmod 1.
$$

## Exact finite horizons

Use $S=\{0<x<1/4\}$. Include time zero when testing visits. On a fixed fiber with drift $g$, the first $m+1$ inverse images of the strip are consecutive translates of an arc of length $1/4$. Since $|g|<1/4$, the lifted arcs overlap. Their union on the circle has length $\min(1,1/4+m|g|)$. If $g\ne0$ a long enough lifted interval has length strictly greater than one and covers every point. If $g=0$ the hit set is exactly the strip.

Thus on rational inputs one tests strip membership, the two rational zeros of the sine and membership of $y$ in $U$. The input $(1/2,y_n,1/4)$ detects $n\in A$. The same eventual decisions hold for continuous forward motion from rest since the accumulated translation is unbounded in the drift direction exactly when the drift is nonzero.

The finite-horizon volume is

$$
V_m=\int_{\mathbb T^2}\min(1,1/4+m|g(y,z)|)\,dy\,dz .
$$

It is uniformly computable by rational meshes using the effective first derivative bound for $g$ and the displayed Lipschitz operation. By monotone convergence $V_m\uparrow1/4+3\alpha/4$, since the sine vanishes on a null set. A modulus gives the limit, and the limit gives a modulus by searching for a strict error bound. This proves the exact degree.

For first positive return $\tau$ on $S$, the part of $\bigcup_{j=0}^m F^{-j}S$ first added at step $j$ has volume equal to that of points in $S$ with no visit in the preceding $j$ steps, by translating by $F^j$. Reflection $x\mapsto1/4-x$ preserves the strip and reverses $F$, so this equals the volume of $\{\tau>j\}$ in $S$. Hence

$$
V_m=\int_S\min(\tau,m+1)\,d\mathrm{vol}.
$$

Pass to the limit and divide by $1/4$. The truncated mean and the finite detector share the very same error up to this normalization.
