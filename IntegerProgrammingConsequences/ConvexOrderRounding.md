# A convex-order characterization of lattice stability

Write $Y\preceq_{\rm cx}X$ when $\mathbb E\phi(Y)\le\mathbb E\phi(X)$ for every finite convex function $\phi$, with infinite positive expectations allowed. A random vector is isotropic here if it has mean zero and covariance $I$. For a lattice $D$ let

$$
\tau(D)=\min_{0\ne D'\subset D}(\det D')^{1/\operatorname{rank}D'},
$$

over sublattices, with covolumes in their spans. All duals below are taken in the span.

**Theorem 1.** Let $H$ be a nonzero subspace of a Euclidean space $E$, and let $L$ be a full lattice of $H$. For **every** isotropic log-concave random vector $X$ in $E$ and every $x\in H$, there is a single random vector $Z\in L$ such that

$$
Z-x\preceq_{\rm cx} \frac{C}{\tau(L^*)}X.
\tag{1}
$$

Conversely, for any fixed isotropic $X$, if every $x$ admits such a law with factor $R$ in place of $C/\tau(L^*)$, then $R\ge 1/(\sqrt{2\pi e}\,\tau(L^*))$.

In particular $\mathbb EZ=x$. When $L$ is stable the scale is universal. The comparison is against the original ambient law, even when the error is required to lie in a low-dimensional subspace. For instance the same rounding can satisfy a hard bound in an asymmetric convex body, a Gaussian comparison, and covariance bounds from their joint linear constraints.

For context, [Letwin, Reis and Rothvoss, Theorem 4.2](https://arxiv.org/abs/2610.29238) give unbiased subgaussian lattice rounding. Our proof uses their [subsequent covering argument](https://hexagonmath.org/2612.01564v1), denoted by LRR. The passage from covering to (1) uses an affine adjustment of a convex cost that places the conditional centroid of a large sublevel set exactly in $H$. Section 4 gives a corresponding signing theorem for arbitrary isotropic log-concave references, using [Ercan's affine rounding theorem](https://arxiv.org/abs/2609.38228).

## 1. The section input

Let $\nu$ be a log-concave law of compact convex support $K$ in $E$, with mean $m$ and covariance $\Sigma\succeq a^2 I$ for $a>0$. Then

$$
H=L+\frac{C_0}{a\tau(L^*)}\big((K-m)\cap H\big).
\tag{2}
$$

For isotropic $\nu$, use LRR Section 4, Lemma 4.3 and the integration-by-parts construction in Section 4.3. The latter works for isotropic log-concave laws, with Poincaré constant $P$, producing a random matrix $A$ with $\mathbb EA=I$ and $\mathbb E\|Av\|^2\le P\|v\|^2$. Its integration-by-parts partner is the isotropic random vector itself. Scaling both by $1/(2P)$ permits the parameters $b=1/(2P)$, $r^3=1-3/(4P)$ in that lemma. Keep its subspace $H$ arbitrary and take the derivative space to be all of $E$. Since $P\ge1$,

$$
b/(1-r)^{3/2}\le4\sqrt P\le C_0
$$

by the [Bizeul–Klartag–Lehec Poincaré bound](https://arxiv.org/abs/2610.05474). For the general case apply this to $\Sigma^{-1/2}(K-m)$ and the transformed subspace and lattice. The restricted linear map $T=\Sigma^{-1/2}|_H$ has operator norm at most $1/a$. The inverse adjoint mapping $L^*$ onto $(TL)^*$ expands each singular direction by at least $a$, proving (2).

## 2. A sublevel set with the required centroid

Let $\phi$ be any finite nonnegative convex function with $\mathbb E\phi(X)<\infty$, and $\epsilon>0$. Write

$$
\psi(z)=\phi(z)+\epsilon\|z\|^2,\qquad t=\mathbb E\psi(X).
$$

We claim there exists $u\in H^\perp$ such that for

$$
D=\{z : \psi(z)-\langle u,z\rangle\le t\}
$$

the following hold.

* $D$ is compact convex, with $\Pr(X\in D)\ge e^{-1}$.
* The conditional mean $m=\mathbb E[X\mid X\in D]$ belongs to $H$.
* The conditional covariance is at least $a^2 I$ for a universal $a>0$.

Minimize the continuous convex function

$$
u\longmapsto \mathbb E\big(t-\psi(X)+\langle u,X\rangle\big)_+
$$

over $H^\perp$. It is coercive because $\min_{\|v\|=1}\mathbb E\langle v,X\rangle_+>0$ by isotropy, continuity and compactness, and $\mathbb E|t-\psi(X)|<\infty$. The sublevel body is compact by the quadratic term and contains zero in its interior by strict Jensen. The level set has probability zero since the function is strictly convex and a full-dimensional log-concave law has a density. Differentiating at a minimizer gives the conditional mean assertion.

For this $u$ put $W=\psi(X)-\langle u,X\rangle$. The function $F(s)=\Pr(W\le s)$ is log-concave by the convexity of the defining function and log-concavity of the measure on sets. Since $W$ has no atoms, $F(W)$ is uniform on $(0,1)$. Therefore

$$
\log F(t)=\log F(\mathbb EW)\ge\mathbb E\log F(W)=-1 .
$$

Every one-dimensional unit projection of $X$ has density bounded by a universal constant $M$. Indeed, for a log-concave density of maximum $h$ attained at a mode, on either side the value at distance $2/h$ is at most $h/2$ by integration, and beyond it log-concavity gives exponential decay at rate at least $h(\log 2)/2$. The second moment about the mode is at most $C/h^2$, whereas the variance is one. Use the upper semicontinuous representative at endpoints. Conditioning on $D$ now bounds every projected density by $eM$. An interval of radius $1/(4eM)$ about its new mean has probability at most $1/2$. This gives the claimed covariance bound.

## 3. Proof of the lattice theorem

Apply (2) to the conditional law, which is log-concave with support contained in $D$. Put $R=C_0/(a\tau(L^*))$. Since $m\in H$, translation of (2) gives $H=L+R(D\cap H)$. Cover $-x$ to find $z\in L$ with $(z-x)/R\in D\cap H$. On $H$ the affine adjustment vanishes. Thus

$$
\phi((z-x)/R)\le \mathbb E\phi(X)+\epsilon\dim E .
\tag{3}
$$

We detail why one law works for all costs. For any finite list of nonnegative convex costs of finite expectation, include $\|\cdot\|^2$ in the list. On the countable closed set $(L-x)/R$ take the vectors of their values. The closed convex hull of those vectors plus the nonnegative orthant, taking closure after addition, contains the vector of expectations under $X$. Otherwise strict separation gives a nonnegative linear combination of costs violating (3) as $\epsilon\downarrow0$. Consequently finitely supported laws meet the whole finite list up to arbitrarily small additive errors. The second-moment bound gives tightness. Taking a weak limit and using lower semicontinuity meets the list exactly.

The set of laws supported on this closed set with second moment at most $\dim E$ is weakly compact. Each test gives a closed constraint there. The finite intersection property produces one law meeting all nonnegative tests. Tests $(c+\langle v,\cdot\rangle)_+$ for both signs of $v$, followed by $c\to\infty$ after subtracting $c$, give mean zero. Subtracting a supporting affine functional reduces any finite convex test to a nonnegative one. This proves (1).

Conversely take a primitive rank-$d$ sublattice $D$ of $L^*$ and let $P$ project onto its span. The projected lattice has dual $D$. Testing with $\|Pz\|^2$ shows that every shift of $PL$ has a point within $R\sqrt d$ of the origin. Comparing volumes in this covering gives

$$
(\det D)^{-1}\le (R\sqrt d)^d\operatorname{vol}(B_2^d)
\le (R\sqrt{2\pi e})^d.
$$

Saturation only decreases covolume, so taking the minimum proves the converse.

## 4. Signings with the original law as reference

**Theorem 2.** If $A$ has $n$ columns of Euclidean lengths at most one in $E$, and $X$ is any isotropic log-concave random vector in $E$, there is a random $\sigma\in\{-1,1\}^n$ such that

$$
(A\sigma,\sigma)\preceq_{\rm cx} (C_1 X,U),
\tag{4}
$$

where the coordinates of $U$ are independent uniform on $(-3,3)$ and independent of $X$. In particular each sign is fair. If $X$ is supported on a closed convex set $K$, every signing of positive probability has $A\sigma\in C_1 K$.

We first take compact support. Use the same integration-by-parts data as in Section 1, with the same $r,b$. Start with a centered smooth random vector $Y_0$ supported in a small ball inside the support, with finite Fisher information, for example a density proportional to the square of a smooth bump. Recursively set

$$
Y_{j+1}=(1-r)X_j+rY_j,
$$

with $X_j$ independent copies of $X$ independent of the past. Write $I_j$ for the largest directional Fisher information of the density of $Y_j$. The smoothing calculation in the **proof** of LRR Lemma 4.3 gives

$$
I_{j+1}\le b^2/(1-r)^2+rI_j .
$$

Indeed the derivative in direction $v$ is split into the scaled Stein matrix part and its complement. Their scores are orthogonal by independence and the mean-zero score of $Y_j$, and the residual second moment is at most $r^3\|v\|^2$. Consequently $\limsup I_j\le C_0^2$. In addition, by convexity, for every finite convex $\Phi$,

$$
\mathbb E\Phi(Y_j)\le (1-r^j)\mathbb E\Phi(X)+r^j\mathbb E\Phi(Y_0).
\tag{5}
$$

Choose $C_1=6C_0$ for compact support, enlarging $C_0$ to at least one. For large $j$ the density $p$ of $C_1 Y_j$ satisfies $\|\partial_v p\|_1\le1/3$ for $\|v\|\le1$ by Cauchy–Schwarz. In [Ercan, Corollary 2.3 and equation (2.14)](https://arxiv.org/pdf/2609.38228), the height for auxiliary law uniform on $(-3,3)$ is at least

$$
\tfrac32-\tfrac32\|\partial_v p\|_1\ge 1 .
$$

The sign alphabet has gap two, so that result gives a law satisfying (4) with $Y_j$ in place of $X$. Pass to a converging subsequence of laws on the finite sign cube. Apply (5) to $y\mapsto\mathbb E_U\Phi(C_1 y,U)$ for each joint convex test to get (4).

For unbounded support condition $X$ on balls of growing radius about zero and subtract the conditional mean. For large radii the covariance is at least $I/4$. Whiten, apply the compact result to the whitened columns divided by two, and transform back. This gives the bound with doubled constant for the centered truncations. For convex Lipschitz tests pass to the limit by first-moment convergence and compactness of the sign laws. Increasing maxima of finitely many affine minorants approximate every finite convex function from below, extending the comparison to all tests. This proves Theorem 2.

## 5. Simultaneous hard constraints and concentration

Let $X$ have a centered isotropic log-concave law supported in a closed convex body $K\subset E$, and let $G$ be an independent standard Gaussian in $E$. The product $(X,G)$ is isotropic and log-concave. Place $H$ diagonally in $E\oplus E$ by $z\mapsto(z,z)$. The diagonal lattice has dual minimum normalized covolume $\tau(L^*)/\sqrt 2$, since this embedding scales lengths by $\sqrt2$. Theorem 1 gives a **single** rounding with error $W=Z-x$ such that

$$
(W,W)\preceq_{\rm cx} \frac{C\sqrt2}{\tau(L^*)}(X,G).
$$

Thus $W$ lies in $C\sqrt2 K/\tau(L^*)$ almost surely, by testing distance to this body, and obeys the Gaussian comparison for every convex test. The identical argument for signs uses columns $(a_i,a_i)/\sqrt2$ in Theorem 2.

More generally let $T:H\to E$ be injective and $L$ full in $H$. Applying (1) to $TL$ and shift $Tx$ gives $T(Z-x)\preceq_{\rm cx} R X$ with $R=C/\tau((TL)^*)$. In particular

$$
\operatorname{Cov}(Z-x)\preceq R^2(T^*T)^{-1}.
$$

For $L=\mathbb Z^n$ and columns of $T$ of lengths at most one, $R\le C$. To see this put $M=T^*T$. A rank-$d$ sublattice of $(TL)^*$ has squared covolume $\det(BM^{-1}B^{\mathsf T})$ for a rank-$d$ integer row matrix $B$. Choose $d$ columns $J$ with $\det B_J\ne0$. Writing $E_J$ for their coordinate injection, orthogonal projection onto the columns of $M^{1/2}E_J$ gives

$$
BM^{-1}B^{\mathsf T}\succeq B_J(M_{JJ})^{-1}B_J^{\mathsf T}.
$$

The determinant on the right is at least one by integrality and Hadamard's inequality. This permits simultaneous rounding constraints from many output maps stacked into $T$, with a single squared-length budget per column.
