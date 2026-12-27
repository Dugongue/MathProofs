# Deterministic linear statistics at a Lieb–Oxford optimum

This informal proof gives a joint necessary condition from changing row probabilities and moving points. We use the compact Euclidean optimizer at count $N$ of [Rosenzweig](https://arxiv.org/pdf/2608.17155), the regularity in [Periodic optimizers](PeriodicOptimizers.md) and semiconvexity in [Row Hessians](RowHessians.md). Put $g=\rho^{1/3}$, $\Omega=\{g>0\}$, $\alpha=4C_N/3$, $\beta=4C_N/9$ and $v=|\cdot|^{-1}*\rho$.

Call a function $\psi\in L^2(g^2 dx)$ deterministic in sum if $\sum_i\psi(X_i)$ is constant almost surely. These functions form a closed subspace $\mathcal D$ because $g$ is bounded. We prove

$$
\boxed{\operatorname{dist}_{L^2(g^2 dx)}(h,\mathcal D)^2
\le \frac{C_N}{9\pi}\int|\nabla h|^2.} \tag{1}
$$

More precisely, the same budget controls both the approximation and a derivative of the approximant. No limit as $N$ grows is assumed.

## The quadratic response

Use a bounded real random variable $b(X)$ of mean zero to reweight the rows by $1+tb$ and move every point by $x\mapsto x+tU(x)$ with $U$ smooth and compactly supported in $\Omega$. The intensity derivative is

$$
s=s_b-\operatorname{div}(\rho U),\qquad
s_b\,dx=\mathbb E\left[b\sum_i\delta_{X_i}\right].
$$

Here $|s_b|\le\|b\|_\infty\rho$. Define the row objective

$$
L(X)=\sum_{i<j}|X_i-X_j|^{-1}+\sum_i(\alpha g-v)(X_i).
$$

Almost every row minimizes $L$. Write $Q(U)$ for the expected second variation of this objective under the motion. Explicitly it is

$$
\mathbb E\sum_{i<j}(U_i-U_j)^\top H_{ij}(U_i-U_j)
+\int \rho\,U^\top d[D^2(\alpha g-v)] U ,
$$

where $U_i=U(X_i)$ and $H_{ij}=\nabla^2|\cdot|^{-1}(X_i-X_j)$. The last Hessian is a matrix of measures, including its singular part. Indeed, first mollify the one-body potential and use Taylor's formula with integral remainder. After changing variables by $x\mapsto x+stU(x)$ the test matrix is continuous and tends uniformly to $\rho UU^\top$ for $0\le s\le1$. Local finiteness of the Hessian measure permits removal of the mollification and the limit $t\to0$. The first derivatives converge in the pairing by local Lipschitz regularity. The pair part is regular by row separation. This also proves $Q\ge0$ by row minimality. The mixed term with $b$ vanishes by the pointwise first-order contact equations, using dominated convergence.

Write $D(s)=\frac12\iint s(x)s(y)/|x-y|$. Expanding the excess of gain over $C_N\int\rho^{4/3}$ gives

$$
2D(s)\le \beta\int s^2/g^2+Q(U). \tag{2}
$$

Indeed its linear-in-law part is minus the expectation of $L$ up to a constant. The remaining Hartree increment is exactly quadratic in the density change. On a compact neighborhood of the deformation inside $\Omega$ the change divided by $t$ converges to $s$ in $L^2$ by the Lipschitz density and continuity of transport in $L^2$ for $s_b$. The difference quotients are uniformly bounded and the density is bounded below there. Off that neighborhood the change is exactly $t s_b$, so relative boundedness justifies the power expansion even at zeros. These arguments also give convergence for the Hartree form on the compact support.

## Simultaneous approximation and derivative control

Fix a real smooth compactly supported $h$, and put $E_h=\int|\nabla h|^2/(4\pi)$. Coulomb Cauchy–Schwarz gives

$$
\left|\int hs\right|^2\le E_h\,\left(\beta\int s^2/g^2+Q(U)\right).
$$

Extend this functional from the pairs $(s,U)$ just constructed to the full direct sum of the density Hilbert space and the completion of vector fields modulo the null space of $Q$. Hahn–Banach and Riesz representation give a function $d$ and a functional $\ell$ with

$$
\int hs=\int ds+\ell(U),\qquad
\beta^{-1}\int g^2 d^2+\|\ell\|_{Q^*}^2\le E_h .
$$

Here $\int ds$ denotes the integral of the product $d(x)s(x)$ against Lebesgue measure. Taking $U=0$ and varying $b$ gives $\psi=h-d\in\mathcal D$. Taking $b=0$ proves the stronger joint bound

$$
\boxed{\frac1\beta\int g^2(h-\psi)^2+
\sup_U\left\{2\int\psi[-\operatorname{div}(\rho U)]-Q(U)\right\}\le E_h.}
$$

This implies (1), also for the homogeneous Sobolev completion by compact support and boundedness of $g$. The supremum is nonnegative. Its derivative content can be read directly from the trace. Namely

$$
\sum_{j=1}^3 Q(f e_j)
=\int f^2\,d\mu,\qquad
d\mu=\rho(4\pi\rho\,dx+\alpha\,d\Delta g).
$$

The pair Hessians are traceless away from collisions. Hence $\mu$ is a positive measure in $\Omega$ and each distribution $\rho\,\partial_j\psi$, defined by testing with $-\partial_j(\rho f)$ against $\psi$, is represented there by a measure with $L^2(\mu)$ density of norm at most $\|\ell\|_{Q^*}$. This follows by $Q(f e_j)\le\int f^2d\mu$ and Riesz representation. In particular $\psi$ is locally of bounded variation on $\Omega$, since one can test with $f/\rho$ on compact subsets by smooth approximation of this Lipschitz test, uniformly and in $H^1$.

## Consequences

Every linear space of test functions on which

$$
\int|\nabla h|^2<\frac{9\pi}{C_N}\int g^2h^2
$$

for every nonzero element projects injectively into $\mathcal D$. Otherwise (1) fails on a vector orthogonal to $\mathcal D$. Thus the negative index of the Schrödinger form on the left minus the right is a lower bound on the dimension of deterministic statistics, counting constants.

For $h=g$, (1) and the row Hessian bound $\alpha\int|\nabla g|^2\le4\pi\int g^4$ give

$$
\|\operatorname{proj}_{\mathcal D}g\|_{L^2(g^2 dx)}^2
\ge \tfrac23\int g^4.
$$

The projection can have a large constant component. This estimate by itself does not establish that $g$ becomes flat on the microscopic scale or that the row matrix bound saturates.

## Compactness of a deterministic approximant

Take the joint approximant $\psi$ for $h=g$ and put $E=K/(4\pi)-\beta^{-1}\int g^2(g-\psi)^2$. By the derivative estimate and Cauchy–Schwarz,

$$
\int_\Omega g^2\,d|D\psi|
\le \sqrt{3E(4\pi F-\alpha K)}.
$$

Indeed the vector density of $\rho D\psi$ relative to $\mu$ has squared norm integral at most $3E$ and
$\int_\Omega g^{-2}d\mu=\int g(4\pi\rho\,dx+\alpha\,d\Delta g)=4\pi F-\alpha K$.
Consequently $W=g^2\psi$, extended by zero, satisfies

$$
|DW|(\mathbb R^3)+\int|W|^{4/3}\le cF .
$$

Use $\|g\psi\|_2\le c\sqrt F$, Hölder, and the product rule with the other derivative term bounded by $2\|g\psi\|_2\sqrt K$. Cutoffs where $g$ falls below $\epsilon$ justify the extension, with error bounded by $c\int_{0<g<2\epsilon}g|\psi||\nabla g|\to0$.

At the sampled centers of [Microscopic limits](MicroscopicLimits.md) the joint laws of the normalized profiles and $W(x+z/g(x))/g(x)^3$ are tight in local $L^4$ times local $L^1$. Indeed the centered covering argument there bounds in probability the supremum of the ball ratios of $|DW|+|W|^{4/3}dx$ to $g^4 dx$. All three measures acquire the same factor $1/g(x)$ after normalization. Apply local compactness for functions of bounded variation. This argument does not localize the deterministic sum identity, which can involve points arbitrarily far away.
