# Reduction for the dimension-eight bridge question

Take a Boolean coloring with ordinary delta exchange through distance three in both fibers. A bridge failure consists of a pair of same-color, distance-two vertices in one cut component that have no cut path in a coordinate face of dimension at most three. A cut edge joins vertices of opposite colors. In a three-face each distance-two pair that is connected has a cut path of length at most four. A middle vertex in the two-face gives a direct path of length two. Otherwise the two endpoints have to leave the two-face in the third direction and come back in that direction.

Define the phase as the xor of the output bit and the parity of the vertex. Cut connectivity is ordinary cube-graph connectivity on each phase class. In the phase formulation, paired distance-three exchange says that any vertex that is the unique point of its phase in a square is isolated in that phase. Indeed a same-phase neighbor in the third direction, together with the opposite corner in the square, gives an exchange failure for that direction. Every distance-three failure has this form.

## Active directions and the opposite phase

For a phase component \(C\) with an edge of direction \(i\), let \(x\in C\) be such that \(x+i\) has the opposite phase. Follow a path from \(x\) to an endpoint of such an edge. The first step where the \(i\)-translate enters the phase of \(C\) forms a square with one opposite-phase corner. That opposite-phase corner is isolated. Two consecutive opposite-phase translates before this transition would be adjacent, so the transition occurs at the first step. In particular \(x+i\) is isolated.

In a face-minimal eight-dimensional obstruction, every path between a failing pair uses every direction. Therefore each vertex in the cube boundary of its phase component is isolated in the opposite phase. If the opposite phase has an edge, both its endpoints have cube distance at least three from the component. For a hypothetical two-edge walk from the component to a nonisolated opposite vertex, the middle vertex would either belong to the component or be an opposite neighbor of it. The first possibility contradicts isolation of the last vertex. The second contradicts isolation of the middle vertex.

## Colorings with independent opposite phase

Normalize the failed pair to even vertices in phase one and assume the phase-zero vertices form an independent set. Fill all phase-zero even vertices with phase one. This gives a coloring in which every red vertex is odd, with red defined as phase one on the odd parity. The failed pair is still connected, and its two odd common neighbors are still phase zero. If it acquired a short bridge, the two translated endpoints in a third direction would already have been phase one since they are odd, and the translated common neighbors would already have been phase one by the independence of the old holes. Thus the failed pair remains bad.

If the filled coloring failed on a proper face, choose a minimal failed face of that coloring. The classification through dimension seven gives dimension four or seven. In dimension four the red fiber has three or four odd points and contains an antipodal pair. No even vertex has its full star in that support, so there were no even holes to restore in the face. In dimension seven the sole class with one-parity support has the 16-point red fiber from the earlier classification. The only even rows with their entire in-face star in that fiber are 116 and 123 in its canonical coordinates. Removing either or both of these phase-one rows gives the previously checked variants with 17 and 18 points, which still fail the bridge. In either dimension the original coloring already had a failed proper face.

Thus a hypothetical eight-dimensional obstruction with independent opposite phase would give a one-parity eight-dimensional obstruction. The separate exhaustive red-center path search excludes that class.

## Core of a shortest bad pair

Choose a failing pair of minimum cut distance \(L\) among both phases and all pairs in the full cube. As every path uses all eight coordinates and the endpoints differ in two, \(L\ge 14\). Normalize this path to start \(0,4\) and finish \(11,3\), with phase one at its endpoints. The four coordinates of the core are the two differences and the two endpoint directions.

In the core four-face the odd rows \(1,2,7,8\) are holes. The first two would give direct paths if present. The latter two would give a short bridge using exit 4 or exit 8 if present. The isolation lemma forces all eight even rows of the core into phase one. The odd rows \(13,14\) must also be holes, since either would connect the failing pair within this proper four-face. The only positive odd rows of the core are \(p=4\) and \(q=11\).

For each core coordinate \(i\), let \(u_i=p+i\) and \(v_i=q+i\). The twelve pairs \(u_i,v_j\) with \(i\ne j\) are at distance two. They are connected by the segment from \(p\) to \(q\). A short bridge for any such pair would give a walk from \(0\) to \(3\) of length at most eight. Thus they are failed pairs and their distances are exactly \(L\).

If \(w_t\) is \(t\) steps from \(p\) along the chosen \(p\)-to-\(q\) geodesic, its distance from each \(u_i\) is exactly \(t+1\). It has a path of that length via \(p\). A shorter path followed by the suffix to \(q\) and a step to any \(v_j\) with \(j\ne i\) would give a bad pair at distance less than \(L\). The distance from \(w_t\) to every \(v_i\) is similarly \(L-1-t\). Consequently, the center path uses no other vertex of the core and must leave \(p\) and enter \(q\) in external directions.

No proper face can connect any offmatching pair \(u_i,v_j\) it contains, because the pair is already known to have no short bridge in the whole cube. On every subpath of a shortest witness, endpoints at Hamming distance one cannot be separated by more than one step. Endpoints at Hamming distance two separated by at least six steps would give a shorter bad pair, unless they are the two ends of the entire path.
