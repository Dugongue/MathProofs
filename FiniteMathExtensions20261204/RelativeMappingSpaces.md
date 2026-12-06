# Relative mapping spaces into triangle-free graphs

Let $H$ be a finite connected simple triangle-free graph, regarded as a one-dimensional cell complex. Write $F(H)$ for its face poset, whose elements are vertices and edges ordered by incidence. Give finite posets the topology of downsets. For a finite poset $P$, a subposet $A\subseteq P$, and an order map $a:A\to F(H)$, let $\mathcal M(P,A;a)$ be the poset of order maps extending $a$, ordered pointwise. We study the geometric realization of the order complex of this mapping poset. Its components classify homotopy of order maps through homotopies fixed on $A$. Indeed, comparable maps are homotopic, and continuity of a homotopy implies that all sufficiently close time slices are pointwise below the slice at a given time. The latter follows by intersecting the finitely many time neighborhoods supplied by the principal downsets of the images at that time. Thus the comparability component of a homotopy slice is locally constant in time.

**Theorem.** Each component of $\lvert\mathcal M(P,A;a)\rvert$ is homotopy equivalent to a finite product of spaces drawn from a point, a circle, and $\lvert H\rvert$. The factors are determined by a graph on the minimal elements of $P$ and additional marked vertices recording the prescribed map. In its associated cubical model, every component has a CAT(0) universal cover.

When $H$ is a cycle of length at least four, each component is therefore homotopy equivalent to a torus, with the dimension-zero torus interpreted as a point. The circle case also gives a linear graph-time test for homotopy relative to $A$, once the auxiliary graph has been built. All claims allow arbitrary finite $P$, independently of its height.

## Reduction to a cubical model

Identify an element of $F(H)$ with the one- or two-element set of its incident vertices. Thus inclusion is the order. For an extension $f$, define $r(f)(x)$ to be the union of

- $f(m)$ over all minimal elements $m\le x$ of $P$
- $a(z)$ over all $z\in A$ with $z\le x$.

The union is nonempty and contained in the cell $f(x)$. The map $r(f)$ is order-preserving, and it is $a$ on $A$ because the union at $z\in A$ includes $a(z)$ itself. The assignment $r$ is an idempotent order map, and $r(f)\le f$. Its image is a strong deformation retract in the finite topology and after realization. In the finite topology, a comparison of order maps gives a homotopy by using the lower map until the final instant and the upper map at the final instant. In order complexes the same comparison gives the usual prism homotopy. Both homotopies are fixed on the image of $r$.

Construct a graph $G$ with the following vertices, each carrying a position in $P$.

- An unmarked vertex at each minimal element $m\notin A$.
- For each $z\in A$ and each target vertex $p\in a(z)$, a marked vertex at $z$ with prescribed label $p$.

Join distinct graph vertices if their positions have a common upper bound in $P$. Additionally mark any vertex at a minimal element $m\notin A$ with the required label $p$ if $m\le z$ for some $z\in A$ with $a(z)=\{p\}$. Conflicting requirements make the extension space empty.

A labeling assigns a vertex of $H$ to each graph vertex, obeys the marks, and assigns equal or adjacent labels to neighbors. Form the cubical complex $Q(G,H)$ of these labelings by allowing one target edge instead of a singleton at any set of unmarked coordinates for which every simultaneous choice of endpoints is a labeling. Equivalently, it is the union of the corresponding product cells in $\prod_{v\in V(G)}|H|$.

The image of $r$ identifies with the face poset of $Q(G,H)$. In one direction, use the cells of $r(f)$ at the unmarked minimal positions and singleton labels on the additional marked vertices. All cells at positions below a common upper bound are contained in the image of that bound. In the other direction, take at each $x$ the union of the chosen cells at positions below $x$. It is nonempty. The position graph makes that collection pairwise equal or adjacent at the level of labels. A clique of $H$ has at most two vertices, so the union is a cell. It contains $a(z)$ when $x=z\in A$. If $a(z)$ is an edge, the union equals it, because it already contains its two endpoints. If $a(z)=\{p\}$, any unmarked minimal position below $z$ has been required to carry $p$, and any marked token at $w\in A$ below $z$ also carries $p$ since $a(w)\subseteq a(z)$. Thus the union again equals $a(z)$. These assignments are inverse and preserve inclusion. In particular, choosing any endpoint at each variable cell yields a labeling in the same component as the order map it represents.

Different connected components of $G$ give independent product factors. We now treat a connected $G$ and one labeling $f$ satisfying the marked labels.

## The universal cover

Let $T\to H$ be the universal covering tree and let $\Gamma$ be its group of deck transformations. Choose a spanning tree of $G$ and use it to choose lifts $b_v\in T$ of the labels $f(v)$, lifting an equality of labels as a stationary step. For each oriented edge $u v$ of $G$, let $\gamma_{uv}\in\Gamma$ be the unique deck transformation so that $\gamma_{uv}b_v$ is the lift, from $b_u$, of the endpoint of that step of $f$. Then $\gamma_{vu}=\gamma_{uv}^{-1}$ and $\gamma_{uv}$ is the identity on each spanning-tree edge.

Consider assignments $x=(x_v)\in T^{V(G)}$ with

$$
d_T(x_u,\gamma_{uv}x_v)\le1\quad (uv\in E(G)),\qquad
x_v=b_v\quad\text{at every marked vertex}.
$$

Use product cubes all of whose corners satisfy these conditions, and take the component $K$ containing $b=(b_v)$. Projection to $H$ gives a cubical covering of $Q(G,H)_f$, the component containing $f$. In fact a product cube containing a given labeling lifts uniquely from a given lifted corner. Lift each of its coordinate edges from that corner. For every neighboring pair of source vertices, the coordinates in the base cube take values in one target cell. If they take two distinct values, the empty or nonempty coordinate steps lift within the same lift of that edge after the twist on their source edge. If only one target vertex occurs, the two twisted lifts already coincide at the chosen corner. This proves each lifted cube is feasible. Conversely the projection of a feasible cube is a cube of labelings because all its endpoint choices satisfy the adjacency constraint. The bijection on stars of vertices gives the covering, and lifting chains of edges reaches every vertex of the indicated base component.

To prove $K$ is CAT(0), use the median of three tree vertices, the common point of their three pairwise paths. If $d_T(x_i,y_i)\le1$ for $i=1,2,3$, the two coordinate medians are also at distance at most one. Otherwise take the first and last edges on the path between the two medians. At least two $x_i$ lie on the initial side of the first edge, and at least two $y_i$ lie on the far side of the last edge. Some paired $x_i,y_i$ then have distance at least two. Tree automorphisms preserve medians, so the feasible assignments are closed under coordinatewise median, including when marked coordinates are fixed.

The component of $b$ is itself median closed. For three points $x,y,z$ in the component, apply $w\mapsto\operatorname{med}(x,y,w)$ along an edge path from $x$ to $z$. The map projects each tree coordinate onto the path between the corresponding coordinates of $x$ and $y$. It is nonexpansive and takes single-coordinate unit steps to single-coordinate unit steps or equalities. This gives an edge path from $x$ to the coordinatewise median of $x,y,z$.

Distances in this component equal the sum of coordinate tree distances. To get a shortest path from $x$ to $y$, first project any path from $x$ to $y$ onto the product of its coordinate intervals as above. Orient each interval from the coordinate of $x$ to the coordinate of $y$. Replace each path point by the running coordinatewise maximum. The maximum of two assignments in the product interval equals their median with $y$, and so stays in the component. This new path changes at most one coordinate by one at each step, never retreats, and reaches $y$. Thus the component is an isometric median graph in the product of trees. Every combinatorial cube in this graph is a product cube. Indeed, in a product of trees a four-cycle consists of two commuting moves in different factors, and every square face of a cube forces opposite moves in the same coordinate. Therefore $K$ is the cube complex obtained by filling all cubes of this median graph. The median graph characterization of CAT(0) cube complexes now applies. In particular $K$ is contractible, so the covering is universal. [Chepoi, Theorem 6.1](https://doi.org/10.1006/aama.1999.0677)

## Deck transformations and the component type

Define $J\le\Gamma$ to be the subgroup generated by all $\gamma_{uv}$. It is the image of the induced map $\pi_1(G)\to\pi_1(H)$ defined by $f$, interpreting equal labels on an edge as a stationary path. A lifted point over $f$ has coordinates $\eta_v b_v$ for deck transformations $\eta_v$. Uniqueness of edge lifting forces

$$
\eta_u\gamma_{uv}=\gamma_{uv}\eta_v
$$

on every edge. Along the spanning tree all $\eta_v$ therefore coincide. Thus the fiber consists of those translates $\eta b$ lying in $K$ for which $\eta$ centralizes $J$, and $\eta$ must be the identity if there is a marked vertex. Such a translation preserves all constraints and takes $K$ to itself. These translations are the deck group, since a deck transformation of a connected covering is determined by its value at one point.

Call a closed walk in $G$ **tight under $f$** if its image, including the turn at the closing point, has distinct consecutive vertices and no immediate backtrack. Every coordinate on such a walk stays fixed throughout any edge path of labelings from $f$. At the first move that changes a coordinate on the walk, its predecessor and successor still have different labels, both adjacent to the present label. A single-coordinate move follows a target edge. It cannot maintain adjacency with both distinct labels, because a triangle in $H$ would be required. The same statement holds for the lifted coordinate, since an unchanged label lifts as a stationary step. Thus a tight walk forces the deck group to be trivial.

Let $y$ be a feasible assignment agreeing with $b$ at every vertex on a tight walk and at all marked vertices. Start at $b$, and advance one coordinate at a time along its tree geodesic to the corresponding coordinate of $y$. A desired move in coordinate $u$ is blocked only if, for some neighbor $v$, the twisted present value $\gamma_{uv}x_v$ is adjacent to $x_u$ in a direction different from the intended next point. In that case feasibility of $y$ forces $v$ to have a pending move whose first step goes towards $\gamma_{uv}^{-1}x_u$. Indeed, the remaining path in coordinate $u$ starts in the branch opposite $\gamma_{uv}x_v$, and $\gamma_{uv}y_v$, within distance one of $y_u$, is either $x_u$ or in that branch.

If all pending moves are blocked, following these dependencies yields a directed cycle among pending coordinates. Its image under the current labels has no collapsed edge and no cyclic backtrack. At each coordinate its desired move points toward the preceding label, and its blocker has a different label in the next direction. If the cycle has length $l$, its image is a cyclically reduced closed walk of length $l$ in $H$. For each source loop, composing its twists gives the deck transformation relating the start and end of the lifted image walk. Every feasible assignment therefore has the same loop conjugacy classes as $f$. The cyclically reduced length is $l$ also for the image under $f$. Because the source loop has only $l$ steps, its image under $f$ already has no collapse or cyclic backtrack. The initial and final lifted values agree at all locations on a tight walk under $f$, so none can be pending. This contradiction proves that advancing to $y$ succeeds.

We obtain the following exact component types for connected $G$.

| Data at $f$ | Deck group | Homotopy type |
| --- | --- | --- |
| At least one marked vertex, or a tight closed walk | Trivial | Point |
| No mark and $J=1$ | $\pi_1(H)$ | $\lvert H\rvert$ |
| No mark, $J$ nontrivial cyclic, and no tight closed walk | $C_\Gamma(J)\cong\mathbb Z$ | Circle |
| No mark, $J$ noncyclic, and no tight closed walk | Trivial | Point |

For the second row, a tight loop would give a nontrivial element of $J$, and every common translate is feasible and reachable. For the third and fourth rows, the centralizer of a nonidentity element of a free group is infinite cyclic, generated by the shortest translation on its axis in the Cayley tree. Consequently the centralizer of a noncyclic subgroup is trivial, since a nontrivial centralizing element would force that subgroup into an infinite cyclic group. Every element of the centralizer is realized by the advancing argument. Contractibility of the universal cover identifies the stated homotopy types from the deck groups. Taking products over graph components proves the theorem.

## Relative homotopy and shortest moves for a cycle

Given a second graph labeling $g$, its possible lifted endpoints are the feasible assignments $y$ projecting to $g$ and agreeing with $b$ at marked locations and on all tight walks under $f$. Necessity follows by lifting any path of labelings, and sufficiency is the advancing argument. Moreover, the shortest path of single-coordinate moves in $Q(G,H)$ from $f$ to $g$ is the minimum of $\sum_v d_T(b_v,y_v)$ over these endpoints. Any move changes one lifted coordinate by one, and advancing from $b$ to $y$ follows its coordinate geodesics.

For a cycle $H$ of length $n\ge4$, orient the target cycle and let $s_f(u,v)$ and $s_g(u,v)$ be the signed target increments in $\{-1,0,1\}$. A lift is equivalent to a displacement vector $D$ with

$$
D(v)-D(u)=s_g(u,v)-s_f(u,v),\qquad
D(v)\equiv g(v)-f(v)\pmod n.
$$

On each connected component, propagate $D$ along a spanning tree from one representative of the root residue. Check the displayed difference on every edge. The possible solutions differ by adding a common multiple of $n$. A single such shift must make $D$ zero at every marked vertex and every vertex on a tight walk. The vertices on tight walks are exactly the vertices on directed cycles in the digraph that directs an edge $u\to v$ when $s_f(u,v)=1$. Indeed a cyclically reduced walk in a cycle always takes the same signed step, and its orientation can be reversed. Strongly connected components find the directed-cycle vertices in linear graph time. All the tests together thus take linear time in $|V(G)|+|E(G)|$, given $G$ and the labelings. The minimum number of single-coordinate moves is the minimum of $\sum_v|D(v)|$ over the allowed shifts, summed over the graph components. In a component without forced zero values, the optimum is attained by a multiple of $n$ in the minimizing median interval of the numbers $-D(v)$ if there is one, or by one of the two multiples immediately outside the interval.

For an explicit case, write $C_m=F(H_m)$, where $H_m$ is the ordinary $m$-cycle, and take $P=C_m$, $A=\varnothing$, $H=H_n$, with $m,n\ge4$. The auxiliary graph is an $m$-cycle. The realizable winding numbers are the integers $w$ with $|w|n\le m$. When $|w|n<m$, any two maps of winding $w$ have the same winding differences on closed walks and have no tight walk, so they lie in one component of type circle. If $|w|n=m$, all $m$ signed increments equal the same sign. Each of the $n$ starting labels then gives a distinct, contractible component. This gives the homotopy type of the entire mapping space between the two finite circles. [Yoshise, Theorem 3.1 and appendix, for the underlying homotopy classification](https://doi.org/10.2206/kyushujm.79.93)

## Fixed-target extension

The cubical reduction also gives a direct decision problem for existence of an extension. The instance after reduction is a graph with prescribed labels on some vertices, and the labels may coincide across an edge of $G$. If $H$ is a tree, existence is exactly the pairwise distance test

$$
d_H(p_i,p_j)\le d_G(v_i,v_j)
$$

for every pair of marked vertices $v_i,v_j$ in the same component, where $p_i,p_j$ are their required labels. Necessity follows by taking a shortest path in $G$. For sufficiency, extend one vertex $v$ at a time. The allowable labels are the intersection of the tree balls centered at all previously labeled $p_i$ with radii $d_G(v_i,v)$. Any two meet, since their radii sum to at least $d_G(v_i,v_j)\ge d_H(p_i,p_j)$. A family of pairwise intersecting subtrees of a finite tree has a common vertex. To see this, root the tree and choose the subtree whose nearest point to the root is farthest from the root. For any other subtree, a point of intersection with the chosen subtree lies on a root path containing both nearest points. On this path the farther nearest point lies between the other subtree's nearest point and the intersection, so also belongs to the other subtree. The common vertex gives a new label preserving all pairwise distance inequalities. A component with no prescribed label can start with an arbitrary label. The construction runs in polynomial time and returns an order-map extension by taking the unions of the labels below each element of $P$. For a tree target, the nonempty extension mapping space is contractible because the lifted tree is the target itself, and the advancing argument connects all feasible assignments.

For every fixed connected triangle-free graph $H$ containing a cycle, deciding whether a map into $F(H)$ extends is NP-complete, already when the domain has at most two elements in any chain. Add a loop to every vertex of $H$. This is an intransitive reflexive structure in Larose's terminology, since edges between three distinct pairwise adjacent vertices would form a triangle. Larose's Theorem 3.6 gives NP-completeness of the graph-labeling extension problem with singleton prescriptions on this structure. Given such an instance on a graph $G_0$, use $P=F(G_0)$ and take $A$ to be the prescribed graph vertices, carrying their prescribed labels. Any order-map extension gives a graph labeling by selecting one target vertex from the image cell of each graph vertex. Conversely, a labeling sends each domain edge to the edge spanned by its two distinct image labels or to a single vertex when both labels agree. Membership in NP follows by checking the images of all comparable pairs. On an antichain every partial map extends, so posets with chains of length two give the first NP-complete source class by chain length. This gives the extension dichotomy for finite face-poset targets of connected triangle-free graphs, with a constructive distance criterion in the tree case. The target is the finite face poset with its downset topology. [Larose, Theorem 3.6](https://future-in-tech.net/R-Larose.pdf) · [Larose–Zádori, with references to the crown case](https://doi.org/10.1137/S0895480101389478)

## Relation to earlier results

Wrochna uses compatible walks and tight closed walks in reconfiguration for square-free targets, and Lee, Noel, and Siggers give a graph-labeling criterion for reflexive triangle-free targets. Fujii, Iwamasa, Kimura, Nozaki, and Suzuki compute homotopy types of Hom complexes for loop-free target cycles. Matsushita treats square-free simple target graphs. Here the cubical model uses triangle-free target face posets, includes maps fixed on an arbitrary subposet, and gives the universal cover and component homotopy type by a median construction. [Wrochna](https://arxiv.org/abs/1408.2812) · [Lee–Noel–Siggers](https://doi.org/10.1007/s10801-022-01161-y) · [Fujii et al.](https://doi.org/10.1007/s41468-025-00219-7) · [Matsushita](https://doi.org/10.1016/j.jctb.2026.01.005)
