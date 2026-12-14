# Sharp subspace flatness for vector and matrix norms

How accurately do the volumes of all lattice projections predict the radius needed to cover space? For arbitrary convex bodies the worst loss is logarithmic. For Euclidean balls it is the square root of a logarithm. We determine the transition uniformly over the entire scale of $\ell_p$ balls and Schatten balls. The proof produces an unbiased lattice rounding whose error is a sum of bounded martingale differences, with each bound controlled by a different range of projection ranks.

## Statements and inputs

Let $K$ be a convex body in an $n$-dimensional real vector space $X$, $n\ge1$, and let $\Lambda$ be a full lattice. Write

$$
\mu=\inf\{t>0:\Lambda+tK=X\},\qquad
\alpha_d=\sup_Q
\left(\frac{\det(Q\Lambda)}{\operatorname{vol}_d(QK)}\right)^{1/d},
\qquad \alpha=\max_{1\le d\le n}\alpha_d .
$$

Here $Q$ ranges over surjective linear maps to dimension $d$ for which $Q\Lambda$ is a lattice. The determinant denotes covolume. The ratio is independent of the choice of volume form. Equivalently one can use orthogonal projections, by identifying isomorphic quotients. Projecting a covering and comparing volumes gives $\alpha\le\mu$. Set

$$
A_j=\max_{2^j\le d<2^{j+1},\ d\le n}\alpha_d,\qquad
0\le j\le\lfloor\log_2 n\rfloor .
$$

**Theorem 1.** For every convex body, including asymmetric bodies,

$$
\mu\le C\sum_j A_j\le C'\log(2n)\alpha .
$$

If $K=-K$ and its norm has martingale type $q\in[1,2]$ with constant $T_q$, then

$$
\mu\le C T_q\left(\sum_j A_j^q\right)^{1/q}.
$$

In fact, for every $x\in X$ there is a finitely supported random $Z\in\Lambda$ of mean $x$ with $(\mathbb E\|x-Z\|_K^q)^{1/q}$ bounded by the same expression. Martingale type means that for all finite martingale difference sequences $(D_i)$,

$$
\mathbb E\Big\|\sum_i D_i\Big\|_K^q\le T_q^q\sum_i\mathbb E\|D_i\|_K^q .
$$

**Theorem 2.** Put $F(K)=\sup_\Lambda\mu(\Lambda,K)/\alpha(\Lambda,K)$. Let $K$ be either the $\ell_p$ unit ball in $\mathbb R^m$ or the Schatten $p$ unit ball of real $m\times m$ matrices, with norm given by the $\ell_p$ norm of the singular values. For $L=\log(2m)$,

$$
F(K)\asymp
\begin{cases}
L^{1/p} & 1\le p\le2,\\
\min\{\sqrt{pL},L\} & 2\le p\le\infty .
\end{cases}
$$

The constants are universal, including when $p$ varies with $m$. At infinity the second expression means $L$.

The logarithmic upper bound in Theorem 1 is the order asked for in [Dadush's subspace flatness conjecture](https://homepages.cwi.nl/~dadush/papers/dadush-thesis.pdf), Chapter 7. We use the dimension reduction strategy of [Reis and Rothvoss](https://arxiv.org/abs/2303.14605) and [Letwin, Reis and Rothvoss](https://arxiv.org/abs/2610.29238). The key input here is the **section** estimate in the proof of stable lattice covering in [Letwin, Reis and Rothvoss, *Integer Programming in Single-Exponential Time*, version 1](https://hexagonmath.org/2612.01564v1), abbreviated LRR below. We use that preprint and the [dimension-free Poincaré bound of Bizeul, Klartag and Lehec](https://arxiv.org/abs/2610.05474) as mathematical inputs. We give the reduction explicitly because applying a full-dimensional covering theorem directly to a thin section would require control of its own covariance.

## A covering in at least half the dimensions

For a Euclidean lattice $M$ let $\tau(M)$ be the infimum of $\det(D)^{1/\operatorname{rank}D}$ over its nonzero sublattices. Write $M^*$ for the dual in its span. If a body $B$ has uniform distribution with mean zero and covariance $I$, then for every nonzero linear subspace $H$ and every full lattice $\Gamma$ in $H$,

$$
\mu(\Gamma,B\cap H)\le \frac{4\sqrt{P_B}}{\tau(\Gamma^*)}\le\frac{C_0}{\tau(\Gamma^*)}. \tag{1}
$$

Here $P_B$ is the Poincaré constant of the uniform measure of the **ambient** body. To see the precise specialization, take $V$ equal to the whole space in LRR, Section 4, Lemma 4.3 (Smoothing). The integration by parts identity of Section 4.3 for a uniform point $Y$ gives a random matrix $A$ with $\mathbb EA=I$,

$$
\mathbb E\langle Av,\nabla f(Y)\rangle=\mathbb E[f(Y)\langle v,Y\rangle],
\qquad \mathbb E\|Av\|_2^2\le P_B\|v\|_2^2.
$$

Use the pair $(\lambda A,\lambda Y)$ with $\lambda=1/(2P_B)$. The lemma allows $b=\lambda$ and $r^3=1-3/(4P_B)$, since $P_B\ge1$ by linear test functions. Thus $1-r\ge1/(4P_B)$ and $b/(1-r)^{3/2}\le4\sqrt{P_B}$. Keeping $H$ arbitrary gives (1).

**Dimension reduction.** In dimension $s$, put $a=\max_{s/2\le d\le s}\alpha_d$. There is a subspace $H$ of dimension greater than $s/2$ with $\Gamma=\Lambda\cap H$ a full lattice in $H$ and

$$
\mu(\Gamma,(K-c)\cap H)\le C_1 a, \tag{2}
$$

where $c$ is the centroid of $K$. Both the assertion and the ratios are invariant under a simultaneous invertible linear change of coordinates, and translating $K$ does not affect the ratios. We may therefore work with $B=K-c$ in isotropic position.

For every rank-$d$ orthogonal projection $P$ with $d\ge s/2$ we have $\operatorname{vol}_d(PB)\le C_2^d$. Indeed the density $f$ of $PY$ is the normalized volume of a fiber. The second moment $d$ puts at least half the mass inside the Euclidean ball of radius $\sqrt{2d}$, whose volume is at most $C_3^d$ by integration of a Gaussian. Thus $\max f\ge(2C_3^d)^{-1}$. If $u$ maximizes $f$, the fiber over $(u+v)/2$ for $v\in PB$ contains a translate of half the fiber over $u$. Integration over $(u+PB)/2$ gives $1\ge 2^{-s}\operatorname{vol}_d(PB)\max f$, as required.

Among primitive sublattices $D$ of $\Lambda^*$, including zero with determinant one, minimize

$$
\det(D)t^{-\operatorname{rank}D},\qquad t=(2C_2a)^{-1}.
$$

A minimizer exists since exterior powers of a lattice are discrete and the wedge of a basis has norm equal to the covolume. If $D$ has rank $d\ge s/2$, the projection $P$ onto its span has $(P\Lambda)^*=D$. Thus $\det D\ge (C_2a)^{-d}$, making the objective greater than one. The minimizer has rank below $s/2$.

Set $H=(\operatorname{span}D)^\perp$ and $\Gamma=\Lambda\cap H$. Primitivity allows a basis of $D$ to extend to one of $\Lambda^*$. The dual basis shows both that $\Gamma$ is full in $H$ and that $\Gamma^*=P_H\Lambda^*$. For any rank-$k$ primitive sublattice $E$ in this last projection, its inverse image in $\Lambda^*$ is primitive of rank $\operatorname{rank}D+k$ and determinant $\det D\det E$, by lifting a basis and computing perpendicular volumes. Minimality implies $\det E\ge t^k$. Saturation can only decrease covolume, so $\tau(\Gamma^*)\ge t$. Apply (1) to obtain (2).

## Lifting through the quotients

Start with $(X_0,\Lambda_0,K_0)=(X,\Lambda,K)$. At stage $i$ use (2) in the current space, obtaining $H_i,\Gamma_i,c_i,a_i$. Let $X_{i+1}=X_i/H_i$ and take the images of the lattice and body. These images are a full lattice and a convex body because $H_i$ is spanned by lattice vectors. Write $Q_i:X\to X_i$ for the composite quotient. The dimensions $s_i$ strictly more than halve at each step until $X_h=0$. Every admissible projection of a quotient is admissible from $X$ by composition. Hence

$$
a_i\le\max_{s_i/2\le d\le s_i}\alpha_d,\qquad
\sum_{i<h} a_i^q\le 2\sum_j A_j^q. \tag{3}
$$

Indeed if a maximizing rank on the right of the first inequality lies in bin $j$, then $2^j\le s_i<2^{j+2}$, allowing at most two such stages.

Put $r_i=C_1 a_i$. For general $K$, covering the quotient by $\Lambda_{i+1}+uK_{i+1}$ gives a covering of $X_i$ by $\Lambda_i+(u+r_i)K_i$. First subtract $r_i c_i$ from the target, then lift a quotient covering representation, leaving a residual in $H_i$. Use (2) on the residual and restore $r_i c_i$. Convexity gives $uK_i+r_i K_i=(u+r_i)K_i$. Inducting backwards from zero proves the first bound.

For symmetric $K$ every $c_i$ is zero. We first note that if $\Gamma+rB=H$ for a symmetric body $B$ and a lattice $\Gamma$ in $H$, every $w\in H$ can be rounded to a random $\gamma\in\Gamma$ with $\mathbb E\gamma=w$ and $w-\gamma\in2rB$. In fact $w$ lies in the convex hull of $\Gamma\cap(w+2rB)$. For any linear functional, take a maximizer $b$ on $B$ and cover $w+rb$. The resulting lattice point belongs to this finite set and has functional value at least that at $w$. Separation proves the assertion.

Begin with $y=x$. For $i=h-1,\ldots,0$, we have $Q_{i+1}y\in\Lambda_{i+1}$. Choose a lift $\lambda\in\Lambda_i$ of this lattice point, so $w=Q_i y-\lambda\in H_i$. Conditionally on the previous choices, round $w$ as above using $\Gamma_i$ and $B=K_i\cap H_i$. Then $e=w-\gamma$ has conditional mean zero and belongs to $2r_i K_i$. Lift each possible $e$ to $u\in2r_i K$ and put

$$
D_i=u-\mathbb E[u\mid\text{previous choices}].
$$

The subtracted mean lies in $\ker Q_i$, so $Q_iD_i=e$. Also $D_i\in4r_i K$. Replace $y$ by $y-D_i$. Now $Q_i y=\lambda+\gamma\in\Lambda_i$. At the end $Z=y$ is a lattice point and $x-Z$ is the sum of the martingale differences in the order constructed. The type inequality and (3) give the asserted moment bound. Some realization has norm at most this bound, proving Theorem 1.

## Vector and Schatten upper bounds

Both norms satisfy

$$
\frac{\|U+V\|^q+\|U-V\|^q}{2}
\le \|U\|^q+b\|V\|^q,
$$

with $q=p,\ b=1$ for $1\le p\le2$ by the Clarkson–McCarthy inequality, and $q=2,\ b=p-1$ for $2\le p<\infty$ by [Ball, Carlen and Lieb](https://doi.org/10.1007/BF01231769). Vectors are diagonal matrices. For the first range one can also apply trace concavity of $A\mapsto\operatorname{tr} A^{p/2}$ to $(U\pm V)^*(U\pm V)$ and then trace subadditivity to $U^*U+V^*V$.

For fixed $U$ and mean-zero random $V$, Jensen gives $\mathbb E\|U-V\|^q\ge\|U\|^q$. Thus $\mathbb E\|U+V\|^q\le\|U\|^q+2b\,\mathbb E\|V\|^q$. Conditional iteration yields $T_q\le(2b)^{1/q}$. Theorem 1, together with its general bound and $\log(2m^2)\le2L$, gives the upper estimates.

## Lower bounds and stability under quotients

We use a simple monotonicity fact. If $K'$ is a linear quotient of $K$, then $F(K')\le F(K)$. Choose coordinates so the quotient forgets the last coordinates, and fix any lattice in the quotient, identified with $\mathbb Z^k$ by a change of basis. Lift it to $\Lambda_\varepsilon=\mathbb Z^k\times\varepsilon\mathbb Z^{n-k}$. Covering upstairs implies covering downstairs. To bound $\alpha$ upstairs, write each admissible projection in coordinates making its image lattice $\mathbb Z^d$. Its matrix is then $[M,\varepsilon^{-1}N]$ with integral blocks. If $N=0$, the ratio is bounded by the quotient's $\alpha$. Otherwise a nonzero column of $N$ extends to a nonsingular minor, whose absolute determinant after scaling is at least $\varepsilon^{-1}$ for $\varepsilon\le1$. Since $K$ contains a translate of $[-\delta,\delta]^n$ for some fixed $\delta>0$, the image volume is at least $(2\delta)^d/\varepsilon$. Taking $\varepsilon$ sufficiently small works uniformly for all $1\le d\le n$. This proves monotonicity.

The diagonal map from matrices onto vectors sends the Schatten ball onto the $\ell_p$ ball. Diagonal truncation is an average of conjugations by diagonal sign matrices and is therefore contractive. Thus the vector lower bounds suffice for both settings.

**Small exponents.** For $1\le p\le2$ take $\Lambda=\operatorname{diag}(i^{-1/p})_{i=1}^m\mathbb Z^m$. Coordinate half-steps give $\mu=\tfrac12(\sum_{i=1}^m 1/i)^{1/p}$. Every projection with image lattice normalized to $\mathbb Z^d$ has matrix $M\operatorname{diag}(i^{1/p})$ with $M$ integral. A nonsingular $d$-column minor has absolute determinant at least $(d!)^{1/p}$. Projecting just the corresponding coordinate ball shows the image volume is at least

$$
(d!)^{1/p}\operatorname{vol}_d(B_p^d)
\ge(d!)^{1/p}(2d^{-1/p})^d\ge (2/e)^d.
$$

This bounds $\alpha$ by an absolute constant.

**Large exponents.** By quotient monotonicity it suffices to take $m=2^k$, $k\ge1$, rounding down to the nearest power of two. The one-dimensional case is immediate. Use the unnormalized Haar matrix $U$ with rows indexed by the leaves of a complete binary tree of depth $k$. Its columns are the all-ones vector and, for each internal node, the difference of the indicators of the two child subtrees. They are nonzero and orthogonal. Set $\Lambda=U\mathbb Z^m$. The use of Haar matrices for discrepancy and determinant gaps follows [Li and Nikolov](https://arxiv.org/abs/2303.08167). Here we need bounds for every lattice projection and every lattice correction.

Every $d$-rowed square minor of $U$ has absolute value at most $2^d$. Expand each difference into its two indicators. The resulting columns are indicators of intervals in leaf order, even after restricting the rows. Taking successive row differences preserves the determinant and makes each column have at most one $+1$ and one $-1$. Expanding a column with at most one nonzero entry proves the unit bound inductively, and if every column has two entries the rows sum to zero.

Take a rank-$d$ map $Q$ normalized by $Q\Lambda=\mathbb Z^d$. Some $d$ columns $J$ of $QU$ have nonzero integral determinant. Cauchy–Binet gives

$$
1\le |\det (QU)_{:,J}|\le 2^d\sum_{|I|=d}|\det Q_{:,I}|
=\operatorname{vol}_d(Q[-1,1]^m).
$$

The last identity is the zonotope volume formula, obtained by adding segments one by one. Adding $[0,v]$ increases volume by $\|v\|_2$ times the perpendicular projection volume by integration along lines, giving the minor expansion by induction. Since $m^{-1/p}[-1,1]^m\subseteq B_p^m$, we obtain $\alpha\le m^{1/p}$.

Take a target with Haar coefficients $1/2$ at every internal node and zero in the constant column. For every lattice correction the residual has constant coefficient $c\in\mathbb Z$ and node coefficients of magnitude at least $1/2$. At a uniformly chosen leaf its value $W$ is $c$ plus $k$ successive conditionally symmetric steps of size at least $1/2$. For any convex function $\phi$,

$$
\mathbb E\phi(W)\ge\mathbb E\phi(c+S_k/2),
$$

where $S_k$ is the sum of $k$ independent fair signs. Indeed $[\phi(z+t)+\phi(z-t)]/2$ increases with $t\ge0$ and remains convex in $z$. Starting at the last step and iterating proves the inequality. For $\phi(z)=|z|^p$ the right side is minimized at $c=0$. Consequently $\mu\ge \tfrac12m^{1/p}\|S_k\|_{L_p}$.

For $2\le p\le k$, put $r=\lfloor p/2\rfloor$. Terms with $r$ distinct paired indices in the even moment give

$$
\mathbb E S_k^{2r}\ge\binom{k}{r}(2r)!/2^r\ge (c_0 k r)^r.
$$

For $p\ge k$ the all-positive outcome gives $\|S_k\|_{L_p}\ge k/2$, including the limit at infinity. Hence the ratio is at least a universal constant times $\min\{\sqrt{pk},k\}$. This finishes Theorem 2.
