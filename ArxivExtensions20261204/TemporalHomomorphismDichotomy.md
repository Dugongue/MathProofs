# Counting temporal homomorphisms from multigraphs with arbitrary temporal orders

**Theorem.** Let \(\mathcal H\) be any recursively enumerable class of finite loopless undirected multigraphs. Permit every partial order on the time classes of each input pattern, including identifications of the times of nonparallel pattern edges. Parameterize exact temporal homomorphism counting by the pattern size. If the number of vertices of degree at least two, counting edge multiplicity, is bounded on \(\mathcal H\), the problem is fixed-parameter tractable. If it is unbounded, counting \(k\)-cliques has a fixed-parameter Turing reduction to this problem. In the reduction the time classes form a chain. The theorem holds for both the weak and strict partial-order conventions. No nonsingleton time class in the reduction contains parallel edges.

There is also a recursively enumerable class of connected simple patterns of unbounded toadwidth for which exact temporal homomorphism counting is fixed-parameter tractable. Thus unbounded toadwidth alone does not imply parameterized intractability unless \(\mathrm{FPT}=\mathrm{W}[1]\).

Madathil, Meeks and Roth obtained a dichotomy for simple pattern graphs equipped with injective total time orders. Their Theorem 1.12 gives a sufficient toadwidth bound and their Conclusion asks whether that width is necessary for arbitrary partially ordered patterns. They leave parallel pattern edges outside the scope of their algorithmic results. Here the upper bound is direct, and the lower bound uses shared timestamps to enforce consistency independently of any permutation of edge colors within a time class. [Madathil, Meeks and Roth, arXiv:2607.08614, Theorems 1.12 and 1.15 and §6](https://arxiv.org/abs/2607.08614).

## Model

A host \(G\) consists of a finite vertex set and events \((\{u,v\},t)\), with \(u\ne v\). There is at most one event for each unordered pair and timestamp. Let \(T\) be the sorted list of timestamps that occur. A pattern is \((H,R,\theta)\), with \(R\) a finite poset and \(\theta:E(H)\twoheadrightarrow R\), distinct on any pair of parallel edges. A homomorphism maps vertices into the host and maps each pattern edge to an event on the images of its endpoints. Edges in the same class have the same timestamp, and if \(r<_R s\), their timestamps are nondecreasing in the weak convention, and strictly increasing in the strict convention. For fixed vertex and class-time assignments the event assignment is unique.

## Upper bound

Put \(B=\{v : \deg_H(v)\ge 2\}\). Enumerate assignments \(g:B\to V(G)\). For a pattern edge \(e\), and a fixed time \(t\), let \(w_e(t)\) be the number of compatible assignments of its endpoints outside \(B\).

- If both endpoints belong to \(B\), this number is the indicator of the relevant event.
- If exactly one belongs to \(B\), it is the degree of that endpoint's image at time \(t\).
- If neither belongs to \(B\), it is twice the number of events at time \(t\).

Every nonisolated vertex outside \(B\) appears in exactly one edge, even when \(H\) has parallel edges. Thus the choices counted by different \(w_e\) multiply. The weights can be read from a polynomial-time host preprocessing. There is also a final factor \(|V(G)|^z\) for the \(z\) isolated pattern vertices, with the usual empty-product convention.

To count the class-time assignments, enumerate all ordered partitions \(D_1,\ldots,D_\ell\) of \(R\) satisfying \(r<_R s\Rightarrow \operatorname{index}(r)\le\operatorname{index}(s)\) in the weak convention, or the same rule with strict inequality in the strict convention. Each such partition specifies the full equality and order pattern of the assigned timestamps. For block \(i\) use the weight
\[
W_i(t)=\prod_{\theta(e)\in D_i}w_e(t).
\]
Sum \(\prod_i W_i(t_i)\) over \(t_1<\cdots<t_\ell\) in \(T\). A prefix-sum dynamic program computes this by setting \(F_1(t)=W_1(t)\) and \(F_i(t)=W_i(t)\sum_{s<t}F_{i-1}(s)\), and summing the last row. The empty ordered partition contributes one. Each homomorphism appears exactly once, since its timestamps determine its unique ordered partition. With \(m=|E(H)|\), the number of partitions is at most \(m^m\) for \(m\ge 1\), by encoding each ordered partition as a function from \(R\) to \([m]\). The counts have polynomial bit length because there are at most \(|V(G)|^{|V(H)|}|T|^{|R|}\) assignments when \(G\) has vertices and timestamps. Cases with zero vertices or timestamps are directly covered by the conventions. Hence the runtime is \(f(|H|)|V(G)|^{|B|}\operatorname{poly}(|G|)\), with size including the representation of timestamps.

## Selecting centers and edge pairs

Suppose \(H\) has \(b\) vertices of degree at least two. For each such vertex \(v\) fix two distinct incident edges \(a_v,b_v\); their other endpoints are allowed to coincide. Independently put vertices in \(U\) with probability \(1/3\). Call \(v\) selected if \(v\in U\) and both other endpoints lie outside \(U\). Its probability of selection is at least \(4/27\), the probability for two different other endpoints. Thus some choice gives at least \(4b/27\) selected centers. Each distinguished edge touches just one selected center, so all the distinguished edges of the selected centers are distinct. For an exact reduction it is enough to enumerate choices of \(U\) in time depending on \(H\).

Given \(k\ge 2\), enumerate \(\mathcal H\) until finding a graph with enough selected centers to label \(k^2\) of them by \((i,j)\in[k]^2\). Such a graph exists by unboundedness and depends only on \(k\). Call its two selected edges in cell \((i,j)\) the row edge \(a_{ij}\) and the column edge \(b_{ij}\).

## Host for a clique instance

Let \(F\) be the input simple graph, with vertex names \(0,\ldots,n-1\). Handle \(k>n\), an empty input, \(k<2\), and, for \(k\ge 2\), an edgeless \(F\) directly. At the center \((i,j)\), create one clone for each ordered pair \((x,y)\) with
\[
x=y\quad(i=j),\qquad \{x,y\}\in E(F)\quad(i\ne j).
\]
At each other vertex of \(H\), create one clone. Each event created below has a bookkeeping color, the edge of \(H\) from which it is generated. Projecting clones and colors to their originals is a multigraph homomorphism.

For \(a_{ij}\), join each center clone \((x,y)\) to the unique clone of the other endpoint at time \(R_i(x)=1+(i-1)n+x\). For \(b_{ij}\) do the same at time \(C_j(y)=1+(k+j-1)n+y\). Enumerate all remaining edges of \(H\) as \(e_1,\ldots,e_s\). For each \(e_h\) join every pair of clones of its endpoints at timestamp \(2kn+h\). This includes the case of two center endpoints. Every constructed event is unique. Indeed, a pair of host vertices has a fixed pair of projected endpoints. Different residual colors and different types of the selected edges at its center use disjoint timestamp ranges. Distinct selected centers never give the same pair of host vertices, since each selected edge joins a center to a noncenter. These observations also cover parallel edges.

For the pattern, put the \(k\) row edges of row \(i\) in one class, and the \(k\) column edges of column \(j\) in one class. Put each residual edge in its own class. Order the classes by row, then by column, then by residual edge index. Edges in a common class come from different centers and none has a second center endpoint, so no class contains parallel edges. Host construction uses at most \(O(|H|n^4)\) events.

## Counting colorful maps

A homomorphism is colorful if it uses every edge color. Because there are exactly \(|E(H)|\) pattern edges, such a map uses each color once. Its projection to \(H\) is consequently an automorphism of the nonisolated multigraph \(H^\circ\), with the edge permutation included in the automorphism. To see vertex bijectivity, every nonisolated target vertex is an endpoint of an edge hit by the edge bijection, so it has a nonisolated preimage. The nonisolated vertex sets have the same finite cardinality. The inverse maps both endpoints of each edge correctly.

The chain of class times is nondecreasing, even in the weak convention. For a colorful map the multiset of host interval indices of the images contains \(k\) occurrences of each row and column interval and one of each residual interval. These disjoint intervals are ordered in the same order as the pattern classes. Reading the images in class order therefore shows that every selected edge maps into its own class interval. The intervals being disjoint, the class times are then strictly increasing. The projection automorphism preserves every time class setwise. In particular, there is a common value \(x_i\) encoded by all selected images of colors in row \(i\), and a common value \(y_j\) for column \(j\).

The two edges selected with colors \(a_{ij},b_{ij}\) meet at the same center clone. In fact, their distinct preimage edges share the vertex that the projection automorphism sends to center \((i,j)\). Their times therefore come from a single clone with coordinates \((x_i,y_j)\). This works also for parallel copies of the same edge. The diagonal cells give \(x_i=y_i\). The off-diagonal cells give all required edges \(\{x_i,x_j\}\), including the distinctness of \(x_i,x_j\) since \(F\) has no loops.

Conversely, an ordered \(k\)-clique \((x_i)\) fixes a unique clone \((x_i,x_j)\) in every cell and the only clone elsewhere. The resulting map sends each edge to the unique event with its own color and meets the temporal constraints. Precomposing by any automorphism of \(H^\circ\) preserving the time classes gives a colorful homomorphism on \(H^\circ\). The preceding recovery shows that there is exactly one map for each ordered clique and each such automorphism: the projection fixes the requested target color, the clique fixes the vertex image in its part, and the host has precisely one permitted event of each color on the resulting endpoints. Isolated vertices of \(H\) can each map to any host vertex.

Let \(A\ge 1\) be the number of these class-preserving automorphisms of \(H^\circ\), computed by finite exhaustive enumeration of the vertex and edge permutations of the fixed pattern. The colorful count is thus exactly \(k!\,A\,|V(G)|^z\) times the number of \(k\)-cliques. Recover the colorful count with \(2^{|E(H)|}\) uncolored oracle calls by inclusion-exclusion over deleted colors, keeping every host vertex in each query. Each original map contributes \((1-1)^q\) where \(q\) is the number of colors it misses, with the value one if \(q=0\). Exact division by the known positive factor finishes the reduction.

## Unbounded toadwidth with one center

Take the pattern graphs to be the stars \(K_{1,2r}\). Label their edges by a disjoint pair of \(r\)-element sets \(X,Y\), take singleton time classes, and let the only strict comparisons be an arbitrary set of pairs from \(X\) to \(Y\). Every such relation is a strict partial order because no two strict comparisons can be concatenated. These are connected simple patterns with one vertex of degree at least two. The upper bound applies for all \(r\) and all the chosen relations.

The directed part of the order-augmented dual is exactly the chosen bipartite digraph. A mixed clique-width expression with \(c\) labels gives a directed clique-width expression with \(c\) labels after discarding its undirected joins. For fixed \(c\), the number of labeled directed graphs on \(N\) vertices representable with \(c\) labels is at most \(N!\,2^{O_c(N)}\). For completeness, remove the unary operations of an expression to expose its binary disjoint-union tree with \(N\) leaves. Choose the tree, permute the names of the vertices on its leaves, and specify the initial leaf labels. On each of the \(O(N)\) unary chains it suffices to record the final label of each initial label class, and which ordered pairs of initial label classes have an arc added between them. Unary operations never split an initial label class, so every arc created is encoded by these data; no other information from that chain affects the graph. There are only constantly many such records for fixed \(c\). The number of directed bipartite graphs available at \(N=2r\) is \(2^{r^2}\), which exceeds \(N!\,2^{O_c(N)}\) for sufficiently large \(r\). Their directed widths and hence the toadwidths are unbounded.

## Comparison in the simple-graph case

For simple \(H\) the new parameter is within a universal constant factor of the semi-induced matching number of \(L(H)\). A semi-induced matching of size \(b'\) gives \(b'\) distinct shared endpoints in \(H\), since two pairs meeting the same central vertex create a cross adjacency. In the other direction choose two distinct neighbors for every vertex of degree at least two. Independently color all vertices red, green, or blue, uniformly. For each green center whose two chosen neighbors have opposite colors red and blue, use its red–green edge as the first side of a pair, and its green–blue edge as the second side. Two such pairs at different centers have no cross adjacency, since the only color present on both sides is the center color. The expected number of pairs is \(2|B|/27\). This recovers the underlying structural parameter of the simple, injectively totally ordered theorem and explains why the same boundedness assumption suffices after allowing all partial orders.
