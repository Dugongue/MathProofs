# A volume test for distortion of all normed tori

Let $K=-K$ be the unit ball of any norm in dimension $n\ge1$. With $T$ ranging over linear surjections onto $\mathbb R^d$, put

$$
V(K)=\sup_{1\le d\le n,\,T,\,b_1,\ldots,b_d\in TK}
\left(\frac{|\det[b_1,\ldots,b_d]|}{\operatorname{vol}_d(TK)}\right)^{1/d}.
$$

Thus we measure, in every quotient, how much volume a parallelepiped with its generating vectors in the ball can have relative to that ball. This parameter is invariant under linear changes of coordinates, is nonincreasing under passage to quotients, and is at most $(n!)^{1/n}/2$ by the inscribed cross-polytope. Write $D_q(K)$ for the supremum of least $L_q$ distortion over all full lattice quotients, with distance $\min_{\lambda\in\Lambda}\|x-y-\lambda\|_K$.

**Theorem.** There is a lattice quotient and a nontrivial finite subgroup $H$ of its two-torsion such that, simultaneously for $1\le q<\infty$,

$$
\boxed{\frac{c}{q}V(K)\le c_q(H)\le D_q(K)
\le C\log^{5/2}(2n)\,V(K).}
$$

Here $c_q$ denotes least distortion into $L_q$. In particular an elementary abelian two-group detects the worst lattice distortion of **any** norm up to a polylogarithmic factor for fixed $q$. No irreducibility or special coordinates are required. Also $V(K)\ge c\sqrt n$ by placing $K$ in its minimum volume enclosing Euclidean ball position and applying the contact decomposition of John's theorem, as explained below.

The upper bound combines [convex-order rounding](ConvexOrderRounding.md) with [the Fourier embedding of normed tori](NormedTori.md), both using [Letwin, Reis and Rothvoss](https://hexagonmath.org/2612.01564v1). The position argument uses the Gaussian projection method associated with [Pisier's estimates](https://ems.press/content/serial-article-files/50771#page=46). We include the logarithmic estimate needed here. The lower bound uses the code construction of [Finite witnesses for Lebesgue targets](FiniteTorusWitnesses.md).

## 1. From Gaussian means to distortion

In any coordinates with $K\subseteq B_2^n$, write $w=\mathbb E\|G\|_K$ for a standard Gaussian vector $G$. We claim

$$
D_q(K)\le Cw .
\tag{1}
$$

Here are the details of the changes to Sections 2 and 3 of the normed torus argument. Use the same dyadic lattice blocks $E_j$, scales $r_j$ growing by factors at least two, and block lattices $N_j$ with $\tau(N_j^*)\ge1/(2r_j)$, where $\tau$ denotes minimum normalized sublattice covolume. For any $x\in E_j$ the convex-order theorem applied in the ambient space with reference $G$ gives a rounding to $N_j$ of expected $K$-error at most $C r_j w$. Hence some rounding achieves that bound. Also

$$
\|v\|_K\le \sqrt{\pi/2}\, w |v|_2
$$

by averaging the absolute value of a supporting functional in the polar body, using the one-dimensional Gaussian mean.

Use the Hilbert map $\Phi$ constructed there. Its Euclidean Lipschitz constant is universal, so its $K$-Lipschitz constant is also universal by $K\subseteq B_2^n$. In the backwards choice of representatives, blocks with normalized quotient distance $b_j<1/4$ contribute a sum of Euclidean length at most $(\sum_{b_j<1/4}r_j^2 b_j^2)^{1/2}$ by orthogonality. Use the preceding norm inequality on that sum. On the other blocks use the rounding just proved, of total cost at most $C w\sum_{b_j\ge1/4}r_j$, bounded by twice the largest participating scale times $C w$. These bounds give

$$
d_K(x,y)\le C w\left(\sum_j r_j^2\min(1,b_j^2)\right)^{1/2}
\le C' w\|\Phi(x)-\Phi(y)\|.
$$

Finally Hilbert space embeds isometrically in $L_q$ by normalized Gaussian linear functionals. This proves (1).

## 2. Choosing coordinates

Minimize $w$ among linear images of $K$ contained in $B_2^n$. A minimizer exists. The allowed matrices are bounded and approaching a singular matrix forces the inradius to tend to zero, which forces $w$ to diverge by the norm inequality above. John's symmetric ellipsoid theorem gives a feasible position containing $n^{-1/2} B_2^n$, hence the minimum is at most $n$.

Use minimizing coordinates and set $u(g)=\nabla\|g\|_K$ almost everywhere, with zero at exceptional points. This belongs to $K^\circ$, and $|u(g)|_2\le C n$ by Section 1. We have

$$
\mathbb E[u(G)G^{\mathsf T}]=wQ,\qquad
Q=\mathbb E[XX^{\mathsf T}]
\tag{2}
$$

for a probability distribution of $X$ on $K\cap S^{n-1}$. To see this vary the body by $I+tA$. The derivative of $w$ at zero is $-\mathbb E\langle u(G),AG\rangle$, by differentiability almost everywhere, the inverse matrix derivative and dominated convergence. Rotations show that the matrix on the left is symmetric. Its trace equals $w$ by homogeneity. If it divided by $w$ were outside the convex hull of $xx^{\mathsf T}$ for contact points, strict separation by a symmetric $A$, adjusted by a scalar identity, would give a strictly positive pairing with that matrix and $x^{\mathsf T}Ax<0$ on every contact point. Such a variation is feasible for small positive $t$ by compactness and strict decrease near contacts. The derivative would be negative, a contradiction. The hull is compact and the contact set is nonempty since otherwise dilation improves the objective. This proves (2).

For $h_K(v)=\sup_{x\in K}\langle x,v\rangle$, we claim

$$
w\,\mathbb E h_K(QG)\le C\log(2n).
\tag{3}
$$

Choose $v(g)\in K$ maximizing $\langle v(g),Qg\rangle$, measurably. Equivalently use measurable maximizers over increasing finite subsets with dense union and pass to the limit in the resulting inequality. For correlated standard Gaussians $G,G_\rho$ with cross-covariance $\rho I$ let

$$
F(\rho)=\mathbb E\langle u(G),v(G_\rho)\rangle .
$$

Its absolute value is at most one by polarity. In its power series about zero, the sum of absolute coefficients is at most $(\mathbb E|u|^2\mathbb E|v|^2)^{1/2}\le Cn$. Indeed expand both functions in the orthonormal multivariate Hermite basis. The correlation pairs only identical indices, weighting total degree $j$ by $\rho^j$, so Cauchy–Schwarz gives the estimate. This pairing follows by taking expectations of products of the generating functions $\exp(\langle t,G\rangle-|t|^2/2)$ and its counterpart for $G_\rho$, giving $\exp(\rho\langle t,s\rangle)$, and then using polynomial density.

The linear coefficient is $\mathbb E\langle wQG,v(G)\rangle$ by (2). Truncating at degree $m=\lceil C'\log(2n)\rceil$ leaves the linear coefficient unchanged and gives a polynomial bounded by two on $[-1/2,1/2]$ by the tail estimate. Bernstein's polynomial inequality at the center bounds its derivative there by $4m$. This proves (3).

## 3. Converting the Gaussian estimate to quotient volumes

Order the eigenvalues of $Q$ as $\lambda_1\ge\cdots\ge\lambda_n$. Their sum is one, so some $d$ has $d\lambda_d\ge 1/(1+\log n)$. Let $P$ be projection onto the first $d$ eigendirections in orthonormal coordinates. For independent copies $X_i$ of $X$,

$$
\mathbb E\det[PX_1,\ldots,PX_d]^2
=d!\prod_{i=1}^d\lambda_i\ge d!\lambda_d^d
$$

by the permutation expansion. Thus

$$
\operatorname{vol}_d(PK)^{1/d}\ge c\sqrt{d\lambda_d}/V(K).
\tag{4}
$$

The same calculation with the contact distribution of the minimum volume enclosing ellipsoid, whose second moment is $I/n$ in ball coordinates, proves $V(K)\ge c\sqrt n$ by $K\subseteq B_2^n$.

By convexity, averaging out independent centered Gaussian noise can only decrease the expected support function. The covariance $Q^2$ dominates $\lambda_d^2 P^{\mathsf T}P$, so with $G_d$ a standard Gaussian in dimension $d$,

$$
\mathbb E h_K(QG)\ge \lambda_d\,\mathbb E h_{PK}(G_d)
\ge c\lambda_d d\,\operatorname{vol}_d(PK)^{1/d}.
$$

The last inequality follows by averaging rotations of $PK$ and using Brunn–Minkowski. The resulting ball has radius equal to the spherical mean support and at least the original volume. Multiply by $\mathbb E|G_d|_2\asymp\sqrt d$ and use $\operatorname{vol}(B_2^d)^{1/d}\asymp 1/\sqrt d$. Now (3) and (4) bound $w$ by $C\log^{5/2}(2n)V(K)$, proving the upper bound.

## 4. Finding enough directions of small variance

Write $V=V(K)$. Take a quotient attaining at least half the supremum and put its selected vectors in coordinate position. Its ball $B=TK$ in dimension $m$ contains all $e_i$ and satisfies

$$
\operatorname{vol}_m(B)^{1/m}\le 2/V.
$$

We can assume $m$ is sufficiently large, since otherwise $V\le m$ by the cross-polytope bound on this quotient and any two-point subgroup suffices.

Let $\sigma_1\le\cdots\le\sigma_m$ be the square roots of the eigenvalues of the uniform covariance of $B$. By the [slicing theorem](https://arxiv.org/abs/2412.15044) applied after whitening,

$$
\left(\prod_{i=1}^m\sigma_i\right)^{1/m}\le C/V .
\tag{5}
$$

Take $a=\lfloor m/2\rfloor$ and project onto the first $a$ eigenvectors by $P$. The $a$-row projection matrix has a minor of absolute value at least $\binom ma^{-1/2}$ by Cauchy–Binet. The projected coordinate vectors belong to $PB$, so

$$
\frac cV\le\operatorname{vol}_a(PB)^{1/a}
\le C\left(\prod_{i\le a}\sigma_i\right)^{1/a}.
$$

For the second inequality whiten $B$ in its eigenbasis and use the isotropic projection volume bound $(Cm/a)^a$ from Section 1 of [the finite witness proof](FiniteTorusWitnesses.md). Combining with (5) gives $\sigma_{a+1}\le C'/V$ by taking the geometric mean on the remaining indices. Thus in at least half the directions, the standard deviation is at most $C'/V$, up to integer rounding.

## 5. Building the subgroup upstairs

Put $k=\lfloor a/2\rfloor$. Choose $k$ of the $Pe_i$ maximizing their parallelepiped volume. Each has distance at least $\sqrt{(a-k+1)/m}\ge c$ from the span of the others, because the average squared height of a replacement indexed uniformly in $[m]$ is $(a-k+1)/m$ by $PP^{\mathsf T}=I$. Denote by $J$ the matrix of the corresponding **unprojected** coordinate vectors, and by $U$ the left pseudoinverse of $PJ$. Each row of $U$ has norm bounded by a universal constant by the height formula.

For $B'=\{z:Jz\in B\}$, its projection onto any $l\ge1$ coordinates is contained in the image of $B$ by those rows of $UP$. After whitening the body, the corresponding rows acting on the whitened body have lengths at most $C/V$, by the covariance estimate on the first $a$ directions. As in the finite witness proof, the Gram determinant bound and the isotropic projection estimate therefore give

$$
\operatorname{vol}_l(P_I B')\le (Cm/(lV))^l\qquad (|I|=l).
$$

It follows by adding unit cubes around integer points that

$$
|tV B'\cap\mathbb Z^k|
\le 1+\sum_{l=1}^k\binom kl(Ctm/l)^l
\le\exp(C'm\sqrt t)\le 2^{k/8}
$$

for small fixed $t>0$, since $k$ is comparable to $m$.

Choose lifts in $K$ of the columns of $J$, giving a matrix $A$ in the original space with $TA=J$. In the span of $A$ take the lattice

$$
A\{z\in\mathbb Z^k:z\bmod 2\in C_0\}
$$

where the binary code $C_0$ has dimension $\lfloor k/2\rfloor$ and dual minimum distance at least $\eta k$, as in Section 2 of the finite witness proof. Add a cubic lattice in the orthogonal complement of spacing greater than $tV\max_{x\in K}|x|_2$ to obtain a full lattice. The image of $A\mathbb Z^k$ is $H\cong\mathbb F_2^k/C_0$ and its coordinate steps have length at most one. Every class of length at most $tV$ has a representative $Az$ of that length by the spacing choice. Projecting by $T$ gives $Jz\in tV B$, so there are at most $2^{k/8}$ such classes.

Consequently a uniform pair has distance at least $tV$ with probability at least half. The coordinate walk has spectral gap at least $2\eta$ by the dual distance. The level-set and Hölder argument in Section 3 of [the finite witness proof](FiniteTorusWitnesses.md) bounds the $L_q$ mean pair separation of any $L_q$ map by $Cq$ times its $L_q$ mean step separation. Applying it to a noncontracting map proves $c_q(H)\ge cV/q$, as required.

