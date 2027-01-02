# Finiteness of stationary first Steklov values, analytic equality data and two-sided rational cuts

Let $N=N_{g,b}$ be connected, compact and orientable, of genus $g\ge0$ with $b\ge1$ boundary circles. Write
$$
 S_{g,b}=\sup_h\sigma_1(h)\,|\partial N|_h
$$
over smooth metrics, where $\sigma_1$ is the first positive Steklov eigenvalue.

**Main result (§10).** In each compact length and twist box and above any fixed gap from $2\pi$, there are only finitely many stationary normalized first Steklov values in the sense of (3). They include all local maxima in these parameters and smooth positive boundary measures. Each level has a finite semianalytic parametrization. In particular the possible local maximum values above $2\pi$ are countable even over all orientable topologies.

**Comparison.** The [earlier sharp bounds](../SteklovSpectrum/README.md) already give an effective value formula and an equality parametrization by limits. Here the proof of the value uses induction on uniformly bounded tests and weak compactness of boundary measures. The classification instead reconstructs the high Fourier modes on a conformal collar, giving analytic equations and the stationary-value finiteness theorem.

**Further conclusions.** The following prescriptions depend only on $g,b$.

* In §§1–6 we specify an absolutely convergent series of rationals for $S_{g,b}$. Its partial sums $l_j$ have $0\le S_{g,b}-l_j<2^{-j}$. Each term is determined by a terminating search with finite rational polynomial tests. No unknown spectral gaps, regularity constants for extremal metrics or assumptions of attainment enter these tests.
* In §§7–9 we give an implicit classification of **all** smooth equality metrics. Up to boundary-length normalization and conformal changes equal to one on the boundary, their data are the images of a countable list of finite-dimensional compact semianalytic sets. Each set is specified by a low-frequency vector, conformal parameters, a contracting reconstruction and finite scalar and matrix tests. The test for equal value uses the number from the first assertion. There are no unknown eigenvalues in the classification tests. We describe the equivalences and how to recover the metrics themselves.

These results concern the value and equality questions in [ProofAtlas 485, January 1 edition](https://www.proofatlas.ai/open-problems/#problem-maximization-of-the-first-steklov-eigenvalue-on-surfaces). The answer for the value is effective, not an elementary closed form. The equality classification is analytic. It does **not** decide whether at least one of the parameter sets is nonempty in every topology. Thus the general existence question is separate. See [Colbois, Girouard, Gordon and Sher](https://doi.org/10.1007/s13163-023-00480-3), [Karpukhin, Kusner, McGrath and Stern, §1.3](https://doi.org/10.1007/s00222-026-01458-w), and [Chen and Osting](https://arxiv.org/abs/2610.25787) for context.

## 1. The uniform test needed in the thin part

Use a smooth conformal background $h$ and a probability $\mu$ on the boundary. Put
$$
 D_h(u)=\int_N |du|_h^2\,dv_h,\qquad
 V_\mu(u)=\int u^2\,d\mu-\left(\int u\,d\mu\right)^2.
$$
The normalized eigenvalue for a smooth positive boundary density is the infimum of $D_h/V_\mu$ with positive denominator. Indeed the energy is conformally invariant and every such density is realized by the boundary arclength of a conformal metric. We use the standard trace theorem, in particular continuity into every finite $L^p$ and compactness into $L^2$ on a smooth surface. Allowing bounded probability densities, possibly zero on parts of the boundary, does not increase the supremum. Approximate in $L^2$ by positive smooth densities. On functions of interior mean zero and energy at most one, variances converge uniformly by Poincaré and the trace bound into $L^4$. Their supremum is the reciprocal of the variational value. Bounded densities admit continuous, piecewise smooth test functions by density.

For the upper cut we prove this stronger assertion. Whenever $L>S_{g,b}$ is rational there is a finite certificate yielding an integer $C$ such that for every conformal background and every bounded boundary probability density there is a continuous $H^1$ function with
$$
      V_\mu(u)=1,\qquad D_h(u)<L,\qquad \|u\|_\infty\le C. \tag{1}
$$
Conversely the certificate will imply $S_{g,b}<L$. Uniform control of the last norm allows lower topologies to supply tests across very thin collars. A bare eigenvalue bound would not justify this passage.

Use the complexity $2g+b$. Two monotonicities used below are
$$
 S_{g,b}\le S_{g,b+1},\qquad
 S_{g,b}\le S_{g+1,b-1}\quad(b\ge2).
$$
Indeed attach an orientable strip along two short boundary intervals of one or two different components, respectively. Give the new sides zero mass and keep the original density elsewhere, normalized by the retained mass. For each function on the joined surface the old energy is at most the new one. The old variance is at least the retained mass times the new variance by minimizing over constants. For precision, use boundary conformal half-disk coordinates to attach a Euclidean rectangle isometrically in the coordinates, after choosing the two intervals of equal coordinate length. The corner sectors of angle $3\pi/2$ straighten by a power $2/3$. The old boundary density becomes bounded there, and the restriction of a smooth test function has finite energy. Thus the bounded-density argument applies on the resulting smooth conformal surface. Let the intervals shrink. In particular $S_{g',b'}\le S_{g,b}$ whenever $g'\le g$, $b'\ge1$, $g'+b'\le g+b$. First increase boundary number to $b+g-g'$, then join distinct components.

The disk value is $2\pi$ by balancing the disk automorphisms and by the round disk Fourier modes. For clarity, any atomless measure of positive mass on the unit circle is centered by a disk automorphism. The averages of $(z+a)/(1+\bar a z)$, divided by the mass, extend continuously to the identity at $|a|=1$ by dominated convergence. Apply no retraction. Uniformization makes this available on every disk. Thus $S_{g,b}\ge2\pi$. Finiteness also follows by balancing a finite-degree meromorphic map from the conformal double to the round sphere. By Riemann–Roch one can use degree at most $2g+b$. The same no-retraction argument for sphere automorphisms and the energy of a conformal map give the bound $8\pi(2g+b)$.

## 2. A local alternative

Fix $2\pi<L_0<L$, both rational. We will allow strict margins by choosing $L_0$ strictly larger than the desired supremum in the existence proof. For a cutoff $0\le\chi\le1$ in a conformal chart mapping injectively into the disk and taking the relevant boundary arcs into its unit circle, suppose $\chi=1$ on mass at least $1-\delta$. The cutoff vanishes at the artificial edges. Balance the disk map $F$ against $\chi\,d\mu$. Then $\chi F$ has mean zero and
$$
 \sum_i V_\mu(\chi F_i)\ge1-\delta,\qquad
 \sum_i D_h(\chi F_i)\le (1+\delta)2\pi+(1+1/\delta)D_h(\chi).
$$
Here $F$ includes the balancing automorphism. Discard coordinates of variance below $\delta$ and take the best remaining quotient. Choose rational $0<\delta<1/10$ and $\kappa>0$ with
$$
 (1+\delta)2\pi+(1+1/\delta)\kappa<(1-3\delta)L_0 .
$$
Whenever $D_h(\chi)\le\kappa$ this gives (1) with energy below $L_0$ and norm at most $\delta^{-1/2}$. This proves the disk case with $\chi=1$. All strict tests with $\pi$ may use rational enclosures.

## 3. Cutting away a long collar

For $2g+b>2$ uniformize the double by curvature $-1$. Reflection is isometric and its fixed circles are geodesic. For a large integer $T\ge100$, if the doubled systole is less than $1/T$, the shortest closed geodesic is simple and has an embedded conformal collar of half-length greater than $4T$ at circumference $2\pi$. Indeed the collar lemma gives normal half-width $\operatorname{arsinh}(1/\sinh(\ell/2))$ for length $\ell$, hence conformal half-length
$$
 (2\pi/\ell)\left(\pi/2-\arctan\sinh(\ell/2)\right).
$$
Use the disjoint standard collars for disjoint simple geodesics, as in Buser, *Geometry and Spectra of Compact Riemann Surfaces*, Chapter 4. The reflected geodesic is either disjoint or the same by the collar lemma. In the former case one collar is interior. In the latter case the involution either fixes the geodesic pointwise or cuts it at two fixed points. An invariant circle missing the fixed locus would have to lie in a single half which reflection exchanges with the other half.

Consequently one has in $N$ one of these three regions, in flat conformal coordinates.

1. A cylinder $(-4T,4T)\times(\mathbb R/2\pi\mathbb Z)$ in the interior.
2. The corresponding half-cylinder starting at the boundary circle $x=0$ and ending at $4T$.
3. A strip $(-4T,4T)\times[0,\pi]$ with its horizontal edges in the boundary. The central transverse arc is essential, since a boundary-parallel arc would double to a contractible geodesic.

For the annulus use a cylinder of height $H$ and circumference one. At $H>8T$ there is region 2 by rescaling. At $H<1/(8T)$ there is region 3, by making the height $\pi$ and using the long periodic direction. This leaves a compact rational interval for $H$.

In regions 2 and 3 the needed disk charts come from the exponential, respectively into a punctured disk by $\exp(-x+iy)$ and into the upper half-plane by $\exp(x+iy)$ followed by a Cayley map. A cutoff one on $|x|\le3T$ and dropping to zero by $4T$ has energy at most $4\pi/T$. Take $4\pi/T<\kappa$. Unless §2 gives the test, mass at least $\delta$ lies outside $|x|\le3T$. The cutoff one on $|x|\le2T$ dropping to zero by $3T$ then has variance at least $\delta$ times the inner mass. This uses the double-integral formula for variance. If that mass is at least $\delta$, normalization gives (1) with norm at most $1/\delta$ and energy below $L_0$ once $4\pi/T<\delta^2 L_0$. Region 1 has zero inner mass anyway.

Thus we may suppose the exterior $|x|\ge2T$, including everything outside the collar, carries mass at least $1-\delta$. If it has two components with at least $\delta$ each, interpolate between zero and one on the central region with energy at most $4\pi/T$ and again use variance. Otherwise keep the connected exterior $E$ of larger mass, or the entire exterior when connected. Its mass is at least $1-2\delta$.

Keep also each adjacent buffer down to $|x|=T$ and fill by disks or half-disks in the exponential coordinate, reversing the coordinate when needed. This caps interior loops, fills a boundary hole or cuts along the proper arc. Every kept component with boundary has smaller $2g+b$ and satisfies the monotonicity conditions of §1. For an interior nonseparating loop the genus drops by one. In the separating case a discarded genus-zero side with no old boundary would be a disk, impossible. Filling one boundary reduces $b$. Cutting a nonseparating arc gives $(g,b-1)$ or $(g-1,b+1)$. For a separating arc the genera add to $g$ and the boundary counts to $b+1$, and neither side is a disk. There is always old boundary on the kept component because it carries positive mass.

For each possible simpler topology use a certified (1) with threshold $L_0$ and let $C_*$ dominate the finite list of norm bounds. Use the old probability restricted to $E$ and renormalized, zero elsewhere on the capped surface. This remains a bounded density since only compact common regions carry it. Multiply the resulting scalar test by the cutoff equal to one on $E$ and dropping to zero across the buffers, and extend by zero. The variance is at least $1-2\delta$ by restriction. After normalization the norm is at most $C_*/\sqrt{1-2\delta}$ and the energy is bounded by
$$
 \frac{(1+\delta)L_0+(1+1/\delta)C_*^2\,4\pi/T}{1-2\delta}.
$$
Take $\delta$ small and then $T$ large so that this is strictly less than $L$, in addition to the earlier tests. All these choices use only strict comparisons. The certificate recursively includes the simpler certificates. In proving existence for $L>S_{g,b}$ take $S_{g,b}<L_0<L$ and use monotonicity.

## 4. Compact geometric lists with explicit collar charts

For negative Euler characteristic put $s=1/(100T)$ and $m=2g+b-1$, the genus of the double. Enumerate triangulations of $N$ with at most $1000(m+1)s^{-2}$ triangles. Require the double to be simplicially triangulated, subdividing the combinatorial description of the double only if necessary to distinguish duplicate edges. On each triangle prescribe a symmetric matrix $G$ with unit diagonal and entries the coshes of edge lengths. Require common values on shared edges and
$$
 1+s^2/4\le G_{ij}\le1+20s^2\quad(i\ne j),\qquad
 \det G\ge s^4/1000 .
$$
Impose angle sums $2\pi$ inside and $\pi$ at boundary vertices. Indeed the cosine at $i$ is
$$
 \frac{G_{ij}G_{ik}-G_{jk}}
 {\sqrt{G_{ij}^2-1}\sqrt{G_{ik}^2-1}},
$$
strictly between $-1$ and one by the determinant bound. The cosine law constructs genuine triangles. Test a doubled angle sum by multiplying unit complex numbers with these cosines and positive sines, requiring final product one and exactly one crossing of the positive real ray, counting arrival there. Each increment is less than $\pi$. The crossing test compares successive arguments in $[0,2\pi)$ by half-circle and determinant sign. These are finite semialgebraic conditions, closed by angle continuity. They give smooth hyperbolic surfaces with geodesic boundary.

Here are coverage details. On each fixed boundary geodesic choose equally spaced points with gaps between $s$ and $6s/5$, possible since its length is at least $100s$. In the universal cover distinct lifted boundary lines have distance at least $50s$. In fact two points on different lifts closer than this would give a short geodesic segment between fixed points downstairs. Reflection gives another such segment with identical endpoints. Both have length less than the injectivity radius, hence agree pointwise and lie in the fixed set, a contradiction. Extend the net in one half by a maximal $s$-separated set of points at distance at least $s$ from the entire boundary and reflect. It is still $s$-separated in the double since paths changing halves meet the boundary, and a shorter path leaving a half between new sites would already cost at least $2s$. Its covering radius is at most $2s$.

Use the hyperbolic Delaunay tessellation on the lifted net ([DeBlois, Theorem 6.23 and Corollary 6.25](https://arxiv.org/abs/1308.4899)). Empty disks have radius at most $2s$ and there are no empty horoballs. Consecutive boundary sites have a diameter disk empty even of other points on its circumference, so their segment is an edge. Triangulate cyclic polygons by diagonals on one representative per deck orbit. Bounded cells have trivial stabilizer. Short lifts are unique since diameters are at most $4s$, so there are no duplicated edges or faces or extra intersections on projection. Restrict to one half. The other half can now be triangulated by reflection. Disjoint $s/2$-balls and total area $4\pi(m-1)$ give the stated generous triangle count by Euler's formula. In hyperboloid coordinates about the circumcenter, spatial vertex projections have pairwise distances $2\sinh(\ell_{ij}/2)\ge s$ on a Euclidean circle of radius at most $\sinh(2s)\le3s$. Their triangle has Euclidean area at least $s^2/12$ by the circumradius formula. The Lorentz Gram determinant is the square of twice this area times the squared time coordinate. Thus all displayed bounds hold.

Use barycentric coordinates $c=(1-x-y,x,y)^t$ on a reference triangle. For hyperboloid vertices $v_i$ use the chart $(\sum c_i v_i)/\sqrt{Q}$ where $Q=c^tGc$. Its metric is
$$
 h(dc,dc)=-dc^tG\,dc/Q+(c^tG\,dc)^2/Q^2 .
$$
This follows by differentiation. The chart has nonsingular derivative by independence of the vertices and restricts compatibly to shared sides. For the annulus simply use a fixed triangulated flat cylinder scaled vertically by $H$. All coefficient matrices $A=\sqrt{\det h}\,h^{-1}$ in the reference Dirichlet integrals are uniformly elliptic, with bounds selectable by rational polynomial tests. The same holds for the metric and inverse. We need no bound uniform across different lists.

For clarity we describe an effective uniform radius of boundary half-disk charts even for extra members of the compact list. On the doubled triangulation every vertex star is a disk and each linear hat function is Lipschitz with a common computable bound $K\ge1$ from the inverse metrics. In case one uses a cell triangulation with repeated simplices, first take a genuine barycentric subdivision. At every point some hat value is at least $1/3$. The ball of radius $1/(4K)$ stays in that star. A nontrivial based geodesic loop shorter than this radius is impossible. Since there are no conjugate points and the universal cover is hyperbolic or flat, radius $1/(10K)$ is embedded. At a fixed point reflection bisects this disk. Take conformally round coordinates via the Poincaré disk model, or flat coordinates in the flat case. A radial cutoff from radius $2^{-J}$ times the chart radius to the chart radius has energy $\pi/(J\log 2)$ by logarithmic interpolation. Choose $J$ so this is less than $\kappa$. Subdivide boundary edges into closed intervals of small rational reference length so that every point of the boundary is in the relative interior of a union of two consecutive intervals which fits in such an inner half-disk. This is uniform from the metric upper bound and the ratio $\tanh(r/2)$ for the hyperbolic radius, taking the doubled intervals around adjacent endpoints also across vertices. Thus if any such union carries mass at least $1-\delta$, §2 applies.

## 5. Upper certificates on the compact lists

For a fixed reference triangulation use continuous piecewise affine functions on successive uniform refinements with rational vertex values. They are uniformly dense on smooth functions with convergence also in energy by elementary triangle interpolation. For a finite list of such tests $u$, the simultaneous moments
$$
        \int u\,d\mu,\qquad\int u^2\,d\mu
$$
are described by finite polynomial conditions. On each small closed boundary interval of §4 permit mass split at its endpoints between intervals. Demand that the sum of assigned masses in any consecutive pair be at most $1-\delta$. Realize the moment vector on each interval by a convex combination of at most one more than its dimension of point evaluations by Carathéodory's theorem, scaled by the interval mass. Piecewise affine evaluations are semialgebraic. This models exactly all such measures on the disjoint union of the closed intervals. In particular it covers all remaining bounded densities. **No** probability modeled here projects to a point mass, since the at most two intervals containing any one point are consecutive.

A certificate gives a finite test list and an integer $B>0$ such that for every admissible geometry and moment vector some listed function has
$$
                 V_\mu(u)>1/B,\qquad D_h(u)<L_0 V_\mu(u).
$$
Energy in this test can be replaced by a uniform upper enclosure. For example, refine each reference triangle of affinity and sum area times the maximum integrand on each small triangle. These maxima are semialgebraic via quantifier elimination, and uniform convergence follows from compactness and continuity. The normalized sup bound follows from $B$ and the vertex bounds. The certificate is therefore finite and sound.

To prove termination we verify that for *every* non-Dirac boundary probability on a fixed geometry the infimum of $D_h/V_\mu$ on smooth functions is at most $S_{g,b}$. Let this infimum be $\lambda>0$, the zero case being immediate. Then
$$
                 V_\mu(f)\le D_h(f)/\lambda .
$$
Integration against $\mu$ is a bounded functional on $H^1$. To see this take smooth nonnegative $\chi_1,\chi_2$ with disjoint supports, each of positive integral. For $f$ supported away from one such patch, its mean is bounded by a constant times its standard deviation since it vanishes on a set of fixed positive mass. Use a smooth partition of unity into two terms vanishing on smaller respective patches. This gives the claimed bound for smooth functions and then by density.

Rotate each boundary component a small amount in smooth circle coordinates and extend by smooth diffeomorphisms $\psi$ tending to the identity in $C^1$. For their pushforwards,
$$
 V_{\psi_*\mu}(f)\le(1+o(1))D_h(f)/\lambda,\qquad
 |(\psi_*\mu-\mu)(f)|\le o(1)\sqrt{D_h(f)} .
$$
The first bound is change of variables. For the second the pushforwards converge in the $H^1$ dual norm by approximation by smooth interior densities and uniform boundedness of pullback, then subtract the interior mean. Averaging these pushforwards with a smooth approximate identity on the product of circles gives smooth boundary densities. Variance of the average equals average variance plus the variance of the means, bounded by the second estimate squared. Thus the smoothed values have liminf at least $\lambda$, as required.

Now $S_{g,b}<L_0$ gives a strict test of positive variance at every admissible pair by approximation. On the compact product of geometries with constrained interval measures in the weak topology, these strict tests form an open cover. Choose a finite subcover. Compactness allows a common positive variance margin, and sufficiently fine upper energy enclosures preserve the cover. This proves existence of the finite tests and completes the induction for the upper cut.

## 6. Lower cuts by fluxes and the value formula

For the lower cut use any algebraic member of one of the conformal lists for any $T$, including algebraic annular heights. Algebraic parameters are dense by semialgebraicity over the rationals. Every fixed hyperbolic double has positive systole, so the union of lists suffices. Use positive rational step probabilities, constant relative to the reference coordinate on dyadic boundary intervals. With energy fixed these suffice by trace continuity, and with this probability fixed the geometric approximation changes energy by uniformly small relative error. Hence a rational $l>0$ below $S_{g,b}$ is strictly exceeded by some such example. Disk cuts can instead use $2\pi$.

For an example refine each reference triangle by dyadic subdivision of mesh $h_0$ so that all boundary steps align. Project traces in $L^2(\mu)$ onto functions constant on each interval of this fine mesh. The discarded squared norm is at most
$$
              1000\,W K_0 h_0\, D_h(u),
$$
where $W$ bounds the reference boundary density and $A\ge K_0^{-1}I$. Indeed on the unit reference triangle reflect across the hypotenuse to the square. After subtracting the square mean the squared bulk norm is bounded by the squared gradient norm by Poincaré on the square. On a leg the one-dimensional fundamental theorem on normal segments gives the trace bound by twice the sum of the squared bulk and gradient norms. For the hypotenuse first permute vertices by an affine map (absolute determinant one and operator and inverse norms at most three), then use the leg estimate. Subtracting the edge mean only improves the bound. Scaling and summing at most three edges per face gives the displayed constant for boundary parameters measured as fractions of original edges.

Take an algebraic orthonormal basis $\phi_i$ of the nonconstant part of the finite trace space, meaning the orthogonal complement of constants. To bound the remaining variance seek closed one-forms $\omega_i$ on the reference triangles with matching tangential components across edges and prescribed oriented boundary trace $\phi_i\,d\mu$. Use forms with constant covectors on cells of a possibly finer dyadic subdivision. Stokes' formula gives
$$
 \int_{\partial N}u\phi_i\,d\mu=\int_N du\wedge \omega_i .
$$
If $J$ sends covectors to the coordinate columns such that $du\wedge\omega=(\nabla u)^t J\omega\,dx\,dy$ on an oriented reference face, put
$$
       M_{ij}=\sum_{\rm faces}\int (J\omega_i)^t A^{-1} J\omega_j\,dx\,dy .
$$
Duality and Cauchy–Schwarz bound the projected variance by $\lambda_{\max}(M)D_h(u)$. Certify a strict lower cut by
$$
          M < (1/l-1000\,W K_0 h_0)I .
$$
Uniform entry enclosures by subdivision with an operator-norm error bound suffice. All constraints on the piecewise constant forms are algebraic.

Here is why this test succeeds for every strict $l$ below the value of the chosen example. In the Hilbert space modulo constants with inner product Dirichlet energy, take the Riesz representatives $v_i$ for the moment functionals. Then $J\omega_i=A\nabla v_i$ gives the optimal weak fluxes. Their Gram matrix has largest eigenvalue at most the reciprocal of the variational value since projection does not increase variance. First refine the trace mesh to leave strict room in the test. It remains to approximate these finitely many fluxes without changing their traces.

For details, each $v_i$ is harmonic with Neumann data given by the prescribed piecewise bounded density. Locally in conformal half-disk coordinates it and a harmonic conjugate are continuous up to the boundary. One direct verification is to subtract a logarithmic single-layer potential of the local Neumann data, cutting the data off outside a smaller interval. Explicitly use
$$
 -\frac{1}{\pi}\int f(s)\log|x+iy-s|\,ds
$$
for the upper half-plane with outward normal $-\partial_y$. Its normal derivative has the Poisson limit $f$. It has finite local energy since its gradient is $O(1+|\log y|)$, and both potential and conjugate are continuous up to the line by splitting off a short interval and using the logarithm and bounded argument there. The residual reflects harmonically. Thus on each triangle the weak flux has a continuous $H^1$ primitive (the conjugate, with sign set by the orientation). Across common edges these primitives differ by constants. Boundary primitives are affine on the refined edges by integration of the boundary data.

Subtract from each primitive its affine vertex interpolant on that triangle. The remainders glue to a global $H^1$ function with zero boundary trace. Approximate it in $H^1$ by continuous piecewise affine functions with zero trace on successive subdivisions, using density of smooth compactly supported functions. Adding back the individual affine interpolants and differentiating proves the requisite flux approximation, including on noncontractible surfaces. Algebraic solutions of the linear trace constraints are dense in the real solution set, so a finite strict test exists.

Enumerate positive rational pairs $l<L$ and their finite certificates by increasing total description length, breaking ties lexicographically in a fixed encoding. For $j=1,2,\ldots$ take the first certified pair with $L-l<2^{-j}$ and let $l_j$ be the largest lower endpoint through that stage. The two termination arguments show that this prescription always finishes for each $j$. In particular
$$
 \boxed{\displaystyle S_{g,b}=l_1+\sum_{j\ge1}(l_{j+1}-l_j),\qquad
               0\le S_{g,b}-l_j<2^{-j}.}
$$
All summands are nonnegative. This is a two-sided formula with certified tail, independent of the equality problem.

## 7. Conformal parameters and the smoothing operator

Take $S=S_{g,b}$ from §6. Normalize an equality metric to have **first positive eigenvalue one**, hence boundary length $S$. Represent its conformal structure by the unit disk, a flat annulus of circumference one or a hyperbolic metric with geodesic boundary. Give each boundary a circular coordinate $\theta$ of period $2\pi$, proportional to the representative arclength. Let $\mathcal D$ take a boundary function to the outward normal derivative of its harmonic extension multiplied by the ratio of representative arclength to $d\theta$. Thus integration against $d\theta$ gives the Dirichlet pairing and an arclength $w\,d\theta$ for a desired metric gives the equation $\mathcal D f=w f$ at eigenvalue one.

Use the following countable list of compact conformal boxes. For the disk there are no parameters and for the annulus take height intervals $[1/j,j]$. For the hyperbolic case use positive lengths and real twists in the usual pants decomposition, including exterior lengths but no exterior twists (Buser, *Geometry and Spectra of Compact Riemann Surfaces*, Chapters 2–3). Allow all pants gluings for the topology. Use lengths in $[1/j,j]$ and twists in $[-j,j]$, measured in fractions of circumference. Fix angular origins at seam endpoints on exterior cuffs. Repeated descriptions are harmless.

Split off exterior collars of small common conformal width $\tau>0$ at circumference $2\pi$. We use
$$
                 \mathcal D=D+R,\qquad
                 \widehat{Df}(k)=|k|\widehat f(k).
$$
The operator $R$ is smoothing and real analytic in the box parameters with values in the bounded operators $H^{-j}\to H^j$ for every finite nonnegative integer $j$. Here boundary Sobolev spaces are direct sums over the circles. The disk has $R=0$.

Here are geometric details of that assertion. In the annular case use the ends of the flat cylinder. For a hyperbolic cuff of length $\ell$ the metric is
$$
 d\rho^2+(\ell/(2\pi))^2\cosh^2\rho\,d\theta^2 .
$$
Thus the normal depth corresponding to width $\tau$ depends analytically on $\ell$. Locally in the box the remaining surface has fixed charts with energy coefficients depending analytically **on parameters** in $L^\infty$. To see this cut pants into right-angled hexagons, splitting off narrow collars also at cuffs to be joined. In the Klein disk the original hexagons are convex with vertices analytic in the lengths by the right-angled hexagon formulas. For small cuts each truncated hexagon still has a star center from which rays meet all sides transversally. Indeed at an old interior point the angular projection has derivative bounded away from zero on each closed side. The displaced sides depend continuously in $C^1$ and analytically on all lengths, by normal displacement with the stated metric. Thus angular projection stays monotone around the polygon with winding one. One can take cuts uniformly small by compactness over a parameter box, using local choices of centers.

Parameterize remaining seams by arclength fraction and collar edges by cuff angle fraction. Connect corresponding points of each side to the center by straight Klein segments, matching fractions along each segment. This gives charts agreeing on edges. Derivative and inverse derivative are uniformly bounded. In radial fraction and side parameter the second derivative column of the coordinate map has the radial fraction as a common factor which cancels in comparison with a fixed reference sector. The other factors are analytic in parameters with bounded inverses by transversality. Consequently the pulled-back energy coefficients have the asserted analytic dependence, up to the center in essential-supremum norm. On joining cylinders implement twists by linear interpolation of angular shifts across the cylinder, scaling the transverse interval to a fixed one. The exterior interfaces now use fixed angular parameters.

The remaining interior Dirichlet-to-Neumann form $T$ at those interfaces is nonnegative and analytic $H^{1/2}\to H^{-1/2}$. Take a fixed bounded extension of the trace and then correct by solving the zero-trace Dirichlet problem. Coercivity and the Neumann series for the inverse give the claim. For each removed collar the two diagonal and the negative of the off-diagonal operators have Fourier multipliers
$$
 A_k=|k|\coth(\tau |k|),\qquad B_k=|k|/\sinh(\tau |k|),
 \qquad A_0=B_0=1/\tau.
$$
Minimizing the sum of interior and collar energies over interface data gives
$$
                     R=A-D-B(A+T)^{-1}B .
$$
Since $A$ controls $H^{1/2}$, $A-D$ and $B$ decay exponentially and $\|(A+T)^{-1}\|_{L^2\to L^2}\le\tau$, the claims follow. With Fourier weights $(1+|k|)^j$ in the norm, $\|R\|_{H^j\to H^j}$ is bounded by
$$
 \sup_k \big|A_k-|k|\big|+\tau\sup_k (1+|k|)^j B_k\ \sup_k B_k .
$$
One can always subdivide boxes or repeat them with smaller collar widths.

## 8. Finite analytic equality tests

Take any number $d\ge1$ of real coordinates. On vector-valued boundary functions put
$$
        W(f)=f\cdot\mathcal D f-\tfrac12\mathcal D(|f|^2).
$$
The polarization of $W$ is bounded $H^j\times H^j\to H^j$ for each integer $j\ge2$. Indeed for $D$ the symbol on frequencies $k,l$ is $(|k|+|l|-|k+l|)/2\le\min(|k|,|l|)$. On $|k|\ge|l|$ charge the output weight to $k$ at cost $2^j$ and the derivative to $l$. Use convolution of $\ell^2$ with $\ell^1$ and
$$
       \sum |l||\widehat f(l)|
       \le\left(\sum_l l^2/(1+|l|)^{2j}\right)^{1/2}\|f\|_{H^j}.
$$
Reverse roles on the other half. The same argument without a derivative bounds multiplication. For $R$ apply the multiplication bound and §7. Thus
$$
                  F(f)=W(f)f-Rf
$$
is analytic in the parameters and $f$ as an $H^2$-valued polynomial in $f$.

Take a positive integer $M$. On the ball $\|f\|_{H^2}\le3M$ bound both $\|F(f)\|_{H^2}$ and the Lipschitz constant of $F$ by $K$. For example with multiplication bound $P$, polarized bound $Q$ and operator bound $R_0$, use
$$
 K=1+PQ(3M)^3+3MR_0+3PQ(3M)^2+R_0 .
$$
Use bounds valid for vector and scalar products by adding over the coordinates. Choose $n+1>4K$. Write $\Pi$ for projection onto frequencies $|k|\le n$ on each circle. The parameter $q$ ranges over the closed real low-mode coefficient ball of $H^2$ radius $M$. Define
$$
              f=q+v,\qquad v=D^{-1}(1-\Pi)F(q+v). \tag{2}
$$
The inverse is only on high modes. Iteration from zero on the high-mode unit ball has contraction factor below $1/4$ and stays inside. The solution is real analytic near each parameter by the analytic implicit function theorem and the derivative bound. These solutions agree on overlaps. Equation (2) bootstraps to $H^j$ for all $j$ by the gain proved above. In particular the traces are smooth.

Apply the following tests with $w=W(f)$, using $d\theta$ on all circles.

1. Require $\int(|f|^2-1)^2=0$, $\Pi(Df-F(f))=0$, and $\int w=S$.
2. Form the real scalar operator $L=\mathcal D-w$. Take $m$ so large that $m+1>\|R\|_{L^2\to L^2}+\|w\|_\infty+1$ throughout the box and coefficient ball, using §7, the $H^2$ bounds and Sobolev embedding. With subscripts $l,h$ now denoting scalar frequencies at most $m$ and above $m$ in absolute value, respectively, require that the finite symmetric matrix
$$
             L_{ll}-L_{lh}L_{hh}^{-1}L_{hl}
$$
have exactly one strictly negative eigenvalue, counted with multiplicity.

These are semianalytic tests on the finite-dimensional domain. The high block controls its $H^{1/2}$ form norm and the inverse is analytic, also given by a norm-convergent Neumann series relative to $D_{hh}$. Inertia of a real symmetric matrix is a semialgebraic condition. The accepted set is compact. Indeed under test 1 the constant function has form value $-S<0$, so there is always at least one negative direction. The condition of at most one negative direction is closed and completing the square on the high block identifies the negative index with that of the matrix.

Test 1 and (2) give $|f|=1$ and $\mathcal D f=w f$ since $\mathcal D1=0$. In fact $w$ is strictly positive. The harmonic extension $U$ has $|U|<1$ in the interior by the strong maximum principle applied to $|U|^2$ and the positive integral in test 1. The Hopf lemma gives $U\cdot\partial_\nu U>0$, precisely positivity of $w$ after conversion of arclength. Test 2 says exactly one Steklov eigenvalue counted with multiplicity lies below one by the variational principle for harmonic extensions. That eigenvalue is zero. Since $f$ supplies a nonzero eigenfunction at one, the first positive eigenvalue is one. Thus every accepted parameter gives equality.

## 9. Completeness of the classification

Conversely take an equality metric, normalized as above, with $w\,d\theta$ its arclength. Its first eigenspace supplies a finite list of real boundary eigenfunctions with sum of squares one. Here is the separation argument. Use functions in the first eigenspace of $L^2(w\,d\theta)$ norm one. If the compact convex hull of their squares misses $1/S$, strict separation in the finite span supplies a smooth function $\phi$ with $\int\phi=0$ and $\int\phi f^2<0$ for all such functions. Indeed a smooth representative for the separating functional exists by the $L^2(d\theta)$ pairing, and if $u$ represents it with $\int u(f^2-1/S)<0$, take $\phi=u-(\int u)w/S$. This has integral zero and uses $\int w f^2=1$.

Replace $w$ by $w+t\phi$ for small positive $t$. Choose first eigenfunctions $f_t$ of boundary mean zero and norm one for this weight. Their energy is at most one by extremality. As $t\to0$ a subsequence converges strongly in boundary $L^2$ by trace compactness and the energy bound with boundary normalization. The limit is a normalized first eigenfunction for $w$ by lower semicontinuity and the variational characterization. But the old variational inequality gives
$$
       1\ge D_h(f_t)\ge
       1-t\int\phi f_t^2-\frac{t^2}{S}\left(\int\phi f_t\right)^2 ,
$$
where energy is that of the harmonic extension. This contradicts strict separation. Thus a finite convex combination represents $1/S$. Rescaling its functions by the square roots of $S$ times the coefficients gives a vector $f$ of unit length on the boundary.

Consequently $w=W(f)$, since $\mathcal D f=w f$. Smoothness of the eigenfunctions allows $M$ above $\|f\|_{H^2}$. The high modes then have norm at most $K/(n+1)$ by $Df=F(f)$, so (2) recovers them from $q=\Pi f$. Both tests hold. This proves surjectivity of the list onto normalized equality data.

For each accepted parameter take the canonical representative $h$ in its conformal class. Give it any smooth positive conformal length factor $\rho$ with boundary values
$$
                 \rho|_{\partial N}= w\, d\theta/ds_h .
$$
All metrics are $\rho^2 h$ and their positive constant multiples. For the normalized data modulo interior conformal changes equal to one on the boundary and diffeomorphism, identify two outputs exactly when a conformal isomorphism carries one boundary measure to the other. In negative Euler characteristic these are isometries of the hyperbolic representatives by uniqueness on doubling. In the annular case use the equal-modulus flat cylinder isometries and for the disk use its Möbius group, allowing orientation reversal throughout. If only isometry of the normalized metrics is desired, require in addition that the map pull back the full conformal metric including the chosen interior factor. This follows because an isometry itself gives such a conformal identification. No equivalence of eigenfunction frames is required.

The list of parameter domains here is countable. There is no assumption that all extremizers stay in a prescribed compact part of conformal space. Nor does the two-sided value formula alone determine whether an equality parameter exists. The formula and classification remain valid in the absence of an a priori compactness or attainment theorem.

## 10. Finiteness on compact conformal boxes and discreteness of stationary values there

The preceding tests become substantially stronger when applied simultaneously to other values. Call a datum stationary if it admits a vector $f$ of first eigenfunctions with unit boundary norm and, in the conformal parameters $p$ of §7,
$$
              \langle f,(\partial_{p_i}\mathcal D)f\rangle=0
                    \quad\text{for each }i. \tag{3}
$$
Here and below eigenvalues are normalized to one, with total boundary length $s=\int w$ variable. The brackets use integration in the angular parameters. Derivatives are in unrestricted local length and twist parameters, even at the boundary of a chosen compact box.

**Finiteness theorem.** Fix a compact box of §7 and $\varepsilon>0$. Among all stationary data with $s\ge2\pi+\varepsilon$ only finitely many $s$ occur. One compact semianalytic parameter set, or a finite union of them, suffices for all these data. Each value has only finitely many connected components of represented conformal and boundary data in this box. This includes all local maxima in that range, even ones of different heights. Across all topologies and all conformal parameters the set of such local maximum values above $2\pi$ is consequently countable.

**Stationarity at a maximum.** For local maxima in the space of conformal parameters and smooth boundary densities, the separation proof of §9 extends to (3). Use the convex hull of the joint vectors
$$
 \big(f^2,\ (\langle f,(\partial_{p_i}\mathcal D)f\rangle)_i\big)
$$
for normalized scalar first eigenfunctions. Separation from $(1/s,0)$ would give a velocity $\dot p$ and a smooth $\phi$ of integral zero such that
$$
          \langle f,\dot{\mathcal D}f\rangle-\int\phi f^2>0
$$
on that eigensphere. As in §9, adjust the density component of the separator by a multiple of $w$ to give it integral zero. This contradicts local maximality by using $p+t\dot p$ and $w+t\phi$. In the compactness argument for $f_t$ the boundary Sobolev $H^{1/2}$ bound follows from $\mathcal D=D+R$. The extra first variation of energy is $t\langle f_t,\dot{\mathcal D}f_t\rangle+O(t^2)$ because the remainder operator varies analytically in $L^2$ operator norm. Thus the limit has the same contradiction. This argument always applies to global maxima.

**No concentration.** Write $\mu=w\,d\theta/s$ and let $C$ stand for constants uniform on the box, independent of the target dimension. Total length is bounded by §1. Every short boundary arc of radius $r$ has mass tending to zero uniformly as $r\downarrow0$. Indeed the disk-chart estimate of §2 for $L_0$ strictly between $2\pi$ and $2\pi+\varepsilon$ puts mass at least $\delta$ outside any sufficiently small fixed arc about each point, uniformly by the collar coordinates. Take a logarithmic cutoff equal to one on the arc of radius $r$ and zero outside the fixed half-disk. Its energy tends uniformly to zero. Testing this scalar cutoff bounds the mass of the smaller arc by its energy divided by $s\delta$.

**Uniform bound on $w$.** Let $M=\max w$. The equation $Df=wf-Rf$ gives, on each circle, $f'$ by applying a Hilbert transform up to sign to the right side. The transform has $L^2$ norm at most one. Fix an arc $I$ of radius $r<\pi/4$, centered at a maximum point of $w$, and its concentric double $2I$. On $I$ the kernel from outside $2I$ is bounded by a constant depending on $r$, by the cotangent kernel formula. Since $|f|=1$ and $\|Rf\|_2$ is uniformly bounded,
$$
               \int_I |f'|^2\le C M\int_{2I}w + C_r .
$$
All these bounds follow in vector $L^2$ by the scalar operator norms and the triangle inequality. At the center $x$ of $I$, unit length and the circle kernel for $D$ give
$$
 f(x)\cdot D f(x)=\frac{1}{8\pi}\int_{-\pi}^{\pi}
       \frac{|f(x)-f(x+t)|^2}{\sin^2(t/2)}\,dt .
$$
This identity also follows by checking the scalar difference kernel on the Fourier modes. On $|t|<r$ the integral is bounded by $C\int_I |f'|^2$ by the one-dimensional Hardy inequality on each side, and the rest by $C_r$. Since $R$ maps $L^2$ boundedly to $H^2$, evaluation at $x$ now gives
$$
             M\le C M\int_{2I}w+C_r .
$$
Choose $r$ uniformly small by no concentration to absorb the first term. This bounds $M$ without a target dimension assumption.

**Higher norms and a common parameter set.** The bound for $M$ makes the scalar high block positive for a fixed cutoff, so the first eigenspace dimension is uniformly bounded by the corresponding low-mode dimension. A constant target orthogonal transformation and removal of zero components therefore bound $d$ in (3). Also $Df=wf-Rf$ bounds $\|f\|_{H^1}$. Here is the bootstrap to §8. For the polarized $D$ defect use the same smaller-frequency estimate with inputs in $H^a$, $a\ge1$. On $|k|\ge|l|$ charge an output weight of exponent $a-3/4$ to $k$ and spend the remaining $3/4$ derivative there to reduce $|l|$ to $|l|^{1/4}$. The latter times the second input is summable by Cauchy–Schwarz. Thus $W(f)$ is bounded in $H^{a-3/4}$. Multiplication by $f$ preserves this bound. Indeed the Fourier coefficients of $f$ are summable even with weight $a-3/4$, so weighted convolution applies. Consequently $Df$ is bounded there and $f$ gains $1/4$ derivative at each step. Four steps give a uniform $H^2$ bound. The argument for $R$ uses its smoothing property.

Take a sufficiently large common parameter ball and cutoff in §8. Replace the test $\int w=S$ by $\int w\ge 2\pi+\varepsilon$ and add (3). All tests remain analytic equalities and semianalytic conditions and the accepted set remains compact. Along a differentiable arc of accepted parameters,
$$
    \frac{d}{dt}\int w
       =\frac{d}{dt}\langle f,\mathcal D f\rangle
       =2\langle \dot f,wf\rangle+\langle f,\dot{\mathcal D}f\rangle=0
$$
by $|f|=1$ and (3). A compact semianalytic set admits a finite stratification into connected real analytic manifolds by the classical semianalytic stratification theorem. Hence only finitely many values occur. Each level is itself compact semianalytic. Its image in the parameters and density has finitely many connected components by continuity. The union over the countably many boxes, topologies and reciprocal integer gaps proves the theorem.

In particular for a topology with $S>2\pi$, the equality data on every compact conformal box admit finitely many semianalytic parameter sets. This need not give finitely many metrics. If the strict gaps in §3 hold between $S$ and all possible cut predecessors, the same argument there with $L_0$ strictly between those values and $S$, choosing the collar error small enough to remain below $S$, excludes degeneration of equality metrics. Then compactness of the thick conformal locus gives a finite atlas modulo changes of marking. The existence of a strict gap was never used for the series or the countable classification.
