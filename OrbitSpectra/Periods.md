# Local laws of individual periodic orbits

Jarosław Duda's [How small can a quasicrystal be?](https://zenodo.org/records/23557080), v6, studies convex bodies of pattern frequencies and the role of periodic types on exposed faces. This motivates the question here about periodic averages. No lattice result is assumed. Our input is the construction in Cross31, *Universal escape profiles in a volume-preserving polynomial flow with only periodic motion*, Sections 1–6, called the base construction below.

## The disk theorem

Fix $k\ge2$. There exists one homogeneous integer polynomial vector field in finite dimension, divergence free and tangent to every centered sphere, with every moving orbit periodic, and a linear observation into three-space with the following property.

Let $C\subset[0,1]^2$ be closed, contain the bottom edge and have complement effectively open relative to the halting oracle. On a suitable rationally parametrized arc of unit equilibria, let $M_x$ consist of limits of single full-period observation averages from unit starts tending to the equilibrium at $x$. Include stationary averages. Put $p=(0,0,1)$ and
$$
 D_t=\{y:|y|\le1,\quad t y_1+(1-t)(y_3-1)=0\},\qquad S_t=D_t\cap S^2.
$$
Then
$$
 M_x=\bigcup_{t\in C_x}D_t,\qquad C_x=\{t:(x,t)\in C\}.
$$
In fact every probability law on at most $k$ points of any one $S_t$ occurs as a weak limit of individual time distributions of the observation. Every limiting law is supported on one such $S_t$.

## 1. Keeping the rotation axis

In Section 1 of the base construction use the complement of $C$ directly in place of the complement of the transformed hypograph. The grid argument uses only closedness and the stated oracle condition. Uncancelled interior rectangles eventually exclude every exterior point together with a neighborhood, and clearance of the first $n$ tests allows nearest grid approximations of every point of positive height in $C$. Thus we retain the same field $F(z)$ and change only the arc index. Observe twice the homogeneous $Y$ block.

By Sections 4–5 all blocks except $Y$ stay uniformly close to their equilibrium values. On each orbit the affine $Y$ rotates about the fixed axis $(b_c,0,b_n-b_c)$. If maximal displacement does not tend to zero, pass to a subsequence bounded away from zero. The detuning estimates there give rounded indices with $n\to\infty$, $k_a/n\to x$ and, on extraction, $k_c/n\to t\in C_x$. Indeed the errors in $b_j-rk_j$ are at most $|r|^{d+2}$, negligible compared with $|rn|$. The axis line therefore tends to the line spanned by $(t,0,1-t)$. Since the homogeneous scale tends to one half, the observations are uniformly approaching $S_t$ by conservation of length and axial projection. In the vanishing displacement case the limit is $p$.

Conversely for any $t>0$ in the fibre take samples approaching $(x,t)$. The angle lower bound in Section 6 is $3n^{3/2}/(32\sqrt2)$, so a full turn is available on each sufficiently late sample. Section 3 lifts that finite segment to a periodic orbit and radial normalization tends to the identity. Thus one and the same approaching sequence of orbits visits approximants to every prescribed finite list on the circle. The singleton $S_0$ needs only the equilibrium.

## 2. A volume-preserving change of speed

Introduce frozen scalars $a_j,b_j$ and frozen vectors $q_j$ of the dimension of $z$, for $1\le j\le k$. Put
$$
 g=\prod_j (|a_jz-b_jq_j|^2+a_j^4),\qquad
 T=4^k\left(|z|^2+\sum_j(a_j^2+b_j^2+|q_j|^2)\right)^{2k}.
$$
Then $0\le g\le T$ by the triangle inequality and $2ab\le a^2+b^2$. Add two coordinates $u,v$, write $Fg=\nabla_z g\cdot F$, and set
$$
 \dot z=[g u^2+(2T-g)v^2]F(z),\qquad
 (\dot u,\dot v)=-(Fg)uv(-v,u).
$$
Extend the arc by zeros. Degrees agree, coefficients are integral, both squared radii are conserved and $T$ is constant. The two divergences are $(u^2-v^2)Fg$ and its negative.

If $g$ vanishes, one factor vanishes identically for these frozen parameters, so $Fg=0$ and the speed is constant. Zero auxiliary radius or stationary base gives a stationary lift. Otherwise for $g>0$ the base speed is bounded below along the compact base orbit. For a lifted real angle $\theta$ of $(u,v)$ the expression
$$
 T\theta-(T-g)\sin(2\theta)/2
$$
is constant. Its angle derivative is the base speed divided by $u^2+v^2$, while $\dot\theta=-(Fg)uv$. These identities give cancellation by the chain rule. Strict increase in the angle at fixed base point forces exact return after a base period. Thus the lift preserves periodicity. Its projected paths are unchanged or stationary, so the preceding support bound still applies.

## 3. Prescribing masses on one circle

Fix a regular base orbit from Section 1 and distinct visited states $w_j$ approximating the desired points, with prescribed positive masses $p_j$ summing to one. Use one factor per state and make unused factors positive constants in $z$ by taking $b_j=0$ and small nonzero $a_j$. Take $v=0$ and $u$ small and nonzero. For used factors choose
$$
 a_j=\epsilon_j,\quad b_j=\sqrt{\epsilon_j},\quad q_j=\sqrt{\epsilon_j}w_j .
$$
In old time the new period measure has density proportional to
$\prod_j(|z-w_j|^2+\epsilon_j^2)^{-1}$ over used indices. On the minimal period circle each state occurs once. Near visit $j$ its unnormalized integral is asymptotic to $c_j/\epsilon_j$ where
$$
 c_j=\frac{\pi}{|F(w_j)|\prod_{\ell\ne j}|w_j-w_\ell|^2}.
$$
Indeed distance grows to first order as speed times absolute time offset. Rescale the offset by $\epsilon_j$ and use domination by a constant times $(1+s^2)^{-1}$ in rescaled time, keeping other visits outside the neighborhood. Away from visits the integral stays bounded. The same argument inserts any continuous test function with its value at the visit. Choosing $\epsilon_j=\delta c_j/p_j$ and sending $\delta$ to zero gives the prescribed masses. Take a diagonal sequence over the approaching orbits with all new coordinates tending to zero. Normalizing the enlarged starts to unit length changes time by a constant factor and observations by a factor tending to one by homogeneity.

Every point of a disk is on a chord, so two masses suffice for the asserted averages. Conversely support on one circle forces the average into its disk.

## 4. Geometry recovered from averages

**Convexity.** The union is convex exactly when $C_x\cap(0,1]$ is an interval, allowing the empty set. In coordinates $(y_1,1-y_3)$ each positive parameter specifies a ray of direction $(1-t,t)$ inside the ball. The zero projection gives only the pole. An interval of directions gives a convex cone including the origin. Conversely a segment joining nonpolar points from two directions takes all intermediate directions.

**Exposed points.** The convex hull is compact, and its extreme and exposed points both equal $\bigcup_{t\in C_x} S_t$. Each such unit point exposes itself by scalar product. All other points are nontrivial convex combinations by the disk formula. The rational test point
$$
 (2t(1-t),0,(1-t)^2-t^2)/(t^2+(1-t)^2)
$$
belongs to the hull precisely for $t\in C_x$, since for $t>0$ it is a nonpolar unit point with unique direction. Taking $C=[0,1]$ times the middle-thirds Cantor set gives a nonsemialgebraic hull, since its rational preimage would otherwise be a finite union of intervals and points.