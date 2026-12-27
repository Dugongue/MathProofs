# Rigidity of Bravais translation limits in the Lieb–Oxford problem

Let $C=C_{\rm LO}$ and $U=-e_{\rm UEG}$. Consider a periodic point pattern with finitely many distinct sites per period cell, randomized only by a common translation. The shift distribution need not be uniform. Use the mean-zero periodic Coulomb kernel and regular self convention of [Periodic optimizers](PeriodicOptimizers.md).

**Theorem.** If such a law attains $C$ and the pattern is a Bravais lattice of any shape, then its intensity is constant and $C=U$. More generally for a fixed periodic pattern, the conclusion holds if the cube root of its intensity has no nonzero Fourier frequencies of length below $0.8$ in cycles per length after scaling to mean density one.

Consequently if, with positive probability in the joint limit of [Expanding windows](ExpandingWindows.md), the conditional point process given the profile consists of translates of one Bravais lattice, then $C=U$. The lattice may depend on the profile. This informal argument does not force a lattice structure.

## Stationarity of the translation law

Use a period lattice $\Gamma$ of cell volume $V$ with $V$ sites per cell after scaling. Write $\langle\cdot\rangle$ for cell average, $f=u^3$ for the intensity, $v=G_\Gamma*f$ and $\alpha=4C/3$. Thus $\langle u^3\rangle=1$. Let $J$ be minus the periodic point energy of the pattern per volume, including the regular self term.

The contact argument of [Periodic optimizers](PeriodicOptimizers.md) applies on any fixed flat torus because the upper bound $C$ holds there. The proof of [insertion at a zero](ConnectedSupport.md) also applies using the covers $k\Gamma$, since their gain ratios cannot exceed $C$. Thus $u$ is Lipschitz and strictly positive. The contact barriers have locally uniformly bounded lower Hessians by separation and Poisson regularity, so $u$ is semiconvex as in [Row Hessians](RowHessians.md).

At almost every selected point the gradient of $v-\alpha u$ equals the force gradient from the other sites. Since all configurations are translates, this gradient takes values in a finite set almost everywhere by positive intensity. The function $v-\alpha u$ is semiconcave. Its absolutely continuous Hessian is zero almost everywhere. Indeed at points of approximate differentiability of the gradient that are density points of one of the finitely many level sets, its approximate derivative is zero. These derivatives give the absolutely continuous part of the distributional Hessian by the BV differentiation theorem. Its singular Hessian is negative semidefinite. Since the integral of the Laplacian on a torus is zero, the singular part vanishes too. Thus $v-\alpha u$ is constant, and

$$
-\Delta u=(4\pi/\alpha)(u^3-1). \tag{1}
$$

For a Bravais lattice the force gradient is already zero by inversion symmetry.

In fact $J=U$. Global uniform translation gives $J\le U$ by the periodic uniform bound. Repeat the law on the large cover $k\Gamma$, preserving its ratio. First variation of gain minus $C$ times denominator towards any equal-count bounded-density competitor has zero contribution from the density terms, since $v-\alpha u$ remains constant on the cover and total mass is fixed. Thus no competitor has larger negative point energy per volume.

To approach $U$ from below, pack the enlarged parallelepiped with whole cubes from a grid of fixed integer side $L$, and in each use independent near-optimal unit-density canonical cube trials. On the leftover volume use the corresponding integer count of independent uniform points, omitting the filler at zero volume. The total intensity is one. Cross contributions cancel by independence, so gains add. On each cube the periodic gain approaches its Euclidean gain as $k\to\infty$ because the regular correction on bounded separations is $O_L(1/k)$. The filler gain is at least minus its count times $|b_\Gamma|/(2k)$ by positivity of periodic Hartree energy. The leftover fraction vanishes. Let $k$ and then $L$ tend to infinity and use [Lewin, Lieb and Seiringer, Theorem 2.6](https://arxiv.org/pdf/1705.10676). This proves $J\ge U$.

## Two moment constraints

Write $m=\langle u\rangle$, $t=\langle u^2\rangle$ and $F=\langle u^4\rangle$. Assume $u$ is nonconstant, so $0<m<1$, $t<1$. Since $v=\alpha(u-m)$, attainment gives $CF=J+\alpha(F-m)/2$. With Fourier coefficients normalized by cell average and $q\in\Gamma^*$ in cycles per length, (1) gives

$$
F+2m=3J/C\le3,\qquad
\sum_{q\ne0}|q|^2|u_q|^2
=\frac{F-m}{\pi\alpha}\le .498(1-m).
$$

Here $\alpha>1.92$ by $C\ge U>1.44$ from the [BCC calculation](BCCTranslations.md). Cauchy–Schwarz applied to the covariance of $u$ and $u^2$ gives $(1-mt)^2\le(t-m^2)(F-t^2)$. Substituting $F\le3-2m$ yields

$$
P(t,m)=t^3-3t+1+(3-2m)m^2\le0.
$$

Since $P(m,m)=(1-m)^3>0$ and $P$ decreases in its first variable below one on the positive axis, we have $t>m$.

## Fourier estimates from the point energy

Let $S_q=V^{-1}\sum_j e^{-2\pi i q\cdot x_j}$ for the motif positions $x_j$. Averaging translations gives $|f_q|\le|S_q|$. For any $a>0$, splitting the periodic heat representation of $G_\Gamma$ at time $a/(4\pi^2)$ gives

$$
\sum_{q\ne0}\frac{|S_q|^2 e^{-a|q|^2}}{\pi |q|^2}
\le 2\sqrt{\pi/a}+a/\pi-2J. \tag{2}
$$

Indeed the short-time Gaussian image terms off the central self are nonnegative. The regularized central self contributes $-2\sqrt{\pi/a}$ and the subtracted background contributes $-a/\pi$ to twice the energy per volume. The remaining Fourier term is the left side. Here both the site density and the mean intensity are one.

In the Bravais case use its primitive period, so $|S_q|=1$. At $a=\pi$ the right side is below $.12$, whereas a pair of opposite frequencies of length at most $.8$ would contribute at least $2e^{-.64\pi}/(.64\pi)>.13$. Thus in both cases of the theorem any nonzero frequency of $u$ has squared length at least $.64$.

Apply (2) at $a=2.1$, for which the right side is below $.235$. For $q\ne0$ we have $u_q=f_q/(\pi\alpha |q|^2)$. For $.64\le s\le1.96$,

$$
(1-s/1.96)e^{2.1s}/s<4.1 .
$$

This follows by differentiation, checking the left endpoint and the larger root of $s(1.96-s)=1.96/2.1$, which lies between $1.144$ and $1.145$. Numerical inequalities here can be checked with $3.14159<\pi<3.14160$ and the exponential series through order 30 with tail bounded by twice the first omitted term for arguments in $[0,5]$.

Split $t-m^2=\sum_{q\ne0}|u_q|^2$ into weights $s/1.96$ and $1-s/1.96$, dropping negative terms in the latter. Then

$$
t-m^2\le .498(1-m)/1.96+\frac{4.1\cdot.235}{\pi\alpha^2}
< .255(1-m)+.084.
$$

Separately the minimum squared length gives $t-m^2\le .498(1-m)/.64<.779(1-m)$, contradicting $t>m$ if $m\ge .8$.

For $0\le m\le .8$ put $T=m^2+.255(1-m)+.084<1$. In this range $P(T,m)>0$. Indeed set $m=.8y/(1+y)$ and multiply by $10^9(1+y)^6$. The coefficients in ascending order are

$$
21958219,\ 673417662,\ 3300686817,\ 5609686324,\
3926207325,\ 740088750,\ 36484375 .
$$

All are positive, including the leading coefficient for the endpoint $m=.8$. Since $t\le T$, this contradicts $P(t,m)\le0$. Hence $u=1$ and $C=J=U$.

For a conditional law supported on translates of a single lattice, its conditional intensity is periodic under that lattice, and all rows have the same period. The common-period assertion of [Expanding windows](ExpandingWindows.md) gives precisely the attainment used above after scaling. In particular a strict gap would exclude this type of conditional law almost surely.

The frequency-restricted assertion also holds for finite mixtures of translated motifs with the same period and count. Use the expected point gain for $J$. There are still only finitely many possible force vectors, and $|f_q|^2\le\mathbb E|S_q|^2$ allows the averaged inequality (2). The Bravais shortest-frequency deduction itself used a single lattice.

## A restriction independent of the shortest frequency

For any such attaining translated pattern or finite mixture, before imposing any frequency restriction, we also have

$$
\sum_{q\ne0}|u_q|^2 q\otimes q=\frac{F-m}{3\pi\alpha}I_3.
$$

Indeed deform the periods, points and shift law simultaneously by $A_s=\exp(sB)$ for a real symmetric traceless matrix $B$. This preserves volume and the denominator. The uniform shift of the pattern has gain per volume $J=U$, so its point gain is stationary under this deformation by the uniform bound for every lattice. The actual law attains $C$, so its gain is stationary too. Point energy is differentiable by the heat splitting used for (2), with the Gaussian sums and their derivatives converging uniformly near the identity. Subtracting the derivatives leaves just

$$
0=\left.\frac{d}{ds}\right|_{s=0}
\sum_{q\ne0}\frac{|f_q|^2}{2\pi|A_s^{-T}q|^2}
=\pi\alpha^2\sum_{q\ne0}|u_q|^2q^\top Bq .
$$

The Hartree derivative is dominated by a constant times the original summable series. Taking the trace of the resulting scalar tensor gives the identity. If all frequencies of $u$ lie in a proper linear subspace, the tensor has deficient rank and must vanish. Thus any profile varying in at most two directions in this class forces $C=U$, even with arbitrarily long periods. This argument allows a genuinely three-dimensional isotropic distribution of low frequencies.
