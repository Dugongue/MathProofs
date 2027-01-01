# Exact exceptional sets for a fluid component with zero initial value

Consider unforced incompressible Navier–Stokes on $\mathbb R^3$ at viscosity one. Take horizontal solenoidal initial velocity $f$, so $f_3=0$. Its vertical heat flow vanishes everywhere. We study the actual vertical velocity $u_3(t,z)$ as $t\downarrow0$.

**Theorem 1.** Let $1/2\le s<1$ and $d=2(1-s)$. For sufficiently small data in $H^s$, the sets that can occur as

$$
\left\{z\in\mathbb R^3\ \middle|\ \limsup_{t\downarrow0}|u_3(t,z)|=\infty\right\}
\tag{1}
$$

are exactly the $G_\delta$ sets of zero $d$-dimensional Hausdorff measure. Every such set occurs with initial velocity of arbitrarily small norm and finite absolute moments of every order. For bounded sets the datum can even be compactly supported. For every small datum, even the larger set where $u_3(t,z)$ fails to tend to zero has zero $d$-dimensional Hausdorff measure.

This includes the scale-invariant Sobolev exponent $s=1/2$, where the measure is length. All examples have global regular solutions for positive times. Unboundedness in (1) concerns only the initial trace.

There is a joint inverse theorem. Write $E=\ell^2(\mathbb N;\mathbb R)$ for the real sequence Hilbert space, and use linear data $Lx$ on its unit sphere. The map is small into $H^s$ and bounded below into $L^2$. Assume that its restriction to high spatial frequencies is Hilbert–Schmidt, meaning

$$
\sum_j\|\mathbf{1}_{\{|D|>1\}}Le_j\|_{H^s}^2<\infty
\tag{2}
$$

for an orthonormal basis $(e_j)$ of $E$. The low frequencies need only a bounded map. We use the topology of unit vectors modulo sign and write $u_x$ for the flow from $Lx$.

**Theorem 2.** Given a compact metric space $K$, prescribe two subsets

$$
P\subset K,\qquad W\subset K\times\mathbb R^3.
$$

The following specification is possible exactly when $P$ is a countable intersection of countable unions of closed sets, $W$ is $G_\delta$, and $\mathcal H^d(\operatorname{pr}_{\mathbb R^3} W)=0$.

* The entire space of directions satisfying $u_{x,3}(t,0)=O(t^{-3/2})$ at infinity is homeomorphic to $K$.
* On this space the directions satisfying $u_{x,3}(t,0)=o(t^{-3/2})$ at infinity correspond precisely to $P$.
* For the direction corresponding to $p\in K$, the set (1) is precisely $\{z\mid(p,z)\in W\}$.

The tests in this specification must hold for both representatives of a direction. The construction makes their truth independent of sign on the whole sphere. The big-oh bound is uniform on the indicated directions. Both the operator norm into $H^s$ and the Hilbert–Schmidt norm in (2) can be arbitrarily small.

Consequently the spatial sets where **some** direction satisfying the little-oh test has unbounded initial trace are exactly the analytic sets of zero $\mathcal H^d$ measure, allowing $K,P$ to vary. Indeed the projection is analytic. Conversely take $P=K$ a Cantor space, represent an analytic set as the projection of a closed subset of Baire space times $\mathbb R^3$, and embed Baire space as the $G_\delta$ of binary sequences with infinitely many ones by coding successive gaps. The representing subset becomes $G_\delta$ in the product. Here we use the closed projection theorem for analytic sets, as in A. S. Kechris, *Classical Descriptive Set Theory*, §14.

The Hilbert–Schmidt hypothesis in the upper bound matters. Even a compact high-frequency map can allow every point of a closed ball to occur as a point of unbounded initial trace for a suitable direction, while every such direction has just one exceptional point (§8).

The result strengthens the [dimension bound for a horizontal datum](../CubicChainsAndFluidTraces/Trace.md) and the [simultaneous observations at the two ends of time](../CubicChainsAndFluidTraces/TwoEnds.md). Three ingredients are a centered norm that works at the critical Sobolev endpoint, a periodic horizontal field that generates a vertical signal at **every** spatial phase, and a rearrangement of arbitrary Hausdorff covers that separates the observation times.

## 1. Small solutions and the centered estimate

Use $H_t=e^{t\Delta}$ and the projected derivative kernel $K_t$ of $-H_t\mathbb P\operatorname{div}$, with $\mathbb P$ the Leray projection. Write

$$
\mathcal B(v,w)(t)=\int_0^t K_{t-a}*(v\otimes w)(a)\,da .
$$

We use $|K_t(y)|\le C(\sqrt t+|y|)^{-4}$, obtained by writing the projection correction as the integral of third Gaussian derivatives from $t$ to infinity, and including the first Gaussian derivative. In particular $\|K_t\|_1\le C t^{-1/2}$.

For clarity, the small global mild solution of $u=H_t f+\mathcal B(u,u)$ is given by forward Picard iteration. For a space-time field take the frequency envelope $\sup_{t>0} e^{\sqrt t|\xi|}|\widehat u(t,\xi)|$. The bilinear envelope is bounded by $C|\xi|^{-1}$ times convolution of the input envelopes, by the triangle inequality and absorption of $e^{\sqrt{t-a}|\xi|}$ in half of the heat factor. With the weighted $L^2$ norm of weight $|\xi|^{1/2}$ this is bounded by the product of the two weighted norms, by $\dot H^{1/2}\hookrightarrow L^3$ and the dual embedding applied to the product of the inverse Fourier transforms of the envelopes. With weight one use $L^2\cdot L^3\subset L^{6/5}\hookrightarrow\dot H^{-1}$. For weight $|\xi|^s$ use $L^3\cdot L^{6/(3-2s)}\subset L^{6/(5-2s)}\hookrightarrow\dot H^{s-1}$ with the corresponding Sobolev embeddings. These give contraction for small $H^s$ data and continuity in the data. The bilinear term of each iterate tends to zero in $H^s$ at time zero by dominated convergence, since its Fourier integral has the stated envelope and tends pointwise to zero almost everywhere. At positive times the exponential weight gives all spatial derivatives and the equation then gives time derivatives. In particular the solution and iterates have

$$
\sup_{a>0}\sqrt a\,\|u(a)\|_\infty\le C\|f\|_{H^{1/2}},
\tag{3}
$$

by Fourier Cauchy–Schwarz. All constants for smallness below may depend on $s$.

Fix $z$ and center all balls $B_r$ at $z$. Put $\gamma=1-s$, so $d=2\gamma$, and take

$$
3/q=\gamma+1/2,\qquad 3/p=\gamma+1/4,\qquad
M_l(h)=\sup_{r>0}r^{-\gamma}\|h\|_{L^l(B_r)} .
$$

We claim that the vertical component of the full solution tends to zero at $z$ under the condition

$$
g=(1-\Delta)^{s/2} f,\qquad
r^{-\gamma}\|g\|_{L^2(B_r)}\longrightarrow0
\quad(r\downarrow0).
\tag{4}
$$

Assume (4). First $M_q(f)\le C M_2(g)$, and its small-radius quotients also tend to zero. For the input on $B_{2r}$ use the Sobolev embedding $H^s\hookrightarrow L^q$ after applying the inverse Bessel potential. On an annulus at distance $R=2^j r$, $j\ge1$, its kernel is bounded on $B_r$ against that annulus by $C R^{s-3}$, using the heat integral of $(1-\Delta)^{-s/2}$. Thus the contribution after division by $r^\gamma$ is at most

$$
C(r/R)^{1/2} R^{-\gamma}\|g\|_{L^2(B_{2R})}.
$$

Summation and dominated convergence prove both claims.

Two further bounds are

$$
M_p(H_a f)\le C a^{-1/8}M_q(f),\qquad
M_p(K_b*h)\le C b^{-1/2} M_p(h).
\tag{5}
$$

On $B_{2r}$ these follow by Young's inequality. For the far annuli use respectively the kernel bounds $C a^{-1/8} R^{-11/4}$ and $C b^{-1/2}R^{-3}$. Hölder's inequality on each annulus and the volume of the output ball give in both cases the additional summable factor $(r/R)^{1/4}$ times the appropriate local quotient at $2R$.

In fact $\sup_{0<a\le T}a^{1/8}M_p(H_a f)\to0$ as $T\downarrow0$. The preceding estimates give uniform smallness for small radii. For radii bounded below use $a^{1/8}\|H_a f\|_p\to0$ by approximation in $L^q$ by smooth compactly supported functions and Young's inequality. Now the same assertion holds with $u$ in place of $H_a f$. Indeed in (5) put one factor in the ordinary uniform norm (3). For the supremum with weight $a^{1/8}$ the iteration multiplier is bounded by

$$
C\|f\|_{H^{1/2}}\,t^{1/8}
\int_0^t(t-a)^{-1/2} a^{-1/2-1/8}\,da ,
$$

which is uniformly less than $1/2$ for sufficiently small data. Pass from the iterates to the limit at each positive time.

Write $\epsilon(t)=\sup_{0<a\le t}a^{1/8}M_p(u(a))$. By Hölder,

$$
\int_{B_r}|u(a,y)|^2\,dy
\le C\epsilon(t)^2 a^{-1/4}r^{3-6/p+2\gamma}
=C\epsilon(t)^2 a^{-1/4}r^{5/2}.
$$

Integrating against $K_{t-a}$ on the ball of radius $\sqrt{t-a}$ and successive doubled annuli now gives

$$
|u_3(t,z)|\le C\epsilon(t)^2\int_0^t(t-a)^{-3/4}a^{-1/4}\,da
=o(1),
$$

since the free vertical term vanishes. This proves the sufficiency of (4), including $s=1/2$.

## 2. The upper bounds

Under (2) put $g_j=(1-\Delta)^{s/2}\mathbf{1}_{\{|D|>1\}}Le_j$. The density $G=\sum_j|g_j|^2$ is integrable. For any unit input the high-frequency contribution to $|g|^2$ is at most $G$ by Cauchy–Schwarz, and the low-frequency contribution is uniformly bounded by band limitation. For a single datum one may simply take $G=|g|^2$. Outside

$$
N=\left\{z\ \middle|\ \limsup_{r\downarrow0}r^{-d}\int_{B_r(z)}G>0\right\}
$$

condition (4) holds for every input. This is a common exceptional set independent of the direction.

One has $\mathcal H^d(N)=0$. Indeed the differentiation theorem first gives Lebesgue measure zero because $d<3$. For each positive integer $m$ cover the subset with limsup greater than $1/m$ by arbitrarily small balls of mass greater than $r^d/m$ contained in an open neighborhood of arbitrarily small $G$-mass. The fivefold covering lemma bounds the Hausdorff cost by a constant times $m$ times that mass. Take the countable union.

The unboundedness condition is $G_\delta$ jointly in the input and point, by asking for arbitrarily large values on arbitrarily short open time intervals adjacent to zero. The little-oh condition at infinity is a countable intersection over error tolerances of countable unions over starting times of closed conditions at all later rational times. These assertions use positive-time continuity. They pass to the quotient for the tests on both signs, for example by using local continuous choices of sign on a countable open cover and requiring both tests there. This proves necessity in both theorems.

## 3. A periodic field generating vertical motion at every point

For horizontal data $h$ abbreviate the quadratic vertical observation to

$$
Q(h;t,z)=\mathcal B(H_\cdot h,H_\cdot h)_3(t,z).
$$

We first construct a smooth periodic horizontal solenoidal $h$ and constants $0<a_0<a_1$, $c>0$ such that

$$
\max_{a_0\le a\le a_1}|Q(h;a,z)|\ge 2c
\qquad\text{for every }z\in\mathbb R^3 .
\tag{6}
$$

Take four integer wave vectors $k_i$ and $b_i=(-k_{i,2},k_{i,1},0)$. Choose the horizontal projections pairwise nonparallel, all $k_{i,3}\pm k_{j,3}$ nonzero for $i<j$, and require the numbers

$$
|k_i+k_j|^2,\quad |k_i-k_j|^2,\quad |k_i|^2+|k_j|^2,\qquad i<j,
$$

to be mutually distinct. These conditions avoid finitely many nonzero polynomial zero sets in the twelve entries, possible on the integer lattice by successive univariate polynomial uniqueness.

Put $h(z)=\sum_i b_i\cos(k_i\cdot z+\theta_i)$. Each self-interaction vanishes by orthogonality. For $i<j$ and $k=k_i\pm k_j$, the coefficient of $e^{-t|k|^2}$ in $Q$ is a nonzero constant times

$$
\sin\big((k_i\cdot z+\theta_i)\pm(k_j\cdot z+\theta_j)\big).
$$

Indeed the vertical projection leaves just the pressure term with multiplier proportional to $i k_3(b_i\cdot k)(b_j\cdot k)/|k|^2$, nonzero by the choices. Both orders give the same multiplier. Time integration gives the difference of exponentials at rates $|k|^2$ and $|k_i|^2+|k_j|^2$ divided by the difference of the rates. No other pair contributes at the first rate. If the reading vanished identically in time, independence of the exponentials would force $2(k_i\cdot z+\theta_i)\in\pi\mathbb Z$ for each $i$. Choose a nonzero integral relation $\sum_i m_i k_i=0$ and phases with $2\sum_i m_i\theta_i\notin\pi\mathbb Z$. This excludes simultaneous vanishing. Analyticity in time and compactness of the spatial torus give (6), say on $[1,2]$.

Write $h=(\partial_2\psi,-\partial_1\psi,0)$ with a periodic smooth stream function. For any finite union $V$ of $N$ unit grid cubes in $\mathbb R^3$, multiply $\psi$ by a smooth cutoff equal to one in the $D$-neighborhood of $V$ and zero outside the $(D+2)$-neighborhood. Such cutoffs have all derivatives uniformly bounded, by mollifying a neighborhood indicator at fixed radius. Denote the new velocity by $h_V$. We can fix a single $D$ so that

$$
\max_{1\le a\le2}|Q(h_V;a,z)|\ge c\qquad(z\in V).
\tag{7}
$$

Indeed the two velocities are uniformly bounded and agree on the ball of radius $D$ around each such point. Their heat evolutions agree up to a uniformly vanishing error on the concentric half-ball through time two by Gaussian tails. The integral of $|K_b|$ outside that half-ball is $O(1/D)$, uniformly for $b>0$, and its full integral is $O(b^{-1/2})$. This proves the uniform comparison. In particular the number and arrangement of the cubes are immaterial.

Also, uniformly in $V$,

$$
\|H_a h_V\|_\infty\le C\min(1,a^{-1/2}),\qquad
\sup_{\substack{a>0\\ \operatorname{dist}(z,V)\ge R}}|Q(h_V;a,z)|\le \eta(R),
\qquad \eta(R)\longrightarrow0.
\tag{8}
$$

The first estimate uses the bounded stream function. For large times the quadratic estimate follows from the integral of $(a-\tau)^{-1/2}\min(1,\tau^{-1})$, which tends to zero. On bounded time intervals use the preceding comparison with the zero field, increasing the distance. Take $\eta$ nonincreasing. Finally $\|h_V\|_2+\|\nabla h_V\|_2\le C\sqrt N$ by the support volume bound.

## 4. Separating the scales of an arbitrary cover

We give the construction for a continuous choice of unit representatives $x(p)\in E$, $p\in K$, with the following supply of linear functionals. For each open set in $K$ and each point in it there is a bounded real linear functional on $E$ whose values on the representatives lie in $[0,1]$, equal one near the point and vanish outside a closed subset of the open set. A common positive lower bound in place of one suffices after a fixed adjustment of constants. Section 6 supplies these representatives. For Theorem 1 take a singleton with $E=\mathbb R$ and representative one.

Write $W=\bigcap_{n\ge1}U_n$ with the $U_n$ decreasing open in $K\times\mathbb R^3$, and let $S$ be its spatial projection. For each $n$ take countably many product neighborhoods covering $W$ inside $U_n$. We obtain one list indexed by $i$, with labels $n_i$, bounded spatial balls $V_i$, margins $\rho_i>0$, and functionals $\ell_i$ such that

* $|\ell_i(x(p))|\le1$, and the product of the support of this function on $K$ with the closed $\rho_i$-neighborhood of $V_i$ is contained in $U_{n_i}$,
* for every $(p,z)\in W$ and every $n$ some $i$ has $n_i=n$, $z\in V_i$ and $|\ell_i(x(p))|\ge c_0>0$ with a fixed $c_0$.

This follows by taking smaller product boxes inside the open sets and using second countability. When $W$ is empty we can use zero short-time data.

For each $i$ we will cover $S\cap V_i$ by dyadic cubes at a collection of scales reserved for this index. At a used integer scale $k$ put $\lambda=2^k$, write the chosen cubes as $\lambda^{-1}V$ with $V$ a union of $N_k$ unit cubes, and use the field

$$
F_k(x,z)=n_i\ell_i(x)\,\lambda^{1/2} h_V(\lambda z).
\tag{9}
$$

Thus the quadratic reading of this level at $t$ is exactly $n_i^2\ell_i(x)^2 Q(h_V;\lambda^2t,\lambda z)$, by parabolic scaling of the bilinear integral. The following arrangement of the covers gives the required smallness and separation.

For each $j\ge1$ choose increasing integers $G_j\ge j+1$ bounding all $n_i(1+\|\ell_i\|)$ for $i\le j$, and put $B_j=8G_j^2$. Partition sufficiently large integer scales into successive finite intervals $[M_j,M_{j+1})$, each of length a positive multiple of $B_j$. Within each consecutive block of length $B_j$ starting at $m$ in that interval, reserve

$$
k=m+2G_j i,\qquad 1\le i\le j
\tag{10}
$$

for index $i$. Thus the gap between any two reserved scales is at least the larger of their two $G$ values, including across interval boundaries. Require $M_j$ so large that, for every $i\le j$, any union of cubes at $k\ge M_j$ each meeting $V_i$ lies within $\rho_i/2$ of $V_i$ and

$$
n_i^2\eta(2^{M_j}\rho_i/2)\le1.
\tag{11}
$$

Let $R_j\ge2$ be increasing radii such that the balls $V_i$ for $i\le j$ with their $(D+5)$-neighborhoods are inside the ball of radius $R_j$ about zero. This contains the supports in (9) on the $j$th interval. If $S$ is bounded, all $V_i$ may be taken inside a fixed bounded region.

Here is the choice of endpoints and covers without any regularity assumption on $S$. Let $A_j=R_j^{2j+6}G_j^2 2^{4B_j}$ and fix an arbitrarily small $\delta>0$. After choosing $M_j$, take a preliminary dyadic cover of $S\cap V_j$ at scales at least $M_j$, costing at most $\delta 2^{-j}/A_j$ in the sum of side lengths to the power $d$. This is possible since $\mathcal H^d(S)=0$, by covering each ordinary ball by boundedly many comparable dyadic cubes. Discard cubes missing the target. Choose $M_{j+1}$ so far out that the tails at and beyond it of **all** preliminary covers through $j$ have combined cost at most $\delta 2^{-j-1}/A_{j+1}$, in addition to the length and margin requirements. This is a finite list of summable tails. Thus preliminary cost in the $j$th interval is at most $2\delta 2^{-j}/A_j$.

Move every preliminary cube of index $i$ to the reserved scale (10) in its own block by taking its ancestor or all its descendants there, discarding descendants not meeting $S\cap V_i$. Each move changes the scale by at most $B_j$ and increases the cost by at most $2^{3B_j}$. Merge duplicates. Every target remains covered, every used scale has only finitely many cubes, and with $g_k=G_j$ and $j(k)=j$ on this interval we have

$$
\sum_{k\ \mathrm{used}}R_{j(k)}^{2j(k)+6} g_k^2 N_k 2^{-kd}\le 2\delta .
\tag{12}
$$

This choice permits very long gaps between scales without requiring a covering bound at every small radius.

Let $L_0 x=\sum_k F_k(x,\cdot)$. It is a Hilbert–Schmidt map into $H^s$ of norm at most $C_s\sqrt\delta$. Indeed the Hilbert–Schmidt norms of one level into $L^2$ and of its gradient into $L^2$ are bounded respectively by $C g_k\sqrt{N_k}\,2^{-k}$ and $C g_k\sqrt{N_k}$, since the level has rank at most one. On the dyadic Fourier shell of index $l\ge0$ multiply the lesser of the first bound and $2^{-l}$ times the second by $2^{sl}$. The result is at most

$$
C\, 2^{-\min(s,1-s)|l-k|}\,g_k\sqrt{N_k}\,2^{-kd/2}.
$$

The low ball satisfies the same estimate with $l=0$. Discrete convolution from $\ell^1\times\ell^2$ to $\ell^2$ and (12) prove convergence and the claim. The data are horizontal and solenoidal. For a unit input the absolute moment of order $m\ge0$ of each level is bounded by

$$
C R_{j(k)}^{m+3/2}2^{-sk}g_k\sqrt{N_k}\,2^{-kd/2}
$$

by Cauchy–Schwarz on its support. Summing by (12) and Cauchy–Schwarz in $k$ gives finite absolute moments of every fixed order, since $j(k)\to\infty$. At orders zero and one the bounds are $O_s(\sqrt\delta)$. For bounded $S$ we have fixed compact support.

## 5. Reading the full nonlinear trace

We may add to $L_0$ a small bounded linear map $L_\infty$ into horizontal solenoidal $L^2$ fields with Fourier support in the unit ball. For unit inputs its free field is uniformly bounded. We show that for the sum the unbounded-trace relation is still exactly $W$.

For the free evolution $v_k$ of a level, put $Y(a)=-\tfrac12\log_2 a$. By (8) and scaling,

$$
\|v_k(a)\|_\infty\le Cg_k a^{-1/4}2^{-|k-Y(a)|/2}.
\tag{13}
$$

Since $g_k\le k$ at the reserved scales, the whole free field $v$ is $O(a^{-3/10})$ on $0<a\le1$ by summation. The solution has the same bound for sufficiently short time, uniformly in the input. Indeed contraction in the supremum norm with weight $a^{3/10}$ gains a factor $T^{1/5}$ by the kernel estimate and the iterates agree with those in §1. Substitution gives

$$
\|u-v\|_\infty=O(t^{-1/10}),\qquad
\|u-v-\mathcal B(v,v)\|_\infty=O(t^{1/10}).
\tag{14}
$$

The terms of the quadratic expression involving $L_\infty$ are $O(t^{1/5})$ by the same kernel estimate.

Write $Y=Y(t)$. The contribution of a pair $k,l$ to the quadratic term is bounded in uniform norm by

$$
C g_k g_l\,2^{-(|k-Y|+|l-Y|)/4}.
\tag{15}
$$

In (13) at input time $a\le t$ replace the exponential by $2^{-|k-Y|/4}(t/a)^{1/8}$, using the triangle inequality. The time integral then costs $C t^{1/4}\int_0^t(t-a)^{-1/2}a^{-3/4}\,da=C'$. In particular the expansion is absolutely convergent at every positive time.

At large $Y$ keep only the single used scale $k_*$ closest to $Y$, breaking ties arbitrarily. All terms except its self-interaction contribute $o(1)$ uniformly. To verify this, for any other $k$ the distance $|k-Y|$ is at least half the gap to $k_*$, hence at least $\max(g_k,g_{k_*})/2$. For infinitely many used scales $k_*\to\infty$, so the sum of $g_k 2^{-|k-Y|/4}$ over the other scales is at most $C2^{-g_{k_*}/16}$ by summing a geometric tail with $g_k\le 2|k-Y|$. Multiplication by the remaining factor $g_{k_*}$ still gives a vanishing error. A finite list gives a vanishing full sum directly.

Thus, uniformly in space and on the input unit sphere, the actual vertical reading for an infinite list is

$$
u_{x,3}(t,z)=n_i^2\ell_i(x)^2 Q(h_V;2^{2k_*}t,2^{k_*}z)+o(1),
\tag{16}
$$

where $i,V$ belong to $k_*$. For $(p,z)\in W$, choose an index with label $n$ witnessing the second covering property for each $n$. Some cube for that index contains $z$. By (7) there is a time between $2^{-2k}$ and $2\cdot2^{-2k}$ with absolute leading value at least $c c_0^2 n^2$. Its nearest scale is $k$ by the gaps. These scales go to infinity as $n$ grows. Conversely if $(p,z)\notin U_N$, for every label $n_i\ge N$ either the functional vanishes on $x(p)$ or $z$ is outside the $\rho_i$-neighborhood of $V_i$. In the latter case (11) bounds the leading value by one. The remaining labels give a common bound $C N^2$ by (8). This proves the assertion, independently of the representative's sign. More generally (14) shows that changing sign gives readings differing by $o(1)$ at zero for all inputs.

Taking $E=\mathbb R$, the singleton model and $L_\infty=0$ proves the sufficiency assertion in Theorem 1.

## 6. Prescribing the late directions

Here we use the two-scale observation result in [*A non-Borel decay problem in a pencil of hyperplanes*, §1](../CubicChainsAndFluidTraces/Signal.md). We state exactly what is needed. For countably many finite-coordinate homogeneous real quadratic equations and a sequence of positive multiples $b_j$ of individual coordinates, there is a horizontal solenoidal data map $L_\infty$ supported in Fourier space on $|\xi|\le1$. In $L^2$ it is a positive scalar times an isometry, as small as desired, with angular Fourier $L^2$ norm $\kappa r^{-6/5}\|x\|$ for $0<r\le1$ and small $\kappa$. Failure of an equation precludes $O(t^{-3/2})$ for the vertical velocity at the origin. On solutions of the equations with bounded $(b_j(x))$, big-oh holds, uniformly for a common sequence bound, and little-oh holds exactly for $b_j(x)\to0$. We use this result only before adding the short-time part. The stability argument in §7 is needed for that addition.

Write $P=\bigcap_{n\ge1}\bigcup_{j\ge1} C_{n,j}$ with $C_{n,j}$ closed and increasing in $j$ for each $n$. Let $r_{n,j}$ be distance to $C_{n,j}$ clipped at one, with value one for the empty set. Fix a continuous $0\le\phi\le1$ supported in $[1/2,3]$ and equal to one on $[1,2]$. In any enumeration without repetitions of the positive triples use the sequence of continuous functions

$$
d_{n,j,l}(p)=2^{-n}\phi(l\,r_{n,j}(p)).
$$

This sequence tends to zero precisely on $P$. For each fixed pair $n,j$ only finitely many $l$ give nonzero values at a given point. If the point lies in $P$, for each $n$ only finitely many $j$ can contribute. If a row $n$ fails, every $j$ admits some $l$ with value $2^{-n}$.

For nonempty $K$ take a countable unital rational subalgebra of $C(K,\mathbb R)$ containing these functions, separating points and closed under $f\mapsto\sqrt{|f|}$. Include a countable supply of functions in $[0,1]$ equal to one on a smaller neighborhood and supported inside a larger one, sufficient for every point and open neighborhood. For instance use distance cutoffs from a countable dense set with rational inner and outer radii. One obtains the algebra by iterating the operations. Choose positive weights $w_f$ with $\sum_f w_f^2(1+\|f\|_\infty)^2<\infty$ and write $y_f=x_f/w_f$, $h=y_1$. Use the equations

$$
h(y_{f+g}-y_f-y_g)=0,\qquad h y_{fg}=y_fy_g .
$$

At $h=0$ the square equations force all coordinates to vanish. Otherwise the ratios $y_f/h$ define a unital rational homomorphism positive on nonnegative members by the square-root property. Comparison to rational constants makes it bounded in the uniform norm. It is evaluation at a point of $K$. Indeed, if no point had all the prescribed values, compactness would give finitely many discrepancies whose squared sum is strictly positive everywhere. Extend the homomorphism by continuity to the real algebra closure to use real constants in that sum. The extension remains positive by approximation and comparison with rational lower bounds, contradicting its value zero on the sum.

Therefore the unit solutions modulo sign are exactly $K$, with continuous representatives

$$
x(p)=(w_f f(p))_f\,\big/\,\|(w_f f(p))_f\|_2 .
$$

Continuity follows by summability and the constant coordinate, and compactness gives the homeomorphism. Here $h$ is bounded above and bounded away from zero on the representatives. Thus the cutoff coordinates $y_f$ divided by a common upper bound for $h$ supply the functionals in §4, with a common positive lower bound on the smaller neighborhoods. Take the sequence $b_j$ to be the logical coordinates $y_{d_{n,j,l}}$ in the chosen enumeration. It is uniformly bounded on the solutions and tends to zero exactly over $P$. This gives the required $L_\infty$. For $K$ empty use square equations killing every coordinate and no short-time data.

## 7. Stability at infinity without a rotation hypothesis

Choose the small map $L_\infty$ first, then use (12) to make $\|L_0\|_{E\to L^2}$ less than half its lower bound. Thus $L=L_\infty+L_0$ is bounded below in $L^2$ and satisfies (2). We verify that the arbitrary spatial arrangement of the short-time data does not alter the late tests.

Write $v_0,v_\infty$ for the free fields and $v=v_0+v_\infty$. By the angular bound of §6 and radial integration, the late $L^2$ and uniform decay exponents of $v_\infty$ are $3/20$ and $9/10$. Those of $v_0$ are $5/4$ and $2$. Indeed the short-time part has zero mean by its stream representation and summable $L^1$ bounds, and its first absolute moment is uniformly small by §4. Subtracting the unshifted Gaussian in its heat convolution costs one kernel derivative, giving the stated powers. All free bounds have small constants.

For $i=1,2,3$ put $\alpha_i=3/20+(i-1)2/5$. Use $X_i$ for fields satisfying

$$
\sup_{t\ge1} t^{\alpha_i}
\left(\|v(t)\|_2+t^{3/4}\|v(t)\|_\infty\right)<\infty .
$$

For the part of $\mathcal B$ with input times at least one, $X_i\times X_j$ maps boundedly into $X_{i+j}$ when $i+j\le3$. On $1\le a\le t/2$ use the product in $L^1$ and kernel bounds $C t^{-5/4},C t^{-2}$. The integral costs at most $C t^{1-\alpha_i-\alpha_j}$ since $\alpha_i+\alpha_j<1$. On the second half use the integrable uniform operator bound $C(t-a)^{-1/2}$ with one factor in uniform norm and one in the desired output norm. The identity $\alpha_{i+j}=\alpha_i+\alpha_j+1/4$ gives the claim.

The input times below one give a small source in $X_3$ for $\mathcal B(u,u)$ and $\mathcal B(v,v)$. For $t\ge2$ use the bounded small $L^2$ norms there from §1 and the same kernel bounds. For $1\le t\le2$ split the early times at $1/2$, using (3) on the later portion. Thus the small contraction in $X_1$ on late times with the known early source gives $u\in X_1$. It agrees with the global solution by uniqueness on compact positive time intervals, using the integrable kernel in uniform norm on successive short intervals. Substitution gives $u-v\in X_2$, then $u-v-\mathcal B(v,v)\in X_3$. In particular at the origin

$$
u_{x,3}(t,0)=\mathcal B(v,v)_3(t,0)+O(t^{-17/10}).
$$

This precision requires no rotational cancellation. The same argument applies with $v_\infty$ alone. The quadratic terms involving $v_0$ are $O(t^{-2})$ in uniform norm. On the first half of the integral the product of free $L^2$ bounds is integrable since $5/4+3/20>1$. On the second half the free uniform bounds cost at most $C t^{1/2-2-9/10}$. Consequently the change in the late reading is uniformly $o(t^{-3/2})$. This preserves both tests on the entire sphere, completing Theorem 2.

## 8. Compactness of the high frequencies alone does not suffice

Replace (2) by compactness of the high-frequency map into $H^s$. For any compact metric space $K$ and any continuous $\sigma:K\to\mathbb R^3$, the same late tests of Theorem 2 can now coexist with

$$
W=\{(p,\sigma(p))\mid p\in K\}.
$$

In particular $\sigma$ may be the identity on a closed ball of positive radius. This violates the spatial projection bound even for a compact family with singleton exceptional sets.

To prove this, use the single datum $f$ constructed in §§3–5 for the set $\{0\}$. Each nonzero scalar multiple of sufficiently small norm retains (1) equal to $\{0\}$, also after adding a small horizontal band-limited field. Indeed the quadratic term in (16) is multiplied by the square of the scalar, and (14) and the bounded free field estimate still apply. Translation simply moves the exceptional point.

The fields $a(p)=f(\cdot-\sigma(p))$ form a compact subset of $H^s$ by translation continuity. Let $H$ be their closed linear span. It consists of horizontal solenoidal fields supported in one fixed ball. There is a compact operator $T$ on $H$ and a continuous $b:K\to H$ with $Tb(p)=a(p)$. In finite dimension use the identity. Otherwise fix an orthonormal basis and cut it into successive finite blocks so that the norms of all the tails beyond block $j$ of $a(p)$ are at most $2^{-2j}$ uniformly in $p$, possible by compactness. Let $T$ multiply block $j$ by $2^{-j}$. Multiplication of $a(p)$ by the inverse block factors converges uniformly in $H$ by the tail choice and gives $b$.

In §6 include the continuous coordinate functions $b_i$ of this map in the countable algebra. Use an extra Hilbert summand with coordinates $z_i$ in this basis, and impose $(z_i-y_{b_i})^2=0$ for every $i$. The normalized evaluations are now proportional to

$$
\big((w_f f(p))_f,\,b(p)\big),
$$

where $f$ in the first block ranges over the algebra. The total norm before normalization is still continuous, bounded above and bounded away from zero. Thus the same late construction on the enlarged space gives precisely $K$ and $P$. After choosing $L_\infty$, take $L_0$ to be a small positive scalar times $T$ on the extra summand and zero on the first block. It is compact into $H^s$, and its norm may be made smaller than half the $L^2$ lower bound of $L_\infty$. All late estimates in §7 apply by fixed support and zero mean, which pass to the closed span by $L^2$ convergence on that support. At the chosen directions the added field is a nonzero scalar multiple of $a(p)$. Hence (1) is the required singleton for either representative. This proves the claimed separation between the two assumptions.
