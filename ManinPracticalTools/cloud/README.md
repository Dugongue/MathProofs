# Scan orientation check

Use this offline check before turning a scan with unoriented surface normals into a mesh. It answers a practical question. Can one flip some normal arrows so that every selected pair of neighbors agrees? When agreement is impossible, the tool points to a loop or pair to inspect in the scan. That can help a technician or a maker find a seam or a neighbor link across two different surfaces before exporting normals.

## Try it

Run these from this folder with Python 3.10 or later. The tool uses the Python standard library.

```powershell
python scan_orientation.py examples/cylinder.csv --radius 0.8 --write-oriented oriented.csv
python scan_orientation.py examples/half_twist.csv --radius 0.8
python scan_orientation.py examples/crease.csv --edges examples/crease_neighbors.csv
```

- **CERTIFIED**. The cylinder closes cleanly even after three of its eight raw arrows were reversed. The check recovers the three flips and gives a positive lower bound of about 0.658 on the aligned dot product on all eight links. Use the exported normal components, then choose an outward reference for each connected component. The same relative signs are valid if a whole component is flipped.
- **CONFLICT**. The half-twist closes with an eight-link witness loop. Each adjacent axis agrees locally after an appropriate sign choice. Going all the way around reverses the starting arrow. Inspect the links around the loop. Repair a mistaken link or keep separate normals across the seam if the seam is intentional. In this example every spanning tree is orientable because it omitted the edge that closes the loop.
- **REVIEW**. A crease or near-perpendicular pair cannot be assigned a strict agreement sign throughout the supplied error box. Check whether it should be a neighbor pair, or obtain a more reliable normal estimate. When an alternate trusted path fixes a required sign, the report gives that sign.
- **NO_NEIGHBORS**. Supply a neighbor list or a radius that connects actual samples.

The examples are synthetic. The cylinder normals point radially outward before flips are added. The half-twist normals are those along a Möbius band centerline, rounded to six decimal places before testing. Both have a declared error of 0.02 in each normal component. The crease demonstrates a near-perpendicular pair with measured dot product 0.01 whose attainable interval spans both signs.

## Use with your scan

1. Export a CSV with header `id,x,y,z,nx,ny,nz,error`. Give every sample a unique ID. The first three numeric fields are positions. The next three give a representative of the unoriented normal. Unit length is optional. Set `error` to a justified absolute bound for each component after choosing that representative. Zero means the input coordinates are treated as exact.
2. Use `--edges neighbors.csv` with header `a,b` for sample IDs linked by known scan or mesh geometry. Or use `--radius r` to select all pairs whose measured positions are at most `r` apart. Use the same units as the positions. Thin walls and nearby separate parts can make radius-only adjacency misleading.
3. Run the check and use the sample IDs in the report to locate any issue. `--json` includes exact rational bounds and per-sample flips or the conflict certificate. `--write-oriented chosen.csv` creates an output CSV only on a certified result. It preserves the input coordinate columns, writes the oriented normal, and adds `applied_sign` and `component_root`. It refuses to overwrite a file. A sample with no links has no certified relative sign.
4. Treat an imported normal axis as a line. A certified sign assignment makes the selected dot products positive within the supplied bounds. World-space outward direction, mesh quality and position uncertainty require separate evidence. Error bounds must be supplied by the operator, and the prototype has not been validated on measured scans.

The exit code is 0 for CERTIFIED, 1 for CONFLICT, 2 for REVIEW or NO_NEIGHBORS, and 3 for invalid input or an output error. Finite decimal input is evaluated as exact fractions. This is a mesh-preparation check for an explicitly chosen neighbor graph.

## Why the certificates work

If the chosen sign of sample `i` is `s_i` and the measured pair has positive dot product, the signs must agree. If the dot product is negative, they must differ. For an edge between two distinct samples with independent component boxes, the minimum and maximum dot products are exact. Compute the four products at the ends of the two intervals in each coordinate, then sum the three coordinate minima and the three maxima. The extremes are attained, and the range is the full closed interval by continuity. An interval strictly on one side of zero pins that edge`s sign for every allowed reading. An interval containing zero has an allowed reading at which neither sign makes that edge`s dot product strictly positive.

The tool propagates signs across firm edges, then checks every link. On a conflicting loop, multiplying the required sign products gives minus one. The sample signs would appear twice in this product and would give plus one, so the witness is valid for all allowed readings. If every edge has a firm sign and there is no conflict, propagation yields a fixed sign assignment valid throughout the bounds. A permanently orthogonal edge gives a direct conflict. An unresolved interval gives a review result if the firm links have no conflict.

The connection to the Manin project is the two-sheeted orientation graph. Give each sample two vertices, its two possible signs, and connect their lifts exactly when the selected local directions have positive dot product. The involution swaps each sample's signs. When all selected pairs have nonzero dot product, a globally consistent sign choice is equivalent to an equivariant map from this graph to the two-point sphere. It is precisely the index-zero decision for the resulting free graph. For exact readings the lifted edges form the right-angle chord neighborhood graph on signed unit normals restricted to the supplied sample links. Positive dot product is equivalent to strict chord distance less than the square root of two. The sign propagation here is classical signed-graph balance. [Manin project and the first Whitehead obstruction](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/FirstUnstableTrichotomy.md) · [Harary, signed-graph balance](https://doi.org/10.1307/mmj/1028989917) · [Hoppe et al., orienting normals in surface reconstruction](https://www.cs.jhu.edu/~misha/Fall05/Papers/hoppe92.pdf)

## Reproduce the tests

```powershell
python -B -m unittest -v
```

The suite checks exact interval endpoints against independent corner enumeration, sign choices against exhaustive search on 120 seeded small graphs, gauge invariance, radius neighbor selection against a quadratic oracle, completed export, and all 4,900 links in a 2,500-sample synthetic grid. The half-twist test removes each edge in turn to confirm that the whole-loop check exposes the conflict that a tree would miss.
