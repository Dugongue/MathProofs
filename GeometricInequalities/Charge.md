# Sharp mass bounds for charged exteriors with signed sources

Let $a$ be the area radius of a minimal horizon and $Q$ the charge **at infinity**. The cost imposed on the charge density matters even for a single round horizon. With a coefficient $0\le\lambda\le1$ in the scalar curvature bound

$$
R_g\ge 2|E|^2+4\lambda|\operatorname{div}_g E|,
$$

the exact infimum of ADM mass in the flow class below is

$$
\mathcal M_\lambda(a,Q)=
\begin{cases}
a/2+Q^2/(2a),& |Q|\le\lambda a,\\
(1-\lambda^2)a/2+\lambda |Q|,& |Q|\ge\lambda a.
\end{cases}
$$

The two branches meet tangentially. The second comes from leaving charge near the horizon and placing the rest in a distant shell. For several fields with a convex source cost, the optimal division of charge is given by Euclidean projection.

[McCormick, §3.3](https://arxiv.org/pdf/1907.07967) discusses both the area inequality (1.2) and the stronger quadratic mass inequality (1.3) under the enhanced energy condition (3.16), corresponding to $\lambda=1$. Our examples violate (1.3) for **every** $|Q|>a$, even with compactly supported charge density. They respect (1.2). The distinction also affects the unqualified statement of [Chen and McCormick, Theorem 2.1](https://doi.org/10.1093/imrn/rnab215).

Sections 1–4 prove the flow result, sharpness, and the unrestricted supercritical infimum. Section 5 gives a separate reduction of the general subcritical problem to its compact-source case. Only the final implication there relies on a subcritical compact-source estimate.

## 1. Geometry and a one-dimensional comparison

Work on a smooth connected oriented Riemannian three-manifold complete up to a nonempty compact outermost minimal boundary of area $4\pi a^2$. Use one asymptotically flat end with $g-\delta=O_2(s^{-1})$, $E=O_1(s^{-2})$ in end coordinates of Euclidean radius $s$, and $R_g,\operatorname{div}_g E\in L^1$. Subscripts on decay estimates count derivatives, each costing one additional power of $s$. The ADM mass is $m$. Fluxes are divided by $4\pi$ and use the normal toward infinity. Write $\rho=\operatorname{div}_g E$.

For the flow result assume a smooth exhausting inverse mean curvature foliation by spheres $\Sigma_r$, $r>a$, with positive mean curvature $H$, area $4\pi r^2$ and normal speed $2/(rH)$ in parameter $r$. Put

$$
q=\frac{1}{4\pi}\int_{\Sigma_r}E\cdot\nu,\qquad
H_2=\left(\frac{1}{4\pi r^2}\int_{\Sigma_r}H^2\right)^{1/2},
\qquad z=\frac{rH_2}{2},\qquad
h=\frac r2(1-z^2).
$$

Surface integrals use induced area. Assume $h(a+)=a/2$, $q(a+)$ exists and $\limsup_{r\to\infty}h(r)\le m$. Here $h$ is the ordinary Hawking mass. Require the following leafwise inequality when $\lambda>0$,

$$
H_2\left|\int_{\Sigma_r}\frac{\rho}{H}\right|\le\int_{\Sigma_r}|\rho|. \tag{1}
$$

It holds on constant-mean-curvature leaves, and allows cancellation on general leaves. No sign, compact support or intermediate flux bound is imposed. The foliation and (1) are genuine restrictions.

The smooth Geroch identity in area radius, as in [McCormick, §3.1](https://arxiv.org/pdf/1907.07967), gives

$$
h'=\frac{1}{16\pi}\int_{\Sigma_r}
\left(R_g+|\mathring A|^2+2|\nabla_{\Sigma_r}\log H|^2\right).
$$

Indeed, in flow time $t=2\log(r/a)$ use $\partial_t dA=dA$ and $\partial_t H=-\Delta_{\Sigma_r}(1/H)-(|A|^2+\operatorname{Ric}(\nu,\nu))/H$. Integrating by parts and using the Gauss equation gives

$$
\frac{d}{dt}\int H^2=8\pi-\int\left(R_g+|A|^2+2|\nabla_{\Sigma_r}\log H|^2\right).
$$

Substitute $|A|^2=|\mathring A|^2+H^2/2$ in the derivative of $h$. The divergence theorem gives $q'=(2\pi r)^{-1}\int_{\Sigma_r}\rho/H$, $q(\infty)=Q$ and $\int_a^\infty |q'|\,dr\le\|\rho\|_1/(4\pi)$. Cauchy–Schwarz, the curvature bound and (1) yield

$$
h'\ge\frac{q^2}{2r^2}+\lambda z|q'|. \tag{2}
$$

In particular $h$ has a finite limit and $z\to1$.

**Comparison lemma.** For $p=|q|$ set

$$
B(r,p)=
\begin{cases}
a/2+\tfrac12 p^2(1/a-1/r),&0\le p\le\lambda a,\\
(1-\lambda^2)a/2+\lambda p-p^2/(2r),&\lambda a\le p\le\lambda r,\\
(1-\lambda^2)a/2+\lambda^2r/2,&p\ge\lambda r.
\end{cases}
$$

Then $h(r)\ge B(r,p(r))$ under (2). In fact $B$ is $C^1$, $B(a,p)=a/2$ and $B_r\le p^2/(2r^2)$. The function increases in $p$ up to a plateau of height at most $r/2$. Put $w=\sqrt{1-2B/r}$. We claim $|B_p|\le\lambda w$. On the three pieces $\lambda^2w^2-B_p^2$ equals, respectively,

$$
\begin{cases}
(1-a/r)\left(\lambda^2-p^2/a^2+(1-\lambda^2)p^2/(ar)\right),\\
(1-\lambda^2)\left(2\lambda p/r-\lambda^2a/r-p^2/r^2\right),\\
\lambda^2(1-\lambda^2)(1-a/r).
\end{cases}
$$

All are nonnegative. On the middle piece use $p/r\le\lambda$ and $p\ge\lambda a$. On any interval where $D=h-B<0$ we have $z>w$, hence $D'\ge0$ almost everywhere by (2) and $|p'|\le |q'|$. Local absolute continuity and the zero initial difference exclude every such interval. Passing to infinity proves $m\ge\mathcal M_\lambda(a,Q)$, including the constant barrier when $\lambda=0$.

### A deficit estimate and rigidity

Let $P=h'-p^2/(2r^2)-\lambda z|q'|$ and define

$$
k=\frac{2\lambda |q'|}{r(w+z)},\qquad
S=P+\frac{p^2}{2r^2}-B_r+(\lambda w-|B_p|)|q'|.
$$

Since $w-z=2D/[r(w+z)]$, we have $D'+kD\ge S\ge0$. The function $k$ is integrable on each $[r_0,\infty)$ with $r_0>a$, by positivity of $z$, its limit and finite variation of $q$. Therefore

$$
m-\mathcal M_\lambda(a,Q)\ \ge\
e^{-\int_{r_0}^\infty k}\,D(r_0)
+\int_{r_0}^\infty e^{-\int_s^\infty k}\,S(s)\,ds. \tag{3}
$$

Equality in the mass bound forces $D=P=0$ everywhere. If $0<\lambda<1$, the derivative slack $\lambda w-|B_p|$ is strictly positive for all $r>a$, forcing constant charge. Then $B_r=p^2/(2r^2)$ forces $p\le\lambda a$ by considering $r$ near $a$. For $\lambda=1$ and $|Q|<a$, charge is constant on the open set $p<a$ by the first slack formula. The component containing a tail extends to $a$ by continuity. For $\lambda=0$, equality gives $h=a/2$ and $q=0$ by (2).

In all these equality cases the discarded terms yield umbilic leaves, leafwise constant $H$, $E=Q\nu/r^2$ and $R_g=2Q^2/r^4$. In normal flow coordinates the induced metric evolves by $\partial_r g_{\Sigma_r}=2g_{\Sigma_r}/r$. Consequently

$$
g=\frac{dr^2}{1-2m/r+Q^2/r^2}+r^2\gamma,
\qquad |\gamma|=4\pi,
$$

where $|\gamma|$ denotes area. With $f=1-2m/r+Q^2/r^2$, the scalar curvature is $(2K_\gamma-2f-2rf')/r^2$. Thus $K_\gamma=1$ and the exterior is the spatial Reissner–Nordström model. Conversely this model gives equality for $|Q|\le\lambda a$, $|Q|<a$. Section 4 excludes equality for $\lambda=1$, $|Q|\ge a$.

## 2. Convex costs for several charges

Let $K$ be any nonempty compact convex origin-symmetric subset of the closed Euclidean unit ball in $\mathbb R^d$. Its support function is $\sigma_K(v)=\max_{c\in K}c\cdot v$. Take smooth fields $E_i$ with the preceding decay and integrability, charge vector $Q$, leaf fluxes $q$ and source vector $\rho=(\operatorname{div} E_i)_i$. Use the same geometric flow hypotheses and impose

$$
R_g\ge 2\sum_i|E_i|^2+4\sigma_K(\rho),\qquad
H_2\,\sigma_K\left(\int_{\Sigma_r}\rho/H\right)
\le\int_{\Sigma_r}\sigma_K(\rho).
$$

The exact infimum at fixed $a,Q$ is

$$
\boxed{\quad
\frac a2+\max_{c\in K}\left(c\cdot Q-\frac a2|c|^2\right)
=\frac a2+\frac{|Q|^2}{2a}-\frac a2\operatorname{dist}(Q/a,K)^2 .
\quad} \tag{4}
$$

Indeed the Geroch identity gives $h'\ge |q|^2/(2r^2)+z\sigma_K(q')$. For $c\ne0$ in $K$ use $\lambda=|c|$, $e=c/\lambda$. Symmetry gives $\sigma_K(q')\ge\lambda|e\cdot q'|$. The comparison lemma applied to $e\cdot q$ gives

$$
m\ge\mathcal M_\lambda(a,e\cdot Q)
\ge a/2+c\cdot Q-a|c|^2/2.
$$

The second inequality follows by completing a square on the quadratic branch and by $|e\cdot Q|\ge e\cdot Q$ on the linear branch. For $c=0$ use monotonicity. Maximizing and completing the square gives (4).

## 3. Sharp shells and the charge threshold

For any vector $b$ with $|b|<a$, choose a smooth nondecreasing function $\chi$ equal to zero through $L>a$ and one from $2L$ onward. Define

$$
\begin{aligned}
q(r)&=b+\chi(r)(Q-b),\\
h(r)&=a/2+\chi(r)\sigma_K(Q-b)+\int_a^r\frac{|q(s)|^2}{2s^2}\,ds,\\
f(r)&=1-2h(r)/r,\qquad
g=f^{-1}dr^2+r^2d\Omega^2,\qquad E_i=\frac{q_i\sqrt f}{r^2}\partial_r .
\end{aligned}
$$

Here $d\Omega^2$ is the unit round metric. Through $L$ the factor $f=(1-a/r)(1-|b|^2/(ar))$ has a simple zero at $a$. Using $\sqrt{r-a}$ as a coordinate gives a smooth minimal boundary. The function $h$ is bounded above independently of $L$ since $|q|\le\max(|b|,|Q|)$. Taking $L$ sufficiently large gives $0<f\le1$ for all $r>a$. The leaves have $H=2\sqrt f/r$ and give the required flow. Strict mean convexity excludes any further closed minimal surface by tangency at its largest radius. The end is exactly a Reissner–Nordström end with $m=h(\infty)$.

Directly,

$$
R_g=\frac{4h'}{r^2}
=\frac{2|q|^2}{r^4}+\frac{4\sigma_K(q')}{r^2},
\qquad \rho=\frac{\sqrt f}{r^2}q'.
$$

Thus the scalar bound holds and the source has compact support. Convexity of the cost gives the leafwise inequality. As $L\to\infty$,

$$
m\longrightarrow a/2+|b|^2/(2a)+\sigma_K(Q-b),
$$

since the change from the constant-$b$ integral is $O(L^{-1})$. Choose $c_*$ to be the nearest point of $K$ to $Q/a$, and $b_*=ac_*$. Differentiating squared distance along each segment from $c_*$ to $c\in K$ gives $(Q-b_*)\cdot(c-c_*)\le0$. Hence $\sigma_K(Q-b_*)=c_*\cdot(Q-b_*)$. Substitution gives exactly (4), taking $b\to b_*$ from inside the radius-$a$ ball if necessary. In particular $d=1$, $K=[-\lambda,\lambda]$ proves sharpness in Section 1.

For $\lambda=1$ and $Q>a$, take $0<b<a$. The same examples give

$$
m\le Q+\frac{(a-b)^2}{2a}+\frac{Q^2-b^2}{2L}.
$$

The quadratic prediction is $Q+(Q-a)^2/(2a)$. Taking $b$ close enough to $a$ and then $L$ large makes the displayed upper bound strictly smaller. Reversing the field covers $Q<-a$. This counterexample has a connected horizon and a one-sign exterior source. The horizon charge is $b$ before reversal. The example does not contradict [McCormick's Theorem 3.1](https://arxiv.org/pdf/1907.07967), which uses the horizon charge.

## 4. The unrestricted supercritical infimum

For $\lambda=1$ drop all foliation hypotheses. The charged positive mass theorem for a trapped boundary gives $m\ge |Q|$. The applicable result is [Bartnik and Chruściel, Theorems 11.9 and 11.12](https://arxiv.org/pdf/math/0307278), with vanishing second fundamental form of the initial data and vanishing magnetic field. The minimal boundary has zero null expansion, the decay implies their (11.21), and the enhanced scalar inequality supplies the charged energy condition.

For clarity, the inequality is strict here when $|Q|>0$. In the equality case take a nonzero asymptotic spinor in the zero eigenspace of the boundary-at-infinity form in (11.26). It is an eigenspinor of $c(e_0)$ since only mass and electric charge enter. The proof of Theorem 11.12 gives a Witten spinor parallel for the connection

$$
\nabla_i=D_i-\tfrac12 c(E)c(e_i)c(e_0)
$$

with this asymptotic value. The connection commutes with $c(e_0)$ because the ordinary spatial spin connection preserves it and it anticommutes with spatial Clifford multiplication. The opposite eigenprojection is parallel and has zero asymptotic value. It vanishes identically. Indeed parallel transport along end rays and its inverse are uniformly bounded from any fixed large coordinate sphere since the coefficients are $O(s^{-2})$. A nonzero projection on an open patch would stay bounded away from zero throughout a cone, contradicting decay, even in the weighted $L^2$ sense with weight $s^{-2}$. But the boundary condition in the proof of Theorem 11.12 gives $\langle\psi,c(e_0)\psi\rangle=0$ on the horizon, impossible for a nonzero parallel eigenspinor.

For $|Q|\ge a$ the sharp infimum is therefore $|Q|$ even among all the exteriors in Section 1 without the flow assumptions, and it is unattained. Section 3 supplies the upper approximation, also for $|Q|=a$ by taking $|b|\uparrow a$. The area inequality $a\le m+\sqrt{m^2-Q^2}$ is automatic on this branch.

### Exact mass ranges and a vector case without any flow assumption

For the convex costs of Section 2 the range in the flow class consists of every value strictly above (4), with the endpoint included precisely if

$$
Q/a\in K\qquad\text{and}\qquad |Q|<a.
$$

In addition, whenever the projection $c_*$ of $Q/a$ onto $K$ has norm one, the same open ray is the exact range **without** any foliation hypothesis.

To see the second assertion, projection against $0\in K$ gives $c_*\cdot Q\ge a$ when $|c_*|=1$. The field $\sum_i(c_*)_i E_i$ satisfies the enhanced scalar inequality by Cauchy–Schwarz and symmetry of $K$. Section 4 therefore gives $m>c_*\cdot Q$, which is exactly the strict bound in (4).

For the remaining necessity in the flow class suppose first that $0<|c_*|=\lambda<1$. Use $e=c_*/\lambda$ as in Section 2. Equality in (4) forces equality in the scalar comparison for $e\cdot q$. In the proof of (3) the nonnegative term $P$ for this projection dominates

$$
\frac{|q|^2-(e\cdot q)^2}{2r^2}.
$$

Hence all fluxes are parallel to $e$, and the scalar equality argument gives $|e\cdot Q|\le\lambda a$. Projection against zero gives $e\cdot Q\ge\lambda a$, so $Q=ac_*$. If $c_*=0$, equality requires constant $h=a/2$, and the flux term in $h'$ gives $Q=0$. Conversely, when the displayed endpoint conditions hold, the constant-flux model of Section 3 with $b=Q$ attains the bound.

Finally fix a desired mass strictly above (4). Choose a shell example of smaller mass $m_0$ from Section 3. Add to $h$ the difference between the desired mass and $m_0$ times a smooth increasing step from zero to one located beyond the charge shell and beyond twice the desired mass. Then $0<f\le1$ remains true outside the horizon, $h'$ only increases, and the new region has zero charge density. The end mass is exactly the desired one. This proves both range statements.

## 5. Removing a compact-support hypothesis

Here $\lambda=1$ and there is one electric field. No foliation is needed. The following approximation preserves the enhanced scalar inequality and the outermost horizon while allowing the area, charge and mass to converge to their original values.

**Approximation.** More generally let $g-\delta=O_2(s^{-\tau})$, $E=O_1(s^{-1-\tau})$ for $1/2<\tau\le1$ with the preceding integrability assumptions. In polar coordinates write $dV_g=J(s,\theta)\,ds\,d\omega$ with $d\omega$ unit spherical area. Choose a smooth nonincreasing cutoff $\psi(s)$ equal to one through $L$ and zero from $2L$ onward, obtained by dilating a fixed cutoff. Set $F=E$ inside $L$ and on the end put

$$
F=\psi E-\frac{\partial_s}{J(s,\theta)}
\int_L^s\psi'(t)J(t,\theta) E^s(t,\theta)\,dt .
$$

Here $E^s=ds(E)$ and the integral multiplies the radial vector. The radial divergence cancels the cutoff derivative exactly, giving $\operatorname{div}_g F=\psi\rho$. The radial integral and its first angular derivatives are $O(L^{1-\tau})$ since $J=s^2(1+O(s^{-\tau}))$ with corresponding angular estimates. On $[L,2L]$ its radial derivative is $O(L^{-\tau})$ and thereafter zero. Thus $F=O_1(s^{-1-\tau})$ uniformly in $L$. The flux at infinity changes by at most $(4\pi)^{-1}\int_{s>L}|\rho|\,dV_g$.

A conformal adjustment pays for the field energy. Let $\eta$ be smooth nondecreasing, zero through $1/2$ and one from $1$ onward. For a fixed positive $A$ take

$$
I(t)=\int_{L/2}^t \eta(v/L)v^{-2\tau}\,dv,\qquad
u(s)=1+A\int_s^\infty I(t)t^{-2}\,dt,
$$

extending $I$ by zero and $u$ by its constant value inside $L/2$. Then $I(s)\le C\eta(s/L)L^{1-2\tau}$ and $u-1+s|u'|=O(A L^{-2\tau})$. In the Euclidean metric $-\Delta_0u=A\eta(s/L)s^{-2-2\tau}$. For $s\ge L/2$ the metric error is bounded by

$$
|(\Delta_g-\Delta_0)u|
\le CA\left(\eta(s/L)s^{-2-3\tau}+I(s)s^{-3-\tau}\right)
\le C'A L^{-\tau}\eta(s/L)s^{-2-2\tau}.
$$

The last step uses $\tau\le1$. In particular $-\Delta_g u\ge0$ and on $s\ge L$ it is at least $As^{-2-2\tau}/2$ for large $L$.

Choose $A$ large enough using the uniform bound for $F$, then $L$ large. Since $u\ge1$, we obtain

$$
-8\Delta_g u+R_g u
\ge 2u^{-3}|F|_g^2+4u^{-1}|\operatorname{div}_g F|.
$$

Inside $L$ this follows from $F=E$. Outside, the Laplacian term covers the entire field-energy term and $R_g u$ covers the source term. The conformal scalar formula now gives the enhanced inequality for $\widehat g=u^4g$, $\widehat E=u^{-6}F$, since $|\widehat E|_{\widehat g}^2=u^{-8}|F|_g^2$ and $\operatorname{div}_{\widehat g}\widehat E=u^{-6}\operatorname{div}_g F$. Flux across any fixed surface is unchanged from $F$ because the volume form scales by $u^6$.

Coordinate spheres from $L/2$ onward stay strictly mean convex. Their mean curvature transforms to $u^{-2}(H+4\nu(\log u))$, where $H=2/s+O(s^{-1-\tau})$ and $s|u'|=o(1)$ uniformly there. A closed minimal surface reaching this region is impossible at its greatest coordinate radius. Inside, the metric has changed by a constant factor. Thus the boundary remains outermost and its new area radius is $u(L/2)^2 a\to a$.

Finally $u=1+AI(\infty)/s+O_2(s^{-2\tau})$ near infinity. The ADM surface integral changes by $2AI(\infty)=O(L^{1-2\tau})$, since the conformal derivative contributes $-(2\pi)^{-1}\lim\int_{S_s}\partial_s u\,dA_0$ and the metric cross terms vanish. The curvature remains integrable by the Laplacian estimates. This proves the approximation.

**Precisely what transfers.** For a fixed decay class as above the inequality

$$
m\ge a/2+Q^2/(2a)\qquad (|Q|<a)
$$

for all smooth exteriors with the enhanced scalar inequality is equivalent to the same assertion restricted to compactly supported divergence. One implication is inclusion. For the other, the strict charge gap persists for all sufficiently large $L$ and the three quantities converge. At $|Q|=a$ use Section 4.

The external input for applying this reduction to general subcritical data is the **restricted** compact-source assertion in [Chen and McCormick, Theorem 2.1 and Remark 2.1](https://doi.org/10.1093/imrn/rnab215), with $|Q|<a$ imposed, in the decay class where that input is used. [Khuri, Weinstein and Yamada, Theorem 1.3](https://arxiv.org/pdf/1410.5027) uses the area formulation, and [McCormick, §3.3](https://arxiv.org/pdf/1907.07967) discusses the strengthened energy hypothesis and modified conformal flow. The unrestricted quadratic statement fails by Section 3. The reduction supplies neither an independent proof of the compact-source input nor rigidity by passage to the limit. The sharp flow theorem and the supercritical result are independent of that input.
