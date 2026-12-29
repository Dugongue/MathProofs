# Real parts of algebraic varieties and balanced polyhedra

Let $\mathcal P$ be a nonempty finite collection of closed convex polyhedra of dimension $r=n-d$ in $\mathbf R^n$, with positive real weights. We allow coincident pieces counted with their weights. We say the collection is balanced if, after subdivision, at each wall of dimension $r-1$ the weighted sum of the inward unit normals within the incident polyhedra and orthogonal to the wall is zero. Subdivision of a flat piece introduces opposite contributions of equal weight. For $r=0$ the condition is empty.

Write $L_\sigma$ for the real direction space of a piece, $P_\sigma$ for orthogonal projection onto its orthogonal complement, and use the same notation for complexification. The target is identified isometrically with $\mathbf C^d$ by a real orthonormal frame.

**Theorem 1.** Suppose $C\subset\mathbf C^n$ is an irreducible closed algebraic variety of dimension $d\ge1$ and each $P_\sigma:C\to\mathbf C^d$ is finite. If there is any contact
$$
 z\in C,\qquad \Re z\in|\mathcal P|:=\bigcup_\sigma\sigma,
 \tag{1}
$$
then the set of all such contacts is Zariski dense in $C$.

In particular this applies to any complex algebraic cone and a balanced fan through zero under the finiteness condition. A contact satisfying (1) can be chosen off countably many prescribed proper algebraic subsets. We will also prove a stability statement giving a positive lower bound on the number of separated contacts under perturbation.

The idea is to average the polyhedra in small real balls and view them as closed positive forms. If all contacts lie on a proper algebraic set, the mass at zero translation vanishes in the limit. A local second derivative estimate propagates this vanishing to arbitrarily high order under translation. A projected volume bound contradicts it.

## 1. Forms and projected volumes

Use the real translation variable $b\in\mathbf R^n$. Choose a smooth nonnegative probability kernel $\varphi_\epsilon$ supported in the radius $\epsilon$ ball, by dilation of a fixed such kernel. For a piece of weight $c_\sigma$ put
$$
 u_\sigma(x)=c_\sigma\int_\sigma\varphi_\epsilon(x-y)\,d\mathcal H^r(y),\qquad
 T_\epsilon(z)=\sum_\sigma u_\sigma(\Re z)\,P_\sigma^*\omega_d .
$$
Here $\omega_d$ is the Euclidean volume form on $\mathbf C^d$, of bidegree $(d,d)$. This is the logarithmic-coordinate construction of tropical currents, regularized by convolution. Compare [Babaee, Complex Tropical Currents, Extremality, and Approximations](https://arxiv.org/abs/1403.7456).

The form $T_\epsilon$ is positive and closed. To check closedness, rotate real coordinates so the first $d$ coordinates are normal to a piece, with $z=x+i y$. The volume factors are then the products of $dx_i\wedge dy_i$ for $i\le d$. Only real derivatives along the piece contribute to the exterior derivative. Integrating by parts on it gives boundary terms with the inward normal covector wedged into these volume factors. At a wall the real wedge of the $dx_i$ and the normal covector is, up to orientation, the volume element on the real normal space to the wall. With its orientation fixed, the corresponding imaginary wedge of $dy_i$ is, up to a common sign, the contraction of that same volume in the imaginary variables by the inward normal. Summing gives zero by balance. This proves closedness, also after pulling back by $z-b$ with $b$ treated as complex in differentiation.

For a bounded open set $U$ let
$$
 M_U(b)=\int_{C\cap U} T_\epsilon(z-b).
$$
Integrals on $C$ use the smooth locus with its complex orientation. Define another nonnegative quantity $N_U(b)$ as follows. For each $\sigma$ use an orthonormal complex frame on $T_z C$ and put $A=P_\sigma|_{T_z C}$ in this frame. In the integrand for $M_U$ the density relative to volume on $C$ is $u_\sigma(\Re z-b)|\det A|^2$. For $N_U$ replace $|\det A|^2$ by $\|\operatorname{adj} A\|_{\mathrm{HS}}^2$, the sum of squares of the absolute values of the minors of order $d-1$. In dimension one use the value one.

Uniformly for small $s>0$, with averaging over the real ball $|b|<s$, we have
$$
 M_U(b)\ll 1,\qquad \operatorname{Avg}_s N_U\ll \frac1{\max(s,\epsilon)}.
 \tag{2}
$$
Indeed $u_\sigma$ is bounded by $O(\epsilon^{-d})$ and only sees points within $\epsilon$ of the affine plane. Its average in $b$ is bounded by $O(h^{-d})$ with $h=\max(s,\epsilon)$, with support within $2h$ of the plane, by convolution and the $r$-dimensional volume bound in a ball. The integral of $|\det A|^2$ on a strip of width $\epsilon$ is $O(\epsilon^d)$ by the complex projection formula, since real parts of all $d$ target coordinates lie in intervals of length $O(\epsilon)$ and the projected multiplicity is bounded. For the minors of order $d-1$, take $d-1$ target coordinates and append one ambient complex coordinate, then sum the squared Jacobians over choices of that coordinate. This gives the corresponding sum of squared minors by orthogonal projection onto the tangent space or the Cauchy–Binet formula. Each of the resulting projections has bounded multiplicity almost everywhere, or zero Jacobian if not dominant. Its projected strip has volume $O(h^{d-1})$. This proves (2).

For a real smooth function $\chi$ supported compactly in $U$, put
$$
 F(b)=\int_C \chi(z)T_\epsilon(z-b).
$$
Writing $H_\chi$ for the complex Hessian as a Hermitian form, the real Laplacian in $b$ satisfies
$$
 \Delta_b F(b)
 =4\int_C\sum_\sigma u_\sigma(\Re z-b)
 \sum_{j=1}^d H_\chi(\operatorname{adj} A\, e_j,
                         \operatorname{adj} A\, e_j)\,d\mathrm{vol}_C .
 \tag{3}
$$
The vectors on the right are expressed in the tangent frame. To see this, the function extended to complex $b$ is independent of $\Im b$. Compute its complex Hessian by fibre integration on $C\times\mathbf C^n_b$, moving $\partial\bar\partial$ onto $\chi$ by closedness of the form in both variables. This integration by parts holds also for singular $C$, by pulling back to a resolution on which the exceptional sets have measure zero. For a unit vector $h$ in the $b$ space, the projection differential in the combined variables is $(A,-P_\sigma h)$. If $A$ is invertible the resulting Hessian term is
$$
 |\det A|^2 H_\chi(A^{-1}P_\sigma h,A^{-1}P_\sigma h).
$$
This follows by changing the lift of $h$ to lie in the kernel of the combined differential. Summing over an orthonormal basis and using $P_\sigma P_\sigma^*=I$ gives (3), extending by continuity to singular matrices.

## 2. What would happen at a proper contact locus

Suppose the Zariski closure of (1) is proper. Choose an irreducible component $A_0$ of this closure and an actual contact $z_0$ on it off the other components, smooth on $A_0$ and such that every $P_\sigma$ is immersive on $A_0$ at $z_0$. This is possible by finiteness, generic smoothness onto the image and Zariski density in that component. In dimension zero the tangent condition is vacuous. We do not require smoothness on $C$ at $z_0$.

Use a small bounded semialgebraic neighborhood $U_*$ of $z_0$ in which $A_0$ is smooth and all contacts are in $A_0$, with these properties also on the closure. If $z\in C\cap U_*$ contributes to $M_{U_*}(b)$ or $N_{U_*}(b)$, then
$$
 \operatorname{dist}(z,A_0)\ll(|b|+\epsilon)^\alpha
 \tag{4}
$$
for some $\alpha>0$. Indeed $\operatorname{dist}(\Re z,|\mathcal P|)\le |b|+\epsilon$, so this follows from the semialgebraic Łojasiewicz inequality on the compact closure. Equivalently the maximum of the left side subject to the latter constraint is a semialgebraic function tending to zero, hence bounded by a positive power by one-variable Puiseux expansion.

In particular
$$
 M_{U_*}(0)\longrightarrow0\quad(\epsilon\to0).
 \tag{5}
$$
For each piece the real parts of $P_\sigma z$ lie within $\epsilon$ of a fixed real vector $p_\sigma$. The imaginary parts approach a compact set of measure zero in $\mathbf R^d$, since every limit belongs to the slice of the proper algebraic set $\overline{P_\sigma A_0}$ on $p_\sigma+i\mathbf R^d$. Such an algebraic set cannot contain an open part of this totally real plane. The projected volume is therefore $o(\epsilon^d)$, which proves (5).

Consider concentric balls $U'\Subset U\Subset U_*$ about $z_0$. For $|b|\le\delta$ and $\epsilon\le\delta$ sufficiently small we construct a test $\chi$ supported in $U$ whose $F$ satisfies
$$
 \begin{aligned}
 F(b)&\ge M_{U'}(b)-C\delta^{2\alpha}M_U(b),\\
 \Delta F(b)&\le C M_U(b)-c N_{U'}(b)+C\delta^{2\alpha}N_U(b)
 \end{aligned}
 \tag{6}
$$
for constants $C,c>0$. Choose holomorphic equations $g$ of $A_0$ with differential of kernel $T_z A_0$ on $A_0$, shrinking $U_*$ as necessary. For every ambient vector $v$ and every piece,
$$
 |v|\le C\big(|P_\sigma v|+|dg(z)v|\big)
 \qquad (z\in U_*).
 \tag{7}
$$
This holds by injectivity of the combined map at $z_0$ and continuity.

Take a smooth cutoff $\phi$ between zero and one, equal to one on $U'$ and compactly supported in $U$. Take another such cutoff $\psi$ equal to one near $\operatorname{supp}\phi$. Use
$$
 \chi=\phi-K\psi^2|g|^2 .
$$
Since $|g|\ll\delta^\alpha$ on the contributing set by (4), the first estimate follows. Where $\psi$ is identically one the Hessian is bounded above by
$$
 C|v|^2-K|dg(v)|^2\le C'|P_\sigma v|^2-c|v|^2
$$
for large fixed $K$ by (7). Elsewhere $\phi$ vanishes locally and the upper bound is $C\delta^{2\alpha}|v|^2$. Indeed in differentiating the negative term the mixed part is absorbed into the negative square $-K\psi^2|dg(v)|^2$ at the cost of $O(|g|^2|v|^2)$. Applying (3) gives the second estimate in (6), since $A\operatorname{adj} A=(\det A)I$.

## 3. Iteration and contradiction

For a continuous function $G$ of $b$, define the positive averaging operator
$$
 K_s G=\frac{1}{n s^n}\int_0^s n t^{n-1}
                 \int_0^t u\,\operatorname{Avg}_u G\,du\,dt .
$$
By the divergence theorem for spherical means followed by ball averaging,
$$
 \operatorname{Avg}_s F=F(0)+K_s(\Delta F).
$$
In particular $K_sG\le C s^2\sup_{u\le s}\operatorname{Avg}_u G$ for nonnegative $G$. Put
$$
 B_U(\delta)=\limsup_{\epsilon\to0}\sup_{0<s\le\delta}
 \big(\operatorname{Avg}_s M_U+K_sN_U\big).
$$
This is bounded uniformly for $\delta\le1$ by (2), since that estimate gives $K_s N_U\ll s$. Using (6) and (5) in the mean identity gives
$$
 B_{U'}(\delta)\le C(\delta^2+\delta^{2\alpha})B_U(\delta).
$$
The exponent is fixed throughout $U_*$. Taking arbitrarily many nested balls between two fixed balls shows that on the smaller ball $B_{U'}(\delta)$ decays faster than any power of $\delta$.

On the other hand choose one piece containing $\Re z_0$. For $z\in C$ with $|z-z_0|<\delta/4$, the average of its $u_\sigma(\Re z-b)$ over $|b|<\delta$ is $\gg\delta^{-d}$ when $\epsilon<\delta/4$. This follows by integrating over the part of the polyhedron within $\delta/4$ of $\Re z_0$, of $r$-volume at least a fixed multiple of $\delta^r$.

The projection of this neighborhood on $C$ has volume bounded below by a power of $\delta$. Indeed $P_\sigma$ has full differential rank somewhere on the smooth locus in every neighborhood, by dominance. Its projected image contains a ball of positive radius. The supremum of the possible radii, capped at one, is a positive semialgebraic function of $\delta$ and hence bounded below by a power. Thus $\operatorname{Avg}_\delta M_{U'}$ is bounded below by a power by the projection formula, contradicting the iteration. This proves density.

For the countable assertion, the contact set is semialgebraic. One of its finitely many connected real analytic semialgebraic strata has Zariski closure $C$, by irreducibility. Each proper algebraic subset has empty interior on this stratum by analytic uniqueness, and Baire's theorem gives the assertion.

## 4. Stability of the contacts

We state a local version convenient for degenerations. Let $\mathcal P_j$ be balanced collections with uniformly bounded numbers of pieces and weights, all direction spaces belonging to a fixed finite list. Suppose the weighted volume measures of the pieces converge on compact sets, grouped separately for each direction space, to those of $\mathcal P$. Here convergence means weak convergence against continuous compactly supported tests. Let $z_0$ be a contact with $\mathcal P$, smooth on $C$ and such that the projections for **all** listed spaces have invertible differential there. Let $C_j$ near $z_0$ be smooth complex $d$-folds given by graphs converging locally in $C^1$ to $C$.

**Theorem 2.** In any sufficiently small fixed neighborhood of $z_0$, for all large $j$ and all $0<\eta<1$ there are $\gg\eta^{-d}$ mutually $\eta$-separated points $z\in C_j$ with $\Re z\in|\mathcal P_j|$. The implicit constant may depend on the neighborhood.

Take nested small open sets with compact closure in graph charts on which all the projections are uniformly bi-Lipschitz, also for $C_j$. For a smooth cutoff $\chi$ supported inside, (2) and (3) give
$$
 |F(b)|+|\Delta F(b)|\le C_\chi
$$
uniformly in $\epsilon$ and $j$, since here $N_U\ll M_U$. Use the same notation for the limiting data and attach $j$ to the perturbed expressions.

For the limiting data and any nonnegative cutoff equal to one near $z_0$, we have
$$
 \liminf_{\epsilon\to0} F(0)>0.
 \tag{8}
$$
Otherwise take a sequence giving zero limit, so (5) holds along that sequence on a smaller ball. Repeat Section 3 there with $B_U$ defined along the sequence and only the first term $\operatorname{Avg}_s M_U$. Indeed use an ordinary nonnegative cutoff between nested balls. Equation (3) gives $|\Delta F|\ll M_U$, so the mean identity gives $B_{U'}\le C\delta^2 B_U$. The same lower bound from the piece through the contact contradicts iteration.

Now for fixed small $s>0$ both $\operatorname{Avg}_s F_j$ and $\operatorname{Avg}_s F$ differ from their respective center values by at most $Cs^2$. The same holds for smooth radial probability averages supported within $s$ by using a radially decreasing kernel, a mixture of ball averages. With such a smooth average fixed, as $j\to\infty$ and $\epsilon\to0$ the averaged integrals for $C_j$ converge to the averaged integral for $C$ with no $\epsilon$ smoothing. Indeed the fixed convolution of the piece measures converges locally uniformly with the extra approximate identity removed, and the graph integrals converge by $C^1$ convergence. Choosing $s$ sufficiently small and using (8), we conclude that for all large $j$ the center values $F_j(0)$ are bounded below by a fixed positive constant for all sufficiently small $\epsilon$.

For fixed such $j$ take a weak limit of the positive measures $\chi T_{j,\epsilon}$ on the graph as $\epsilon\to0$. They have uniformly bounded mass, with compact support, and the limit is supported on contacts. Every radius-$\eta$ ball has limit mass $O(\eta^d)$. Indeed for $\epsilon<\eta$ project as in (2), now restricting all $d$ imaginary target coordinates to intervals of length $O(\eta)$. Use open balls in passing this bound to weak limits. Since the total limit mass is bounded below, a maximal separated subset gives the required count.

