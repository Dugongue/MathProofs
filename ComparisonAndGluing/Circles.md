# Exact Yamabe invariants for sums along closed geodesics and higher-dimensional submanifolds

This result uses Theorem 1.1 as stated in Stephen McCormick's preprint [*On Volume-Decreasing Maps to Negatively Curved Manifolds*, Hexagon 2701.01610v1](https://hexagonmath.org/pdf/2701.01610v1). The proof of that input has not been independently verified here. The construction of the comparison space and the closed differential forms below is independent of this input.

## 1. The formula

Let $M_1,M_2$ be closed connected oriented hyperbolic $n$-manifolds of curvature $-1$. Let $A$ be a common closed connected totally geodesic submanifold of dimension $k\ge 1$, with specified isometric embeddings and codimension $p=n-k\ge 3$. For $k=1$ the interface $A$ is a circle. Impose the following conditions.

* Both normal exponential maps embed the tubes of some radius strictly larger than $\operatorname{arsinh}2$.
* Write $\tau_i\colon \pi_1 A\to O(p)$ for the actions on the Euclidean normal factors in the lifted hyperbolic tubes. There are representations $\rho_i\colon \pi_1 M_i\to O(p)$ such that, up to orthogonal changes of frame, $\rho_1|_{\pi_1 A}=\tau_2$ and $\rho_2|_{\pi_1 A}=\tau_1$.
* For the surgery formula, both normal bundles are topologically trivial. Choose smooth trivializations and glue the two complements of open tubular neighbourhoods by the product identification of sphere bundles, with the boundary orientations reversed. Denote the resulting oriented manifold by $S$.

The second condition holds in particular for trivial normal holonomies. For oriented manifolds and a circle the bundles are automatically trivial, whereas the holonomy condition is additional.

Then, subject to the smooth comparison input,

$$
\boxed{\sigma(S)=-n(n-1)
\left(\operatorname{Vol}(M_1)+\operatorname{Vol}(M_2)\right)^{2/n}.}
$$

No conformal class attains this Yamabe invariant. We prove a simultaneous comparison inequality before using the surgery assumption. The examples in §6 work in every dimension $n\ge 4$ and for every $1\le k\le n-3$.

## 2. Two intersecting cores in a complete hyperbolic manifold

Use the hyperboloid model. Put $m=k+2p$. For each $i$ extend the action of $\pi_1 M_i$ on the hyperboloid $\mathbb H^n$ by the orthogonal representation $\rho_i$ in $p$ extra spacelike dimensions. This produces a complete hyperbolic $m$-manifold $B_i$ containing $M_i$ totally geodesically with a smooth nearest projection $P_i:B_i\to M_i$. Indeed upstairs projection is equivariant, so freeness and proper discontinuity follow from the action on $\mathbb H^n$. In normal polar coordinates the metric is

$$
dr^2+\sinh^2 r\,d\theta^2+\cosh^2 r\,g_{\mathbb H^n},
$$

so the projection has norm $1/\cosh r$.

The shared local model is the quotient by $\pi_1 A$ of

$$
(x,u,v)\longmapsto
\left(\sqrt{1+|u|^2+|v|^2}\,x,\ u,\ v\right)\in\mathbb H^m,
\quad x\in\mathbb H^k,\quad u,v\in\mathbb R^p.
$$

The group acts on $x$ by the deck action and on $u,v$ by $\tau_1,\tau_2$. Indeed the lift of a totally geodesic embedding is an isometry onto a hyperbolic subspace, so the fundamental group injects and the stabilizing action splits orthogonally. In the circle case $\mathbb H^1$ is the arclength line. The first core has $v=0$, the second $u=0$. In the corresponding core coordinates the two projections are

$$
P_1=(x,U),\quad U=\frac{u}{\sqrt{1+|v|^2}},
\qquad
P_2=(x,V),\quad V=\frac{v}{\sqrt{1+|u|^2}}.
$$

Set $a=|U|$, $b=|V|$. These are the hyperbolic sines of the respective projected distances from $A$ in the model, and $ab<1$.

Fix $R>2$ with $\operatorname{arsinh}R$ inside the embedded radii. The region $a<R$ embeds in $B_1$ as the full inverse image by $P_1$ of the corresponding open tube. This follows from the embedded tube and the prescribed representation on the extra normal factor. Similarly $b<R$ embeds in $B_2$. Remove from $B_1$ the subset of this model with $b\ge R$, and from $B_2$ the subset with $a\ge R$. The removal sets are closed since, for example, $b\ge R$ implies $a\le 1/R$. Glue the remaining open manifolds $D_1,D_2$ by the model isometry on

$$
O=\{a<R,\ b<R\}.
$$

Call the result $Y$. Both original cores survive and meet precisely in $A$. The domains are connected since moving toward a core by shrinking its extra normal coordinate at fixed nearest projection preserves the domain. For example, at fixed $U$ the function $b=|v|/\sqrt{1+(1+|v|^2)|U|^2}$ increases with $|v|$.

Here are details of the topology and completeness. Choose a smooth step $\eta$ equal to zero for $a\le 1$ and one for $a\ge 2$, nondecreasing in between. On $O$ put $h=\eta(a)$, on $D_1\setminus O$ put $h=1$, and on $D_2\setminus O$ put $h=0$. This is smooth near both frontiers since $b$ near $R$ forces $a<1$. It separates any pair of points which have no common domain, proving Hausdorffness. Its gradient is bounded because $\operatorname{arsinh}a$ is a projected distance and the step varies only on $1\le a\le 2$.

For a Cauchy sequence the values of $h$ converge. If the limit is positive, sufficiently short joining paths for the tail stay where $h$ is bounded away from zero, hence inside $D_1$. The tail is Cauchy in $B_1$ and cannot converge to its removed set, since $h=0$ on the retained side near $b=R$. If the limit is zero, use $D_2$ and the fact that $h=1$ near $a=R$. Thus $Y$ is complete. Its metric has constant curvature $-1$ throughout by the open isometric gluing.

## 3. Closed forms with a simultaneous comass bound

We construct smooth closed $n$-forms $\alpha_i$ on $Y$ restricting to the volume form on their own core and to zero on the other. For all signs they satisfy

$$
\left\|\varepsilon_1\alpha_1+\varepsilon_2\alpha_2\right\|_{\rm comass}\le 1,
\qquad \varepsilon_i\in\{-1,1\},
$$

strictly off the union of the cores. Comass is the supremum of absolute values on orthonormal $n$-frames.

Choose a smooth nonincreasing cutoff $\chi$ equal to one on $[0,1]$ and zero on $[2,\infty)$, with $|\chi'|\le 2$. On $D_1$ use $P_1$ outside the model and modify it on $O$ to

$$
Q_1=(x,\chi(b)U).
$$

Use $Q_2=(x,\chi(a)V)$ symmetrically on $D_2$. These formulas match the original projections at the outer boundaries of their base tubes by $ab<1$, and are equivariant for the normal actions. Define $\alpha_i=Q_i^*dV_{M_i}$ on $D_i$ and extend by zero. For example $\alpha_1$ vanishes for $b\ge 2$ in $O$ because there $Q_1$ lands in $A$. This gives a smooth closed extension across the frontier $b=R$ in $D_2$. The restrictions to the cores follow directly.

To estimate $\alpha_1$, postcompose $P_1$ with radial scaling $U\mapsto\chi(b)U$ at first treating the scale as fixed. Scaling by any constant in $[0,1]$ is nonexpanding in the core metric with $r_0=|U|$

$$
(1+|U|^2)g_{\mathbb H^k}
+\frac{dr_0^2}{1+|U|^2}+|U|^2 d\theta^2.
$$

The fixed-scale differential thus has norm at most $1/\sqrt{1+|v|^2}$. Varying the scale adds a rank-one term of norm bounded by

$$
|\chi'(b)|\,|U|\,\|db\|
\le |\chi'(b)|\,\frac{|u|}{\sqrt{1+|v|^2}}
\frac{\sqrt{1+b^2}}{\sqrt{1+|u|^2}}.
$$

For the last factor use $b=\sinh d(P_2,A)$ locally and the norm of $dP_2$. More precisely,

$$
\|db\|=\frac{\sqrt{1+b^2}}{\sqrt{1+|u|^2}}
$$

where $b>0$, by the normal polar metric.

Since a rank-one perturbation can enlarge at most one singular value above the original operator norm (restrict to its kernel), on $1\le b\le 2$ we have

$$
\|\alpha_1\|_{\rm comass}
\le\frac{1+2\sqrt{1+b^2}}{(1+|v|^2)^{n/2}}
\le\frac{1+2\sqrt{1+b^2}}{(1+b^2)^2}
\le\frac{1+2\sqrt{2}}4<1.
$$

Here $n\ge 4$ and $|v|\ge b$. Elsewhere the projection estimate or vanishing gives the bound, strict off the first core. The same argument applies to $\alpha_2$.

For the simultaneous estimate, at a point of $O$ choose two orthonormal angular directions $e_1,e_2$ in the $u$ variables perpendicular to $u$. They exist since $p\ge 3$. If $u=0$, choose any two orthonormal directions there. In the hyperboloid model these are Euclidean unit directions orthogonal to all the remaining variables and the radial direction. The form $\alpha_1$ contains their two dual covectors as wedge factors whenever it is nonzero, since the differential sends these angular directions to angular directions and sends their orthogonal complement perpendicular to them. The form $\alpha_2$ annihilates both directions. These assertions at $u=0$ also follow by differentiation there, since the cutoff in $a$ is then constant.

On a unit simple $n$-vector spanning a plane $E$, write $s_j=|\operatorname{proj}_E e_j|$ and $t_j=|\operatorname{proj}_{E^\perp} e_j|$. The absolute evaluation of $\alpha_1$ is bounded by $\|\alpha_1\|_{\rm comass}s_1s_2$ by contracting the vector first by the two covectors. The corresponding bound for $\alpha_2$ is $\|\alpha_2\|_{\rm comass}t_1t_2$, by applying the same argument to its Hodge dual on $E^\perp$ using any local orientation. Now $s_1s_2+t_1t_2\le 1$ by Cauchy–Schwarz. This proves the desired bound, including strictness off both cores.

## 4. Comparison for arbitrary maps

Write $c=n(n-1)$ and $L_c(N)=(\max(0,-\sigma(N))/c)^{n/2}$. For any closed connected oriented $n$-manifold $N$ and any continuous $F:N\to Y$ we have

$$
L_c(N)\ge \left|\langle[\alpha_1],F_*[N]\rangle\right|
+\left|\langle[\alpha_2],F_*[N]\rangle\right|.
$$

Indeed choose signs realizing this sum and integrate the signed form over any smooth representative of $F$. Section 3 bounds the result by its volume counted with multiplicity. McCormick's Theorem 1.1 bounds the infimum of those volumes by $\operatorname{Vol}_g(N)$ whenever $R_g\ge-c$. The infimum of the latter volumes equals $L_c(N)$ by the Yamabe quotient, Hölder and rescaling unit-volume Yamabe metrics, as detailed in [the point identification argument, §4](Wedges.md).

If a metric with $R_g\ge-c$ has volume equal to the positive right side, the equality statement of the smooth theorem gives a totally geodesic isometric immersion representing $F$. By strictness of the comass bound its image lies in the union of the two cores. It cannot lie entirely in $A$ by dimension. Near a point outside $A$ the immersion is into just one core. Every point of $N$ can be reached from this point by a geodesic, so total geodesicity and completeness of the core force the entire image into it. Consequently one of the two pairings must vanish.

## 5. Surgery and trees of submanifolds

For $N=S$ there is a map $F$ through $M_1\cup_A M_2\subset Y$ with

$$
F_*[S]=[M_1]+[M_2]\quad\text{in }H_n(Y;\mathbb Z),
$$

where the classes on the right are pushed forward by inclusion. In each tubular collar send the boundary sphere onto its base point in $A$ and interpolate the radius up to the unchanged outer boundary. The two maps agree on the surgery seam. In the union the top homology splits as the sum of that of the two pieces by Mayer–Vietoris, since $k\le n-3$. At an ordinary point away from each tube the map has local degree one, giving the displayed class. Hence the two pairings are precisely the two hyperbolic volumes.

Conversely, [Petean and Yun, Theorem 1(a)](https://arxiv.org/pdf/math/9808052) gives

$$
L_c(S)\le L_c(M_1)+L_c(M_2)
\le \operatorname{Vol}(M_1)+\operatorname{Vol}(M_2).
$$

Here the individual Yamabe invariants are negative by the smooth comparison input applied to the identity of each hyperbolic manifold, using the ordinary degree bound. Both comparisons are therefore sharp. Attainment of $\sigma(S)$ would give a Yamabe metric rescaled to $R=-c$ and volume $L_c(S)$, violating §4 since both pairings are nonzero.

**Finite trees.** The same formula with the sum over all vertices holds for successive gluings along a finite tree with at least one edge. Take closed oriented hyperbolic $n$-manifolds at the vertices and interfaces of the same dimension $k$ on the edges with the preceding assumptions. Require pairwise disjoint enlarged tubes at each vertex and one orthogonal representation $\rho_i$ per vertex compatible with all incident edges. Use orientation-reversing boundary identifications as before.

Indeed the modifications in $B_i$ for different edges lie over disjoint tubes by $P_i$. Gluing introduces no triple intersections. One can also build the complete manifold one edge at a time, joining two components. At each step the same truncated domains and separating function of §2 work on the two complete manifolds already obtained, since the unused tube models are intact. The connectedness argument applies on each modified piece, and the previous overlaps are untouched. The forms at a vertex are modified separately over its disjoint tubes and extended by zero as above. At most two forms participate in each local estimate, so all signed sums still have comass at most one, strictly less away from the cores. The pinch map has the sum of the vertex classes by iterating Mayer–Vietoris. This gives the lower bound and forces any realizing immersion into one core as before. Iterating the surgery upper bound supplies the reverse inequality. At each stage the lower bound for the corresponding subtree ensures negative Yamabe invariant.

## 6. Examples in every allowed dimension

Here is one construction with trivial normal holonomy. Over $K=\mathbb Q(\sqrt 2)$ put $d=1+\sqrt 2$, $b_0=d^2-1$ and use

$$
-b_0 X_0^2 + X_1^2+\cdots+X_n^2 .
$$

This form and its restriction through coordinate $k$ have positive definite conjugates. Use the standard cocompact arithmetic lattice construction for such admissible forms over a totally real field of degree greater than one, as in [Kolpakov, Reid and Slavich, *Embedding arithmetic hyperbolic manifolds*, §5](https://arxiv.org/pdf/1703.10561). Take a torsion-free finite-index subgroup $\Gamma$ of the orientation and sheet preserving integral group, using Selberg's lemma. Let $H<\Gamma$ be the subgroup fixing each of the last $p$ coordinate vectors. It acts cocompactly on the coordinate $\mathbb H^k$ by the same arithmetic construction for $k\ge 2$, since it has finite index in the corresponding block group. For $k=1$ the block group contains the translation

$$
\begin{pmatrix}d&1\\ b_0&d\end{pmatrix},
$$

a positive power of which belongs to $H$. Thus $A=\mathbb H^k/H$ is closed in every case.

For any prescribed finite tube radius choose a compact subset of the closed tube over a compact fundamental set on the axis or subspace, meeting every $H$-orbit of the tube. By proper discontinuity only finitely many $\gamma\in\Gamma$ translate this compact subset to meet itself. For each of these outside $H$ some last coordinate vector is moved, which is detected by reducing the integral matrices modulo a suitable nonzero proper ideal. Requiring the last vectors fixed under those finitely many reductions gives a finite-index subgroup $\Gamma'$ containing $H$ and excluding all the offending elements. If a translate of the tube by an element of $\Gamma'$ meets the tube, left and right multiplication by elements of $H$ reduce it to one of the finitely many tested elements, hence the original element belongs to $H$. This embeds the required tube in $\mathbb H^n/\Gamma'$ with trivial normal holonomy.

Two such quotients containing this same $A$ satisfy the conditions using trivial $\rho_i$. Their volumes can even be chosen different. Keeping $H$ fixed, make the required radius in the second quotient so large that the volume of its embedded tube exceeds the entire volume of the first. This is possible by the normal polar metric in §2 with $\mathbb H^k$ in place of $\mathbb H^n$.

