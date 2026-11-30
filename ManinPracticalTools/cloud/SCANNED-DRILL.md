# Orientation preflight on a scanned drill bit

An operator preparing a scan for meshing needs to know whether one arrow per sampled normal can satisfy all the chosen neighbor links. A short conflicting loop gives a place to look for sharp geometry, a reconstruction artifact, or a neighbor rule that crosses a seam.

We checked both triangulated reconstructions of the Cyberware drill-bit scan in the Stanford 3D Scanning Repository. Data and models are by the Stanford University Computer Graphics Laboratory and first appeared in Curless and Levoy's 1996 work. For each mesh, the benchmark sums oriented face-area normals at each vertex, normalizes them to nine decimal places, and drops their orientation by reversing the sign on a fixed subset. Neighbor links come directly from triangle sides. The checker treats the supplied decimal coordinates as exact and evaluates the zero-error case and a declared 0.002 component-error scenario. [Stanford source and data terms](https://graphics.stanford.edu/data/3Dscanrep/)

| Reconstruction | All links in the 0.002 scenario | After holding out links with guaranteed absolute dot product below 0.5 |
| --- | --- | --- |
| Zippered, 881 vertices | 2,165 links. Conflict loop 228 → 148 → 140 → 200 → 186 → 228. | Held out 180 links. The 1,985 retained links still contain a ten-link conflict. |
| Volumetric, 1,961 vertices | 5,816 links. Conflict loop 366 → 359 → 9 → 366. | Held out 14 links. All 5,802 retained links pass. Four components include one isolated vertex. |

The volumetric result gives a practical review queue and a checkable result for the retained graph. One vertex in that assignment differs from the face-winding reference even after optimizing the free global signs of components. A reviewer should check the mesh near the reported triangle and consider separate patch normals or a different normal estimate before exporting. The certificate checks positive alignment on the retained links. The example supplies no bound on scanner error or on deviation from a physical surface.

## Reproduce

Download the official [drill archive](https://graphics.stanford.edu/pub/3Dscanrep/drill.tar.gz) and run from this folder with Python 3.10 or later. The program reads the two named ASCII mesh members directly and leaves the archive unchanged.

~~~powershell
python -B benchmark_scan_reconstruction.py drill.tar.gz
~~~

The tested archive SHA-256 is `2da2acaba36903a9893c920c11506e1bd01c531bdf738d037bc505b313df5e1b`. Stanford hosts the data and the package supplies the reproduction code.
