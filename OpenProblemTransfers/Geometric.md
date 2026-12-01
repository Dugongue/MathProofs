# Two local certificate constructions in discrete geometry

## 1. A better linear-time discrepancy bound for triangulations

A polychromatic two-coloring of a plane triangulation is a vertex coloring with no monochromatic face. The discrepancy is the absolute difference between its two color-class sizes. Loyola, Biniaz, Bose, and Shermer ask in their SWAT 2026 paper and its extended version whether a coloring with discrepancy strictly below $(5n-24)/7$ can be computed in linear time. The answer is yes. The algorithm below also decreases the leading coefficient of the bound. [Loyola et al., SWAT 2026, §5](https://drops.dagstuhl.de/storage/00lipics/lipics-vol370-swat2026/html/LIPIcs.SWAT.2026.33/LIPIcs.SWAT.2026.33.html) · [Extended version, §5](https://arxiv.org/html/2609.31574v1#S5)

**Theorem 1.** Given a simple plane triangulation on $n\geq 6$ vertices with its embedding, one can compute a polychromatic two-coloring of discrepancy strictly smaller than $(5n-24)/7$ in $O(n)$ time. For all $n\geq 70$ the same algorithm guarantees discrepancy at most

$$
\frac{5n-24}{7}-\frac{2n}{1757}.
$$

The extended version already obtains the $n/3$ existence bound. The result here concerns the explicitly open linear-time guarantee.

**Initial coloring.** Use the linear-time algorithm of Bose, Kirkpatrick, and Li, as invoked in the SWAT paper, to get a polychromatic coloring. Color names $R$ and $B$ denote red and blue. Start with red the larger class. While the size gap is at least two, recolor a red vertex blue if doing so creates no monochromatic face. A red vertex is blocked precisely when it belongs to a face whose other two vertices are blue. A previously blocked vertex stays blocked during these monotone recolorings. Thus a single pass through the vertices, scanning incident faces when a vertex is considered, yields in $O(n)$ time a coloring with discrepancy at most one or with every red vertex blocked. For the small-gap case the desired strict bound follows as $n\geq 6$, using that the discrepancy is even at $n=6$. The quantitative bound is also immediate in that case for $n\geq 70$. From now on suppose $r-b\geq 2$, where $r,b$ are the final red and blue counts.

Let $H$ be the embedded subgraph induced by the blue vertices and let $e_H$ be its number of edges. A *blocking incidence* means a face of the original triangulation with two blue vertices and one red vertex. Every blue edge has two such incidences, and each red vertex belongs to at least one. Hence $r\leq 2e_H\leq 6b-12$. In using the planar edge bound we have $b\geq 3$. Indeed if $b$ were at most two, simple blue edges would permit at most two incidences, whereas $r=n-b\geq 4$. Write

$$
\Delta=6b-12-r,\qquad
D=3b-6-e_H,\qquad
g=r-b=\frac{5n-24-2\Delta}{7}.
$$

Thus $\Delta=2D+(2e_H-r)$. The term $2e_H-r$ counts blocking incidences beyond one per red vertex.

**Good triangular regions.** Consider regions of the sphere cut out by the embedded blue graph $H$, with the full triangulation retained inside each region. A region is good if its boundary is a triangle of blue edges, there are no blue vertices inside, and its three boundary edges are incident inside that region to three different red vertices. There are exactly three red vertices in a good region. Every red vertex has a blocking incidence, and there are only the three incidences on those boundary edges. The three boundary red vertices are therefore also the only red vertices in the region. Each has exactly one blocking incidence, since all its incident faces belong to this region.

Call a blue vertex clean if every face of the full triangulation incident to it belongs to a good region. There are at least $b-9\Delta$ clean blue vertices. To prove the bound, augment $H$ within its embedding to a simple plane triangulation on the same blue vertices. Such an augmentation exists. Draw edges between components within shared regions until connected, and eliminate cut vertices by joining neighbors in distinct consecutive blocks through a face at the cut vertex. In the resulting 2-connected graph, a face of length at least four has a missing diagonal that can be drawn in the face. Indeed the two crossing diagonals on four consecutive boundary vertices cannot both already lie outside the face. Continue until all faces are triangles.

The augmentation adds $D$ edges, so at most $2D$ of its triangular faces touch added edges. An augmented face touching no added edge is exactly one original blue region with a triangular boundary and no interior blue vertices. If an original blue region is of another form, every augmented face within it touches an added edge. Thus every blue vertex incident to such a region occurs on at least one of those at most $2D$ augmented faces, accounting for at most $6D$ vertices, including isolated vertices of $H$.

If a region is an intact triangle of the augmented graph but fails to be good, a red vertex occurs on at least two of its three boundary blocking incidences. Let $s_v$ be the number of blocking incidences at a red vertex $v$. The number of incidences whose red vertex has $s_v\geq 2$ is at most $2\sum_v(s_v-1)=2(2e_H-r)$, since $s_v\leq 2(s_v-1)$ when $s_v\geq 2$. Each incidence belongs to only one region. Each bad intact triangular region thus accounts for at most three blue vertices per such incidence, giving at most $6(2e_H-r)$ more bad vertices. In particular the total is bounded by $6D+6(2e_H-r)\leq 9\Delta$.

**A local recoloring.** In a good region with boundary $a,b,c$, let $r_{ab},r_{bc},r_{ca}$ be the respective red vertices on the boundary-edge incidences. The region is a triangulated disk on six vertices with three boundary edges, so it has seven triangular faces. Three have two blue vertices and the other four have one. Counting the red–red edges across these four faces gives exactly two red–red edges, each counted twice. The three red vertices therefore form a path. Along the interior link of the vertex $a$, the consecutive red neighbors give the subpath from $r_{ab}$ to $r_{ca}$. This follows by reading the incident triangles from the boundary edge $ab$ to $ac$, with successive red neighbors joined by an edge. There are two cases.

- If the subpath has one edge, flip $a$ to red and one endpoint of that edge to blue.
- If the subpath has two edges, flip $a$ to red and both end vertices of the red path to blue.

In either case, every formerly one-blue face incident to $a$ still has a blue vertex, since the chosen endpoints meet each edge of the red subpath. The chosen red vertices are pairwise nonadjacent. Thus a one-blue face whose blue vertex does not flip cannot become all blue. The chosen red vertices have their unique blocking face on an edge incident to $a$, so no formerly two-blue face becomes all blue either. A formerly two-blue face keeps at least one blue vertex. The recoloring preserves the polychromatic condition in the whole region.

For a clean blue vertex $a$, use this move within each incident good region and flip $a$ once. The regions have disjoint sets of interior red vertices. There are exactly $\deg_H(a)$ incident regions, one for each sector between consecutive blue edges at $a$. Every clean blue vertex has degree at least two. The gain in the blue class is therefore an integer between $\deg_H(a)-1$ and $2\deg_H(a)-1$. Two clean vertices that are nonadjacent in $H$ cannot belong to the boundary of the same triangular region. Moves at an independent set of clean vertices hence preserve validity simultaneously.

**Counting and implementing moves.** If $\Delta\geq b/36$, then $b=(n+12+\Delta)/7$ implies $\Delta\geq (n+12)/251$. The initial gap $g$ is already below the old bound by at least $2n/1757$. Otherwise, fewer than $b/4$ blue vertices fail cleanliness. At least $b/2$ blue vertices have degree at most $12$ in $H$, since the sum of blue degrees is at most $6b-12$. At least $b/4$ vertices are both clean and of degree at most $12$. A greedy independent set among these vertices has size at least $b/52$, since each selected vertex removes at most thirteen candidates. Each move gains at least one and at most twenty-three blue vertices. Perform the selected moves one at a time, stopping if the next move would make blue the larger class. If none is stopped, the discrepancy decreases by at least $2(b/52)\geq n/182$. If stopped, the current discrepancy is less than forty-six. For $n\geq 70$, forty-six is already smaller than $(5n-24)/7-2n/1757$. This proves the quantitative bound.

All tests and moves can be performed in linear time. Find the regions by traversing the dual of the original triangulation across all edges except blue–blue edges. At each component, count its blue boundary edges and its incident vertices, and test the definition of a good region. Counting distinct incident vertices uses timestamps during the traversal. A component passing the good test is a triangulated disk, because its three boundary edges form a simple cycle and its faces fill one side. Testing its blocking incidences and recording its two red edges take constant time. Mark a blue vertex unclean if an incident face is in a bad component. The proof uses the augmentation only for counting. The degree calculation, independent-set algorithm, and moves use the original lists directly.

For the strict bound at $6\leq n<70$, a positive $\Delta$ already makes the old inequality strict. If $\Delta=0$, every region is good and $H$ is triangulated. Choose a minimum-degree blue vertex. For $b\geq 5$ its degree is at most five, so the gain is between one and nine, strictly below $g=5b-12\geq 13$. Its move strictly decreases the absolute discrepancy. For $b=4$ the degree is three and the gain is at most five, again smaller than $g=8$. If $b=3$, the two good regions each have one red path center. At most two blue vertices are opposite those centers, so choose a blue vertex opposite neither. Its move gains one blue vertex, smaller than $g=3$. This handles all sizes and proves the theorem. $\square$

## 2. Sharp comparison for minimally globally rigid tensegrities on a line

Clay, Jordán, and Palmer determine the extremal number of members of a minimally weakly globally rigid tensegrity graph on $n\geq 3$ vertices as $2n-3$. Their §5 asks for the corresponding extremum when the placement is fixed and every member is essential at that placement. We give an exact answer for generic placements with each edge doubled by one cable and one strut. The answer in this class already exceeds the optimum for weakly globally rigid graphs. [Clay, Jordán, and Palmer, *Minimally Globally Rigid Tensegrities on the Line*, §§4–5](https://doi.org/10.1007/s00373-026-03081-1)

A cable on $uv$ imposes $|q_u-q_v|\leq |p_u-p_v|$ and a strut imposes the reverse inequality. Their parallel pair fixes that length exactly. The placement $p$ is generic in the usual sense that its coordinates are algebraically independent over $\mathbb Q$. A framework is globally rigid on the line if every feasible $q$ is a translate of $p$ or of $-p$. Minimality means deleting any one member destroys this property.

**Theorem 2.** Among generic minimally globally rigid line frameworks obtained by doubling every edge of a simple graph, the maximum number of members is $2$ at $n=2$, $10$ at $n=5$, $3n-6$ for even $n\geq 6$, and $3n-7$ for odd $n\geq 7$. There are no such frameworks with $n=3$ or $4$. Thus in the unrestricted fixed-framework problem the last two formulas are lower bounds, already strictly exceeding $2n-3$.

**Bar rigidity on the line.** A simple graph on at least three vertices with all its edge lengths fixed is globally rigid at a generic placement precisely when it is 2-connected. For necessity, if disconnected translate one component, and if there is a cut vertex reflect one attached component about that vertex while leaving another fixed. Generic distinctness makes a partial reflection noncongruent. For sufficiency, on each directed cycle write the signed differences of a candidate $q$ as

$$
q_{v_{i+1}}-q_{v_i}=\epsilon_i(p_{v_{i+1}}-p_{v_i}),\qquad
\epsilon_i\in\{-1,1\}.
$$

Their sum is zero. Linear independence of the coordinates forces $\epsilon_i=\epsilon_{i-1}$ at each vertex. Use an open ear decomposition of the 2-connected graph. It starts with a cycle and adds paths with distinct old endpoints and new interior vertices, including single-edge paths. Each new path closes a cycle with some path in the current prefix, so its signs agree with the already common sign. Connectedness then gives $q=\pm p+t$.

For completeness, a partial 2-connected subgraph can be extended by such an ear whenever it does not contain the whole graph. A missing edge with two old endpoints gives a single-edge ear. Otherwise, if vertices are missing, a component outside the prefix must attach to at least two distinct vertices of the prefix, since the full graph has no cut vertex. A path through that component joining two attachments supplies the ear. Adding an ear preserves 2-connectivity, as is checked by deleting any vertex. This also establishes the required decomposition starting from any prescribed cycle.

**Forbidden short ears.** If a member is redundant already in a doubled 2-connected subgraph, it is redundant in the full framework. Indeed any realization satisfying the full system with that member deleted would restrict to a realization satisfying the smaller system with that member deleted, and hence satisfy the missing constraint. Consider adding an ear of length one to a 2-connected subgraph. Both ear members are redundant since the old subgraph already fixes the placement up to an isometry. For an ear of length two, the old framework likewise pins both endpoints up to congruence. Keep the full pair on one of the ear edges. With the base placement fixed, the new vertex has at most two choices. The alternative cannot give exactly the original length on the other edge, since the whole augmented graph is 2-connected and hence globally rigid as a bar graph at a generic placement. If the alternative gives a larger length, the cable on the other edge excludes it and its strut is redundant. If smaller, the strut excludes it and the cable is redundant. Thus no 2-connected subgraph of a minimally globally rigid doubled framework can arise by adding a one- or two-edge ear.

In particular, a graph on $n>5$ in this class cannot contain a cycle of length at most five. From such a cycle choose a first ear. An ear of length one is already forbidden. Otherwise, between the ear endpoints one of the two original cycle arcs has length at most two. Together the new ear and the other arc form a simple cycle. Adding the short original arc to that cycle produces a forbidden short ear. This contradicts the indispensability of every member. Starting an ear decomposition from a cycle of length $c\geq 6$, each ear adds at least two vertices and one more edge than vertices. If there are $k$ ears, then the graph has $n+k$ undirected edges, with $k\leq\lfloor(n-6)/2\rfloor$. Doubling gives the two stated upper bounds for $n>5$. At $n=5$, any noncycle graph would extend a cycle of length at most five and yield the same short-ear contradiction, so there are at most ten members.

At $n=3$ the largest cycle-edge length is the sum of the other two. The cable on this edge is redundant by the triangle inequality and the matching strut. At $n=4$ only the cycle can occur, since chords are forbidden short ears. If one cycle difference has sign opposite to the other three, the same sum argument applies. Otherwise write the two positive lengths as $a,c$ and the two negative lengths as $b,d$, with $a$ a shortest length after reversing signs if necessary. Then $a+c=b+d$. The absolute signed sums of the other three lengths reduce to $a$, $2b-a$, $2d-a$ and $2c+a$, all at least $a$. Thus the strut on the shortest edge is redundant when its cable remains. At $n=2$ a cable and a strut are both needed and sufficient.

**Sharp examples.** Use two hubs and internally disjoint paths between them. A path of length three uses consecutive coordinates $(0,11,23,10)$ as a template, and a path of length four uses $(0,178,169,63,173)$. Scale each template to common hub coordinates $0,1$, and perturb all coordinates a sufficiently small amount to obtain a generic placement. Every path inequality verified below is strict, so the perturbation preserves it. The perturbed graph with at least two paths is 2-connected and all exact bar lengths therefore determine the generic placement.

To check minimality, fix the hubs and all other paths. If an edge on a path is omitted, place the two remaining segments from their respective hubs, with each surviving edge allowed either sign. All possible omitted distances are

$$
\left|D_{\rm hub}+\sum_{j\ne i}\epsilon_j d_j\right|,
\qquad \epsilon_j\in\{-1,1\},
$$

where $d_j$ are the positive path edge lengths and $D_{\rm hub}$ is the hub distance. The table gives, in the integer coordinates before scaling, the original omitted length, the least obtainable length, and the greatest. Each original length lies strictly between the two limits. The greatest witnesses necessity of the cable and the least witnesses necessity of the strut.

| Template | Original | Least | Greatest |
| --- | ---: | ---: | ---: |
| Three edges | 11 | 9 | 35 |
| Three edges | 12 | 8 | 34 |
| Three edges | 13 | 9 | 33 |
| Four edges | 178 | 34 | 398 |
| Four edges | 9 | 1 | 567 |
| Four edges | 106 | 96 | 470 |
| Four edges | 110 | 92 | 466 |

For even $n\geq 6$, take $(n-2)/2$ paths of length three. There are $3n-6$ members. For odd $n\geq 7$, take one path of length four and $(n-5)/2$ paths of length three. There are $3n-7$ members. For $n=5$, close the length-four path with the hub edge of length $173$, forming a cycle. Omitting any one edge now leaves a path with one endpoint free. The attainable omitted lengths are the same signed sums as above, treating the former hub edge as another possible signed edge. Its sign may be fixed during the computation for any other missing edge, since reversing all signs leaves the absolute value unchanged. When the hub edge itself is omitted, the corresponding minimum and maximum are $29$ and $403$. Thus the doubled 5-cycle has ten indispensable members. $\square$

These are proofs in prose. The first answers the stated linear-time algorithm question. The second gives the exact extremum in the fully doubled generic class and a strict separation from the graph extremum. The full fixed-placement extremal question for mixtures of single and doubled members remains open.
