# Preserving binary constraints while forcing small vertex separators

Howe, Huffman, Kohlmeyer and Kruer [1] gave a negative answer to [Erdős problem 1068](https://www.erdosproblems.com/1068) using a tree of histories. We adapt their construction to an arbitrary target graph and an arbitrary infinite cardinal. A single graph preserves simultaneous solvability of all systems of binary constraints with small domains on the target.

## Statement

Fix an infinite cardinal $\kappa$ and a simple graph $H$ on $I=\kappa^+$. There is a simple graph $G$ of order $2^\kappa$ and a surjective homomorphism $\pi:G\to H$ with the following properties.

* Every subgraph of $G$ on at least $\kappa$ vertices can be disconnected by removing fewer than $\kappa$ vertices.
* Choose any nonempty sets $D_i$ of size at most $\kappa$, and for each edge $ij$ of $H$ prescribe any relation $R_{ij}\subseteq D_i\times D_j$, transposed on reversing the edge. A choice of one value at every vertex satisfying all edge relations exists on $H$ if and only if one exists on $G$ with the domains and relations pulled back by $\pi$. Moreover every solution on $G$ yields a solution on $H$ using only values appearing in the corresponding fibers.

In particular $\chi(G)=\chi(H)$. Pullback gives the upper bound. A coloring by at most $\kappa$ colors descends by using inequality on each edge, and if more colors are needed the upper bound $\kappa^+$ leaves only one possibility. For $\kappa=\aleph_0$ and $H$ complete this recovers the counterexample in [1]. The target can instead impose forbidden odd cycle lengths, since an odd closed walk in $H$ contains an odd cycle no longer than the walk.

## Construction

Take a set $A$ of size $2^\kappa$, labels $L=I\times A^{<\kappa}$ and the tree $L^{<\kappa^+}$ ordered by initial segment. A node $t$ carries an independent set

$$
B_t=\{(t,i,b):i\in I,\ b\in A^\kappa\}.
$$

The cone $C(t)$ is the union of $B_u$ over all extensions $u$ of $t$, including $t$ itself. Write $C(t,i,s)$ for the cone at the child obtained by appending $(i,s)$. All cones, the tree and the whole graph have cardinality $2^\kappa$ by $(2^\kappa)^\kappa=2^\kappa$. Let $\pi(t,i,b)=i$. Fix bijections $\phi_{t,i,s}$ from $A$ onto $C(t,i,s)$.

For $x=(t,i,b)$ and $\alpha<\kappa$ put

$$
y_\alpha=\phi_{t,i,b\upharpoonright\alpha}(b(\alpha)).
$$

Insert the undirected edge $xy_\alpha$ exactly when $i$ is adjacent to $\pi(y_\alpha)$ in $H$. Each edge joins comparable nodes at strictly different heights. From a given vertex there is at most one downward edge into any one child cone, where downward means toward longer sequences.

## Separators

Suppose a subgraph of size at least $\kappa$ survives all smaller deletions connected. Choose a node $t$ of minimum height met by it. The subgraph lies inside $C(t)$ since no path can leave without going below the minimum height. Vertices of different types in $B_t$ cannot connect within the cone. Indeed each child cone contacts the bag only through vertices of its designated type and distinct child cones have no edges between them.

For two bag vertices of the same type $i$ with different histories, choose a nonempty initial segment $p$ of one history excluding the other, of length $\lambda<\kappa$. Delete the vertices of the subgraph belonging to

$$
\{\phi_{t,i,p\upharpoonright\alpha}(p(\alpha)):\alpha<\lambda\}.
$$

The type-$i$ bag vertices whose histories extend $p$, together with the child cones labeled $(i,s)$ with $s$ extending $p$, now have no edges to the rest in the remaining cone. Shorter prefixes give exactly the deleted possible neighbors. Longer prefixes can only lead to the included child cones, which in turn meet no excluded bag vertex. This separates the two vertices.

Thus the subgraph meets $B_t$ in just one vertex $x$. After deleting $x$ the rest must lie in one child cone. But $x$ then has at most one neighbor in the subgraph. Removing that neighbor isolates $x$ with other vertices remaining, a contradiction.

## Simultaneous constraints

Pullback gives one implication. Let $f$ be a valid assignment on $G$. At each node $t$ and type $i$ define

$$
P_i(t)=\{f(x):x\in C(t),\ \pi(x)=i\},
$$

$$
F_i(t)=\{a\in D_i\mid\exists y\in C(t),\ i\sim\pi(y),\ (a,f(y))\notin R_{i,\pi(y)}\}.
$$

Both sets decrease on extension. For a fixed $i$, starting at any node, one can extend it until both sets are constant on all further extensions. Enumerate the at most $\kappa$ membership tests. At each test extend to erase the membership if possible, taking unions at limits and at the end. Once a test is decided in this way its answer persists. All unions are nodes since $\kappa^+$ is regular.

At a stabilized node $t$, the set $P_i(t)\setminus F_i(t)$ is nonempty. Otherwise enumerate the nonempty $P_i(t)$ with repetitions as $a_\alpha$ for $\alpha<\kappa$. Recursively select $b(\alpha)$ so that $y_\alpha$ as in the construction witnesses the incompatibility of $a_\alpha$ in $C(t,i,b\upharpoonright\alpha)$. Stability of $F_i$ and surjectivity of the relevant bijection allow each choice. The completed vertex $(t,i,b)$ is adjacent to every selected witness. Its assigned value occurs in the enumeration, contradicting the constraint at that index.

Finally process $i<\kappa^+$ in order. Extend the current node to stabilize the two sets for type $i$ and take $a_i\in P_i\setminus F_i$ there. Use unions at limits strictly below $\kappa^+$. If $i<j$ are adjacent, $a_j$ occurs on type $j$ in the later cone, hence also in the earlier cone. Since $a_i$ avoided the earlier forbidden set, the pair is allowed. This proves the conclusion without a union at the final ordinal.

## Reference

1. W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, [A counterexample to Erdős problem 1068](https://hexagonmath.org/pdf/2611.00756v1), November 2026.
