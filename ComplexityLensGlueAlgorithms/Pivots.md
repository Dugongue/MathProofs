# Sparse pivots of graph glue give exact isomorphism algorithms

Let \(G\) be a finite simple graph and let \(A\) be its adjacency matrix over \(\mathbb F_2\). Its linear adjacency relation, with two ports at each vertex, is
\[
 \mathcal L_G=\{(u,Au):u\in\mathbb F_2^{V(G)}\}.
\]
A vertex relabeling acts simultaneously on both copies of the vertex space. For \(S\subseteq V(G)\), swap the two ports at each vertex of \(S\). The result is the adjacency relation of another simple graph \(G*S\) exactly when \(A[S,S]\) is invertible. This is the principal pivot transform, with its usual coordinate labels.

**Theorem.** Fix a degree bound \(d\), and let \(\mathcal S(G)\) be a polynomial-time computable, polynomial-size list of candidate vertex sets, equivariant under graph isomorphisms. On the recognizable promise that some set \(S\in\mathcal S(G)\) admits a pivot \(G*S\) with maximum degree at most \(d\), there is deterministic polynomial-time canonization, isomorphism testing and witness construction, and exact counting of graph isomorphisms. The algorithm can also accept a bounded-degree complement of a pivot. The original graph may be dense with unbounded rank-width and unbounded elimination distance to bounded degree, even when the candidate list only uses full inversion. The two-port relation in these operations can be read from the discriminant glue of an explicit unmarked even unimodular lattice with a fixed root system per input order.

Principal pivoting, its nullity identities, and bounded-valence canonization are established tools. The result gives an explicit algorithmic promise, exact transporter accounting for a whole equivariant list of pivots, and an unmarked lattice realization of its port relation. [Brijder–Hoogeboom on graph pivots](https://www.sciencedirect.com/science/article/pii/S0304397512001831) · [Principal pivot nullity theorem](https://arxiv.org/abs/1307.4272) · [Luks](https://doi.org/10.1016/0022-0000(82)90009-5) · [Babai–Luks](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf)

## The pivot is a change of port frame

Write \(T=V(G)\setminus S\), and write the matrix in \(S,T\) order as
\[
 A=\begin{pmatrix}P&Q\\Q^\top&R\end{pmatrix}.
\]
After the swap, the new input variables are \(((Au)_S,u_T)\). These range freely and specify the old input uniquely exactly when \(P\) is invertible. In that case solving \( (Au)_S=P u_S+Q u_T\) gives the new matrix
\[
 A*S=
 \begin{pmatrix}
 P^{-1}&P^{-1}Q\\
 Q^\top P^{-1}&R+Q^\top P^{-1}Q
 \end{pmatrix}.
\]
This is symmetric with zero diagonal. Indeed \(P^{-1}\) is alternating, since \(x^\top P^{-1}x=(P^{-1}x)^\top P(P^{-1}x)=0\), and likewise \(Q^\top P^{-1}Q\) is alternating. When \(S=V(G)\) this is the ordinary inverse \(A^{-1}\). The empty pivot is also allowed. Swapping the same ports twice gives exactly \(G\) again.

If \(\pi(S)=S'\), vertex relabeling \(\pi\) commutes with the port swaps in the two graphs. Consequently
\[
 \operatorname{Iso}\big((G,S),(H,S')\big)
 =
 \operatorname{Iso}\big((G*S,S),(H*S',S')\big)
\]
as sets of underlying vertex bijections. In particular this is an exact witness identification and it respects composition. Complementing both graphs also leaves all these witnesses unchanged.

The transformation preserves every cut-rank. For \(U\subseteq V(G)\), the subspace of \(\mathcal L_G\) consisting of pairs supported at sites in \(U\) has dimension \( |U|-\operatorname{rank} A[V(G)\setminus U,U]\). The swap preserves support at the level of sites, hence preserves this dimension. It follows that \(G\) and \(G*S\) have equal rank-width for every valid pivot, by taking the minimum over rank-decomposition trees.

## The exact algorithm

The success of a candidate is tested by Gaussian elimination and degree calculation. To compare \(G\) and \(H\) when \(G\) has a successful candidate, fix one such source candidate \(S\). Compare the two-colored graph \((G*S,S)\) with each \((H*S',S')\) where \(S'\in\mathcal S(H)\) succeeds. If the source used the complement option, use it in each target comparison. Each isomorphism \(G\to H\) sends \(S\) to an eligible \(S'\) by equivariance, and the pivot equality describes precisely the maps in that comparison. The resulting witness sets for different \(S'\) are disjoint. Thus one can add the individual counts, and a single returned sparse-graph isomorphism is already a witness for the original pair. If neither side has a successful candidate, the promise does not apply.

Colored bounded-degree isomorphism is in polynomial time. Isomorphism witnesses are constructed by individualizing a source vertex and testing each remaining target image, retaining a choice that extends and iterating. The isomorphism count for a positive comparison equals the order of the colored automorphism group. Fix a vertex ordering, and at each stage individualize all earlier vertices. Test each candidate image of the current vertex by further individualization. Multiplying the resulting stabilizer-chain orbit sizes gives the exact order. These operations use only polynomially many colored bounded-degree comparisons, and the counts have at most \(O(n\log n)\) bits. [Colored bounded-degree isomorphism](https://doi.org/10.1007/s00453-015-0045-3)

Canonization also follows by canonizing each successful colored sparse graph, recording whether the complement option was used, and taking the least such record in a fixed order. The resulting record determines the canon of the original graph by undoing its operations. For applying ordinary bounded-valence canonization to the two colors, attach \(d+3\) leaves and either one or two length-two pendant paths to each old vertex, according to its color. Old vertices are exactly those having degree greater than two, and the number of two-edge paths attached to an old vertex identifies its color. The added degrees are bounded, so a labeled sparse canon restricts to a canon of the old colored graph. [Bounded-valence canonization](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf)

Examples of candidate lists include the empty and full sets, every set of at most a fixed number of vertices, and every union of at most a fixed number of cells of stable vertex color refinement. The union option can pick sets of unbounded size. This formulation separates the inexpensive search for any one usable port frame from the exact classification once that frame is fixed.

## Dense examples beyond bounded rank-width and bounded elimination distance

For \(m\ge4\), take the disjoint union of a directed path on \(t=m^2\) vertices and an \(m\times m\) grid. Direct each grid edge forward in one fixed grid ordering, list the path before the grid, and add one forward arc from the last path vertex to the first grid vertex. The directed adjacency \(N\) is strictly upper triangular. Put \(B=I+N\). The bipartite graph \(F_m\) with one left and one right copy of every index and off-diagonal biadjacency block \(B\) has maximum degree at most six. Its own adjacency is
\[
 A(F_m)=\begin{pmatrix}0&B\\B^\top&0\end{pmatrix},
\]
which is invertible since \(B\) is unitriangular. Define \(G_m\) by \(A(G_m)=A(F_m)^{-1}\). Then \(G_m\) passes the fixed-degree test using the full pivot alone.

The path block of \(B^{-1}=I+N+\cdots+N^{2m^2-1}\) is the upper-triangular all-ones matrix. Each forward path between two path indices is unique, and a route entering the grid cannot return. The off-diagonal blocks of \(A(G_m)\) are \(B^{-1}\) and its transpose. Consequently \(G_m\) contains an induced complete bipartite graph with both parts of size \(\lfloor t/2\rfloor\), by taking early indices on one side and late indices on the other. Thus \(G_m\) has a quadratic number of edges and unbounded maximum degree. Its elimination distance to every fixed degree bound \(d\) is unbounded. In each elimination round only one vertex can be removed from the component containing the surviving complete bipartite graph while both its sides are nonempty. At least \(\lfloor t/2\rfloor-d\) rounds are needed before the surviving degrees there can all be at most \(d\). [Elimination distance and graph isomorphism](https://doi.org/10.1007/s00453-015-0045-3)

Contracting the matching of identity entries in \(F_m\) gives the underlying grid and path joined by a bridge. Hence \(F_m\) has treewidth at least that of the \(m\times m\) grid, which is unbounded. For completeness, bounded degree and bounded rank-width together force bounded treewidth. At a cut with \(M\) crossing edges in a graph of degree at most \(d\), greedily selecting an induced matching in its bipartite crossing graph finds at least \(M/(2d^2)\) edges, because each selection forbids only the edges incident to neighbors of its two endpoints. Their adjacency submatrix is an identity matrix. Thus a cut of rank at most \(k\) has at most \(2d^2k\) crossing edges. On a width-\(k\) subcubic rank-decomposition tree, place in each bag the endpoints of crossing edges in its at most three incident tree cuts, and include each leaf's vertex in that leaf bag. This is a tree decomposition. The path between the leaves of the endpoints of any graph edge puts them together in a bag, and the bags containing any vertex form a connected union of paths from its leaf to the leaves of its neighbors. The bag size is at most \(12d^2k+1\). Therefore \(F_m\), and by cut-rank preservation \(G_m\), have unbounded rank-width. The sparse-pivot algorithm is polynomial on all these dense graphs.

## The two ports are visible in unmarked lattice glue

The next construction uses the discriminant gluing argument for self-dual codes with \(D_m\) root components. The ranks of four fixed types of component identify different port roles, and certain low-weight words identify the sites.

First replace a graph by a canonically decorated graph \(\widehat G\) of minimum degree two with no twin vertices, retaining every graph isomorphism. For a fixed gadget use a \(K_4\) with its six edges subdivided into paths of lengths \(2,3,4,5,6,7\). It is rigid. Each of its six length labels fixes the associated branch pair, and hence their incidences fix all four branch vertices and all path vertices. Attach five disjoint copies to each original vertex by a new bridge, using five different prescribed attachment points. The original vertices have degree at least five while all new vertices have degree at most four. Thus the original vertices and the attached copies are intrinsic, and each isomorphism of the original graph extends uniquely to the decorated graph. Two vertices are twins here if their neighborhoods agree after deleting each other. Two original vertices cannot be twins because each has private neighbors. Across an original and new vertex the degrees differ. Two new vertices in different attached copies cannot have two common neighbors, and their minimum degrees are two. Within the same gadget the absence of triangles and four-cycles forbids twins of degree at least two. A bridge to an old vertex creates neither a triangle nor a four-cycle involving the gadget. [Prior use of the rigid gadget](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensIsomorphism/Graph.md)

Let \(A\) now be the adjacency of \(\widehat G\), with \(n\) sites. Use four binary coordinates per site and define
\[
 C_A=\{(x,y,x+A(x+y),y+A(x+y)):x,y\in\mathbb F_2^n\}.
\]
It has dimension \(2n\). Its dot product of two words is \(u^\top Au'+(Au)^\top u'=0\), where \(u=x+y\), because \(A\) is symmetric and the field has characteristic two. Therefore \(C_A\) is self-dual. Its word at a site has entries \((x_i,x_i+u_i,x_i+w_i,x_i+u_i+w_i)\), where \(w=Au\). If \((u_i,w_i)\ne (0,0)\), this block has exactly two ones. Otherwise it is all zero or all one. For nonzero \(u\), at least three sites contribute two ones. This is immediate if \(u\) has weight at least three, follows from minimum degree two if it has weight one, and follows from the absence of twins if it has weight two. When \(u=0\), also \(w=0\). Thus \(C_A\) has minimum distance at least four, and its weight-four word supports are exactly the individual four-coordinate sites.

Assign the four role positions at each site four distinct root widths \(m_j=16,24,32,40\). Take \(R\) to be the orthogonal sum of one \(D_{m_j}\) per position, where \(D_m=\{z\in\mathbb Z^m: \sum_i z_i\equiv0\bmod2\}\). Each discriminant group has its two spinor classes \(s,c\) of minimum squared norm \(m/4\ge4\) and the vector class \(v=s+c\) of minimum squared norm \(1\). The discriminant quadratic form in \((s,c)\) coordinates is \(ab\), since \(8\mid m\). Form the overlattice by taking the preimage of \(C_A\oplus C_A\) in \(R^*/R\). It is even because the binary dot product of its two code vectors vanishes, and unimodular because the glue has order \(2^{4n}\) while \(\det R=4^{4n}\). A nonzero glue class either contains a spinor block costing at least four, or consists of vector classes supported on a nonzero codeword of weight at least four. Therefore all roots are exactly the original \(D_{m_j}\) roots. The positive definite even unimodular output has rank \(112n\), and a Gram basis is found by Hermite normal form on twice the rational generators of the preimage. [Discriminant glue and the exact lattice witness map](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensFourNewAreas/Lattices.md)

A lattice isometry permutes the root components, preserving their ranks and thereby their four role colors. Every block isometry fixes the vector class \(v\). Restriction of the glue to just these vector classes recovers \(C_A\), as the diagonal part of \(C_A\oplus C_A\). Hence every lattice isometry induces a color-preserving code equivalence, and every such equivalence lifts by permuting the equal-rank blocks. From the weight-four codewords, every code equivalence preserves sites as well as roles, so it acts by a single permutation of the sites in all four slots. On the quotient of \(C_A\) by its sitewise all-ones subcode, read \(u=x+y\) and \(w=x+(x+Au)=Au\). The quotient relation is exactly \(\mathcal L_{\widehat G}\) with its two ports. A simultaneous site permutation on this relation is exactly a graph isomorphism, as is its restriction to original vertices. Conversely every graph isomorphism lifts by these block permutations.

The lattice lift multiplicity is explicit. For a fixed code isomorphism, an additional spinor-swap mask \(e\) preserves the glue exactly when \(e\odot C_A\subseteq C_A\), with \(\odot\) denoting coordinatewise multiplication. This is an elementary linear test in \(e\) using a generator and a parity-check matrix. Let \(b_A\) be the dimension of its solution space. The kernel fixing the spinor classes in a \(D_m\) block has order \(2^{m-1}m!\). Thus each graph witness has
\[
 2^{b_A}\prod_{j=1}^4(2^{m_j-1}m_j!)^n
\]
lattice lifts. This count also describes how to recover all lattice witnesses from a graph witness and its internal choices. On the constructed coordinates, recovering the code glue needs only linear algebra and enumerating weight-four supports. The polynomial-time graph algorithms above take the original raw graphs as input. Extraction of the whole root system from an arbitrary lattice given solely by a Gram matrix is a separate problem.

## Scope of sparse pivoting

Allowing every possible sequence of valid principal pivots gives at most \(2^n\) candidate relations on a fixed \(n\)-vertex set. Each sequence swaps the two ports exactly at the vertices appearing an odd number of times, and its final relation is a graph whenever that sequence is valid. For each labeled sparse graph \(H\) and each pivot set \(S\) there is at most one original \(G\) with \(G*S=H\), by involutivity. The number of labeled graphs with degree at most \(d\) is at most \(\sum_{j\le dn/2}\binom{\binom n2}{j}=2^{O_d(n\log n)}\). Thus for fixed \(d\) only \(2^{O_d(n\log n)}\) labeled graphs can reach a degree-\(d\) graph by such pivots, even if the complement of the output is also tested. There are \(2^{\binom n2}\) labeled graphs in total. This quantitative bound locates the scope of the algorithm; the proved positive class includes the dense high-width families above and preserves their full isomorphism sets.

These are written proofs using standard Gaussian elimination and bounded-valence algorithms. The coordinate re-encoding reveals a structural promise under which the glue can be read efficiently. Its sparsity test is already available on the graph's binary adjacency relation, so the benefit is an exact way of recognizing those cases, without solving unrestricted lattice isometry.
