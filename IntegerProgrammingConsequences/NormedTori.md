# Sharp Hilbert distortion for quotients of symmetric normed spaces by lattices

Let $K=-K$ be a convex body in $\mathbb R^n$. A lattice $\Lambda$ gives a metric on the torus by

$$
d_K(x,y)=\min_{\lambda\in\Lambda}\|x-y-\lambda\|_K .
$$

Write $D(K)$ for the supremum, over all full lattices, of the least distortion of a Hilbert space embedding. Put $K$ in isotropic position, meaning that its uniform probability distribution has covariance $I$, and write $R(K)=\max_{x\in K}|x|_2$ in that position. This quantity is invariant under invertible linear maps.

**Theorem.** For every symmetric convex body,

$$
D(K)\le C R(K).
$$

If the linear symmetry group of $K$ acts irreducibly on $\mathbb R^n$, then $D(K)\asymp R(K)$ with universal constants. More generally it suffices for the farthest points in isotropic position to support a probability measure with second moment $(R(K)^2/n) I$.

In particular, uniformly for $1\le p\le\infty$,

$$
\boxed{D(B_p^n)\asymp n^{\max\{1/2,1/p\}},\qquad
D(B_{S_p}^{m\times m})\asymp m^{\max\{1,1/2+1/p\}}.}
$$

The second ball consists of real matrices whose singular values have $\ell_p$ norm at most one. Thus the worst Hilbert distortion for the cube metric is of the same order as for the Euclidean metric, whereas for the cross-polytope it grows linearly in dimension.

## 1. Two geometric inputs

For a Euclidean lattice $D$ in its span write $\delta_D$ for distance to $D$ and $\tau(D)$ for the least covolume to the power of reciprocal rank among its positive-rank sublattices. All duals are taken inside the indicated span.

* When $\tau(D)\ge1$, there is a Hilbert map $h$ on the quotient by $D$ with
$$
c\min(1,\delta_D(x-y))\le\|h(x)-h(y)\|\le C\delta_D(x-y).
\tag{1}
$$
This follows from the [Haar lift and Fourier estimate](SharpFlatTori.md), equation (3), since its truncation scale is $\tau(D)$. That estimate uses the torus integral of [Letwin, Reis and Rothvoss](https://hexagonmath.org/2612.01564v1), Appendix A.1.
* For isotropic $K$, any nonzero subspace $E$, and a lattice $N$ spanning it,
$$
E=N+\frac C{\tau(N^*)}(K\cap E).
\tag{2}
$$
This is the [section estimate](SubspaceFlatness.md), equation (1), obtained using Lemma 4.3 of the same preprint in the ambient body and the [dimension-free Poincaré bound](https://arxiv.org/abs/2610.05474). It matters that no separate isotropic normalization of the sections is required.

We use finite-dimensional targets if desired. In (1) one can truncate the character expansion of the companion proof with arbitrarily small loss relative to $\delta_D^2$ in squared distance, by the finite second moment. The torus is compact, so for this fixed lattice a sufficiently small loss preserves half the squared lower bound, with no uniform dimension claim here.

## 2. Grouping lattice scales

Starting with the given lattice, choose a primitive sublattice attaining $\tau$ and project orthogonally off its span. Repeat in the resulting lattice until the quotient is zero. Minima exist by discreteness of exterior powers. The successive values of $\tau$ do not decrease, by lifting any sublattice of the next quotient and adjoining the chosen sublattice, which multiplies covolumes.

A chosen block of rank $k$ and normalized covolume $t$ has $\tau=t$ and its dual has $\tau=1/t$. Indeed a primitive rank-$l$ dual sublattice is dual to a projection of the block. This projection has covolume at most $t^k/t^{k-l}=t^l$, by the bound on its kernel.

Group consecutive blocks with $t$ in the same dyadic interval $[r_j,2r_j)$, omitting empty intervals. Thus $r_{j+1}\ge2r_j$. Denote the grouped orthogonal spaces by $E_j$ and the remaining spaces by $V_j=\bigoplus_{i\ge j}E_i$. Put $D_j=P_{V_j}\Lambda$ and $N_j=D_j\cap E_j$. Then

$$
\tau(N_j)\ge r_j,\qquad \tau(N_j^*)\ge 1/(2r_j).
\tag{3}
$$

For clarity, the minimum normalized covolume of a lattice is at least the smaller of the corresponding quantities for a primitive section and its orthogonal quotient. For any sublattice, splitting into its intersection and its projection bounds its covolume below by their product. For the dual lattice the roles interchange, since the dual of the section is the projection of the dual and the dual of the projection is the orthogonal section of the dual. These identities follow by extending primitive bases. Applying both bounds repeatedly within a group proves (3).

## 3. An embedding with bounded Euclidean Lipschitz constant

Let $T_j$ on $V_j$ multiply each $E_i$, $i\ge j$, by $1/r_i$. Each lattice $L_j=T_jD_j$ has $\tau(L_j)\ge1$ by (3) and the section and quotient inequality. Choose the maps $h_j$ of (1) for $L_j$ and set

$$
\Phi(x)=\bigoplus_j r_j h_j(T_j P_{V_j}x).
$$

For $z=x-y-\lambda$, $\lambda\in\Lambda$, (1) implies

$$
\|\Phi(x)-\Phi(y)\|^2
\le C^2\sum_i |P_{E_i}z|_2^2
\sum_{j\le i}(r_j/r_i)^2
\le C' |z|_2^2.
$$

The inner sum is bounded by $\sum_{a\ge0}4^{-a}$. Taking a shortest $K$-representative gives the upper Lipschitz bound $C'' R(K)$.

For the other direction let $b_j=\delta_{L_j}(T_jP_{V_j}z)$. We choose representatives $v_j$ of $P_{V_j}z$ modulo $D_j$, working backwards from the zero quotient, and requiring $P_{V_{j+1}}v_j=v_{j+1}$.

If $b_j<1/4$, take the unique representative with $|T_j v_j|_2=b_j$. This projects correctly. Indeed $T_{j+1}P_{V_{j+1}}T_j^{-1}$ is a contraction. The projected scaled vector has length less than $1/4$ and hence is uniquely shortest because nonzero vectors of $L_{j+1}$ have length at least one. This also shows $b_{j+1}\le b_j$. In this case $|P_{E_j}v_j|_2\le r_j b_j$.

If $b_j\ge1/4$, lift the chosen representative in the next quotient and then adjust its $E_j$ component by $N_j$. Equations (2) and (3) allow us to arrange $\|P_{E_j}v_j\|_K\le C r_j$.

Now $K$ contains the Euclidean unit ball, since its support function in each unit direction is at least the root mean square of that coordinate by symmetry. The sum of the first kind of components therefore has $K$-norm at most its Euclidean norm, bounded by $(\sum_{b_j<1/4}r_j^2 b_j^2)^{1/2}$ by orthogonality. The second kind have total norm at most $C\sum_{b_j\ge1/4}r_j$, at most twice $C$ times the largest participating scale, or zero for an empty sum. Consequently

$$
d_K(x,y)^2\le\|v_1\|_K^2
\le C'\sum_j r_j^2\min\{1,b_j^2\}
\le C''\|\Phi(x)-\Phi(y)\|^2.
$$

This proves the upper bound.

## 4. The lower bound under symmetry

Take a covolume-one lattice whose dual has shortest length at least $c\sqrt n$. Such lattices exist by Siegel's mean value theorem applied to a ball of volume less than one in dimension at least two, and directly in dimension one. The volume of isotropic $K$ is at most $C^n$ since half its mass lies within Euclidean radius $\sqrt{2n}$. For a Haar-uniform torus point $x$, the probability that $d_K(x,0)\le t$ is at most $\operatorname{vol}(tK)$ by projection. Thus the mean squared distance of independent uniform points is bounded below by a universal constant.

A noncontracting embedding $f$ of Lipschitz constant $D$ therefore has variance at least a constant. We may use smooth convolution approximations for derivative bounds, retaining the Lipschitz constant and passing to the limit in variance. Every derivative $A$ satisfies $|Ax|_2\le D$ for $x\in K$. Integrating against the stipulated second moment gives

$$
\|A\|_{\mathrm{HS}}^2\le nD^2/R(K)^2 .
$$

By Fourier series, the torus Poincaré constant is the reciprocal of $4\pi^2$ times the squared shortest dual length, hence at most $C/n$. It follows that $c\le\operatorname{Var}(f)\le C D^2/R(K)^2$. This extends the Fourier lower-bound argument of [Khot and Naor](https://arxiv.org/abs/math/0510547). For an irreducible symmetry group, isotropic position makes the group orthogonal. Averaging the orbit of a farthest point gives the required second moment because its eigenspaces are invariant.

## 5. Vector and matrix balls

Both families have scalar covariance and irreducible symmetry. Coordinate sign changes and permutations suffice for vectors. For matrices, row and column sign changes isolate individual entries by averaging against their signs, and permutations move any entry to any other.

For either ball $B$ of dimension $N$ with uniform covariance $\sigma^2 I$, the [slicing theorem](https://arxiv.org/abs/2412.15044) and the elementary isotropic volume upper bound give $\sigma\asymp\operatorname{vol}(B)^{1/N}$. Hence $R(B)$ is comparable to the ratio of its ordinary Euclidean outer radius to this volume root.

For vectors the root is comparable to $n^{-1/p}$ by the inscribed cube and the inclusion in $n^{1-1/p}B_1^n$. The outer radius is $\max(1,n^{1/2-1/p})$. This gives the first formula.

For matrices the outer radius in Frobenius norm is $\max(1,m^{1/2-1/p})$. The volume root is comparable to $m^{-1/2-1/p}$. To see this, a matrix $G$ of independent standard Gaussian entries has mean operator norm at most $C\sqrt m$. Indeed use $1/4$-nets of the two unit spheres of size at most $9^m$ each. The maximum absolute bilinear form on the nets controls the operator norm within a factor two, and a union bound on Gaussian tails followed by integration gives the estimate. With probability at least half, $G$ therefore has Schatten norm at most $2C m^{1/2+1/p}$. Bounded Gaussian density gives the volume lower bound. For the upper bound, the support function at $G$ is bounded by $m^{1-1/p}\|G\|_{\mathrm{op}}$ by singular value decomposition and Hölder. Dividing its mean by $\mathbb E|G|_2\asymp m$ gives mean support on the unit sphere. By Brunn–Minkowski, averaging rotations of the ball can only increase volume, and the average is the Euclidean ball of that mean support radius. Its volume root is at most $C m^{-1/2-1/p}$. This proves the second formula.

## 6. Target dimension

The upper bound also holds in $\mathbb R^{O(n\log(2n))}$. Here are the precise changes to the [normalized secant argument](LowDimensionalFlatTori.md).

All $T_j$ are restrictions of one block diagonal map $T=T_1$. The normalized quotients $L_j=P_{V_j}T\Lambda$ have covering radius $O(\sqrt n)$. Indeed lift a representative backwards through the blocks, adjusting each by $N_i/r_i$ with Euclidean cost at most $C\sqrt{\dim E_i}$ by (2) applied to a Euclidean ball of covariance $I$ in that block, using (3). Add squared costs by orthogonality.

We may use smooth maps $h_j$ as in Section 1 of the normalized secant argument. In its Fourier construction use the bounded second moment lift for $\tau\ge1$ and Gaussian covariance $I$ in the smoothing step. The characteristic function bound then reads $\exp(-4\pi^2\delta_{L_j}^2)$, with directional second moments still universally bounded. The same frequency truncation, sampling on a constant-mesh net and small-displacement multiplication give (1), polynomial dimension and a polynomial second derivative bound.

The normalized secant argument in Sections 3 and 4 there uses only these bounds, the uniform shortest-vector lower bound one, and the common $T$ followed by orthogonal projections onto nested suffix spaces. The output weights are absorbed in the separate unit vector of relative block lengths. Thus its net size $(C n/\epsilon)^{C n}$ still holds, and Gaussian projection preserves every secant within a universal factor in the claimed dimension.

