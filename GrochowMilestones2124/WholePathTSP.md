# Whole simple-path projections with acyclic labels

Grochow's Question 5.3 asks for an affine projection of the whole simple directed path polytope on polynomially many vertices onto a traveling-salesman polytope or the cycle-cover polytope. The one-way red-to-blue labeling in the cycle-cover construction answers the latter alternative. The traveling-salesman alternative remains open. This note gives an exact description for every acyclic label support, followed by a separate extended formulation for hosts whose strongly connected components have small feedback vertex sets. Both results are written proofs. [Grochow, Question 5.3](https://theoryofcomputing.org/articles/v013a018/v013a018.pdf#page=10), [cycle-cover construction](https://github.com/Dugongue/MathProofs/blob/2d45e8fec4eb4eee8a88fef54e3548df311a0091/GrochowFurtherClosures/Graphs.md#the-whole-directed-path-polytope-projects-onto-the-cycle-cover-polytope)

## 1. Exact image of an acyclic support

Let (G) be the complete loopless digraph on (V={s,t}sqcup W). For (Fsubseteq W	imes W) a set of internal arcs, let (P(G;s,t)|_F) be the coordinate projection of the convex hull of the incidence vectors of all simple (s)–(t) paths. Make a bipartite graph (B_F) on two copies of (W), with an edge from (u_{m L}) to (v_{m R}) for each ((u,v)in F).

**Theorem 1.** If ((W,F)) is acyclic, then (P(G;s,t)|_F) is exactly the matching polytope of (B_F). Consequently, every affine labeling of the form
[
Phi(x)=b+sum_{(u,v)in F}x_{uv}w_{uv}
]
has image of extension complexity at most (2|W|+|F|), for arbitrary real vector labels (w_{uv}). The same conclusion holds when the labels differ from this form by a vertex potential (g(v)-g(u)) on every arc (u	o v), since this adds the fixed vector (g(t)-g(s)) along a path.

**Proof.** Restricting a simple path to (F) gives at most one outgoing and at most one incoming arc at each vertex of (W). The restriction therefore specifies a matching in (B_F).

Conversely, view a matching as a subset (M) of (F). In the original digraph, each vertex has indegree and outdegree at most one in (M). Acyclicity makes the nontrivial components of (M) vertex-disjoint directed chains. Fix a topological numbering of (F). List the chains in decreasing order of the number of their first vertex. When joining the last vertex of one chain to the first of the next, the topological number strictly decreases, since it increases along each chain. Thus each joining arc exists in the complete host and lies outside (F). Start at (s) and end at (t) using the corresponding terminal arcs. The chains are disjoint, so the resulting path is simple and has restriction exactly (M). The empty matching is realized by the direct arc (s	o t).

Taking convex hulls yields the equality. The matching polytope of a bipartite graph is described by nonnegativity on its edges and one degree upper bound per vertex. For example, multiply the rows of the vertex-edge incidence matrix on one side by (-1) to obtain a directed incidence matrix, which is totally unimodular. The labeling then takes an affine image of this polytope. (square)

This proof also works on an incomplete host containing the direct arc, all terminal arcs between the interior and the appropriate endpoint, and every backward arc for some topological order of (F). For the complete host, acyclicity is exactly the condition for equality with the displayed matching polytope. If (F) contains a directed cycle, its cycle arcs form a matching in (B_F). Their indicator cannot be the restriction of a simple path. Since the indicator is binary, a convex combination of binary restrictions could give it only if each restriction with positive weight equaled it.

**Corollary.** For either the symmetric or directed (n)-city traveling-salesman polytope, any surjective affine map in Theorem 1 requires (2^{Omega(n)}) host vertices. In particular, any one-way red-to-blue patch labeling in the complete host requires exponentially many vertices, regardless of the vectors assigned to the patches. Indeed, the symmetric traveling-salesman polytope has extension complexity (2^{Omega(n)}), and summing the two arc orientations maps the directed touring polytope onto the symmetric one. [Rothvoß, Corollary 2](https://arxiv.org/abs/1311.2369)

## 2. Hosts with small feedback vertex sets in their components

Write (N=|V(G)|) for the size of an arbitrary simple digraph with distinct endpoints (s,t) and at least one simple (s)–(t) path. Delete arcs entering (s) and leaving (t), which are unused. Let (k) be the maximum, over the strongly connected components of that digraph, of the minimum number of vertices whose removal makes the component acyclic. Let (d) be the maximum component size.

**Theorem 2.** The simple (s)–(t) path polytope of (G) has an extended formulation of size
[
O!left((k+2)!(N+1)^{k+4}ight).
]
It also has a formulation of size (O((N+1)^4 2^d)). These bounds hold for the full arc-incidence polytope, with no restriction on the support of a subsequent affine map.

**Local construction.** Work inside one component with specified entry (u) and exit (v). A simple path from (u) to itself is the single vertex and uses no arcs. For distinct (u,v), remove (u,v) together with a feedback set of at most (k) vertices. Call the removed vertices other than (u,v) the marked vertices, and fix a topological list of the remaining vertices. Choose any ordered tuple of distinct marked vertices visited by the path, including the empty tuple. Appending (u) at the start and (v) at the end breaks the sought path into (qle k+1) segments between consecutive entries in this list.

Construct a directed acyclic network with one layer for each prefix of the topological list. Its state is the tuple of current last vertices of the (q) segments. Initially each last vertex is the starting endpoint of its segment. At each listed vertex, either skip it or append it to a single segment, provided an arc exists from that segment's last vertex. Label the corresponding transition by zero or by the unit incidence vector of the appended arc. After the scan, use one final transition if every segment can close by an arc from its last vertex to its prescribed ending endpoint. Label that transition by the sum of these closing arc vectors. This includes a segment using just the direct arc between its terminal vertices.

Each accepting network path describes a simple (u)–(v) path. Every unmarked vertex is assigned at most once, and the marked vertices join the segments in their specified order. Conversely, a simple path gives one ordered tuple of marked vertices and assigns each of its other vertices to its unique segment. Those vertices occur in topological order within each segment, so every transition in the network exists. The label sum is exactly the path incidence vector. This is the extension-formulation version of scanning multiple disjoint paths in a DAG. [Fortune, Hopcroft and Wyllie](https://doi.org/10.1016/0304-3975(80)90009-2)

For any fixed tuple, the network has at most ((N+1)^{k+2}) states and at most (k+2) choices per state, including skip. There are at most ((k+1)!) possible tuples. Connect the networks for the different tuples in parallel between common entry and exit ports, using zero-label arcs. The local network has (O((k+2)!(N+1)^{k+2})) arcs.

**Assembly.** A simple path visits each strongly connected component in a single interval, because the condensation is acyclic. Use a copy of the local network for each ordered entry and exit pair in each component. Attach the local copies to input and output ports for their respective vertices. A source arc (a	o b) between different components connects the output port of (a) to the input port of (b), labeled by its unit incidence vector. Since (s,t) are singleton components and condensation order is acyclic, the assembled network is acyclic. Network paths give exactly the original paths under summation of arc labels. There are at most (N^2) local copies and (N^2) connecting arcs. Nonnegative unit flows in the assembled network decompose into convex combinations of directed paths. Thus the flow variables, flow equalities and linear label map give the claimed extension.

For the second bound, in each component use the ordinary subset network from each entry vertex. A state records the set of already visited local vertices and the current vertex. An internal arc can append any local vertex outside the set and adds its incidence vector. Each state may also finish at its current vertex's output port. The subset size strictly increases on every internal transition. Multiplying the bound (O(d^2 2^d)) for one entry by at most (N) entries and adding the connecting arcs gives, in particular, the stated (O((N+1)^4 2^d)) bound. (square)

**Corollary.** If (N) is polynomial in (n) and the whole path polytope projects onto the (n)-city symmetric traveling-salesman polytope, some component of the host has feedback vertex number (Omega(n/log n)) and some component has (Omega(n)) vertices. The first conclusion follows by taking logarithms of the first bound and using (kle N). The second follows using the subset bound. [Rothvoß, Corollary 2](https://arxiv.org/abs/1311.2369)

The accompanying exact checker compares incidence sets on small hosts before taking convex hulls. It tests the matching description, including the converse for a cyclic support, and compares the topological-scan construction against direct enumeration. The general statements above are written proofs.
