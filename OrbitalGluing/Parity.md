# A parity obstruction invisible on every proper bag

Use the parity construction underlying the [four-orbit example](../RigidOrbitalDiagrams/Cyclic.md), a variant of the [Cai–Fürer–Immerman construction](https://doi.org/10.1007/BF01305232). Take $t\ge4$ named colors. In color $i$ use all even binary vectors indexed by the other $t-1$ colors. Different colors $i,j$ are adjacent exactly when

$$
x_j+y_i=c_{ij}
$$

for one bit on each unordered color pair. Each coordinate partition is recovered by equality of neighborhoods into the corresponding color. Thus every isomorphism translates the binary coordinates, with even total flip at each color. The parity of the sum of all parameters is invariant. Compare two arrays differing on a single pair.

Both exact groups are the same elementary abelian group of flips agreeing on opposite ends of each color pair, with even incidence at every color. The action on each color is regular after projection. Every even local flip can be extended using triangles.

On a proper subset $S$ of colors, a local isomorphism by translations always exists. Flip one endpoint of every changed internal pair and correct local parities with a coordinate outside $S$. Moreover any two such choices differ on $S$ by the restriction of a full automorphism. Indeed their difference is an even flip at each color of $S$ agreeing across every internal pair. Copy all boundary flips to the opposite ends. The outside parity demands have even total by summing parity on $S$. Pair the outside vertices with odd demand and flip their joining edges, possible since the outside graph of color pairs is complete.

For any bag size $b<t$, choose these maps independently on every bag. On overlaps the ratios are restrictions of the full group by the preceding extension argument. They therefore define consistent images of all shared tuple labels. The maps are translations on each color and so commute with the common group, preserving the relative base condition and all recorded extension relations. The diagrams are isomorphic despite opposite parity. In particular the cohomology bound cannot be one for this comparison.
