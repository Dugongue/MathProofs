# A face-minimal bridge failure on seven coordinates

A Boolean coloring can satisfy ordinary delta exchange through Hamming distance three in both fibers and satisfy the three-face bridge property on every proper coordinate face, while failing that bridge property on the full cube. The example below has 16 red vertices. Its blue fiber satisfies ordinary delta exchange at every distance.

The bridge property says that two vertices of the same even-neighbor component at Hamming distance two can be connected by even-neighbor moves in a coordinate face with at most three free axes. An even-neighbor move exchanges two coordinates between vertices of one color using an intermediate vertex of the other color. It is equivalent to two consecutive cut edges. Thus reachability within one parity and color can be studied using the ordinary cube graph of cut edges. [Even-neighbor definition](https://arxiv.org/pdf/1602.03124#page=5)

## The coloring

Write a vertex as $(h,\ell)$, with high word $h$ of length three and low word $\ell$ of length four. Integers encode words in binary and the low word occupies the four least significant bits. Let $p=4$ and $q=11$, two antipodal odd low words. Color a vertex red if one of the following holds.

1. The high word has even weight and $\ell\in\{p,q\}$.
2. The high word is $7$ and the low word has even weight.

The resulting red support is
\[
\{4,11,52,59,84,91,100,107,112,115,117,118,121,122,124,127\}.
\]
All red vertices have odd parity. Red exchange through distance three follows since distinct red endpoints within this distance differ by two coordinates, so the two-flip exchange can reach the target itself. For blue exchange, if the first prescribed flip is red and the target is blue, the target differs in at least one further coordinate. Any such additional flip from the red vertex returns to even parity and therefore to blue. 

Define the phase of a vertex as the xor of its parity with its color label, with red labeled $0$ and blue labeled $1$. A cube edge is cut exactly when its endpoints have equal phase. Phase one consists of all even blue vertices together with the red support. The other phase consists of isolated odd blue vertices. In particular, all two-flip pairs of red vertices have a direct bridge through an even blue vertex. Only even blue pairs can fail.

## The failed bridge

The even blue vertices $0,3$ differ in two low axes. They are connected by the following cut path, with intermediate red vertices at alternating positions.

\[
0,\ 4,\ 20,\ 52,\ 53,\ 117,\ 119,\ 115,\ 123,\ 107,\ 75,\ 11,\ 3.
\]

The sole red neighbor of $0$ is $4$, and the sole red neighbor of $3$ is $11$. Their two-dimensional face has no red vertex. In a three-dimensional face with one additional axis, the cut path must leave each endpoint in that additional direction. The two red neighbors use different axes, so no such path exists.

## Every proper coordinate face satisfies the bridge

Restrict the coloring and its cube graph to the chosen face before taking connected components. In the restricted cut graph, a red vertex remains incident to all its in-face single-flip even neighbors. Red vertices lie in two columns of type A, with low word fixed to $p$ or $q$, or in type B, with high word fixed to $7$. Distinct type A columns have no direct two-flip edge since their low words differ in all four coordinates. The only possible passage between them goes through type B. A type A vertex can reach a type B vertex by a two-flip edge precisely when its high word has weight two and the low words differ by one axis.

It remains to check an even blue pair $x,y$ at distance two in a single cut component. The free axes of the face include the two axes on which they differ.

- If the pair differs in one high axis and one low axis, write $x=(h,\ell)$ with even high and low weights and $y=(h',\ell')$ with odd high and low weights. If $h'=7$, the common neighbor $(7,\ell)$ is red. If $\ell'\in\{p,q\}$, the common neighbor $(h,\ell')$ is red. Otherwise $y$ has no red neighbor and cannot belong to a nontrivial cut component.
- If both differences are high, the pair has a common low word. When the high words have even weight, an allowed low flip to either $p$ or $q$ supplies the same helper axis at both endpoints and gives a three-face bridge. If neither such low flip is allowed, both endpoints need the common red neighbor with high word $7$ in order to be connected. When the high words have odd weight and the low word is $p$ or $q$, either intermediate even high word gives a common red neighbor. If the low word differs from both $p$ and $q$, at least one endpoint has no red neighbor because at most one of their high words is $7$.
- If both differences are low and the common high word is $7$, either low intermediate of even low weight is red. If the high word has weight one, an even blue vertex can be nonisolated only at low word $p$ or $q$. Those two words are at distance four. If the common high word has weight two and the face contains high word $7$, the high axis to $7$ gives the same helper at both endpoints. If the face excludes high word $7$, the only possible red neighbors lie in type A. The pair either reaches a common red vertex in the same column or cannot be connected across columns.
- Finally, if both differences are low and the common high word is $0$, the endpoints only have type A red neighbors. If they use different columns, connectivity requires the face to contain both $p$ and $q$, so it frees all four low axes. Connectivity between columns also requires high word $7$, so the face frees all three high axes. Such a face is the full cube.

At high word $0$, every even low word lies at distance one from exactly one of $p,q$. The two groups have four vertices each. A pair across the groups differs in two axes exactly when its two single-flip directions off $p,q$ are distinct, giving $4\cdot 3=12$ pairs. All of them are connected in the full cube because each type A column is connected across the even high words, both columns meet type B by even-neighbor moves, and the type B even half-cube is connected. None has a short witness because its endpoints have different sole cut directions.

## Four-face even exchange and exact checks

A four-face can fail even exchange in red only for connected antipodal endpoints of different types. Two type A endpoints in different columns can be antipodal only if all four free axes are low, and in that face the columns are disconnected. Pairs in one column or both of type B have the usual two-flip exchanges.

- If a connected antipodal type A–B pair differs on one high and three low axes, the even exchange from type B prescribed in the high axis fails. It would have to reach the sole available type A low word by a single low flip, although the words differ in three low axes. There are $3\cdot 2\cdot 4=24$ such four-faces, choosing the A high word of weight two, its low word, and the three free low axes.
- If the pair differs on three high and one low axis, the even exchange from type A prescribed in the low axis fails. Its next high word would have weight one, where there is no red vertex. There are $2\cdot4=8$ such four-faces, choosing the A low word and the free low axis.

Each counted face has the corresponding antipodal pair connected through the other type A or type B vertices. There is no four-face blue even-exchange failure. The only relevant nontrivial case is an even blue antipodal pair. The starting vertex has a red neighbor along some free axis. That red neighbor has the full in-face star of even blue neighbors, so for any prescribed axis there is a two-flip move via this star using the prescribed axis and another differing axis.

The standalone [Python verifier](BridgeSevenSource.md) checks ordinary exchange and visits every face of dimension at least four. A face of dimension at most three automatically satisfies the bridge property. The even-exchange columns count faces with at least one failed exchange in the indicated fiber.

| Dimension | Coordinate faces | Failed bridge pairs | Red even exchange fails | Blue even exchange fails |
|---:|---:|---:|---:|---:|
| 4 | 280 | 0 | 32 | 0 |
| 5 | 84 | 0 | 39 | 36 |
| 6 | 14 | 0 | 11 | 11 |
| 7 | 1 | 12 | 1 | 1 |

## Face restrictions and projections

The result concerns pinning coordinates and then recomputing reachability. An ambient component can split on a coordinate face. Existentially projecting a color onto fewer coordinates is a different operation. In particular, projection can merge tuples with different labels, while pinning retains all original labels on the face.

Even for paired exchange through distance three, satisfaction of the global bridge property can be lost on a face. Add one coordinate, keep the above phase coloring on the bottom layer, and set the phase to one throughout the top layer. Every phase-zero vertex is still isolated. A square with a unique vertex of its phase can therefore have only an isolated phase-zero minority, which is the square formulation of paired exchange through distance three. Bottom phase-one pairs at distance two can use the top layer as a short witness. Top pairs have direct witnesses, and mixed-layer pairs have direct witnesses using the vertical edge first. The whole extended coloring satisfies the bridge property, while fixing the new coordinate to the bottom recovers the seven-coordinate failure.
