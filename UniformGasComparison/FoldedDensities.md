# A uniform gas bound from the folded density alone

Use $G_\Gamma$ for the mean-zero Coulomb kernel of a period lattice $\Gamma$ of covolume $V$, $D_\Gamma$ for its Hartree form with factor $1/2$, and $U=-e_{\rm UEG}$. For any compactly supported Euclidean law of $N$ points with summed density $\rho\in L^{4/3}$ and gain $H$, put $\rho_\Gamma=\sum_{\gamma\in\Gamma}\rho(\cdot+\gamma)$. We prove

$$
\boxed{H\le U N^{4/3}V^{-1/3}+D_\Gamma(\rho_\Gamma).} \tag{1}
$$

No assumption on correlations, overlaps among translates or cell occupancy is needed for (1).

On the torus of periods $m\Gamma$ place independent translated copies of the law, one per coset of $\Gamma/m\Gamma$, reducing positions modulo $m\Gamma$. Independence cancels all cross contributions in the periodic gain. Each copy has gain tending to $H$ as $m\to\infty$, since on bounded separations the regular kernel correction and the regular self term are $O_\Gamma(1/m)$. The total density is the lift of $\rho_\Gamma$. Its periodic Hartree energy is $m^3D_\Gamma(\rho_\Gamma)$ by summing the larger kernel over cosets, which recovers $G_\Gamma$ by the mean and Laplacian. Apply (1) of [Periodic optimizers](PeriodicOptimizers.md), divide by $m^3$ and pass to the limit.

## A microscopic BCC period

Let $\Lambda$ be a scaled body-centered cubic lattice with primitive volume $v$, and $\Gamma\subseteq\Lambda$ a sublattice of finite index $k$. Suppose the folded density is $\Lambda$-periodic. Put $s=N/k$ (mean mass per primitive cell), $F_\Gamma=\int_{\mathbb R^3/\Gamma}\rho_\Gamma^{4/3}$ and $F_0=N^{4/3}/V^{1/3}$. Then

$$
H\le UF_0+1.44s^{2/3}(F_\Gamma-F_0). \tag{2}
$$

The same bound holds for every periodic $N$-point law on the $\Gamma$ torus with $\Lambda$-periodic density, now using periodic gain. Indeed its starting inequality is already (1) of [Periodic optimizers](PeriodicOptimizers.md). The Hartree term is $k$ times the primitive-cell energy. Rescale one primitive cell to volume one and divide the mass by $s$, obtaining a probability density $f$. The Hartree term becomes $ks^2v^{-1/3}D_{\Lambda_1}(f)$, while $F_\Gamma-F_0=ks^{4/3}v^{-1/3}(\int f^{4/3}-1)$. The [primitive-cell inequality](BCCTranslations.md) proves (2).

In particular $U\ge C_*>1.44$ by applying the uniform periodic bound to the uniformly shifted BCC crystal. For $s\le1$ we get a strict improvement over $UF_\Gamma$ whenever the folded density is nonconstant. In Euclidean space, if the $\Gamma$ translates of the density have disjoint supports up to null sets, $F_\Gamma=\int\rho^{4/3}$ and this gives the desired sharp comparison. Without disjointness, writing $F=\int\rho^{4/3}$, the same conclusion holds whenever

$$
1.44s^{2/3}(F_\Gamma-F)\le (U-1.44s^{2/3})(F-F_0).
$$

This informal result imposes periodicity only on the folded intensity. It permits arbitrary joint laws within that class. It gives no construction of a suitable lattice for a general intensity.
