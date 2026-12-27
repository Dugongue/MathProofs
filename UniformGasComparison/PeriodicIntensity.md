# Periodic microscopic intensities without periodic configurations

Take a profile in the common full-measure set of [Expanding windows](ExpandingWindows.md), [Conditional insertion](ConditionalInsertion.md), [Gradient moments](GradientMoments.md) and [Limiting fields](LimitingFields.md). Suppose its intensity is periodic under a lattice $\Gamma$. We impose **no periodicity on the rows** of the conditional point process. Rescale space and the intensity together to obtain mean density one. The window limit and force identity are invariant under this rescaling, with the potential scaled like the cube root of density, up to an additive constant.

Write $C=C_{\rm LO}$, $U=-e_{\rm UEG}$, $\alpha=4C/3$, $f=u^3$, $v=G_\Gamma*f$, $F=\langle u^4\rangle$, where $\langle\cdot\rangle$ denotes period average. Thus $\langle f\rangle=1$. The period volume need not be integral. The Coulomb kernel and self term follow [Periodic optimizers](PeriodicOptimizers.md). Put

$$
D=\tfrac12\langle fv\rangle
=\sum_{q\in\Gamma^*\setminus\{0\}}\frac{|f_q|^2}{2\pi |q|^2},
\qquad J=CF-D,
$$

with Fourier coefficients normalized by period average and frequencies in cycles per length.

We prove two bounds for any such intensity. For $0\le t\le1$ and $a>0$,

$$
\boxed{C\langle((1-t)f+t)^{4/3}\rangle
\ge (1-t)CF+tU-t(1-t)D,\qquad J\le U,} \tag{1}
$$

$$
\boxed{\sum_{q\in\Gamma^*\setminus\{0\}}
\frac{|f_q|^2e^{-a|q|^2}}{\pi |q|^2}
\le 2\sqrt{\pi/a}+a/\pi-2J.} \tag{2}
$$

If $v-\alpha u$ is constant we also obtain $J=U$ and the isotropy identity

$$
\boxed{\langle\nabla u\otimes\nabla u\rangle
=\tfrac13\langle|\nabla u|^2\rangle I_3.} \tag{3}
$$

In that case a nonzero Fourier frequency gap of $0.8$ for $u$ suffices for $u=1$ and $C=U$. In particular any nonconstant profile in that case must depend on all three spatial directions. This informal note gives a sufficient force condition for constancy of $v-\alpha u$ below.

## Fixed-count approximations on covers

We first realize $J$ as a limit of negative point energies per volume, including the regular self terms. Let $Q$ be a centered fundamental parallelepiped. As in the periodic-intensity argument of [Expanding windows](ExpandingWindows.md), choose polytopes between $(1-\delta)Q$ and $Q$ satisfying the window limit. Dilate by $n=2^j$, use the restricted conditional law inside and independently fill the remainder at intensity $f$ with nonnegative gain and bounded count. For $\delta\downarrow0$ and sufficiently large successive $j$, the free-space gain per volume of $nQ$ tends to $CF$. Indeed the inner part alone gives this lower limit by periodic averaging, and the universal random-count bound gives the upper limit. The total count on each fixed box is bounded by local separation and the filler construction.

Approximate the positive count probabilities by positive rationals summing to one, retaining the conditional laws. At each fixed $n$ all conditional intensities are bounded since their mixture is $f$, and all pair expectations are finite. The resulting density $f_n$ converges uniformly in essential supremum to $f$ on this box as the probability error goes to zero. Treat $f_n$ as periodic under $n\Gamma$. Choose the errors sufficiently small at each $n$ that the density error, free-space gain error per volume and periodic Hartree error per volume are each at most $1/n$. This is possible by continuity for each fixed box. The periodic Hartree form of $f$ per volume is exactly $D$ on every such cover.

Take $k^3$ copies on the torus of lattice $kn\Gamma$, with $k$ divisible by all denominators. Permute the prescribed count types uniformly and sample independently conditional on types. This fixes the total count and repeats the mean density $f_n$. By the sampling-without-replacement formula in [Expanding windows](ExpandingWindows.md), the pair cost increases over independent sampling by at most $O_n(1)$ in total. For independent copies the gain is additive, and each copy's periodic gain tends to its free-space gain as $k\to\infty$ at fixed $n$, including the vanishing self correction. The fixed-count gain is also bounded above by $C$ times the integrated density power. Taking sufficiently large successive $k$ gives a sequence with mean densities $r_n\to1$, gain per volume tending to $CF$, and negative point energy per volume $J_n\to J$. We can enlarge $k$ as needed below.

Uniform translation on each cover gives $J_n\le U r_n^{4/3}$. On the same covers choose equal-count laws of uniform intensity $r_n$ with gain per volume tending to $U$. Indeed dilate to mean one, and use the large cube trials and boundary filler of [Bravais rigidity](BravaisRigidity.md), taking $k$ sufficiently large at each stage. Mix the approximating law with this uniform trial with respective probabilities $1-t,t$. Its point energy is linear in the weights, while the mean-zero Hartree term is multiplied by $(1-t)^2$. Apply the periodic universal bound and pass to the limit to get (1).

## Heat splitting under strain

Fix a real symmetric trace-free matrix $A$, let $L_s=\exp(sA)$, and deform both the lattice and all points by $L_s$. Its determinant is one. For a cover of volume $V_n$ and period lattice $\Lambda_n=kn\Gamma$, define

$$
S_q=V_n^{-1}\sum_i e^{-2\pi\mathrm i q\cdot X_i},
\qquad q\in\Lambda_n^*.
$$

These amplitudes are unchanged at the corresponding deformed frequencies $L_s^{-\top}q$. Let $J_n(s)$ denote the negative expected point energy per volume after strain, so $J_n(0)=J_n$. Splitting the periodic heat kernel at time $a/(4\pi^2)$ gives

$$
-2J_n(s)=P_n(a,s)+B_n(a,s)-2r_n\sqrt{\pi/a}-r_n^2a/\pi,
$$

$$
P_n(a,s)=V_n^{-1}\mathbb E\sum_{i,j}\sum_{\gamma\in\Lambda_n}'
d_a(|L_s(X_i-X_j+\gamma)|),\qquad
d_a(r)=\frac{2}{\sqrt\pi}\int_{\pi/\sqrt a}^{\infty}e^{-z^2r^2}\,dz ,
$$

$$
B_n(a,s)=\sum_{q\in\Lambda_n^*\setminus\{0\}}\mathbb E|S_q|^2
\frac{e^{-a|L_s^{-\top}q|^2}}{\pi|L_s^{-\top}q|^2}.
$$

The prime excludes only $i=j,\gamma=0$, and $i,j$ run over all ordered particle labels. Indeed integrating the Euclidean heat kernel times $4\pi$ up to the splitting time gives $d_a$. Its central regular part is $-2\sqrt{\pi/a}$ and the subtracted constant background contributes $-r_n^2 a/\pi$. The remaining heat integral gives the reciprocal sum. At $s=0$ discard the nonnegative direct term and keep the reciprocal frequencies in $\Gamma^*$. Jensen gives $\mathbb E|S_q|^2\ge |\mathbb E S_q|^2$ and the latter converges to $|f_q|^2$ for each such frequency. Fatou proves (2).

For each fixed $A,a$, the second derivatives of $J_n(s)$ are uniformly bounded near zero. To see this take $|s|$ small enough that both squared length multipliers lie in $[1/2,2]$. Their first two derivatives are bounded in terms of $A$. Up to order two the derivatives of the direct Gaussian integrand are bounded by a constant times

$$
(1+z^4r^4)e^{-z^2r^2/2}\le c e^{-z^2r^2/4},
$$

where $r$ is the unstrained length. Integration and the change $z\mapsto z/2$ bound them after integration by $c d_{4a}(r)$. Likewise the reciprocal derivatives are bounded by $c e^{-a|q|^2/4}/(\pi |q|^2)$. Thus the dominating sums are controlled by $P_n(4a,0)$ and $B_n(a/4,0)$. Each is uniformly bounded by the unstrained splitting at its own cutoff, since the other sum is nonnegative and $J_n,r_n$ are bounded. This justifies differentiation through sums and expectation and gives the uniform bound.

## Stationarity and the isotropic tensor

Suppose $v-\alpha u$ is constant. Write $m=\langle u\rangle$. Then $v=\alpha(u-m)$ and $D=\alpha(F-m)/2$. Taking the right derivative at zero in (1) gives $D\ge U+CF/3-\alpha m$. Hence $J=C(F+2m)/3\ge U$, proving $J=U$.

For every small $s$, uniform translation after strain gives $J_n(s)\le U r_n^{4/3}$. Since $J_n(0)\to U$, the uniform second derivative bound gives $J_n'(0)\to0$ by testing both signs of a fixed small increment and then sending it to zero. In particular $\liminf_n J_n(s)\ge U-c_A s^2$.

The strained Hartree term per volume converges for fixed $s$ to

$$
D(s)=\sum_{q\in\Gamma^*\setminus\{0\}}\frac{|f_q|^2}{2\pi|L_s^{-\top}q|^2}.
$$

For clarity, in choosing $f_n$ above one may also require the periodic Hartree norm squared per volume of $f_n-f$ to be at most $1/n$, by the same fixed-box continuity. The bounded length multipliers preserve this smallness after strain, so Cauchy–Schwarz gives the claimed convergence. The integrated density power per volume is unchanged by strain. Consequently the strained universal bound implies $D(s)\le CF-U+c_A s^2=D(0)+c_A s^2$. Differentiating the absolutely convergent series at zero gives

$$
0=D'(0)=\frac1\pi\sum_{q\ne0}\frac{|f_q|^2 q^\top A q}{|q|^4}.
$$

Since this holds for every symmetric trace-free $A$, the matrix with summands $|f_q|^2 q\otimes q/|q|^4$ sums to a scalar matrix. For $q\ne0$ we have $f_q=\pi\alpha |q|^2u_q$, so Parseval gives (3).

Furthermore $-\Delta u=(4\pi/\alpha)(u^3-1)$, $F+2m=3U/C\le3$, and (2) holds with $J=U>1.44$. These are precisely the moment and Fourier inputs of [Bravais rigidity](BravaisRigidity.md), where the point amplitudes enter only as an upper estimate for the squared density amplitudes. Using (2) directly in that argument gives $u=1$ if every nonzero frequency of $u$ has length at least $0.8$. Then $D=0$ and $C=U$.

## A sufficient condition on the local forces

Let $\Phi$ be the configuration field of [Limiting fields](LimitingFields.md), with $W(x)=1/|x|$. The field $\Psi=\Phi+v$ satisfies $-\Delta\Psi=4\pi(\xi-1)$ in distributions, where $1$ denotes Lebesgue density one. Almost surely the regular gradient at every atom $x$ satisfies

$$
\nabla(\Psi-W(\cdot-x))(x)=\nabla(v-\alpha u)(x).
$$

Suppose for each coordinate there is a fixed Lebesgue-null Borel set containing that component of the regular gradient at all atoms almost surely under the conditional law. Conditional intensity $u^3dx$ and strict positivity give the same coordinate restriction on $\nabla(v-\alpha u)$ almost everywhere in space.

The function $v-\alpha u$ is locally semiconcave by local semiconvexity of $u$ and Poisson regularity for $v$. Each gradient component is locally of bounded variation. Its absolutely continuous derivative vanishes almost everywhere because it takes values in a null set. Indeed apply the BV coarea formula to the set of approximate continuity points with precise value in that null set. The perimeter measure of a superlevel set there can charge only points with precise value equal to the level, so integration over levels gives zero. This set has full Lebesgue measure. The singular Hessian is negative semidefinite by semiconcavity. The periodic Laplacian integrates to zero, so the singular Hessian also vanishes. Thus $v-\alpha u$ is constant, as required above.

This condition allows singular distributions of the force components. The argument leaves open periodic profiles with more general forces, the low frequencies in the stationary case, and profiles without a period lattice.
