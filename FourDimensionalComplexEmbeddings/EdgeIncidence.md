# Three triangles per edge retain the full four-dimensional embedding problem

For a finite simplicial complex K of dimension at most two, the incidence of an edge is its number of incident triangles.

**Theorem.** There is a linear-size many-one reduction from PL embeddability in four-space of arbitrary finite simplicial two-complexes to the same problem on complexes of edge incidence at most three. Every finite simplicial two-complex of edge incidence at most two PL embeds in four-space. Thus three is the smallest incidence bound at which NP-hardness holds, and deciding the unrestricted problem is equivalent to deciding the incidence-three problem.

The proof constructs an equivalent finite simplicial complex. It preserves the existence of a piecewise-linear embedding, with arbitrary subdivisions permitted. In particular the theorem has consequences for the unrestricted decision problem while making no assumption about the size of a witnessing subdivision.

## Replace each heavily used edge by a chain

Use the two embedding-preserving operations proved by Georgakopoulos and Winter. Corollary 3.11 clones an edge, adds a bigon between it and the clone, and duplicates each incident face on the new edge. Lemma 3.9 collapses a regular disk onto one of two boundary paths, identifying those paths and carrying along every incident face. In the application those paths are distinct parallel edges. [Georgakopoulos–Winter, Sections 3.5–3.6](https://arxiv.org/html/2408.12681#S3)

Selectively rerouting faces is a special case of cloning. Specify some faces to move to the new edge. After applying Corollary 3.11 keep the copied faces for those that move and the originals for those that stay. Delete their other copies and keep the bigon. The reverse operation collapses the bigon onto the original edge and recovers exactly the old complex. All the input triangles have simple boundaries and each uses the cloned edge at most once.

For each original edge with k positive incident triangles, use k parallel edges, one for each of its triangles, with a bigon joining each consecutive pair. An unused edge remains a single edge. To obtain a chain, first keep one triangle and move the others to the new edge. At each following step clone the most recent edge, keeping its preceding bigon and one further triangle and moving only the remaining original triangles. This produces the intended chain by selective rerouting. Edges from distinct original chains have disjoint sets of bigon faces, and a triangle successively rerouted along different sides remains a face with three distinct boundary vertices. At the end a chain edge carries one original face and at most two bigons. Reversing the operations gives exactly K, so this is an equivalence for PL embeddability.

To return to simplicial input, give each edge its own midpoint and each face its own interior vertex. Split each edge at its midpoint and cone each subdivided polygon boundary from the associated face vertex. This triangulates the regular cell complex with no duplicate simplices, even for parallel edges. Each half-edge has the same incidence as the corresponding cell edge. Each radial spoke belongs to two triangles. The result has edge incidence at most three.

Write V,E,F for the input counts and B for the number of bigons, where
\[
B=\sum_e \max(0,k_e-1)\le \sum_e k_e=3F.
\]
There are E+B cell edges after the replacement. Each old triangle contributes six output triangles, and each bigon contributes four. The resulting numbers of vertices, edges and triangles are, respectively,
\[
V+E+F+2B,\qquad 2E+6F+6B,\qquad 6F+4B.
\]
Their sum is at most V+3E+49F. The combinatorial construction scans the triangle-edge incidences once and emits this list. In an explicit indexed representation it takes linear time in the number of incidences with indexed access to edges, or O((V+E+F) log(V+E+F)) elementary indexing work by sorting the vertex pairs. No embedding search enters the reduction.

## At most two pages per edge

Remove temporarily the edges outside all triangles, and discard isolated vertices. In the remaining pure complex, the link graph of any vertex has no isolated vertices. Each link vertex corresponds to an incident original edge, and has degree equal to that edge's incidence. Every connected link component is therefore a polygonal circle or a path. Split each original vertex into one copy per link component, lifting its incident triangles and edges to the corresponding copies. Each resulting vertex link is one circle or one path. The output is a disjoint union of compact PL surfaces with boundary allowed. The original triangles and their mutual identifications along edges are retained.

Embed these surfaces in pairwise disjoint balls in four-space. For a surface with boundary, cap its boundary to obtain a closed surface, PL embed that closed surface in four-space, and restrict. The classical PL surface embedding fact covers orientable and nonorientable surfaces. Restore vertices absent from the surface normalization as isolated points. For each original vertex use an additional tree to connect the finitely many split copies identifying it, using distinct trees for distinct original vertices. Restore each original edge outside the surface part using any selected copies of its two original endpoints. These new arcs can be PL embedded without moving the surfaces and so that the interiors avoid one another and the surfaces. At an endpoint choose fresh short directions outside the finite local link graph, then apply relative general position to the arcs away from their endpoints. Here 1+2<4. Finally contract the connecting trees one at a time. Each tree is collapsible, and the PL contraction lemma of Georgakopoulos–Winter preserves embeddability. The resulting quotient is the original complex. [PL surface embeddings](https://www.or.uni-bonn.de/~hougardy/paper/SurfaceRealization.pdf) · [Collapsible subcomplex contraction, Lemma 2.4](https://arxiv.org/html/2408.12681#S2.SS3)

## Consequences

The incidence-three problem is NP-hard by composing the reduction with the Matoušek–Tancer–Wagner reduction. This also holds with a fixed constant bound on the maximum degree of the one-skeleton. For that conclusion start with Tovey's NP-complete 3-SAT problem with at most four occurrences of each variable. In the Matoušek–Tancer–Wagner construction each clause has three separate openings. At each opening at most three fixed-size conflict gadgets are attached. Identifications of vertices occur only at the specified openings, which in a clause have disjoint boundaries, so any one input vertex belongs to a bounded number of fixed-size pieces. It follows that its degree and incident triangle count are bounded by constants. In the chain construction each original incidence creates only a bounded number of half-edges, face vertices and spokes at an original vertex, and each midpoint or center has bounded degree. This proves the simultaneous bounds. [Matoušek–Tancer–Wagner, Section 4](https://arxiv.org/pdf/0807.0336#page=9) · [Tovey](https://cedric.cnam.fr/~bentzc/INITREC/Files/CB11.pdf)

Both the general and incidence-three languages are computably enumerable. Enumerate finite subdivisions using rational subdivisions in each input simplex and test the existence of a linear embedding of each subdivided complex by real quantifier elimination. PL triangulations of the input admit combinatorially equivalent rational triangulations by sufficiently small compatible perturbations within carrier simplices. One may equivalently use the effective subdivision enumeration discussed by Matoušek–Tancer–Wagner in the proof of Corollary 1.2. If a recursive size bound for witnessing subdivisions is found for the incidence-three class, finite enumeration decides the full problem by the theorem. [Subdivision enumeration](https://arxiv.org/pdf/0807.0336#page=9)

These are written proofs. The accompanying finite checker tests the exact triangulation counts and incidence bound on a range of input masks. The proof of embeddability equivalence is geometric.
