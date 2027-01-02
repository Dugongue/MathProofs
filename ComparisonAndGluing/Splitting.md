# Sharp hypersurface mass and global splitting

A smooth approximation argument for a lower bound on mass has a rigidity consequence. At equality the second fundamental forms of the approximating minimizers tend to zero in $L^1$. This rules out singularities of a limiting minimizer even when the original metric has no genericity assumption.

Assuming the comparison and regularity results cited below, this answers [Chen and Jin, Questions 4.1 and 4.2](https://arxiv.org/pdf/2608.24057#page=13) affirmatively for $3\le n\le10$. Their Theorem 1.2 treats dimension three. [McCormick, §§10.4–10.5](https://hexagonmath.org/pdf/2701.01610v1#page=41) gives the mass comparison and asks about equality. The argument separates the geometric splitting theorem from the preprint inputs.

## 1. A mass theorem from a Yamabe bound

Let $(Y^{n+1},g)$ be closed, connected and oriented, $n\ge3$, and put

$$
c=n(n-1),\qquad R_g\ge-c.
$$

For $\alpha\in H_n(Y,\mathbb Z)$ let $A_g(\alpha)$ be the minimum mass of integral cycles representing $\alpha$. Write $\sigma(S)$ for the supremum of the Yamabe constants over all conformal classes on a closed $n$-manifold $S$.

**Theorem.** Suppose a homomorphism $L:H_n(Y,\mathbb Z)\to\mathbb R$ satisfies

$$
\sigma(S)\le -c\,|L([S])|^{2/n}
\tag{1}
$$

for every smooth, closed, connected, oriented embedded hypersurface $S\subset Y$ with $L([S])\ne0$. Suppose $g$ is a smooth limit of metrics with smooth minimizing supports in $\alpha$, allowing the constant sequence. Then

$$
A_g(\alpha)\ge |L(\alpha)|.
\tag{2}
$$

If $A_g(\alpha)=|L(\alpha)|>0$, then $Y$ is isometric to

$$
(S\times\mathbb R,h+dt^2)/\langle (x,t)\mapsto(\phi x,t+b)\rangle,
\qquad b>0,
\tag{3}
$$

where $\operatorname{Ric}_h=-(n-1)h$ and $\phi$ is an orientation-preserving isometry of finite order. The class $\alpha$ is a nonzero integral multiple of the fiber, and $\operatorname{Vol}_h(S)=|L([S])|$. Every minimizing integral cycle in $\alpha$ is a finite sum of fibers with integer multiplicities of one sign. Conversely these metric, volume and class conditions imply equality.

For nonzero $\alpha$ the approximation hypothesis follows for $3\le n\le10$ from [Chodosh, Mantoulidis, Schulze and Wang, Theorem 1.2](https://arxiv.org/pdf/2506.12852#page=4), used here as stated in their preprint. Its dimension bound $n+1\le11$ concerns the ambient manifold. No general smooth approximation assertion for $n\ge11$ is needed or made.

### A defect estimate

Consider a smooth connected closed oriented embedded stable minimal hypersurface $S$ with second fundamental form $B$. It is two-sided. Set $A=\operatorname{Vol}(S)$ and $D=|L([S])|>0$. Take a positive Yamabe minimizer $u$ in the induced conformal class, normalized by $\int_S u^p=A$, where

$$
p=\frac{2n}{n-2},\qquad a=\frac{4(n-1)}{n-2}.
$$

Stability and the Gauss equation give

$$
\int_S(2|\nabla u|^2+R_Su^2)
\ \ge\ \int_S(R_g+|B|^2)u^2.
$$

Indeed $R_S=R_g-2\operatorname{Ric}_g(\nu,\nu)-|B|^2$ and the stability potential is $\operatorname{Ric}_g(\nu,\nu)+|B|^2$. The Yamabe numerator with coefficient $a$ is bounded above by $-cD^{2/n} A^{1-2/n}$ by (1). Thus

$$
\begin{aligned}
&\int_S (R_g+c+|B|^2)u^2
 +(a-2)\int_S|\nabla u|^2
 +c\left(A-\int_S u^2\right)\\
&\hspace{15mm}\le c A\left(1-(D/A)^{2/n}\right)
 \le c(A-D).
\end{aligned}
\tag{4}
$$

The terms on the left are nonnegative by the scalar bound and Hölder. This first gives $A\ge D$, justifying the last inequality. If $A=D$, then $u=1$, $B=0$, $R_S=-c$ by the Yamabe equation, and $\sigma(S)=-cA^{2/n}$.

For $s\ge0$ the function $1+\frac2p(s^p-1)-s^2$ dominates $\kappa_p(s-1)^2$ for some $0<\kappa_p\le1$. Its only zero is a nondegenerate minimum at $1$, and the ratio tends to infinity at infinity. Integration gives $\kappa_p\|u-1\|_2^2\le A-\int_Su^2$. If $\operatorname{Ric}_g\ge-Kg$ with $K\ge0$, stability tested at $1$ gives $\int_S |B|^2\le KA$. Consequently

$$
\int_S |B|
\le \sqrt A\,\|uB\|_2+\|B\|_2\|1-u\|_2
\le \left(\sqrt c+\sqrt{K/\kappa_p}\right)\sqrt{A(A-D)} .
\tag{5}
$$

For $D=0$, the final bound follows directly from the constant stability test.

### Passage through a singular limit

Choose metrics $g_j\to g$ smoothly with smooth minimizing supports in $\alpha$. Constant rescalings tending to one ensure $R_{g_j}\ge-c$ and preserve minimization. By uniform metric comparison the minimizing masses $A_j$ converge to $A_g(\alpha)$.

Write a minimizing cycle $T_j$ as the sum of disjoint connected oriented components $S_{ji}$ with positive multiplicities $m_{ji}$, choosing orientations accordingly. Each component minimizes in its own class, by replacement, so is stable. With $A_{ji}$ and $D_{ji}$ as above,

$$
A_j=\sum_i m_{ji}A_{ji}\ge\sum_i m_{ji}D_{ji}\ge |L(\alpha)|.
$$

This proves (2). At nonzero equality, (5), a uniform Ricci lower bound and Cauchy–Schwarz yield

$$
\sum_i m_{ji}\int_{S_{ji}}|B_{ji}|
\le C\sqrt{A_j(A_j-|L(\alpha)|)}\longrightarrow0.
\tag{6}
$$

By integral current compactness a subsequence converges to a cycle $T$ in $\alpha$. Indeed the periods against closed forms pass to the limit, and $H_n(Y,\mathbb Z)\cong H^1(Y,\mathbb Z)$ is torsion free. Lower semicontinuity and convergence of the minima show that $T$ minimizes and its mass is the limit of the masses.

Here are details of the regularity argument. We use the interior theory of codimension-one minimizing currents, in particular the singular dimension bound $n-7$ and local graphical convergence on the regular part. See [Chodosh, Mantoulidis and Schulze, §§2.1–2.2 and Lemma 2.4](https://arxiv.org/pdf/2302.02253#page=6). The local argument also works for smoothly convergent metrics. On a coordinate ball a minimizing cycle is the boundary of an integer-valued function of bounded variation, hence a sum of nested perimeter-minimizing boundaries by coarea and replacement. Every layer meeting a smaller concentric ball costs a fixed positive mass by monotonicity. Thus only boundedly many such layers occur under a uniform mass bound. After passing to subsequences the sets converge locally in measure, with convergence of perimeter on interior balls whose spheres have zero limiting mass. The upper bound for this last assertion follows by replacing inside a nearby sphere by the limit set, choosing the sphere by coarea so that the joining cost tends to zero, then shrinking the intervening annulus. The lower bound is semicontinuity. These arguments are unchanged by smooth metric convergence. Where the limiting support is smooth, each nontrivial limiting layer there is a single multiplicity-one sheet, since there is no loss of mass by cancellation. Interior regularity for multiplicity one and the minimal graph equation give smooth convergence on smaller patches. This use of layers avoids applying multiplicity-one regularity directly to a multiple current.

By (6) every regular patch of $T$ is totally geodesic. Take a tangent cone at any support point. Rescalings converge smoothly in sheets over the regular part of the cone by the same interior argument. Its regular part is therefore flat. Each connected regular component is open in a linear hyperplane through the vertex, since the radial direction is tangent. Its relative boundary in that hyperplane lies in the singular set. A closed set of Hausdorff dimension at most $n-7$ cannot disconnect an $n$-plane, so the closure of this component contains the entire plane. Two distinct such planes would give an $(n-1)$-dimensional intersection of singular points. The regular part is dense, hence the cone has planar support.

Finally decompose $T$ locally into the nested minimizing boundaries just described. Along the chosen blow-up sequence each layer through the point has a nonzero tangent boundary supported in that plane, by monotonicity and convergence of perimeter. Such a boundary of a set has multiplicity one, since the set is constant on each open half-space. Each layer is smooth at the point by interior regularity. Nested sheets touching there coincide locally by the strong maximum principle. Thus $T$ has smooth support.

### From the first fiber to the whole metric

All components of $T$ now achieve equality in (4), with nonzero $L$ of one sign, by additivity of mass and the triangle inequality. Each component $S$ is two-sided and minimizes in its own homology class. Since $\sigma(S)=-cA^{2/n}<0$, [Moraru, Theorem 3](https://arxiv.org/pdf/1309.1050#page=4) gives a product neighborhood with Einstein fiber metric $h$. Its scalar curvature is $-c$, so $\operatorname{Ric}_h=-(n-1)h$.

Fix one such $S$, choose a unit normal $\nu$, and put $E_t(x)=\exp_x(t\nu_x)$. On the maximal open interval around zero on which the slices are embeddings and $E^*g=h+dt^2$, suppose there is a finite endpoint $s$. Continuity makes $E_s$ a totally geodesic isometric immersion. Two different sheets cannot meet transversely there, since transverse crossings persist under small perturbations. Tangent sheets agree locally by uniqueness of geodesics. The compact immersion thus covers its embedded image. If two preimages at a point have the same velocity $\partial_t E_s$, uniqueness of the normal geodesic back to time zero makes them identical. A nontrivial covering would therefore be two-sheeted with opposite velocities. Because the ambient orientation is fixed and the frames obtained from $S$ and the velocity retain their orientation, the two sheets would induce opposite currents. This contradicts $L((E_s)_*[S])=L([S])\ne0$. Hence $E_s$ embeds. It is homologous to $S$ with equal area, so is again minimizing, and Moraru's theorem extends the product past $s$. This proves the assertion for all real times.

The resulting local isometry $E:S\times\mathbb R\to Y$ is a covering by completeness. The Ricci tensor has a one-dimensional kernel, and its orthogonal complement is exactly the fiber distribution. Two slice images meeting at one point therefore agree, by total geodesicity and completeness. Whenever $E_b(S)=S$, the return isometry $\psi=E_b:S\to S$ preserves orientation because $L([S])\ne0$. The normal velocities agree as well, so $E_{t+b}=E_t\circ\psi$ for all $t$. The return times form a discrete subgroup of $\mathbb R$ by the tubular neighborhood theorem. It is nontrivial, since otherwise the covering would be injective and $Y$ noncompact. Taking its positive generator $b$ gives (3) with $\phi=\psi^{-1}$. Negative Ricci curvature rules out nonzero Killing fields by Bochner's formula. The isometry group is a compact Lie group, hence finite.

Every other component of $T$ also has a product neighborhood, so is tangent to the same fiber distribution and is a fiber. This proves $\alpha=k[S]$ for some nonzero integer $k$. The horizontal volume form of (3) descends to a closed form of comass one. Up to sign its period on $\alpha$ equals the minimizing mass. Every minimizer is therefore horizontal with the same orientation almost everywhere. To see that this forces a sum of fibers, in a product chart write the horizontal current as a positive measure acting on the coefficient of the coordinate horizontal volume form. Closedness makes all its horizontal distributional derivatives zero. It is thus Lebesgue measure in the horizontal variables times a measure in the transverse variable. At a non-atom of the transverse measure its $n$-density is zero, so integer rectifiability forces the transverse measure to be atomic with integer weights. These weights agree along each connected fiber, and finite mass gives only finitely many fibers. Conversely the same closed form proves minimality of any such sum, establishing the converse.

## 2. Negative curvature, with no target dimension restriction

Assume [Stephen McCormick, *On Volume-Decreasing Maps to Negatively Curved Manifolds*, Hexagon 2701.01610v1, Theorem 1.1](https://hexagonmath.org/pdf/2701.01610v1#page=3), as stated. Its proof is an external preprint input. Let $F:Y\to P$ be continuous, where $P$ is complete and connected with sectional curvature at most $-1$. Let $\omega$ be a smooth closed $n$-form on $P$ of comass at most one. Under the dimension or approximation hypotheses above,

$$
A_g(\alpha)\ \ge\ |\langle [\omega],F_*\alpha\rangle|.
\tag{7}
$$

At nonzero equality (3) holds with $h$ hyperbolic. Moreover $F$ is homotopic on all of $Y$ to the map induced by a totally geodesic isometric immersion $Q:S\to P$ satisfying

$$
Q\circ\phi=Q,\qquad Q^*\omega=\pm dV_h.
$$

Indeed put $L(\alpha)=\langle[\omega],F_*\alpha\rangle$. For a hypersurface $S$ with $D=|L([S])|>0$, any smooth map homotopic to $F|_S$ has integrated $n$-Jacobian at least $D$ by comass. Thus every metric on $S$ with scalar curvature at least $-c$ has volume at least $D$ by McCormick. In any conformal class the constant scalar curvature Yamabe minimizer must have negative scalar curvature, as otherwise arbitrarily small constant rescalings violate this volume bound. Normalize its scalar curvature to $-c$. Its Yamabe constant is $-c$ times its volume to the power $2/n$, proving (1). At equality the fiber itself has volume $D$ and scalar curvature $-c$. Equality in McCormick's theorem gives the claimed hyperbolic metric and immersion $Q\simeq F|_S$. Equality in the comass integral gives the pointwise identity.

For the global homotopy, lift $F$ from the universal cover $\widetilde S\times\mathbb R$ to $\widetilde P$, with equivariance homomorphism $\rho$ of the deck groups. Lift the fiber homotopy at $t=0$ to obtain $\widetilde Q$ equivariant for the subgroup $\Gamma=\pi_1 S$. A generator over the base acts by $\tau(x,t)=(\widetilde\phi x,t+b)$. The two immersions

$$
\widetilde Q(x),\qquad \rho(\tau)^{-1}\widetilde Q(\widetilde\phi x)
$$

are both $\Gamma$-equivariant since $\tau$ normalizes $\Gamma$. They coincide. In fact, join them by pointwise constant-speed geodesics in the simply connected complete nonpositively curved target. Along this equivariant homotopy $q_s$, the energy on $S$ is convex and stationary at both ends, since both maps are totally geodesic. For clarity, with $V=\partial_s q_s$ the second derivative of the half-Dirichlet energy is at least

$$
\int_S \left(|\nabla V|^2+\sum_i |V\wedge dq_s(e_i)|^2\right)
$$

by the curvature bound, for an orthonormal frame $e_i$. It vanishes, and rank at least two at the first endpoint forces $V=0$ there. Hence $\widetilde Q$ extended constantly in $t$ has full equivariance. Geodesic interpolation with the original lift of $F$ descends to the required homotopy.

### Degree and the slice class

If $P=M^n$ is closed and oriented, use $\omega=dV_M$ and write $F_*\alpha=d[M]$. Then

$$
A_g(\alpha)\ge |d|\operatorname{Vol}(M).
$$

Nonzero equality forces $M$ hyperbolic, $Q$ a Riemannian covering, and $\phi$ a deck transformation. If $\alpha=k[S]$, the covering has $|d|/|k|$ sheets. In particular $|d|=1$ gives the ordinary product $M\times(\mathbb R/b\mathbb Z)$.

Take $Y=M\times S^1$, $M$ hyperbolic, $F$ the projection, and $\alpha$ the oriented slice class. Since $d=1$, equality gives a product isometry preserving $\alpha$ by identifying the fiber via $Q$. Conversely a product isometry preserving $\alpha$ gives equality by the slice and its volume form. Every minimizing integral cycle in that class is a single oriented fiber. This proves the asserted form of Chen–Jin rigidity, including when smoothness of a minimizing cycle for the given metric was unknown at the outset.

### Mixed degrees

Let $F:Y\to\bigvee_{i=1}^r M_i$ map to a finite wedge of closed connected oriented $n$-manifolds with sectional curvature at most $-1$. Let $d_i(\alpha)$ be the coefficient of $[M_i]$ after projecting $F_*\alpha$ to that summand. With the same preprint inputs,

$$
A_g(\alpha)\ge \sum_i |d_i(\alpha)|\operatorname{Vol}(M_i).
$$

**The inequality is strict if at least two coefficients are nonzero.** For the proof, choose signs $\epsilon_i$ matching the coefficients at $\alpha$ and apply (1) with $L=\sum_i\epsilon_i\operatorname{Vol}(M_i)d_i$. The [point identification theorem](Wedges.md) gives (1) by the same Yamabe normalization, since the integrated Jacobian dominates the sum of the absolute degree terms by the area formula on the separate branches. Nonzero equality gives (3) and forces equality in that theorem on a fiber. Its map is therefore homotopic into a single piece. Since $\alpha=k[S]$, at most one coefficient can be nonzero. In the remaining nonzero equality case, projecting onto that piece recovers the covering and monodromy conclusions above.

## 3. All dimensions for invariant circle metrics

There is a different route that dispenses with generic regularity in every dimension $n\ge3$. Suppose $\pi:Y^{n+1}\to B^n$ is a principal circle bundle over a closed connected oriented manifold, and $g$ is any circle-invariant metric with $R_g\ge-c$. Let $f:B\to M$ have nonzero degree $d$, where $M$ is a closed connected oriented $n$-manifold with sectional curvature at most $-1$. Write $\pi_*\alpha=k[B]$, $k\ne0$. Assuming only the degree comparison and rigidity in [McCormick, Corollary 1.2](https://hexagonmath.org/pdf/2701.01610v1#page=4) as the comparison input, we have

$$
A_g(\alpha)\ \ge\ |k|\operatorname{Vol}_h(B)\
\ge\ |kd|\operatorname{Vol}(M),
\tag{8}
$$

where $h$ is the quotient metric. Equality between the extremes forces constant circle length and a flat orthogonal connection with finite holonomy of order dividing $|k|$. Both $B$ and $M$ are hyperbolic, and $f$ is homotopic to a Riemannian covering. For $|k|=1$ there is a product isometry carrying a horizontal section to a slice, with class $\pm\alpha$. In particular the Chen–Jin slice inequality and rigidity hold for every metric invariant under the given circle translations on $M\times S^1$, with no restriction on the cross terms.

Write the metric and connection curvature as

$$
g=\pi^*h+u^2\eta^2,\qquad d\eta=\pi^*\Omega,
$$

where $\eta$ is one on the generating vector field and $u>0$ on $B$ is its length. The first inequality of (8) follows by integrating the closed form $\pi^*dV_h$ of comass one. The scalar identity, with $\Delta=\operatorname{div}\nabla$, is

$$
R_g=R_h-2u^{-1}\Delta u-\tfrac12 u^2|\Omega|_h^2,
\qquad |\Omega|_h^2=\sum_{i<j}\Omega(e_i,e_j)^2.
$$

For example, for horizontal lifts $X,Z$ and unit vertical field $U$, the vertical parts of $[X,Z]$ and $[X,U]$ are $-u\Omega(X,Z)U$ and $-X(\log u)U$. Koszul's formula gives

$$
\nabla_X Z=(\nabla_X^h Z)^{\rm hor}-\tfrac u2\Omega(X,Z)U,\qquad
\nabla_XU=\tfrac u2(\Omega(X,\cdot))^\sharp,\qquad
\nabla_UU=-\nabla^h\log u.
$$

Thus for orthonormal horizontal vectors the sectional curvatures are $K_g(X,Z)=K_h(X,Z)-3u^2\Omega(X,Z)^2/4$ and $K_g(X,U)=u^2|\Omega(X,\cdot)|^2/4-u^{-1}\operatorname{Hess}_h u(X,X)$. Tracing gives the identity.

For any smooth $w$ on $B$, integration by parts now gives

$$
\int_B \big(2|\nabla w|^2+(R_h+c)w^2\big)
=\int_B \left(2|\nabla w-w\nabla\log u|^2+
   (R_g+c+\tfrac12 u^2|\Omega|^2)w^2\right).
$$

Use a positive Yamabe minimizer $w$ with $\int_B w^p=\operatorname{Vol}_h(B)$. The same argument as (4) applies, since the degree comparison gives $\sigma(B)\le -c(|d|\operatorname{Vol}(M))^{2/n}$ by Yamabe normalization. The nonnegative terms on the right replace the curvature and second fundamental form terms in (4). This proves the second inequality of (8). At equality $w=1$ and both terms on the right vanish, so $u$ is constant, $\Omega=0$ and $R_h=-c$. The equality statement of the degree comparison gives the covering and hyperbolicity.

Finally a minimizing integral cycle at equality is calibrated up to sign by $\pi^*dV_h$, so is horizontal almost everywhere. In a parallel trivialization over a ball the metric is a product. The horizontal current argument of §1 gives a finite collection of constant sections with positive integer weights after choosing the sign. They have total weight $|k|$ by projection. Parallel transport therefore preserves a nonempty finite weighted subset of the circle. The holonomy group acts freely by rotations on this set, so it is finite and every orbit has its order as cardinality. The weights are constant on orbits, proving divisibility. When $|k|=1$ the unique section is global and parallel. Translating it by the circle gives the asserted product isometry. This argument also describes minimizers for higher horizontal degree as sums of the horizontal covers associated to those orbits.
