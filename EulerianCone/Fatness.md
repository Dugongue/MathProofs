# The closed face-number cone of connected Eulerian lattices of length five

Let $f_0,f_1,f_2,f_3$ count the four intermediate ranks of a finite Eulerian lattice of length five. Call their elements vertices, edges, polygons and facets. Assume that the bipartite incidence graph of vertices and facets is connected. Individual intervals may be disconnected.

**Theorem.** Put $A=f_0+f_3$ and $B=f_1+f_2$. Then
$$
5B-11A\ge-10.
$$
Equivalently, the fatness $(B-20)/(A-10)$ is at least $11/5$ when defined. This is sharp as a limit. In the coordinates $x=(f_0-5)/(B-20)$ and $y=(f_3-5)/(B-20)$ the section of the closed cone with apex $(5,10,10,5)$ is exactly
$$
x,y\ge0,\qquad 3x+y,\ x+3y\le1,\qquad x+y\le5/11.
$$

The cone and connectedness convention are from G. M. Ziegler, *Face Numbers of 4-Polytopes and 3-Spheres*, Sections 3–6 (arXiv:math/0208073). The question about the limit and the construction attaining it are from Claude and Cinna Davis, *Eulerian lattices of length 5 can violate the lower bound for polytopes*, 27 December 2026, Theorem 2 and the paragraph following it, in *Solved conjectures*, issue 3415. We prove the matching inequality. We first split the flags into connected pieces, use rigidity on two triangulations of each piece, then count the costs of identifying repeated faces. The stronger toric $g_2$ question for strongly regular spheres is separate.

## 1. Flags and the quantity to bound

Call a vertex or facet a corner. Write $J=f_{03}$ for the number of incident pairs of opposite corners and $L=f_{02}=f_{13}$. Indeed, every interval of length two has two intermediate elements, so counting edge-polygon incidences gives both expressions for $L$. Summing the Euler equations of the intervals above vertices and below facets gives $L-J=B-A$. We will bound
$$
Q=4B-10A+L-J.
$$

Join maximal flags differing in one rank. Work first in one connected component of this flag graph.

* For each original element take one copy for each connected component of flags containing it, allowing changes in the other three ranks. A middle element (edge or polygon) splits according to the cycles of its length-three interval, since the length-two interval on its other side has just two choices. Each polygon copy has a boundary cycle of length at least three. Dually each edge copy has a cyclic list of facets of length at least three. Denote these lengths by $\ell$. There are no repeated original labels in any such cycle, by thinness and the lattice property.
* Each corner copy has a connected polygonal surface as link. At a vertex its vertices are incident edge copies, its edges are incident polygons and its faces are incident facets, counted separately for the cycles between the given vertex and facet. Use the dual description at a facet. Take the flags at that corner as triangles of a barycentric subdivision, with flag changes gluing the sides. Each of the three types of vertices of this subdivision has a cyclic link since the other two changes give either an interval cycle or a square. A pair consisting of an original vertex and a containing polygon contributes just one link edge, since its remaining choices form a square.
* In such a link two vertices determine at most one edge, even on projecting to original labels. For instance two original edges at a vertex lie on at most one common polygon by their join. The dual statement holds for faces. Faces are simple cycles without chords, and two different faces can meet only in a vertex or a single edge, or be disjoint. Indeed two vertices of a face joined by an edge must be consecutive by the join and the intermediate incidences of that face. This holds even for adjacency of the projected labels elsewhere. Two distinct original facets sharing two edges at a vertex have a polygon as meet, and it contains both edges. Copies of the same face from different cycles have disjoint vertex labels. The same arguments apply dually. Thus an original neighbor label occurring several times in the links at an original corner has disjoint sets of neighboring original labels at its occurrences.
* Each surface graph is 3-connected. The boundary paths opposite a vertex in its incident faces concatenate to a simple cycle, by the face intersection property. Deleting that vertex preserves connectivity by detouring around this cycle. A second vertex can also be bypassed in the remaining graph, using the cycle for the second vertex with at most one point deleted. There are at least four vertices by minimum degree three.

In a flag component use $A',B'$ for the numbers of corner and middle copies, $L'$ for its contribution to $L$, and $J'$ for its vertex-facet cycles counted separately. Set $Q'=4B'-10A'+L'-J'$. At a corner copy $x$ let $D_x,m_x$ be the vertex and face counts of its link. Thus $\sum D_x=2B'$ and $\sum m_x=2J'$. Each middle copy connects two corners of its own side (an edge joins vertices, a polygon joins facets). Its length is its valence at either end in the corresponding link.

## 2. Two rigidity counts

In the component triangulate each polygon cycle by diagonals and cone each triangulated facet boundary from its own facet center. Take the vertices and facet centers to be the $A'$ corner copies. This gives a simplicial mod-two minimal 3-cycle after parallel edges are identified. A diagonal cannot be an original edge or a diagonal in a different polygon, since two original vertices on a polygon either span a boundary edge or have the polygon as join. Within a facet an original edge belongs to just one edge-facet incidence, with two adjacent polygons. A boundary diagonal is shared by the two triangles in its polygon. Consequently triangles containing a cone center have exactly two tetrahedra. A triangle without a center lies in a unique polygon and has its two distinct incident facets. There are no repeated tetrahedra. Adjacency through triangles is connected because a flag change stays in a triangulated polygon, goes across a common edge in a facet, or passes between the cones over a common polygon. Thus no nonempty proper subcollection is a cycle.

By Fogelsanger's minimal cycle rigidity theorem (see also J. Cruickshank, B. Jackson and S. Tanigawa, *Rigidity of Symmetric Simplicial Complexes and the Lower Bound Theorem*, arXiv:2304.04693, Introduction), the graph is generically 4-rigid. Keep parallel edge rows in the rigidity matrix. Their presence leaves the rank $4A'-10$ unchanged. Count one edge for each edge copy, $\ell-3$ for each polygon copy, and one cone edge for each vertex-facet cycle. The dual triangulation uses the reverse conventions. The sum of the dimensions of their stress spaces (row dependencies) is therefore
$$
S=2(L'+J'-B'-4A'+10).
$$
In particular, writing $M=\sum_x (2m_x-5D_x+12)$, we have
$$
S-M=2(Q'+10). \tag{1}
$$

## 3. Restricting the rigidity matrices

Mark some corner copies high and the others low. We may also designate some middle copies joining two high corners as extra. A high corner incident to any extra copy is called marked. We may mark more high corners if desired. These are choices for a counting argument.

In each triangulation take the union of the closed stars of the high cone centers. Include also all marked corners on the noncenter side and the edges on that side designated extra, counting an edge already in the union only once. If the support so obtained has $v$ vertices and $e$ edge rows, its stress dimension is at least $e-4v$, improved by 10 when $v\ge4$ by the dimension of the infinitesimal Euclidean motions on generic points. Extend stresses by zero to the full graph. Let $C$ be the combined improvements used in the two bounds.

At a corner copy $y$ on the noncenter side, let $k$ be the number of faces of its link corresponding to high opposite corners. Let $t,n$ be the numbers of link vertices and edges belonging to those faces. Define
$$
g_y=t/2+n-k-4\mathbf1_{k>0}.
$$
At a marked corner replace $t$ by the number of link vertices either so covered or corresponding to extra copies and replace the indicator by 1.

Denote by $E_{HL}$ the number of middle copies joining high and low. Counting the supports gives
$$
S-M\ \ge C+
\sum_{x\ \mathrm{high}}(7D_x/2-16)+
\sum_{x\ \mathrm{low}}(5D_x-2m_x-12)
-\tfrac32 E_{HL}+\sum_y g_y. \tag{2}
$$
Indeed the high centers contribute $m_x-4$ each. Edges on the noncenter side contribute half at each end as in $t/2$. Diagonals contribute $\ell-3$ per polygon touching a high center. The $\ell$ terms give $\sum n$ over the two triangulations. The deductions of three sum to $3(\sum_{\rm high} D_x+E_{HL})/2$. Finally $\sum k=\sum_{\rm high}m_x$, and noncenter vertices cost four each when included. These counts give (2) after subtracting $M$.

We now distribute the last two terms of (2). Let $b$ count link edges separating a selected face from an unselected one, where selected means corresponding to a high corner. Then $2n\ge3k+b$. If $k=1$, the unmarked contribution is at least $-b/6$ since $n=t=b\ge3$. If $k\ge2$, it is at least $b/4$. Indeed $t\ge4$, and for $k=2$ we have $b\ge4$ since two faces share at most one edge. For $k=3$ we have $b\ge3$ for the same reason. Substitution proves the assertion, also for $k\ge4$. For $k=0$ the unmarked contribution is zero. At a marked corner with $h$ incident extra copies these bounds still hold with $h/2-4$ added, since the modified $t$ is at least $h$ and $n-k\ge b/2$.

Charge the high end of each high-low copy of length $\ell$ the amount
$$
a_3=2,\qquad a_4=7/6,\qquad a_5=5/6,\qquad a_6=1/6,\qquad a_{\ell}=0\quad(\ell\ge7).
$$
The low end pays the remaining $3/2-a_\ell$, adjusted by the above bounds on $g$. More explicitly, in the **dual of the link** of a low corner $x$ select the polygons whose corresponding neighbor on the same side is high. Each vertex of such a polygon is one contact with a separating edge counted by $b$ in an opposite link. This correspondence follows by recording the polygon, its two incident facets and one vertex on it, or the dual data. If the vertex belongs to at least two selected polygons, its opposite link has $k\ge2$ in the face sector under consideration. Indeed consecutive contacts at the vertex in this dual surface lie around the same vertex-facet cycle, and the distinct selected polygons give distinct adjacent faces across its edges. Thus each contact saves at least $1/4$, except at vertices belonging to exactly one selected polygon where it can cost $1/6$ instead. With $N_1$ the number of these latter vertices, the total low charge is at most
$$
\frac5{12}N_1-\sum_{\rm selected} c_\ell,\qquad c_\ell=a_\ell+\ell/4-3/2\ge0. \tag{3}
$$
Here and below lengths of these polygons are their numbers of sides. In particular the charge is at most $5m_x/12$ since the dual surface has $m_x$ vertices.

## 4. Corners without repeated neighbors

We first treat a corner copy with $D=D_x$ distinct original neighbor labels and $m=m_x$. We can make a choice covering its own charge irrespective of the choices elsewhere. No extra copies or marks are needed here. Make it high if
$$
\sum_{i=1}^D a_{\ell_i}\le7D/2-16,
$$
where the $\ell_i$ are the link valences. Otherwise use low. For low it suffices that $29m/12\le5D-12$ by (3). We verify the exceptions explicitly.

We have $3m\le\sum\ell_i\le D(D-1)$, and the sum is even. For $D\ge11$ high always works. For $7\le D\le10$ use
$$
a_\ell\le 2-\min(7/12,2/(D-4))(\ell-3),\qquad 3\le\ell\le D-1.
$$
For $D=7,8,9,10$ the low test covers $m\le9,11,13,15$, respectively. For $m$ above these thresholds the linear bound and $\sum\ell_i\ge3m$ give high, except possibly $D=7,m=10$. In this exception the low budget is 3. The presence of a selected triangle in (3) suffices since $c_3=5/4$. With selected polygons of length at least four, two squares, two pentagons, or one of each suffice since $c_4=2/3,c_5=7/12$. A single polygon costs at most $3/2+\ell/6-a_\ell\le 7/3$. If at least two are selected and one is a hexagon, it shares a side with every other polygon, since there are only seven polygons and its six neighbors are distinct. Thus $N_1\le8$ and the two deductions are at least $2c_6=1/3$, as required.

For $D=6$ the low test covers $m\le7$. At $m=10$ all degrees are five and high works. At $m=9$ the edge count would be 14 or 15. Any nontriangular face requires at least two missing diagonals, and triangles alone cannot give these edge counts with nine faces. For $m=8$ the low budget is 2. A selected triangle together with any other polygon suffices by (3), as do three or more selected polygons. One costs at most $3/2$. Two squares suffice by $N_1\le8$. For a square and a pentagon use $N_1\le7$, and for two pentagons use $N_1\le6$, since the two vertex sets must overlap in at least one or two points respectively.

For $D=5$ the low test covers $m\le5$. When $m=6$ the low budget is 1. All selected lengths are three or four. One costs at most 1, and two or more give enough deductions in (3) if there are at least three or one is a triangle. Two squares on six vertices have $N_1\le4$, which suffices. For $D=4$ all lengths are three and the per-polygon bound $3/2+\ell/6-a_\ell$ is zero.

## 5. Repetitions inside a component

Group together all $q$ copies in this flag component of the same original corner. Among their incident middle copies let $d$ be the number of distinct original middle labels, $b$ the number of labels occurring more than once, $R$ the total multiplicity of these repeated labels, and $s=d-b$. Thus $\sum D_x=s+R$. The required contribution of this group to (2), after charges, will be
$$
4(R-b)-20(q-1). \tag{4}
$$
Each repeated middle label has the same multiplicity at its two ends. We declare **all** groups with repetitions high. Hence no repeated label incurs any high-low charge. Groups without repetitions use Section 4 on each copy, unless designated old as in Section 6.

For now consider a group with repetitions that is not old. If some label occurs at least four times, mark all copies of the group. Designate all the middle copies of labels of multiplicity at least four as extra. We may also designate the other repeated labels of this group as extra provided both endpoints are marked. In the estimates below we use only the multiplicities of at least four.

If no label occurs four times, the high budget after charges minus (4) is at least
$$
\tfrac32 s+4b-R/2-20+4q. \tag{5}
$$
This uses $a_\ell\le2$ on each single label. If some label occurs at least four times, let $R_0$ count occurrences of repeated labels of multiplicity two or three. Marking and the extra copies give instead the lower bound
$$
\tfrac32s+4b-R_0/2-20.
$$
This is nonnegative because $d\ge13$ by disjointness of neighbor sets, and the label occurring at least four times contributes 4 while every other label contributes at least $3/2$.

In (5), $R\le3b$, so $d\ge10$ suffices. We always have $d\ge7$. If $7\le d\le9$ then $R=2b$, and $q\ge2$ suffices. For $q=1$, (5) suffices unless $(d,b)$ is one of $(7,1),(7,2),(7,3),(8,1),(8,2),(9,1)$. We improve the single-label charges in precisely this range.

In the surface graph of the link, the two occurrences of a repeated label have disjoint neighbor labels. Their total degree is between six and $d-1$. Any nontriangular face through either occurrence consumes at least one of the remaining nonneighbor labels, by absence of projected chords. These labels cannot be reused by another such face since in the original link two faces containing the repeated label and a common nonneighbor would share two nonadjacent labels, contrary to the lattice property. Thus at most $d-7$ such faces occur.

If all faces at one occurrence are triangles, its neighbors form a cycle. At least three of these neighbors have degree at least four. Indeed only those vertices could connect the cycle to the exterior of this closed star. The other occurrence lies outside the star by disjointness, so removing at most two such neighbors would violate 3-connectivity.

For $d=7$ every single label neighbors one of the repeated occurrences, each of which has degree three and only triangles there. Thus all single labels have degree at least four. For $d=8$ at least one occurrence has only triangles, so at least $3-(b-1)$ single labels have degree at least four. For $d=9,b=1$ it suffices to have two such labels. The only remaining case has one nontriangular face at each occurrence, so both occurrences have degree three with one quadrilateral and two triangles. At each occurrence the neighbor opposite the quadrilateral has degree at least four. Otherwise its third face contains both neighbors on that quadrilateral, a nonadjacent pair already in the quadrilateral. The two neighbors of degree at least four so found are distinct. Each single label of degree at least four saves at least $2-7/6=5/6$ in (5). Substituting the stated counts makes (5) nonnegative in all six cases.

## 6. Combining flag components

Order the flag components so each after the first shares an original corner with an earlier one. This is possible since the vertex-facet incidence graph is connected and each incidence occurs in a flag. In the component being considered let $p$ be the number of distinct corner labels already seen and $w$ the number of distinct middle labels already seen. Both endpoints of any such middle label have been seen, and a pair of endpoints determines at most one middle label, so $w\le\binom p2$.

Let $u$ be the number of middle copies beyond one per label within the component and $v$ the analogous number of excess corner copies. Summing (4) gives $8u-20v$. When $1\le p\le3$ this already gives
$$
S-M\ge8(u+w)-20(v+p-1), \tag{6}
$$
since $8w\le20(p-1)$. For the first component use simply $S-M\ge8u-20v$.

When $p\ge4$, designate the $p$ previously seen groups as old. Make all their copies high and marked, and all middle copies between old groups extra, retaining the designations for multiplicities at least four. Both supports contain all copies of all old groups, either as high cone centers or as marked corners. Thus $C=20$ is available.

For each old group with $w_x$ distinct previously seen middle labels incident to it, its contribution is at least
$$
4(R-b)+4w_x-20q.
$$
Indeed each marked copy costs at most 20 in the constant terms. Each occurrence of a previously seen middle label contributes $7/2+1/2=4$ since it is extra and both ends are high. Any other repeated label of multiplicity $h$ contributes at least $4(h-1)$ since $7h/2$ suffices for $h\le3$, and multiplicity at least four gives the extra half per occurrence. Single labels not previously seen have nonnegative net contribution. This proves the estimate. Summing it together with (4) on the other groups and adding $C=20$ proves (6).

By (1), the first component satisfies $Q'\ge -10+4u-10v$ and each subsequent one satisfies $Q'\ge4(u+w)-10(v+p)$. Now $\sum B'=B+\sum(u+w)$, $\sum A'=A+\sum(v+p)$ and $\sum L'=L$. Also $\sum J'\ge J$. Substitution gives $Q\ge-10$, as claimed.

## 7. Sharpness and the cone

We recall the limiting construction of Claude and Davis cited above. For a prime $q\equiv7\bmod12$, on the projective line over the field with $q$ elements take all quadruples whose cross-ratio solves $t^2-t+1=0$. There are two such values since the multiplicative group has order divisible by six. Inversion and $t\mapsto1-t$ preserve the pair, so the test is independent of ordering. Every triple is in two quadruples by the unique fourth point for a specified cross-ratio. Regard the quadruples as tetrahedra. A vertex link has Euler characteristic $q-q(q-1)/6=2-2k$ for $k=(q-3)(q-4)/12$. At each vertex attach $k$ disjoint boundaries of 4-simplices, identifying only that vertex in each attachment.

The face poset with a top is a connected lattice. The vertex links now have Euler characteristic two, the edge links are unions of cycles, and every triangle is in two tetrahedra. Lower intervals of faces are Boolean. The initial complex has $q+1$ vertices, $\binom{q+1}2$ edges, $\binom{q+1}3$ triangles and half that many tetrahedra. Each attachment adds $(4,10,10,5)$, giving alternating sum zero overall. This checks the remaining Euler equation. Dividing by $(q+1)k$ gives limiting vector $(4,10,12,6)$ along these primes, which are unbounded by Dirichlet's theorem. Thus $(x,y)$ tends to $(2/11,3/11)$, and duality supplies its reflection.

Each original corner has at least four distinct neighbors of its side, by the link description and distinctness of the neighbors at a link vertex. Hence $f_0,f_3\ge5$ and $f_1\ge2f_0,\ f_2\ge2f_3$. Together with the Euler equation these give the first four coordinate inequalities. Our bound gives the fifth. When $B=20$ the vector is the apex. The other three vertices of the asserted section are $(0,1/3),(1/3,0),(0,0)$. The first two are limits from cyclic 4-polytopes and their duals, and the last follows from the unbounded fatness of strongly regular 3-spheres of Eppstein, Kuperberg and Ziegler, as described in Ziegler, Sections 5–6. Convexity and closure now give the whole section.

## 8. Strict separation from the sphere cone

Suppose every open interval of length at least three is connected in its comparability graph. The flags form a single component without any splits. Indeed in each such interval one can pass along a path of comparable elements, extending each consecutive pair to a maximal chain. Chains sharing an intermediate element are connected by changes below and above it by induction on interval length. The initial case of length two follows by a single change.

Nonnegativity of the two stress dimensions in Section 2 gives $L+J-B\ge4A-10$. Every vertex-facet incidence has a cycle of length at least three between its two ends, so $2L\ge3J$ by counting flags with the vertex, edge and facet specified. Hence

$$
4A-10+B\le L+J\le 5(L-J)=5(B-A).
$$

It follows that $4B-9A\ge-10$, giving fatness at least $9/4$. In particular this applies to strongly regular three-spheres, whose face lattices have connected intervals in the indicated lengths by the sphere links in the barycentric subdivision. Their closed cone satisfies $x+y\le4/9$. Since $4/9<5/11$, the inclusion of their cone in the connected Eulerian lattice cone is strict. This answers the corresponding inclusion question in Ziegler's comparison of cones. The stronger proposed lower bound $5/2$ for these spheres remains separate.

This is a written mathematical proof without formal verification or a claim of priority.
