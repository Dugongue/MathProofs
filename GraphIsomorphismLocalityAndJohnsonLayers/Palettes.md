# Canonization when the colors may be permuted

Suppose that naming the colors of a graph makes it easy to distinguish its vertices, but an isomorphism may permute the colors. Trying every ordering of $b$ colors costs $b!$. We give a sufficient condition for deterministic canonization in $2^{O(b)}N^{O(1)}$ time, where $N$ is the input length. A color may occur on arbitrarily many vertices. The condition also allows the graph to split into many pieces, each requiring its own choice of distinguished vertices.

The key is to retain the **expressions defining the colors**. An integer assigned by sorting the colors at an intermediate stage can depend on the temporary numbering of the palette. An expression records how every permitted change of that numbering acts. We keep repeated subexpressions only once.

## 1. A principle for shared colors

Fix a finite palette $P$ and a permutation group $H\leq\operatorname{Sym}(P)$ given by generators in common reference coordinates. Write $b$ for the largest orbit size of $H$ on $P$, with $b=1$ for the empty palette. The usual case is $H=\operatorname{Sym}(P)$. Several palettes can have prescribed roles, with correlated movements allowed by $H$.

A description over $P$ is built from palette elements, fixed symbols, ordered tuples and finite multisets. The action of $h\in H$ replaces every occurrence of $p$ by $hp$. Each description is given by an acyclic list of definitions. A definition may refer to earlier definitions. The size counts written occurrences, with references counted at their written length. Equality means equality after expansion, including multiplicities.

**Proposition 1.** Suppose a polynomial-time construction assigns a description $D(X)$ of polynomial size to each object $X$. Suppose that for every $h\in H$,

$$
hD(X)=D(Y)\quad\Longleftrightarrow\quad
\text{some isomorphism from }X\text{ to }Y\text{ uses }h\text{ on the palette}.
$$

There is a deterministic complete invariant under the allowed isomorphisms in time $2^{O(b)}N^{O(1)}$. The full set of possible palette movements between two objects is recoverable in the same bound. If the construction remains exact with additional fixed point colors, it gives a canonical ordered copy of a graph within this bound.

**Proof.** Give each constructor a fixed tag. Represent a multiset by the set of pairs consisting of a distinct child and its multiplicity. Equal children can be merged from the bottom up before this conversion. The multiplicity is unchanged by every palette permutation because the action is invertible. Fixed strings, tags and binary integers can be represented by tuples of two distinct fixed objects, for instance the empty set and its singleton. These operations give a combinatorial object with polynomially many distinct subobjects and polynomial maximum tuple length.

Apply [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23) with the allowed labeling coset obtained by composing $H$ with a fixed numbering of $P$. Their [representation of objects](https://arxiv.org/pdf/1806.07466#page=7) explicitly allows a directed acyclic graph on the distinct subobjects. The ground set is $P$, with an unused fixed point added if $P$ is empty. The vertex set of $X$ contributes to the length of the description, while $b$ is measured on the palette.

We spell out the conversion to an image inside the allowed orbit. Write $\rho$ for the fixed numbering, $\Lambda=\{\rho\circ h\mid h\in H\}$ and $\lambda$ for one returned labeling. Both $\lambda D$ and the coset $B=\{a\circ\lambda^{-1}\mid a\in\Lambda\}$ on numbered points are canonical by the two labeling axioms in Problem 16. Indeed another returned labeling differs by a source automorphism in $H$ preserving $D$, and transporting the input by $H$ preserves the allowed labeling coset. Choose the least permutation $\beta$ of $B$ by fixing successive point images with orbits and stabilizers. Then $\mu=\rho^{-1}\circ\beta\circ\lambda$ lies in $H$, and $\mu D$ is independent of the choices. All maps to it are $\mu$ times the source stabilizer given by the returned coset. For equal canonical images, composing the maps to this image with inverse target maps gives every allowed movement.

Serialize the canonical image by discarding unreachable definitions, processing distinct subobjects by height, sorting the children of each set by their assigned numbers, and ranking distinct definitions of a given height by their resulting ordered encodings. Include the dictionary and the number of the top definition. The result depends only on the labeled expanded object and determines it by substitution.

For a graph, mark already chosen vertices in order with distinct fixed colors. Try a fresh mark on each remaining vertex and choose a least invariant. Two tied choices are related by an automorphism respecting all earlier marks. Induction gives an isomorphism-invariant adjacency matrix in the resulting order. For a graph carrying palette data, canonize the remaining palette data in this vertex order as one description over $P$. All ties give the same result. This uses only polynomially many calls. $\square$

For an ordinary graph the construction may instead supply a polynomial-size invariant family of auxiliary choices, such as a distinguished vertex or an unordered partition. Isomorphisms must carry the family onto the corresponding family up to the allowed palette movements. Keep a nonempty invariant subfamily of successful choices. If equality for any two choices implies an isomorphism of the original graphs, the least invariant over the choices is complete. Include the palette convention in the comparison. When adding fixed vertex marks one may keep the family constructed on the unmarked graph.

## 2. Refinement with symbolic names

Give each vertex $v$ an initial expression $C_0(v)$ over $P$. This may include a fixed color, a palette element or a subset of the palette. On an $n$-vertex graph form

$$
C_{i+1}(v)=\left(C_i(v),\ \{\!\{C_i(w)\mid w\sim v\}\!\}\right).
$$

Every palette movement commutes with every round by substitution. The equality partition refines at each step, and once it stops changing it is stable. Use $n$ rounds, so the expressions of two graphs of the same size have the same prescribed depth. There are at most $n(n+1)$ vertex expressions apart from the initial data, each new definition using at most $n+1$ references.

If the final colors are all distinct, record their set and the set of unordered pairs of endpoint colors of all edges. Include any additional vertex marks paired with the final colors. Equality after a specified $h$ yields a unique vertex bijection by matching those colors. It preserves the edges and all initial data because each round retains the previous expression. Every allowed isomorphism gives such equality. Proposition 1 therefore applies.

This argument also works on an auxiliary domain. Once its points have distinct final colors, an original vertex represented by a distinct subset of those points can be recorded as the set of their colors. All original relations can then be recorded on these sets, even if the relations played no role in the refinement. The [Johnson graph application](Johnson.md) uses this observation.

More generally, take any fixed dimension of Weisfeiler–Leman refinement. Its tuple colors can be written by the same constructors, since a round uses the old tuple color and multisets of replacement data. On $n^k$ tuples, $2n^k$ rounds suffice to stabilize the joint color partition of the two tuple lists. For fixed $k$ the description has polynomial length. Whenever the resulting color multiset identifies the class with palette names fixed, and the class is closed under renaming, it gives the exact comparison in Proposition 1. For canonization by marking, the identification hypothesis must hold for the marked inputs too.

## 3. Independent choices inside components

**Theorem 2.** Let the initial vertex data be expressions over $P$. Form the stable cells by refinement with the palette names fixed. Join two distinct cells when the edges between them are neither complete nor empty. Take the unions of cells in the connected components of this auxiliary graph. Suppose that on each such union, after retaining its stable colors, some ordered tuple of at most a fixed $a$ vertices makes color refinement discrete. There is deterministic canonization in $2^{O(b)}N^{O_a(1)}$ time under one common palette movement.

**Proof.** Record the stable cell colors with their sizes and all complete pairs of distinct cells. These are expressions over $P$. In each component try all ordered tuples of distinct vertices of length at most $a$, including the empty tuple. Append the position of each distinguished vertex to its initial data in the component, using a separate symbol for undistinguished vertices. Run refinement on the induced subgraph and keep the successful trials. For each success write the vertex and edge description of Section 2, retaining the stable cell colors.

Take the multiset of successful descriptions within each component and then the multiset of the component descriptions. Use this together with the cell and complete-pair records as one object in Proposition 1. Additional vertex marks can be included at the final recording step without changing the tests for success.

An isomorphism using $h$ matches all components and all successful trials under $h$. Conversely, equality under $h$ matches the components. In each matched pair choose any matched successful trial. Its vertex bijection respects the prescribed cell movement. These bijections are on disjoint domains. Between different components every pair of cells is complete or empty, and the recorded complete pairs enforce the correct choice. Thus the union is an isomorphism. At most $O_a(n^{a+1})$ trials are used across all components. $\square$

**Corollary 3.** Stable cells of size at most three suffice in Theorem 2.

**Proof.** Edges between two distinct cells are biregular by stability. If the sizes are coprime, counting the edges from both sides forces the pair to be empty or complete. Otherwise an interacting pair has equal sizes two or three, and its edges form a perfect matching or the complement of one. Distinguish all but one vertex of a single cell in the component. The last vertex of that cell is then unique. The neighbor patterns into a cell of singletons distinguish every vertex of an adjacent cell in the interaction graph. Propagation along paths proves the claim with $a=2$. $\square$

## 4. An example with arbitrarily large cells

Let a graph be partitioned into $c$ nonempty unordered parts. Suppose the edges between each pair of distinct parts form a partial matching or its bipartite complement. Within each part allow a matching or its complement on distinct vertices. Part sizes are unrestricted. The partition may be part of the structure or obtained invariantly from it.

For each pair, including a part paired with itself, keep the edges if they form a matching and otherwise keep the nonedges on eligible pairs. Record the choice on the corresponding unordered pair of palette names, with a separate tag for a single part. In the resulting graph every vertex has at most one neighbor of any given part color.

In a connected component, distinguish any one vertex. If a vertex is now a singleton, its neighbor of any specified part color is unique when present. Refinement propagates singleton colors throughout that component by distance from the root. Apply the component construction of Theorem 2 directly to these connected components, with no intercomponent edges in the transformed graph. The recorded choices recover the original graph. This gives canonization in $2^{O(c)}N^{O(1)}$, polynomial for $c=O(\log N)$.

The same argument permits any number of separately named palettes whose largest orbit has size $b$, with the bound in Proposition 1. The matching condition is on individual part pairs. Neither the size of a part nor the number of connected components enters the exponential factor.

## 5. A separate comparison bound

For comparison there is a second route, conditional on [*Graph isomorphism parameterized by rank-width, treewidth and leafage*, Theorem 3.1](https://hexagonmath.org/pdf/2612.07401v1#page=6), contributed by Radu Curticapean. With that manuscript's notation the time is

$$
Q_*(b)=2^{(\log(b+2))^{O(1)}}N^{O(1)}.
$$

With the additional [ordinary string estimate of Hajiaghayi and JafariRaviz, Proposition 7.2](https://arxiv.org/pdf/2611.01399v2#page=24), this becomes $2^{O(\log^2(b+2))}N^{O(1)}$. These are comparison and transporter bounds. The canonization proof above uses the separate theorem of Schweitzer and Wiebking.

For every pair of definitions $U,V$ in the two descriptions, including pairs on the same side, compute

$$
E(U,V)=\{h\in H\mid hU=V\}.
$$

Each nonempty entry is a coset. Compute entries in order of increasing maximum height, starting with fixed symbols and palette points. The point entries use orbits and point stabilizers. Incompatible types have empty entries. At an ordered tuple use position tags to require like positions to match. For a multiset use each written occurrence as a separate list entry. The already computed child entries obey

$$
E(U',V')E(U',V)^{-1}E(U,V)\subseteq E(U,V')
$$

by composition. This is the rectangle law in [Section 2 of the manuscript](https://hexagonmath.org/pdf/2612.07401v1#page=4). The list theorem applies to $H$ inside the product of the symmetric groups on its orbits. It returns exactly the elements admitting a bijection of occurrences compatible with every matched entry, which is precisely the required parent transporter. Empty lists of the same type match under all of $H$.

There are polynomially many pairs. Each answer is stored by a representative and subgroup generators on the original palette. The parameter cost is paid once per call, and these costs add over the pairs. For an exact description, the top entry gives all palette movements. With fixed vertex marks available, one can recover a vertex map by successively testing possible matched marks. For a prescribed palette movement, require its membership in the top entry at every step.

Proposition 1 gives polynomial-time canonization for $b=O(\log N)$ when marking is available. The sharper conditional comparison bound would allow $b=2^{O(\sqrt{\log N})}$. The arguments do not establish the required identification properties for arbitrary graphs.
