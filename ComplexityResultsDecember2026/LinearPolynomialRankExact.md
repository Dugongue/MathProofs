# Exact bilinear complexity of linear-by-polynomial multiplication over finite fields

**Status:** Informal, for review. The proof is elementary and self-contained. Finite-field polynomial multiplication and Hankel lower bounds have substantial prior work, so no novelty claim is made.

Let $q$ be a prime power and $n\ge1$. Define the bilinear map
\[
\mu_{q,n}:\mathbb F_q^2\times\mathbb F_q^n\longrightarrow\mathbb F_q^{n+1},
\quad
(a,b),(c_0,\ldots,c_{n-1})\longmapsto
\operatorname{coeff}\big((a+bx)\sum_{i=0}^{n-1}c_i x^i\big).
\]
Let $T_{q,n}$ be its three-mode structure tensor. Tensor rank is the number of scalar products in a bilinear algorithm, with field-linear pre- and postprocessing free.

**Theorem.** For every finite field $\mathbb F_q$ and every $n\ge1$,
\[
\boxed{\operatorname{rank}_{\mathbb F_q}(T_{q,n})
 = n+\left\lceil\frac nq\right\rceil.}
\]
A matching decomposition is constructible by dividing the second polynomial into blocks of at most $q$ coefficients and evaluating each block product at distinct points of $\mathbb P^1(\mathbb F_q)$. In particular, the rank is $n+1$ exactly when $n\le q$; at $n=q+1$ it is $n+2$; over $\mathbb F_2$ it is $\lceil3n/2\rceil$.

**Lower bound.** Write $B=\mathbb F_q^2$ and $C=\mathbb F_q^n$. The first-mode slice image $H\le B\otimes C$ has dimension $n+1$ and consists of the $2\times n$ Hankel matrices
\[
M(x_0,\ldots,x_n)=
\begin{pmatrix}x_0&x_1&\cdots&x_{n-1}\\x_1&x_2&\cdots&x_n\end{pmatrix}.
\]
For each projective first-input direction $\alpha=[u:v]\in\mathbb P(B)(\mathbb F_q)$, let $P_\alpha=(u,v)\otimes C\le B\otimes C$. Then
\[
\dim(H\cap P_\alpha)=1.
\]
Indeed, a rank-one matrix $(u,v)\otimes(c_0,\ldots,c_{n-1})$ is Hankel exactly when $u c_{i+1}=v c_i$ for $0\le i<n-1$. These equations have a one-dimensional solution space, including the cases $u=0$ and $v=0$.

Now take any tensor decomposition of length $s$, let $R_1,\ldots,R_s$ be its rank-one $B\otimes C$ matrix factors, and put $S=\operatorname{span}(R_1,\ldots,R_s)$ with $h=\dim S\le s$. The slice image $H$ lies in $S$, so $h\ge n+1$. Each $R_j$ lies in some $P_\alpha$, hence $S=\sum_{\alpha\in\mathbb P^1(\mathbb F_q)}(S\cap P_\alpha)$. The natural map $S\cap P_\alpha\to S/H$ has kernel $H\cap P_\alpha$, so
\[
\dim(S\cap P_\alpha)\le1+h-(n+1)=h-n.
\]
There are $q+1$ projective directions, whence
\[
h\le\sum_\alpha\dim(S\cap P_\alpha)\le(q+1)(h-n).
\]
Rearranging yields $qh\ge(q+1)n$, hence
$s\ge h\ge\lceil(q+1)n/q\rceil=n+\lceil n/q\rceil$.

**Matching upper bound.** Write $n=mq+t$ with $0\le t<q$, and split the second polynomial into consecutive blocks of $q$ coefficients, plus one final block of $t$ coefficients if $t>0$:
\[
C(x)=\sum_{j=0}^{m-1}x^{jq}C_j(x)+x^{mq}C_*(x),
\quad\deg C_j<q,\quad\deg C_*<t.
\]
For each full block, $(a+bx)C_j(x)$ has degree at most $q$ and is uniquely determined by its values at all $q+1$ rational points of $\mathbb P^1$. Evaluating it at each point uses one product of a linear form in $(a,b)$ with a linear form in that block's coefficients; interpolation is linear. Thus a full block costs $q+1$ products. If $t>0$, the final product has degree at most $t$ and needs any $t+1\le q+1$ distinct rational projective evaluations, costing $t+1$ products. Shift and add the block outputs linearly. The total is
\[
m(q+1)+\begin{cases}0,&t=0,\\t+1,&t>0\end{cases}
=n+\left\lceil\frac nq\right\rceil,
\]
matching the lower bound. ∎

**Checks.** For $(q,n)=(2,3),(2,4),(2,5)$ the formula gives ranks $5,6,8$. A six-term expansion for $(2,4)$ is recorded separately in the campaign's explicit certificate. For $q\ge n$, the formula gives the familiar $n+1$ projective-interpolation algorithm. These checks are illustrative; the proof covers all $q,n$.

**Prior work and scope.** [Kamiński and Bshouty, *Multiplicative Complexity of Polynomial Multiplication over Finite Fields*](https://doi.org/10.1109/SFCS.1987.41) study finite-field polynomial multiplication with Hankel methods, principally the balanced product. This theorem addresses the unbalanced case with a linear first factor. It does not determine the bilinear complexity of multiplying two general polynomials of growing degree.
