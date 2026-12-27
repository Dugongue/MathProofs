# A frequency test using the phase of each configuration

Put $C=C_{\rm LO}$, $U=-e_{\rm UEG}$, $\alpha=4C/3$, $k_*^2=12\pi/\alpha$. Frequencies in this note are in radians per length. Consider fixed-count laws on any sequence of flat three-dimensional tori at mean density one. Use the periodic self correction of [Periodic optimizers](PeriodicOptimizers.md). Suppose the **negative expected point energy per volume** tends to $U$. The original intensity need not be constant. For nonzero reciprocal vectors $k_j$ put
$$
a_j=\mathbb E\left|\frac1{N_j}\sum_{\ell=1}^{N_j}e^{-i k_j\cdot X_\ell}\right| .
$$
Take a subsequence with $a_j\to a$, $|k_j|^2/k_*^2\to s\in(0,\infty)$. There is an absolute $t_0\in(0,1)$ such that for $0<t\le \min(a,t_0)$,
$$
\boxed{C-U\ \ge\ \frac{\alpha t^2}{12}(s^{-1}-1)(1+2t^2/9)+\frac{\alpha t^4}{576}.} \tag{1}
$$
In particular if $C=U$ and $a>0$ then $s>1$, with
$$
1-s^{-1}\ge\frac{t^2}{48(1+2t^2/9)} .
$$
The strict conclusion at $s=1$ comes from straining the period lattice. The conditional statement with $C=U$ will be useful even in a proof that does not initially assume equality. This informal test controls a single Fourier amplitude, including random phases.

## Selecting a phase before deforming the lattice

For a sampled row let $z$ be its complex empirical coefficient at $k_j$. Translate the entire row by a random $y$ with density relative to Haar probability
$$
1+\tau\operatorname{Re}\!\left(\frac{\bar z}{|z|}e^{i k_j\cdot y}\right),\qquad 0\le\tau\le1,
$$
using uniform translation if $z=0$. Since the conditional expected multiplier $e^{-ik_j\cdot y}$ is $\tau\bar z/(2|z|)$, the resulting intensity is $1+\tau a_j\cos(k_j\cdot x)$, with no other nonconstant modes. This uses character orthogonality even for nonprimitive frequencies. Point energy is unchanged. For prescribed $0<t\le a$ choose $\tau=t/a$.

Rotate coordinates to fix the unit direction $n=k_j/|k_j|$. On the five-dimensional space of real symmetric trace-free matrices define $J_j(B)$ to be the negative point energy per volume after applying $\exp B$ to points and periods. The phase choice leaves this function unchanged. The heat splitting and curvature calculation of [the strain test](MatrixForces.md) apply to these laws, as they require only bounded unstrained point energies and bounded mean density. Explicitly, the positive direct and reciprocal sums at each fixed heat cutoff are bounded by the two self and background corrections minus twice the unstrained negative point energy. Differentiation through order three near zero is bounded using the two adjusted cutoffs in that proof. Thus on a fixed smaller ball, after extraction $J_j\to J$ in $C^2$, with a universal Lipschitz bound on the limiting second derivative. Discarding finitely many indices ensures $|J_j(0)-U|\le1$ for this bound.

Uniform translation and the periodic uniform comparison give $J(B)\le U=J(0)$. The negative Hessian at zero is positive semidefinite of trace $4U/3$ by the radial trace identity there. For $B_0=nn^\top-I/3$ its value on $B_0$ is thus at most $(4U/3)(2/3)$. Consequently
$$
J(r B_0)\ge U-\frac{\alpha}{3}r^2-O(|r|^3),
$$
with universal remainder. This estimate uses $U\le C$.

## The fourth-order gain

For strain $r B_0$ the squared frequency is multiplied by $e^{-4r/3}$. The Hartree energy per volume of the cosine in the limit is $\pi t^2 e^{4r/3}/(s k_*^2)$. The periodic comparison therefore gives
$$
C\int_0^{2\pi}(1+t\cos\theta)^{4/3}\frac{d\theta}{2\pi}
\ge J(r B_0)+\frac{\alpha t^2}{12s}e^{4r/3}.
$$
The left side is $C+\alpha t^2/12+5\alpha t^4/864+O(t^6)$ by the second and fourth cosine moments. Take $r=t^2/6$ and bound the exponential below by $1+2t^2/9$. Subtract the linear-in-$t^2$ terms at $s=1$. The remaining fourth-order coefficient on the lower-bound side at $s=1$ is
$$
\alpha\left(\frac1{54}-\frac1{108}-\frac5{864}\right)=\frac{\alpha}{288}.
$$
The uniform $O(t^6)$ error absorbs at most half this for sufficiently small absolute $t_0$, proving (1).

## Application to periodic profiles

For a mean-one periodic microscopic intensity $f=u^3$ in [Periodic intensity](PeriodicIntensity.md) satisfying $v-\alpha u$ constant, that note supplies approximating fixed-count cover laws with negative point energies per volume tending to $U$. Dilating by the cube root of their mean density makes the mean one, with scale factor tending to one. Each fixed original nonzero frequency persists on the covers with the corresponding rescaling. The expected empirical coefficient tends to $f_k$ by uniform density approximation and division by the mean. Therefore $a\ge |f_k|$ along any convergent subsequence. For $C=U$ this proves
$$
\frac{|k|^2}{k_*^2}-1\ge
\frac{\min(|f_k|,t_0)^2}{48(1+2t_0^2/9)}
\qquad(f_k\ne0,\ k\ne0).
$$
In this formula the left side is at least $1-k_*^2/|k|^2$ by elementary algebra. The force equation gives $f_k=3(|k|^2/k_*^2)u_k$. Thus all nonconstant active modes lie strictly above the linearized frequency in the equality case. For $C>U$ the positive gap on the left of (1) permits smaller frequencies.
