# Topology and two remainder terms for hyperbolic volume mass

We use Stephen McCormick's [Hexagon preprint, Theorem 1.1 and §10](https://hexagonmath.org/pdf/2701.01610v1) through the [point-gluing comparison](Wedges.md). All conclusions using this comparison depend on the stated theorem of that preprint. We also use his [scalar curvature and renormalised volume paper, §§3–4](https://arxiv.org/pdf/2612.12750). The degree-one idea for nonnegativity occurs in Remark 4.4 there and Remark 10.2 of the Hexagon preprint. Here we retain the critical scalar integral through the gluing, count independent degrees on the capped manifold and keep the loss along each exterior flow.

## 1. Statement

Let $n\ge3$, $N=n-1$, $c=nN$, and normalize the hyperbolic metric $b$ to curvature $-1$. Write

$$
P(z)=\left(\frac{\max(0,-z)}{c}\right)^{n/2},
\qquad D(g)=\int_M(1-P(R_g))\,dV_g .
$$

Take a connected oriented smooth Riemannian manifold $M$ with compact core and the following finite collection of ends and boundary components, at least one in total.

* Each end is the exterior of a ball in hyperbolic coordinates, with $g=b+e$, $|\nabla_b^j e|_b=O(e^{-\tau r})$ for $0\le j\le2$, $\tau>N/2$, and $R_g+c\in L^1$. Here $r$ is hyperbolic distance to the chart centre. The metric is complete up to the boundary.
* Each boundary component is identified isometrically with the boundary of a smooth compact strictly convex domain $B_i\subset\mathbb H^n$. Its outward mean curvature $H_i$ is nonnegative. Write $H_{0i}$ for the corresponding outward reference mean curvature. Mean curvature is the trace.

Cap the ends and boundary components with balls to get $X$. For a closed oriented $X$ define

$$
T(X)=\sup_{\pi,F}\frac{1}{\deg\pi}
\sum_j |\deg(p_j F)|\,\operatorname{Vol}(Y_j).
$$

Here $\pi:X'\to X$ ranges over connected finite covers with induced orientation, $F:X'\to\bigvee_j Y_j$ over continuous maps to finite wedges of closed connected oriented $n$-manifolds of sectional curvature at most $-1$, and $p_j$ collapses the other summands. Include the value zero. Applying [point-gluing comparison](Wedges.md) to each pullback metric and dividing by the covering degree gives

$$
0\le T(X)\le L_c(X):=\inf_{h\text{ on }X}\int_X P(R_h)\,dV_h
=\left(\frac{\max(0,-\sigma(X))}{c}\right)^{n/2}.
$$

Indeed the Yamabe quotient and Hölder give the lower bound for the infimum, and unit-volume Yamabe metrics approaching the supremal Yamabe constant give the reverse bound. Equivalently $L_c$ is the infimum of volumes for $R>-c$ by rescaling.


Truncate all $k$ ends at $r=t$ to obtain $M_t$. Let $\mathcal F_b(e)=\operatorname{div}_b e-d\operatorname{tr}_b e$. Define the total mass

$$
\begin{aligned}
m(g)={}&2\sum_i\int_{\partial B_i}(H_{0i}-H_i)\,dA\\
&+\lim_{t\to\infty}\left[
\sum_{\rm ends}\int_{S_t}\mathcal F_b(e)(\partial_r)\,dA_b
+2N\left(\operatorname{Vol}_g M_t-k\operatorname{Vol}_b B_t-\sum_i\operatorname{Vol}_b B_i\right)\right],
\end{aligned}
$$

where $B_t$ in the term with $k$ denotes a radius-$t$ ball. With only boundary this is McCormick's volume mass. With only ends it uses the volume-renormalised mass normalization of Dahl, Kröncke and McCormick.

**Theorem.** Without any scalar lower bound one has

$$
\boxed{\quad m(g)\ \ge\ 2N\big(T(X)+D(g)\big)+
\sum_i a_i\min\{b_i^2,b_i\},\qquad
b_i=\left\|1-H_i/H_{0i}\right\|_{(C^2(\partial B_i))^*}.\quad} \tag{1}
$$

The dual pairing uses reference area. Each $a_i>0$ depends only on the reference domain. For positive boundary mean curvatures the final sum can be replaced by the full flow integral in §3. In particular $R_g\ge-c$ gives $m(g)\ge 2NT(X)$, with control of the volume where $R_g$ improves on $-c$ and of the boundary mean curvature error.

Equality in $m=2N(T+D)$ forces a single hyperbolic domain if there is a boundary. With only ends it forces $\operatorname{Ric}=-Ng$ and, for smooth round conformal compactifications, hyperbolic space. The same conclusions apply to equality in $m\ge 2NT$ when $R_g\ge-c$. We prove exact ranges in §5.

## 2. Closing off all ends

First assume there is no boundary. Allow compact disjoint seams, smooth from each side, with equal induced metrics and $H_-\ge H_+$ for a common normal pointing from minus to plus. Integrate $D$ off the seams.

The cancellation behind the result is

$$
P(R_{b+e})\,dV_{b+e}=
\left(1-\frac{\operatorname{div}_b\mathcal F_b(e)}{2N}
+O(e^{-2\tau r})\right)dV_b . \tag{2}
$$

Indeed $P(-c)=1$, $P'(-c)=-1/(2N)$, and the linearized scalar curvature is $\operatorname{div}_b\mathcal F_b(e)+N\operatorname{tr}_b e$. The trace cancels the volume variation. Taylor remainders are quadratic in the two-jet measured in background normal charts. The error is integrable. Since $1-P(R_g)$ is integrable, applying (2) to annuli and taking differences proves existence of the mass limit.


Use a smooth translate of a fixed cutoff to replace $e$ by zero between $t$ and $t+1$, keeping it unchanged up to $t$. Formula (2) holds there uniformly. For each end take a separate closed oriented hyperbolic $Z_l$ containing an embedded ball of radius $t+2$. Such hosts exist by taking finite covers of a closed hyperbolic manifold. Residual finiteness of its finitely generated linear group excludes the finite set of nonidentity elements moving a chosen lift of the centre by at most $2(t+2)$. Replace the inner balls by the truncated manifold with its cutoff annuli. On this closed manifold the integral of $P$ minus $\sum_l\operatorname{Vol}Z_l$ equals

$$
\int_{M_t}P(R_g)\,dV_g-k\operatorname{Vol}_b B_t+
\frac{1}{2N}\sum_l\int_{S_t}\mathcal F_b(e)(\partial_r)\,dA_b+o(1).
$$

The plus sign comes from the inner normal of the annulus. The limit is $m/(2N)-D$.

For clarity, the closed comparison passes to the seams directly. In signed distance coordinates $ds^2+\gamma(s)$ convolve the continuous family in $s$ with a nonnegative smooth mollifier of width $\delta$, cutting back to the original in fixed collars away from zero. Tangential derivatives remain bounded, as do first normal derivatives. The only possibly unbounded scalar term is $-\operatorname{tr}_{\gamma_\delta}(\gamma'_+-\gamma'_-)\rho_\delta(s)$, by the Gaussian scalar formula. The trace at $\gamma(0)$ is $2(H_+-H_-)\le0$ and its change on the support is $O(\delta)$. Thus the negative part stays bounded, and dominated convergence gives the claimed integral by smoothing.

Pinching along the attaching spheres gives simultaneous degree one on the hosts and on $X$. Compose on $X$ with a chosen wedge map. One can first make that map constant at the wedge point on each attaching ball by homotopy, using paths and homotopy extension. The resulting map to the combined wedge retains all degrees. Apply the closed comparison and subtract the host volumes. More generally do the whole construction upstairs on the restriction of any degree-$d$ connected cover of $X$. Each cap lifts to $d$ balls and the complement stays connected. The mass and defect multiply by $d$, while the map on $X'$ is arbitrary. Dividing and taking the supremum proves (1) without boundary.


## 3. Boundary estimate, including zero mean curvature

Suppose first that $H>0$ and suppress the component index. In the hyperbolic exterior write $b=ds^2+\gamma_s$ in outward distance from $\partial B$, with second form $A_0$ and mean curvature $H_0$ on the leaves. Use the positive solution in [McCormick, §3, equations (3.4)–(3.7)](https://arxiv.org/pdf/2612.12750) giving a scalar $-c$ exterior $u^2ds^2+\gamma_s$ with matching mean curvature. With $\Delta=\operatorname{div}\nabla$,

$$
2H_0 u_s=2u^2\Delta_{\gamma_s}u+(u-u^3)(R_{\gamma_s}+c),
\quad u(0)=H_0/H,\quad |u-1|\le C e^{-ns}.
$$

The strictly positive principal curvatures remain positive under outward parallel flow. Put $W=H_0^2-|A_0|^2=R_{\gamma_s}+N(N-1)>0$ and $\Phi(u)=u+1/u-2$. The flow identity of McCormick, Proposition 3.2, gives

$$
2\int_{\partial B}(H_0-H)\,dA
=2N\int_0^\infty\!\int (u-1)\,dA_s\,ds+J,\qquad
J=\int_0^\infty\!\int W\Phi(u)\,dA_s\,ds.
$$

Indeed differentiate $2\int H_0(1-1/u)\,dA_s$ using $\partial_s H_0=N-|A_0|^2$ and the equation. The Laplacian integrates to zero, leaving $-2N\int(u-1)\,dA_s-\int W\Phi(u)\,dA_s$. The terminal surface term vanishes by the decay and area growth $O(e^{Ns})$.

To apply §2 use the exterior only up to $s=t$. At that leaf switch to lapse $1+C e^{-nt}\ge u(t,\cdot)$, then decrease it smoothly to one over unit distance with derivative $O(e^{-nt})$. The mean curvature jumps down or stays fixed, as required in §2. On the transition $R+c=O(e^{-nt})$ by the displayed scalar equation with the residual divided by $u^3$ and bounded leaf data. Hence both the added volume error relative to $b$ and the added defect are $O(e^{-t})$. Beyond this collar the metric is exactly hyperbolic. In the mass limit use large round coordinate balls enclosing the entire modified region. Their reference volume subtracts precisely $\operatorname{Vol}_b B$ and the reference exterior volume inside them. Thus for all the attached exteriors together the limiting complete mass is $m-\sum_i J_i$ and the limiting defect is $D(g)$. This proves the full flow version of (1).


A uniform estimate at the initial leaf avoids any upper bound on the initial lapse. Set $q=1-1/u$. Then

$$
q_s=H_0^{-1}\Delta_{\gamma_s}(u-1)
+\frac{R_{\gamma_s}+c}{2H_0}(1/u-u).
$$

Multiply by $\chi(s)f(x)$ for a fixed smooth cutoff equal to one at zero and supported in $[0,1)$, and integrate against $dA_s\,ds$. Integrating by parts in $s$ (including the area derivative) and twice on the closed leaves bounds $|\int q(0) f\,dA_0|$ by

$$
C_B\|f\|_{C^2}\int_0^1\!\int (|u-1|+|1/u-1|)\,dA_s\,ds
\le C'_B\|f\|_{C^2}(J+\sqrt J).
$$

Indeed both absolute values are bounded by $\Phi+\sqrt{\Phi}$, and $W$ has a positive minimum on this fixed collar. Taking the supremum and separating $J\le1$ from $J>1$ proves the claimed estimate. For $H\ge0$ perturb the interior metric in an outward signed distance collar $s\le0$ by adding $(2\epsilon/N)s\chi(-s)\gamma_0$ to its tangential part, with cutoff supported in the collar. This fixes the boundary metric, adds $\epsilon$ to $H$, and converges smoothly. All quantities in (1) converge, without a scalar constraint in this approximation.

## 4. Rigidity

Suppose $m=2N(T+D)$. By (1) all boundary mean curvatures equal the reference values. Attach the exact hyperbolic exteriors. We obtain equality in §2 on a manifold without boundary, with mean curvatures matched at each seam.

For compactly supported metric variations preserving this matching, the change in $m/(2N)-D$ equals the change of the integral of $P(R)$ over a fixed compact region containing the variation. Hence this integral is stationary. Conformal variations $e^{2t f}g$ for smooth compactly supported $f$ preserve matching. Since $P$ is $C^1$ and $2zP'(z)=nP(z)$, the conformal first variation gives

$$
\int P'(R)\Delta_g f\,dV_g=0 .
$$


In the smooth pieces $P'(R)$ is harmonic by elliptic regularity. At each seam it has equal traces. Indeed use $f=s\psi(s/\delta)\phi(x)$ in common signed distance coordinates, with $\psi$ smooth, supported in $(-1,1)$ and one near zero. Only $f_{ss}$ contributes in the limit since all other terms are uniformly bounded on a shrinking collar. The two one-sided integrals of the normal second derivative give $\phi$ and $-\phi$, and the traces exist by one-sided continuity. On the attached side the trace is $-1/(2N)$. This is also the limit on each original end, so the maximum principle on the original manifold gives $P'(R)\equiv-1/(2N)$. Consequently $R=-c$ everywhere off the seams.

Arbitrary variations supported in a smooth piece now give $\operatorname{Ric}=-Ng$ there. In fact for a variation $h$ the integrand of the first variation at $R=-c$ is

$$
\frac{1}{2N}\left(\langle\operatorname{Ric}+Ng,h\rangle-
\operatorname{div}\mathcal F_g(h)\right)dV_g .
$$

At a seam prescribe any common variation $k$ of the tangential metric, keeping the Gaussian form. Such variations exist for both signs of the parameter. Extend the common change to both collars, then adjust the plus normal derivative by a pure trace tensor for the new metric to enforce exact equality of mean curvatures. A multiple of $s$ times a cutoff realizes this adjustment. For tangential variations one has
$\mathcal F_g(h)(\partial_s)=-\langle A,k\rangle-2\dot H$,
by differentiating $H=\frac12\operatorname{tr}_\gamma\gamma'$. The two $\dot H$ terms cancel, leaving $\int\langle A_--A_+,k\rangle=0$ for every $k$. The second forms agree. The tangential Einstein equation in these coordinates,

$$
\partial_s A=\operatorname{Ric}_{\gamma}+N\gamma-HA+2A\gamma^{-1}A,
\qquad \gamma'=2A,
$$

recursively matches all jets. The metric is smooth across the seams.

If an exterior was attached, analyticity of Einstein metrics in harmonic coordinates (DeTurck–Kazdan) propagates curvature $-1$ globally. A complete hyperbolic manifold containing an exact hyperbolic exterior is hyperbolic space here. The simply connected exterior lifts to the universal cover as a complement of a compact domain, since a local hyperbolic isometry on a connected open subset of hyperbolic space extends to a global isometry by matching a frame. Distinct deck translates of this lift would be disjoint, whereas two such exteriors intersect. There is only one end, and removing the exterior recovers the reference domain.


With only original ends assume for the hyperbolic conclusion that the metric is smoothly conformally compact with round conformal infinity on each component. There cannot be two components. Large cuts using geodesic defining functions for the round representatives have positive intrinsic scalar curvature (after rescaling the leaf metrics converge smoothly to round) and positive outward mean curvature. By the Einstein Gauss equation
$R_{\gamma}+N(N-1)=H^2-|A|^2\le (N-1)H^2/N$,
so $H>N$. Minimize distance between distinct cut components inside the compact truncation, choosing the closest pair. A minimizing geodesic of length $\ell$ meets them normally and otherwise stays in the interior. Sum the free-boundary index forms on parallel normal fields multiplied by $f(t)=\cosh(t-\ell/2)/\cosh(\ell/2)$. The sum is

$$
N\int_0^\ell(f'^2+f^2)\,dt-H(0)-H(\ell)
=2N\tanh(\ell/2)-H(0)-H(\ell)<0,
$$

a contradiction. For one round component apply [Li, Qing and Shi, Theorem 1.7](https://arxiv.org/pdf/1410.6402). In dimension three there is also a direct argument. An Einstein metric here has constant sectional curvature $-1$. A large cut sphere is strictly convex since its principal curvatures tend to one. Lift it to hyperbolic space, where it bounds a convex body by the Hadamard theorem for convex hypersurfaces (apply the Euclidean theorem in the Klein model). The outward normal flow covers the exterior of that body and is exactly the lifted end in geodesic defining coordinates. The deck argument above applies.

## 5. Exact simultaneous ranges

Suppose $T(X)=L_c(X)=V$. This holds in particular for a connected sum of arbitrary closed oriented hyperbolic $n$-manifolds and a closed oriented manifold of nonnegative Yamabe invariant, either part optional. In this case $V$ is the sum of the hyperbolic volumes by [the mixed sum formula](Wedges.md) and pinching. Throughout this section require $R\ge-c$.

Prescribe any finite list of strictly convex reference domains and any finite list of spherical ends, with at least one item. Use the topology obtained by removing disjoint open balls and points from $X$, respectively. For rigidity at infinity take smooth conformal compactifications with round boundary representatives and the stated end decay. Then every mass in

$$
(2NV,\infty)
$$

occurs, and no mass below the left endpoint occurs. The endpoint itself occurs precisely for the single standard reference domain or single hyperbolic space, up to isometry with the indicated topology. In particular, multiple components at infinity or a mixture of boundary and infinity give an open ray.


More strongly one can independently prescribe on **each** end the order-$n$ tensor
$B+(2M/n)\gamma$
beyond the hyperbolic model, in the geodesic gauge of [the angular prescription theorem, (1)](../MassAndCurvature/Angular.md). Here $\gamma$ is round, $B$ is any smooth trace-free tensor, $M$ is smooth, $\theta$ is the unit position vector, and brackets denote round averages. Assume on that end

$$
M>0\ \text{pointwise if } n=3,\qquad
\langle M\rangle>|\langle M\theta\rangle|\ \text{if } n\ge4.
$$

The exact range is then the open ray whenever there is a prescribed end. Indeed hyperbolic space has zero order-$n$ correction in the round geodesic gauge.

For the upper construction choose one separate reference piece for each component. For a boundary take the small interior conformal perturbation of [Volume, §4](../GeometricInequalities/Volume.md), with the same boundary metric, positive mean curvature and mass tending to zero. For an end take the smooth-centre reference in the [last paragraph of the angular construction](../MassAndCurvature/Angular.md), using any allowed data when these are free. It has arbitrarily small absolute mass and strict scalar slack somewhere. The displayed smooth expansions there yield smooth compactification, order $e^{-nr}$ metric decay with derivatives and integrable scalar error. Each piece admits a ball where $R>-c$.

Take a closed metric $h$ on $X$ with $R_h>-c$ and volume arbitrarily close to $V$. Join all reference pieces at distinct points of $X$ by the [small neck construction, §3](../GeometricInequalities/Volume.md), working inside the strict balls. All prescribed end and intrinsic boundary data are unchanged. For $h$ rescaled to $\lambda^2h$, $\lambda\ge1$, the mass tends as the necks shrink to

$$
\sum_{\rm pieces} m_{\rm piece}+2N\lambda^n\operatorname{Vol}_h X .
$$

The convergence is uniform on compact scaling intervals since only finitely many disjoint balls are used. Given a target above $2NV$, make the limit strictly smaller at one and strictly larger at a finite upper scale. A common small neck size preserves both strict inequalities. Continuity in the scale yields the exact target. This proves simultaneous realization.

For reference curvature $-\kappa^2$ apply (1) to $\kappa^2g$. The physical mass uses $2N\kappa^2$ for the volume coefficient and equals $\kappa^{2-n}$ times the normalized one. In particular the sharp threshold becomes $2N\kappa^{2-n}V$.


## 6. The same sharp bound with drift

The topology term survives a first order scalar curvature correction, even when the drift is not a gradient. Put $p=n-2$, $\lambda=p/N$, and for a smooth one-form $\beta$ use

$$
R_\beta=R_g+2\operatorname{div}_g\beta^{\sharp_g}-\lambda|\beta|_g^2,
\qquad H_\beta=H-\beta(\nu_g).
$$

Keep the geometric data of §1, replacing the integrability and sign hypotheses by $R_\beta+c\in L^1$ and $H_\beta\ge0$. At infinity assume $|\beta|_b+|\nabla_b\beta|_b=O(e^{-\tau r})$ with the same decay exponent as for the metric. In the definitions of $D,m,b_i$ replace $R_g,H_i,\mathcal F_b(e)$ by $R_\beta,H_{\beta i},\mathcal F_b(e)+2\beta$, respectively. Denote the resulting quantities by $D_\beta,m_\beta,b_{\beta i}$.

**Then (1) holds with these replacements and the same reference constants.** In particular for $R_\beta\ge-c$ the threshold of §5 remains sharp when drift is allowed. The only way to have $m_\beta=2NT(X)$ under this pointwise bound is with $\beta=0$ and equality in §4.

Indeed on a closed manifold one has
$\int P(R_\beta)\,dV_g\ge L_c$.
This is immediate for $\sigma\ge0$. Otherwise use [the closed conformal estimate (6)](Drift.md) in the given negative Yamabe class. Its scalar $-c$ representative has volume at least $L_c$. Thus the same closed comparison applies to the host construction. With the same cutoff on the one-form the linear term in (2) simply replaces $\mathcal F_b(e)$ by $\mathcal F_b(e)+2\beta$, as all errors from changing the connection or raising an index are quadratic. This also proves existence of the corrected mass limit.

At a seam use a common normal $\nu=\partial_s$ and assume $(H_\beta)_-\ge(H_\beta)_+$. Allow jumps in every component of the one-form. Convolve it in the same coordinates as the metric. Its only unbounded divergence term is the jump in $\beta(\partial_s)$ times the mollifier. Together the singular terms of $R_\beta$ are

$$
2\big((H_\beta)_--(H_\beta)_+\big)\rho_\delta+O(1).
$$

The bounded terms include products of bounded first metric derivatives with the bounded smoothed one-form. Thus the same convergence of the negative scalar integral holds. In §3 attach the exterior with zero drift and initial mean curvature $H_\beta$, keeping the original one-form on the inside. The matching rule just proved permits precisely this jump. The perturbation for zero initial values fixes the unit normal along the boundary. This proves the inequality, including the full flow term for $H_\beta>0$.


**Equality for the signed defect.** Suppose $m_\beta=2N(T+D_\beta)$. Then $H_\beta=H_0$ on each boundary component. As in §4 attach the exact exteriors, here with zero drift. Vary the one-form by arbitrary smooth compactly supported one-forms on the resulting manifold, using common traces in Gaussian coordinates. These variations preserve the corrected matching. By stationarity of the critical integral,

$$
\int w\left(\operatorname{div}_g\eta^{\sharp_g}
-\lambda\langle\beta,\eta\rangle_g\right)dV_g=0,\qquad
w=-2NP'(R_\beta)=\left(\frac{R_\beta^-}{c}\right)^{p/2}.
$$

Thus $dw=-\lambda w\beta$ distributionally on each smooth piece, giving smoothness there by the equation. The one-sided continuous traces agree, by testing across the seams and integrating by parts (the equation gives bounded derivatives up to each side). Since $w=1$ on attached exteriors and tends to one at infinity, integration along paths gives $w>0$. In particular $w=1$ at the original boundary and $\beta=-\lambda^{-1}d\log w$ on $M$.

Set $h=w^{2/p}g$. By [conformal covariance (1)](Drift.md) one has $R_h=-c$, $H_h=H_\beta$ at the boundary, and $dV_h=P(R_\beta)dV_g$. At each end $w-1=O(e^{-\tau r})$ and is integrable by the scalar assumptions. Its first two derivatives have the same decay by the equation for $dw$. Moreover

$$
\mathcal F_b(h-b)=\mathcal F_b(e)-2\lambda^{-1}dw+O(e^{-2\tau r})
=\mathcal F_b(e)+2\beta+O(e^{-2\tau r}).
$$

Hence $m(h)=m_\beta(g)-2ND_\beta(g)=2NT(X)$, and §4 applies to $h$. Conversely an equality metric $h$ of §4 with $R_h=-c$ yields signed equality for $g=w^{-2/p}h$, $\beta=-\lambda^{-1}d\log w$ whenever $w$ is smooth positive, one on the boundary and outside a compact set. Finally if $R_\beta\ge-c$ and $m_\beta=2NT$, the nonnegative defect must vanish. This makes $w=1$ and proves the asserted pointwise rigidity.

## 7. Using higher-dimensional targets

In all the lower bounds above one may replace $T(X)$ by the potentially larger quantity

$$
T_*(X)=\sup_{\pi,F,\omega}\frac{|\langle[\omega],F_*[X']\rangle|}{\deg\pi},
$$

using the same covers but allowing any complete connected smooth target of sectional curvature at most $-1$, in any dimension, and any smooth closed $n$-form of comass at most one there. To see this, take the wedge of that target with all the hosts. For any locally smooth representative of the combined map, the projected Jacobians add pointwise. The host projections contribute at least the sum of the host volumes. The remaining projection sends the fundamental class to $F_*[X']$ by degree one of the pinch, so its volume dominates the indicated period. This gives exactly the same lower bound argument. Direct closed comparison on the covers gives $T_*\le L_c$.

To see $T_*\ge T$, apply the construction of [Wedges, §2](Wedges.md) to the original wedge. Use the map $jF$ into the smooth comparison space there, and take the sum of pullbacks of the oriented volume forms by $p_i q$ with signs chosen by the degrees. At every point at most one summand can have nonzero differential contribution, and its comass is at most one by contraction. The homotopy $qj\simeq\operatorname{id}$ gives exactly the desired sum as a period. More generally, whenever a single such period realizes $L_c(X)$ after division by the covering degree, the exact ranges in §5 follow unchanged.

## 8. The same constant for minimum slice mass

Let $X$ be closed connected oriented and $V=T_*(X)=L_c(X)>0$. In $X\times S^1$ let $\alpha$ be the slice class and $A_g(\alpha)$ the least integral cycle mass. Then

$$
\inf_{R_g\ge-c} A_g(\alpha)= V
$$

for $3\le n\le10$, with the generic regularity input in [Splitting, §1](Splitting.md). The same infimum holds in every dimension $n\ge3$ over metrics invariant under the circle translations. In the unrestricted higher-dimensional case the formula also holds within the class admitting the smooth approximation of that theorem.

Here is why the **virtual** supremum works. For any closed connected oriented $n$-manifold $S$ and map $f:S\to X$ of degree $d$, pull back a connected degree-$l$ cover of $X$ to $S$. The pullback may be disconnected. The lifted fundamental classes together map to $d[X']$ by transfer, or by counting preimages over one regular value upstairs. Apply closed comparison to the composition with $F$ on each connected component, using the pullback of any fixed metric on $S$. Adding and using the triangle inequality gives

$$
l\int_S P(R)\,dV\ \ge\ |d|\cdot|\langle[\omega],F_*[X']\rangle|.
$$

Consequently $L_c(S)\ge |d|V$. On the product the functional taking an integral hypersurface class to $V$ times its projected degree therefore satisfies (1) of [Splitting](Splitting.md). This proves the lower bound there. For invariant metrics the completed square in §3 of that proof uses only the Yamabe bound on the quotient $X$ to get quotient volume at least $V$. Horizontal projection gives the slice bound. For the upper bound take products with closed metrics on $X$ of scalar curvature above $-c$ and volume tending to $V$. The product slice is minimizing by its volume form, so these metrics belong to all three classes.


For two or more oriented hyperbolic summands as in §5, or a sum along a positive-dimensional interface under the hypotheses of [the geodesic gluing theorem](Circles.md), the common constant $V$ is the sum of the hyperbolic volumes. In the latter case use the signed sum of the two forms there, whose period realizes $L_c(X)$ already on the trivial cover. Thus §5 gives the same exact open mass ray also for those interfaces, including prescribed angular data.

In all these examples the slice infima above are **unattained**. In the invariant case equality would realize $L_c(X)$ on the quotient, impossible by the respective gluing theorem. With smooth approximation, equality would give a fiber $S$ as in [Splitting, §1](Splitting.md). Since the slice class is primitive, the fiber has projected degree of absolute value one and has scalar curvature $-c$ and volume $V$. Composing the projection with the pinch map in the first case, or the map to the two intersecting cores in the second, gives equality with at least two nonzero degrees or periods. Both are excluded by the respective comparison rigidity statements.

