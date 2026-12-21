# The cost of a marked degree

A matrix can have a sharp geometric blowup at an explicit threshold while its dependence on an integer observation grows faster than any computable bound.

Use the zero-one matrices with disjoint marked identity blocks of size four constructed in [Spectra.md](Spectra.md). Let $Y_t$ be the expected-cost sublevel and $D_0,D_1,\ldots$ the disjoint-support two-spheres on the marks. Set $c=1/4$. All Lipschitz constants refer to Euclidean metrics induced from the products of simplices. For a feasible list of marked degrees $d$ including $d_0=1$, let $L_d(t)$ be the infimum of the Lipschitz constants of retractions to $D_0$ with those degrees.

**Theorem.** There is an absolute $b>0$ and, for each matrix and feasible tuple, a finite constant $B_d$ such that for every $0\le t<c$,

$$
b\sqrt{\max_j|d_j|}
\ \le\ \sqrt{c-t}\,L_d(t)\ \le\ B_d.
$$

Moreover there exists one fixed matrix with a code mark and an output mark for which the following holds. For each $N$ consider all feasible code degrees $e\in\{0,\ldots,N\}$. For each take the infimum over retractions having that code degree, leaving the output unrestricted. Take the maximum of these infima and multiply by $\sqrt{c-t}$. The resulting quantity eventually exceeds every total computable function $\mathbb N\to\mathbb N$, uniformly for $0\le t<c$. Use zero for an empty maximum.

## Degree lower bound

For any marked block, the space of laws supported on that block with cost at most $t$ is the identity-matrix sublevel treated in [Recovery.md](Recovery.md). The marked sphere includes by a homotopy equivalence. For $0<c-t<1/16$ the small round sphere there of radius $\sqrt{2(c-t)}$ also includes by a homotopy equivalence. Restricting a retraction to this small sphere therefore gives absolute degree $|d_j|$ into $D_0$.

The target is bi-Lipschitz to a unit round two-sphere by normalizing $p-q$ in Euclidean norm. Its inverse rescales to $\ell^1$ norm two and takes positive and negative parts. A map between unit spheres with Lipschitz constant $M$ has absolute degree at most $C M^2$ for an absolute constant $C$. Here is a direct justification. Transfer both spheres to the boundary of a fixed tetrahedron by radial bi-Lipschitz maps. Subdivide each domain face into $l^2$ similar triangles with $l$ a sufficiently large constant multiple of $M+1$, rounded up. The image of each vertex star has diameter below a Lebesgue number for the target open stars. A simplicial approximation therefore exists, and each triangle contributes at most one in absolute value to the coefficient on a given target triangle. For nonzero degree the original map is surjective, so $M\ge1$ and the triangle count is at most a constant times $M^2$.

Rescaling the small sphere proves the lower bound near $c$. For $c-t\ge1/16$, apply the same estimate to the original fixed marked sphere and absorb the fixed factor into $b$.

## Upper bound with the target fixed pointwise

The row complex $K$ of these matrices at zero is unchanged up to but excluding $c$. Its next game value is $c$ since every minimal nonface has size at most four and a full marked block has value $1/4$. Use the common comparison $H$ from [Recovery.md](Recovery.md) with $a=0$. At cost zero every positive row of $p$ belongs to the support of $H(p,q)$, as $d_i=(Cq)_i=0$ there and $c+\alpha v_i>0$ in that construction. Thus the straight segment to row projection stays inside $|K|$ on $Y_0$. In particular $H$ induces the intended identifications of the marked degrees.

Choose a Lipschitz map $f:|K|\to D_0$ with these degrees on the marked row spheres. Such a map exists by the degree comparison in [Spectra.md](Spectra.md) and simplicial approximation between finite polyhedra. Then $G=fH$ has the desired degrees and the stated Lipschitz order, but its restriction to $D_0$ might only have degree one.

We describe a correction whose cost is bounded independently of $t$. Choose a fixed Lipschitz homotopy $J$ on $D_0$ from $G|_{D_0}$ to the identity. To obtain one, approximate a continuous homotopy by a piecewise linear map into the round sphere's ambient space after the bi-Lipschitz identification above. Normalize a sufficiently close approximation and add short normalized straight interpolations to the prescribed Lipschitz endpoints. These operations have bounded Lipschitz constants on the compact cylinder.

In an ambient neighborhood of $D_0$ inside the product of simplices there is a Lipschitz retraction $\rho$ to $D_0$. Restrict the difference of the two laws to the target indices, subtract its coordinate mean, rescale to $\ell^1$ norm two and take positive and negative parts. The denominator is bounded away from zero near $D_0$. With $s$ the distance to $D_0$, choose $\varepsilon>0$ so small that for $s\le 2\varepsilon$ this formula is defined and the whole segment to $\rho(y)$ lies where the cost is less than $c/2$. This follows from compactness, zero cost on the mark and continuity. On this segment $G$ has a fixed Lipschitz bound by [Recovery.md](Recovery.md). Also take the neighborhood disjoint from the other compact marks.

For $s\ge2\varepsilon$ retain $G(y)$. On $\varepsilon\le s\le2\varepsilon$ evaluate $G$ along the segment from $y$ to $\rho(y)$ at fraction $2-s/\varepsilon$. For $0\le s\le\varepsilon$ use $J(\rho(y),1-s/\varepsilon)$. These formulas agree at the seams and give the identity on $D_0$. For clarity about Lipschitz bounds across the seams, the modified map on the fixed neighborhood is Lipschitz on a slightly larger open neighborhood by the same formulas and the segment bound. Locally this follows by dividing any short ambient line segment at seam crossings, or using the elementary finite closed-cover gluing inequality on an interval. Compactness then gives a uniform bound there. Pairs with one point in the modified region and the other outside a slightly larger neighborhood have distance bounded below. Pairs outside the modified region use the original estimate for $G$. This proves the upper bound.

## One matrix with unrestricted growth

Fix a numbering of programs on natural number inputs and use the pairing $e=(i+j)(i+j+1)/2+j$. Consider the computably enumerable relation consisting of $(e,d)$ whenever program $i$ on input $j$ halts with natural number output $d$. By [Spectra.md](Spectra.md) one fixed matrix realizes exactly this relation on its code and output marks throughout the prescribed range. In particular each feasible code forces its output.

Let $F: \mathbb N\to\mathbb N$ be any total computable function. Choose an index $i$ for the program with output

$$
d(j)=(j+1)^2\left(1+\max_{h\le j^3}F(h)\right)^2.
$$

For large $N$, take $j=\lfloor\sqrt{N}/2\rfloor$. The paired code is at most $N$ since $i$ is fixed, and $j^3\ge N$. The degree lower bound gives a normalized cost at least $b(j+1)(1+F(N))$, eventually exceeding $F(N)$ independently of $t$. Each individual feasible code has finite normalized cost by the upper bound. The growth conclusion concerns the worst feasible code below a bound, not every individual code.
