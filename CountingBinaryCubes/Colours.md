# Counting quadratic bases by parity constraints

For a graph $H$, include the empty set among its cliques. Write $b(C)$ for the binary vector with coordinates $1_{A\subseteq C}$ indexed by cliques $A$ of size at most two. A quadratic basis is a set of cliques whose vectors form a basis of this coordinate space. We prescribe the sum of the basis vectors, equivalently all moments up to degree two, including the constant.

**Lemma.** Let $G_0$ be a simple bipartite graph with a finite list of allowed colours for each edge. A colouring assigns one allowed colour or a blank to each edge. Prescribe, for each vertex and colour, the parity of the number of incident edges of that colour. Given one satisfying colouring, one can construct in polynomial time a graph $H$ of clique number at most three and a reference quadratic basis. Its quadratic bases with the reference sum correspond bijectively to satisfying colourings.

First realize edge lists by vertex palettes. If vertex palettes are given already, use the original graph as $B$ and take the intersection of endpoint palettes as the list. Otherwise replace each edge by a path of length three, preserving bipartiteness. Its two new internal vertices have the original edge list as their palettes, while old vertices allow every colour. Require even parity for every allowed colour at each internal vertex. Its two edges must agree, including the blank option. The resulting graph $B$ with vertex palettes therefore has exactly the same solutions by unique extension.

## Realizing the colouring as a basis

Take $B$ and add an independent set of colour vertices, one per colour. Join each colour to all vertices of $B$ where it is allowed. Call these edges cross edges. For each cross edge $ij$, attach a fresh vertex $z$ adjacent only to $i,j$.

At every vertex $i$ of $B$ and at every colour vertex, attach a triangle $i,w_i,y_i$ with two fresh vertices. Add one more disjoint triangle. All fresh vertices have only the indicated neighbours. This completes $H$. Its only triangles besides the attachments and the disjoint triangle consist of a base edge and one allowed colour. In particular there is no four-clique.

Choose a reference colouring. Take the following cliques and prescribe the sum of their vectors.

1. On the disjoint triangle take all seven nonempty cliques.
2. At each triangle $i,w_i,y_i$ take all six cliques meeting $\{w_i,y_i\}$.
3. For each cross edge take $\{z\},\{z,i\},\{z,j\},\{z,i,j\}$.
4. For each edge of $B$ take the edge itself if blank and its triangle with its colour otherwise.

These columns are a basis. To see this, project each of the first three types onto all singleton and pair rows involving its own fresh vertices. The resulting groups have respectively seven, six and four columns on six, five and three rows. In each group the proper subcliques meeting the fresh vertices give a triangular square matrix with unit diagonal. All columns of the group sum to zero on the indicated rows by parity. Thus the only nontrivial dependence in projection is the sum of the whole group.

In the full space each group sum is the unit vector at the constant, at singleton $i$, or at cross edge $ij$, respectively. Indeed all eight subcliques of a triangle sum to zero in degree two. The omitted subcliques are the subsets of the old part of that triangle, whose sum isolates its coordinate. After eliminating the fresh rows we therefore have one unit column per constant, old singleton and cross edge. The last group supplies the remaining base edge coordinates by an identity matrix. This proves the basis assertion.

For any basis with the same sum, the fresh rows force each of the first three types of groups to be all present or all absent, since their reference sum vanishes there. Absence would leave the fresh rows uncovered, so all are present. Subtract their contribution. Each base edge coordinate demands an odd number of selections among that edge and its colour triangles. There are exactly as many slots left as base edges. Thus every edge receives exactly one selection, with no slots left for any other cliques. The residual cross-edge moments are exactly the required colour parities. Conversely those parities guarantee the same sum. Indeed base singleton moments equal the corresponding degrees modulo two. At any colour vertex, summing its residual cross-edge moments over the left part of $B$ counts every selected triangle of that colour once, giving its singleton moment. The constant is fixed by cardinality. This proves the bijection.
