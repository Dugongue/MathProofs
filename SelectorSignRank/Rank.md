# A polynomial list meeting failures

Fix the [comparison](README.md) and let $D\ge1$ bound the rank and $0<\delta\le1$ lower bound the fraction of nonzeros promised at index two. We give a uniform polynomial-size list of test parameters. Its construction needs only the group generators and these numerical bounds.

## An expander list

Use [Arvind, Mukhopadhyay, Nimbhorkar and Vasudev, Theorem 4.7](https://arxiv.org/pdf/1201.3181#page=11) for general permutation groups. For inverse-polynomial $\epsilon>0$ we can deterministically construct in polynomial time a polynomial-size list $T$ in $\Gamma$ whose right walk operator has norm at most $\epsilon$ on mean-zero functions. One can take the lazy walk first to exclude a negative extreme eigenvalue and use spectral amplification. For the trivial group take the identity.

For independent uniform $g,h$ write $\mathbb E_0$ for expectation. Write $\mathbb E_T$ for uniform $g$, independent random step $w$ of the list, and $h=gw$. For any two vector fields $u_g,v_h$ of norms at most one in a common finite-dimensional real space,

$$
\left|\mathbb E_T\langle u_g,v_h\rangle-\mathbb E_0\langle u_g,v_h\rangle\right|\le\epsilon.
$$

Indeed subtract the independent averaging operator from the walk, apply its norm bound to each coordinate of $v$, and use Cauchy-Schwarz in the direct sum against $u$. Applying this to the tensor squares gives exactly the same bound for the difference of second moments of the inner product.

## Scaling a dense part of an arbitrary matrix

Let $N=|\Gamma|$. Write $A_{g,h}=\langle x_g,y_h\rangle$ in dimension at most $D$, taking the row vectors to span that space. Opposite columns, when required, then correspond to opposite vectors. We construct vectors of norm at most one with scores $Z_{g,h}=\langle u_g,v_h\rangle$ such that

* each nonzero score has the strict sign of the corresponding entry,
* opposite columns remain opposite when present, and
* $\mathbb E_0 Z^2\ge\delta^2/(4D)$.

We include the scaling argument, related to the radial normalization in [Alon, Moran and Yehudayoff, Section 3.3](https://web.math.princeton.edu/~nalon/PDFS/signrank4.pdf). We must respect exact zeros.

Keep the rows with nonzero density at least $\delta/2$. There are at least $\delta N/2$ of them and each has a nonzero vector. Choose a nonzero subspace $W$ maximizing the number of retained vectors in it divided by its dimension, breaking ties in favor of smaller dimension. It suffices to consider spans of sublists. Write $I$ for those row indices in $W$ and $d=\dim W$. Thus

$$
|I|/d\ge \delta N/(2D).
$$

Every proper nonzero subspace of $W$ contains strictly less than its dimension fraction of the vectors indexed by $I$.

There exists an invertible map $B$ on $W$ such that $u_i=Bx_i/\|Bx_i\|$ for $i\in I$ satisfy

$$
\frac1{|I|}\sum_{i\in I}u_i u_i^\top=\frac1d\,\mathrm{Id}_W.
$$

To see this, minimize $\sum_{i\in I}\log(x_i^\top M x_i)$ over positive definite $M$ on $W$ with determinant one. In dimension one the conclusion is immediate. Otherwise, along an escaping sequence pass to a subsequence with ordered orthonormal eigenbases convergent and extreme eigenvalue ratio tending to infinity. For eigenvalues $\lambda_1\ge\cdots\ge\lambda_d$ let $j_i$ be the first limiting direction not orthogonal to $x_i$. Then $x_i^\top Mx_i\ge c_i\lambda_{j_i}$ for fixed $c_i>0$ eventually. The number $n_j$ of indices with $j_i\le j$ exceeds $|I|j/d$ for $j<d$ by the strict subspace bound on the last $d-j$ directions. Since $\sum_j\log\lambda_j=0$,

$$
\sum_i\log\lambda_{j_i}
=\sum_{j<d}(n_j-|I|j/d)\log(\lambda_j/\lambda_{j+1})\longrightarrow+\infty.
$$

Thus sublevel sets are compact and the minimum exists. Take $B=M^{1/2}$ at the minimum. Differentiate along $B\exp(tL)B$ for each traceless symmetric $L$. The resulting equation $\sum_i u_i^\top L u_i=0$ forces the displayed covariance by taking traces.

Set all other rows to zero. Project each $y_h$ orthogonally to $W$, transform by $B^{-\top}$, and normalize each nonzero result to unit length, leaving zero vectors zero. This preserves required signs on $I$ and preserves opposite pairs. At least $\delta N/2$ columns remain nonzero, as seen from any one row in $I$. For each such column the mean squared score on $I$ is $1/d$. Hence

$$
\mathbb E_0 Z^2\ge \frac{|I|}{Nd}\frac{\delta}{2}\ge\frac{\delta^2}{4D}.
$$

## Hitting and verification

Choose $\epsilon=\delta^2/(16D)$. In the dense matrix condition, $\mathbb E_T Z^2>0$, so some step $w=g^{-1}h$ in the list fails. In the signed condition opposite columns give $\mathbb E_0 Z=0$. Since $|Z|\le1$,

$$
2\Pr_T(Z<0)\ \ge\ \mathbb E_T(Z^2-Z)
\ \ge\ \delta^2/(4D)-2\epsilon\ >0 .
$$

Again some step fails. No factorization, scaling, or enumeration of $\Gamma$ is part of the algorithm.

In fixed order require a proof for each step of $T$. At index one this list of proofs is unique. At index two it is impossible. This proves sufficiency of items 1 and 2 of the [equivalence](README.md).

For item 3, use the given parameter $w$ to form $Y=wX$ and its known normalized candidate. Take a strict sign realization $A$ of the translated decision matrix with polynomial rank. Replace column $h$ by $(A_{\cdot,h}-A_{\cdot,h\sigma})/2$ simultaneously for all $h$. The signs in each pair were opposite, so none changes, and rank cannot increase. The signed condition holds with $\delta=1$. No margin is required.

More generally one can have ties. Let the test bit $f$ indicate existence of any proof, with exactly one proof everywhere at index one. At index two suppose $f(w)\ne f(w\sigma)$ on a fraction at least $\delta$ of parameters for an involution $\sigma$ in the parameter group. If the matrix of differences $f(g^{-1}h)-f(g^{-1}h\sigma)$ has a polynomial rank realization preserving all signs **and zeros**, the same column operation supplies the signed condition. A negative entry always implies failure. This relaxation places no bound on proof counts at index two.
