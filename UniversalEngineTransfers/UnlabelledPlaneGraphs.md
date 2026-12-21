# Unlabelled graphs of planes on one smooth cubic

Let $k$ be infinite. Fix finitely many projective types and closed binary relations between them. Suppose the types are finite disjoint unions of closed subschemes of $\mathbb P^n_k$. Allow unary conditions as well.

**Theorem.** There is a single smooth cubic $Y/k$ with the following properties.

1. Its entire scheme $F$ of largest planes is a disjoint union of copies of $\mathbb P^n_k$.
2. Let $f$ be the vector dimension of the common intersection of all largest geometric planes. On $F\times F$ the exact intersection condition
   $$
                         \dim(U\cap V)=f+1
   $$
   defines a closed subscheme, with the usual determinantal rank-stratum structure.
3. Any conjunction in the given language is isomorphic as a solution scheme to the scheme of assignments of largest planes to vertices of a finite simple graph, with this exact intersection condition on every edge. There are **no named planes**. All auxiliary assignments are unique.
4. One can use connected graphs of bounded degree and size linear in the number of variables and written constraints, with constants depending only on the language.

For any fixed finite language of projective types and closed relations of arbitrary arity, the same conclusion holds for some $n$. Indeed use a new type for each relation and the graphs of its projection maps to reduce to binary relations. Each of the finitely many resulting projective types embeds in some common projective space.

The use of equality in the intersection dimension matters. With no constants, a lower bound satisfied by the diagonal would allow constant assignments. In graph terminology the problem here is a homomorphism problem with a projective scheme of colors. For the classical finite-graph setting see [Hell and Nešetřil, *On the complexity of H-coloring*](https://doi.org/10.1016/0095-8956(90)90132-J).

## 1. A bipartite graph of types

We first allow specified types in the input. Replace unary relations by binary ones with a singleton as second argument. Introduce an equality relation on each type if needed. For each ordered binary relation from $S$ to $T$, make a path of types
$$
                       S \;-\; S' \;-\; T' \;-\; T'' \;-\; T,
$$
using private copies for this relation. Put the given relation between $S'$ and $T'$ and equality on the other edges. Use a fresh instance of the three internal variables per occurrence. This works also for $S=T$ or identical argument variables. The resulting simple graph of types is bipartite, with the original types on one side. Each edge between types has just one specified relation. The replacements are isomorphisms on solution schemes by the identity graphs.

To bound input degrees one may first split a variable with many occurrences into one variable per argument occurrence, joined in a chain by equality. This adds only linearly many variables and constraints and gives at most three argument occurrences per variable. Each new equality is treated by the same path construction.

Adjoin one more isolated type $D$ consisting of a singleton. Call all types so far outer types and let their number be $h$. We will identify each by unlabelled graph conditions, even when the corresponding scheme is empty or has no rational point. For an empty type allow a single empty summand.

## 2. Fixing a finite graph by its edges

Take the join $J$ of three odd cycles of lengths $9,11,N$, where $N$ is odd and greater than $2h+13$. The join includes every edge between distinct cycles. Vertices of $J$ serve as singleton types. To each outer type $i$, numbered $1,\ldots,h$, assign a set $A_i$ containing three vertices of each cycle. In cycles of lengths $9,11$ take cyclic gaps $2,3,4$ and $2,3,6$, respectively. In the last cycle use gaps
$$
                            2,\quad 3+i,\quad N-5-i.
$$
All three gaps on each cycle are distinct and at least two. Connect outer type $i$ to every vertex of $A_i$ and to no other vertex of $J$. All these edges and the edges inside $J$ carry full product relations on the indicated types.

Consider first the abstract graph of types, ignoring restrictions on values. Any homomorphism from $J$ into this graph lands in $J$. Each vertex of $J$ lies in a clique of size six. A clique containing an outer vertex has at most two outer vertices by bipartiteness and at most one vertex from each cycle because the chosen triples are independent. Its size is thus at most five.

Every endomorphism of $J$ is an automorphism. The chromatic number of a join adds because the color sets must be disjoint. Here it is nine, and deleting any vertex lowers it since the corresponding odd cycle becomes a path. Hence the endomorphism hits every vertex. A bijective endomorphism of a finite simple graph preserves the whole edge set in both directions. The complement of $J$ has the three cycle complements as its connected components, of distinct orders. Each cycle complement is connected since edges of step two already connect the odd cycle. Thus an automorphism preserves the three cycles and acts by rotations or reflections in each.

Require a copy of $J$ together with one vertex adjacent to the specified $A_D$. This last vertex cannot land in $J$, since no vertex in its own cycle has three neighbors there. If its image is an outer type $j$, the automorphism sends $A_D$ into $A_j$ and hence onto it. The unordered gaps in the last cycle distinguish all the types. It follows that $j=D$. A triple with three distinct gaps is fixed setwise by no nonidentity rotation or reflection. Thus the automorphism fixes all of $J$ pointwise. This entire graph has a unique assignment on the singleton types.

Now requiring an unknown vertex to be adjacent to the indicated $A_i$ in that copy forces it to have type $i$, by the same counting and gap argument. Every value of that type works. For bounded degrees use a private copy of the fixed graph with its $D$ vertex for each variable. If needed connect successive copies by an edge between specified vertices of distinct cycles, which adds no choice or condition.

## 3. Replacing every summand by projective space

For each summand of each type make a vertex carrying a whole copy of $\mathbb P^n$. Include one such vertex for each of the singleton types, using a chosen rational point as its prescribed closed subscheme. Between vertices of distinct adjacent types use the original relation restricted to those two summands and viewed as a closed subscheme of $\mathbb P^n\times\mathbb P^n$. Use no edges within an original type. In particular the full edges added in Section 2 impose membership in the original embedded subschemes at both ends.

Every allowed edge projects to an edge of the abstract graph, so Section 2 applies. Every input vertex is incident to at least one of the added edges, forcing the required embedded subscheme scheme-theoretically. On each choice of summands the resulting equations are exactly the specified relation ideals together with these membership ideals. Summing over the open and closed choices of summands recovers the original solution scheme. The copy of $J$ and its extra singleton are reduced points, so this uniqueness includes nilpotent bases.

## 4. Realizing the graph on planes

Apply Sections 1–4 of [Intrinsic incidence](IntrinsicIncidence.md) to the resulting simple graph of projective spaces, omitting the private tags there. Increase the common dimension $s$ of its assigned spaces until **each** vertex has at least two private fixed coordinates. This is done before choosing $r$ and $f$ in that construction, so the restriction and smoothness estimates apply as stated. The full largest-plane scheme is then the indicated disjoint union of projective spaces. The common space is precisely the coefficient space $k^f$ because nonadjacent vertices with disjoint assigned spaces occur, for example two nonadjacent cycle vertices.

On a pair in the same component the private coordinates give intersection dimension at least $f+2$. On distinct components the construction gives intersection dimension at most $f+1$. The rank-stratum test is therefore empty on the former open and closed pieces, and the closed excess-intersection condition on the latter. On distinct components the maximal minors after removal of the common space generate exactly the prescribed edge ideal, by the single remaining column in [Intrinsic incidence, Section 2](IntrinsicIncidence.md). Hence the exact test is closed on the whole product and implements precisely Section 3. This proves all assertions. $\square$
