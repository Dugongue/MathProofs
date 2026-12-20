# Upper bounds without any programmed input syntax

Consider arbitrary rational Newtonian three-body launches in a fixed dimension, with positive masses, collision-free on $[0,T]$. Let $N$ include the binary input length and let $p\ge1$ be requested absolute accuracy in bits. Use $q_{ij}=q_i-q_j$, $r_{ij}=|q_{ij}|$, $v_{ij}=v_i-v_j$. We prove two sufficient conditions. No lower bound on separation is given to either algorithm.

## A geometric time bound

Define the path length
$$
 L=\int_0^T\max_{i<j}|v_{ij}|/r_{ij}\,dt .
$$
Positions can be computed to error $2^{-p}$ in bit time polynomial in $N+p+\lceil L\rceil$. The length $L$ is invariant under common translations, boosts, rotations and positive Newtonian space-time rescaling. It charges fractional changes of separation and turning of the relative vectors.

### A local scale

Write $U=\max|v_{ij}|/r_{ij}$, $\Omega=\max\sqrt{(m_i+m_j)/r_{ij}^3}$, $\Lambda=\max(U,\Omega)$. There are absolute constants $c,C>0$ with
$$
 c\Omega^2\le\max |a_i-a_j|/r_{ij}\le C\Omega^2 .
$$
For the upper bound the mutual term is immediate. For the third mass $k$ put $\rho=\min(r_{ik},r_{jk})$. The difference in its two force fields is at most $C m_k r_{ij}/\rho^3$. When $r_{ij}\ge\rho/4$ bound the two fields separately. Otherwise integrate the derivative of $z/(z\cdot z)^{3/2}$ along their connecting segment. This estimate remains valid, with the original scales, on a complex tube $|\delta q_{ij}|\le\epsilon r_{ij}$ for all pairs and small absolute $\epsilon$. In the close case both relative arguments lie within one third of the shorter original vector from that vector, so the real part of the squared argument is positive. In the far case use separate neighborhoods. Cauchy estimates on a smaller tube give the corresponding Lipschitz estimate for relative accelerations in the frozen relative norm.

For the lower bound write $M=\sum m_i$, $R=\max r_{ij}$. The pair virial identity
$$
 \sum_{i<j}m_im_j q_{ij}\cdot(a_i-a_j)=-M\sum_{i<j}m_im_j/r_{ij}
$$
follows by expanding and pairing forces. Thus the maximum is at least $M/R^3$. If this is below $\delta\Omega^2$ for a sufficiently small fixed $\delta$, a pair attaining $\Omega$ has separation at most $\delta^{1/3}R$. The third body is at least $R/2$ away from both. Its differential force divided by the pair separation is at most $8CM/R^3$, less than half the mutual contribution. This gives the lower bound.

### Charging the steps to motion

On an interval with $\int U\le\eta$ small, each relative vector moves by at most $(e^\eta-1)$ times its starting length since $|(\log r_{ij})'|\le U$. Thus $\Omega$ remains comparable to its initial value. By the tube estimate, acceleration differences change by at most $C'\eta\Omega(0)^2 r_{ij}(0)$ with time zero reset to the interval start. Choose the pair attaining the acceleration lower bound there and project along that initial acceleration difference. The resulting scalar function has second derivative at least $c\Omega(0)^2 r_{ij}(0)/2$. On an interval of duration $t$ its endpoint sum minus twice its midpoint is at least $c\Omega(0)^2 r_{ij}(0)t^2/8$, but displacement bounds it by $O(\eta r_{ij}(0))$. Hence $\int\Omega=O(\sqrt\eta)$ on the interval. Split the orbit at successive fixed small increments of $L$ to conclude
$$
 \int_0^T\Lambda\,dt\le C(1+L).
$$

### Bit algorithm

Eliminate common translation and velocity by evolving two relative vectors and velocities and carrying the ballistic center of mass exactly. At a real starting point measure position errors by their maximum pairwise ratio to the frozen separations and velocity errors by their maximum ratio to $\Lambda r_{ij}$. In time units $1/\Lambda$ the vector field and its first derivative are bounded on a constant ball by the tube estimate. Complex Picard iteration gives a time disk of absolute radius $c_0>0$ and a uniform bound on the displacement in this norm. Indeed on a smaller closed ball of analytic paths the integral operator maps the ball to itself for radius times the field bound below the ball radius, and contracts for radius times the Lipschitz constant below one half. The same argument bounds the effect of initial errors by a constant.

Almost everywhere $|\Lambda'|\le C\Lambda^2$ by differentiating the finitely many scales and using the acceleration bound. Choose a dyadic step whose product with the computed scale lies in $[c_0/16,c_0/8]$, clipping at the endpoint and decreasing $c_0$ if needed. The choice uses squared rational comparisons. While normalized errors are small, computed and exact scales are within a factor two. Each full step charges a fixed positive amount to $\int\Lambda$, and all frozen scales change by bounded factors on that step. The Taylor remainder at degree $k$ is $O(2^{-k})$ in normalized units by the disk bound.

For an attempt of at most $J$ steps the starting scales and their reciprocals are bounded by $2^{O(N)}$ by rational input size. After $j\le J$ steps they are bounded by $2^{O(N+J)}$. Use $k$ and absolute fractional precision both equal to a sufficiently large constant times $N+p+J$. At each step approximate the inverse radii initially by dyadics and then compute Taylor coefficients exactly using
$$
 u_{ij}'=-u_{ij}^3(q_{ij}\cdot v_{ij}),\qquad
 a_i=-\sum_{j\ne i}m_j q_{ij}u_{ij}^3 .
$$
Indeed a perturbed initial inverse radius replaces $q_{ij}\cdot q_{ij}$ in the force denominator by that quantity plus the constant initial defect $u_{ij}(0)^{-2}-r_{ij}(0)^2$. On the tube this perturbs each normalized force by at most $2^{O(N+J)}$ times the initial absolute rounding error, by the scale bounds. Taking the precision constant large preserves boundedness and the smaller disk. Round the state after evaluating each step. Thus the normalized error satisfies $e_{j+1}\le C e_j+2^{O(N+J)-k}$, including norm changes. Induction keeps all errors small and yields the requested absolute accuracy after conversion back to physical coordinates.

The recurrences have fixed degree. If $D$ clears the initial and field denominators, coefficient $j$ has denominator dividing $j!D^{1+Cj}$ for sufficiently large fixed $C$, by the multinomial formula and the recurrence dividing by $j+1$. Cauchy bounds on the disk of physical radius comparable to $1/\Lambda$ give polynomial bit length for the numerators, including inverse radii. Reduced rational arithmetic, polynomial convolution and dyadic rounding therefore cost polynomial time per attempt. Start with $J=1$ and double on exhaustion. The step charge proves success by $J=O(1+L)$, with no length supplied.

## A different polynomial-space criterion

Let $z=(q,v)$ and put
$$
 \kappa=\log_2\max(1,\sup_{0\le t\le T}\|D_{z(0)}q(t)\|).
$$
If $\kappa$ has a fixed polynomial upper bound in $N$, prediction uses polynomial space. More precisely, given an upper bound $K\ge\kappa$ use $O(N+p+K+1)$ space up to fixed arithmetic workspace constants.

Set $B=N+\lceil K\rceil+1$. All bounds below denoted by $A$ are $2^{O(B)}$, with constants allowed to increase. Autonomy gives $v(t)=D_{z(0)}q(t) f(z(0))$ by differentiating time translation, where $f$ is the phase vector field. Initial forces are bounded by rational bit size. Hence speeds and positions are bounded by $A$. Energy conservation bounds the positive sum $\sum m_im_j/r_{ij}$ by kinetic energy plus absolute initial energy. Thus every inverse separation is bounded by $A$. The vector field and its first two derivatives are bounded by $A$ on the half-clearance tube.

The velocity derivative is bounded by integrating the acceleration derivative times $Dq$ over $T\le 2^N$. Thus the full fundamental matrix from zero has norm bounded by $A$. In canonical variables $(q,mv)$ it is symplectic (differentiate the Hamiltonian variational equation), so the inverse has the same Euclidean operator norm there. Changing variables costs at most $A$. Every subinterval propagator is consequently bounded by $A$.

Use rounded Euler with dyadic step $h=2^{-C(B+p)}$ clipped at the last step and per-step absolute error at most $h^2$ including force evaluation. Interpolate linearly on full steps. The residual relative to the vector field is bounded by $Ah$ while in the tube. On a shorter last step keep the final rounding error as a separate endpoint perturbation. Variation of constants around the true solution bounds the running supremum error $e$ by $A(h+e^2)$ after absorbing time, propagator and derivative bounds and initial rounding. A first crossing of $2Ah$ is impossible if $4A^2h<1$ and this radius is within the tube. Increasing $C$ gives error below $2^{-p}$. Counters, rounded coordinates and square-root evaluations by bisection need only $O(B+p)$ bits. The potentially exponential step count does not change space.

These estimates imply decision bounds with an inverse-exponential or larger promised threshold gap. They provide no general polynomial bound on either invariant, including on the encoded family of [the classification](Classification.md).
