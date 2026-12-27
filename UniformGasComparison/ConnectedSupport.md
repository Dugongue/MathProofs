# Connected support for fixed-count Lieb–Oxford optimizers

In the notation of [Periodic optimizers](PeriodicOptimizers.md), every maximizer for either $C_N$ or $T_N$ has connected closed density support. If the lift of a $T_N$ optimizer to a cubic cover of degree $m^3$ has disconnected support, then $T_{m^3N}>T_N$. These informal results concern the support as a closed set. They leave open the possibility of connected nonuniform optimizers above the uniform gas constant.

## Component counts

Write $S=\operatorname{supp}(\rho\,dx)$, compact by [Di Marino and Lelotte](https://arxiv.org/pdf/2607.11440) in Euclidean space and by compactness on the torus. On the torus, for any partition of $S$ into disjoint compact pieces of positive mass the particle count of each piece is deterministic.

On the torus this follows by applying the variance bound of [Periodic optimizers](PeriodicOptimizers.md) to a smooth function equal to one near a chosen piece and zero near all the rest. The same count conclusion holds for each connected component of the open set $\{\rho>0\}$ on the torus by approximation as detailed below. In Euclidean space a separate argument suffices for closed pieces. Translate the particles of one piece $A$ by a small vector $z$, leaving those of its complement $B$ fixed. Let $\mu_A,\mu_B$ be their empirical measures minus their respective mean measures. The denominator and within-piece gains are unchanged. The cross gain is

$$
-\mathbb E\iint G(x+z-y)\,d\mu_A(x)\,d\mu_B(y).
$$

In Euclidean space this is harmonic near zero regardless of the counts. It has a maximum at zero, hence is constant nearby. The argument in the next section directly rules out a disconnected Euclidean support without needing any count conclusion first.

On the torus the same expression is harmonic for separated pieces because $\Delta G$ is constant off zero and the centered counts vanish almost surely. Thus in both geometries all sufficiently small translations of one piece remain optimal.

For the additional torus count statement, take a component $\Omega$ of $\{\rho>0\}$ and use $f_\epsilon=\min(1,\operatorname{dist}(\cdot,\Omega^c)/\epsilon)$, with the whole-torus case immediate. Smooth approximation extends the variance inequality to Lipschitz functions since $\rho$ is bounded. On the inner boundary strip $\rho^{1/3}\le c\epsilon$ by the Lipschitz estimate in the companion proof. Thus $\int\rho^{4/3}|\nabla f_\epsilon|^2\le c\epsilon^2$. Dominated convergence gives zero variance for the count in $\Omega$. There are at most $N$ such components, since each carries a positive integer mass.

## Excluding separated pieces

If $S$ were disconnected, partition it into two nonempty disjoint compact pieces $A,B$. Both have positive mass. Choose a small open ball $O$ meeting $A$ and disjoint from $B$. In Euclidean space label the pieces so that a point of maximum first coordinate belongs to $A$, and center the ball there. It then belongs to the unbounded component of the complement of $B$.

Consider the positive-probability event that a row contains a point $x$ in $O$. Translate $B$ instead of $A$. Subtract the gradient contact equations (3) of [Periodic optimizers](PeriodicOptimizers.md) before and after translation at $x$. The density near $x$ and the contributions within $A$ have not changed. Consequently the gradient of $G*\mu_B$ is constant on a neighborhood of $x$. This holds for almost every such row by taking a countable dense set of small shifts and using continuity off $B$.

By harmonic continuation the gradient is constant throughout the component of the complement of $B$ containing $O$. In Euclidean space the potential decays at infinity, so it vanishes in this component. Its monopole coefficient at infinity is zero. Thus the number of row points in $B$ equals its positive mean on the chosen event. In the torus case we already know the same count identity.

Now take two independent rows conditioned on the event. Subtract their potentials. The deterministic background cancels, leaving the potential of a finite signed atomic measure of mass zero. Its gradient is constant on $O$. The complement of finitely many points is connected in dimension three, so harmonic continuation makes this gradient constant everywhere off the atoms. No uncanceled Coulomb singularity is possible. The two empirical measures on $B$ must coincide. This is impossible since both have positive count and the conditional mean measures are absolutely continuous (dominated by the original mean divided by event probability). This proves connectedness.

## Covers

Repeat the same random row in each of the $m^3$ copies of a cubic period on a larger torus. If $G_m$ denotes the kernel of the larger torus, summing $G_m$ over coset translations gives the original $G$ by its Laplacian and mean. Taking the regular part at zero includes all noncentral self-images. Hence both gain and denominator multiply by $m^3$. Rescaling gives $T_{m^3 N}\ge T_N$, with strict inequality if the repeated optimizer has disconnected support by the preceding theorem.

## Insertion at a zero

There is a further strict comparison even for a single zero. If a $T_N$ maximizing density on the unit torus vanishes anywhere, then

$$
\boxed{T_{m^3 N+1}>T_N\quad\text{for all sufficiently large integers }m.}
$$

In particular a periodic law attaining the universal constant must have density bounded away from zero. This assertion does not assume existence of such a global optimizer.

Put $\alpha=4T_N/3$, $g=\rho^{1/3}$, $v=G*\rho$ and

$$
B_X(y)=v(y)-\sum_iG(y-X_i)-\alpha g(y).
$$

After repeating the row, add one point in a uniformly chosen cell with a conditional probability density $k_X$ in local coordinates, uniformly bounded in the row. Symmetrize and write $h=\mathbb E k_X$. The new intensity is the lift of $\rho+m^{-3}h$. By the kernel identity the gain increment is

$$
\mathbb E\int k_X(y)\left(v(y)-\sum_iG(y-X_i)\right)dy
+m^{-3}D_G(h)-b/(2m).
$$

Here $b$ is the regular part on the unit torus. By subadditivity of the cube root, $(s+t)^{4/3}\le s^{4/3}+\frac43s^{1/3}t+t^{4/3}$ for nonnegative $s,t$. Thus the increment in $H-T_N F$ is at least

$$
\mathbb E\int k_X B_X+m^{-3}D_G(h)-b/(2m)
-T_N m^{-1}\int h^{4/3}.
$$

Choose $y_0$ on the boundary of the nonempty positivity set if a zero exists. Then $\mathbb E B_X(y_0)=0$ and $\int B_X=-\alpha\int g$ for every row. On the event $E$ that some point is within distance $r$ of $y_0$, one has $B_X(y_0)<-\alpha\int g-1$ for sufficiently small fixed $r$, since $G$ is bounded below and singular at zero. This event has positive probability by the choice of $y_0$.

Use $k_X=1$ on $E$ and the uniform density on a ball of radius $\epsilon<r/2$ about $y_0$ otherwise. On the complement of $E$ the integrand $B_X$ is uniformly continuous there with a common modulus. The expectation $\mathbb E\int k_X B_X$ therefore tends to

$$
\mathbb E B_X(y_0)+\mathbb E\left[1_E\left(-\alpha\int g-B_X(y_0)\right)\right]\ge\Pr(E)>0.
$$

Fix a sufficiently small $\epsilon$, then take $m$ large. This proves the strict comparison since the repeated law started at zero excess.

More generally a periodic law attaining $C_{\rm LO}$ must satisfy $\mathbb E\sup_y B_X(y)\le0$. Select the best average among finitely many rational balls and the whole torus for each row. These conditional choices are measurable and bounded for each finite family. Exhaust a countable basis and use monotone convergence after subtracting the constant whole-torus average. Continuity away from the points and the negative singularities identify the limit with the supremum. This necessary condition does not force constant density by the argument given here.
