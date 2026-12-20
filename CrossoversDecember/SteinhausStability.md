# Dimension-free comparison of the Steinhaus and Gaussian Hanner deficits

Let $\xi_i$ be independent uniform points on the complex unit circle. Let $g_i$ be independent standard circular complex Gaussians normalized by $\mathbb E|g_i|^2=1$. For $0<p<\infty$ and a finite list of complex Hilbert-valued functions $f_i$ with finite $p$-integrals define

$$
\mathcal D_X(f)=\operatorname{sgn}(2-p)
\left(\mathbb E\left\|\sum X_i f_i\right\|_p^p-
\mathbb E\left|\sum X_i\|f_i\|_p\right|^p\right)
$$

for either coefficient family. The usual integral formula defines the quasi-norm when $p<1$.

**Theorem.** There are constants depending only on $p$ such that

$$
0\le c_p\mathcal D_g(f)\le\mathcal D_\xi(f)
\qquad(0<p<\infty),\qquad c_p>0,
$$

and

$$
\mathcal D_\xi(f)\le C_p\mathcal D_g(f)
\qquad(1<p<\infty).
$$

The upper range is sharp even for two scalar functions on two points. At $p=2$ both gaps vanish. At every other exponent equality in the underlying Steinhaus inequality holds exactly when the nonzero functions normalized by their respective $L^p$ sizes agree up to pointwise complex phases almost everywhere.

This strengthens the comparison discussed by [Jenkins and Tkocz, Complex Hanner's inequality for many functions](https://arxiv.org/abs/2207.09122). In the scalar case the Gaussian gap is the signed difference between the $p$-th powers of the mixed norms in the two orders, times $\gamma_p=\mathbb E|g_1|^p$. The constants are independent of the list length, measure space and Hilbert dimension.

## Curvature in a direction

For positive $x_i$ put $a_i=x_i^{1/p}$ and

$$
F(x)=\mathbb E\left|\sum_i a_i\xi_i\right|^p,\qquad
G(x)=\left(\sum_i a_i^2\right)^{p/2}.
$$

In direction $y$ put $z_i=y_i/x_i$ and write

$$
S=\sum_i a_i\xi_i,\quad Z=\sum_i a_i z_i\xi_i,\quad
W=\sum_i a_i z_i^2\xi_i,\quad V=\operatorname{Im}(\bar S Z).
$$

Regularize with $T=|S|^2+\epsilon$ and $F_\epsilon=\mathbb E T^{p/2}$ for $\epsilon>0$. The law is unchanged on replacing each $\xi_i$ by $\xi_i e^{it z_i}$. Differentiating twice in $t$ gives

$$
\mathbb E T^{(p-2)/2}\operatorname{Re}(\bar S W)
=\mathbb E T^{(p-2)/2}|Z|^2
+(p-2)\mathbb E T^{(p-4)/2} V^2 .
$$

On the other hand the first two derivatives of $S$ in direction $y$ are $Z/p$ and $(1-p)W/p^2$. The chain rule followed by the preceding identity gives

$$
\partial_y^2 F_\epsilon=(2-p)\mathbb E T^{(p-4)/2}
\left(V^2+\frac{\epsilon}{p}|Z|^2\right).
$$

All regularized differentiations are under bounded smooth integrands locally. For $\sigma^2=\sum a_i^2$ and $b_i=a_i z_i$ direct differentiation gives

$$
\partial_y^2 G=\frac{2-p}{p}\sigma^{p-4}
\left(\sigma^2\|b\|_2^2-\langle a,b\rangle^2\right).
$$

After passing to zero regularization the $V$ term is unchanged by subtracting the projection of $b$ on $a$. By scaling it therefore suffices to compare

$$
\mathbb E |S|^{p-4}V^2
$$

to positive constants for real orthonormal $a,b$, with $S=\sum a_i\xi_i$ and $Z=\sum b_i\xi_i$. The parallel case has $V=0$. We give the limit justification below.

## Uniform lower bound at every exponent

Write $B_{ij}=a_i b_j-a_j b_i$. Then $V$ is the sum over $i<j$ of $B_{ij}\sin(\theta_j-\theta_i)$ with $\xi_j=e^{i\theta_j}$. Orthogonality gives $\mathbb E V^2=1/2$. Also

$$
\mathbb E |S|^2 V^2=
\frac12+\frac12\sum_i
\left[\left(\sum_j a_j B_{ij}\right)^2-\sum_j a_j^2 B_{ij}^2\right]
=1-\frac12\sum_j a_j^2(a_j^2+b_j^2)\ge\frac12 .
$$

Indeed the cross terms from $|S|^2$ use only pairs of sine edges with a common endpoint $i$, since all frequencies must cancel. The mean of the two sines oriented away from $i$ times the cosine between their other endpoints is $1/4$. The last inequality uses $a_j^2+b_j^2\le1$.

For each positive integer $k$, expanding a normalized phase sum gives $\mathbb E |S|^{2k}\le k!$ by pairing the two lists of indices in all possible orders, and similarly for $Z$. Under the probability density $2V^2$, the variable $U=|S|^2$ has mean between one and two, and second moment at most $2\mathbb E |S|^6|Z|^2\le48$ by Hölder. Thus the event $U\ge1/2$ has probability at least $1/192$ by Cauchy–Schwarz. The event $U>1000$ has probability at most $48/10^6$. Integrating $U^{(p-4)/2}$ on the intervening compact interval proves the lower bound for every fixed $p>0$.

## Uniform upper bound above one

Since $V^2\le|S|^2|Z|^2$, the ordinary moment bounds suffice when $p\ge2$. For $1<p<2$ it suffices by Hölder to show

$$
\sup_{\|a\|_2=1}\mathbb E|S|^{-\alpha}<\infty\qquad(0<\alpha<1),
$$

using an exponent slightly above one on the factor $|S|^{p-2}$.

If some $|a_i|\ge1/3$, condition on all other phases and rotate the fixed sum to the real axis. The imaginary part alone bounds the reciprocal moment by $3^\alpha\mathbb E|\sin\theta|^{-\alpha}$. Otherwise the real part of $S$ has uniformly bounded density. To see this put $J(t)=\mathbb E e^{it\cos\theta}$. We have $|J(t)|\le e^{-ct^2}$ near zero by Taylor expansion, $|J(t)|<1$ away from zero and $|J(t)|\le C|t|^{-1/2}$ at infinity. The last bound follows by excluding arcs of length $|t|^{-1/2}$ about the stationary points and integrating by parts with derivative $-it\sin\theta$ on the remaining arcs. The endpoint terms and the integral of $|\cos\theta|/(|t|\sin^2\theta)$ are both of the stated order. Splitting into these three regions gives $\int |J(t)|^r\,dt\le C'/\sqrt r$ for $r\ge9$, using the power decay beyond a fixed point where its upper bound is below one half. Hölder with exponents $1/a_i^2$ for nonzero coefficients now gives

$$
\int\prod_i|J(a_i t)|\,dt
\le\prod_{i:a_i\ne0}\left(|a_i|^{-1}\int |J(t)|^{1/a_i^2}dt\right)^{a_i^2}\le C'.
$$

Fourier inversion proves the density assertion. Integrating near zero and bounding by one outside proves the negative moment bound.

## Removing the regularization

For $p>1$ integrate the second derivatives along any closed segment of the positive orthant against the nonnegative kernel for the chord gap at parameter $s\in(0,1)$, namely $\min(s,t)-st$ at $t\in[0,1]$. This identity follows by integration by parts. Use the sign $\operatorname{sgn}(2-p)$ for the chord minus the function. For $1<p<2$ the regularized integrand in absolute value is bounded by a constant times $|S|^{p-2}|Z|^2$, with bounded integral uniformly along the segment by the preceding estimates after scaling. For $p\ge2$ the same argument uses ordinary moments and $0<\epsilon\le1$. Thus dominated convergence first in phases at each point and then on the segment leaves only the $V^2$ term, since $S=0$ has probability zero. For $0<p\le1$ Fatou's lemma gives the lower bound directly, by nonnegativity. The chord gaps converge by continuity.

Consequently the signed chord gap of $F$ lies above a positive multiple of the signed gap of $G$ and, above exponent one, below another such multiple. Continuity extends the comparisons to the closed orthant. Equivalently the corresponding signed differences of the two functions are convex, so the same bounds hold for all Jensen gaps. On the simplex $G$ has strictly signed curvature on nontrivial segments when $p\ne2$, by its displayed derivative after deleting identically zero coordinates.

For scalar functions apply Jensen on the simplex to the vector $x_i=|f_i|^p/\sum_j|f_j|^p$ with probability density proportional to the denominator, ignoring its zero set. Homogeneity and phase symmetry give exactly the comparison since the Gaussian moment function is $\gamma_p G$. Equality for a zero gap requires that all normalized absolute values agree almost everywhere.

For complex Hilbert values take auxiliary centered circular Gaussian projections with covariance the pointwise Hermitian Gram matrix of the list. Use its measurable positive square root acting on independent standard complex Gaussians. Apply the scalar result on the product space. The $p$-th moment of each projection of a linear combination is $\gamma_p$ times the corresponding Hilbert norm to power $p$, so both deficits are multiplied by the same factor. Equality of the absolute values of two normalized projections almost surely forces the two vectors to agree up to phase. Indeed a nonsingular pair has a density, making equality of moduli a null event, and in the singular case the scalar multiplier must have modulus one unless both vanish. Fubini applies upon restricting to the sigma-finite union of the function supports. The converse follows by phase symmetry.

## Failure of the upper bound at and below one

Take two points of equal mass with lists of $p$-th powers $(1+t,1-t)$ and $(1-t,1+t)$, using nonnegative scalar functions. The Gaussian gap is of order $t^2$ near zero. For the Steinhaus gap divide the centered second difference by $t^2$. Integrate the regularized second derivative on the segment as above and apply Fatou first as $\epsilon$ tends to zero and then as $t$ tends to zero, parametrizing by the fixed interval $[-1,1]$ with weight $1-|u|$. The lower bound is the phase integral of the limiting curvature at $(1,1)$ in direction $(1,-1)$. There $S=\xi_1+\xi_2$, $Z=\xi_1-\xi_2$, so near a phase difference $\pi+h$ the integrand is comparable to $|h|^{p-2}$. Its integral diverges for $0<p\le1$. This proves sharpness.
