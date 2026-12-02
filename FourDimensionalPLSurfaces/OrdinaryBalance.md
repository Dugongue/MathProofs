# Ordinary PL embeddability for arbitrary network balance in a pinned block

Use the [capped designated-link anchor](LinkGadgets.md) and its [pinned multiplication gates](PinnedGates.md). A gate \(i\) has marked oriented basis \((\gamma_i,\eta_i)\) with period columns \((x_i,\lambda)\), \((z_i,y_i)\), where \(\lambda\) is the shared odd local linking coefficient. Every embedding gives \(x_i y_i=\lambda z_i\).

Partition the gates into blocks. In each block choose any connected graph on the gates and attach one first-input annulus for each edge, along the two marked \(\gamma\) circles. No planarity restriction is imposed on this graph. For each block also choose a finite list of nonempty rows. A row \(j\) lists distinct gates \(i\), with a sign \(\varepsilon_{ji}\in\{-1,1\}\) and an integer \(a_{ji}\) for each occurrence. In the whole block each gate occurs at most twice. If it occurs twice the signs in its two rows are opposite.

For each row attach a connected orientable planar surface, with one boundary component per occurrence. Its designated boundary at \(i\) is attached with its boundary orientation to the primitive slope
\[
        a_{ji}\gamma_i+\varepsilon_{ji}\eta_i .
\]
Use the straight marked slope circles through the origin on the marked torus. Any coincidences between the attaching circles are recorded in the abstract complex by subdivision. The resulting complex is finite and two-dimensional.

**Theorem.** These are exact ordinary PL embedding tests for network balance. In every embedding, \(x_i\) is constant on each block and
\[
  \sum_{i\text{ in row }j}\varepsilon_{ji} y_i
   =-\lambda\sum_{i\text{ in row }j} a_{ji}
\]
holds in every row. Conversely, every assignment of integer \(y_i\) satisfying these balances at \(\lambda=1\), together with any integer common \(x\) in each block, is attained by a PL embedding of the entire complex into \(\mathbb R^4\). In particular ordinary PL embeddability for this family is decidable by a linear number of integer additions and comparisons on the network.

## Extraction

Read the sphere-linking cohomology class whose value on each \(\gamma_i\) is \(\lambda\), and whose value on \(\eta_i\) is \(y_i\). The sum of its values on the oriented boundaries of each row surface is zero. The annuli equate both periods at their \(\gamma\) ends, giving the first-input equalities. This argument applies to any PL embedding.

## Simultaneous realization

Work in the canonical angular and radial coordinates near the designated transverse point. In one block put \(s=\arg(z_2)/(2\pi)\) and let \(x\) be its common first input. The normal three-dimensional chart about its pinned cores uses \((n_1,n_2,r)\) in
\[
 (s,n_1,n_2,r)\longmapsto
 \left((e+n_1)\exp(2\pi\mathrm i(xs+\delta+n_2)),
       r\exp(2\pi\mathrm i s)\right).
\]
Take \(e>0\), \(\delta\notin\mathbb Z\), and \(|n_2|\) small enough to exclude the cap at the angle \(s=0\). The chart is a product in \(s\) and these three normal coordinates. Put a small polygon \(P_i\) in the plane \(r=r_i\), bounding a disk which lies in \(n_1>0\) except for its distinguished boundary point \(b_i=(0,0,r_i)\). Choose the \(r_i\) distinct, with the polygons in disjoint small local balls. Parametrize \(P_i\) once around with \(P_i(0)=b_i\). The torus with its marked coordinates \((u,v)\) is
\[
       (u,v)\longmapsto (u+y_i v,P_i(v)).
\]
The usual pin strip attaches at \(b_i\) in the normal model and runs toward the sphere with \(n_1\le0\) and \(n_2=0,r=r_i\). The product annulus realizes the pin down to \(e+n_1=0\).

Use the following normal three-dimensional construction for the row surfaces.

1. For a polygon used once, take its disk as one normal page. Both sides of that disk are accessible from the common exterior. For a polygon used twice, take two disks with that common boundary, pushing their interiors to opposite sides of the polygon plane by a small positive piecewise linear height vanishing on the boundary. Their union bounds a small PL three-ball, and both outside faces are accessible from the exterior. Give each page the boundary orientation prescribed by \(\varepsilon_{ji}\), orienting its normal toward its visible exterior side. For the pair of pages the two resulting boundary orientations are opposite. This is exactly the sign condition. The chosen balls and singleton pages lie in disjoint local neighborhoods.
2. For each row, join its set of pages by a tree of disjoint narrow tubes along arcs in their common exterior, with the interiors in \(n_1>0\). The exterior in that half-chart is path connected: the disjoint small lenses and singleton pages have routes around them, and the arcs can travel through a common open region away from all local neighborhoods. Choose distinct endpoint patches in page interiors. General position for arcs in three dimensions makes all interiors disjoint simultaneously. Delete the foot disks from their pages and insert the lateral cylinders of the tubes. These are oriented connected sums. If the page normal points into the tube's exterior route at a foot, the end disk with the orientation from the tube has the opposite orientation to the deleted page patch. Thus the lateral cylinder fits the two page orientations. A tree of such tubes joins the disks to an orientable genus-zero surface with exactly the original boundary circles. Distinct normal row surfaces have disjoint interiors, and their only meetings are the specified common polygons on their boundaries.
3. On the boundary at \(i\) of row \(j\), the required longitudinal coordinate is \(s(t)=(a_{ji}+\varepsilon_{ji}y_i)t\bmod1\), and the normal point is \(P_i(\varepsilon_{ji}t)\). The sum of the degrees of these longitudinal maps is zero by the row balance at \(\lambda=1\). For any connected oriented bordered surface a prescribed collection of circle-valued maps on its boundary extends to the whole surface exactly when its oriented boundary degrees sum to zero. This follows from the exact sequence of the pair and \(H^2(W,\partial W;\mathbb Z)\cong\mathbb Z\). The class extension can first be realized by a map to the circle, then made equal to the prescribed maps in boundary collars. Use a PL extension. The graph of this map over the embedded normal row surface is embedded in the four-dimensional product.

The graph surfaces only meet the tori at their prescribed slopes. Two rows using the same normal polygon meet only at the specific intersections of their actual marked curves on the torus. The row interiors miss all pins because they lie in \(n_1>0\). Finally, in the normal half-chart \(n_1<0\), choose arcs joining the \(b_i\) according to the prescribed first-input graph, avoiding the individual pin arcs except at the indicated endpoints. The open half-chart is connected, and general position gives disjoint interiors for all these normal arcs. Near \(b_i\), take distinct rays on the negative side different from the pin ray. Their products with \(S^1\) give all first-input annuli, disjoint from the row interiors and meeting the tori only on the required circles. Different blocks use disjoint \(r\)-bands.

All constructions can be made PL. For the normal pages and tubes use PL disks, balls and collars. On the compact chart a PL angular and radial annular product realizes the displayed coordinates, with circle addition PL after cutting along its seams. The pin is the radial cone on its normal phase down to the sphere. A common triangulation records the tori, pins, and the finitely many attaching curves without changing the constructed embeddings. The charts stay away from every other anchor piece.

## The decision test

Divide the row equations from an arbitrary embedding by the nonzero \(\lambda\). This gives a rational solution with integral demands \(b_j=-\sum_i a_{ji}\). Interpret two occurrences of a variable as a directed network edge between its rows, with opposite incidence signs. Attach an edge for a single occurrence to a new exterior vertex that has no equation. Omit unused variables.

A component missing the exterior vertex is solvable exactly if its demands sum to zero. A component containing that vertex admits any demands on its actual rows. For sufficiency, assign zero to non-tree edges and route the prescribed balances along a spanning tree by successively removing leaves, rooting at the exterior vertex when present. All computed flows are integral. At a root with an equation, the zero sum condition verifies its remaining balance. Thus every rationally solvable balance system has an integral solution. Apply the PL witness construction at unit scale. Necessity follows by adding the row equations in a closed component. The work is linear in the number of input incidences, with the bit lengths arising from integer additions.
