# A fixed six-manifold with arbitrarily expensive unit charge

For a parametrized embedded sphere $i:S^2\hookrightarrow M$, call $\deg(f i)$ the charge of a smooth map $f:M\to S^2$. Fix any smooth metric on $M$ and the round target. Write
$$
I_p(i,h)=\inf_{\deg(f i)=h}\int_M |df|^p,\qquad 0<p<\infty,
$$
using the Hilbert–Schmidt norm, Riemannian volume and empty infimum $+\infty$.

**Theorem.** One closed simply connected stably parallelizable six-manifold with free $H_2$ and vanishing $H_3$ has a quadratic family of primitive sphere classes $i_{e,t}$ and a fixed sphere $B$. For a universal enumeration of partial computable functions $\varphi_e\colon \mathbb N\rightharpoonup\mathbb N$ the following hold.

* Charge one is possible exactly when $\varphi_e(t)$ halts. Every charge-one map then has degree **exactly** $\varphi_e(t)$ on $B$.
* For each integer $h\ne\pm1$ a **single smooth map** has charge $h$ at every mark. In particular the costs for charges two and three are bounded independently of both parameters.
* For $p\ge2$ some constant $c_p>0$ independent of the mark satisfies

$$
I_p(i_{e,t},1)\ge c_p\max(1,e,t,\varphi_e(t))^{p/2}
$$

on all halting inputs. For $0<p<2$ the infimum is zero in every nonempty sector.

For $0<p\le4$ the same infima result if one prescribes **any particular smooth restriction** of the given degree. Thus the gap at exponent two holds even with identity boundary values.

Given any total computable rate $g\colon \mathbb N\to\mathbb N$, choose an index $e$ for $(1+t)(1+g(t))$. A retraction then exists for **every** $t$, yet the unit-charge cost eventually exceeds $g(t)$ for each fixed $p\ge2$ and each fixed metric. No total computable function of $(e,t)$ bounds this cost on all halting inputs. Indeed take $g(t)$ to be the maximum of a proposed bound over indices at most $t$.

## Recording the output and supplying the other charges

We modify [the single-sphere construction](../DecemberTheoremsAndApplications/SphereRetractions.md). The [six-manifold realization](../DecemberTheoremsAndApplications/SpinSix.md) supplies $M$ for a fixed list of homogeneous integral quadratics. The first block of cohomology coordinates of pullbacks of the generator of $H^2(S^2)$ ranges over precisely their integral common zeros. Every solution occurs with the remaining coordinates zero. Each first-block coordinate is a degree on a fixed sphere by Hurewicz and general position. Continuous maps can be smoothed within their homotopy classes.

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://math.mit.edu/~poonen/slides/h10.pdf) applied to the graph, choose one integral polynomial with
$$
\exists Z\in\mathbb Z^k\quad P(b,c,y,Z)=0
\quad\Longleftrightarrow\quad b,c,y\in\mathbb N,\quad\varphi_b(c)\downarrow=y.
$$
Homogenize a circuit for $P=0$ with coordinate $a$, multiplying the final zero equation by $a$. All equations are homogeneous quadratics, hold at the origin, and at $a=1$ enforce exact evaluation with output zero. Retain input $y$ and take its dual sphere as $B$.

Adjoin
$$
ar=b^2+c^2,\qquad a\ell=r^2,\qquad as=0,\qquad
s^2=2\sum_{j=1}^4 U_j^2+3\sum_{j=1}^4 V_j^2 .
$$
Use the homology vector evaluating by
$$
\lambda_{e,t}=(1+e^2+t^2)a-2eb-2tc+r+s .
$$
The coefficient of $r$ proves primitivity. The vectors are the effective inputs. Any smooth embedded representatives work.

When $a=0$ we have $b=c=r=0$ and the charge is $s$. The last equation excludes $s=\pm1$. It allows every other $s$, since for $|s|\ge2$ we can write $s^2=2A+3D$ with $D=0$ for even $s$ and $D=1$ for odd $s$, and apply the four-square theorem twice. The zero solution handles zero. Setting the entire circuit block to zero makes these solutions independent of $e,t$.

When $a\ne0$ we have $s=0$. Charge one forces
$$
a=a^2+(b-ea)^2+(c-ta)^2 .
$$
Thus $a=1,b=e,c=t$ and the degree on $B$ equals the machine output. Conversely a halting computation supplies a solution with those coordinates, $r=e^2+t^2,\ell=r^2$ and zero in the $s,U,V$ block. A reflection relates the signs of unit charge. A degree-one restriction is homotopic to the identity, and the embedding has the homotopy extension property.

## A global lower bound and concentration below exponent two

For each of the fixed coordinate spheres for $a,b,c,y$, let $\eta$ be a smooth closed four-form representing its Poincaré dual. With $\omega$ a unit-integral area form on the target, the absolute value of the corresponding degree is
$$
\left|\int_M f^*\omega\wedge\eta\right|
\le C\int_M |df|^2
\le C\,\operatorname{vol}(M)^{1-2/p}\left(\int_M|df|^p\right)^{2/p}
$$
for $p\ge2$. Take the largest of the four constants. This estimate uses fixed forms, so no geometry of the varying embeddings enters it.

For $p<2$, postcompose one representative by a smooth degree-one map constant outside a cap of radius $\delta$. Such a map has derivative at most $C/\delta$ by rescaling a smooth disk map constant near the boundary. Rotate the input of this cap map uniformly. Each target point then lies in the active region with probability $O(\delta^2)$. Integration over rotations bounds the mean new energy by $C_p\delta^{2-p}\int_M|df|^p$. Some rotation achieves at most this value and degree is unchanged.

## Exact prescribed restrictions

Fix a smooth embedding and one smooth representative $f$. In normal coordinates around the sphere first replace $f$ on a tube of radius $\rho$ by its restriction pulled back along the projection. Interpolate on the annulus up to $2\rho$ by radially shrinking the normal vector with a smooth cutoff. The derivative stays bounded independently of $\rho$ since the derivative of the cutoff is multiplied by the normal vector. The volume is $O(\rho^4)$.

Inside the smaller tube apply a fixed smooth homotopy between the two degree-$h$ restrictions, constant near both ends, with parameter depending only on the normal radius $r$. Tangential energy costs $O(\rho^4)$. For $p<4$ a transition on $[\rho/2,\rho]$ costs $O(\rho^{4-p})$ in radial energy. For $p=4$ use a smooth transition in $\log(\rho/r)/\log(1/\rho)$ on $[\rho^2,\rho]$. The radial cost is at most a constant times
$$
\log(1/\rho)^{-4}\int_{\rho^2}^{\rho}\frac{dr}{r}
=\log(1/\rho)^{-3}.
$$
Use the prescribed map all the way to the core. Each modified map is smooth, and the added cost tends to zero for the fixed representative. Taking infima proves the assertion without any uniform estimates on collars or homotopies.

This is a written argument for smooth maps. It does not assign a trace or an integral charge to arbitrary weak Sobolev limits.
