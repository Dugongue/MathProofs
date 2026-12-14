# Finite witnesses for sharp distortion in every finite-exponent Lebesgue space

Let $K=-K$ be an isotropic convex body in $\mathbb R^n$, so the uniform covariance is $I$. Write $R=\max_{x\in K}|x|_2$. Assume that the farthest points support a probability measure with second moment $(R^2/n)I$. This holds whenever the symmetry group acts irreducibly, by averaging the orbit of a farthest point. Give a lattice quotient the metric

$$
d(x,y)=\min_{\lambda\in\Lambda}\|x-y-\lambda\|_K.
$$

For $1\le q<\infty$ let $c_q$ denote the least distortion into $L_q$.

**Theorem.** There is one full lattice $\Lambda$ and a subgroup $H\subset\mathbb R^n/\Lambda$ consisting of elements killed by two, of cardinality $2^{\Theta(n)}$, such that simultaneously for all $1\le q<\infty$,

$$
\frac{cR}{q}\le c_q(H)
\le c_q(\mathbb R^n/\Lambda)
\le\sup_{\Lambda'}c_q(\mathbb R^n/\Lambda')\le C R .
$$

In particular the sharp worst-case order for every fixed finite target exponent is already witnessed by a finite elementary abelian group. The target $L_1$ is included. In the source $\ell_p^n$ the order is $n^{\max(1/2,1/p)}$, and in the source space of real $m$ by $m$ matrices with Schatten $p$ norm it is $m^{\max(1,1/2+1/p)}$, uniformly over $1\le p\le\infty$ for fixed $q$.



The upper bound and these evaluations follow from [the Hilbert theorem for normed tori](NormedTori.md), which uses the torus and section estimates of [Letwin, Reis and Rothvoss](https://hexagonmath.org/2612.01564v1). Indeed a real Hilbert space of finite dimension embeds isometrically in $L_q$ by sending a vector to its inner product with a standard Gaussian vector divided by the $L_q$ norm of a standard Gaussian scalar. The lower bound adapts the cube quotient method of [Khot and Naor](https://arxiv.org/abs/math/0510547). Its geometric ingredient is a choice of generators for which even short representatives with arbitrary integer coefficients are scarce.

## 1. Counting short integer combinations

Suppose first that $n$ is sufficiently large and set $k=\lfloor n/2\rfloor$. Choose farthest points $b_1,\ldots,b_k$ maximizing the volume of their parallelepiped. This maximum is positive by the second moment hypothesis. Each point has distance at least $R/\sqrt2$ from the span of the other $k-1$. Indeed, holding those others fixed, the mean squared height of a replacement is $R^2(n-k+1)/n$, and the chosen point maximizes that height.

Let $B$ have these columns and put $K'=\{z\in\mathbb R^k:Bz\in K\}$. The rows of the left inverse $(B^\mathsf T B)^{-1}B^\mathsf T$ have Euclidean lengths at most $\sqrt2/R$, since they are the normalized height directions divided by their corresponding heights. For each set $I$ of $d>0$ coordinates,

$$
\operatorname{vol}_d(P_I K')\le\left(\frac{C n}{dR}\right)^d.
\tag{1}
$$

In fact the projection is contained in the image of $K$ under the indicated $d$ rows. Their Jacobian on their row space is at most $(\sqrt2/R)^d$ by the Gram determinant inequality. It remains to bound the volume of every orthogonal projection of $K$ onto a $d$-space $E$ by $(Cn/d)^d$.

The projected probability density $f$ is fiber volume divided by $\operatorname{vol}(K)$. At least half its mass lies in the ball of radius $\sqrt{2d}$ by covariance, so its maximum at some $u$ is at least $c^d$ by the Euclidean ball volume estimate. For $a=d/n$ and $y\in P_E K$, convexity gives

$$
f((1-a)u+ay)\ge(1-a)^{n-d} f(u)\ge e^{-d} f(u).
$$

Indeed contract the maximal fiber toward any point above $y$, and use $\log(1+x)\le x$ for $x=d/(n-d)$. Integrating over this contracted projection proves the desired estimate, hence (1).

For $t>0$ put $M=tR K'$. Surround integer points in $M$ by disjoint unit cubes up to their boundaries. Then

$$
\begin{aligned}
|M\cap\mathbb Z^k|
&\le \operatorname{vol}_k(M+[-1/2,1/2]^k)
=\sum_{I\subseteq[k]}\operatorname{vol}_{|I|}(P_I M)\\
&\le 1+\sum_{d=1}^k\binom kd(Ctn/d)^d
\le \sum_{d=0}^\infty\frac{(C'tn^2)^d}{(d!)^2}
\le \exp(C'' n\sqrt t).
\end{aligned}
$$

The identity follows by adding one unit coordinate segment at a time. By interval fibers the volume increment equals the volume of the perpendicular projection, and projection commutes with adding the remaining segments. The zero-dimensional term is one. The last two bounds use $\binom kd\le (en/d)^d$, $d!\le d^d$, and the square of the exponential series. Fix a sufficiently small absolute $t\in(0,1)$ so that the count is at most $2^{k/8}$.

## 2. A finite subgroup with a spectral gap

Choose a binary linear code $C_0\subset\mathbb F_2^k$ of dimension $\lfloor k/2\rfloor$ whose dual has minimum nonzero Hamming weight at least $\eta k$ for an absolute $\eta>0$. For a uniformly random such code, any fixed nonzero word belongs to the dual with probability at most $2^{-\lfloor k/2\rfloor}$. The number of words of weight at most $\eta k$ is at most $2^{k/4}$ for small $\eta$, by the binomial bound, proving existence.

In the span of $B$ take the lattice

$$
B\{z\in\mathbb Z^k:z\bmod 2\in C_0\}.
$$

Adjoin an orthogonal cubic lattice of spacing $2R^2$ in its orthogonal complement to form $\Lambda$. The image $H$ of $B\mathbb Z^k$ is the group $\mathbb F_2^k/C_0$. Its coordinate steps $s_i$ have length at most one. A representative using a nonzero complementary lattice component has $K$-norm at least $2R$ because $K\subset R B_2^n$. Thus every element of the ball of radius $tR$ at the identity is represented by one of the integer vectors counted in Section 1. Since $|H|\ge 2^{k/2}$, independent uniform points have distance at least $tR$ with probability at least $1/2$.

For uniform $x\in H$ and a uniform independent index $i$, the averaging operator for $x\mapsto x+s_i$ has eigenvalues $1-2\operatorname{wt}(w)/k$ indexed by $w\in C_0^\perp$, as seen on the characters $(-1)^{w\cdot x}$. Parseval thus gives

$$
\mathbb E |{\bf1}_A(x)-{\bf1}_A(x+s_i)|
\ge 4\eta\,\Pr(A)(1-\Pr(A))\ge 2\eta\,\Pr(A)
$$

whenever $\Pr(A)\le1/2$. Here the absolute difference equals its square.

## 3. Simultaneous target exponents

Let $g$ be a real function on $H$ and $h=(g-m)_+$ for a median $m$. Apply the last bound to the superlevel sets of $h^q$ and integrate over positive levels. For $q>1$ this gives

$$
2\eta\,\mathbb E h^q\le\mathbb E |h(x)^q-h(x+s_i)^q|
\le 2q(\mathbb E h^q)^{1-1/q}
(\mathbb E|g(x)-g(x+s_i)|^q)^{1/q}
$$

by the mean value theorem and Hölder. At $q=1$ use the Lipschitz property of the positive part directly. Repeat with $(m-g)_+$ and use the triangle inequality at independent uniform $x,y$. This proves

$$
(\mathbb E|g(x)-g(y)|^q)^{1/q}\le Cq
(\mathbb E|g(x)-g(x+s_i)|^q)^{1/q}.
$$

Raising to the $q$th power and integrating pointwise proves the same inequality for $L_q$-valued maps with norm distances. A noncontracting embedding of Lipschitz constant $D$ has left side at least $tR/2$ and right side at most $CqD$. This proves the lower bound with one group for all exponents.

For the finitely many small dimensions use the entire two-torsion subgroup of any torus and the trivial distortion lower bound one. Indeed $R\le\sqrt e(n+1)$, since contracting $K$ toward a farthest point by the factor $n/(n+1)$ gives a subset of relative volume at least $e^{-1}$ and centroid at distance $R/(n+1)$ from zero. Apply the variance bound in the centroid direction.

