# Counting and sampling optimal orientations

**Theorem.** Let \(G\) be a finite loopless undirected graph. At each vertex \(v\), give a rational cost \(f_v(k)\) for each possible outdegree \(k\), with strictly increasing successive differences. Give each direction of each edge an arbitrary rational cost. For minimum-total-cost orientations there is a polynomial-time construction of an unweighted bipartite graph and a map from its perfect matchings onto the optimal orientations. Every optimal orientation has the same computable number of preimages. In particular, the optimal orientations admit a fully polynomial randomized approximation scheme for counting and an almost-uniform sampler. Any two optima can also be joined through optima by reversing directed paths and cycles, using each differing edge once and leaving every agreeing edge fixed.

**Tournament consequences.** For a partial tournament, the completions maximizing the number of cyclic triangles can be approximately counted and almost-uniformly sampled in polynomial time. They can be joined by the reversals in the theorem. Exact counting is polynomial-time for maximum missing degree at most two and is \(\#\mathrm P\)-complete under polynomial-time Turing reductions for maximum missing degree three. Hardness holds even for planar bipartite missing graphs, and also for missing graphs that are cubic bipartite apart from one isolated vertex. A completion minimizing the triangle count can be found by one min-cut whenever the missing graph is bipartite.

## Reversals and the score range

Write \(k_v(O)\) for outdegree in an orientation \(O\) of \(G\), and put
\[
\Delta_v(j)=f_v(j)-f_v(j-1)\qquad(1\le j\le d_G(v)).
\]
For optima \(O,P\), orient their disagreement edges as in \(O\). The directed disagreement graph has excess outflow \(k_v(O)-k_v(P)\) at \(v\). Its edges decompose into simple directed cycles and simple directed paths, with starts at the positive-excess vertices and ends at the negative-excess vertices. Indeed, add a new vertex with arcs to the positive vertices and arcs back from the negative vertices, each repeated according to the excess magnitude. The augmented digraph is balanced. Decompose it into simple directed cycles and remove the new vertex from the cycles that use it.

Fix a path from \(s\) to \(t\) in this decomposition and set
\[
x=k_s(O),\quad x'=k_s(P),\qquad y=k_t(O),\quad y'=k_t(P).
\]
Then \(x\ge x'+1\) and \(y'\ge y+1\). Let \(c\) be the change in total edge-direction cost upon reversing the path in \(O\). The change upon reversing the opposite path in \(P\) is \(-c\). Optimality gives
\[
\Delta_t(y+1)-\Delta_s(x)+c\ge0,\qquad
\Delta_s(x'+1)-\Delta_t(y')-c\ge0.
\]
Adding the inequalities gives a nonnegative number. It is also nonpositive because \(\Delta_s\) and \(\Delta_t\) increase strictly. Equality implies \(x=x'+1\), \(y'=y+1\), and both reversals have cost zero. Every unequal coordinate occurs as an endpoint of a path, so any two optima have outdegree vectors at coordinatewise distance at most one. Each imbalanced vertex is an endpoint of exactly one path in the decomposition.

For a disagreement cycle, the change in cost is just the change in its direction costs, and the two changes in \(O\) and \(P\) are opposite. Both are nonnegative, so both vanish. Now perform the reversals from \(O\) in any order. An unperformed path or cycle remains directed because its edges are disjoint from all performed moves. The endpoints of an unperformed path retain their original outdegrees because each can be an endpoint only once. Thus each move has zero cost even after the earlier moves. The process ends at \(P\), and the sum of the lengths of the moves is their Hamming distance on the edge directions. Euler decomposition takes polynomial time.

## A perfect-matching representation with equal multiplicity

The optimum cost is computable by min-cost flow. Supply one unit per edge and send it to the chosen tail, paying its direction cost. At each vertex the flow proceeds to the sink over unit-capacity arcs with costs \(\Delta_v(1),\ldots,\Delta_v(d_G(v))\). With \(k\) units through that vertex, an optimal flow uses the \(k\) cheapest arcs and contributes \(f_v(k)-f_v(0)\). Integral min-cost flow therefore gives an optimum orientation. By tie-breaking the objective in favor of smaller or larger \(k_v\), compute in polynomial time the attained minimum \(a_v\) and maximum \(b_v\) of that coordinate over the optima. Specifically, scale to integral costs by a common denominator, multiply by \(1+|E(G)|\), then add \(+1\) or \(-1\) to the direction cost of each edge when \(v\) is its tail. The primary objective remains dominant. The score-range result gives \(b_v\in\{a_v,a_v+1\}\).

Let \(U=\{v:a_v<b_v\}\), and form \(\widehat G\) by adding one new vertex \(z\) and the edges \(zv\) for \(v\in U\). Prescribe exact outdegree \(b_v\) at every old vertex and prescribe
\[
b_z=|E(G)|+|U|-\sum_{v\in V(G)}b_v
\]
at \(z\). Every orientation in the intervals extends uniquely to these exact outdegrees. The new edge points \(v\to z\) when \(k_v=a_v\) and \(z\to v\) when \(k_v=b_v\). The outdegree at \(z\) follows from the sum of all outdegrees. Conversely, restriction of any orientation with the prescribed outdegrees gives precisely the corresponding in-range orientation.

Keep the original edge-direction costs, and assign cost \(\Delta_v(b_v)\) to \(z\to v\) and cost zero to \(v\to z\). The augmented direction cost equals the original objective minus \(\sum_v f_v(a_v)\). Hence optimal orientations correspond bijectively to min-cost orientations of \(\widehat G\) with the prescribed outdegrees.

Build a bipartite graph with one left vertex for every edge of \(\widehat G\). On the right make \(b_v\) labeled slots for each vertex \(v\) of \(\widehat G\). Each edge-vertex can match to each slot of either of its endpoints, at the cost of that choice as tail. Every perfect matching projects to an orientation of the prescribed outdegrees. For every such orientation the outgoing edges of \(v\) can be assigned to its slots in \(b_v!\) ways, independently across vertices. The matching cost always equals the direction cost of the projection. Keep only the edges tight for an optimal dual solution to the assignment linear program. Every optimal perfect matching uses only tight edges because its nonnegative slacks sum to zero. Every perfect matching of the tight graph is optimal because its cost equals the sum of the dual vertex values. An optimal dual is computable in polynomial time.

All the slot assignments for an optimal orientation have optimal cost and survive in the tight graph. Thus the unweighted tight graph has the same exact number
\[
K=\prod_{v\in V(\widehat G)}b_v!
\]
of preimages for each original optimal orientation, with at most \(|E(G)|+|V(G)|\) vertices per side. Divide an estimate of its permanent by \(K\) to retain the same relative error. Project an almost-uniform sample of its perfect matchings to an orientation to retain the total variation bound. Jerrum, Sinclair and Vigoda supply the FPRAS and the polynomial almost-uniform sampling algorithm for bipartite perfect matchings. [Jerrum–Sinclair–Vigoda, 2004](https://doi.org/10.1145/1008731.1008738)

## Specialization to partial tournaments

Let \(n\) be the number of vertices, \(p_v\) the observed outdegree of \(v\), and \(G\) the graph of missing pairs. A transitive triangle has a unique source, so the number of cyclic triangles in the completion given by \(O\) is
\[
\binom n3-\sum_v\binom{p_v+k_v(O)}2.
\]
Thus maximizing it is precisely the strict convex minimization above with \(f_v(k)=\binom{p_v+k}{2}\), whose successive differences are \(p_v+k-1\). Assigning zero cost to each direction gives the counting, sampling and reconfiguration conclusions. More generally, one can lexicographically minimize the missing-edge direction word in a prescribed labeled order by successive pinning: take the earlier direction if its best conditional objective equals the original optimum, and otherwise take the other direction. Both tests are min-cost flow computations. All pins concern missing edges of the same labeled input.

For maximum missing degree at most two, the components of \(G\) are paths, cycles and isolated vertices. For a path, process the edges in order with a two-state dynamic program; each state gives the preceding edge direction and stores the least cumulative cost and the number of attaining prefixes. On choosing the next edge the adjacent vertex's local cost is known. Add the endpoint costs on their one incident edge. For a cycle, pin the direction of one edge and run the path computation on the others, retaining the two endpoint contributions next to the pinned edge. Merge the two pinned cases by keeping the smaller cost and summing counts when equal. Components minimize independently in the score objective, so multiply their counts. Counts have at most \(m+1\) bits.

For hardness, start with a simple cubic bipartite graph \(H\) with parts \(L,R\), each of size \(q\). Exact counting of its perfect matchings is \(\#\mathrm P\)-complete. It is enough to consider \(q\ge4\), since smaller graphs can be solved directly inside the reduction. Take \(2q+1\) tournament vertices, with missing graph exactly \(H\) plus an isolated vertex \(z\). The bipartite complement of \(H\) on \(L,R\) is \((q-3)\)-regular, so it has a perfect matching \(J\) by Hall's theorem. Declare \(J\) observed and orient it from \(L\) to \(R\). In the undirected graph of all other observed pairs the old vertices have even degree \(2q-4\), and \(z\) has degree \(2q\). Euler-orient that graph. The resulting observed outdegrees are \(q-1\) on \(L\), \(q-2\) on \(R\) and \(q\) at \(z\).

Every regular tournament on these vertices has outdegree \(q\) everywhere, giving the smallest possible sum of the score cost among all vectors with the fixed total \((2q+1)q\). Strict convexity gives strict inequality for every different vector, by transferring one unit from an entry above \(q\) to one below \(q\) until all entries equal \(q\). A perfect matching of \(H\) gives a regular completion when it is oriented from \(L\) to \(R\) and the other missing edges are oriented from \(R\) to \(L\). Conversely, the missing outdegrees of a regular completion must be one on \(L\), two on \(R\). The edges pointing from \(L\) to \(R\) consequently form a perfect matching of \(H\). This is a bijection between optimal completions and the perfect matchings of \(H\), computable in both directions. Membership in \(\#\mathrm P\) follows by computing the optimal score in polynomial time and verifying equality for each guessed orientation. [Dagum–Luby, Theorem 6.2](https://doi.org/10.1016/0304-3975%2892%2990234-7)

### Planar bipartite missing graphs

In a second reduction, take any bipartite graph \(H\) of maximum degree at most three and pad both parts with isolates to equal size \(q\ge5\). The missing graph is \(H\) on these \(2q\) vertices. Prescribe observed outdegree \(p_v=q-1\) on \(L\) and \(p_v=q-d_H(v)\) on \(R\).

The observed graph \(J=K_{2q}\setminus E(H)\) admits these prescribed outdegrees. The required imbalance \(B_v=2p_v-d_J(v)\) is \(d_H(v)-1\) on \(L\) and \(1-d_H(v)\) on \(R\). These imbalances sum to zero and each has absolute value at most two. For a cut with smaller side of size \(s\), at most \(3s\) edges of the complete-graph cut are missing. Thus at least \(s(2q-s-3)\ge2s\) edges of \(J\) cross the cut. For every vertex set \(X\), the imbalance sum on \(X\) therefore has absolute value at most the size of its cut in \(J\). Using \(2p_v=d_J(v)+B_v\) now gives \(\sum_{v\in X}p_v\ge |E(J[X])|\). To obtain the orientation, create a left node for every observed edge, and right nodes for the vertices, with \(p_v\) slots at vertex \(v\). Every left node can use the slots at either endpoint. Any set of left nodes with endpoint union \(X\) has size at most \(|E(J[X])|\), so Hall's condition holds. There are \(|E(J)|\) slots because the imbalances sum to zero. A perfect matching or an equivalent integral flow specifies the observed orientation in polynomial time.

A tournament of order \(2q\) has total outdegree \(q(2q-1)\). By the same transfer argument, the minimum score cost at that total is reached exactly when all outdegrees lie in \(\{q-1,q\}\). The completion directing every missing edge from \(R\) to \(L\) already attains these bounds, with score \(q-1\) on \(L\) and \(q\) on \(R\). For any completion, let \(M\) be the missing edges directed from \(L\) to \(R\). The final outdegrees are \(q-1+d_M(v)\) on \(L\) and \(q-d_M(v)\) on \(R\). Consequently optimal completions correspond exactly to all matchings \(M\) of \(H\), including the empty matching.

For completeness, exact counting of all matchings on planar cubic graphs is \(\#\mathrm P\)-hard by the polynomial-time reductions in Liu and Chen, Section 4.3. To impose bipartiteness while preserving planarity and maximum degree at most three, replace each edge by a path of the same even length \(\ell\ge4\), with private internal vertices. Label the Fibonacci sequence \(F_0=0,F_1=1\). If the two endpoint incidences of a new path are chosen \(0,1,2\) times, its internal matching counts are respectively \(F_\ell,F_{\ell-1},F_{\ell-2}\). These are path matching counts on \(\ell-1,\ell-2,\ell-3\) free internal vertices. At an original vertex, at most one incidence is chosen. Thus for a source with \(m\) edges the subdivided count is \(F_\ell^m Q(F_{\ell-1}/F_\ell)\), where \(Q\) is the polynomial obtained by assigning each original edge weight \(1,x,1-x\) when it has \(0,1,2\) chosen incidences, and summing over all permitted incidence assignments. Its degree is at most \(m\). Cassini's identity makes the ratios \(F_{\ell-1}/F_\ell\) strictly decreasing over the positive even lengths, so \(m+1\) such subdivided counts determine \(Q\) in polynomial time by rational interpolation. At \(x=0\), only edges with zero or two chosen incidences contribute, each with weight one. Therefore \(Q(0)\) is the original matching count. The subdivisions remain simple even if the starting representation has parallel edges or loops, because the paths have private internal vertices and length at least four. The tournament reduction preserves planarity of the missing graph by adding only isolated vertices. [Liu–Chen, Section 4.3](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.STACS.2024.49)

## Minimizing triangles on bipartite missing graphs

Let \(L,R\) be the sides of the missing graph. For every missing edge \(e\), use a variable \(x_e\in\{0,1\}\) for its direction from \(L\) to \(R\). The outdegree on missing edges is the sum of \(x_e\) at vertices of \(L\) and the sum of \(1-x_e\) at vertices of \(R\). For binary inputs \(y_i\),
\[
\binom{p+\sum_i y_i}{2}
=\binom p2+p\sum_i y_i+\sum_{i<j}y_i y_j.
\]
At either side, every pair of incident edge variables contributes \(+x_e x_{e'}\) after expansion, plus linear and constant terms. Write the doubled product as
\[
2x_e x_{e'}=x_e+x_{e'}-|x_e-x_{e'}|.
\]
Minimizing the triangle count is therefore minimizing, up to scaling and a constant, a sum of arbitrary unary terms and nonnegative penalties \(|x_e-x_{e'}|\). These are exactly costs of an \(s\)–\(t\) cut with one vertex for every missing pair. For a unary term \(\alpha x_e\), use the terminal arc that charges \(\alpha\) at \(x_e=1\) if \(\alpha\ge0\). If \(\alpha<0\), write it as \(\alpha+(-\alpha)(1-x_e)\) and charge when \(x_e=0\). A unit undirected edge between incident-pair variables charges the disagreement. The minimum cut returns the orientation. If a supplied set of \(k\) missing edges can be deleted to leave a bipartite graph, enumerate its \(2^k\) directions, treat each choice as observed, and solve the residual instance by this cut.

## Relation to previous work

Bozóki gives the score identity, the min-cost flow for maximum-triangle completion, and a cubic missing-graph hardness theorem for **minimizing** triangles. His December 5 survey distinguishes connectivity of transformation graphs from rapid mixing and sampling. The matching projection gives a sampler for the entire maximum-triangle fibre, while the reversal proof describes paths within that fibre. [Tournament completions](https://hexagonmath.org/2612.00357v1) · [Transformation spaces](https://hexagonmath.org/2612.00518v1)

Path balancing and square-sum minimization are established in the egalitarian-orientation and discrete decreasing-minimization literature. Frank and Murota also show how to optimize edge costs over in-degree-bounded decreasingly minimal orientations. Mihail and Winkler use a constant-factor perfect-matching representation for Eulerian orientations, the fixed-outdegree case. The extension through one additional vertex handles optimal outdegrees that can each take two adjacent values, including arbitrary edge-direction costs. The novelty claim concerns this constant-fibre representation and the exact counting threshold in the tournament application. [Borradaile et al.](https://www.jgaa.info/index.php/jgaa/article/view/paper435) · [Frank–Murota, structure](https://arxiv.org/abs/1808.07600) · [Frank–Murota, algorithms](https://arxiv.org/abs/2007.09618) · [Mihail–Winkler](https://doi.org/10.1007/s004539900057)
