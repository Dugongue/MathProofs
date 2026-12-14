# A taut affine hypersurface where every bounded number of disks gives the wrong asymptotic distance

*Research note. Independent verification is pending.*

## 1. Statement

On a complex manifold $U$ let $d^{[j]}_U$ denote the infimum of the total Poincaré length of chains of at most $j$ holomorphic disks between two points. We normalize the disk metric by $|dz|/(1-|z|^2)$. The Kobayashi pseudodistance $d_U$ is the infimum over all $j$. The functions $d_U^{[j]}$ need not obey the triangle inequality.

Take the smooth affine hypersurface of *An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization*, in any complex dimension $n\ge5$ and every sufficiently large degree. Write $H$ for its smooth projective closure, $S$ for the distinguished plane and $L$ for the hyperplane at infinity containing $S$. At a point of $S$ take the transverse disk $\gamma(s)$ from that construction, with $s$ a local coordinate defining $H\cap L$. Put

$$
p_R=\gamma(e^{-R}),\qquad q_R=\gamma(e^{-R^2}).
$$

**Theorem.** This affine manifold $U$ is taut. For positive constants $C,\epsilon$ and all sufficiently large $R$,

$$
d_U(p_R,q_R)\le C e^{-\epsilon R},
\qquad
d_U^{[j]}(p_R,q_R)=\tfrac12\log R+O_j(1)
\quad\text{for each fixed }j\ge1.
$$

The least number of disks needed for total length at most one is $\Theta(\log R)$. The same order suffices and is necessary even for the length bound $Ce^{-\epsilon R}$ above.

Thus the two points become arbitrarily close for the intrinsic distance while their separation by any fixed number of disks diverges. For a fixed transverse base point $x=\gamma(s_0)$ with small positive $s_0$ and the added point $\xi$ of the metric completion, we also have

$$
\lim_{R\to\infty}d_U(x,p_R)=d_{\widehat U}(x,\xi)<\infty,\qquad
d_U^{[j]}(x,p_R)=\tfrac12\log R+O_{j,x}(1).
$$

Here $\widehat U$ denotes the metric completion. For every fixed budget $B>d_{\widehat U}(x,\xi)$ the minimal chain size from $x$ to $p_R$ is again $\Theta(\log R)$. In particular even for pairs with a fixed first point, no uniform finite number of disks approximates the distance to bounded additive error.

Taut complex manifolds with incomplete Kobayashi distance are known, including [examples among visibility domains](https://arxiv.org/abs/2407.07079). Here we give quantitative bounds in a smooth affine algebraic example.

## 2. The cost of a single disk

Choose the Euclidean norm on homogeneous vectors used in the jet construction. Normalize a linear equation $\ell$ of $L$ to dual norm one. On $U$ use the unique lift $x$ with $\ell(x)=1$ and put

$$
h=1+\log\|x\|.
$$

This is a proper exhaustion with $h\ge1$. We prove that there is a constant $A>1$ such that every holomorphic disk $f:\mathbb D\to U$ satisfies

$$
h(f(b))\le A e^{2d_{\mathbb D}(a,b)} h(f(a)).
\tag{1}
$$

### A quantitative consequence of the jet metric

We recall precisely the input from Sections 4–7 of *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface*. For a nonconstant disk, its continuous nonnegative jet density $P$ of weight $D>0$ satisfies

$$
P(z)\le C(1-|z|^2)^{-D},\qquad
\mathcal D\log P^2\ge c\,\mathcal D(h\circ f),
\qquad \mathcal D=\partial_z\partial_{\bar z}.
\tag{2}
$$

The first inequality follows from the bound at the center and transformation under disk automorphisms. The second holds in distributions by Section 7, since $\mathcal D(h\circ f)$ is a fixed positive multiple of the squared Fubini–Study speed. The zero set in $U$ consists of critical points.

We also need the following lower bound at any immersed point, with constants uniform over all disks. Write $v$ for the Fubini–Study speed.

$$
P\ge c' e^{-C' h\circ f} v^D .
\tag{3}
$$

To check it, choose the degree-one linear generators for the plane in the jet construction. Then $\sigma$ there is at least a positive constant times $|\ell|$ on unit vectors, hence at least a constant times $e^{-h}$. For the normalized vector $p=x/\|x\|$ start with the set $I$ of coordinates having modulus at least $h_0$, the small fixed threshold of Section 4 of that note. There are at least two. The active product $u_I=\sigma\prod_{i\in I}|p_i|$ is bounded below by $h_0^{n+2}\sigma$. Whenever the hypothesis $\mu_I^r\le c_r u_I^M$ in (3) of that note fails, adjoin a largest omitted coordinate. The new product is at least $c_r^{1/r}u_I^{1+M/r}$. After at most $n+2$ steps the lower-bound hypothesis holds for a set $J$, and $u_J$ is bounded below by a fixed positive power of $\sigma$ times a constant. Consequently the score $\eta^m u_J^{B_m}\lambda_J$ is also bounded below by a positive power of $\sigma$ times a constant, by $\lambda_J\ge c_r u_J^M$. The lower wedge bounds (6) of that note supply the factor $v^D$ in (3).

### A disk tangent to the boundary

First suppose that at the center the speed satisfies $v(0)\ge c_0 e^{-h(f(0))}$ for some fixed small $c_0>0$. Set $u=h\circ f$. The function $\log P^2-cu$ is subharmonic by (2). By (3) its value at zero is bounded below by $-C_1u(0)$.

After rotation let the desired endpoint be $s\in[0,1)$. Use auxiliary disks centered at $1/4$ of radii $\rho$ tending to $3/4$ from below, with $1/2<\rho<3/4$. Their harmonic measures at zero are comparable to uniform angular measure with constants independent of $\rho$. On these circles

$$
1-|1/4+\rho e^{i\theta}|^2\ge \tfrac14(1-\cos\theta).
$$

Thus (2) bounds the positive part of $\log P^2$ in angular mean by an absolute constant depending on the example, since the logarithmic singularity is integrable. Applying the submean inequality at zero to $\log P^2-cu$ bounds the angular mean of $u$ by $C_2 u(0)$. The function $u$ is positive and subharmonic. The Poisson inequality for $u(s)$ on the same disks therefore gives, on taking $\rho$ to $3/4$,

$$
u(s)\le \frac{C_3}{1-s}u(0)\le C_3 e^{2d_{\mathbb D}(0,s)} u(0).
$$

The auxiliary circles approach the unit circle at only one point. This keeps the estimate uniform without a logarithmic loss.

### Removing the speed assumption

Follow a unit-speed Poincaré geodesic from $a$ to $b$ of length $T$ and let $u(t)$ denote the height along it. For the lift normalized by $\ell(x)=1$ the gradient of $h$ has norm at most $C e^h$ in the Fubini–Study metric, by differentiating $1-\log|\ell(p)|$ on unit representatives. Thus whenever $u'(t)\ge u(t)$, the disk re-centered by an automorphism at this parameter has Fubini–Study speed at least $c_0 e^{-u(t)}$, with $c_0$ independent of the disk. If no such time occurs, $u(T)\le e^T u(0)$. Otherwise take the first one. Then $u(t)\le e^t u(0)$ and the preceding estimate on the remaining segment gives $u(T)\le C_3 e^{2(T-t)}e^t u(0)$. This proves (1), including constant disks.

It follows that $U$ is taut. For a sequence of unit disks which is not compactly divergent, pass to a subsequence with points in a fixed compact subdisk mapping into a common compact set. Estimate (1) bounds the height on every compact subdisk uniformly along this subsequence. Montel's theorem in affine coordinates gives a locally uniformly convergent subsequence, with limit in $U$ since the affine hypersurface is closed there.

## 3. Sharp asymptotics for chains

Iteration of (1) along $j$ disks of total length $B$ gives $h(y)\le A^j e^{2B}h(x)$, hence

$$
d_U^{[j]}(x,y)\ge
\tfrac12\log\frac{h(y)}{h(x)}-\tfrac j2\log A.
\tag{4}
$$

For transverse disks $h(\gamma(s))=\log(1/|s|)+O(1)$ because the normal coordinate has a simple zero. Applying (4) proves the lower bounds for fixed $j$. The upper bounds with the same leading constants use just one disk, by lifting the radial interval in the transverse punctured disk to its universal cover. In a punctured disk of radius $s_*$, the radial distance for $0<t<s<s_*$ equals

$$
\tfrac12\log\frac{\log(s_*/t)}{\log(s_*/s)}.
$$

For either pair of points in the theorem, (4) requires at least a positive multiple of $\log R$ links under any fixed total length bound.

For the converse, the normal-coordinate construction in Lemmas 1 and 2 of the affine example gives the following precise step. For some fixed $\theta,\epsilon>0$, if $a=|s|$ is small and $a^{1+\theta}\le|t|\le a$, then $\gamma(s)$ and $\gamma(t)$ can be joined at cost at most $C a^\epsilon$ with a uniformly bounded number of disks. Indeed the construction uses two polynomial perturbations of lines, with endpoint adjustments in punctured product charts. Each adjustment uses at most one disk changing the normal coordinate and one changing the remaining coordinates. Consequently the estimate counts actual disks and does not require a limiting infimum over arbitrary chains.

Starting at modulus $e^{-R}$ and raising repeatedly to the power $1+\theta$, one reaches $e^{-R^2}$ with the final step shortened as necessary in at most $1+\log R/\log(1+\theta)$ steps. The costs sum to $O(e^{-\epsilon R})$. Together with (4) this proves both assertions about chain size for the moving pair.

For fixed $x$ choose $T_0$ so large that $d_U(x,p_{T_0})$ plus the uniform upper bound for the tail starting there is strictly below $B$. This is possible by convergence to $\xi$ and the exponentially decreasing total cost. Fix a finite chain from $x$ to $p_{T_0}$ within this slack. At most $O(\log R)$ further steps reach $p_R$ without exceeding $B$. This proves the final assertion.
