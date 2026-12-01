# Recovering filtered groupoid persistence from orbit transports

Samirah Alsulami's *Filtered groupoid persistence* compares two filtrations for a finite metric space with a finite isometry group. The categorical construction uses the homotopy quotient of the Rips complex. Its practical algorithm uses the Rips complex of the orbit metric. The paper proves a degree-one rank inequality below half the minimum displacement of a free action and explicitly leaves equality in degrees two and above open. We give a full negative answer in that regime, in both directions and in every higher degree, including for finite Euclidean point clouds. We also give a computable invariant that recovers the exact categorical filtration and identifies when the metric-only approximation first fails. [Alsulami, *Filtered groupoid persistence*, abstract and §§3.3–4.3](https://www.aimspress.com/article/doi/10.3934/math.20261180)

## 1. The weighted orbit transport invariant

Let a finite, nontrivial group $G$ act freely by isometries on a finite metric space $(X,d)$. Write $V=X/G$ and let

$$
\delta=\min_{x\in X,\ g\ne 1}d(x,gx)>0.
$$

Use the strict Rips convention that a simplex has all pairwise distances $<\varepsilon$. We consider $0<\varepsilon<\delta/2$, the paper's free range. Choose a representative $s_v$ of each $v\in V$. For distinct orbits define

$$
w_{uv}=\min_{g\in G}d(s_u,gs_v).
$$

If $w_{uv}<\delta/2$, record the pair $w_{uv},g_{uv}$ where $g_{uv}$ attains the minimum. This minimizer is unique. Two lifts of $s_v$ within distance $<\delta/2$ of $s_u$ would be within distance $<\delta$ of each other. Reversing the edge inverts $g_{uv}$. Changing representatives by $s'_v=h_vs_v$ sends the gains to $h_ug_{uv}h_v^{-1}$. Thus the weighted graph with gains, up to these vertex changes and relabeling of the orbits, is an invariant of the data. The terminology of gain graphs and switching is established. Here the metric supplies a distinguished gain on every edge in the free range. [Cavaleri, D'Angeli, and Donno, *A group representation approach to balance of gain graphs*](https://arxiv.org/abs/2001.08490)

For each scale, keep the edges of weight $<\varepsilon$. Let $F_\varepsilon$ be their ordinary flag complex. Let $B_\varepsilon$ consist of cliques that satisfy

$$
g_{uv}g_{vw}g_{wu}=1
$$

on each triangle. This condition is unchanged by representatives, since the cycle product is conjugated. The faces of a balanced clique are balanced, so these are filtrations with $B_\varepsilon\subseteq F_\varepsilon$.

**Theorem 1.** In the free range, the weighted orbit transport invariant determines the filtered $G$-equivariant Rips complexes and their quotient complexes. The quotient filtration is $B_\varepsilon$. Consequently its homology is naturally the published categorical filtered groupoid persistence in all degrees, while the orbit-distance algorithm computes $H_*(F_\varepsilon)$.

**Proof.** No simplex upstairs contains two vertices in the same orbit. Write lifts of vertices in a proposed clique as $a_vs_v$ with $a_v\in G$. Pairwise compatibility is equivalent to $a_u^{-1}a_v=g_{uv}$ by uniqueness. This implies the triangle equations. Conversely choose one root $r$ in the clique and put $a_r=1$, $a_v=g_{rv}$. The triangle equations through $r$ give $g_{uv}=g_{ru}^{-1}g_{rv}$, hence the lifts form a simplex. Any other valid choice differs from this one by common left multiplication. Thus every balanced clique corresponds to a unique orbit of simplices. The construction on simplex orbits is consistent with taking faces and with changing scale. It identifies the geometric quotient with $|B_\varepsilon|$, for example by the continuous bijection from the compact orbit space to the Hausdorff realization given by its induced barycentric coordinates.

For the equivariant reconstruction itself take all $(v,a)\in V\times G$. Above each recorded edge $u,v$ connect $(u,a)$ to $(v,ag_{uv})$ with its recorded weight. The relevant Rips complex is the flag complex of this lifted graph at the threshold, because all distances $<\delta/2$ between distinct vertices arise this way. Representative changes give equivariant graph isomorphisms. An equivariant isomorphism of filtered complexes conversely induces an orbit bijection and arbitrary changes of chosen representatives, so the invariant gives a complete description of the truncated equivariant Rips filtration. Finally, any group element stabilizing a simplex setwise would carry a vertex to another of the same orbit. Thus the action on its realization is free. The natural map from the Borel construction to the genuine quotient is a homotopy equivalence, as in Alsulami's Theorem 3.9. These equivalences commute with scale maps. $\square$

**Effective comparison.** Scan at most $|G|$ representatives per orbit pair to compute the weighted gains. To test a clique of a fixed size, it is enough to check the triangles through one root. For fixed homology degree $k$, enumerate only simplices of dimensions at most $k+1$ and apply the usual filtered boundary-matrix reduction. The arithmetic operation count is polynomial for fixed $k$ in the number of orbits and in the size of the given group and distance data. The relative filtered chain complex $C_*(F_\varepsilon,B_\varepsilon;\Bbb F)$ also follows directly. Its generators are the unbalanced cliques, with boundary obtained by retaining their unbalanced codimension-one faces and the ordinary signs. The resulting long exact sequences of the pairs compare the practical and categorical modules without reconstructing the points upstairs.

Let $\beta$ be the minimum of $\max(w_{uv},w_{vw},w_{wu})$ over unbalanced triangles on the recorded edges, with minimum $+\infty$ if there are none. Then $B_\varepsilon=F_\varepsilon$ exactly for $\varepsilon\leq\beta$ in the free range. As soon as an unbalanced triangle enters $F_\varepsilon$, the inclusion fails to be injective on the fundamental group of its component. The triangle word is nontrivial in $B_\varepsilon$ because the map on edge loops that multiplies their gains respects all balanced triangle relations and evaluates to a nonidentity element on that loop. Its class vanishes in $F_\varepsilon$ where the triangle is filled. In contrast, the shared 1-skeleton always makes $H_1(B_\varepsilon)\to H_1(F_\varepsilon)$ surjective, as in the published rank inequality.

The universal bound $\beta\geq \delta/3$ follows by lifting the edges of an unbalanced triangle successively. Their three lengths form a path from one point to a nontrivial translate, and hence sum to at least $\delta$. The finite metric construction below supplies triangles with $\beta=\delta/3$. Adams, Heim, and Peterson's diameter-action framework already explains why the complexes agree when every clique has a unique diameter-preserving lift. The gain invariant gives a finite triangle test and recovers the quotient even up to the larger free threshold where their agreement can fail. [Adams, Heim, and Peterson, *Metric thickenings and group actions*](https://arxiv.org/abs/1911.00732)

## 2. Independent realization of practical and categorical persistence

The following metric construction makes the gain labels independently selectable. Start with any finite simple graph with edge weights in $[1,3/2)$ and any labels $g_{uv}\in G$ satisfying $g_{vu}=g_{uv}^{-1}$. Let $G$ act by left multiplication on the second coordinate of $X=V\times G$. For distinct points set

$$
d((u,a),(v,b))=
\begin{cases}
 w_{uv} & uv\text{ is an edge and }a^{-1}b=g_{uv},\\
 2 & u\ne v\text{ and the first case does not hold},\\
 3 & u=v.
\end{cases}
$$

The diagonal distance is zero. The symmetry and invariance follow from the edge-label convention. To check the triangle inequality, any direct distance at most two is bounded by any two-step path through a third point because every positive distance is at least one. For two points of the same orbit, at most one can be connected by a labeled edge to a fixed third point, since such an edge determines its lift uniquely. A two-step path to that pair has total length at least three. Thus this is a metric, with $\delta=3$. Its orbit distances are exactly $w_{uv}$ on graph edges and two on other pairs, independently of the gains.

**Theorem 2.** After rescaling a common finite set of filtration stages into an interval inside $(1,3/2)$, any two finite simplicial filtrations can be realized as the categorical and practical persistence modules of the same finite metric action, respectively and simultaneously in every degree at least two. One cyclic group of order at most twice the number of required orbit vertices suffices.

**Proof.** First treat a finite filtration of flag complexes, represented by a single graph with edges entering at assigned weights. Give every edge the same order-two gain in a cyclic group of even order. Every triangle is unbalanced because the product of three copies of that element is the element itself. Thus $B_\varepsilon$ has dimension at most one, while $F_\varepsilon$ is the prescribed flag filtration. This realizes any chosen practical module in degrees at least two with zero categorical module there. Moreover, replacing all edge gains by the identity gives the same full orbit metric and the same $\delta$, but now the categorical module equals the practical one.

To realize prescribed categorical persistence with zero practical higher homology, give all original edges the identity gain and add one new orbit vertex $z$ whose edges to all the original vertices enter before the first stage. Give the edges from $z$ pairwise distinct gains. The practical flag complex is a cone with apex $z$ throughout the chosen range. A triangle through $z$ has nonidentity gain: its two apex gains are distinct and its third edge has identity gain. Thus the categorical complex is the original flag complex with one vertex and its incident star edges adjoined, and no higher simplices involving $z$. The inclusion of the original flag complex induces a natural homology isomorphism in every degree at least two because the relative chain groups vanish in dimensions at least two.

Take the disjoint union of the graph constructions for the two desired flag filtrations, with no edges between them. Use one cyclic group of even order large enough to assign the distinct apex gains. The displayed metric construction applies to this disjoint union. The persistence modules are direct sums, so each is the prescribed target in degrees at least two. For arbitrary finite simplicial filtrations, first apply barycentric subdivision. This is a flag filtration when the threshold edges connect comparable faces that have both entered. Faces not yet entered may be kept as isolated vertices in the common vertex set. These extra isolated vertices do not change positive-degree homology or its scale maps. One may choose edge weights strictly between adjacent sampling stages in the range, with apex edges earlier. This proves the claim. $\square$

In particular, the earlier open comparison has no unconditional inequality between higher-degree ranks in either direction, even throughout a nonzero window of free scales. The same full orbit metric can give different categorical persistence. A procedure with only those orbit distances cannot recover the categorical answer for all finite metric spaces.

## 3. Euclidean counterexamples in every higher degree

The finite metric construction does not assume embeddability into a Euclidean space. The following independent examples show that either error occurs for Euclidean point clouds with a cyclic group acting by orthogonal transformations.

**Fabricated homology in every degree $d\geq 2$.** Put $N=2(d+1)$ and place $mN$ equally spaced points on the Euclidean unit circle. Take the cyclic group of order $m$ generated by rotation through $2\pi/m$. Its orbit vertices are the indices modulo $N$, and the minimum displacement is $\delta=2\sin(\pi/m)$. Put $k=N/2-1$. Choose a number $f$ with $k/N<f<1/2$ and let $\varepsilon=2\sin(\pi f/m)$. For all sufficiently large $m$ this scale is below half the minimum displacement, since $2\sin(\pi f/m)/\sin(\pi/m)\to 2f<1$. The upstairs graph joins indices at circular step distance at most $k$. The orbit graph on $N$ vertices joins every pair except opposites. Its flag complex is the boundary of the $(d+1)$-dimensional cross-polytope, a $d$-sphere.

A clique upstairs lies in a circular arc of at most $k$ steps. To prove this, place one clique vertex at position zero and represent all its neighbors by integers between $-k$ and $k$. For the minimum and maximum such integers, their straight gap is at most $2k$. Since the circumference $mN$ is strictly larger than $3k$, the wraparound gap cannot be at most $k$. Their adjacency therefore says that the straight gap is at most $k$. Conversely any subset of such a short arc is a clique. The genuine quotient complex consequently consists of all sets of orbit indices in a circular arc of at most $k$ steps.

This complex is the nerve of the family of clockwise arcs of length $k$ starting at the $N$ different integer points of a circle of circumference $N$. A common point of these arcs exists exactly when the starting vertices fit in a backward arc of length $k$. The arcs cover the circle because $k\geq 1$. Finite nonempty intersections of these arcs are connected and contractible: the length of any two is less than the circumference, so their intersection is an interval inside either, and intersecting the remaining interval conditions keeps it an interval. The arcs are also subcomplexes of the circle subdivided at the integer points, so the nerve theorem applies to this finite cover. Thus the categorical complex is homotopy equivalent to a circle. Its $H_d$ is zero, while the practical $H_d$ is one-dimensional over every field.

**Hidden homology in every degree $d\geq 2$.** Start with $3m$ equally spaced points on the Euclidean unit circle, with the same cyclic rotations. Write $a=2\sin(\pi/(3m))$ for a neighbor chord. Choose $m$ sufficiently large and choose $\varepsilon$ so that

$$
\sqrt{2}\,a<\varepsilon<\sin(\pi/m).
$$

This is possible because $\sqrt{2}\,a/\sin(\pi/m)\to 2\sqrt{2}/3<1$. For large $m$ the second-neighbor chord $2\sin(2\pi/(3m))$ exceeds the upper endpoint, by its limiting ratio $4/3$. Thus only adjacent circle points are joined upstairs. The quotient of the upstairs circle complex is the 3-cycle graph as a one-dimensional complex. The orbit graph alone, in contrast, has flag complex the filled triangle.

Take the Euclidean product of these circle points with the vertices of a scaled cross-polytope in $\mathbb R^d$, letting the group act only on the first factor. Choose its scale so that a nonopposite vertex pair has distance $b$ with

$$
\frac{\varepsilon}{\sqrt{2}}<b<\sqrt{\varepsilon^2-a^2}.
$$

This interval is nonempty by the choice of $a$. Its antipodal distance is $\sqrt{2}b>\varepsilon$. Thus a pair in the product is joined exactly when each coordinate is equal or joined in its factor. If both pairs are joined their squared total distance is at most $a^2+b^2<\varepsilon^2$. If one pair is a nonedge the total distance already exceeds $\varepsilon$. The same factor criterion applies to the orbit metric, because minimizing the first-factor squared distance does not affect the second.

For two simplicial complexes $K,L$ write $K\boxtimes L$ for the complex on the product of their vertices consisting of subsets whose projections are simplices of both factors. The upstairs Rips complex has this form for the upstairs circle and cross-polytope complexes. In its genuine quotient, a simplex lifts precisely when the projected first orbit vertices have one coherent lift. Two vertices with the same first orbit must choose the same first coordinate, since different choices would differ by a deck displacement. Conversely a coherent lift of the first-coordinate projection supplies a lift for all product vertices in the simplex. Thus the genuine quotient is $C_3\boxtimes \partial{\mathcal O}_d$, with $C_3$ the unfilled 3-cycle and $\partial{\mathcal O}_d$ the $(d-1)$-sphere boundary of the cross-polytope. The practical quotient is $\Delta^2\boxtimes \partial{\mathcal O}_d$.

The realization of $K\boxtimes L$ is homotopy equivalent to $|K|\times|L|$. Project barycentric coordinate distributions to their two marginals, then take the product distribution as a continuous section. Interpolate linearly between the original distribution and the product of its marginals. The supports stay inside the rectangle of the two projected supports, which is a simplex in $K\boxtimes L$. This gives a deformation retraction onto the image of the section. It follows that the categorical complex has the homotopy type of $S^1\times S^{d-1}$, while the practical complex has the homotopy type of $S^{d-1}$. The first has one-dimensional $H_d$ over every field and the second has none. The minimum deck displacement is unchanged by the inert second factor, so all of these comparisons are below the required free threshold. $\square$

The arguments are in prose. The transport reconstruction applies within the explicit free range, and the counterexamples answer the comparison question within the same range.
