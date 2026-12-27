# Cubic reduction of Lyapunov stability with convergence of every orbit

**Theorem.** In fixed dimension $\binom{74}{3}$ there are homogeneous cubic integer vector fields $B,C$ such that for every nonnegative integer $a$ all forward orbits of $B+aC$ exist globally and converge to equilibria, yet the set of $a$ giving Lyapunov stability at zero is $\Sigma^0_2$-complete. The equilibrium set is the cone of 71st powers of vectors in a fixed two-plane in symmetric tensor coordinates.

The external input is [Haibo Lu, Theorem 1.1](https://hexagonmath.org/pdf/2612.08900v1#page=2), taken as stated, including its degree 143 construction. The transfer below is independent of the simulation in that paper. See also [Korda](https://arxiv.org/abs/2609.22058). We make no minimal dimension claim.

## General reduction

Let $F_a=G+aH$ on $\mathbb R^n$ be homogeneous of degree $2m+1$ with rational coefficients, $m\ge 3$ odd and $a\ge0$. Use the induced tensor metric on $V=\operatorname{Sym}^m(\mathbb R^n)$ of dimension $\binom{n+m-1}m$. In the basis of orbit sums of elementary tensors the metric is rational. Put $h(x)=x^{\otimes m}$, so $|h(x)|=|x|^m$. There is a rational homogeneous cubic $P_a$ on $V$, affine in $a$, satisfying
$$
 P_a(h(x))=Dh_x F_a(x).
$$
Indeed every coordinate on the right has degree $3m$ and each monomial splits into three of degree $m$. Every original trajectory lifts with time unchanged.

Let $E$ be the sum of squared two-rowed minors of the first flattening. On the unit sphere $S$ its zero set $M$ is precisely $h(S^{n-1})$. Rank one forces every slot into the same line by symmetry, and oddness absorbs a negative sign. The sphere map is an injective immersion by differentiation, hence an embedding. On $S$ the Hessian of $E$ is positive definite normal to $M$. At $e_1^{\otimes m}$ the linearized minors force each entry with first index different from 1 and at least one further index different from 1 to vanish. Symmetry leaves just radial and first derivative directions. This kernel calculation transports by orthogonal changes of basis since the minors transform by invertible exterior powers. At a common zero the Hessian is twice the sum of squares of the linearizations.

Set $P=P_a/(1+a)$ so all derivatives on $S$ are uniformly bounded. Consider $W=P-L\nabla E$ with one sufficiently large positive integer $L$, using the ambient metric. Output $(1+a)W$ multiplied by a common positive integer to clear denominators. These constant changes of time preserve stability and limits. On the cone $\nabla E=0$.

## Control of all initial points

Write a nonzero solution as $ru$, $u\in S$, and use time $ds=r^2dt$. The equations for $W$ become
$$
 u'=b(u)-L\nabla_S E(u),\qquad
 (\log r)'=c(u)-4LE(u),\quad c(u)=\langle u,P(u)\rangle,\quad b=P-cu .
$$
The angular flow is complete and $b$ is tangent to $M$ there. On a fixed small tube let $\pi$ be nearest-point projection and $d$ intrinsic distance to $M$. Compactness and the Hessian calculation give
$$
 E=O(d^2),\quad
 \langle\nabla_S d^2,\nabla_S E\rangle\ge c_0d^2,\quad
 |D\pi\,\nabla_S E|=O(d^2)
$$
with $c_0>0$. In normal coordinates the gradient starts with the normal Hessian applied to the normal displacement, killed by $D\pi$ at the base. Also $b(d^2)=O(d^2)$ because its normal component vanishes on $M$. Thus the tube is forward invariant and, measuring from entry,
$$
 d(s)\le d(0)e^{-\lambda s},\qquad \lambda=(Lc_0-C_0)/2.
$$
Outside the tube the radial rate is at most $-1$ for large $L$, by compactness. An orbit never entering tends to zero.

Inside set $y(s)=\pi(u(s))$. Then $|y'-b(y)|\le C_L e^{-\lambda s}$. On $M$ let $\phi_s$ be the flow of $b$. Its derivative is bounded by $e^{K|s|}$ for a uniform $K$ independent of $L$ by the variational equation. Choose $L$ with $\lambda>K+1$. For each $s$ the curve $t\mapsto\phi_{s-t}(y(t))$, $t\ge s$, has speed at most $e^{K(t-s)}C_L e^{-\lambda t}$. Its limit $z(s)$ exists, is within $C_L e^{-\lambda s}/(\lambda-K)$ of $y(s)$ and satisfies $z(s)=\phi_s(z(0))$ by the flow law. The logarithmic radial rates along $u$ and $z$ differ by an absolutely integrable function with uniformly bounded integral, since $c$ is Lipschitz and $E(u)=O(d^2)$. Thus with matching entry radii their radius ratio tends to a positive finite limit and stays between uniform positive constants.

For homogeneous flows stability at zero is equivalent to global forward existence and a uniform amplification bound from the unit sphere. This follows by scaling space by $q$ and time by $q^{\deg F-1}$, using continuation of bounded solutions. On the invariant cone unit-start amplification is the original one raised to power $m$. Assume the original flow stable. Its lifted radii are uniformly bounded at all angular times because any finite angular interval gives finite physical time by integrating $r^{-2}$. Before tube entry radius cannot increase. The ratio estimate gives a uniform bound for all orbits and the physical time integral diverges. Conversely stability of the output bounds all lifted original trajectories, giving stability of the input.

If every original orbit is bounded and converges, so does every output orbit. The same argument works with individual bounds. Along the shadow orbit physical time tends to infinity, so the vector converges, and the ratio limit and angular tracking give convergence of the actual vector. Any limit is stationary by continuity of the flow. There are no extra nonzero equilibria by strict radial decay outside and strict distance decay off $M$ inside.

Apply this with $n=4,m=71$ to Lu's family. The single integer chosen uniformly above suffices for existence of the affine family. The stability index set equals the given one. The same completeness and convergence hold in every larger fixed dimension by adjoining independent coordinates $\dot v=-v^3$.
