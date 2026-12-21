# Velocity corrections at zeros

Use the notation of [prescribed trajectories](DerivativePaths.md).

## 5. Distribution of velocity corrections at zeros

There is also an exact intensity law in the limiting field. Fix a positive real $\lambda$ and one scalar coordinate. For its zeros, write $\dot z$ for the derivative of the local path in $\lambda$. In the original coordinates $\dot z=\sqrt{k/2}\,(l\,ds/d(\lambda k)-1)$ for $X_M$. For any bounded planar region $D$ with boundary of area zero and $R\ge0$, let $N_M(D,R)$ count zeros in $D$ satisfying
$$
                     |\dot z-\Re z/\lambda|>R.
$$
Set the count to zero on the event of a multiple zero in the closure, whose probability tends to zero. Then
$$
 \lim_{L\to\infty}\lim_{M\to\infty}
       \mathbb E\min\{L,N_M(D,R)\}
           =\frac{\operatorname{area}(D)}
                         {\pi\lambda(1+8\lambda R^2)^2}. \tag{6}
$$
The order of limits avoids requiring moment convergence of unbounded zero counts in the arithmetic family.

To prove this, let $Y(z)=X(\lambda,z)$ denote the limiting field at this time. Its zero velocity is $Y''/(4Y')$ by (2). For bounded continuous compactly supported tests of the point and its velocity, the expected sum over zeros is given by integrating
$$
 p_{Y(z)}(0)\,
 \mathbb E\left[ |Y'(z)|^2
        \varphi\left(z,\frac{Y''(z)}{4Y'(z)}\right)
                                  \ \middle|\ Y(z)=0\right]             \tag{7}
$$
against planar area. Here $p$ is the complex value density. One verification is to replace the level zero by a uniform level $w$ in a disk of radius $\delta$ and apply the change of variables $z\mapsto Y(z)$ away from its isolated critical points. Its real Jacobian is $|Y'|^2$, and summing on inverse charts counts all preimages. The resulting conditional Gaussian expression averaged over $w$ tends to (7) by continuity and local boundedness, since the factor $|Y'|^2$ removes the issue at $Y'=0$. On the zero-counting side, simplicity gives almost sure convergence of the weighted sums as $w\to0$. The counts in any disk $|z|\le r$ are uniformly square integrable in the sense of a bounded second moment for deterministic $|w|\le1$. Indeed Jensen on $|z|\le 2r$ bounds them by a constant times
$$
           \log^+(1+\sup_{|z|\le2r}|Y(z)|)
                            +\log^-|Y(0)-w|.
$$
The first term has finite second moment by the submean bound, and the second does uniformly by the bounded density of $Y(0)$. This justifies the passage to expectations and proves (7).

By the covariance in the heat theorem, for fixed $z$ and variable $u$ we have equality in law
$$
 Y(z+u)\ \overset{\rm law}{=}\ C_z
     \exp\left(\frac{(z+\bar z)u}{\lambda}
                       +\frac{u^2}{2\lambda}\right)G(u/\sqrt\lambda),
       \qquad |C_z|^2=\mathbb E|Y(z)|^2.
$$
At $Y(z)=0$ the constant Gaussian coefficient $g_0$ vanishes and the remaining coefficients are independent standard complex Gaussians. The weight in (7) is therefore $|g_1|^2/(\pi\lambda)$ including the density factor, and
$$
                \frac{Y''}{4Y'}=\frac{\Re z}{\lambda}
                                   +\frac{g_2}{2\sqrt{2\lambda}\,g_1}.
$$
Because $|g_1|^2,|g_2|^2$ are independent exponential variables of mean one, the weighted tail factor is
$$
   \mathbb E\big[|g_1|^2
           \mathbf1_{\{|g_2|^2>8\lambda R^2|g_1|^2\}}\big]
        =\int_0^\infty x e^{-(1+8\lambda R^2)x}\,dx
        =(1+8\lambda R^2)^{-2}.
$$
This proves the stated intensity, also showing that neither the boundary of $D$ nor the velocity threshold carries mass. Joint analytic convergence of the fields and their derivatives, with simplicity of the limiting roots, gives convergence in law of the marked counts by Rouché and implicit differentiation. Bounded truncation followed by monotone convergence now proves (6). $\square$
