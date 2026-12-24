# Nearest tensors of bounded border rank for a linear form times a quadric

Let $V=\mathbb C z\oplus W$ be an orthogonal sum with $z$ a unit vector and $W$ of dimension $n$. For a complex symmetric matrix $A$ on the coordinates of $W$, put

$$
T(A)_{zij}=T(A)_{izj}=T(A)_{ijz}=A_{ij}\qquad (1\le i,j\le n),
$$

with all other coefficients zero. Its cubic is $3z\,w^{\mathsf T}Aw$. Use the Frobenius norm, so $\|T(A)\|^2=3\|A\|^2$. Let $\Sigma_R$ and $V_R$ denote the closed cones of ordinary and symmetric border rank at most $R$, respectively. These are the complex closures of sums of $R$ simple tensors and of $R$ cubes.

## 1. A global nearest point theorem

Write $\sigma_1\ge\cdots\ge\sigma_n\ge0$ for the singular values of $A$, with $\sigma_{n+1}=0$. In an orthonormal basis giving a Takagi factorization, truncate after $k$ terms to obtain $A_k$. Set $\tau_k^2=\sum_{i>k}\sigma_i^2$.

**Theorem.** For $2\le k\le n$,

$$
\tau_k\le \operatorname{dist}(T(A),\Sigma_{k+2})
\le \operatorname{dist}(T(A),V_{k+2})\le\sqrt3\,\tau_k.
$$

If $\sigma_k>0$, every $S\in\Sigma_{k+2}$ satisfies

$$
\|T(A)-S\|^2\ \ge\
3\tau_k^2+
\left(1-\frac{3\sigma_{k+1}}{\sigma_k}\right)
\|S-T(A_k)\|^2. \tag{1}
$$

In particular, if $\sigma_k>3\sigma_{k+1}$, both nearest points are unique and equal to $T(A_k)$. The competitor may be completely nonsymmetric. The gap condition is independent of the total discarded energy. For example, any number of singular values equal to one may follow $k$ singular values equal to four.

The conclusion concerns approximation by the closed cones. It does not require that a nearest tensor be a sum of $k+2$ simple tensors.

### A three-slice matrix

We work in the Takagi basis, so $A$ is diagonal and nonnegative. For a tensor $S$ take its first-mode slices $D_0,D_1,D_2$ along $z,e_1,e_2$. Use the three-slice Koszul flattening

$$
K(S)=
\begin{pmatrix}
0&D_2&-D_1\\
-D_2&0&D_0\\
D_1&-D_0&0
\end{pmatrix}.
$$

For a simple tensor this is the tensor product of a skew matrix of size three with a matrix of rank at most one. Hence $\operatorname{rank}K(S)\le 2R$ on $\Sigma_R$, by the minors. Also $\|K(S)\|^2\le2\|S\|^2$.

**Block calculation.** Suppose $a=\sigma_1\ge b=\sigma_2>0$. The matrix $K(T(A))$ splits orthogonally into a block of rank eight on the indices $z,e_1,e_2$, and for each $i>2$ a zero direction and an alternating block of size two with singular values $\sigma_i,\sigma_i$. All eight nonzero singular values of the first block are at least $b$.

Indeed its slices on the first three coordinates are

$$
D_0=\operatorname{diag}(0,a,b),\quad
D_1=a(E_{01}+E_{10}),\quad D_2=b(E_{02}+E_{20}).
$$

Label a row or column of $K$ by the block number and the coordinate, starting at zero. Two isolated pairs $(02,10)$ and $(01,20)$ have weights $b$ and $a$. The remaining five indices form a path in the order $11,21,00,12,22$, with absolute edge weights $a,a,b,b$. Signs can be removed along a path by changing signs of basis vectors. Its alternating matrix has the two singular values of

$$
\begin{pmatrix} a&0\\a&b\\0&b\end{pmatrix}
$$

each twice, and one zero. The first and last rows already give the lower bound $b$. The other coordinates occur only in $D_0$, proving the split.

For a symmetric matrix of rank $d\ge2$ the block calculation gives ordinary border rank at least $d+2$. The matching upper bound uses the small Coppersmith–Winograd degeneration. In the $d$ active variables choose $d+1$ linear forms $\ell_i$ with sum zero and sum of squares equal to the quadratic form. The coordinate forms and minus their sum give a nondegenerate quadratic form, and all nondegenerate complex quadratic forms of that dimension are congruent. Then

$$
h^{-2}\left(\sum_{i=1}^{d+1}(z+h\ell_i)^3-(d+1)z^3\right)
\longrightarrow 3z\sum_i\ell_i^2 .
$$

The same upper bound suffices for $d=1$, and the zero tensor needs no summands. This proves the distance upper bound by truncation. For the lower bound we may assume $\sigma_k>0$. The singular values discarded after the first $2(k+2)$ in $K(T(A))$ have sum of squares $2\tau_k^2$. The matrix best approximation theorem and the norm estimate for $K$ give the claim.

### The normal directions

We need the following global matrix inequality. If $X$ has rank $r$ and last positive singular value $s$, let $P,Q$ project onto the orthogonal complements of the column spaces of $X,X^*$ respectively. For every $Y$ of rank at most $r$,

$$
2s\|P(Y-X)Q\|_*\le\|Y-X\|^2, \tag{2}
$$

where the star subscript denotes the sum of singular values. Indeed take $H=PHQ$ of operator norm at most one pairing with $Y-X$ to give that sum, by a singular value decomposition. The matrix $X$ is a best rank-$r$ approximation to $X+sH$ because the two blocks are orthogonal in both modes and the singular values of the second block are at most $s$. Comparing with $Y$ and expanding squares proves (2).

Put $E=S-T(A_k)$. Apply (2) with $X=K(T(A_k))$, $Y=K(S)$, $r=2(k+2)$ and $s\ge\sigma_k$. Write $L=\operatorname{span}(e_{k+1},\ldots,e_n)$. In block rows and columns numbered 1 and 2, the coordinates in $L$ all belong to the corresponding orthogonal complements. The compression there of $K(E)$ is

$$
\begin{pmatrix}0&C\\-C&0\end{pmatrix},\qquad C=E_{z,L,L}.
$$

Its nuclear norm is $2\|C\|_*$ even when $C$ is nonsymmetric. Orthogonal compression cannot increase nuclear norm, by duality with operator norm. Consequently

$$
4\sigma_k\|C\|_*\le\|K(E)\|^2\le 2\|E\|^2.
$$

Permuting the three modes gives the same estimate for $E_{L,z,L}$ and $E_{L,L,z}$. The tensor $T(A-A_k)$ pairs only with these three matrices, in each case against a matrix of operator norm $\sigma_{k+1}$. Therefore

$$
2|\langle T(A-A_k),E\rangle|
\le 3\frac{\sigma_{k+1}}{\sigma_k}\|E\|^2 .
$$

Expanding $\|T(A-A_k)-E\|^2$ proves (1). $\square$

**Stability under arbitrary noise.** If $c=1-3\sigma_{k+1}/\sigma_k>0$ and $S$ is any nearest point to $T(A)+N$ in either cone, then

$$
\|S-T(A_k)\|\le 2\|N\|/c .
$$

Indeed compare the perturbed squared distance with the cost of $T(A_k)$ and cancel the unperturbed cost using (1). The remaining right hand side is at most $2\|N\|\|S-T(A_k)\|$.

## 2. The equations on the same family

Fix the first two diagonal entries to be one and separate them from the other coordinates. Write $\Phi(B)=T(I_2\oplus B)$ for a variable symmetric matrix $B$ of size $m$. Let $I_j(B)$ denote the ideal of all $j$-rowed minors, with $I_0=(1)$ and oversized minors giving the zero ideal. Pullback of an ideal means the ideal generated by its polynomial substitutions, with no radical operation.

**Theorem.** For $0\le p<m$, the ideal of $V_{p+4}$ pulls back along $\Phi$ to exactly $I_{p+1}(B)$. The ideal of $\Sigma_{p+4}$ has the same pullback on every chart where a $p$-rowed minor is invertible. Globally its pullback $J$ satisfies

$$
I_p(B) I_{p+1}(B)\ \subseteq\ J\ \subseteq\ I_{p+1}(B).
$$

**Proof.** The rank formula gives the set of parameters of either section as $\operatorname{rank}B\le p$. The ideal of this symmetric determinantal locus is generated by its $(p+1)$-rowed minors. An argument for this standard fact is included below.

On symmetric tensors $K$ is alternating. Its principal Pfaffians of size $2p+10$ vanish on $V_{p+4}$. On the indicated family the first block has a fixed nonzero principal Pfaffian of size eight by its rank, and the remaining nonzero block is

$$
\begin{pmatrix}0&B\\-B&0\end{pmatrix}.
$$

Adjoining any $p+1$ row indices in the first half and $p+1$ column indices in the second half gives, up to a fixed nonzero scalar, the corresponding minor of $B$. This proves equality for the symmetric cone. For the ordinary cone take minors of $K$ of size $2p+9$. Using eight fixed rows and columns from the first block and independent minors of sizes $p$ and $p+1$ from the two opposite blocks gives every claimed product, proving the inclusions. $\square$

Here is the determinantal fact used above. In any homogeneous degree, if the space of equations of the rank locus strictly contains the corresponding part of $I_{p+1}$, take the orthogonal complement of the latter inside the former for a unitary-invariant inner product on polynomials. This nonzero space is invariant under $B\mapsto gBg^{\mathsf T}$ for all invertible $g$. Indeed it is invariant under unitary changes, and the unitary group is Zariski dense, as one also sees by differentiating and complexifying its Lie algebra. Choose a diagonal weight vector $f$ in this space with lexicographically largest weight. Adding an earlier row to a later one and performing the matching column operation leaves $f$ unchanged. Every nonconstant coefficient in the shear parameter would increase the earlier weight at the expense of the later one.

On the open set of nonzero leading principal minors $\Delta_i$, these shears reduce $B$ to diagonal entries $\Delta_i/\Delta_{i-1}$, where $\Delta_0=1$. On diagonal matrices $f$ must be one nonzero monomial times a scalar by its weight and the dense open reduction. The exponents $b_i$ in this monomial decrease weakly, since permutation matrices preserve the space and the weight $(2b_1,\ldots,2b_m)$ is lexicographically maximal. Hence $f$ is a scalar times $\prod_i\Delta_i^{b_i-b_{i+1}}$ with $b_{m+1}=0$. Vanishing on the first $p$ diagonal coordinates with the others zero forces a factor of size at least $p+1$. Laplace expansion puts $f$ in $I_{p+1}$, a contradiction.

### Rectangular matrices and multiplicities

For a rectangular matrix $M$ with $u$ rows and $v$ columns use the symmetric matrix

$$
B(M)=\begin{pmatrix}0&M\\M^{\mathsf T}&0\end{pmatrix}.
$$

For $0\le r<\min(u,v)$ and threshold $2r+4+e$ with $e=0$ or $1$, the symmetric pullback is exactly

$$
\sum_{i+j=2r+1+e} I_i(M)I_j(M).
$$

Indeed permuting columns makes the two blocks diagonal. Both thresholds give the same set $\operatorname{rank}M\le r$. At a rank-$r$ point their local ideals are respectively the ideal of the rank locus and its square. To see this, invert an $r$-minor and use row and column operations to split off an identity block of size $r$. For $B(M)$ this splits off $2r$ pivots. The residual doubled matrix contributes its entries at the first threshold and its two-rowed minors at the next. Opposite blocks give every product of two residual entries. Thus the second section remembers a first infinitesimal neighborhood invisible to the rank test on points.

For the approximation theorem, each positive singular value of $M$ occurs twice in $B(M)$. In particular if $r\ge1$ and $\sigma_r(M)>3\sigma_{r+1}(M)$, the unique nearest tensor to $T(B(M))$ in either cone at threshold $2r+2$ is $T(B(M_r))$, with $M_r$ the ordinary truncated singular value decomposition. The error is exactly $\sqrt6\,\tau_r(M)$. This follows by diagonalizing the paired blocks, or by observing that truncation keeps both copies of each retained singular value.

## Background

For matrix rank at least two the concise tensors belong to the small Coppersmith–Winograd family, discussed by [Conner, Huang and Landsberg](https://arxiv.org/abs/2009.11391). The exterior flattening is a specialization of the method of [Landsberg and Ottaviani](https://arxiv.org/abs/1112.6007). The matrix approximation argument uses the [Eckart–Young theorem](https://doi.org/10.1007/BF02288367). The factor three in (1) gives a sufficient gap. Its optimality is left open.
