# A reciprocal trace bound in microscopic limits

Take a joint microscopic limit $(u,\xi)$ of exact optimizers as in [Limiting fields](LimitingFields.md). Put $C=C_{\rm LO}$, $\alpha=4C/3$, $\rho=u^3$, and

$$
a=4\pi\rho+\alpha\Delta_{\rm ac}u.
$$

The Laplacian here is the density of the absolutely continuous part of the distributional Laplacian. We use the continuous, locally semiconvex representatives of [Gradient moments](GradientMoments.md). The following informal argument gives a large-cube bound which holds separately on almost every row. Neither periodicity nor a global bound on the profile is required.

For every cube $Q$ of side $R$ and every $d>0$ with $R d^{1/3}\ge1$,

$$
\boxed{\sum_{x\in \xi\cap Q}\frac{1}{a(x)+d}
\le \frac{|Q|}{4\pi}\big(1+c(Rd^{1/3})^{-1/2}\big).} \tag{1}
$$

The same inequality holds with the sum replaced by $\int_Q\rho/(a+d)$. Here $c$ is universal. In particular if $u$ is periodic, with period average denoted by brackets, then

$$
\boxed{\left\langle\frac{\rho}{a}\right\rangle\le\frac{1}{4\pi}.} \tag{2}
$$

The rows need not share the period. Equality holds for every profile satisfying $4\pi\rho+\alpha\Delta u=4\pi\langle\rho\rangle$ distributionally, including the stationary translation case in [Bravais rigidity](BravaisRigidity.md).

## Finite matrices on infinite rows

Fix an admissible profile. The intensity of the conditional law is $\rho\,dx$ by [Conditional insertion](ConditionalInsertion.md). Consequently almost surely every atom is an Alexandrov point of $u$ with Hessian equal to the absolutely continuous Hessian there. Local finiteness and simplicity hold almost surely.

For every finite subset of the row, use the finite rearrangement inequality of [Limiting fields](LimitingFields.md). Its external potential after subtracting the selected singularities has Poisson Laplacian $4\pi\rho$ near those atoms, before adding $\alpha u$. It is locally $C^2$ there by local Lipschitz regularity of $\rho$ and interior Poisson regularity. The second variation of the selected points is positive semidefinite. The diagonal block at $x$ has trace $a(x)$ since all pair terms are harmonic off collisions. The off-diagonal blocks are $-\nabla^2 |x-y|^{-1}$, with derivatives taken in the difference variable.

Apply the transverse covariance contraction of [Conditional matrices](ConditionalMatrices.md). For any real coefficients $b_x$ on the finite subset and any $t>0$,

$$
\sum_x a(x)b_x^2\ge
\sum_{x\ne y} b_x b_y L_t(x-y),\qquad
L_t(z)=\frac{e^{-|z|^2/(2t^2)}}{t^2|z|}. \tag{3}
$$

The sum on the right is ordered. In particular $a(x)\ge0$ at the atoms. Conditional intensity gives $a\ge0$ almost everywhere since $\rho$ is strictly positive. We only need (3), so the proof of (1) also applies to the finite optimizing rows of [Row Hessians](RowHessians.md) with the corresponding fixed-count coefficient.

## A lower bound for the off-diagonal sum

Dilate lengths by $d^{1/3}$, replacing the diagonal traces by $a/d$ and $t$ by $td^{1/3}$. Equation (3) is preserved after dividing by $d$. It therefore suffices to prove (1) for $d=1$ and $R\ge1$. Use the points in $Q$, let $b_x=1/(a(x)+1)$, and write $S=\sum_x b_x$. Thus

$$
\sum_x a(x)b_x^2+\sum_x b_x^2=S.
$$

Use $t=R^{1/3}$ and the bounded positive kernel

$$
K_t(z)=\frac1{t^2}\int_0^1
e^{-(s+1/(2t^2))|z|^2}\frac{ds}{\sqrt{\pi s}}.
$$

Extending the integral to infinity recovers $L_t$ away from zero. The diagonal is $2/(\sqrt\pi\,t^2)$, and $\int K_t\ge4\pi-c/t^2$ because $\int L_t=4\pi$ and the omitted Gaussian masses are bounded by $ct^{-2}\int_1^\infty s^{-2}\,ds$. Each Gaussian in the integral is its mass times the convolution of two identical probability Gaussians of coordinate variance at most $t^2$.

Let $Q^+$ be the cube enlarged by $R^{1/2}$ on each face. For any of these probability Gaussians $p$, the mass of $\sum_x b_x p(\cdot-x)$ in $Q^+$ is at least $(1-cR^{-2/3})S$ by the fourth moment tail bound $ct^4/R^2$. By Cauchy–Schwarz on $Q^+$ and $|Q^+|=|Q|(1+O(R^{-1/2}))$, for large $R$,

$$
\sum_{x,y} b_x b_y K_t(x-y)
\ge \frac{4\pi}{|Q|}(1-cR^{-1/2})S^2.
$$

Again for large $R$, $K_t(0)\le1$, so (3) bounds the left side above by $S$. This proves (1) there. On any remaining bounded interval of $R\ge1$, embed the cube in a cube of the fixed threshold side and enlarge the universal constant. Undo scaling and use conditional intensity to obtain the integral assertion. Periodic averaging at fixed $d$, followed by monotone convergence as $d\downarrow0$, proves (2).

## A consequence for a periodic intensity

Write $\sigma=(\Delta u)_{\rm sing}$, a nonnegative measure by semiconvexity. For a periodic measure let brackets denote its mass per period volume. The continuous profile has a positive lower bound on the period cell. Formula (2) implies $a>0$ almost everywhere and

$$
\boxed{\alpha\left\langle\frac{(\Delta_{\rm ac}u)^2}{a\rho}\right\rangle
+\left\langle\frac{\sigma}{\rho}\right\rangle
\le 3\left\langle\frac{|\nabla u|^2}{u^4}\right\rangle.}
$$

Indeed expand $(a-4\pi\rho)^2/(a\rho)=a/\rho-8\pi+16\pi^2\rho/a$, use (2), then integrate $\Delta u$ against $1/\rho$ by periodic integration by parts. Lipschitz test functions can be approximated uniformly and in the gradient norm by smooth periodic mollification. The inequality controls the singular trace and a weighted second derivative. It does not show the first derivative vanishes.
