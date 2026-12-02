# Equality of first inputs in the pinned multiplication construction

In the setup of [PinnedGates.md](PinnedGates.md), prescribe an arbitrary partition of the gate indices into groups. There is a finite extension of the abstract complex which forces \(x_i=x_j\) within each group. In the canonical embedding it realizes every such \(x\)-assignment and arbitrary independent integers \(y_i\). Thus sharing these first inputs is compatible with all of the pinned multiplication pieces.

Order the meridian circles on \(S_A\) radially, putting parts of each group consecutively as part of the finite construction. In each group attach an additional oriented annulus from \(\gamma_i\) to \(\gamma_j\) for every two consecutive gate indices in that group, identifying its boundaries with the indicated loops. These annuli miss both anchor spheres and the cap. In any PL embedding the two endpoint loops of an annulus represent the same oriented homology class in the complement of the anchor spheres, so they have equal \(\alpha_A\) readings. This proves the required equality.

For realization, use the local coordinate construction with a common small \(\epsilon\), a phase offset \(\delta\) off the positive real ray, and a different radius \(r_i\) for each gate. For a consecutive pair with the shared first input \(x\), use the annulus
\[
   (s,\tau)\longmapsto
       \bigl(\epsilon e^{2\pi i(xs+\delta)},\,
             ((1-\tau)r_i+\tau r_j)e^{2\pi i s}\bigr)
\]
on the interval between their radii. Its \(z_2\) coordinate recovers \(s,\tau\), and it misses the cap because above the positive real \(z_2\) ray its \(z_1\) ray is off the positive real axis. Different inter-radius annuli have disjoint interiors. The pinned annuli from the anchor lie at the indicated \(r_i\) and approach their outer ends from smaller \(z_1\)-radius. Near \(\gamma_i\), complete the two modulus directions to a normal framing by a third direction. In these product coordinates the pinned annulus and the two possible equality annuli lie on distinct half-axes in the modulus plane. The torus uses a small normal circle in a plane that contains neither modulus axis and meets those half-axes only at its base point. Use the parameterization \((s,t)\mapsto(s+y_i t,P_i(t))\) in this plane as in the pinned construction. Each tube can be taken so small that it avoids every annulus other than the local collars at its intended attachment. It also avoids the cap.

There is a PL version with the same marked data. Use a common polygonal angular path, with vertices at every necessary phase break, in the \(z_2\) coordinates of the adjacent pieces. Subdivide the annular strips sufficiently finely and use affine triangles. The band across two fixed radii projects injectively to its planar \(z_2\) annulus, since each pair of concentric polygon edges cuts out an embedded trapezoid. The pinned and equality bands match along the same top polygonal loop, and \(\delta\) avoids the cap at the positive ray, which is a radial seam of the subdivision. The small framed PL tubes can be taken with the indicated one-sided collars. All the PL constructions use the same abstract annuli and markings. The integers control only the witnesses.

This result shares the first-input readings. Output-to-input wires and sharing the second-input readings across gates with different first inputs require additional constructions.
