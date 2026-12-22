# Evasiveness from one block of identical neighbourhoods

Let $P$ be an increasing isomorphism-invariant property of simple graphs of order $n$. A block of $b$ false twins is an independent set of size $b$ with identical neighbourhoods.

**Theorem.** Suppose $b\ge2$ is a power of two, $m=n-b+1\ge k\ge 2$, and $P$ accepts a $k$-clique with the remaining vertices isolated. Suppose that **only on graphs containing a block of $b$ false twins**, $P$ agrees with the test for a $k$-clique. Then every deterministic decision tree for $P$ needs all $\binom n2$ queries in the worst case.

For example take $k=3$ and $b$ the largest power of two at most $n-2$. Accept triangles or any one of an arbitrary collection of triangle-free subgraphs of order $n$ and independence number below $b$. This extra acceptance cannot affect the tests. For $n=5t$ with $b>2t$ include the balanced independent blow-up of a five-cycle with parts of size $t\ge2$. It maps to a five-cycle with isolated vertices added, which is rejected. Thus the property need not be increasing under homomorphisms.

## 1. Switching a matching

Work over $\mathbb F_2$ with augmented chains in face-cardinality grading. Write $\Delta$ for the complex of graphs rejected by an arbitrary increasing property $P$. Use a complete rooted binary tree with $b=2^h$ leaves as a block, fixing all outside vertices. Its tree automorphism group is a 2-group. Each outside vertex contributes one possible orbit of attachments to the block. Each outside edge is its own orbit. Inside the block the $h$ orbits are given by the depth of the least common ancestor. Let $e_1$ be the bottom sibling matching and $e_2,\ldots,e_h$ the other internal orbits.

For $S\subseteq\{1,\ldots,h\}$ let $X_S$ be the complex of choices of outside edges and attachments that give rejection when precisely the internal orbits in $S$ are present. Allow the void complex. **If $\Delta$ is acyclic, then for every $S$ omitting 1 the inclusion**
$$
 X_{S\cup\{1\}}\hookrightarrow X_S
$$
**is a homology isomorphism.**

Indeed for $i\in S$, switching out orbit $i$ for orbit 1 preserves rejection. Read the bit positions of the leaf addresses from top to bottom and mark a position if its edge orbit is selected. Replacing any adjacent pattern $10$ by $01$ gives, up to permutation, a subgraph. Interchange those two bit coordinates on the new graph. A pair first differing at the second of them then first differs at the first, and pairs first differing elsewhere retain their first difference. To move one mark to the vacant bottom position while retaining the others, slide the lowest mark down to the bottom, then slide the next one into its place and continue up to the chosen mark. Outside incidences are unchanged. This proves the replacement property by monotonicity and symmetry.

By Smith theory the fixed complex of orbit choices is acyclic. See the [fixed-set conventions](../ExactObservationTheorems/Graphs.md) and [Miller](https://arxiv.org/abs/1306.0110). Write its chains as sums of exterior monomials $e_S$ times chains from $X_S$. Replace each $e_i$ for $i>1$ by $e_i+e_1$. This triangular change of basis preserves the chain space by the replacement property. Terms with two copies of $e_1$ vanish. The internal boundary contracts with the all-ones covector, hence kills every new basis vector except $e_1$. The external boundary commutes with the change of basis. For each monomial in the changed vectors other than $e_1$, the summands with and without $e_1$ therefore form the shifted mapping cone of the displayed inclusion. All summands must be acyclic. This proves the isomorphisms.

## 2. A cone criterion

Identify the outside choices with graphs on $m$ vertices by contracting the block to one marked vertex $v$. Suppose that $X_\varnothing$ has nonzero reduced mod-two homology, and that for one fixed outside vertex $w$ every member of $X_{\{1\}}$ stays in $X_\varnothing$ after adjoining the edge $vw$. Then the inclusion factors through a cone, or its source is void. In either case it cannot be a homology isomorphism. Thus $\Delta$ has nonzero reduced mod-two homology and the decision-tree bound follows by [Kahn, Saks and Sturtevant](https://doi.org/10.1007/BF02579140).

In the theorem, contracting false twins preserves clique number, so $X_\varnothing$ is exactly the $K_k$-free complex on $m$ vertices. Its homology is nonzero by the [homomorphism theorem](../ExactObservationTheorems/Graphs.md). If joining $v$ to $w$ creates a $k$-clique, its other $k-2$ vertices were neighbours of the block and form a clique. A single edge of the sibling matching would already complete them to a $k$-clique. This contradicts rejection in $X_{\{1\}}$. The argument includes $k=2$, for which the matching layer is void.

## 3. Colouring and dimension tests

Let $Q$ be a property increasing under homomorphisms, nonconstant at order $m$. Suppose $P$ agrees with $Q$ on the false-twin test graphs, and accepts whenever $Q$ accepts on the graphs with that block replaced by the sibling matching. These are the only required samples, apart from monotonicity and symmetry. In fact $P$ may be completely arbitrary under those constraints on graphs without a transitive module of size $b$.

The conclusion holds for every increasing Boolean combination of the following tests as $Q$.

* Containing a prescribed clique.
* Failure of a colouring by $t$-element sets from $c$ colours, with disjoint sets required on edges.
* Failure of an assignment of complex $t$-planes in dimension $c$, with orthogonality on edges.
* Exceeding a threshold of fractional chromatic number or projective rank.

Indeed the contracted test for $X_\varnothing$ is just rejection by $Q$, since duplicating an independent twin preserves the homomorphism class. Hence its homology is nonzero. Suppose the matching graph is rejected by $P$, so is also rejected by $Q$. Each individual test false on that graph remains false when the block is replaced by $v$ and $vw$ is added. For cliques use Section 2. For set colours, two adjacent siblings supply disjoint sets whose union has size $2t$ and avoids every common neighbour's colours. Removing the colours at $w$ leaves at least $t$ choices for $v$. For subspaces take the orthogonal direct sum of the siblings' planes and intersect with the orthogonal complement of the plane at $w$. At least $t$ dimensions remain. Taking infima of $c/t$ proves the parameter versions as well. Monotonicity of the Boolean combination now proves the cone criterion.

## 4. A strictly local comparison with the original theorem

More generally suppose that at order $n$ the implication
$$
 P(G)=1,\quad G\to H\quad\Longrightarrow\quad P(H)=1
$$
is known only when **both** graphs admit a module of size at least $n/3$ on which the internal graph is obtained by successive complete joins or disjoint unions of two identical copies starting at one vertex. A module means every outside vertex sees all of it or none of it. Assume $P$ nonconstant. Then $P$ is evasive.

Extend the accepted sample upwards under homomorphisms to a property $Q$ at all orders. It agrees on the sample, which includes the complete and empty graphs (take the largest power of two at most $n$). In fact every graph of order $n$ is allowed as the receiver in the definition of $Q$, and the implication ensures agreement on sampled receivers.

Apply the [homomorphism proof, Sections 1–4](../ExactObservationTheorems/Graphs.md) to $Q$. Its first block can always have size at least $n/3$. Write $k$ for its least accepted clique order. For $k=2$ the single-edge graph is sampled for $n\ge4$ by using the largest power of two at most $n-2$ among the isolates (it exceeds $(n-2)/2$ and works also for $n=4,5$), and for $n=2,3$ singleton modules suffice. For $k=n$ the graph missing one edge is sampled by using the other $n-2$ vertices in the same way. Thus these endpoint answers transfer to $P$ by monotonicity.

Otherwise write $L<k\le2L$ as there. When $n\ge 2L+k-1$ take the largest power of two at most $n-k+1$ instead of $2L$. It is at least $2L$, exceeds $n/3$ since $b\ge k$ and $n-k+1<2b$, and still leaves $n-b+1\ge k$, so the same void-layer contradiction works. In the remaining range $n<2L+k-1$, the order is less than $4L$. For $k\ge L+2$ the block of size $L$ is used only when $n<k+L\le 3L$, and otherwise the size is $2L$. For $k=L+1$ put $L=2q$. The block of size $q$ is used only for $n<k+q=3q+1$, and otherwise the blocks have size at least $2q$ with $n<6q$ (including the exceptional order four). Thus each initial fixed complex used in the contradiction is identical for $P$ and $Q$. In the second fixed-set argument the pair itself was already obtained from the first fixed complex. All its smaller-order deductions can therefore be made entirely with $Q$. Acyclicity of the rejected complex of $P$ yields the same contradiction.

The sample is small. A fixed module of size $s\ge n/3$ with its internal edges fixed leaves only $\binom{n-s}2+n-s$ freely chosen bits. Choosing and ordering its vertices and choosing the levels costs $O(n\log n)$ bits. Thus a fraction at most $2^{-\Omega(n^2)}$ of all labelled inputs suffices for the homomorphism comparison.
