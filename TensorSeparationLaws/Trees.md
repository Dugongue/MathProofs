# The polynomial correction to tree subrank

Let $T$ be a direct sum of $s$ products of diagonal edge tensors on a common tree with at least two vertices, with bond dimensions $b_{ie}\ge1$. Include missing edges with dimension one. Work over any field. Put $\ell_e=(\log b_{ie})_{i=1}^s$ and $P=\operatorname{conv}\{\ell_e\}$. Let $x$ minimize $\sum_i e^{x_i}$ on $P$, uniquely by strict convexity. Set $Z=\sum_i e^{x_i}$ and let $r$ be the dimension of the smallest face containing $x$.

**Theorem.** For every positive $N$, subrank and partition rank coincide and

$$
Q(T^{\otimes N})=\sum_{w\in [s]^N}\min_e\prod_{j=1}^N b_{w_j e}
=\Theta(Z^N N^{-r/2}).
$$

The constants may depend on the fixed tree and dimensions. The smallest face can be strictly smaller than the face exposed by the gradient.

**Proof.** In each word restrict every edge to the smallest bond dimension, then keep only equal incident labels at every vertex. Connectedness gives a diagonal tensor of that size. Conversely cutting a smallest edge gives this same upper bound on partition rank. Sum the restrictions and the decompositions across words, using [Naslund's diagonal theorem](https://arxiv.org/abs/1701.04475).

Write $q_i=e^{x_i}/Z$. First-order optimality says $q\cdot(\ell_e-x)\ge0$. For multinomial counts $K$ of $N$ draws from $q$, the exact expression divided by $Z^N$ equals

$$
\mathbb E\exp\left(\min_e K\cdot(\ell_e-x)\right).
$$

Let $F$ be the smallest face, $D=\operatorname{span}(F-x)$, $H=\{y \mid \sum y_i=0\}$, $W=H\cap D^\perp$. Since $x$ lies in the relative interior of $F$, $D\subset q^\perp$. Restriction of $D$ to linear forms on $H$ is injective, so $\dim W=s-1-r$. A relative ball around $x$ in $F$ shows that for $y=K-Nq$ the minimum is at most $-c\,\operatorname{dist}(y,W)$ for some $c>0$. Indeed minimize first over that ball and use equivalence of norms on $H/W$.

Outside a fixed small neighborhood of $q$ in frequency space the multinomial mass is exponentially small, by the entropy bound on types. Inside it Stirling gives point masses at most

$$
C N^{-(s-1)/2}\exp(-c'\|y\|^2/N)
$$

by the positive definite entropy Hessian on the simplex interior (for negative entropy). Sum against the distance penalty. Tiling $H$ by bounded fundamental cells of the translated count lattice bounds the sum of the two exponential factors by a constant times their integral with halved exponents, since moving a bounded distance changes the distance by a bounded amount and $\|y+z\|^2\ge\|y\|^2/2-\|z\|^2$. Integrating along $W$ and its orthogonal complement gives $O(N^{\dim W/2})$.

For the reverse bound choose a vector $v$ exposing exactly $F$ by minimization, allowing zero for the whole polytope. Replace it by $v-(\sum_i v_i)q\in W$. This retains strict positivity against all $\ell_e-x$ outside $F$ with zero $q$-pairing. On a small bounded relative ball in $W$ around this vector the same inequalities hold. For $z$ there, $Nq+\sqrt N z$ has nonnegative pairing with every $\ell_e-x$ for large $N$, since positive $q$-pairings dominate. Round to integer counts of sum $N$ with bounded error. The exponential factor stays bounded below and Stirling gives mass at least a constant times $N^{-(s-1)/2}$ per point. Packing the dilated ball at spacing larger than twice the rounding error gives $\Omega(N^{\dim W/2})$ distinct points, including one in dimension zero. This proves the claim without rationality assumptions.

For the $m$-color tree in [the joint bound](Cuts.md) with $n>1$, the polytope is the simplex on $(\log n)e_i$, and symmetry puts the minimum at its barycenter. The exact loss relative to $(m n^{1/m})^N$ is of order $N^{-(m-1)/2}$.
