# One-facet subdivisions for all color selections of manifolds

A finite family of balanced closed combinatorial manifolds of the same dimension admits color-preserving subdivisions with identical flag face counts **if and only if their Euler characteristics agree**. All new vertices can lie inside one chosen facet of each manifold. The subdivisions can at the same time make every homotopy equivalence between members, including every self-equivalence, lift to equivalences on all color selections. This works for arbitrary fundamental groups and for the actual PL spaces.

## 1. The theorems

Write $D=[d]$ with $d\ge2$. A balanced complex of rank $d$ is a finite simplicial complex with vertices colored by $D$, every facet using each color once. Write $f_S$ for the number of faces of color set $S$, including $f_\varnothing=1$. The selection $Y[J]$ is the induced subcomplex on the colors in $J$. For any finite simplicial complex $X$ properly colored by $D$, the Segre product $X\circ Y$ has vertices pairs of like-colored vertices. Faces have distinct colors and project to faces on both sides.

**Theorem 1.** Take a nonempty finite family of connected closed balanced combinatorial manifolds of rank $d$. Choose one facet per manifold. If their Euler characteristics agree, there exist subdivisions with the following properties.

* The original vertex colors are preserved, and the only changes are subdivisions of the chosen facets relative to their boundaries. All new vertices are interior to those facets.
* All flag face counts agree.
* For every homotopy equivalence of any two members, there is a homotopic map $h$ that takes every nonempty selection of the first subdivision into the corresponding selection of the second by a homotopy equivalence. The subdivisions are chosen before all the maps.
* Each such map gives homotopy equivalences of the corresponding Segre products natural in **all** tests $X$ and color-preserving simplicial maps.

Conversely the Euler condition is necessary even for unrestricted subdivisions with matching flag counts. At fixed dimension, the number of faces per output is at most a constant times the maximum input face count, independently of the family size.

**Theorem 2.** The same conclusions on flag counts and maps hold for any nonempty finite family of connected combinatorial manifolds of dimension $d-1$ with nonempty boundary and common Euler characteristic, starting with the dimension coloring of their barycentric subdivisions. After that initial step it suffices to refine one boundary facet per member with the adjacent top simplex, then one top simplex. The same size bound holds. For closed uncolored manifolds use the initial step and Theorem 1.

Here the maps on the full spaces are ordinary, unbased maps. There is no choice of a marking of the fundamental groups. We do not claim the lifts can be chosen to respect composition. All subdivisions are genuine simplicial subdivisions. Compare [Izmestiev, Klee and Novik](https://arxiv.org/abs/1512.04384) on balanced moves and [Dehn–Sommerville relations](https://radon.mat.univie.ac.at/~slc/wpapers/s87cebmuehl.pdf). The stable comparison argument is related to J. H. C. Whitehead, *Simplicial spaces, nuclei and m-groups*, Proc. London Math. Soc. 45 (1939), 243–327. See also [Hambleton](https://arxiv.org/abs/1708.08532). We include the needed quantitative version over a common space.

The proof has two parts. Local subdivisions first realize all the needed **integral** differences of flag counts. Then a single additional batch of refinements works simultaneously for all selections. In this second part the number of elementary facet replacements is at most the number of nonempty faces, with no dimension factor.

## 2. Integral differences of flag counts

Use the transformed coordinates
$$
h_S=\sum_{I\subseteq S}(-1)^{|S|-|I|} f_I.
$$
Inversion is $f_S=\sum_{I\subseteq S}h_I$. We will use the following elementary form of the symmetry relations. If two closed balanced combinatorial manifolds have the same Euler characteristic, their difference $z$ of flag count vectors satisfies
$$
\sum_{I\supseteq T}(-1)^{d-|I|}z_I=z_T
\tag{1}
$$
for all $T\subseteq D$. The same is true with boundary provided the counts of boundary faces of each color set are equal. Indeed for nonempty $T$ the corresponding sum before taking differences is a sum over all faces of color set $T$, since a larger face has just one subface of these colors. The contribution from a link is one for a sphere and zero for a ball by Euler characteristic, with one also for a facet. For the empty set use equality of Euler characteristics.

Write $\delta h$ for the transform of $z$. Substituting (1) in the transform on $D\setminus S$, the alternating sum over $T\subseteq I\cap(D\setminus S)$ vanishes unless $I\subseteq S$. Thus
$$
\delta h_S=\delta h_{D\setminus S},\qquad
\delta h_\varnothing=\delta h_D=0 .
\tag{2}
$$

For $C\subseteq D$, $|C|\ge2$, let $b_C(S)$ equal one if $S$ meets but does not contain $C$, zero otherwise. We claim that the lattice of all integral arrays in (2) is generated by **increments achievable inside a single facet**.

Here is the elementary operation. Subdivide a simplex on $C$ by the boundary of the $|C|$-dimensional cross-polytope with the open facet of the original vertices omitted. Pair original and opposite vertices by color. This is a subdivision fixing the boundary. Indeed project the other facets from a point just outside the chosen facet onto its affine hyperplane, a Schlegel diagram. For clarity, choose the point beyond the relative interior sufficiently near that it lies strictly inside every other facet halfspace. Rays through interior points of the chosen facet enter the polytope there and have a unique exit on the remaining boundary, while rays to the boundary of the facet touch the polytope there alone. Central projection carries the remaining facets to simplices of a triangulation and their vertices outside the original facet project to its interior. To subdivide an existing face of a complex, take the join of the replacement with its link throughout its star.

In colors $C$, the increment of $f_I$ on the simplex alone is $2^{|I|}-1$ for $I\subsetneq C$, and $2^{|C|}-2$ for $I=C$. Its transform is one on the nonempty proper subsets of $C$ and zero elsewhere. If the link is the join of two-point sets in each remaining color, its transformed coordinates are all one. Since counts and transforms multiply on joins with disjoint colors, in this case the global increment of $h$ is $b_C$. The assertion includes $C=D$, with the link consisting of the empty face.

Thus $b_D$ itself can be added by a single facet subdivision. For any proper $C$ of size at least two, first perform this facet subdivision and take the face of the new opposite vertices in colors $C$. Its link is exactly the indicated join, since the removed open facet did not contain this face and it lies in the interior of the old simplex. Subdividing it gives total increment $b_D+b_C$. Both procedures preserve the old facet boundary and can be iterated inside any of the new facets.

These increments generate every integral array in (2). Indeed $b_C$ is a difference of increments, and for each proper $C$ of size at least two,
$$
b_D-b_C
=\sum_{C\subseteq U\subsetneq D}\bigl(\mathbf 1_{\{U\}}+\mathbf 1_{\{D\setminus U\}}\bigr)
$$
as functions of $S$. Descending induction gives every complementary pair indicator, since at least one side of each nontrivial pair has size at least two when $d\ge3$. For $d=2$ use $b_D$ alone.

To equalize a whole family, fix one reference member and write the transformed differences of the others from that reference as integer combinations of the available increments. Include the zero combination. Take coordinatewise maxima of the coefficient vectors. For each member perform just the nonnegative increments needed to reach that common vector from its own. Counts now agree exactly. The expression of each pair indicator can be fixed once for the rank, so all coefficients, and therefore the number of operations, are bounded by a rank-dependent constant times the maximum number of faces. Each operation adds a bounded number of faces at fixed rank. This also proves the assertion for disconnected closed manifolds when only counts are at issue.

### Boundary

The boundary Euler characteristics agree. Indeed a closed odd-dimensional manifold has Euler characteristic zero by duality over the two-element field. In odd ambient manifold dimension apply this to the double and use additivity. In even dimension apply it to the boundary itself. In the barycentric subdivision, the boundary is balanced on the first $d-1$ colors. Equalize its counts by the closed argument. For boundary rank one the counts already agree. Perform each boundary refinement in one chosen boundary facet and cone the refined triangulation to the opposite vertex of its unique adjacent top simplex. The other faces of that top simplex remain unchanged. Equation (1) now applies to the full complexes. Equalize the full counts by interior refinements as above. Barycentric subdivision and coning preserve the fixed-rank linear bound.

## 3. Stable comparison over one space

A map is $k$-connected if it is an isomorphism on homotopy groups in degrees below $k$ and surjective in degree $k$, with the usual convention for components.

Let $A,B$ be finite connected $n$-dimensional simplicial complexes, $n\ge1$, with the same number $c_i$ of simplices in each dimension $i$. Suppose $a:A\to W$, $b:B\to W$ are $n$-connected maps into a connected CW complex. For any
$$
m\ \ge\ \sum_{i=1}^n c_i
$$
there is a homotopy equivalence
$$
A\vee\bigvee^m S^n \longrightarrow B\vee\bigvee^m S^n
\tag{3}
$$
commuting up to homotopy with the maps to $W$ that collapse the added spheres. Take the wedges at single vertices. The vertex can be changed by sliding attaching points along paths, with the maps of the added spheres following the paths by constant maps.

We recall a cell argument. Suppose connected $P,Q$ arise by adding $r$ cells of dimension $i\ge1$ to $C,C'$ respectively. Suppose there are $i$-connected maps of $P,Q$ to $W$, and an equivalence $u:C\to C'$ commuting up to homotopy with their restrictions. Adjust the map on $P$ by homotopy extension so the restrictions agree strictly via $u$. Transfer the cells along $u$, forming $P'=P\cup_C C'$. The map $P\to P'$ is an equivalence by gluing along a cofibration, and the induced map $P'\to W$ remains $i$-connected.

Form
$$
L=P'\cup_{C'} Q
$$
with the common map to $W$. Viewed from $P'$, each new $i$-disk has its attaching map filled in $P'$ with composite to $W$ homotopic to the given disk rel boundary. Indeed for $i\ge2$ first fill by injectivity on $\pi_{i-1}$, then adjust by a sphere using surjectivity on $\pi_i$. For $i=1$ use a joining path and adjust by a loop. Hence the inclusion of $P'$ together with the spheres obtained by combining the new disks and their fillings gives an equivalence
$$
P'\vee\bigvee^r S^i\longrightarrow L .
$$
This is the usual attaching-map homotopy equivalence, obtained by contracting each attaching map by its filling and using paths to one basepoint. The added spheres map trivially up to based homotopy in $W$. The same argument from $Q$ applies. Taking an inverse on that side gives the desired equivalence of wedges over $W$ up to homotopy.

To prove (3), start by matching the vertices of $A,B$ by a bijection. Their maps to $W$ agree up to homotopy. Suppose the $(i-1)$-skeleta are already equivalent over $W$ up to homotopy after adding $t$ spheres of dimension $i-1$ on each side. Start at $i=1$ with $t=0$. To the $i$-skeleta add those spheres with one filling $i$-cell each, mapping these contractible pieces constantly to $W$. We are in the situation of the cell argument with $r=c_i+t$. Indeed each $i$-skeleton maps $i$-connectedly into the whole complex and thus into $W$. The filled pieces retract away. We now have the claimed comparison for the $i$-skeleta with $c_i+t$ spheres of dimension $i$. This gives (3) by induction, wedging on any further spheres by identity with paths for basepoint change.

## 4. One batch of refinements, and compatibility

We give the second part in more generality.

**Theorem 3.** Suppose a finite family of connected balanced complexes has the same flag counts and satisfies
$$
Y[J]\longrightarrow Y\quad\text{is } (|J|-1)\text{-connected for every nonempty }J.
\tag{4}
$$
Then repeating the elementary facet subdivision in Section 2 a common number of times in each complex gives the simultaneous lifting assertions of Theorem 1. One can use the number of positive-dimensional faces in any member as the number of repetitions. At each step choose any current facet inside the original chosen one.

A proper nonempty selection on $J$ of size $n+1$ changes at each step by adjoining a sphere of dimension $n$ along a simplex. Indeed the full cross-polytope boundary restricted to $J$ is the join of $n+1$ two-point sets, and removal of the open full facet has no effect on this restriction. It meets the old selection in the original simplex on $J$.

For $n\ge1$ the enlarged selection is therefore equivalent to the old one wedged with one $n$-sphere. Under inclusion into the unchanged whole space this comparison commutes up to homotopy with collapse of the new sphere, since it lies in the refined ball. Explicitly take the identity on the old selection and include the new sphere at a vertex of the common simplex. This is an equivalence by homotopy gluing, since that vertex is contractible and so is the entire intersection. Move attaching points by paths if needed. Iterating gives a wedge with one sphere per step. For $n=0$ each step adds one point to the discrete selection. In particular (4) remains true because the original selections already have the required connectivity into the whole space, and wedging on $n$-spheres preserves the lower homotopy groups for $n\ge1$.

Let $f:Y\to Y'$ be any homotopy equivalence. For each proper $J$ with $n\ge1$, apply (3) to the original two selections, with $W=Y'$ and maps given by $f$ after inclusion and by inclusion. The number of added spheres suffices for every $J$. Thus on every enlarged selection individually we have an equivalence mapping into the target selection, whose composite into $Y'$ is homotopic to the restriction of $f$. For singleton selections use arbitrary bijections and connectedness.

**Compatibility.** One can now arrange all these individual conclusions with a single map. Process proper $J$ by increasing size, always extending homotopies to the full source. On the current enlarged selection $A$ of dimension $n$, the already arranged proper subfaces form its $(n-1)$-skeleton $C$. Write $B$ for the target selection. There is a homotopy $H:A\times I\to Y'$ from the current map on $A$ to an individual equivalence $A\to B$ as above. Its restriction to $C\times I$ has both ends in $B$. Since $B\to Y'$ is $n$-connected and $\dim(C\times I)\le n$, deform this restriction rel ends to lie in $B$. This follows by filling one relative cell at a time as in Section 3. Extend the deformation to the cylinder on $A$, fixing both ends. For $n=0$ the skeleton is empty and this step is unnecessary.

We have a homotopy whose side lies in $B$. To make the side constant, extend the reverse of the side homotopy starting from the final equivalence, now entirely inside $B$ by homotopy extension for $C\subset A$. Concatenate. The resulting endpoint is still an equivalence to $B$, and the side is a path followed by its reverse. Contract that side rel ends and extend the contraction over the cylinder fixing both ends. This gives the desired homotopy rel $C$ in $Y'$. It leaves every earlier selection unchanged, since its intersection with $A$ is in $C$. Extend to the whole source keeping all earlier selections fixed. Induction proves the assertion about one map $h$.

## 5. Products and manifolds

A point of $|X\circ Y|$ identifies with a pair of points in $|X|,|Y|$ having the same barycentric weights by color. This identification follows by pairing the unique positive vertices of each active color, continuously on each closed simplex. Apply the simultaneous map $h$ to the second point and change the weights on the same vertices of the first point to the new color weights. This works because no new colors are introduced. It is continuous on each closed simplex and natural in color-preserving simplicial maps of $X$. Over any simplex of $X$ the map is precisely the corresponding selection equivalence. Gluing along subcomplexes in increasing dimension proves the result for every $X$. This finishes Theorem 3.

For clarity, condition (4) holds whenever every nonempty face link is connected through one degree below its dimension, with $(-1)$-connected meaning nonempty and weaker bounds vacuous. This applies to every combinatorial manifold considered here because its nonempty face links are spheres or balls.

Indeed suppose the bound holds also at the empty face. Deleting one color preserves this stronger condition in the new rank. To see this, restore the deleted color in rank $r$ by attaching cones on the vertex links of its vertices. Their bases are $(r-3)$-connected, so the inclusion is $(r-2)$-connected. For connected bases use a homotopy pushout and CW models of the bases with one vertex and no positive cells through their connectivity. In rank two use nonemptiness, and rank one is immediate. The deletion therefore has the desired lower connectivity. The same argument in links gives the stronger condition on all surviving faces.

Apply iterated deletion inside every original vertex link, where the stronger hypothesis holds. Adding a color to a selection of size $t\ge1$ now cones off $(t-2)$-connected spaces. Hence the inclusion is $(t-1)$-connected. Iteration proves (4).

After the equalization in Section 2 each manifold is still a balanced combinatorial manifold. Apply Theorem 3 within the chosen facet regions. Every refinement adds a dimension-dependent number of faces, so the asserted linear bound follows from the bounds in Sections 2 and 4. Equality of Euler characteristics is necessary by the alternating face sum. This completes Theorems 1 and 2. $\square$

One consequence concerns arbitrary finite connected simplicial complexes. Embed finitely many of them linearly in the same sufficiently large Euclidean dimension and take compact PL regular neighborhoods, as in Rourke and Sanderson, *Introduction to Piecewise-Linear Topology*. Each neighborhood retracts by deformation onto its complex and has nonempty boundary. If the complexes have equal Euler characteristic, Theorem 2 therefore supplies balanced manifold models in one rank with common flag counts that realize every homotopy equivalence between the original complexes, up to the inclusions and retractions, simultaneously on all color selections and all Segre products. The linear bound concerns the given triangulations of the manifolds.
