# Graph isomorphisms on a common sharp scalar curvature level

Fix any dimension $n\ge 4$. All graphs in the statement are finite undirected simple graphs, possibly disconnected. A choice of numbering is allowed in the construction. The output carries no marked vertex, curve, decomposition or covering map.

**Theorem.** There is a closed connected oriented smooth Riemannian $n$-manifold $(X_G,g_G)$ for each graph $G$, with $R_{g_G}\ge -n(n-1)$, such that the following conditions on $G,H$ are equivalent.

1. $G$ and $H$ are isomorphic.
2. Their manifolds are orientation-preservingly isometric.
3. Their manifolds are diffeomorphic.
4. Their manifolds are homotopy equivalent.
5. Their fundamental groups are abstractly isomorphic.

In fact **every** group isomorphism determines a graph isomorphism, insensitive to inner automorphisms. There is a section taking graph isomorphisms to orientation-preserving isometries, respecting identities and composition. In particular $\operatorname{Aut}(G)$ is a retract of $\operatorname{Out}(\pi_1 X_G)$.

These assertions require no scalar comparison conjecture. The following additional conclusions use Theorem 1.1 as stated in [Stephen McCormick's Hexagon preprint](https://hexagonmath.org/pdf/2701.01610v1). Its proof is an external input.

There is a constant $V_n>0$ independent of the graph. Put

$$
q=2|V(G)|+3,\qquad W_q=q\cdot q!\,V_n,\qquad c=n(n-1).
$$

Then for **every** graph of the indicated order,

$$
\sigma(X_G)=-c W_q^{2/n},\qquad
\inf_{R_g\ge -c}\operatorname{Vol}_g(X_G)=W_q.
$$

Neither extremum is attained. The same $W_q$ fixes the exact volume mass ranges and the least possible slice mass in §5. Thus graphs of equal order have the same sharp values even when their fundamental groups distinguish them.

This is a representation of objects and isomorphisms. The construction uses a factorial cover and makes no polynomial size assertion.

## 1. A single hyperbolic block

We need a closed connected oriented hyperbolic $n$-manifold $B$ of curvature $-1$, a simple closed geodesic $A$ with trivial normal holonomy and an embedded tube of radius greater than $\operatorname{arsinh}2$, and a surjection

$$
\pi_1 B\longrightarrow F_2
$$

killing $\pi_1 A$, where $F_2$ is free of rank two. We give details ensuring that the geodesic and the surjection coexist.

Use the arithmetic construction in [Geodesic gluing, §6](../ComparisonAndGluing/Circles.md), based on the cocompact lattice theorem for anisotropic admissible forms over totally real fields (see also [Kolpakov, Reid and Slavich, §§2, 5](https://arxiv.org/pdf/1703.10561)). Over $\mathbb Q(\sqrt2)$ put $d=1+\sqrt2$, $b=d^2-1$ and take the form

$$
-bX_0^2+X_1^2+\cdots+X_n^2.
$$

Its conjugate is positive definite. Take a torsion-free finite-index subgroup $\Gamma$ of the sheet and orientation preserving integral group, by Selberg's lemma. In the hyperboloid take the nested coordinate line $L$ and hyperplane $P$ through coordinates $0,1$ and $0,\ldots,n-1$ respectively. The subgroup $H_S$ of $\Gamma$ fixing the coordinate normal vectors of $S$ pointwise acts cocompactly on $S$ for $S=L,P$. For $P$ this is the same lattice construction. For $L$ the integral group contains the translation with block $\left(\begin{smallmatrix}d&1\\ b&d\end{smallmatrix}\right)$, a positive power of which belongs to $\Gamma$.


Choose $r>\operatorname{arsinh}2$. A common finite-index congruence restriction makes the closed $3r$-neighborhoods of **each** subspace embed modulo its resulting stabilizer. Indeed take a compact set meeting every $H_S$-orbit in that neighborhood, by cocompactness. Only finitely many elements of $\Gamma$ move it to meet itself. For each such element outside $H_S$ choose a nonzero proper ideal modulo which it moves some coordinate normal vector. Require matrices of $\Gamma'$ to be the identity modulo all the chosen ideals, for both subspaces. If $\gamma\in\Gamma'$ moves the neighborhood to meet itself, multiply on the left and right by elements of $H_S$ to reach one of the finitely many tested elements. That element still fixes the normal vectors modulo the ideals, so it belongs to $H_S$ and hence so does $\gamma$. This proves the assertion, with stabilizers $\Gamma'\cap H_S$. Write $P_0,L_0$ for the resulting embedded submanifolds of $\mathbb H^n/\Gamma'$. The hypersurface is two-sided, and the geodesic has trivial normal holonomy.

Cut along $P_0$ and take any connected component $N$, including its boundary. Choose a boundary component $C$ and write $K=\pi_1N$ and $J=\pi_1 C$ inside $K$. In the universal hyperbolic space the closure of a component cut out by the lifts of $P_0$ is convex, since it is the intersection of the chosen half-spaces. It covers $N$ and its boundary consists of whole, mutually separated hyperplanes. Thus the indicated groups inject, and $J$ is the stabilizer in $K$ of a chosen boundary plane, which we take to be $P$ by choice of lift.

The index of $J$ is infinite. There is at least one other boundary plane upstairs, since otherwise the quotient of a half-space by a group preserving its boundary would have unbounded distance from the boundary. The other plane has infinite stabilizer in $K$ by compactness of its boundary quotient. Its intersection with $J$ is trivial, since a pair of hyperplanes at positive distance has a unique common perpendicular and an isometry preserving each fixes its endpoints. Also, $J$ is separable in $K$ directly by reduction modulo ideals. Every element outside $J$ moves the coordinate normal vector, which is fixed by $J$. Choose three distinct cosets $g_iJ$ and impose finitely many congruences fixing the vector and excluding $g_i^{-1}g_j$ for $i\ne j$. The resulting finite-index subgroup $U$ contains $J$ and has index at least three. Taking its normal core $K_0$ in $K$, the number of lifts of $C$ as connected boundary components in the corresponding connected cover $N_0$ is
$[K:K_0J]\ge[K:U]\ge3$.

Double $N_0$ along all its boundary components by the identity. This gives our $B$ with $V_n=\operatorname{Vol}(B)$. The metric doubles smoothly since the boundary is totally geodesic in the hyperbolic metric. The embedded $3r$ collars lift and double. Take any closed lift of $L_0$ on a doubled copy of $C$. Its $r$-tube embeds, since the corresponding tube is inside the collar of $P_0$ and the lifted doubled collar covers that collar. Its normal holonomy is trivial. Collapsing the two pieces outside thin collars to separate vertices and mapping each full collar to an interval gives a map to a graph of two vertices with at least three parallel edges. It induces a surjection on fundamental groups by joining collar crossings with paths in the connected pieces. The geodesic maps to a point. Composing with a free quotient gives the required surjection.

## 2. All permutations act on the attaching regions

For $q\ge3$ take the regular connected cover $B_q\to B$ given by the composite surjection onto $\mathfrak S_q$ sending a free basis to a transposition $(1\,2)$ and the full cycle $(1\,2\,\dots\,q)$. Its volume is $q!\,V_n$. The preimage of the chosen open tube is a disjoint collection of tubes each projecting isometrically to the original, since its fundamental group maps trivially. Fix one of them and label the others by the deck action, so that $\tau$ sends tube $\sigma$ to tube $\tau\sigma$. Fix an arclength coordinate modulo length and a parallel normal frame downstairs, and pull them back to all these tubes. The indicated actions preserve these coordinates exactly.


Associate to $G$ a connected simple graph $D$ by adding one new leaf at each original vertex, a central vertex adjacent to all original vertices and two leaves adjacent to the central vertex. Thus $|V(D)|=q$. The central vertex is the unique vertex of largest degree, and the original vertices are exactly its neighbors of degree at least two. This works also for the empty graph. Any isomorphism of the original graphs extends functorially to the new graphs by carrying along the corresponding leaves and matching the two extra leaves in a fixed order. Number the vertices of each $D$ by $1,\ldots,q$.

Take one copy of $B_q$ at each vertex of $D$. For every $\sigma\in\mathfrak S_q$ such that $\{\sigma(1),\sigma(2)\}$ is an edge, join these two vertices by surgery along the geodesics labeled $\sigma$ in the respective copies. More precisely, remove smaller open tubes of a fixed radius and identify the boundaries using the identity on the geodesic and a fixed reflection in the normal sphere, in the pulled-back coordinates. This reverses the boundary orientations and gives $X_G$. The multigraph $\mathcal D$ of these gluings has $2(q-2)!$ parallel edges over each edge of $D$ and no other edges. Unused tubes remain intact. The punctured pieces are connected by codimension, hence so is $X_G$.

To specify the metric, modify the hyperbolic metric near each used tube boundary by a common smooth cutoff to a product collar with a fixed round normal sphere and the given arclength coordinate. For instance in the normal polar form
$dt^2+\cosh^2(t)\,ds^2+\sinh^2(t)\,g_{S^{n-2}}$
replace the two positive warping functions by constants near the inner end, interpolating smoothly inside the prescribed tube. The collars glue isometrically. A single constant rescaling achieves the scalar bound on all graphs, since only the hyperbolic region and a common compact collar model occur.

An extended isomorphism acts as a permutation $\tau$ on numbered vertices. From each piece to its image use the deck transformation $\tau$. The rule for tube labels makes the gluings commute, because $\tau\sigma$ has first two entries $\tau(\sigma(1)),\tau(\sigma(2))$ and the collar coordinates are unchanged. These orientation-preserving isometries compose exactly.

## 3. Recovering the graph from the abstract group

By general position the deletion of the geodesic tubes leaves the fundamental group of each piece unchanged. Indeed loops and homotopies avoid the core circles since their codimension is at least three. Each boundary has fundamental group $\mathbb Z$ since $n-2\ge2$, injecting as the group of the core geodesic. Van Kampen and Bass–Serre theory identify $\Pi=\pi_1 X_G$ with the fundamental group of this graph of groups. Its tree $\mathcal T$ has quotient $\mathcal D$, vertex stabilizers isomorphic to $\pi_1 B_q$ and infinite cyclic edge stabilizers. The action has no inversions.

At a vertex of $\mathcal T$ the incident edges correspond to the lifts of the used geodesics in the universal hyperbolic cover of $B_q$. Indeed the full stabilizer of a lifted line is the image of the fundamental group of the embedded circle, by covering space theory, and the incident edges of that type are the cosets of this subgroup. Different lifts are distinct lines. Thus the stabilizers of any two distinct incident edges have trivial intersection, since a nonidentity element of this torsion-free cocompact hyperbolic group has a unique translation axis. In particular two different vertices have stabilizers with nontrivial intersection exactly when they are adjacent. An element fixing both fixes their entire joining segment.


We now characterize the vertex stabilizers intrinsically. Suppose $\Lambda\le\Pi$ is isomorphic to the fundamental group of any closed connected oriented hyperbolic $n$-manifold. Then $\Lambda$ fixes a vertex. To see this let $E$ be the free abelian group on edges of $\mathcal T$ oriented consistently on each orbit, with finite support. Since every edge stabilizer $C$ in $\Lambda$ is cyclic or trivial, Poincaré duality with local coefficients and the homology induction formula give

$$
H^1(\Lambda;E)\cong H_{n-1}(\Lambda;E)
\cong\bigoplus_{[e]\in\Lambda\backslash\operatorname{Edges}(\mathcal T)}
H_{n-1}(\Lambda_e;\mathbb Z)=0 .
$$

Indeed the closed hyperbolic manifold is an oriented classifying space. Its universal cellular chains resolve the trivial module. Tensoring those chains with each orbit module $\mathbb Z[\Lambda/C]$ gives the chains of the corresponding $C$-cover, a classifying space for $C$. Homology commutes with the direct sum.

The signed edge chain from a base vertex $x$ to $gx$ is a cocycle by cancellation of backtracking. It is therefore $gm-m$ for a single $m\in E$. Its $\ell^1$ norm, the distance from $x$ to $gx$, is at most $2\|m\|_1$. A bounded orbit in a tree has a fixed center in the geometric realization, as seen from the midpoint of a diameter of the orbit. Absence of inversions gives a fixed vertex.

It follows that the maximal subgroups among those isomorphic to fundamental groups of closed connected oriented hyperbolic $n$-manifolds are precisely the vertex stabilizers. Each such subgroup lies in a vertex stabilizer by the fixed point argument, and a vertex stabilizer cannot lie in any other because the pairwise intersections are at most cyclic. Distinct vertices give distinct subgroups. Forming their graph of nontrivial intersections recovers $\mathcal T$ with its conjugation action. Taking the quotient by this action and forgetting parallel multiplicities recovers $D$. Extracting the induced graph on the specified neighbors of the center recovers $G$.

This procedure commutes with group isomorphisms, and inner automorphisms act trivially after the quotient. The isometries constructed in §2 induce the specified isomorphisms after recovery since they carry each vertex piece to the corresponding one. This proves the assertions on witnesses and all the equivalences, including the split surjection on outer automorphisms.

## 4. A common exact cost for graphs with cycles

From now on assume McCormick's comparison input. We explain how to go beyond the tree case of [Geodesic gluing, §§2–5](../ComparisonAndGluing/Circles.md). Allow a finite connected loopless multigraph of closed oriented hyperbolic $n$-manifolds $M_v$ with at least two vertices. Join them along distinct simple closed geodesics using the product gluing above, with equal lengths on each matched pair, trivial normal holonomies and disjoint embedded tubes of radius greater than $\operatorname{arsinh}2$ at each vertex. Write $X$ for the resulting smooth manifold. We claim

$$
L_c(X):=\left(\frac{\max(0,-\sigma(X))}{c}\right)^{n/2}
=\sum_v \operatorname{Vol}(M_v).
$$


**Lower bound.** Use one normal hyperbolic extension of dimension $2n-1$ per vertex with trivial extra representation. Perform all the open domain gluings of [§2 of the geodesic construction](../ComparisonAndGluing/Circles.md) at once. Here are the details needed for cycles. Choose a common $R>2$ with $\operatorname{arsinh}R$ strictly inside all the available radii. The model at the ends $v,w$ of each edge has coordinates $(x,u,v')$, where $x$ is on the geodesic, and projected distance parameters

$$
a=\frac{|u|}{\sqrt{1+|v'|^2}},\qquad
b=\frac{|v'|}{\sqrt{1+|u|^2}},\qquad ab<1 .
$$

The regions $a<R$ and $b<R$ are the inverse images of the corresponding tubes by the nearest projections at $v$ and $w$ respectively. Delete $b\ge R$ from the first and $a\ge R$ from the second, and identify the common open region $a,b<R$. At any vertex the inverse images of the tubes for different incidences are disjoint, with disjoint closures. No point belongs to three charts, and each chart embeds as an open set. Its domain is connected by contraction of normal coordinates at fixed projection, which preserves all the deletions in the sense that retained points stay retained.

There are smooth nonnegative functions $\lambda_v$ on the quotient summing to one and positive only within the corresponding charts. Off the overlaps give the unique chart weight one. On the displayed overlap set $\lambda_v=\eta(a)$ and $\lambda_w=1-\eta(a)$, using a smooth step from zero at $1$ to one at $2$. These weights are constant in the needed neighborhoods of either frontier because $ab<1$. They separate points with no common chart. Their gradients are uniformly bounded because $\operatorname{arsinh}a$ is a projected distance and the step varies only for $1\le a\le2$. Thus the quotient is Hausdorff, and on any Cauchy sequence some weight is eventually bounded below by a positive constant. Short joining paths then stay in that chart. The tail converges in its complete uncut extension and cannot approach a deleted frontier since the chosen weight vanishes near such a frontier. This proves completeness of the resulting smooth hyperbolic manifold $Y$.

Use the closed forms $\alpha_v$ of [Geodesic gluing, §3](../ComparisonAndGluing/Circles.md), cutting off each projection separately over its disjoint tubes. Each form restricts to the volume form of its own core and vanishes on the others. Every signed sum has comass at most one and strictly below one off the union of the cores. Indeed on overlaps this is exactly the two-core estimate there, and elsewhere it follows from contraction by the normal projection away from its core.

Collapsing the surgery spheres to their base points and interpolating in collars gives $F:X\to Y$ through the union of the cores, with

$$
F_*[X]=\sum_v [M_v]
$$

where the right side denotes the images under inclusion. Inside the union the top homology splits as that of the individual cores by Mayer–Vietoris, adding one core at a time since each intersection is a disjoint union of circles. The coefficients are local degrees one away from the collars. Thus the period of $\omega=\sum_v\alpha_v$ on $F_*[X]$ equals the displayed sum of volumes. Every smooth representative of $F$ has integrated absolute $n$-Jacobian at least that period. By McCormick's Theorem 1.1 and [the Yamabe normalization](../ComparisonAndGluing/Wedges.md), this gives the claimed lower bound.


A metric of scalar curvature at least $-c$ and volume equal to this period would force the map class to contain a totally geodesic isometric immersion by the same theorem. The strict comass estimate confines the image to the union of the cores. By dimension some point lies away from the intersection circles. Total geodesicity then forces the whole image into that single core, by following geodesics from the point. This contradicts the positive periods of the other forms.

**Upper bound.** First perform the gluings of a spanning tree. The upper bound follows from [Petean and Yun, Theorem 1(a)](https://arxiv.org/pdf/math/9808052) as in [Geodesic gluing, §5](../ComparisonAndGluing/Circles.md). For each remaining edge the two circles now lie on the same connected manifold. The effect of the gluing is a surgery on a zero-sphere followed by a surgery on a circle. Indeed attach

$$
S^1\times[-1,1]\times D^{n-1}
$$

to the top of a product cobordism along $S^1\times\{-1,1\}\times D^{n-1}$ using the two tube framings, including the reflection on one side. The outgoing boundary inserts exactly the connecting cylinder. Split the first factor into two closed arcs with endpoints in common. Over the first arc this is a $1$-handle. Over the second the attaching region now includes the two common ends of the arcs, so is the full boundary of the rectangle times $D^{n-1}$, giving a $2$-handle after rounding corners.

Both surgeries have codimension at least three. Before the first, the current graph has the negative Yamabe invariant sign by the lower bound above. After the first there is still a degree-one pinch to the preceding manifold, since this handle adds a connected summand $S^1\times S^{n-1}$. Composing with the period map proves the same strict negativity. Thus [Petean and Yun, Corollary 1](https://arxiv.org/pdf/math/9808052) applies at both steps and $L_c$ cannot increase. This proves the formula with cycles and parallel edges. Its positive right side implies that any conformal class attaining $\sigma$ would give a Yamabe metric rescaled to scalar curvature $-c$ and volume exactly the displayed sum, already ruled out.

For the multigraph in §2 the sum is precisely $q\operatorname{Vol}(B_q)=W_q$. In particular its value ignores how many of the available geodesics are used.

## 5. Mass and slice consequences

The form $\omega$ and map $F$ realize the entire cost on the trivial cover. Hence the supremum $T_*$ of normalized periods in [Volume mass, §7](../ComparisonAndGluing/Mass.md) equals $L_c(X_G)=W_q$. We record two consequences with scalar curvature bounded below by $-c$.

* Remove finitely many open balls and points from $X_G$, at least one removal in total. With the strictly convex hyperbolic reference boundaries, nonnegative boundary mean curvatures and spherical ends of [Volume mass, §§1, 5 and 7](../ComparisonAndGluing/Mass.md), using smooth round conformal compactifications, the exact total mass range is $(2(n-1)W_q,\infty)$. The same range holds with the allowed independent angular tensors prescribed at the ends. Indeed the realization there applies, while endpoint rigidity would force the capped space to be a sphere, impossible by its fundamental group.
* On $X_G\times S^1$ the infimum over metrics of the least mass of an integral cycle in the slice class equals $W_q$ for $4\le n\le10$, using the additional generic regularity input of [Splitting, §1](../ComparisonAndGluing/Splitting.md). In every dimension $n\ge4$ this holds over circle-invariant metrics, and also in the class admitting smooth approximation as in that theorem. This follows from [Volume mass, §8](../ComparisonAndGluing/Mass.md). None of these infima is attained. In the invariant case equality forces attainment on the quotient. In the smooth approximation case the splitting theorem supplies a fiber of scalar curvature $-c$ and volume $W_q$ projecting to $X_G$ with absolute degree one by primitivity. Composition with $F$ would give equality with at least two nonzero core periods, excluded in §4, reversing the fiber orientation if needed.

Thus the common sharp values persist for the closed, punctured and product problems, while the unmarked closed manifolds retain every graph isomorphism.

