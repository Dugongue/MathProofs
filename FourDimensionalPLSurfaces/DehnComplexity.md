# Dehn functions control the complexity of a single embedded disk in four dimensions

Fix a finite rational PL polyhedron \(A\subset\mathbb R^4\) and write \(U=\mathbb R^4\setminus A\). Suppose \(U\) is connected. We use ordinary PL disks, including disks with possible singularities of the normal embedding type. All complexes and obstacles in the undecidability application below are two-dimensional.

## Quantitative comparison

**Theorem.** There are a finite presentation \(P\) of \(\pi_1(U)\), an effective polygonal embedding \(\gamma_w:S^1\to U\) for each word \(w\) in \(P\), and a constant \(C\) with the following properties.

1. The polygon \(\gamma_w\) has at most \(C(|w|+1)\) rational vertices. Every numerator and denominator needs at most \(C\log_2(|w|+2)\) bits.
2. The loop \(\gamma_w\) bounds an embedded PL disk in \(U\) exactly when \(w=1\) in \(P\).
3. For \(w=1\), let \(D(w)\) be the minimum number of triangular pieces of such a disk with the given boundary polygon. Let \(\operatorname{Area}_P(w)\) be the least number of relator cells in a van Kampen diagram. Then
   \[
   \operatorname{Area}_P(w)\le C\bigl(D(w)+|w|+1\bigr).
   \]
   In the other direction there is a total recursive function \(F\), allowed to depend on the fixed obstacle and presentation, with
   \[
   D(w)\le F\bigl(|w|,\operatorname{Area}_P(w)\bigr).
   \]

In particular, the maximum of \(D(w)\) for null words of length at most \(n\), and the word problem for \(\pi_1(U)\), compute one another by Turing reductions. Whenever that word problem is undecidable, the number of triangles required for one embedded spanning disk has no recursive upper bound even as a function of the number of boundary edges alone.

### A fixed finite model

Choose a rational box \(B\) enclosing \(A\) in its interior. Coordinate clipping to \(B\) is a PL retraction of \(\mathbb R^4\) onto \(B\), and its straight homotopy to the identity avoids \(A\) on \(U\). Indeed any point outside the box retains at least one coordinate at or beyond the corresponding box face throughout the homotopy.

Fix a rational triangulation \(T\) of \(B\) in which \(A\) is a subcomplex. Barycentrically subdivide once, which makes \(A\) full. Set \(L\) to be the full induced subcomplex of \(T\) on vertices outside \(A\). A point of \(B\setminus A\) has positive total weight on those vertices. Normalizing those weights gives a deformation retraction to \(L\), by linear interpolation in each target simplex. Use the presentation \(P\) obtained from the oriented edges of \(L\), a maximal tree in \(L^{(1)}\), and the oriented triangle relators. Use one orientation per edge with the opposite orientation interpreted as an inverse, and omit generators for tree edges.

### Short rational input polygons

Represent each generator by its edge path based using the fixed maximal tree. Concatenating these gives an edge loop \(\ell_w\) of at most \(C_0(|w|+1)\) steps. Add repetitions of its basepoint for very short words so the parametrizing cycle has at least three vertices. It is useful to distinguish this parametrizing cycle from the edge path in \(L\), which may repeat vertices and edges.

Choose rational points in small boxes about the successive vertices of \(\ell_w\) in \(\mathbb R^4\). Take the boxes sufficiently small that linear interpolation from each edge of \(\ell_w\) to its perturbed edge, by a triangulated strip, stays away from \(A\). The clearance is uniform since \(L\) is a fixed compact set disjoint from \(A\). The perturbation makes any four of the new vertices affinely independent, with the analogous condition on smaller subsets. Then nonadjacent polygon edges are disjoint and adjacent edges meet exactly at the shared vertex.

For an explicit rational choice, take a common fixed rational box size and \(M\) evenly spaced choices in each coordinate. At each step, avoid affine spans of all subsets of at most three previously chosen vertices. Each such proper affine subspace is contained in a hyperplane meeting the grid in at most \(M^3\) points, by fixing three coordinates other than one with a nonzero normal coefficient. Choose \(M\) larger than the total number of forbidden subspaces in that step, and use the same polynomially bounded \(M\) at every step. This gives the asserted bit bound and an effective construction. The strip between \(\gamma_w\) and \(\ell_w\) is a PL homotopy in \(U\) made with two triangles per edge before any matching subdivision. The construction may use points in a slightly larger box if \(L\) touches the original box boundary.

### From nullhomotopies to embedded disks

For an embedded PL circle in the interior of a PL four-manifold, its nullhomotopy is equivalent to its bounding an embedded PL disk in that manifold. To prove sufficiency, a nullhomotopy gives a homotopy to a small standard circle in a ball. Parametric general position relative to the endpoint circles makes this homotopy a PL isotopy. In the same-time collision problem, the dimension of the pair-of-source-points and time parameter is three, while the diagonal equality in the ambient four-manifold has codimension four. Hence no same-time collisions remain. Codimension-three PL isotopy extension gives an ambient isotopy, and the inverse image of the standard disk gives the desired disk, locally flat if desired. The disk supplies the converse. In the fixed-obstacle construction, choose a bounded open neighborhood of L with positive clearance from A containing every perturbation strip. A null word is nullhomotopic in that neighborhood via its path in L, so every positive instance has a disk in the same bounded region at a uniform positive distance from the obstacle. The subdivision conclusion below still applies with that restriction. This is an interior assertion. [Hudson, Piecewise Linear Topology, Chapter 6](https://www.maths.ed.ac.uk/~v1ranick/surgery/hudson.pdf)

### From a disk to a diagram with linear cost

Take a spanning disk with \(t\) triangles. Glue the homotopy strip at its boundary, refining the strip to match the boundary marks of the disk. Each such mark adds a bounded number of triangles to the strip. Any missing original polygon vertices can be inserted at cost linear in \(|w|+t+1\). This produces a PL disk map \(f\) with boundary the edge loop \(\ell_w\) and \(O(t+|w|+1)\) triangles. Its image avoids \(A\).

Clip \(f\) into \(B\). Each source triangle is cut into at most a fixed number of triangles by the coordinate hyperplanes defining the clipping. Next refine so each source triangle maps inside a single simplex of \(T\). Each affine piece can be cut by a fixed finite hyperplane arrangement containing all the affine faces needed to define \(T\). A triangle subdivides into at most a fixed number of regions under this arrangement, independently of its position. Subdivide the resulting convex polygons compatibly, preserving the existing boundary marks. Thus the final source triangulation still has \(O(t+|w|+1)\) triangles.

For each source vertex choose a vertex of \(T\) outside \(A\) in the smallest simplex containing its image under \(f\). Such a vertex exists by fullness. On each source triangle the three choices belong to the same target simplex, so they give a simplicial map to \(L\). On the outer boundary, all source vertices placed at original edge endpoints have their original target vertex as their choice. Along any remaining subsegments of a traversed original edge, the choices are among its two endpoints. Such a subdivided edge path freely reduces to that original edge in its prescribed orientation. The simplicial disk therefore yields a van Kampen diagram of area at most its triangle count, after contracting the maximal tree in the target and allowing degenerate triangular faces to contribute zero relators. Equivalently one can read the word as a product of conjugates of the triangular face words by cutting along a spanning tree in the source dual graph. This proves the linear bound.

### The upper bound and equivalence of algorithms

For fixed \(n,s\), enumerate the finite collection of words of length at most \(n\) that have a diagram of area at most \(s\). This is effective. If \(L_P\) is the maximum relator length, a disk diagram for such a word has at most \(sL_P+n\) edges after removing redundant edges. Each edge either meets a relator cell or occurs on the outer boundary walk. Planar maps of this bounded size can be tested by their cyclic orders, cell labels and boundary readings. Free reductions may be handled without relator cells.

For each enumerated null word, search for a disk embedding of \(\gamma_w\). The search terminates by the interior disk theorem. To implement it, enumerate combinatorial triangulated disks by triangle count, with placements of the original polygon vertices among boundary vertices. For each such choice, require other boundary vertices to lie on the appropriate polygon segments in the given order. Use vertex coordinates as unknowns and require simplex images to be nondegenerate, to meet only in prescribed common faces, and to avoid all simplices of the fixed obstacle. Each requirement is first-order over real closed fields using convex coordinates, so can be decided. Taking the maximum size found over the finite collection defines \(F(n,s)\).

With the word problem as oracle, find the null words of each length bound, then compute their minimum disk sizes by the same bounded feasibility tests and take the maximum. Conversely a recursive upper bound on these maxima, or an oracle for the maxima, decides the word problem by testing only sizes through the bound. The same argument using \(\gamma_w\)'s actual number of edges rules out any recursive bound in that smaller statistic when the word problem is undecidable.

## Application to a fixed obstacle

Gordon's Theorem 1.3 gives a fixed orientable locally flat PL ribbon surface of genus 18 in \(S^4\) whose complement group has unsolvable word problem. Delete a point off the surface. Deleting a point from a four-manifold does not change the fundamental group, by general position for loops and homotopies. The compact PL surface in the resulting \(\mathbb R^4\) can be realized with rational coordinates by extending its finite triangulation to an ambient triangulation in a box and making a sufficiently small rational perturbation of vertices. The resulting PL homeomorphism of the box preserves the complement group. [Gordon, Theorem 1.3](https://arxiv.org/html/2610.36331v1#S1)

For this one fixed obstacle, the construction yields a family of relative two-complex instances
\[
  L_w=A\sqcup\gamma_w,\qquad K_w=A\sqcup D^2,
\]
where \(\partial D^2\) is the specified cyclic polygon. Triangulate the input disk as a cone on its boundary. The total number of input simplices is linear in the number of boundary edges plus a fixed constant. Among the instances admitting extensions, there is no recursive upper bound on the subdivision complexity of the extending disk. This gives a four-dimensional, one-disk instance of the relative refinement-complexity phenomenon that Freedman and Krushkal established for \(d\ge5\). The fixed embedding of \(L_w\) is part of these instances. [Freedman and Krushkal, Theorem 2.4](https://arxiv.org/pdf/1311.2667#page=6)
