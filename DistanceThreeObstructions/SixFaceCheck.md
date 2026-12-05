# Four-coordinate localization under distance-three exchange

**Theorem.** Suppose both color fibers satisfy delta exchange through Hamming distance three. If every even-neighbor component in every four-dimensional coordinate face satisfies even exchange, then every even-neighbor component in the whole cube satisfies even exchange. In addition, every distance-two pair in a global component is joined by an even-neighbor path in a coordinate face of dimension at most three.

The proof below uses an exhaustive computation through dimension six and a shortest-path argument. The computation also checks separately the weaker premise that every four-face has the stated path property. Through dimension six that weaker premise implies the global path property. It does not imply global even exchange, already in dimension four.

## Exhaustive counts

An even-neighbor component is the set of vertices of one color in a connected component of the subgraph of the cube consisting of edges between opposite colors. Every path there alternates color and parity, and every two consecutive steps of a simple path give an even-neighbor edge.

The checker searches the cut graph for every component, tests every even exchange within each color part, and checks all distance-two same-color component pairs for short witnesses. An alternating path of two steps exists if either base-square intermediate vertex has the opposite color. Otherwise the base square is monochromatic. A short witness in a three-face then exists exactly when its two translated endpoints have the opposite color and at least one of the two translated intermediate vertices has the original color. A simple alternating path must leave and reenter the base square in the extra direction, as the base square has no cut edges and its other vertices have degree at most one in the cut graph of that face.

All counts require exchange through distance three in both color fibers. The column for four-faces tests induced components within those faces. In dimension four the sole four-face is the whole cube.

| Dimension | Allowed four-faces | Tables checked | Global even exchange | Global short witnesses |
| ---: | --- | ---: | --- | --- |
| 4 | Both properties fail in the sole face | 288 | All fail | All fail |
| 4 | Short witnesses only | 256 | All fail | All pass |
| 4 | Even exchange and short witnesses | 1,272 | All pass | All pass |
| 5 | All have short witnesses, some fail even exchange | 100,000 | All fail | All pass |
| 5 | All have even exchange | 73,608 | All pass | All pass |
| 6 | All have short witnesses, some fail even exchange | 534,277 | All fail | All pass |
| 6 | All have even exchange | 141,560 | All pass | All pass |

No four-dimensional table had even exchange and failed the short-witness property. Of the 1,272 tables in the even class, 1,256 have ordinary exchange through distance four. The other 16 have a minority fiber consisting of two antipodal vertices. The checker tests the latter shape directly.

The dimension-four loop tests all 65,536 truth tables. A distance-three test suffices to establish exchange through three, since the target vertex itself supplies the required flip at distances one and two. The dimension-five loop pairs every eligible ordered pair of four-dimensional facets and intersects the properties among all facets. In dimension six the checker does the same with five-dimensional facets up to a normalization. Use output complementation to make the one fiber have size at most 32. If needed, swap the two five-dimensional facets in the split coordinate to make the lower weight at most the upper weight. Apply input coordinate permutations and flips within the lower facet to reach its chosen representative, applying the same transformation to the upper facet. The checker tries every eligible upper facet. All the properties are invariant under these transformations. The dimension-six counts are normalized search records with 338 low-facet orbits before weight filtering. The dimension-four and dimension-five counts are labeled.

Build with a C++20 compiler and run the checker. It exits unsuccessfully if the expected census or outcome counts differ. [Standalone verifier](SixFaceSource.md)

```powershell
g++ -std=c++20 -O3 -Wall -Wextra -Wpedantic FourFaceLocalization.cpp -o FourFaceLocalization.exe
.\FourFaceLocalization.exe
```

## Extension to arbitrary dimension

Restricting to a coordinate face preserves exchange through distance three. It also preserves the premise about the four-faces, since each four-face of a face is a four-face of the original cube. The dimension-six results therefore apply to every face of dimension at most six. For dimensions below four, padding with unused coordinates preserves exchange through distance three. The padded four-faces contain no cut edges in the unused directions, and all their components come from cubes of dimension at most three. Any distinct vertices in a same-color component on at most three axes differ in exactly two coordinates, so the target itself supplies the even exchange. The entire face serves as the bridge.

Join two vertices by a short move if their distance is two and they have an even-neighbor path in a face on at most three coordinates. These moves generate the same components as even-neighbor edges. Two successive short moves have witnesses in a face on at most six coordinates. If the two changed pairs overlap, their composition is either the identity or another short move by the bridge check in that face. If they are disjoint, the even exchange check in that face allows any selected coordinate among the four to be placed in the first of two replacement moves. Both replacement pairs have distance two, so the short-witness check in the same face provides both moves.

Take a shortest short-move walk in a component. Successive changed pairs are disjoint, since otherwise the walk could be shortened. If a coordinate occurs twice, slide the later occurrence left through intervening pairs by the disjoint replacement rule. Every replacement preserves length, so the path remains shortest. When the occurrences become adjacent, the overlap rule shortens the path, a contradiction. Thus each coordinate is changed at most once. Slide any desired differing coordinate to the first step to obtain even exchange. If the endpoints differ in exactly two coordinates, the shortest walk consists of one short move, which proves the global short-witness property.

The argument uses both local conclusions. The census under the bridge-only premise does not by itself prove a bridge-only theorem in dimensions above six.

## A bridge-only example

Number the bits as \(1,2,4,8\) and color the masks \(1,2,4,7,8\) blue. All other masks are red. The blue fiber lies in one parity, so a blue pair at distance at most three has distance zero or two. For red exchange, if the required single flip is blue, the target is at distance at least two and any allowable second flip is red because it changes parity from that blue vertex. Thus both colors satisfy exchange through distance three.

The blue vertices \(7,1,8\) form an even-neighbor path, but \(7\) and \(8\) differ in all four coordinates and none of the candidates \(7\mathbin{\triangle}\{8,j\}\), with \(j\in\{1,2,4\}\), is blue. This proves failure of even exchange. Every blue distance-two pair has a direct witness because its intermediate vertices are even and red. Odd red vertices have no cut edge. The only even red pairs for which both intermediate vertices are red arise from the three pairs of omitted odd vertices \(11,13,14\). In each case the extra coordinate \(8\) gives a short witness. It shifts the even endpoints to two blue vertices in \(\{1,2,4,7\}\), and shifts both odd intermediates to red even vertices. Thus this coloring has the short-witness property despite its even-exchange failure.
