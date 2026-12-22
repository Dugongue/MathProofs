# Nonvanishing for every graph property increasing under homomorphisms

**Theorem.** Let $P$ be a property of finite simple graphs such that $P(G)$ and a graph homomorphism $G\to H$ imply $P(H)$. If $P$ is nonconstant on graphs of order $n$, the complex of rejected graphs on $[n]$ has nonzero reduced homology over $\mathbb F_2$ in some degree, allowing degree $-1$. Thus every deterministic adjacency decision tree for $P$ has worst-case depth $\binom n2$.

This applies, for example, to the existence of a homomorphism **from** any specified graph and, by reversing the answer for the query bound, the existence of a homomorphism **to** any specified graph. It also applies to arbitrary monotone combinations of homomorphism-monotone tests, including thresholds of clique number, chromatic number and fractional chromatic number. All tests may be chosen separately at each order. Even a property stated only on order $n$ and increasing under homomorphisms between graphs of that order suffices. Extend it by accepting any graph receiving a homomorphism from an accepted order-$n$ graph.

The conclusion concerns a class of graph properties. For example, existence of a Hamiltonian cycle is not generally increasing under homomorphisms. Bollobás had proved the clique decision-tree result for all orders, as recorded by [Chakrabarti, Khot and Shi](https://doi.org/10.1137/S0097539700382005). The proof below uses mod-two fixed sets and natural relative homology maps.

## 1. A block and its layers

Write $D_s$ for the complex of rejected graphs on $s$ vertices. Put $k=\min\{i:P(K_i)\}$, so $2\le k\le n$. Every graph with fewer than $k$ vertices is rejected. A graph containing $K_k$ is accepted. We use augmented simplicial chains over $\mathbb F_2$, with a face of cardinality $d$ in degree $d$. Thus the complex consisting only of the empty face has homology in degree zero. The void complex has zero chains.

We use the standard Smith fixed-set theorem for finite 2-groups. Acyclicity over $\mathbb F_2$ implies acyclicity of the fixed set. The same implication holds for a relative pair with nonempty subcomplex, by collapsing the subcomplex to a point and applying Smith theory to the quotient. The fixed quotient is the quotient of fixed sets if the subcomplex has fixed points, as it will in our pair application. Equivalently one can apply the relative Smith theorem. For background see [Miller](https://arxiv.org/abs/1306.0110). For a simplicial permutation action the fixed set is realized by the complex of orbit collections with union a face, by taking barycentric coordinates constant on each orbit.

Take a block of $b=2^h$ vertices, $h\ge1$, and $r$ outside vertices fixed pointwise. Act on the block by all automorphisms of the complete rooted binary tree of depth $h$ on its leaves, a 2-group. Between the block and each outside vertex is one edge orbit. Internal edges form $h$ orbits by depth of the least common ancestor. Selecting any $j$ internal orbits gives a graph homomorphically equivalent to $K_{2^j}$. Indeed at each level the operation is either disjoint union or complete join of two identical child graphs. The clique number and chromatic number start at one and are doubled exactly at the selected levels.

Write $G$ for the outside graph and $J$ for the set of outside vertices joined to the block. Let $X_j(r)$ be the complex of choices $(G,J)$ rejected with $j$ internal orbits. Replacing the block by $K_{2^j}$ preserves the answer, since the maps in both directions extend by the identity. Hence
$$
X_0(r)=D_{r+1}\supseteq X_1(r)\supseteq\cdots\supseteq X_h(r).
$$
When $2^j\ge k$ the layer is void.

**Layer lemma.** If $D_{b+r}$ is acyclic, every inclusion $X_{j+1}(r)\subseteq X_j(r)$ induces a homology isomorphism. If $D_{b+r}\subseteq D_{b+r+1}$ is a homology isomorphism under addition of an isolated outside vertex, then all the inclusions of successive layers induce isomorphisms on the relative homology of the corresponding pairs $(X_j(r+1),X_j(r))$, provided Smith theory applies to the pair as above.

**Proof.** In the fixed complex the chains are the direct sum over $j$ of
$$
\bigwedge^j(\mathbb F_2^h)\otimes C(X_j(r)).
$$
The internal boundary is contraction by the all-ones covector together with inclusion into the preceding layer. The remaining boundary operates on the second factor. With original basis $e_1,\ldots,e_h$ change to $e_1,e_2+e_1,\ldots,e_h+e_1$. For each wedge monomial of degree $j$ in the last $h-1$ basis elements, the terms with and without $e_1$ give a shifted mapping cone of $C(X_{j+1})\to C(X_j)$. Every $0\le j<h$ occurs. The splitting commutes with adding an isolated outside vertex and passes to relative chains. Smith acyclicity therefore makes every such cone acyclic. This proves the lemma.

## 2. A reduction to a smaller homomorphism property

Suppose $r<k$ and $a=2^j<k$. Put $t=k-a$ and let $P_a(F)$ be $P(F*K_a)$ where $*$ denotes complete join. This property increases under homomorphisms and its first accepted clique has order $t$.

Then $(G,J)\in X_j(r)$ exactly when $P_a(G[J])$ fails. Indeed, the join occurs as a subgraph after replacing the block by its clique. Conversely, send the outside vertices off $J$ injectively into a clique of size $\max(a,r-|J|)$, reusing the block colours. This maps the whole graph to $G[J]*K_{\max(a,r-|J|)}$. If the maximum exceeds $a$, the target has order $r<k$ and is rejected. Otherwise the target gives precisely the indicated test.

If $2\le t\le r$, the homology of $X_j(r)$ is the homology of the rejected complex for $P_a$ on $r$ vertices shifted by $r$ degrees. To see this, filter the chains by $|J|$. Each subquotient at a proper $J$ is acyclic because at least one edge of $G$ incident to a vertex off $J$ is free, giving a cone. Here $r\ge2$. The only remaining quotient has $J$ full, as claimed.

## 3. Induction

We prove nonvanishing for all $P$ simultaneously by induction on $n$. For $k=2$ only the empty face is rejected. For $n=k$ the complex is the boundary of the simplex on all edges. Indeed any missing edge permits identifying its two endpoints, mapping to $K_{k-1}$. Assume henceforth $n>k\ge3$ and suppose $D_n$ acyclic. Choose a power of two $L$ with $L<k\le2L$.

If $n\ge 2L+k-1$, use block size $2L$. Its final layer is void and $X_0=D_{n-2L+1}$ has nonzero homology by induction. This contradicts the layer lemma.

For $k\ge L+2$ and $n<2L+k-1$, take block size $L$ when $n<k+L$ and $2L$ otherwise. In both cases $k-L\le r\le k-1$. The layer with $a=L$ has nonzero homology by Section 2 and induction. For the larger block this contradicts the void last layer. For the smaller block, $r\le k-2$ makes $X_0$ a nonempty simplex. If $r=k-1$ instead, $X_0=D_k$ is the boundary sphere. The layer with $a=L$ is a proper subcomplex of this boundary, since an outside clique of size $k-L$ with exactly its vertices attached forms a $K_k$ with the block clique, whereas with a one-vertex block it is rejected. More generally this witness works for any layer $2\le a<k$ by using $k-a$ attached clique vertices. It cannot carry the top class of the boundary. Indeed the only nonzero top cycle uses every facet. This again contradicts the lemma.

It remains to consider $k=L+1$. Write $L=2q$. For $k=3,n=4$ a block of size four gives $X_0=D_1$ consisting only of the empty face and a void last layer, a contradiction. For the remaining cases with $n<k+2q$, use block size $q$ if $n<k+q$ and $2q$ otherwise. The size-$q$ option needs $q\ge2$ since $n>k$. We have $q+1\le r\le k-1$ and use the layer $a=q$. As above, if $r<k-1$ the bottom layer is a simplex and if $r=k-1$ the inclusion into its boundary sphere misses the top class.

For $n\ge k+2q$, write $n=4q+m$. By the first reduction $1\le m<2q$. With block size $4q$ the last layer is void. If $m\ge q+1$, use the nonvanishing layer $a=q$ again. If $m=1$, the layer $a=2q$ consists only of the empty face since choosing the single attachment gives $K_k$. We are left with
$$
2\le m\le q.
$$

## 4. A second fixed set in the remaining interval

Return to block size $2q$ and put $s=2q+m$. The bottom layer is $D_{s+1}$. The final layer is $D_s$ with the attachment vertex isolated, since even one attachment to the clique of size $2q$ creates $K_k$. Acyclicity of $D_n$ would therefore force the inclusion
$$
D_s\longrightarrow D_{s+1}
$$
to induce a homology isomorphism.

Apply the relative layer lemma to this pair with a new block of size $q$ among the $s$ old vertices. There are $r=q+m$ old outside vertices and one new outside vertex. The old fixed set contains a single outside edge as a face and is nonempty. Write $Y(u)$ for the final layer with block clique of size $q$ and $u$ outside vertices. The lemma states that
$$
(Y(r+1),Y(r))\longrightarrow (D_{r+2},D_{r+1})
$$
induces a relative homology isomorphism.

Here $q+1\le r\le k-1$, so $Y(r)$ has nonzero homology by Section 2 and induction. Its inclusion in $Y(r+1)$ kills all homology. Indeed each face can be enlarged by the edge from the new vertex to one fixed old outside vertex. The new leaf maps to any neighbour of that old vertex if it has one. If the old vertex is isolated, map the new edge to an internal block edge, keeping the rest of the graph fixed. This is possible because $q\ge2$. Thus the cone stays rejected.

If $r\le k-2$, the bottom pair either consists of two simplices or has $D_k$ as its larger member when $r=k-2$. In the first case its relative homology vanishes, whereas the top pair surjects by the connecting map onto the nonzero homology of $Y(r)$ with a degree shift. In the second case the bottom relative homology is concentrated in degree $\binom k2-1$ in face-cardinality grading. The top pair surjects onto a nonzero group in strictly smaller degree, since $Y(r)$ lies in the simplex on $\binom{k-1}2$ variables and $\binom{k-1}2+1<\binom k2-1$ for $k\ge5$.

Finally if $r=k-1$, the inclusion $D_k\to D_{k+1}$ kills the boundary sphere class, again by adjoining a leaf. For an edgeless old graph the enlarged graph maps to $K_2$. Thus the connecting map for the bottom pair hits the fundamental class of $D_k$. By naturality and the relative isomorphism this class must come from $Y(r)$, impossible since this is a proper subcomplex of the boundary as in Section 3. This completes the induction.

The decision-tree consequence follows from [Kahn, Saks and Sturtevant](https://doi.org/10.1007/BF02579140), since nonevasiveness implies collapsibility of the rejected complex.


## A capacity consequence

Let $G^{\vee l}$ be the OR power on words of length $l$, with two words adjacent when some coordinate pair is adjacent. Consider
$$
 C(G)=\sup_{l\ge1}\omega(G^{\vee l})^{1/l}.
$$
For each $1<c\le n$, both $C(G)\ge c$ and the existence of a finite $l$ attaining at least $c$ in this formula require all $\binom n2$ queries in the worst case. Indeed a homomorphism acts coordinatewise and is injective on each clique. The empty and complete graphs give values one and $n$ already at the first power. This is an exact finite input decision-tree statement, independent of uniform computability of the capacity comparison. By complementing all answers the same query conclusion holds in the usual strong-product independence-number convention.
