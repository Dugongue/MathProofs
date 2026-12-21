# An unbounded-rank tensor family with exact decomposition count

**Status:** Informal, for review. This is a direct rational-normal-curve calculation for an explicit tensor family; no novelty claim is made.

Fix $r\ge3$ and $k=\mathbb F_q$. Let $H_r\le k^2\otimes k^{r-1}$ be the $r$-dimensional subspace of $2\times(r-1)$ Hankel matrices
\[
M(x_0,\ldots,x_{r-1})=
\begin{pmatrix}
x_0&x_1&\cdots&x_{r-2}\\
x_1&x_2&\cdots&x_{r-1}
\end{pmatrix}.
\]
Let $T_r\in k^r\otimes k^2\otimes k^{r-1}$ be the tensor whose first-mode slice image is $H_r$ and whose slices are the displayed coordinate matrices $M(e_i)$.

**Theorem.** If $r\le q+1$, then $\operatorname{rank}_k(T_r)=r$, and the number of ordered, parameterized minimal rank-$r$ decompositions is
\[
D_r(q)=(q-1)^{2r}\prod_{j=0}^{r-1}(q+1-j).
\]
If $r>q+1$, then $\operatorname{rank}_k(T_r)>r$, so the number of rank-$r$ decompositions is zero. The formula is evaluable deterministically in time polynomial in $r$ and $\log q$.

**Proof.** The first-mode flattening rank is $r$, so every rank-$r$ decomposition must use $r$ independent rank-one matrices in $H_r$, and every such ordered basis determines a unique list of first-mode coefficient vectors. A nonzero matrix $M(x)$ has rank one exactly when all its $2\times2$ minors vanish. These minors are the quadratic equations $x_i x_{j+1}-x_{i+1}x_j=0$ for $0\le i<j\le r-2$. They cut out the rational normal curve
\[
[x_0:\cdots:x_{r-1}]=[u^{r-1}:u^{r-2}v : \cdots:v^{r-1}]
\quad([u:v]\in\mathbb P^1).
\]
For completeness, if $x_0\ne0$, the consecutive minors force each $x_i=x_0 t^i$ with $t=x_1/x_0$; if $x_0=0$, the minors force the first nonzero coordinate to be $x_{r-1}$, giving the point at infinity. The same argument works over every extension field, so these are all rank-one points. Exactly $q+1$ are $k$-rational.

Any $r$ distinct points on the degree-$(r-1)$ rational normal curve are linearly independent. In an affine coordinate this is the Vandermonde determinant; the point at infinity follows by deleting the top-degree column. Hence there are $(q+1)q\cdots(q-r+2)$ ordered projective rank-one bases when $r\le q+1$, and none otherwise. Each projective point has $q-1$ nonzero matrix representatives. Each rank-one matrix has $q-1$ ordered factorizations into its two vector factors. The first-mode coefficient vectors are then uniquely determined and nonzero because the slice image is all of $H_r$. Multiplying gives the displayed count. Rank at least $r$ follows from the flattening, and the existence of one basis when $r\le q+1$ gives rank at most $r$. ∎

**Scope.** This is an explicit family with unbounded $r$ as $q$ grows. It does not classify all tensors of format $(r,2,r-1)$. The [companion exact-rank theorem](LinearPolynomialRankExact.md) determines the rank of this family at every field size.
