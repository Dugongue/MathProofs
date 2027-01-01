# Every loop on a sphere as a limit of periodic trajectories

Fix integers $d\ge 2$ and $r\ge 0$. Write $\mathbb T=\mathbb R/(2\pi\mathbb Z)$, and use the ambient Euclidean coordinates to measure $C^r$ distance. A continuum means a nonempty compact connected metric space, possibly a singleton.

**Theorem.** In some finite dimension there is a homogeneous polynomial vector field $F$ with integer coefficients such that

* $x\cdot F(x)=0$ and $\operatorname{div}F(x)=0$ identically.
* Every trajectory is stationary or periodic.
* The unit sphere contains a great $d$-sphere $S$ of equilibria. For every $C^r$ loop $\gamma:\mathbb T\to S$ and every $\epsilon>0$, **every sufficiently large real $T$** occurs as the least period of a trajectory $x$ on the unit sphere satisfying

$$
\left\|x\left(\frac{T\theta}{2\pi}\right)-\gamma(\theta)\right\|_{C^r(\mathbb T)}<\epsilon.
$$

The field depends only on $d,r$. One can also require its derivatives through any preassigned finite order to vanish on $S$. The entire trajectory approximates the given loop in the ambient space. The only time change in the conclusion is linear.

**Consequence for orbit sets and measures.** Prescribe any sequence $T_n\to+\infty$. The simultaneous limits on $S$ of images of periodic trajectories of least periods $T_n$ and their normalized time measures, in Hausdorff distance and weak convergence respectively, are precisely

$$
(K,\mu),\qquad K\subset S\text{ a continuum},\qquad
\mu\text{ a probability measure with }\operatorname{supp}\mu\subseteq K.
$$

Here and below a finite initial segment of prescribed periods may be omitted. In particular, the support can be disconnected even when the orbit images converge to the entire great sphere.

## 1. Two reversible motions

The construction uses the universal ordinary differential equation of [Bournez and Pouly, Theorem 1.3](https://lmcs.episciences.org/6168/pdf#page=5). Their result supplies a fixed autonomous rational polynomial field with a scalar coordinate that can approximate any continuous real function on the real line with arbitrary positive continuous tolerance, along a suitable global solution.

Consequently there is a fixed rational polynomial field $P$ on $\mathbb R^m$ with $d$ designated coordinates, taken first, which along suitable solutions approximate any prescribed $d$ polynomials on $[-2,2]$ arbitrarily well in $C^r$. Indeed, take independent copies for their $r$-th derivatives, with constant error tolerance. Append $r$ successive integrators per copy initialized at zero time with the appropriate lower derivatives of the target at zero. The fundamental theorem of calculus bounds the error in each lower derivative by a fixed multiple of the tolerance. For $r=0$ use the original outputs directly.

Each scalar motion will run forward and backward once per clock cycle. To avoid forcing the combined output to retrace its path, choose $\phi$ with $\cos\phi=3/5$, $\sin\phi=4/5$. Then $\sin(k\phi)\ne 0$ for every integer $k\ge1$. Otherwise $e^{i\phi}$ would be a root of unity and the rational algebraic integer $2\cos\phi=6/5$ would be integral. Every real trigonometric polynomial therefore has the form

$$
f(\cos\theta)+g(\cos(\theta-\phi))
$$

for ordinary real polynomials $f,g$. Indeed $\cos(k\theta)$ and $\cos(k(\theta-\phi))$ span the two harmonics of order $k$, and cosines of multiples are polynomials in the cosine. These sums are dense in $C^r(\mathbb T)$ by Fejér approximation applied simultaneously to the derivatives through order $r$.

## 2. An orthogonal output map

Let $e_0,\ldots,e_d$ be the standard basis of $\mathbb R^{d+1}$. For $b\in\mathbb R^d$, put

$$
U(b)=R_1(b_1)\cdots R_d(b_d),\qquad
H(b)=I-2v(b)v(b)^t,\qquad v(b)=U(b)e_0,
$$

where $R_j$ rotates $e_0$ toward $e_j$ in their plane. The map $v$ on $(-\pi/2,\pi/2)^d$ parametrizes the open hemisphere $v_0>0$ with smooth inverse. Its coordinates are $v_0=\prod_j\cos b_j$ and $v_j=\sin b_j\prod_{k>j}\cos b_k$ for $j>0$, so one recovers the angles in reverse order.

Every loop in the unit $d$-sphere avoiding $e_0$ is $H(b(\theta))e_0$ with single-valued periodic real angles of the same regularity. Use the unit vector in the direction $e_0-\gamma(\theta)$ as $v$. Such loops are dense in $C^r$ for $d\ge2$. First approximate by smooth loops using trigonometric approximation and radial normalization. A smooth curve has zero $d$-dimensional area, as is seen by covering it by $O(1/\delta)$ balls of radius $O(\delta)$. A rotation arbitrarily close to the identity can thus move a missed point to $e_0$.

Use $d$ nonzero planar variables $Z_j$ to represent the angles, with $b_j=2\arg Z_j$ modulo $2\pi$. Denote the resulting matrix by $H_Z$. This is a rational orthogonal matrix, homogeneous of degree zero, since for $Z_j=(x,y)$ the cosine and sine are

$$
\frac{x^2-y^2}{x^2+y^2},\qquad \frac{2xy}{x^2+y^2}.
$$

The doubled angle allows polynomial denominator clearing using only conserved radii.

## 3. The field and its global periodicity

Use a frozen scalar $s$, a clock pair $(\xi,\eta)$, and two independent blocks indexed by $\beta\in\{0,\phi\}$. Each block has variables $(u_\beta,w_\beta,a_\beta)\in\mathbb R^m\times\mathbb R^2$. Include the planar variables $Z_j$ above and an output vector $Y\in\mathbb R^{d+1}$. Initially work where $s\ne 0$ and all $Z_j\ne 0$. A dot denotes the time derivative before clearing denominators. Set

$$
\dot s=0,\qquad
\dot\xi=-s^2\eta,\qquad \dot\eta=s^2\xi,\qquad
L_\beta=\xi\sin\beta-\eta\cos\beta.
$$

Within one block suppress the index and write $z=u/s$, $D(z)=\operatorname{div}P(z)$. Use

$$
\dot u=L s w P(z),\qquad
\dot w=L(-s u\cdot P(z)+a^2 D(z)),\qquad
\dot a=-L w a D(z).
$$

Finally with $J(x,y)=(-y,x)$ take

$$
\dot Z_j=\frac12\left(\sum_\beta L_\beta w_\beta P_j(u_\beta/s)\right)J Z_j,
\qquad \dot Y=\dot H_Z H_Z^t Y,
$$

where $\dot H_Z$ means the differential of the rational matrix applied to the displayed $\dot Z$. In particular it is independent of $Y$.

Each block preserves $|u|^2+w^2+a^2$ by cancellation. Its divergence is zero because the $u$ contribution $LwD$ cancels the $a$ contribution, and $\dot w$ is independent of $w$. The clock and the $Z_j$ have constant radii and zero divergence. The matrix $\dot H_Z H_Z^t$ is skew by orthogonality, so the same assertions hold for $Y$. Thus the field is tangent to spheres and divergence free. Solutions in the indicated domain exist for all time since the radii and $s$ keep them in compact subsets of that domain.

Over a clock cycle of length $2\pi/s^2$, both $L_\beta$ have zero integral. Each block follows an autonomous field for the signed time $\int L_\beta$, and hence returns exactly. The autonomous fields with $s$ fixed are complete by the same norm identity. The accumulated angle of $Z_j$ is half the change of $\sum_\beta (u_\beta)_j/s$, so these pairs also return. Finally $H_Z^tY$ is constant, implying return of $Y$. The period is least when the clock radius is positive, and a zero clock makes the whole state stationary.

All right sides are homogeneous rational functions of degree three in the full state. Their denominators divide a power of $s\prod_j |Z_j|^2$, up to integer constants. Multiply the field by

$$
M=C s^{2q}\prod_{j=1}^d |Z_j|^{2q}
$$

with $q$ sufficiently large and $C$ a positive integer clearing all coefficient denominators. Choose $q$ large enough to leave a factor of $s$ and of each $|Z_j|^2$ in every polynomial component, and any desired additional power of $s$. The resulting field vanishes off the original domain. On the domain the multiplier is a positive first integral, preserving zero divergence and rescaling time by a constant on each orbit. Norm preservation and zero divergence extend by polynomial identity. In particular the induced flow preserves surface measure on every sphere, by polar integration and continuity in the radius. The great sphere $S$ is given by $|Y|=1$ with all other coordinates zero.

## 4. Small auxiliary coordinates and exact periods

Choose solutions $y_\beta$ of $y'=P(y)$ from Section 1. Their first $d$ coordinates, denoted by $\pi y_\beta$, will supply the two summands of the desired angles. With $s>0$ small, prescribe

$$
(\xi,\eta)=s^{3/2}(\cos\theta,\sin\theta),\qquad
\theta=s^2 t
$$

in the original time. We exhibit the exact solutions for the blocks. For each $\beta$ solve

$$
\frac{d\lambda_\beta}{d\theta}
=-\sin(\theta-\beta)\sqrt{1-s|y_\beta(\lambda_\beta)|^2},
\qquad \lambda_\beta(0)=\cos\beta.
$$

For all sufficiently small $s$ this solution remains inside $(-2,2)$ through the cycle and converges to $\cos(\theta-\beta)$ in every fixed $C^k$ norm. Indeed, the primitive of $(1-s|y_\beta(\lambda)|^2)^{-1/2}$ from $0$ to $\lambda$ on $[-2,2]$ tends smoothly to the identity. At $\lambda_\beta(\theta)$ it equals its value at $\cos\beta$ plus $\cos(\theta-\beta)-\cos\beta$. Inverting proves the claim and periodicity.

Set, in each block,

$$
u=s y_\beta(\lambda_\beta),\qquad
a=0,\qquad w=\sqrt{s}\sqrt{1-s|y_\beta(\lambda_\beta)|^2}.
$$

The chain rule gives the $u$ equation since $L_\beta=-s^{3/2}\sin(\theta-\beta)$. Differentiating $|u|^2+w^2=s$ gives the $w$ equation. Put

$$
b_s(\theta)=\sum_\beta \pi y_\beta(\lambda_\beta(\theta)),\qquad
Z_j=s(\cos((b_s)_j/2),\sin((b_s)_j/2)),\qquad
Y=\sqrt{1-2s-(d+1)s^2-s^3}\ H(b_s)e_0.
$$

The angle and output equations hold by differentiation, and the total squared norm is one. Every coordinate except $Y$ tends to zero in $C^r$. The full trajectory therefore tends in that norm to the loop on $S$ with output

$$
H\left(\sum_\beta \pi y_\beta(\cos(\theta-\beta))\right)e_0.
$$

By Sections 1 and 2 these loops are dense in $C^r(\mathbb T,S)$. More explicitly, approximate the angles of a loop avoiding $e_0$ by trigonometric polynomials, split the polynomials into the two cosine arguments, then approximate the ordinary polynomials in each argument by the designated coordinates. Composition with the fixed cosines and the smooth matrix map is continuous in $C^r$ on this compact domain.

After polynomial multiplication the least period of this orbit is exactly

$$
T(s)=\frac{2\pi}{C s^{2+2q(d+1)}}.
$$

The normalized phase is still $\theta$. Once the two solutions have been chosen, every sufficiently small $s>0$ works for the remaining approximation error. The period formula covers every sufficiently large real period. This proves the theorem.

## 5. Simultaneous limits

Necessity follows from connectedness of Hausdorff limits of continua and the fact that any closed set disjoint from the limiting compactum has a neighborhood missed by all sufficiently late orbits.

Conversely, for $\delta>0$ take a finite $\delta$-net of $K$ in $K$ and move the mass of $\mu$ to nearest net points, resolving ties by a fixed order. The resulting discrete measures converge weakly to $\mu$ as $\delta\downarrow0$. Join the net points in a closed tour staying within $\delta$ of $K$. Indeed, any two points of $K$ are linked by a finite chain in $K$ of spherical steps less than $\delta$, since chain classes are relatively open and partition a connected space. Join consecutive points by short spherical arcs. Give travel a fraction at most $\delta$ of the time and distribute the remaining time as waits in proportion to the discrete masses. Zero-mass net points are still visited. Smooth loops approximate these continuous loops uniformly, so their images and normalized time measures have the same limiting pair as the error goes to zero.

For the $j$-th smooth loop the theorem gives a threshold for uniform error below $1/j$. Increase the thresholds if necessary so that they increase strictly to infinity. At $T_n$ use the largest index whose threshold has been reached. That index tends to infinity, and uniform approximation controls both Hausdorff distance and the integrals of continuous test functions. This proves the consequence.

For $d=3$ and $r\ge1$ there is also a knot-theoretic consequence. Every smooth knot in $S$ occurs up to ambient isotopy as the radial projection $Y/|Y|$ of a periodic trajectory, at every sufficiently large least period depending on the knot. Indeed the projection is smooth near $S$ and the approximating projected loops are arbitrarily $C^1$ close to a chosen smooth embedding. In a tubular neighborhood their nearest-point projections onto the knot are degree-one local diffeomorphisms and hence diffeomorphisms. They are therefore graphs of small normal sections, which can be moved to the zero section by fiber translations cut off away from that section. This statement concerns knots in the projected three-sphere.

The only universality theorem used here is O. Bournez and A. Pouly, [*A Universal Ordinary Differential Equation*](https://doi.org/10.23638/LMCS-16(1:28)2020), Logical Methods in Computer Science 16 (2020), issue 1, article 28, Theorem 1.3.
