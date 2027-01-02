# Dual volume controls metric distortion on a ball

For metrics in a specified polar form, the difference of dual volumes controls the logarithms of all principal stretches of the metric. The estimate works in every dimension $n\ge 3$ and allows an averaged scalar curvature bound. In particular it proves a case of [Stephen McCormick's Conjecture 1](https://arxiv.org/pdf/2612.12750#page=4) in higher dimensions. The examples include four-dimensional balls with triaxial homogeneous slices and arbitrary additional conformal deformation fixing the boundary.

## The comparison

Put $m=n-1$, fix $\kappa,L>0$ and write

$$
f(r)=\frac{\sinh(\kappa r)}{\kappa},\qquad
b=dr^2+f(r)^2\gamma,\qquad c=nm\kappa^2,
$$

where $\gamma$ is the unit round metric on $S^m$ and $0\le r\le L$. Thus $b$ is hyperbolic with scalar curvature $-c$. Take smooth metrics and a smooth function on the ball of the form

$$
B=dr^2+f(r)^2\gamma_r,\qquad g=e^{2w}B,\qquad
\gamma_L=\gamma,\qquad w|_{r=L}=0.
$$

Smoothness here includes extension across the pole. Assume that the volume forms agree pointwise, $dA_{\gamma_r}=dA_\gamma$, and that

$$
J=\int_0^L f^{m-2}
\left(m(m-1)|S^m|-\int_{S^m} R_{\gamma_r}\,dA_\gamma\right)dr\ \ge 0.
$$

Here $R$ denotes scalar curvature. Individual slices may exceed the round total scalar curvature. Only the displayed weighted integral enters the estimate.

Let $V_h$ be volume, $I_h$ the integral of outward mean curvature (trace convention) and $D_h=m\kappa^2 V_h-I_h$. McCormick's volume mass is $2(D_g-D_b)$. Set $V=V_b$, $z=V_g/V$ and $R_g^-=\max(0,-R_g)$.

**Theorem.** Suppose

$$
\frac{1}{V_g}\int (R_g^-)^{n/2}\,dV_g\le c^{n/2}.
$$

This holds in particular if $R_g\ge -c$. No sign condition on boundary mean curvature is needed. With $\dot\gamma_r=\partial_r\gamma_r$, define

$$
T=J+\int\left(m(n-2)|\nabla_B w|^2+
\frac14|\dot\gamma_r|_{\gamma_r}^2\right)dV_b.
$$

Then

$$
2(D_g-D_b)\ \ge\ T+m\kappa^2 V\left(2z-nz^{2/n}+n-2\right).
\tag{1}
$$

Moreover, let $A=\log(b^{-1}g)$ be the self-adjoint matrix logarithm and $\theta_n=\min(1,m(n-2)/n)$. Then

$$
T\ \ge\ J+\frac{\theta_n}{16}
\int\left(m^2\kappa^2+\frac{m(m-2)}{f^2}+\frac1{r^2}\right)
|A|_b^2\,dV_b.
\tag{2}
$$

In particular $D_g\ge D_b$ with equality exactly for $g=b$ in the given coordinates. For $n\ge 4$ the volume term on the right of (1) is at least $2m\kappa^2(\sqrt{V_g}-\sqrt{V})^2$. Thus in this class a sequence with volume mass tending to zero has both volume convergence and weighted $L^2$ convergence of the matrix logarithm in the chosen coordinates.

## The scalar curvature identity

The second fundamental form of a slice in $B$ is half the radial derivative of its metric. The volume form condition gives $\operatorname{tr}_{\gamma_r}\dot\gamma_r=0$, so its mean curvature and squared norm are

$$
H=m f'/f,\qquad |K|^2=m(f'/f)^2+\tfrac14|\dot\gamma_r|_{\gamma_r}^2.
$$

In particular $I_B=I_b$ and $dV_B=dV_b=f^m\,dr\,dA_\gamma$. Subtract the corresponding formula for $b$ from the Gaussian coordinate identity $R_B=f^{-2}R_{\gamma_r}-H^2-|K|^2-2\partial_r H$. This gives

$$
R_B+c=f^{-2}(R_{\gamma_r}-m(m-1))-\tfrac14|\dot\gamma_r|_{\gamma_r}^2.
$$

Use the conformal change laws with $\Delta=\operatorname{div}\nabla$ and outward $B$-unit normal $\nu$,

$$
e^{2w}R_g=R_B-2m\Delta_Bw-m(n-2)|\nabla_Bw|^2,\qquad
H_g|_{\partial}=H_B|_{\partial}+m\partial_\nu w.
$$

Integration yields the exact identity

$$
2(I_b-I_g)=cV+T+\int e^{2w}R_g\,dV_b.
\tag{3}
$$

Since $e^{nw}dV_b=dV_g$, Hölder's inequality bounds the last integral below by

$$
-V^{1-2/n}\left(\int (R_g^-)^{n/2}\,dV_g\right)^{2/n}
\ \ge\ -cVz^{2/n}.
$$

Adding $2m\kappa^2(V_g-V)$ proves (1). The tangent line bound for $z^{2/n}$ at $1$ makes the volume term nonnegative. For $n\ge4$, applying the tangent line bound to $x^{4/n}$ at $1$ with $x=\sqrt z$ gives the stated stronger estimate. If $D_g=D_b$, both $\nabla_Bw$ and $\dot\gamma_r$ vanish. The boundary values determine $w$ and $\gamma_r$ everywhere.

For the pointwise hypothesis $R_g\ge-c$, an alternative exact expression follows directly from (3),

$$
2(D_g-D_b)=T+\int
\left[e^{2w}(R_g+c)+m\kappa^2(2e^{nw}-ne^{2w}+n-2)\right]dV_b.
$$

The two terms inside the integral are separately nonnegative.

## Controlling all the stretches

Use a $b$-parallel orthonormal frame along each ray, taking the angular vectors to be $f^{-1}$ times a fixed $\gamma$-orthonormal frame at the angular point. In this frame $A=2w\,\mathrm{Id}+\operatorname{diag}(0,\log G)$ with $G=\gamma^{-1}\gamma_r$ of determinant one. Thus $\operatorname{tr}\log G=0$.

In an orthonormal basis diagonalizing $G$ at the point in question, the differential of the logarithm multiplies the $ij$ entry of $\dot G$ by

$$
\int_0^\infty\frac{dt}{(\lambda_i+t)(\lambda_j+t)}
\ \le\ \frac{1}{\sqrt{\lambda_i\lambda_j}},
$$

where $\lambda_i$ are the eigenvalues of $G$. Indeed differentiate the integral of $(1+t)^{-1}\mathrm{Id}-(G+t\mathrm{Id})^{-1}$ and apply Cauchy–Schwarz. Orthogonality of the trace and trace-free parts now gives

$$
|\partial_r A|^2\le 4n|\partial_r w|^2+|\dot\gamma_r|_{\gamma_r}^2,
\qquad T-J\ge\frac{\theta_n}{4}\int|\partial_r A|^2\,dV_b.
$$

For completeness the radial hyperbolic Poincaré–Hardy estimate follows by one square completion. See also the [hyperbolic inequality](https://arxiv.org/abs/1507.02550) and [its radial form](https://arxiv.org/abs/2003.01434). For any component $u$ of $A$ along a ray, put $\phi=mf'/(2f)-1/(2r)$. The boundary term $f^m\phi u^2$ vanishes at $L$ because $A(L)=0$ and at $0$ because $u$ is bounded and $m\ge2$. Integrating $f^m(u'+\phi u)^2$ gives

$$
\int_0^L f^m |u'|^2\,dr
\ge \int_0^L f^m(\phi'+m(f'/f)\phi-\phi^2)u^2\,dr
=\frac14\int_0^L f^m
\left(m^2\kappa^2+\frac{m(m-2)}{f^2}+\frac1{r^2}\right)u^2\,dr.
$$

Summing over entries and integrating over the sphere proves (2).

## Families of slices

In dimension three, $J=0$ by Gauss–Bonnet. In every dimension the path $\gamma_r$ may consist of pullbacks of the round metric by varying volume-preserving diffeomorphisms, again with $J=0$. A genuinely varying path contributes positive shear energy even though every slice is round. All families below are understood to obey the boundary and smoothness conditions above. One can always keep the paths round near the pole.

**Triaxial three-spheres.** Identify $S^3$ with $\mathrm{SU}(2)$. Any smooth path of volume-normalized left-invariant metrics satisfies the slice bound. At a fixed radius let $x,y,z$ be the squared lengths in principal directions relative to the unit round metric, so $xyz=1$. The Milnor formula in [Lauret, Proposition 2.3](https://arxiv.org/pdf/1801.04259#page=7), with $a=x^{-1/2}$, $b=y^{-1/2}$ and $c=z^{-1/2}$ in that notation, gives

$$
R_{\gamma_r}=2(4q-p^2),\qquad p=x+y+z,\qquad q=xy+yz+zx.
$$

Schur's inequality $p^3+9xyz\ge4pq$ and $p\ge3$ give $R_{\gamma_r}\le18/p\le6$. For the first inequality, order $x\ge y\ge z$ and expand the difference $p^3+9xyz-4pq$ as $(x-y)^2(x+y-z)+z(x-z)(y-z)$. No common principal axes for different radii are required.

**Berger slices in even ball dimensions.** For $m=2k+1\ge3$ decompose the unit round sphere metric along the complex Hopf fibration as $\gamma=\gamma_H+\eta^2$, with $\eta$ the unit vertical covector. Use

$$
\gamma_r=t^{-2/m}(\gamma_H+t^2\eta^2),\qquad t=t(r)>0.
$$

The volume form is unchanged. From the Ricci eigenvalues in [Bettiol, Piccione and Sire, Appendix A.1](https://arxiv.org/pdf/1806.01373#page=16), using their parameter $t^2$ before scaling, one gets

$$
R_{\gamma_r}=(m-1)t^{2/m}(m+1-t^2)\le m(m-1).
$$

The derivative has the sign of $1-t^2$. Both this family and the triaxial family may also be pulled back on each slice by varying volume-preserving diffeomorphisms. The additional factor $e^{2w}$ can depend on every coordinate.

**Changing the radial scale.** The fixed function $f$ does not require monotonicity of the physical area radius. For example consider a smooth ball metric

$$
h=ds^2+a(s)^2\widehat\gamma_s,\qquad 0<s\le S,
$$

where $a>0$, $a(s)/s$ is smooth and even near $0$ with value one, and the normalized slices satisfy $dA_{\widehat\gamma_s}=dA_\gamma$, $\widehat\gamma_S=\gamma$ and the individual total scalar curvature bound. Choose $f(L)=a(S)$ and define $r$ by

$$
\int_r^L\frac{dt}{f(t)}=\int_s^S\frac{dt}{a(t)}.
$$

Then $ds/dr=a(s)/f(r)$ and $h$ has the required form with $\gamma_r=\widehat\gamma_{s(r)}$ and $w=\log(a(s(r))/f(r))$. Near the pole each integral is minus the logarithm of its lower endpoint plus a smooth even function. Exponentiating and inverting shows that $s/r$ extends as a positive smooth even function, so the radial change is smooth and $w$ extends smoothly. At the outer boundary $w=0$. The scalar hypothesis of the theorem remains to be imposed on the resulting metric.

## Realising the scalar bound for every permitted background

Each smooth $B$ in the comparison admits a conformal factor with the prescribed boundary value and $R_g=-c$. Put $a_n=4(n-1)/(n-2)$ and $p=(n+2)/(n-2)$. For $g=u^{4/(n-2)}B$ the equation is

$$
-a_n\Delta_B u+R_Bu+cu^p=0,\qquad u|_{\partial}=1.
$$

Zero is a subsolution and a constant $M\ge1$ with $cM^{p-1}\ge\sup R_B^-$ is a supersolution. Choose $K>0$ so large that $F(x,t)=(K-R_B(x))t-ct^p$ is nondecreasing on $[0,M]$. Starting at zero, solve $(-a_n\Delta_B+K)u_{j+1}=F(x,u_j)$ with boundary value one. Comparison makes the sequence increasing and bounded by $M$. Uniform elliptic $W^{2,q}$ estimates for $q>n$ give compactness in $C^1$ and the limit solves the equation. It is positive by the strong maximum principle applied after adding the positive constant $K$, and smooth by elliptic regularity.

Near the hyperbolic background the linearisation at $u=1$ is $-a_n\Delta_b+c(p-1)$ with zero Dirichlet data for the variation. It is invertible, so small smooth changes of $B$ have solutions near one with positive boundary mean curvature. In particular, small nonconstant slice paths supported away from both ends supply examples satisfying the pointwise curvature hypothesis and the boundary sign in McCormick's conjecture, with a strictly positive contribution from the changing slices.

## A conformal consequence on general domains

The same argument applies on any smooth compact $n$-manifold with boundary carrying a metric $b$ of scalar curvature $-c$. Set $B=b$, $g=e^{2w}b$ and $w|_{\partial}=0$. Then (3) and (1) hold with $T=m(n-2)\int|\nabla_b w|^2\,dV_b$, by the conformal laws alone. In particular the dual comparison with rigidity holds for conformal deformations of arbitrary smooth compact hyperbolic domains under the same averaged hypothesis. The polar logarithmic estimate uses the additional radial structure.
