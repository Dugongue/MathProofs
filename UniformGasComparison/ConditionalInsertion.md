# Conditional insertion tests in microscopic limits

Let $C=C_{\rm LO}$, $\alpha=4C/3$ and $W(z)=|z|^{-1}$. Sample $x$ with law $g^4dx/F$ for a compactly supported fixed-count maximizing sequence as in [Microscopic limits](MicroscopicLimits.md), with $g=\rho^{1/3}$, $F=\int g^4$ and bounded $\int|\nabla g|^2/F$. Independently sample a row $X$ of the particle law. Use the normalized profile and counting measure

$$
u_x(z)=g(x+z/g(x))/g(x),\qquad
\xi_x=\sum_i\delta_{g(x)(X_i-x)} .
$$

We prove two results.

* Almost surely every limiting profile has strictly positive essential infimum on every compact set. In particular the continuous limits of exact optimizers are everywhere positive.
* For exact fixed-count optimizers pass to a joint limiting law $(u,\xi)$ in local uniform and vague topology. The conditional intensity of $\xi$ given $u$ is $u^3dz$. For almost every $u$ and every smooth compactly supported real $\varphi$,
  
$$
\boxed{
\mathbb E\left[\left|\int\varphi(d\xi-u^3dz)-\frac{\alpha}{4\pi}\int u\Delta\varphi\right|\ \middle|\ u\right]
\le\frac{\alpha}{4\pi}\int u|\Delta\varphi|.}
$$

These informal necessary conditions leave open the case of positive nonconstant profiles.

## A localized variation without a long-range error

Fix two bounded, compactly supported probability densities $p_0,p_1$ and set $V=W*(p_0-p_1)$. The potential need not be compactly supported. Put $a_i(u)=\int p_i u$. At a center $x$ let $\lambda=g(x)>0$. For each row let $k_X^x$ be one of $p_0,p_1$, chosen measurably. Let $b(x)\in[0,1]$ be a deterministic activation. Given the original row, add an independent conditional Poisson process of intensity $\tau J_X$, where

$$
J_X(y)=\int b(x)\rho(x)\lambda^3 k_X^x(\lambda(y-x))\,dx.
$$

The resulting count has finite mean, so the universal bound holds by bounded-count approximation and replication. Write $\bar J=\mathbb E J_X$. The change in gain minus $C$ times the change in denominator is bounded below by

$$
\tau\mathbb E\int J_X(y)\left[W*(\rho\,dx-\textstyle\sum_i\delta_{X_i})(y)-\alpha g(y)\right]dy
-\tau^2\mathbb E D(J_X-\bar J)-C\tau^{4/3}\int\bar J^{4/3}.
$$

Here $D$ denotes half the Coulomb quadratic form. The quadratic term is exact by the conditional Poisson factorial moment identity. The power remainder follows by subadditivity of the cube root integrated once.

Both error coefficients are at most $c F$, with constants depending only on a common support radius and sup bound for the kernels and $C$. To see this, a normalized translate and dilation of any bounded fixed kernel of bounded support integrates a test function in absolute value to at most a constant times its centered maximal function at $x$. Duality at exponents $4$ and $4/3$ gives $\|J_X\|_{4/3}\le c\|\rho\|_{4/3}$. Also $p_0-p_1=\operatorname{div}P$ for a bounded compactly supported field with bounds depending only on the same data. To construct it, enclose the support in a cube and let $A_i$ average in coordinate $i$ on that cube. Decompose the difference $f$ as $(I-A_1)f+(I-A_2)A_1f+(I-A_3)A_2A_1f$ using zero total integral. Integrate each term from the lower face in its own coordinate. Each primitive vanishes at both corresponding faces, so extension by zero gives the asserted divergence. Hence $J_X-\bar J$ is a divergence of an integrated vector field with integrand $b(x)\rho(x)\lambda^2 P(\lambda(y-x))$ times the centered choice indicator. The same argument in $L^2$ bounds the field norm by $c\|\rho/g\|_2=c\sqrt F$, taking zero on the zero set. The field energy inequality $D(\operatorname{div}A)\le2\pi\|A\|_2^2$ proves the claim.

Let $Z=\int V(d\xi_x-u_x^3 dz)$. With $p_0$ as default the expected linear contribution per normalized center is $-\alpha a_0$. Switching to $p_1$ gains $Z+\alpha(a_0-a_1)$ before expectation. The normalization factor is $\rho(x)\lambda=g(x)^4$. Choose the better option on each row. Since $\mathbb E[Z\mid x]=0$, writing $H$ for original gain gives

$$
\mathbb E_{x,X} b(x)\left(\left|Z+\alpha(a_0-a_1)\right|-\alpha(a_0+a_1)\right)
\le 2(C-H/F)/\tau+c(\tau+\tau^{1/3}). \tag{1}
$$

## Positivity

At a fixed normalized center $y$ take $p_0,p_1$ uniform on its balls of radii $\epsilon<R$ respectively. By Newton's theorem $V\ge0$ and is supported in the larger ball. Put $B=\int V u^3$. The optimal expected linear contribution before the factor two in (1) is at least

$$
d(u)=\int[V(z)-B-\alpha a_1(u)]_+ u(z)^3\,dz-\alpha a_0(u).
$$

Indeed $\alpha a_0\ge0$ and $(\sum_i s_i-c)_+\ge\sum_i(s_i-c)_+$ for nonnegative $s_i,c$. Use $b(x)=1_{\{d(u_x)>0\}}$. For fixed parameters $d_+$ is continuous in local $L^4$. Apply the lower semicontinuity inequality for weak convergence of laws to the bound on $\mathbb E_x d(u_x)_+$ from (1), then take $\tau\downarrow0$. It follows that $d(u)\le0$ almost surely. Use a countable dense family and continuity in centers and positive radii.

Each limiting profile is locally in $H^1$ almost surely by the compactness proof of [Microscopic limits](MicroscopicLimits.md), hence $u^3\in L^2_{\rm loc}$. Write $p_R$ for the centered ball density at zero and $\psi_R=W-W*p_R$. Sending $\epsilon\downarrow0$ by local $L^2$ convergence of the potentials and Lebesgue differentiation gives for almost every $y$

$$
\alpha u(y)\ge
\int[\psi_R(y-z)-(\psi_R*u^3)(y)-\alpha(p_R*u)(y)]_+u(z)^3\,dz.
$$

The right side is continuous by translation continuity in $L^2$ and compact support of $\psi_R$. It is positive at every point of the closed support of $u^3 dz$ because $\psi_R$ diverges at zero. On a fixed closed ball intersecting that support the right side has a positive minimum on the intersection. Thus almost everywhere on the ball $u$ is either zero or bounded below by a fixed positive number. By a Lipschitz truncation of $u$, the positivity indicator belongs to $H^1$ there and has zero weak gradient, so it is constant almost everywhere. Exhaust by balls containing positive mass to conclude.

## Conditional discrepancy

For exact optimizers the bounds of [Gradient moments](GradientMoments.md) imply tightness in local uniform topology. On a fixed ball, bounding the profile on a slightly larger ball gives a positive lower bound on separations in almost every normalized row by the contact sphere estimate there. Hence local counts are bounded on these events. This proves joint tightness by exhaustion, and any limit has simple locally finite rows. For any compactly supported continuous point test, localize by a continuous cutoff of the profile supremum on a larger ball. On that cutoff the pairings are bounded, so the conditional intensity identity passes to the limit by testing against bounded continuous functions of the profile, then exhausting the cutoffs. This gives conditional intensity $u^3 dz$.

Apply (1) with $b$ any continuous activation of the profile times the same type of cutoff on a ball containing the supports of $p_0,p_1,V$. All terms on the left pass to the limit by the count bound. Take $\tau\downarrow0$ after passing to the limit. Varying the activations and exhausting cutoffs gives

$$
\mathbb E\left[\left|\int V(d\xi-u^3 dz)+\alpha(a_0-a_1)\right|\ \middle|\ u\right]
\le\alpha(a_0+a_1).
$$

Choose $p_0,p_1$ as the positive and negative parts of $-\Delta\varphi/(4\pi)$ divided by their common mass $m$, assuming $\varphi\ne0$. Then $V=\varphi/m$ and multiplication by $m$ gives the boxed estimate. Use countable dense families in the $C^2$ norm on compact supports and conditional first-moment integration to take one exceptional null set for all tests.

## A limitation of the density-only inequality

The radial lower bound alone permits small nonconstant periodic modulations. For example take $w(x)=1+.01|\sin x_1|$ on a period cube, choose the center with density proportional to $w^4$, and extend periodically before normalizing as above. The re-rooting identity holds by periodic unfolding, the profiles have positive gradient moment, and $-\Delta w\le(4\pi/\alpha)w^3$ for the Lieb–Oxford constant (even the classical upper bound $C\le1.68$ suffices). The derivative jumps give a nonpositive singular contribution to $-\Delta w$.

Writing $a=1/1.01$, $b=1.01$, each normalized profile lies in $[a,b]$. The right side of the radial lower bound is at most $b^3\int (1/|z|-\alpha a)_+dz=2\pi b^3/(3(\alpha a)^2)<.61$, whereas $\alpha u(y)>1.90$ since $C\ge U>1.44$ by the [BCC comparison](BCCTranslations.md) and the [periodic bound](PeriodicOptimizers.md). These are only candidate density profiles. The example gives no maximizing law or verification of the full conditional discrepancy bound.
