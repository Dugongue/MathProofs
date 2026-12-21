# Recovering an arbitrary graph from the number of maximum zero-error codes

The numerical optimum can be constant on a large family while the number of optimal solutions recovers the full input up to isomorphism. We give a conversion using connected bipartite graphs. The auxiliary graphs may have arbitrarily large girth.

For a graph $B$, let $C(B)$ be its corona with one leaf per vertex. Write $AX$ for the strong graph product, $\alpha$ for independence number and $M(A,X)$ for the number of maximum independent sets of $AX$. All graphs are finite and simple.

**Theorem.** Fix $g\ge3$. Let $B$ be connected bipartite with both parts of order $n\ge1$. Use auxiliaries $X$ that are connected bipartite of girth at least $g$, with both parts of order $l$ and every edge contained in some perfect matching. Then
$$
\alpha(C(B)X)=2nl
$$
for every such $X$. Nevertheless the function $X\mapsto M(C(B),X)$ on just these auxiliaries determines $B$ up to isomorphism among balanced connected bipartite graphs of that order.

Every graph of a given finite order can be encoded faithfully by such a $B$ of a common order depending only on the input order. Thus the testing mechanism applies to arbitrary graphs even though every tested optimum depends only on the orders.

## 1. Counting the optimal codes

Write $X_L,X_R$ for the two parts of an auxiliary. For each edge of $X$ the two code fibers in $C(B)$ are disjoint and anticomplete. Together they contain at most $2n$ vertices, since each original vertex and its private leaf form a pair that contributes at most one. Summing over a perfect matching proves the upper bound. Taking all leaves on every site of $X_L$ proves equality.

In a maximum code every edge saturates this bound, by choosing a perfect matching through it. Thus for each original vertex $v$ of $B$, precisely one endpoint of every edge of $X$ carries either $v$ or its private leaf. Connectedness forces the sites carrying that pair to be exactly one full side of $X$. This partitions $V(B)$ into a set $S$ assigned to the left and its complement $T$ assigned to the right. At a left site choose an independent subset of $B[S]$ whose original vertices are used, with the other assigned pairs using their leaves. At a right site use $B[T]$ in the same way. Across an edge the two chosen subsets must have no edge between them in $B$.

Form a bipartite target $Q_{S,T}$ with these two families of independent subsets as its parts and with that compatibility as its adjacency. The empty set in either part is universal to the opposite part. Writing $h(F,Q)$ for the number of side-preserving homomorphisms of bipartite graphs, the preceding bijection gives
$$
M(C(B),X)=\sum_{S\sqcup T=V(B)} h(X,Q_{S,T}).
\tag{1}
$$

## 2. Removing the auxiliary restrictions

Suppose two inputs have equal measurements on the stated tests. We show equality of the sums on the right of (1) on every balanced bipartite graph, including disconnected ones.

Start with any balanced bipartite $F$ with $b$ vertices per side. Add $a\ge b+2$ new vertices to each side, joining every new vertex to all vertices of the opposite side. Call this graph $F_a$. It is connected, and each edge belongs to a perfect matching. Indeed fix that edge, match remaining old vertices to distinct opposite new vertices, then match the unused new vertices. Each edge also has an alternative incident edge, so can be omitted by some perfect matching.

Replace every edge by a path of common odd length $2r+1$. This preserves balance and the property that each edge belongs to a perfect matching. A path corresponding to a matched edge uses the alternating matching covering both endpoints, and a path corresponding to an omitted edge uses the other alternating matching on its interior. Consequently for large $r$ these are allowed tests. If $P$ is the rectangular adjacency matrix from left to right of a target, summing over the interior of such paths replaces $P$ on an original edge by $P(P^{\mathsf T}P)^r$. By singular value decomposition each entry is a finite linear combination of $\lambda^r$ with $\lambda>0$, valid also at $r=0$ since zero singular values contribute nothing. The same is true of the whole finite sum in (1). Equality for all sufficiently large consecutive $r$ implies equality at zero by Vandermonde inversion. This establishes equality for $F_a$.

Fix a homomorphism from $F$ into a particular $Q_{S,T}$. The allowed images of the new left vertices form a set $U$ of left vertices adjacent to all old right images. Define $V$ analogously on the right. Each contains its side's universal empty set. The extension count to $F_a$ is
$$
\sum_{D\subseteq U}\left(\sum_{J\subseteq D}(-1)^{|D|-|J|}|J|^a\right)
\left|V\cap\bigcap_{x\in D}N(x)\right|^a.
\tag{2}
$$
Here $D$ is the exact set of new left images. The usual formula at $a=0$ gives one, with $0^0=1$. To use only positive bases for extrapolation we must justify that the zero-base terms can be discarded at zero as well. Their total coefficient is $\sum_{D\subseteq U}(-1)^{|D|}=0$, since $U$ is nonempty and the last cardinality is always positive. Thus (2) really is a sum of positive-base exponentials valid through zero. Equality of the sums for all large $a$ now yields equality at $a=0$. This proves the assertion for arbitrary balanced $F$.

## 3. Selecting the two proper bipartitions

Adjoin $a$ isolated vertices per side to the balanced graph $F$. This multiplies the term for $S,T$ by
$$
\left(i(B[S])\,i(B[T])\right)^a,
$$
where $i$ counts all independent sets. The base is at most $2^{2n}$, with equality exactly when both $S,T$ are independent. Divide by $2^{2na}$ and take $a$ to infinity. Connectedness of $B$ leaves just the two orientations of its bipartition $L,R$. We have proved equality between the two inputs of
$$
h(F,Q_{L,R})+h(F,Q_{R,L}).
\tag{3}
$$
The same equality holds for every bipartite $F$ by adding isolated vertices on its smaller side to make it balanced. Each such vertex contributes the common factor $2^n$ to both terms.

For connected $F$, the expression in (3) is the side-preserving homomorphism count into the disjoint union of the two oriented targets. By multiplication this gives counts into the union on disconnected tests as well. These determine the union up to a side-preserving isomorphism. Indeed partition maps according to their equality partitions on the two sides. Subtracting contributions from smaller quotients recovers injective counts inductively, merging parallel edges if necessary. Testing the two unions themselves gives injective homomorphisms both ways and therefore an isomorphism by equality of orders and edge counts. Each oriented target is connected because of the two universal empty vertices. Hence we recover $Q_{L,R}$ up to exchange of sides.

## 4. Inverting the subset construction

In $Q_{L,R}$ the left vertices are all subsets of $L$ and the right vertices all subsets of $R$. For a left vertex $S$ its neighborhood is the intersection of the neighborhoods of the singletons it contains, with the empty intersection interpreted as the full opposite part.

For any occurring neighborhood $U$ on the left, the number of left vertices whose neighborhoods contain $U$ is therefore
$$
2^{\,\#\{v\in L:N(\{v\})\supseteq U\}} .
$$
Taking the binary logarithm and subtracting previously recovered counts for strictly larger neighborhoods gives the number of singletons of neighborhood exactly $U$. Do this on both sides. Between two classes of identical neighborhoods adjacency is uniform, so the singleton classes with their computed multiplicities recover compatibility of the original vertices across the two sides. Complement that bipartite adjacency to recover $B$.

## 5. Encoding arbitrary graphs at a common order

For a graph $G$ on $r\ge1$ vertices with $e$ edges, put $b=r^2+r+3$. Take $b$ left and $b$ right vertices. Designate $r$ left vertices as the input vertices. Use $e$ right vertices to record the edges by joining each to its two endpoints. Join all remaining right vertices to all left vertices. This is balanced and connected. If $e>0$, exactly the right side contains degree-two vertices, since $b-e>2$. They identify the incidences. Left vertices incident with no recorded edge include the padding and the original isolated vertices. Restore the number of original isolated vertices from the specified $r$. If $e=0$ the graph is complete bipartite and the input is edgeless. This is a faithful encoding with common $b$ and hence common optimal values on the entire test family.

All extrapolations in this proof concern finite exponential sums. They are used for exact identification and provide no claim of computational efficiency.
