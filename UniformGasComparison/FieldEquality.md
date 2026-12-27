# Equality of field energy and the uniform gas comparison

Let $C=C_{\rm LO}$, $U=-e_{\rm UEG}$ and $\alpha=4C/3$. Consider a bounded positive profile $u$ of [Expanding windows](ExpandingWindows.md) with its conditional particle law. Neither the density nor the configurations need have periods. Write $\rho=u^3$ and suppose there is a bounded vector field $A$ with

$$
-\operatorname{div} A=\rho-m,\qquad m>0 .
$$

Write $\mathop{\mathrm{avg}}$ for volume averages over centered cubes of side $R=2^j$. Pass to any subsequence on which the averages of $u,u^4,A\otimes A$ converge, writing brackets for the resulting averages. The mean of $\rho$ tends to $m$ by integration against smoothed cube indicators. Put

$$
F=\langle u^4\rangle,\quad D=2\pi\langle |A|^2\rangle,\quad
G=Um^{4/3}+D-CF .
$$

We prove the following informal results.

* $0\le G\le 2D-\alpha(F-m\langle u\rangle)$.
* If $G=0$, then $\langle A\otimes A\rangle$ is scalar. For curl-free $A$ we also have vanishing mean absolute force imbalance,
$$
\lim_R \mathop{\mathrm{avg}}_{Q_R}\rho\,|4\pi A-\alpha\nabla u|=0 .
$$
* If $-\alpha\Delta u=4\pi(u^3-m)$, the choice $A=\alpha\nabla u/(4\pi)$ gives $G=0$. Almost surely in the original profile law, a bounded solution of this equation invariant along even one fixed direction must be constant. The direction and $m$ may depend on the profile.

In particular for a periodic intensity of mean one, with $v$ its periodic Coulomb potential, taking $A=\nabla v/(4\pi)$ proves that $J=U$ in [Periodic intensity](PeriodicIntensity.md) **if and only if** $v-\alpha u$ is constant. The implication from equality of the energies to the force equation requires no prior restriction on force distributions.

## Cubes with two sharp comparisons

Use the filling construction in [Frequency gap](FrequencyGap.md), starting at the section on filling the boundary. It only uses boundedness and the divergence equation for $A$. Explicitly, inside $Q_R$ restrict the conditional law to $RP$ with $(1-\delta)Q_1\subset P\subset (1-\delta/2)Q_1$ satisfying the window theorem. Fill independently to density

$$
\sigma_R=m+b-\operatorname{div} A_R,\qquad A_R=\zeta_R A,
$$

with $0\le\zeta_R\le1$ equal to one on the inner window, compactly supported in the cube and $|\nabla\zeta_R|\le c/(\delta R)$. For fixed $b,\delta>0$ the added density is nonnegative for large $R$, and the filling has nonnegative gain and bounded count for each cube. By a diagonal choice send $\delta,b$ slowly to zero, so that $\sigma_R$ stays uniformly bounded, its average $m_R=m+b$ tends to $m$, and

$$
\mathop{\mathrm{avg}}_{Q_R}(|\sigma_R-\rho|+|A_R-A|)\to0,\qquad
H_R(0)\to CF .
$$

Here $H_R(0)$ denotes the Euclidean gain per original cube volume. The last limit uses the window lower bound with an omitted fraction $O(\delta)$ and the universal upper bound $C\mathop{\mathrm{avg}}\sigma_R^{4/3}$. For each fixed shape the window limit holds along the given subsequence.

The [Neumann comparison](DensityBounds.md) gives $G\ge0$. We will use the same bound on any parallelepiped with a field supported away from the boundary, with energy $2\pi$ times its squared norm. Indeed [Folded densities](FoldedDensities.md) and the bounded random-count extension in [Expanding windows](ExpandingWindows.md) apply on its period lattice. The periodic Hartree energy is bounded by this field energy by orthogonal projection onto gradients.

Mix the cube law with probability $t$ of using a uniform trial at density $m_R$ with gain per volume tending to $Um^{4/3}$. Such trials follow by scaling the uniform cube limit of [Lewin, Lieb and Seiringer](https://arxiv.org/pdf/1705.10676), using the grand-canonical version and bounded-count approximation, or by taking a canonical trial on the cube with count $\lfloor m_R R^3\rfloor$ and adding an independent Bernoulli point for the remainder. Mixing costs $t(1-t)$ times the free-space Hartree energy of the intensity difference, bounded per volume by $2\pi\mathop{\mathrm{avg}} |A_R|^2$ by zero extension. Thus

$$
C\langle ((1-t)\rho+tm)^{4/3}\rangle
\ge (1-t)CF+tUm^{4/3}-t(1-t)D .
$$

One may pass to a further subsequence for the bracket, using compactness of the value distributions. Differentiating at zero gives the upper bound on $G$. In the displayed Poisson equation case uniform local regularity gives bounded gradient, and testing by $u$ with boundary cutoffs of thickness one gives $2D=\alpha(F-m\langle u\rangle)$. Hence $G=0$.

## Harmonicity in a deformation parameter

For scalar Lipschitz $h_R$ with Lipschitz constant at most $L$ send every particle by $T_z(x)=x+z h_R(x)$, $z\in\mathbb R^3$, $|z|L<1/2$. The new gain $H_R(z)$ per original volume is harmonic in $z$. For every distinct pair its inverse distance is harmonic there by the scalar form of the displacement. The original inverse distance times two dominates the deformed one, allowing the mean-value identity to pass under both integrals.

Write $j_z=1+z\cdot\nabla h_R$. The universal upper bound is

$$
H_R(z)\le C\mathop{\mathrm{avg}}_{Q_R}\sigma_R^{4/3} j_z^{-1/3}=:B_R(z).
$$

Consequently $H_R$ has uniformly bounded second derivatives on a smaller fixed ball. Indeed a fixed upper bound minus $H_R$ is positive harmonic with bounded central value, so the interior estimates apply. Also $B_R$ has uniformly bounded second derivatives. Since $B_R(0)-H_R(0)\to0$, testing both signs of each small displacement yields $\nabla H_R(0)-\nabla B_R(0)\to0$. This holds for every such sequence of scalar functions. If $G=0$, the same conclusion holds for any other upper bound touching asymptotically at zero and having uniformly bounded second derivatives.

First take $h_R=e\cdot x$ for a unit vector $e$ and $L_z=I+z\otimes e$. The image is a parallelepiped. The transformed field $L_z A_R/\det L_z$ evaluated at $L_z x$ has negative divergence equal to the new density minus its new mean by change of variables. Thus a second upper bound per original volume is

$$
U m_R^{4/3}(\det L_z)^{-1/3}
+2\pi\mathop{\mathrm{avg}}_{Q_R}|L_z A_R|^2/(\det L_z).
$$

At $G=0$ this touches asymptotically. Differentiate along any vector $b$ perpendicular to $e$. Both determinant terms and $B_R$ have zero derivative in that direction. We obtain $\langle(b\cdot A)(e\cdot A)\rangle=0$. This proves isotropy.

## Local deformations

Now take $h_R$ uniformly bounded as well as uniformly Lipschitz and compactly supported inside the cube. Its deformation maps the cube onto itself. At $T_z x$ use the field

$$
\frac{DT_z(x)(A_R(x)+m_R z h_R(x))}{j_z(x)} .
$$

Indeed the negative divergence before transport is $\sigma_R-m_R j_z$, which after division by $j_z$ gives the desired equation. The corresponding bound is

$$
U m_R^{4/3}+2\pi\mathop{\mathrm{avg}}_{Q_R}
|DT_z(A_R+m_R z h_R)|^2/j_z .
$$

Its second derivatives are uniformly bounded. At $G=0$ the two upper bounds have asymptotically equal gradients. Replacing $A_R,\sigma_R,m_R$ by $A,\rho,m$ costs $o(1)$ by the mean errors above. Thus

$$
\mathop{\mathrm{avg}}_{Q_R}
\left[2\pi(2A\otimes A-|A|^2 I)\nabla h_R
+4\pi m A h_R+\tfrac C3 u^4\nabla h_R\right]\to0 .
$$

For curl-free $A$, the divergence of $2A\otimes A-|A|^2 I$ equals $2A\operatorname{div}A$ in distributions, by mollification and local convergence of both the fields and their divergences in $L^2$. Integration by parts leaves

$$
\mathop{\mathrm{avg}}_{Q_R}h_R\,\rho(4\pi A-\alpha\nabla u)\to0 .
$$

Each component $w$ of this vector residual is bounded and has uniformly bounded variation on all unit balls. For $u$ this uses the uniform local Lipschitz and semiconvexity estimates of [Gradient moments](GradientMoments.md), bounding the Hessian measure by its trace after adding a fixed quadratic. For $A$ apply the identity $\int|\nabla B|^2=\int(|\operatorname{div}B|^2+|\operatorname{curl}B|^2)$ to smooth mollifications localized by a unit-scale cutoff, giving uniform local $H^1$ bounds. Take $h_R$ equal to a fixed-scale mollification of $w$ times a cutoff omitting a unit boundary layer. The mean absolute mollification error is $O(\epsilon)$ at scale $\epsilon<1$ by the BV translation estimate and a unit cube covering. Letting $R$ and then $\epsilon^{-1}$ tend to infinity gives vanishing mean square of $w$, hence the force assertion.

## Stability when the field energy has slack

For curl-free $A$ the preceding proof gives the quantitative estimate

$$
\limsup_R\mathop{\mathrm{avg}}_{Q_R}\rho\,|4\pi A-\alpha\nabla u|
\le c G^{1/4}
$$

with $c$ depending only on upper bounds for $\|u\|_\infty,\|A\|_\infty$. Indeed consider first $0<G\le1$ and restrict the local tests to $\|h_R\|_\infty+\operatorname{Lip}(h_R)\le1$. The second upper bound has central gap $G+o(1)$ above the gain. Test its difference from the gain in each coordinate direction at both signs of $\sqrt G/8$. Taylor's formula and the uniform second derivative bounds give a limiting upper bound $c\sqrt G$ for the norm of the gradient difference. The first upper bound still touches asymptotically. Thus for each residual component $w$,

$$
\limsup_R\left|\mathop{\mathrm{avg}}_{Q_R} h_R w\right|\le c\sqrt G .
$$

Use as a test the convolution of $\operatorname{sign}(w)$ with an even probability mollifier of radius $\epsilon$, times the same boundary cutoff, dividing by $c/\epsilon$ to meet the test constraint. Undo the division, drop the negligible boundary layer and move the convolution onto $w$ by Fubini, with a further boundary error tending to zero. The BV estimate gives a bound $c(\epsilon+\sqrt G/\epsilon)$ on the limiting upper mean of $|w|$. Take $\epsilon=G^{1/4}$ and sum over components. For $G>1$ use boundedness of the residual directly.

## From spatial averages to the sampled origin

Suppose now that the Poisson equation holds and $u$ is invariant along some line. For any subsequence of dyadic cubes, boundedness gives a further subsequence on which all the initial averages converge. The gradient tensor has a null direction and is scalar by the preceding argument, hence vanishes in the limit. Thus $\mathop{\mathrm{avg}}_{Q_R}|\nabla u|^2\to0$ along the full dyadic sequence. The same holds along all radii by containment and nonnegativity.

To exclude profiles with variation confined to a set of vanishing volume fraction, put $M=\sup u$ and $w(y)=u(y/M)/M$. Restrict to the event under consideration with $m/M^3\ge c_0>0$. This event is invariant under rerooting. It is measurable since the equation determines $m$ by any smooth probability test, and existence of an invariant direction can be tested by compactness of the unit sphere and countably many translation identities. Give the law of $w$ on this event weight $M^4$, obtaining a measure $\mu$ which is sigma finite since $w(0)=1/M$.

The rerooting identity in [Gradient moments](GradientMoments.md) implies

$$
\int d\mu(w)\int k(w,y)\,dy
=\int d\mu(w)\int k(w(\cdot+y),-y)\,dy
$$

for every nonnegative measurable test. Indeed use the original test $M^7 k(w,Mz)$ on the event and zero elsewhere. The new supremum is $M/u(z)$ and the normalized profile is translated by $Mz$.

This measure is finite. The normalized equation has constant $m/M^3\in[c_0,1]$, the upper bound following from the mean of $u^3$. The normalized functions have uniformly bounded gradients by interior Poisson estimates since $0<w\le1$. Thus on every sufficiently large centered cube the average of $w^3$ is at least $c_0/2$ uniformly, by the equation and the boundary flux bound. In particular the fraction where $w^3\ge c_0/4$ is at least $c_0/4$. Integrate this fraction using the last identity. Its integral equals $\mu\{w(0)^3\ge c_0/4\}$, finite since $M^4$ is bounded there. This proves finiteness.

Apply the identity to the cube average of $|\nabla w|^2$. Its integral equals the integral of $|\nabla w(0)|^2$. The former tends to zero by bounded convergence and the spatial result. Hence the integral of the average on every fixed cube also vanishes. It follows that $w$ is constant almost surely on this event. Exhaust $c_0\downarrow0$ and undo normalization. A constant profile forces $C=U$ by the first two bounds with $A=0$.

The Poisson equation is an additional hypothesis in this last exclusion. The argument does not derive it for arbitrary profiles or exclude a fully three-dimensional solution with isotropic gradient tensor.
