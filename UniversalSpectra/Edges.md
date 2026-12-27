# Full second-order arithmetic in the exposed edges of one convex body

For a compact convex set $K$, form a simple graph on its extreme points. Two distinct points are adjacent exactly when their segment is the **whole** maximizing set of some linear functional. Call this the exposed-edge graph. Belonging to a common proper face does not suffice.

**Theorem 1.** There is a computably compact convex body in $[0,1]^5$ whose exposed-edge graph has first-order theory computably many-one equivalent to full second-order arithmetic truth. Adjacency alone interprets the standard natural numbers with addition and multiplication, all subsets of the natural numbers and membership. No parameters are needed.

More generally, given any effective $F_\sigma$ simple graph on Cantor space of minimum degree at least two, we can construct a computably compact five-dimensional body whose exposed-edge graph recovers it after two rounds of deleting vertices of degree less than two. The recovered copy has its original topology and every vertex is exposed. Dropping effectivity gives the analogous realization for arbitrary $F_\sigma$ graphs.

Moreover the **same body** witnessing the arithmetic statement can simultaneously contain every $F_\sigma$ graph on Cantor space, even with arbitrary real parameters, as a compact induced copy on exposed points. Every analytic graph on Cantor space can be read on such a compact vertex set by one fixed first-order formula.

**Theorem 2.** For every odd $g\ge3$ one finite undirected side-information graph has this arithmetic interpretation, truth equivalence and both universality properties on the exposed-edge graph of its five-dimensional sum-optimal face in closed vector-linear index coding. This works simultaneously in every characteristic except two. The unknown-pair graph has maximum degree three and girth $g$. The sum optimum is a known integer.

Unlike [selecting witnesses by a rate](../ExtremalCrossings/Witnesses.md), no receiver, rate, or coordinate predicate is supplied. We first prove the convex result independently.

## 1. Deleting prescribed chords

Let $u$ run over the entire unit circle. Put $D(u)=(u_1^2-u_2^2,2u_1u_2)$ and $v(u)=(u,D(u),0)$. Embed Cantor space on an arc by the usual ternary embedding followed by the rational parametrization of the circle on $[0,1]$. Extend the graph by declaring no other pairs adjacent. This remains effective $F_\sigma$ on the circle squared, since the image of each effectively closed piece of the Cantor square is effectively compact.

Write the ordered distinct nonedges as $\bigcap_{i\ge1}O_i$ with $O_i$ decreasing effectively open symmetric sets excluding the diagonal. At each level $i$ cover $O_i$ by rational product balls of radius $\rho\le1$ centered at circle pairs with their **closed triple-radius** product balls inside $O_i$. Here use the maximum of the two chordal distances. Such balls can be enumerated uniformly by compactness, using rational circle points from rotated rational parametrizations. In particular strict inclusion of the compact enlarged ball in the open set is semidecidable by finite covers. Use one dovetailed enumeration of these patches at all levels, with repetitions, emitting finitely many patches per stage.

For a patch at stage $s$ and level $i$, choose a positive rational
$$
 \epsilon\le\min(2^{-s},1/(8i),\rho^4/1024).
$$
Use a finite product net of rational points with mesh less than $\epsilon^2$, retaining centers $(u,w)$ within $2\rho$ of the patch center. Every pair in the patch has a retained approximation within $\epsilon^2$. Each retained pair has distance at least $\rho$ from the complement of $O_i$, so $\|u-w\|\ge\rho$.

Identify unit vectors with complex numbers for multiplication. At every retained pair put a solid Euclidean ball of radius $\epsilon^2$ about
$$
 c=\tfrac12(v(u)+v(w))+(0_{\mathbb R^2},-\epsilon\,uw,\epsilon/i).
$$
Take the convex hull of the curve and all these balls. Include all curve chords in the generating set without changing its convex hull. The enlarged generator is compact since balls at stage $s$ are within $3\cdot2^{-s}$ of the chord set. It is computably compact by truncation with this tail bound and finite nets on the retained balls and chords. Taking convex hulls does not increase Hausdorff error. The body is full dimensional since balls occur, and can be rationally rescaled into the unit cube.

## 2. Exact adjacency and intrinsic recognition

Every curve point $v(a)$ is exposed by the functional $a\cdot u$ on the first two coordinates. Indeed on a candidate midpoint its deficit from one is
$$
 (\|u-a\|^2+\|w-a\|^2)/4\ge\|u-w\|^2/8\ge\rho^2/8 ,
$$
which dominates the radius. Every extreme point off the curve is on a generating ball, by finite convex combination and compactness of the enlarged generator. A point on a solid ball has at most one outward supporting normal ray for the entire body. It therefore belongs to at most one exposed edge.

For distinct $a,b$ the affine functional on the first four coordinates with curve restriction
$$
 P(t)=-(1-a\cdot t)(1-b\cdot t)
$$
has second-harmonic coefficient $-ab/2$ in complex vector notation, by the double-angle identity. Any nonconstant affine functional on those coordinates supporting the curve at both points is, after subtracting the maximum, a positive multiple of $P$. Indeed its restriction is a trigonometric polynomial of degree at most two. Both zeros are double at least, and multiplication by the square of the complex variable gives an ordinary polynomial of degree at most four, fixing it up to scale. The five Fourier coefficients determine the affine functional. A functional constant on the curve cannot expose just the chord.

Thus the only possible exposing tests after normalization are $P-Mz$ with $z$ the last coordinate. On the center of a candidate ball the value is
$$
 \tfrac12(P(u)+P(w))+\tfrac{\epsilon}{2}\langle ab,uw\rangle-M\epsilon/i .
$$

If $(a,b)$ is a nonedge, for every $i$ use a patch containing the pair. At its approximating center the first term is at least $-\epsilon^4$ since $1-a\cdot u=\|a-u\|^2/2$ and similarly at $b$. The inner product is at least $1-2\epsilon^2$ by the triangle inequality for complex multiplication. For any fixed $M$ this gives a positive value for sufficiently large $i$. The chord cannot be exposed.

If $(a,b)$ is an edge, choose $j$ with $(a,b)\notin O_j$. For $i\ge j$ the candidate pair is at least $\rho$ away from both orderings. At least one of $u,w$ has distance at least $\rho/2$ from **both** $a,b$. Otherwise their nearby endpoints must be distinct since $\|u-w\|\ge\rho$, contradicting separation from the two orderings. Thus the first term is at most $-\rho^4/128$. The outward perturbation adds at most $\epsilon/2$, and the ball radius contributes at most $3\epsilon^2$ to $P$ by its coefficient norm. All balls lie strictly in $z>0$, so any $M\ge0$ works for these levels. For $i<j$ we have $z\ge\epsilon/(2i)$ throughout the ball and $P\le\epsilon/2+3\epsilon^2$. Taking $M=4j$ covers these as well. Exactly the required chord is exposed.

Delete vertices of degree less than two, then repeat once on the induced graph. The first deletion removes all off-curve points. The second removes all remaining curve points outside the prescribed copy, which now have no neighbors. All prescribed vertices survive both rounds by the minimum degree hypothesis. These two tests are first-order. The same reasoning permits unused isolated addresses in the Cantor space.

## 3. Arithmetic and transfer

Build a bipartite incidence graph. Use one vertex per natural number and one per subset of the naturals, joining them by membership. For each true addition or multiplication triple add a vertex of the appropriate operation sort. Connect it to its three number entries by paths of length two with fresh middle vertices sorted by argument position. Repetitions of entries use distinct middle vertices. The number and operation vertices form one side and the remaining vertices the other.

Assign distinct integers from 2 through 8 to the seven sorts (number, set, two operations and three positions). Attach that many private triangles to each vertex, using two new vertices for each triangle. The old graph was triangle-free, so counting incident triangles recovers the sorts exactly. Each private vertex belongs to just one triangle. Every used vertex has degree at least two.

This graph is effective $F_\sigma$ on Cantor addresses, with unused points isolated in the graph. Use disjoint clopen tags for sorts and private copies. Code countable sorts by computably listed distinct eventually zero sequences and subsets by unrestricted binary sequences. Countable incidence edges are computable unions of closed singletons. Membership at a fixed number uses one clopen bit test on the set side, and private-copy edges on the set sort are tagged diagonals. Include the reverse ordered pairs. This verifies the required complexity without access to arithmetic truth.

Before applying the construction add a disjoint component on addresses $(T,x)$, a pair of binary sequences coded by interleaving on a fresh clopen tag. The bits of $T$ specify a list of sets of pairs of equal-length finite strings. Join $(T,x)$ to $(T',y)$ if $T=T'$, $x\ne y$, and in some list entry all pairs of corresponding prefixes of $x,y$ are present, in one consistent order or its reverse. This is effective $F_\sigma$ by separating unequal inputs at a finite prefix. Every closed subset of the Cantor square is the path set of its tree of prefixes. Thus the slices of this single graph contain all the required induced copies. For each vertex attach a private complete graph on nine vertices containing that vertex, using eight extra tagged copies of the addresses. Every vertex here lies in at least 28 triangles, so this entire component survives deletion and cannot interfere with the seven sorts.

After the two deletions read membership directly and read operation triples through the position vertices. This is a parameter-free interpretation of the full standard structure. Translation of sentences gives the lower bound. Conversely real vectors have Cauchy names coded by sets of naturals. Membership in our computably compact body is arithmetical on those names by rational Hausdorff approximations. Extremality is defined by absence of a nontrivial midpoint representation. Exposed adjacency quantifies over a linear functional and all body points, requiring the maximizers to be exactly the given segment. These are second-order arithmetic formulas, giving the reverse reduction.

For the analytic assertion use the interpreted set sort itself. Its vertices, before and after embedding, are a homeomorphic copy of Cantor space. Every analytic subset of the Cantor square is the projection of a closed subset of its product with Baire space. Code the tree of that closed set by a binary sequence $T$. On set vertices coding $(T,x)$ and $(T',y)$ by interleaving, test equality of the codes $T,T'$, inequality of $x,y$, and existence of a function from naturals to naturals whose prefixes together with those of $x,y$ all belong to the tree. A function is coded by its graph via arithmetic pairing, and finite string coding is arithmetical. Thus the test translates to one graph formula independent of $T$. For each chosen analytic simple graph, fix its tree code on the compact slice. This last assertion uses a definable relation, whereas the preceding $F_\sigma$ assertion uses adjacency itself.

**A simultaneous circuit interpretation.** We can additionally require a single compact Cantor set of vertices, definable without parameters, carrying all three reducibilities of [the exact-pair theorem](Intervals.md) by fixed existential tests in the recovered graph. Use length-lexicographic order to identify languages with binary sequences. For each version, reducibility is effective $F_\sigma$ on pairs of languages. At each fixed budget and length there are just finitely many circuits. Whether some one computes the first language from the second on this length is a clopen test by the finite wire bound. Intersect over lengths and take the union over budgets.

Specifically, before the convex construction add a separate component with a main copy of the languages and three output copies. Connect main $x$ to output $y$ of sort $i$ for the $i$-th reducibility $x\le_i y$. For each $y$ and each $i$ connect its main and corresponding output vertices by a three-edge path with fresh internal vertices of two distinct intermediate sorts, one next to the main vertex and one next to the output. This core is bipartite. Give the main, three output and two intermediate sorts respectively 9 through 14 private triangles as above. No earlier vertex has one of those counts. The three-edge paths with prescribed intermediate sorts identify the correct copies, and all additional relations are tagged diagonals. Thus one recovers each test by existentially identifying the output copy and checking adjacency. Here the sorts are defined first by triangle counts. Quotienting by mutual reduction interprets the three orders. In particular the different behaviors of countably generated common lower cones in the companion proof occur within these interpretations. Countable generation itself is not asserted to be first-order.

Apply [the unweighted realization theorem](../UnweightedRankUniversality/Proof.md), Theorem 1, to this body. Its entire sum-optimal face is affinely isomorphic to the body. Such an isomorphism preserves exposed edges in both directions by extension of affine functionals from the affine span. This proves Theorem 2, including the upper bound by graph isomorphism. The statement concerns closures and does not imply finite block attainment.

**Eight nested observations on five subspaces.** Apply the [flag theorem](Arrangements.md) with $d=5$ to the same body. Over **every** field, the face $g-l=1$ in the normalized region $v=1$ of these eight fixed term dimensions is affinely isomorphic to this body. Thus all the assertions about adjacency, topology and arithmetic hold there as well. With four subspaces a compact normalized region is polyhedral by the finite generation theorem cited there, so this variable threshold is sharp.

The convex construction and interpretation are informal proofs. The two applications depend on the indicated realization results.
