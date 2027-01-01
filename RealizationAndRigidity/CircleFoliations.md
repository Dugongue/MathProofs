# Hausdorff limits and time measures of leaves of one analytic circle foliation

A closed manifold can carry a nonsingular analytic flow whose trajectories are all circles of unbounded lengths. How complicated can the limits of individual circles be when the locus of unbounded periods is itself a smooth submanifold with a circle fibration?

We give an example in which the space of limits contains a Hilbert cube. We characterize **all** simultaneous limits of the circles as subsets of the ambient manifold and of their normalized time measures. The characterization remains exact along every prescribed sequence of least periods tending to infinity.

The geometric starting point is Thurston's real analytic example in [Sullivan, *A counterexample to the periodic orbit conjecture*, pp. 10–11](https://numdam.org/item/10.1007/BF02684317.pdf#page=7). We use its cancellation of signed area by vertical motion. We also use the two shifted reversible motions of [*Every loop on a sphere as a limit of periodic trajectories*, §1](../UnexpectedRealizations/PeriodicFlows.md), giving the argument below. The construction combines them at different speeds. The faster motion forces a specific conditional distribution even on shrinking phase intervals. The slower motion makes all the remaining freedom realizable.

## The result

Put $\mathbb T=\mathbb R/(2\pi\mathbb Z)$, with normalized length $m$, and let $N$ be the compact three-dimensional Heisenberg nilmanifold with Haar probability $h$. For a periodic orbit of least period $T$, use the probability measure obtained from $dt/T$ over one circuit. The bad set is the locus where least periods are locally unbounded.

**Theorem.** For each integer $d\ge1$ and each finite $p\ge1$, there is a closed connected real analytic manifold with a nowhere-zero real analytic vector field preserving an analytic volume, with the following properties.

* Every orbit is a circle. Least periods are unbounded but belong to $L^p$ for this volume. The same holds for orbit lengths in any smooth Riemannian metric.
* The bad set is a connected analytic submanifold $B=\mathbb T\times\mathbb T^d\times N$ of arbitrarily high prescribed minimum codimension. On it the flow is the central circle fibration in $N$ with the other coordinates fixed.
* Along any sequence $T_j\to+\infty$, allowing omission of a finite initial segment, the possible pairs of Hausdorff and weak limits of individual orbits of least periods $T_j$ and their time measures are exactly

$$
(\Gamma\times N,\ \nu\otimes h)\quad\text{inside }B.
$$

Here $\Gamma\subset\mathbb T\times\mathbb T^d$ is compact and $\nu$ is a probability measure. The conditions are

1. Each fiber $\Gamma_\theta$ is nonempty and connected.
2. For every open neighborhood $U$ of $\Gamma$, the image of integral singular homology
$$
H_1(U;\mathbb Z)\longrightarrow H_1(\mathbb T\times\mathbb T^d;\mathbb Z)=\mathbb Z\oplus\mathbb Z^d
$$
contains $(1,0)$.
3. The measure $\nu$ is supported on $\Gamma$ and its first marginal is $m$.

In a closed coordinate cube inside an open box of the torus the homology condition is automatic, as proved below. It matters globally. For example the graph of a loop of nonzero winding fails it by taking a thin tubular neighborhood of the graph, obtained by translating a small ball in each fiber.

For any continuum $K$ in such a cube and any probability $\mu$ supported on $K$, one can thus obtain $\mathbb T\times K\times N$ together with $m\otimes\mu\otimes h$. For $d\ge2$ taking the closed topologist's sine curve gives a limit that is not locally connected. Indeed the projection to $K$ is open, and local connectedness passes through an open surjection. Even for $d=1$ the limits include a homeomorphic copy of the Hilbert cube. On disjoint phase arcs place continuous tent functions of heights $2^{-i}$ for $i\ge1$, scale them independently by coordinates in $[0,1]$, and take the graph of their sum in a fixed coordinate interval. Taking the product with $N$ gives a continuous injection from the compact Hilbert cube into the hyperspace of limits.

## 1. Graphs with a winding constraint

Write $G_y$ for the graph of a continuous loop $y\colon\mathbb T\to\mathbb T^d$ and $\sigma_y$ for the image of $m$ under $\theta\mapsto(\theta,y(\theta))$. We first show that the pairs satisfying conditions 1–3 are precisely the limits of $(G_y,\sigma_y)$ for loops of zero winding, meaning loops having periodic real lifts.

Necessity of conditions 2 and 3 follows from eventual containment of the graphs in every neighborhood and their parametrization. Projection gives nonempty fibers. If a limiting fiber were disconnected, separate its two compact pieces by disjoint open neighborhoods in the torus. Over a sufficiently short closed arc about that phase the limiting fibers all lie in the union by compactness. Over a smaller arc the approximating graphs must then also stay in the union while meeting both neighborhoods, contrary to connectedness.

For sufficiency equip the product with the maximum metric and use a small tolerance $\delta>0$. For every phase $t$ take a connected open neighborhood $V_t$ of $\Gamma_t$ inside its $\delta$-neighborhood, for instance the union of open $\delta$-balls centered on that connected set. All fibers over a sufficiently small open arc $J_t$ about $t$ lie in $V_t$ by compactness. Take these arcs of diameter below $\delta$. Partition the circle into at least four consecutive closed intervals $I_i$ with disjoint interiors, each contained in some such $J_{t_i}$, and set $V_i=V_{t_i}$. Then $I_i\times V_i$ lies within $\delta$ of $\Gamma$ and contains the graph relation over $I_i$.

At the cut $c_i$ between $I_i$ and $I_{i+1}$ choose a connected open $W_i$ containing $\Gamma_{c_i}$ inside $V_i\cap V_{i+1}$. This is possible by taking the connected component containing that fiber. Choose short open arcs $D_i$ with pairwise disjoint closures about $c_i$ meeting only the adjacent intervals, with all fibers over $D_i$ in $W_i$. The union

$$
U=\bigcup_i (\operatorname{int}I_i\times V_i)\ \cup\ \bigcup_i(D_i\times W_i)
$$

is an open neighborhood of $\Gamma$. The pieces in this cover are path connected, have path connected consecutive overlaps, and form a cycle with no other intersections.

Select a point of $\Gamma_{c_i}$ as endpoint value at each cut. Any paths in $V_i$ joining the consecutive endpoint values give a graph loop in $\bigcup_i I_i\times V_i$. For a reference graph in $U$, hold these endpoint values constant across the short cut arcs and join them between those arcs. The homology of $U$ is generated by this reference circuit and the homologies of the pieces. To see this, omit one cut piece. The chain of remaining pieces has first homology generated by theirs by repeated Mayer–Vietoris, since each new overlap is connected. Restoring the cut piece gives an intersection with two connected components. The kernel on degree zero is generated by their difference, hit under the connecting map by the reference circuit which crosses the cut once.

All piece classes have zero base winding. Their target windings lie in the sum of the images of $H_1(V_i;\mathbb Z)$ in $\mathbb Z^d$, since each $W_i$ lies in an adjacent $V_i$. By condition 2, the negative of the reference target winding belongs to that sum. The same holds for every graph path assembled in the $V_i$ with the chosen endpoints, since changing one path contributes a loop in $V_i$. Thus any such assembly can be corrected to zero winding by inserting finitely many loops in the corresponding $V_i$. Each homology class there is represented by a loop based at any desired point by path connectedness and abelianization. These corrections can take arbitrarily little phase time.

In each $I_i$ take a finite $\delta$-net of the projection to the target of $\Gamma$ over $I_i$, using points of that projection. Assign to each net point the $\nu$-mass over $I_i$ whose target is nearest to it, resolving ties by a fixed order. Endpoints of intervals have zero mass by condition 3. Join the specified endpoints through all net points in $V_i$ and insert the winding corrections. Give travel at most a fraction $\delta$ of each interval and use the rest for waits at the net points proportional to their masses. Their total assigned mass is $m(I_i)>0$.

The resulting graph lies within $\delta$ of $\Gamma$, and each point of $\Gamma$ is within $\delta$ of a visited point in its interval. Against any continuous test function the change on replacing the assigned mass by waiting at a net point is bounded by its modulus of continuity at $\delta$, apart from an error at most $2\delta$ times its supremum norm for travel. This proves joint approximation. If $\Gamma$ takes values in a fixed closed coordinate cube inside an open box, choose the $V_i$ inside the box. All windings are then zero without using condition 2. The necessity already proved gives that condition automatically.

## 2. A slowly varying torus loop

Use [Bournez and Pouly, *A Universal Ordinary Differential Equation*, Theorem 1.3](https://lmcs.episciences.org/6168/pdf#page=5). In particular a fixed autonomous polynomial field can approximate any prescribed polynomial on $[-2,2]$ arbitrarily closely by one coordinate of a suitable global solution. Taking $d$ independent copies gives a polynomial field $P$ on $\mathbb R^l$ with the first $d$ coordinates as outputs. Write $\pi$ for this coordinate projection when applied to a vector.

Choose $\phi$ with $\cos\phi=3/5$ and $\sin\phi=4/5$. Every continuous periodic real vector function is uniformly approximable by

$$
\sum_{\beta\in\{0,\phi\}}\pi y_\beta(\cos(\theta-\beta)),\qquad y_\beta'=P(y_\beta).
$$

Indeed approximate by a trigonometric polynomial. For each $k\ge1$ the two cosines of $k\theta$ and $k(\theta-\phi)$ span both harmonics of order $k$. Otherwise $e^{i\phi}$ would be a root of unity, making $6/5$ a rational algebraic integer. Each multiple-angle cosine is a polynomial of the single-angle cosine. Apply the approximation property of $P$ to the resulting two polynomial vectors.

Take the manifold

$$
\mathcal M=\mathbb T\times\mathbb T^d\times N\times S^k
$$

with coordinates $\theta,Y,n$ and hidden sphere variables

$$
(b,\rho,(u_\beta,w_\beta,a_\beta)_{\beta=0,\phi},v).
$$

Here $u_\beta\in\mathbb R^l$, the other named block variables and $b,\rho$ are real scalars, and $v$ consists of as many additional real coordinates as needed. All sphere coordinates together have sum of squares one. Freeze $b,\rho,v$, and put $s=2(1-b)/3$. The only zero of $s$ on the sphere is the north pole.

For $s>0$ use $\theta$ as independent variable, with derivative denoted by a prime. In each block suppress the index $\beta$ and put

$$
L_\beta=-\sin(\theta-\beta),\qquad z=u/s,\qquad D(z)=\operatorname{div}P(z),\qquad C_\beta=L_\beta\rho/s .
$$

The equations are

$$
u'=C_\beta s w P(z),\qquad
w'=C_\beta(-s u\cdot P(z)+a^2D(z)),\qquad
a'=-C_\beta w aD(z),
$$

$$
Y'=\sum_\beta C_\beta w_\beta\pi P(u_\beta/s)
\quad\text{in torus angles}.
$$

Each block preserves $|u|^2+w^2+a^2$ and has zero divergence. Indeed the $u$ contribution $C_\beta wD$ cancels the $a$ contribution. Each block runs a complete autonomous motion for the signed time $\int C_\beta\,d\theta$ and returns after a cycle because this integral is zero. Completeness follows from the block norm with $s$ fixed. The change in $Y$ is the change of $\sum_\beta\pi u_\beta/s$ modulo $2\pi$, hence $Y$ traces a loop of zero winding.

We verify that for any such desired loop, any uniform tolerance, and **every sufficiently small $s>0$**, a choice of hidden coordinates achieves the tolerance. First approximate a real periodic lift by the two solutions above. Put $R=1-3s/4$, choose $\rho=\sqrt{sR}$ and $v=0$, and in each block set

$$
u=s y_\beta(\lambda_\beta),\qquad
w=\sqrt{s}\sqrt{R-s|y_\beta(\lambda_\beta)|^2},\qquad a=0 .
$$

The sum of the two block squared norms and $\rho^2$ is $3sR=1-b^2$. Choose

$$
\lambda_\beta'=L_\beta\sqrt R\sqrt{R-s|y_\beta(\lambda_\beta)|^2},
\qquad \lambda_\beta(0)=\cos\beta.
$$

Then $u$ satisfies the prescribed equation, and differentiating the block norm gives the $w$ equation. As $s\downarrow0$, the solutions converge uniformly over a cycle to $\cos(\theta-\beta)$. Indeed on $[-2,2]$ the factor multiplying $L_\beta$ tends uniformly to one, with positive radicands. Up to first exit the integrated error is bounded by $2\pi$ times that uniform error, which prevents exit for small $s$. Take $Y=\sum_\beta\pi u_\beta/s$ modulo $2\pi$ to obtain the assertion.

## 3. Closing the orbits without stationary points

Use $N=\Lambda\backslash H$ with $H$ the real Heisenberg group

$$
(x,y,z)(x',y',z')=(x+x',y+y',z+z'+xy')
$$

and $\Lambda$ its integer subgroup. This is compact by reduction into a unit cube. The left invariant frame

$$
X=\partial_x,\qquad A=\partial_y+x\partial_z,\qquad Z=\partial_z
$$

descends to $N$ and preserves the volume from $dx\,dy\,dz$.

Let $D_0=1+\deg P$, choose an integer $q>3D_0$, and set $\epsilon=s^q$. Define the actual field by

$$
\dot\theta=\epsilon^2,\qquad
\dot n=\epsilon(\cos\theta\,X+\sin\theta\,A)-\tfrac12 Z.
$$

Multiply all phase derivatives in Section 2 by $\epsilon^2$ to obtain the other time derivatives. The denominators divide $s^{D_0}$, so these components extend analytically by zero at $s=0$. The product of torus volume, Haar volume and round sphere volume is preserved. For the sphere factor the Euclidean divergence cancellation also holds off the sphere and the field is tangent to every concentric sphere, so the surface divergence vanishes by polar coordinates. The time multiplier is frozen. The remaining diagonal contributions vanish by translation in $Y$, independence of $\dot\theta$ from $\theta$, and invariance of Haar volume.

At $s=0$ the field is $-Z/2$, everywhere nonzero with least period two. For $s>0$ the horizontal lift to $H$ satisfies

$$
\frac{dx}{d\theta}=\epsilon^{-1}\cos\theta,\qquad
\frac{dy}{d\theta}=\epsilon^{-1}\sin\theta.
$$

It traces a positive circle of radius $1/\epsilon$ in the plane. The lift's vertical change over a cycle is $\oint x\,dy-\pi/\epsilon^2=0$. Thus the nilmanifold coordinate returns as well. The phase forces the least period to be exactly $2\pi/s^{2q}$. These orbits and the central circles give a nonsingular analytic circle foliation.

The bad set is precisely the north pole times the other factors. Its restricted periods are constant. Near the pole $s$ is comparable to squared distance to the pole, so choosing $k>4qp$ makes the least period $L^p$ by radial integration in the normal directions. The field has speed bounded above and away from zero on this compact manifold, so periods and lengths are comparable.

## 4. Equidistribution on shrinking windows

The flow forces the entire nilmanifold to occur over each limiting graph point, even over a phase interval whose length tends to zero. We prove this uniformly in the starting point.

Let $s\to0$ and use any interval of phases of length $\delta=\epsilon^{1/3}$. The normalized distribution of $n$ on that interval tends weakly to $h$. First project to the horizontal torus $\mathbb R^2/\mathbb Z^2$. For a nonzero integer character its phase, up to translation and a constant angle shift, is $a\sin\theta/\epsilon$ for fixed $a>0$. Its exponential integral on any such interval is $O_a(\sqrt\epsilon)$. Indeed discard the part where $|\cos\theta|<\sqrt\epsilon$, of that length order. On each of boundedly many remaining intervals of monotone cosine of fixed sign, integration by parts bounds the integral by a constant times $\epsilon/(a\sqrt\epsilon)$, using monotonicity of the reciprocal derivative. Division by $\delta$ gives convergence to zero. Trigonometric polynomial approximation now gives uniform horizontal Haar distribution.

Every weak subsequential limit is invariant under central translations. For any smooth function $f$ on $N$, the phase equation yields

$$
Zf=2\epsilon(\cos\theta\,Xf+\sin\theta\,Af)
   -2\epsilon^2\frac{d}{d\theta}f(n(\theta))
$$

along the trajectory. Its mean tends to zero by the bound $O_f(\epsilon+\epsilon^2/\delta)$. In the limit, applying the same identity to every central translate of $f$ shows the integral of $f$ is unchanged under the central flow. Averaging over that flow reduces any continuous test to a function on the horizontal torus, since the fibers are central circles. The horizontal marginal then forces the limit to be $h$. Compactness gives convergence uniformly over all windows and initial points.

Meanwhile $|Y'|=O(s^{-D_0})$ uniformly by the phase equations on the compact sphere. Its variation on a window is therefore $O(s^{q/3-D_0})=o(1)$. The hidden coordinates tend uniformly to the north pole by the frozen value of $b$.

It follows that the Hausdorff distance from each orbit to $G_Y\times N$ inside the pole stratum tends to zero, where we compare both sets in $\mathcal M$. One inclusion up to small error follows from collapse of the sphere coordinate. For the other, every window visits every ball of any fixed positive radius in $N$ for sufficiently small $s$, by the uniform distribution just proved and a finite cover by smaller balls. Within the window both phase and $Y$ vary by $o(1)$.

Likewise the difference of the orbit measure and $\sigma_Y\otimes h$ tends weakly to zero. Partition a cycle into windows of length $\delta$ and one remainder of length less than $\delta$. The remainder has vanishing mass. On each window freeze the phase and $Y$ in a continuous test function with uniformly vanishing cost. Uniform convergence of the nilmanifold averages applies to these tests uniformly in the frozen coordinates by compactness of the corresponding family in the uniform norm. Unfreezing gives the claim since the phase runs at constant speed.

## 5. Exactness along prescribed periods

If the periods diverge, $s\to0$. For any limiting pair, projection to the phase and target torus gives a limiting graph relation and measure. Section 4 identifies the full limits with their products with $N$ and $h$, respectively. Section 1 gives all three conditions.

Conversely choose a sequence of zero-winding loops whose graphs and measures approximate a prescribed admissible pair, by Section 1. For the $i$-th loop Section 2 supplies a threshold below which every $s$ realizes uniform error less than $1/i$. Decrease these thresholds strictly to zero. For each sufficiently large prescribed period take $s=(2\pi/T_j)^{1/(2q)}$ and the largest $i$ whose threshold exceeds this $s$. This index tends to infinity, and uniform error controls graph distance and integrals of continuous tests. Section 4 then gives the desired simultaneous limits. This finishes the proof.
