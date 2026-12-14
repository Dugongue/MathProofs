# Successive lattice widths, interpolation and toric adjoints

Suppose the widths of a convex body in independent integral directions have prescribed lower bounds. How large a dilation guarantees that **every** translate contains a lattice point? Up to universal constants, the answer is the sum of the reciprocals of those bounds. A related criterion gives simultaneous interpolation on an algebraic torus over fields of arbitrary characteristic.

## A transference law for the entire list of widths

Let $\Lambda$ be a full lattice in a real vector space $X$ of dimension $n\ge1$ and let $K$ be a convex body. Put

$$
w(u)=\max_{x,y\in K}u(x-y),\qquad
w_i=\min\{s: \dim\operatorname{span}\{u\in\Lambda^*: w(u)\le s\}\ge i\}.
$$

Write $\mu$ for the least $t$ with $\Lambda+tK=X$. For $1\le q\le2$ define

$$
H_q(w)=\left(\sum_{i=1}^n\frac{i^{q-1}}{w_i^q}\right)^{1/q}.
$$

**Theorem 1.** For arbitrary $K$ we have $\mu\le C H_1(w)$. This is sharp for every list $0<w_1\le\cdots\le w_n$, even among centrally symmetric bodies. If $K=-K$ and its norm has martingale type $q$ with constant $T_q$, then

$$
\mu\le C T_q H_q(w).
$$

For $1\le p\le2$ and any thresholds $0<v_1\le\cdots\le v_n$, the supremum of $\mu(\Lambda,B_p^n)$ among lattices with $w_i\ge v_i$ for all $i$ is comparable to $H_p(v)$ with universal constants.

The first bound implies linear flatness by taking all lower bounds equal to the smallest width. It also gives a dimension-independent estimate when, for example, the widths grow at least quadratically with the index.

### Proof of the upper bounds

For $1\le d\le n$ let $\alpha_d$ be the supremum of $(\det(P\Lambda)/\operatorname{vol}_d(PK))^{1/d}$ over rank-$d$ orthogonal projections for which $P\Lambda$ is a lattice. Write $A_j$ for the maximum over $2^j\le d<2^{j+1}$, retaining only nonempty ranges. We first justify the estimate

$$
\mu\le C T_q\bigg(\sum_j A_j^q\bigg)^{1/q}. \tag{1}
$$

For asymmetric bodies use $q=1$ and $T_1=1$. We include the argument to specify the geometric input. We use the [Letwin–Reis–Rothvoss preprint, version 1](https://hexagonmath.org/2612.01564v1), Section 4, and the [Bizeul–Klartag–Lehec Poincaré bound](https://arxiv.org/abs/2610.05474). If $B$ has centroid zero and covariance $I$, $H$ is any nonzero subspace and $M$ a full lattice in $H$, they give

$$
\mu(M,B\cap H)\le C/\tau(M^*),
\qquad
\tau(D)=\min_{0\ne E\subseteq D}(\det E)^{1/\operatorname{rank}E}
$$

where $E$ ranges over sublattices. Indeed, in Lemma 4.3 of the preprint keep $H$ arbitrary when using the integration by parts data in Section 4.3. With $P_B$ the ambient Poincaré constant, the parameters $b=1/(2P_B)$ and $r^3=1-3/(4P_B)$ give $b/(1-r)^{3/2}\le4\sqrt{P_B}\le C$.

In the current dimension $s$ center the body and make its covariance $I$, transforming the lattice simultaneously. All projection ratios are unchanged since a surjective map is an orthogonal projection followed by an isomorphism. Put $a=\max_{s/2\le d\le s}\alpha_d$ for this pair. For any such projection the image has volume at most $C_0^d$. Indeed, the projected density puts half its mass or more in the ball of radius $\sqrt{2d}$, so its maximum is at least $c^d$. On the half-sized copy of the image about a point of maximum the density is at least $2^{-(s-d)}$ times that maximum, by contracting a maximal fiber.

Minimize $\det(D)t^{-\operatorname{rank} D}$ among primitive dual sublattices, including zero with value one, with $t=(2C_0a)^{-1}$. Discreteness of exterior powers gives a minimum. Ranks $d\ge s/2$ give value at least $2^d$, since projecting onto $\operatorname{span}D$ gives dual lattice $D$. Let $H$ be the orthogonal complement of the minimizing span. The dual of the lattice section in $H$ is the projection of the dual lattice onto $H$, by extending a primitive basis. Its $\tau$ is at least $t$, since adjoining lifts of any rank-$k$ sublattice in the projection multiplies the original determinant by the projected determinant. Saturating can only decrease the product. The section through the centroid thus covers at cost $Ca$.

Pass to the quotient by $H$ and continue until dimension zero. Dimensions strictly more than halve. All projection ratios in subsequent quotients occur in the original space by composition. Each bin $j$ can supply the maximizing rank in at most two stages because the corresponding dimensions lie in $[2^j,2^{j+2})$. Thus the costs $r_i=Ca_i$ satisfy $\sum_i r_i^q\le 2 C^q\sum_j A_j^q$. For arbitrary bodies one adds these costs. To lift a covering representation from a quotient, first subtract $r_i$ times the current centroid from the target, lift the representation, cover the residual in $H$, then restore the centroid term.

For symmetric bodies, a covering $M+rB=H$ gives unbiased rounding of any $z\in H$ to $M$ with error in $2rB$. Indeed, for each functional cover $z+rb$ where $b$ maximizes the functional on $B$. This shows $z$ lies in the convex hull of the finite set $M\cap(z+2rB)$ by separation. Starting with the original target, work backwards from the zero quotient. At stage $i$, the current point projects into the lattice one level below. In the stage space subtract a lattice lift of that projection, and round the resulting point in $H$ as above. The error has conditional mean zero and lies in $2r_i$ times the image of $K$. Lift it to $2r_i K$ and subtract the conditional mean of the lift, which is in the kernel of the stage map. Subtracting this centered lift from the current point makes its stage image integral. The total error by the time the original space is reached is a sum of martingale differences bounded in norm by $4r_i$. The defining type inequality bounds the expected $q$-th power of its norm by $T_q^q\sum_i(4r_i)^q$. Some outcome attains that bound or better, proving (1).

Now fix a projection onto $U$ of dimension $d$ and let $D=\Lambda^*\cap U$. For $B=P(K-K)$ the successive minima of $B^\circ$ for $D$ are at least $w_1,\ldots,w_d$, since $B^\circ=(K-K)^\circ\cap U$. Minkowski's second theorem gives

$$
\operatorname{vol}(B^\circ)\prod_{i=1}^d w_i\le 2^d\det D.
$$

The Rogers–Shephard difference-body inequality gives $\operatorname{vol}(B)\le4^d\operatorname{vol}(PK)$. The [Bourgain–Milman reverse Santaló inequality](https://www.math.uni-bonn.de/people/thiele/workshop21/SS19Kopp.pdf) gives $\operatorname{vol}(B)\operatorname{vol}(B^\circ)\ge(c/d)^d$. Since $\det(P\Lambda)=1/\det D$, we get

$$
\alpha_d\le C d\left(\prod_{i=1}^d w_i^{-1}\right)^{1/d}.
$$

Put $b_i=i^{q-1}/w_i^q$. The estimate $d!\ge(d/e)^d$ and the arithmetic-geometric mean inequality give

$$
\alpha_d^q\le C d\left(\prod_{i=1}^d b_i\right)^{1/d}
\le \frac{C'}{d}\sum_{i=1}^d i b_i,
$$

where the last step applies the inequality to $i b_i$. Consequently $A_j^q\le C'2^{-j}\sum_{i<2^{j+1},\,i\le n} i b_i$. Summing the geometric series for each $i$ proves $\sum_j A_j^q\le C''\sum_i b_i$. This proves the upper bounds, since the $\ell_p$ type constant for $q=p\le2$ is at most $2$. In fact the scalar Clarkson inequality and Jensen give $\mathbb E|a+Y|^p\le |a|^p+2\mathbb E|Y|^p$ for centered $Y$, which one sums coordinatewise and iterates conditionally.

### Sharpness

For exact prescribed widths take $\Lambda=\mathbb Z^n$ and $K=\{x: \sum_i 2|x_i|/w_i\le1\}$. The width in integral direction $u$ is $\max_i w_i |u_i|$. Rounding to nearest integers and testing the half-integral point gives $\mu=\sum_i 1/w_i$.

For the $\ell_p$ threshold statement partition the indices into $\{1\}$, the complete blocks $(2^{j-1},2^j]$ with $2^j\le n$, and a possible last incomplete block. In a block of size $d$ and last index $b$ choose a dual lattice with shortest nonzero $\ell_{p'}$ norm at least $v_b/2$ and determinant to the power $1/d$ at most $C v_b d^{-1/p'}$, where $1/p+1/p'=1$. Such a lattice follows by scaling a unimodular lattice avoiding an open $\ell_{p'}$ ball of volume $1/2$, which exists by Siegel's mean value theorem for $d\ge2$ and directly for $d=1$. We used $\operatorname{vol}(B_r^d)^{1/d}\asymp d^{-1/r}$ uniformly for $1\le r\le\infty$. The inscribed cube gives the lower estimate. For the upper estimate $B_r^d\subset d^{1-1/r} B_1^d$ suffices.

Take the direct product of these dual lattices. Any direction of width strictly below $v_i$ vanishes in the block containing $i$ and all later blocks, so $w_i\ge v_i$. Volume comparison gives a primal covering radius at least $c d/v_b$ in each block. Their $p$-th powers add exactly because the distance minimizations separate. The sum over just the completed blocks and $\{1\}$ dominates a constant multiple of $H_p(v)^p$. Indeed the contribution from indices in $[2^j,2^{j+1})$ is at most $2^{p-1}(2^j/v_{2^j})^p$, controlled by the block ending at $2^j$. This proves sharpness.

## Interpolation without a genericity assumption

Let $T$ be the split torus with character lattice $\Lambda$ over an algebraically closed field, and write $X^u$ for its characters. For a zero-dimensional subscheme $Z$ of $T$, let $h_z$ be the least positive integer for which the maximal ideal of its local ring at $z$ has $h_z$-th power zero.

**Theorem 2.** If $k=\sum_{z\in\operatorname{supp} Z} h_z$ satisfies $k\mu<1$, restriction is onto,

$$
\operatorname{span}\{X^u:u\in\Lambda\cap\operatorname{int}K\}\longrightarrow H^0(Z,\mathcal O_Z).
$$

In particular this holds if $C k\sum_i 1/w_i<1$. The same statement works for every translate of $K$. It includes every scheme of length at most $k$ and the simultaneous prescription of Taylor expansions through orders $r_z$ at arbitrary distinct points when $\sum_z(r_z+1)\le k$. For a single jet of order $k-1$, the target dimension is $\binom{n+k-1}{n}$.

**Proof.** Assume $Z$ nonempty and choose $\mu<t<1/k$. The set $G=\Lambda\cap t(K-K)$ generates $\Lambda$. Indeed the translates of $tK$ form a locally finite closed cover of a connected space. Their intersection graph is connected, since unions over a component and its complement would otherwise separate the space. Differences of adjacent translation vectors lie in $G$.

For any list $g_1,\dots,g_s$ from $G$, repetitions allowed, with $s\le k-1$, write $g_i=t(u_i-v_i)$ for $u_i,v_i\in K$. There exists a lattice point

$$
a\in t\sum_i v_i+(1-st)\operatorname{int}K,
$$

since $1-st>\mu$. To justify use of the interior, a translate of a slightly smaller positive dilate fits inside the interior by contraction toward an interior point. Replacing any subset of the $v_i$ by $u_i$ shows that every $a+\sum_{i\in I}g_i$ lies in $\operatorname{int}K$. Thus for arbitrary scalars $c_i$ we can realize

$$
X^a\prod_{i=1}^s(X^{g_i}-c_i)
$$

in the stated span. The monomial multiplier is a unit at every torus point.

Fix $z$ in the support. For each other point $y$, choose $g\in G$ with $X^g(z)\ne X^g(y)$, possible since $G$ generates the character lattice. Include $h_y$ copies of $X^g-X^g(y)$ in the product. These factors kill the other local components and are units at $z$. For any $0\le r<h_z$, append $r$ factors $X^g-X^g(z)$ with arbitrary $g\in G$. The total number of factors is at most $k-1$. Since the latter differences generate the maximal ideal at $z$, their degree-$r$ products span its $r$-th graded piece. Each unit multiplier acts on that piece by a nonzero scalar, even though the multiplier may depend on the product. Descending through the powers of the maximal ideal gives the entire local ring at $z$, with all other components zero. Summing over $z$ proves surjectivity.

For a smooth projective toric variety and an ample invariant Cartier divisor $D$ with moment polytope $K$, the torus characters indexed by the interior lattice points are precisely the monomial sections of $K_X+D$ in the torus trivialization. Indeed the canonical divisor subtracts one copy of each invariant boundary divisor, imposing the strict facet inequalities. The criterion therefore applies to the adjoint system on subschemes supported in the dense torus. This connects the width problem with the adjoint viewpoint of [Ambro and Ito](https://arxiv.org/abs/1901.09341). No assertion is made about schemes meeting the boundary.

The covering threshold is sharp for a uniform theorem in terms of $\mu$ alone. In dimension one, $K=[0,k]$ and $\Lambda=\mathbb Z$ have $k\mu=1$, and the $k-1$ interior characters cannot interpolate $k$ distinct points.
