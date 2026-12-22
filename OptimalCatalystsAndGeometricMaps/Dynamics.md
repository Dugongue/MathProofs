# Universal maps by deleting one scalar observation of a quadratic flow

Between connected finite complexes, **every continuous map up to homotopy** can occur by forgetting one coordinate in a linear observation of a whole attractor, after puncturing both observed images at zero. This works arbitrarily close to zero. All forward trajectories converge to one equilibrium. With fixed source and target homotopy types, the map alone can record any Boolean predicate of a fixed finite list of halting tests.

We combine the observation mechanism from [Flows, Theorem 1](../IncidenceAndCatalystLaws/Flows.md), following [Yuan and Sun](https://hexagonmath.org/pdf/2612.05984v1) and [Ganz](https://hexagonmath.org/2612.00734v1), with the sheet construction of [Topology, Theorems 1 and 2](../CatalystBoundsAndGeometricRealizations/Topology.md). For context on homotopy of diagrams see [Computing Homotopy Classes for Diagrams](https://link.springer.com/article/10.1007/s00454-023-00513-0). The key modification below gives all sheets the same domain. Dropping a scalar then creates exactly a prescribed set of new identifications.

## 1. A single scalar for a batch of faces

Write $B$ for the set of nonhalting positions of a tuple of programs. We use one fixed rational quadratic vector field plus an effectively varying rational constant. The cited box theorem supplies a compact global attractor and a fixed linear observation giving any finite list of rational polynomials without constant terms on a box with coordinates ranging independently over $[0,h_i]$. Positivity of each $h_i$ can be any fixed increasing predicate of $B$. The observed equilibrium is zero. Constant predicates allow all coefficients of the equation to be fixed.

For an observed image $Y$ write $Y^\times_\epsilon$ for its nonzero points of norm at most $\epsilon$, allowing infinity. Our maps are actual coordinate projections of these spaces. No projection is required to preserve the sphere of a particular radius.

**Theorem 1.** Let $K$ be a finite complex on $m\ge1$ vertices. Give each nonempty face an increasing activation predicate so the active faces form a subcomplex with all vertices. Color each face by one of finitely many colors, with one permanent color. For a set $J$ of visible colors including the permanent one, suppose the active faces of those colors form a subcomplex $K_J$ containing all vertices. Simultaneously for every such selection, the spaces $Y_J^\times_\epsilon$ have the homotopy type of $K_J$. Inclusions for increasing $J$ are modeled by deleting one coordinate per newly visible color. The diagram equivalences work for every $\epsilon>0$ including infinity.

**Proof.** Use a box coordinate $v_\sigma$ per face with its activation predicate and always positive sides for $r,s$. Write $\lambda=r+s$, $t=r/\lambda$ for positive $\lambda$. Divide the unit interval into $m$ equal chambers with midpoints $a_k$. Let $A$ be the product of squared distances to internal walls and $p(t)=\prod_k(t-a_k)$. Choose rational interpolation polynomials with $f_\sigma(a_k)=0$ if $k\in\sigma$ and $k$ otherwise, and $g(a_k)=k$. Observe
$$
 x_\sigma=\lambda^D A(t)v_\sigma,\quad X=\sum_\sigma x_\sigma,\quad
 y=Xp(t),\quad y'=Xtp(t),\quad z_\sigma=x_\sigma f_\sigma(t),
 \qquad b_c=g(t)\sum_{\sigma\text{ of color }c}x_\sigma
$$
where $X$ is shorthand and $b_c$ is retained exactly when $c\notin J$. Large $D$ clears denominators and gives zero when $\lambda=0$. Every nonzero image has $X>0$, unchanged by projection.

Normalize by $X$ and write $u=x/X$. The possible $u$ form the full simplex of active faces. Away from midpoints the ratio $y'/y$ recovers $t$. At distinct midpoints $a_k,a_l$ equality of normalized observations requires precisely that every face of positive mass contain both vertices and be visible. Indeed the extra scalar for each invisible color records its total mass times the midpoint index. Nonnegativity rules out cancellation.

For detail about punctures, on each chamber the normalized data at fixed $t,u$ occur for
$$
 0<X\le A(t)\max(t/h_r,(1-t)/h_s)^{-D}
 \left(\max_{\sigma\ \mathrm{active}}u_\sigma/h_\sigma\right)^{-1}.
$$
This follows by maximizing $\lambda$ and the sum of the $v_\sigma$ independently. Also require $X$ times the norm of the normalized data to be at most $\epsilon$. Move $t$ linearly to its chamber midpoint keeping $u$ fixed, reducing $X$ when needed by taking its minimum with the two current upper bounds. Both bounds stay positive and continuous within each chamber away from internal walls. At overlaps the midpoint data are fixed. These formulas are continuous on the image since away from zero one can work locally on compact annuli on which the finitely many chamber images are closed and the parametrizations injective. At midpoints adjust $X$ linearly to one common sufficiently small positive constant, possible by compactness for all selections. In sheet $k$ move mass on faces invisible or missing $k$ to the singleton $\{k\}$, keeping $X$ fixed. This fixes overlaps. The result is the core
$$
 C(K_J)=\bigcup_k\Delta\{\sigma\in K_J:k\in\sigma\}
$$
in $u$ coordinates with the other normalized data zero. These core embeddings commute with projections. On the barycentric subdivision, sending each face to its coordinate vertex and extending linearly on chains gives a natural equivalence to the core. Indeed the covers indexed by $k$ of chains containing $k$ in their smallest face and of the displayed simplices have matching intersections, either empty or contractible (a cone and a simplex). Apply the nerve lemma or gluing along subcomplexes. $\square$

## 2. Diagrams of maps

**Theorem 2.** Every diagram of nonempty connected finite simplicial complexes and simplicial maps indexed by a finite poset with least element admits a natural zigzag of objectwise homotopy equivalences to a diagram of coordinate projections as above, with one fixed equation. For a chain each successive map needs only one scalar deletion. In particular every continuous map between connected finite polyhedra up to homotopy is realized by one scalar deletion.

**Proof.** Write $X_p$ for the complexes and $f_{pq}$ for the maps. Form the poset of pairs $(p,\sigma)$ for nonempty faces, ordered by
$$
 (p,\sigma)\le(q,\tau)\quad\Longleftrightarrow\quad
 p\le q,\ f_{pq}(\sigma)\subseteq\tau .
$$
In its order complex take the subcomplex $L_q$ on indices at most $q$. It retracts up to homotopy onto the subdivision of $X_q$ by sending $(p,\sigma)$ to $(q,f_{pq}(\sigma))$. The composite with inclusion is pointwise above the identity, giving a homotopy by triangulating each chain prism with the lower vertices first. The maps to the subdivisions commute strictly with the diagram maps on face posets. The induced subdivision maps agree up to homotopy with the original maps by straight interpolation in each image simplex. For strict naturality to the original complexes one can instead use the following map on $L_q$. At each vertex $(p,\sigma)$ take the image under $f_{pq}$ of the barycenter of $\sigma$, extending linearly along chains. These maps commute exactly and are homotopic to the preceding equivalences.

Give the $L_q$ a common vertex set as follows. In each layer $p$ above the least element choose a spanning tree of the subdivided $X_p$, and one edge joining it to the least layer, using any face there and its image. Adjoin all these trees and joining edges to every $L_q$. Each missing layer attaches just a tree at one point, so the inclusions from the original diagram are objectwise homotopy equivalences. Color those trees, joining edges and the least layer permanently. Every other simplex has a largest layer, which is its color. At $q$ make exactly the colors at most $q$ visible. Apply Theorem 1 with constant activations. On a chain only one new color appears per step. Simplicial approximation proves the final assertion. $\square$

**Theorem 3.** Fix any finite poset with least element. For every subset $S\subseteq[n]$ prescribe an arbitrary diagram on this poset as in Theorem 2, with a compatible choice of base vertices in each diagram. One fixed equation with varying constant forcing and one fixed diagram of projections realize the prescribed diagram for $S=B$. In a two-object chain the two homotopy types and the map between them can thus be prescribed separately for every pattern, with only one scalar deletion.

**Proof.** Take the product poset of subsets and diagram indices. Along a strict increase in subset use the constant map to the destination base vertex. This composes by the base vertex condition. Carry out the construction of Theorem 2 on this product. For a nonpermanent simplex whose largest layer is $(S,p)$, use activation $S\subseteq B$ and color $p$. Permanent faces are always active. At index $q$ the resulting complex is exactly the enlarged $L_{(B,q)}$. Thus restricting the equivalences to this row proves the claim. $\square$

## 3. Information in a single deleted coordinate

**Theorem 4.** With a fixed projection deleting one scalar and effectively varying rational forcing, deciding whether the map of punctures is nullhomotopic can be undecidable even when the source always has type $S^3$, the target always has type $S^2$, and all induced homology maps are identical under these identifications. Alternatively, with both types $S^d$ for fixed $d\ge1$, deciding whether the projection is a homotopy equivalence can be undecidable. In both versions the answer can be prescribed as any Boolean predicate of $B$.

**Proof.** In the first case choose the Hopf map or the constant map. The former is essential by the homotopy exact sequence of the circle fibration. Reduced homology maps vanish in both cases. In the second use identity or constant. Take simplicial approximations, choosing the target base vertex as the image of the chosen source vertex. Apply Theorem 3. Equivalences of the source and target preserve each tested property. A single nonhalting test yields undecidability. $\square$

**Theorem 5.** Every computably enumerable set $E$ has the following realization with all coefficients and both observations fixed. Let $P$ delete one scalar between the two punctured observations. The source is simply connected of type $S^2\vee S^2$ and the target simply connected of finite four-dimensional homotopy type. In the source degree coordinates, the class $(1,n)$ belongs to the image of
$$
 P^*:[Y_{\rm target}^\times,S^2]\longrightarrow[Y_{\rm source}^\times,S^2]
$$
exactly for $n\in E$. Even at negative instances the associated integral degree equations admit compatible solutions modulo every positive integer. This holds at every puncture radius.

**Proof.** Use the [uniform extension theorem](../PartialObservationsAndArithmetic/topology.md) as in [Topology, Theorem 3](../CatalystBoundsAndGeometricRealizations/Topology.md). It gives a fixed pair with the wedge as subcomplex and four-cells attached by sums of Whitehead products. The extension conditions on sphere degrees are twice the specified quadratic forms, with the stated integral and profinite properties. The inclusion is a cofibration, so extension up to homotopy and extension agree by homotopy extension. Take finite polyhedral models via simplicial approximation and mapping cylinders. Theorem 2 models this inclusion itself by the single deletion. Applying homotopy classes into the sphere identifies the two restriction images, giving the result with the same degree equations. No actual section of the projection is required. $\square$

**Theorem 6.** Fix $n$ and nonnegative halting-query batch capacities $b_1,\ldots,b_r$. There is a family as in the Hopf case of Theorem 4 for which deciding nullhomotopy from the promised forcing is possible with those capacities exactly when
$$
 \prod_{j=1}^r(1+b_j)\ge n+1.
$$
The family is independent of the capacities.

**Proof.** Choose nullhomotopy for even $|B|$. For the upper bound a generating tuple can be recovered by enumeration and exact comparison of rational forcings on the promise. Any tuple found has the correct parity by Theorem 4. The number of halts can be found by successive interval partitions using queries asking whether at least a given number halt, dividing into at most $b_j+1$ subintervals per batch.

For necessity use [the finite evidence graph theorem](../DecisionSwitches/Queries.md). Subsets start full and shrink by enumerated deletions. A walk supplies one program per position halting upon deletion and hence a promised forcing. Along a full chain of single deletions parity changes $n$ times. The cited theorem gives the lower bound for any algorithm on such walks, hence also for the forcing input. $\square$

These maps concern punctured images. Each entire observed image is star shaped by scaling the face coordinates of the box. The statements make no identification of the punctured observation with the punctured attractor itself.
