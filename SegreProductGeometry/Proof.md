# Simultaneous stabilization of all color selections and all simplicial Segre products

Let $Y$ be a finite connected balanced complex of rank $d\ge2$. Every facet has exactly one vertex in each of the $d$ colors. For a nonempty color set $J$ write $Y[J]$ for the induced complex on those colors. We assume

$$
|Y[J]|\longrightarrow |Y|\text{ is }(|J|-1)\text{-connected for every nonempty }J.
\tag{1}
$$

An $n$-connected map is an isomorphism on homotopy groups below $n$ and surjective in degree $n$, with the corresponding convention on components. We impose no restriction on the fundamental group.

Here a stabilization attaches finitely many balanced contractible complexes along one fixed facet $F$ of $Y$. Each attachment uses fresh vertices outside $F$. The allowed pieces are particularly simple. Choose a nonempty proper color set $S$. Give each color of $S$ a second vertex, and take the join of the color classes, using the original singleton classes off $S$. Use either this join or the subcomplex omitting the face of all second vertices and its cofaces. Each piece contains $F$ and is a cone since $S$ is proper. Thus the original complex is a deformation retract of the stabilization, by the cofibration property of the facet inclusion. All pieces remain pure, since a partial face avoiding the deleted face can always be completed using original vertices.

**Theorem.** For a finite family of such complexes of the same rank and Euler characteristic, there are stabilizations $\widehat Y$ with the following simultaneous property.

Every homotopy equivalence $f:|Y|\to |Y'|$ between members, including self-equivalences, has a representative

$$
h:|\widehat Y|\longrightarrow|\widehat Y'|
$$

carrying each $|\widehat Y[J]|$ into $|\widehat Y'[J]|$ by a homotopy equivalence. The map on the original spaces, using inclusion and retraction, is homotopic to $f$. The stabilizations have the same flag face counts and still satisfy (1). Their choice is independent of $f$ and uses only the flag counts and a distinguished facet in each complex. For fixed $d$ the size of each stabilization is bounded by a constant depending only on $d$ times the largest number of faces in a family member.

For any properly $[d]$-colored finite complex $X$, let $X\circ Y$ have pairs of same-color vertices, with distinct colors on each face and face projections to both factors. The theorem gives homotopy equivalences

$$
|X\circ\widehat Y|\longrightarrow |X\circ\widehat Y'|
$$

natural in **all** $X$ and color-preserving simplicial maps between them. Conversely, equivalence for all $X$ implies the original spaces are homotopy equivalent by taking $X$ to be one simplex. For a single $Y$, this realizes every self-equivalence class on the same stabilization. No compatibility of the choices of lifts with composition of self-equivalences is required.

The common cell construction below is related to classical stable equivalence by wedging spheres, going back to J. H. C. Whitehead, *Simplicial spaces, nuclei and m-groups*, Proc. London Math. Soc. 45 (1939), 243–327. See also [Hambleton on stable equivalence](https://arxiv.org/abs/1708.08532). Our spheres occur in selected subcomplexes while the whole spaces keep their homotopy types. For balanced triangulation moves preserving PL type see [Izmestiev, Klee and Novik](https://arxiv.org/abs/1512.04384). The stabilizations here allow singularities. For the simplicial Segre product see [Björner and Welker](https://arxiv.org/abs/math/0312516).

## 1. Scope and the effect of an attachment

Condition (1) holds if the link of every nonempty face is connected through one degree below its dimension, where $(-1)$-connected means nonempty and lower bounds impose no condition. Indeed, if this holds also for the empty face, deleting one color preserves the strengthened property in the smaller rank. To restore that color is to attach cones on its vertex links. In rank $r$ the attachment gives an $(r-2)$-connected inclusion, since the bases are $(r-3)$-connected. This uses the usual connectivity of a cone attachment, obtained by replacing a connected base up to homotopy by a CW model with one vertex and no positive cells through its connectivity. In the nonempty disconnected case no new component is introduced. Thus deletion retains connectivity through $r-3$. The same reasoning in surviving face links proves the strengthened property, with ranks zero and one immediate. Iterating inside each original vertex link, adding a color to a selection of size $t$ cones off $(t-2)$-connected spaces. This proves (1).

In particular the theorem applies to balanced connected combinatorial manifolds, with or without boundary. Every connected finite simplicial complex has a model of this kind up to homotopy. Embed it linearly in Euclidean space of sufficiently high dimension, take a compact PL regular neighborhood, and barycentrically subdivide a triangulation of that manifold with boundary. Here we use the PL regular neighborhood theorem, as in C. P. Rourke and B. J. Sanderson, *Introduction to Piecewise-Linear Topology*. The neighborhood collapses onto the embedded complex. For a finite family the same ambient dimension can be used throughout.

A piece on $S$ restricted to $J$ is contractible if $J$ contains a color outside $S$. If $J\subseteq S$, it is the join of $|J|$ two-point sets, a sphere of dimension $|J|-1$, except that the piece with a deletion gives a ball when $J=S$. Indeed one open facet of the sphere is then removed. Every intersection with the old selection is the simplex $F[J]$. Consequently a selected space changes up to homotopy by at most one wedge summand $S^{|J|-1}$ per attachment. A zero-sphere adds an isolated point. Property (1) persists because the new sphere maps trivially in the full space, and the old inclusion had the required connectivity.

## 2. Equalizing face counts

The flag count $f_J$ is the number of faces on exactly $J$. For each nonempty proper $S$ in increasing order of size, compare the counts $f_S$ across the family. Let $b$ be the largest minus the smallest. Attach $b$ pieces on $S$ to every member. If a member's count falls short of the maximum by $a$, use $a$ full pieces and $b-a$ pieces with the deletion. The difference between the two pieces in flag entry $J$ is one if $S\subseteq J$ and zero otherwise. Hence the $S$ counts are equalized and earlier equalities remain valid. Equality of Euler characteristic then forces equality also on the full color set. This step changes no homotopy type.

We will use further batches of identical full pieces on all members. At each step the number of pieces per member is bounded by the current maximum number of faces. Since a piece has at most $3^d$ faces and each of the two stages uses at most $2^d$ batches, the claimed size estimate follows.

## 3. A relative cell construction

We record the homotopy argument used in the second stage. Let $A,B$ be connected CW complexes obtained from $C,C'$ respectively by attaching $k$ cells each of the same dimension $n\ge1$. Suppose $u:C\to C'$ is a homotopy equivalence that extends to a map $g:A\to B$. Fix basepoints in $C,C'$ respected by $u$. Let $q:B\to W$ be a map into a connected space such that $qg:A\to W$ is $n$-connected.

There is an equivalence

$$
A\vee\bigvee^k S^n\ \longrightarrow\ B\vee\bigvee^k S^n
\tag{2}
$$

restricting to $u$ on $C$. After collapsing the spheres on the right and applying $q$, the restriction to $A$ agrees with $qg$ up to homotopy rel $C$, and each extra sphere on the left maps trivially up to homotopy.

To prove this, first transfer the cells of $A$ along $u$, obtaining $A'=C'\cup_C A$. The map $A\to A'$ is a homotopy equivalence by gluing along the cofibration $C\subseteq A$. There is a map $v:A'\to B$ induced by $g$ and the identity on $C'$, so $qv$ is $n$-connected. Now form

$$
D=A'\cup_{C'} B
$$

with the map $w:D\to W$ given by $qv$ and $q$.

Viewed from $B$, the new cells of $D$ have attaching maps that extend to disks in $B$ by $v$. Thus $D$ is equivalent under $B$ to $B$ with $k$ spheres wedged on. More precisely, map each sphere to its new disk combined with the chosen filling, with a path for basepoint change. This gives a homotopy equivalence from the wedge to $D$ by the homotopy invariance of attaching maps, using the filling to contract each attaching map. The composite to $W$ is null on the new spheres since the two disks have identical images.

Viewed from $A'$, the new disks are the cells of $B$. Their boundaries admit fillings in $A'$ matching the original disks in $W$ up to homotopy relative to the boundary, because $qv$ is $n$-connected. For $n\ge2$, first fill by injectivity on $\pi_{n-1}$, then change the filling by a sphere using surjectivity on $\pi_n$. For $n=1$, choose a joining path and correct its image by a loop using surjectivity on fundamental groups. Thus the same wedge construction gives an equivalence under $A'$ to $D$ with extra spheres again null in $W$.

Take the equivalence from the $A'$ wedge to $D$ and follow it by a homotopy inverse under $B$ of the equivalence from the $B$ wedge. The latter inverse and its homotopies can be taken relative to $B$ by the relative Whitehead theorem for CW pairs, or by reversing the attaching homotopies. The map from the $B$ wedge to $W$ through $D$ is homotopic rel $B$ to collapse followed by $q$. This proves the claimed control rel $C'$ and on the extra spheres. Precompose on the left by the equivalence from $A$ to $A'$ and the identity on its extra spheres. This proves (2).

## 4. Simultaneous construction

Use the equalized complexes. Start with any representative of the prescribed homotopy equivalence between them, using the deformation retractions and inclusions. Deform it on the distinguished facet to the color-matching identification of the two distinguished facets, possible by contractibility of the domain facet and connectedness of the target. Match all other vertices by color bijections using paths in the target. Extend these homotopies to the whole source by the homotopy extension property. We now have equivalences on all singleton selections. Always keep the distinguished facet identified in what follows.

Process the remaining proper color sets $S$ in increasing order of size, resolving ties by a fixed order. At each step let $n=|S|-1\ge1$, and write $A,B$ for the present selections on $S$ in the source and target. Let $C,C'$ consist of their respective $(n-1)$-skeleta together with the distinguished $n$-simplex on $S$. The present map induces an equivalence $u:C\to C'$. Indeed the skeleta are unions of already processed selections with all intersections respected by equivalences, and gluing on the distinguished simplex preserves the conclusion. Both $A$ and $B$ have

$$
k=f_S-1
$$

additional cells of dimension $n$. Write $W$ for the present full target and $q:B\hookrightarrow W$ for inclusion.

Deform the map on $A$ relative to $C$ to land in $B$, obtaining $g:A\to B$. The matching of disks in Section 3 applies because $q$ is $n$-connected by (1). This deformation does not alter any earlier selection or the distinguished facet, since they meet $A$ within $C$. Extend the homotopy, fixed on these other sets, to the entire source. The map $qg$ is $n$-connected because the source selection satisfies (1) and the current global map is a homotopy equivalence. Section 3 gives (2).

Attach $k$ full pieces on $S$ to **every** member and extend the current global map by the identity between corresponding pieces, using the facet identification. Each of $A,B$ now has $k$ new $n$-spheres attached along its distinguished simplex. Denote the enlarged selections by $A^+,B^+$. Every already processed selection still has an equivalence, by gluing identical restrictions of the new pieces along the corresponding facet. In particular the union of all lower faces of the new spheres already has a prescribed map.

We detail how to realize (2) without disturbing that map. In $A^+$ the old $A$ together with the based inclusions of the new spheres gives an equivalence from the wedge in (2), since attaching along a contractible simplex is equivalent to attaching at one of its vertices. Use that vertex as the common basepoint, and likewise for $B^+$. Compose (2) with the latter wedge equivalence to obtain prescribed maps on the old $A$ and on each based sphere with values in $B^+$. On $C$ the first map equals $u$. In the enlarged full target its restriction to $A$ is homotopic to $g$ rel $C$, and the prescribed spheres are nullhomotopic there. Indeed each of the target spheres contracts to the basepoint in its full piece, so on the target wedge the map to the full space is homotopic rel $B$ to projection onto $B$ followed by inclusion. Now use the control in (2).

Use the prescribed map on the old $A$. For each new sphere start with the identity to the corresponding target sphere. Change the map on only one of its $n$-simplices outside the distinguished simplex, by pinching off an $n$-sphere in its interior. This realizes any desired based class of the sphere in $B^+$. Explicitly take the difference of the desired class and the old class, using the orientation of the selected simplex and a path from the basepoint to the pinch point to transport this class. In the circle case one inserts a loop in the chosen edge. If the original based loop is the concatenation of paths $a,b$ at that point and the desired loop is $\gamma$, insert $a^{-1}\gamma b^{-1}$. In all dimensions the inserted class is null in the enlarged full target because both the old and the desired classes are null there.

The changes are therefore realized by a homotopy in the enlarged full target relative to the boundaries of all modified simplices. They agree with the homotopy on $A$ because the common distinguished simplex stays fixed. Extend to the full source, keeping the full distinguished facet and all earlier selections fixed. This is possible by the homotopy extension property, since none of the modified open $n$-simplices lies in an earlier selection. On $A^+$ the resulting map induces (2) under the two wedge equivalences, up to homotopy. Indeed its restrictions to $A$ and all based spheres have exactly the prescribed based homotopy classes. Thus it is an equivalence on $A^+$.

This completes the step. Later attachments extend by the identity on each piece before the next deformation. The full map remains in the required class under the deformation retractions throughout. At the full color set the map is already a homotopy equivalence. The number and type of all pieces depended only on the counts, so the same choices work for every equivalence in the family.

## 5. The product maps

A point of a Segre product is a pair of points of the two factors with identical barycentric weights by color. Indeed pairing the unique vertices at positive colors recovers the point, giving a homeomorphism onto this subspace by compactness. Apply the final map $h$ to the second coordinate and change the barycentric weights on the first coordinate to the resulting color weights, on the same vertices. This is possible because $h$ introduces no new colors. It is continuous on each closed simplex and natural under color-preserving simplicial maps of $X$.

On the subproduct over any simplex of $X$ with color set $J$ this is precisely the equivalence of selections on $J$. Adding simplices of $X$ in increasing dimension and gluing the respective equivalences along subcomplexes proves the claim for every $X$.
