# Short witnesses in cut components

**Theorem.** Suppose the two color fibers of a Boolean cube both satisfy delta exchange. Two vertices at Hamming distance two in the same even-neighbor component are joined by an even-neighbor path in a face with at most three free coordinates.

An even-neighbor edge between two vertices of one color is a two-step path through a vertex of the other color, along cube edges. Call an edge of the cube a *cut edge* when its endpoints have different colors. Two same-color vertices are in the same even-neighbor component exactly when they can be joined by a cut-edge path. To see the reverse implication, pair consecutive steps of a simple cut-edge path. Each pair gives an even-neighbor edge.

Normalize the two distance-two endpoints to \(\varnothing\) and \(ab\), using a set of flipped coordinates to denote each vertex. Call their common color red. If either \(a\) or \(b\) is blue, the endpoints have a cut-edge path in their two-dimensional face. Otherwise the entire square is red. In a face with one extra coordinate \(d\), a simple cut-edge path between the endpoints must start and finish in direction \(d\). It must stay in the opposite square between these two steps, because each of the two other vertices of the original square has cut degree at most one in the face. Consequently there is such a path if and only if \(d\) and \(abd\) are blue and at least one of \(ad,bd\) is red.

## Moving both endpoints together

Suppose the square is red and each endpoint is incident to a cut edge. Then the two endpoints have the same set of outgoing cut directions. To prove this, take any cut direction \(d\) from \(\varnothing\) and any cut direction \(e\) from \(ab\). Both lie outside \(\{a,b\}\). The only case to check is \(d\ne e\). Apply blue exchange from \(abe\) towards \(d\) in direction \(e\). The candidates after one or two flips are \(ab,b,a,abd\). The first three are red, so \(abd\) is blue. Reversing the two endpoints gives the reverse inclusion of their cut directions.

Now suppose there is no short witness for the original pair, and choose an outgoing cut direction \(d\). Both translated endpoints \(d,abd\) are blue. The short-witness criterion forces \(ad,bd\) to be blue as well. We show that the translated pair has no short witness. Its own square is blue. The helper \(d\) leads back to the entirely red square and offers no cut path. A different helper \(e\) could work only if \(de,abde\) were red and at least one of \(ade,bde\) were blue. Apply red exchange from \(a\) towards \(abde\) in direction \(d\). Its candidates are \(ad,abd,ade\). The first two are blue, so \(ade\) is red. Exchange from \(b\) towards \(abde\) in direction \(d\) likewise forces \(bde\) red. Thus this helper is impossible as well. Both translated endpoints retain a cut edge back to their original endpoints.

The argument applies with red and blue interchanged and with any common basepoint. Therefore a same-color distance-two pair with no short witness and with incident cut edges can be moved together in any cut direction from either endpoint. It remains a pair with those properties. Neither of the two coordinates on which the endpoints differ is an outgoing cut direction, since their square is monochromatic throughout.

## Applying the invariant to a path

Suppose two distinct same-color endpoints at distance two have no short witness. If there were a cut-edge path from the first endpoint to the second, both endpoints would have incident cut edges. Along the path, move the other endpoint by the same sequence of coordinate flips. The preceding argument applies at every step, and the difference set \(\{a,b\}\) stays fixed. Neither \(a\) nor \(b\) can occur along the path. This is impossible for a path whose endpoints differ on exactly those two coordinates. The theorem follows.

In particular, two successive short-witness moves that share exactly one changed coordinate can be replaced by one short-witness move. Their endpoints have Hamming distance two and the concatenated witness paths put them in the same component. Two successive moves on identical coordinate pairs return to the starting point and can be deleted.
