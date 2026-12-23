# Bounding all corrections and recovering the matrix

**Theorem.** Let a fixed ordinary MSO transduction from a host class supply bipartite matrices of clique-width tending to infinity. Suppose some fixed $k$ has the following property. For every fixed sample size, eventually every submatrix with at most that many points in total has a parity factorization of load $k$. Then the host MSO-transduces all finite graphs.

We allow fixed finite copying and unary parameters. A load-$k$ parity factorization assigns each row and column a set of at most $k$ labels and gives each entry by the parity of the intersection size. There are no assumptions on the co-occurrence of labels or on compatibility of the factorizations of different samples.

Assume nonuniversality. Use the hierarchy $F_0,\ldots,F_k$ and the local consequences in [Parity](Parity.md), in particular the following assertion. Given a bound on the number of actual columns queried by a Boolean test, if the test vanishes on $F_{r+1}$ then it passes only boundedly many distinct words of $F_r$. This assertion holds uniformly for all tests with that bound on all sufficiently late matrices, even when their choice depends on advice.

## Suppression by intersections

Suppose $P$ is an available sort of points and $\mathcal A$ is a definable family of distinct subsets of $P$. Suppose every $q$ distinct points of $P$ belong together to at most $t$ members. Here and below definability of a family means an MSO predicate on individual sets. Members need not have names.

Consider operations on subsets of $P$ specified by a bounded list of other points for each $p\in P$, simultaneously definable with unary advice. Each operation has the form
$$
 \Phi(A)=\{p\in A \mid \text{the list for }p\text{ misses }A\}
$$
A fixed composition of such operations leaves only boundedly many points in every member of $\mathcal A$. It fixes all singletons and the empty set.

To see this, use the [naming theorem for bounded intersections](Overlap.md). Consider the family of intersections of $t$ distinct members of $\mathcal A$, for $t\ge1$. Any two distinct intersections share fewer than $q$ points, since the two witness lists together contain at least $t+1$ different members. Hence all intersections of size at least some fixed $L\ge2$ can be named simultaneously. Their incidence graph excludes a fixed biclique by the intersection bound, so under nonuniversality it admits a bounded-outdegree orientation definable with unary advice by the [sparse orientation argument](Foundations.md). Choose two distinct points at each named intersection using the same flag method. In detail, oriented edges are selectable by unary flags at their tails indexed by the distinguishing colors of their heads. The edges for each of the two choices thus admit simultaneous flags regardless of direction.

Whenever $p$ is directed toward an intersection, put one of its two chosen points different from $p$ on the list for $p$. The list length is bounded by the outdegree bound $d$. Any set containing a whole named intersection retains at most $d$ points of that intersection after the operation, since surviving incidences must be directed out of the intersection. Therefore any $t$ distinct members of the **image family** meet in at most $\max(d,L-1)$ points. Indeed choose their distinct preimages. Their intersection was either small or named, and all the images are subsets of their preimages. This gives a new multiplicity bound $t-1$ on sets of $\max(d,L-1)+1$ points. The image family is again definable by existentially choosing a preimage. Iterate, using the new thresholds, down to multiplicity zero, where sizes are bounded.

The operations in this argument are composed in order. More precisely, the resulting transformation is a fixed composition of operations of the displayed form. It is this composition that we use, without requiring it to admit a single list representation. It never adds a point, fixes singletons and the empty set, and its output at any point depends on boundedly many input bits, by multiplying the bounds at the finitely many steps.

## Pruning through all earlier levels

Follow the elimination in [Parity](Parity.md), with one modification at each step. Let $U$ denote the current transformation on words. At step $s$ its images on all levels above $s$ vanish. Name the distinct nonempty supports $\mathcal D$ of $U(F_s)$ and form the tests $g_D$ there. Each test on $U(x)$ depends on boundedly many original coordinates of $x$, with a bound independent of the word. Write
$$
 A(x)=\{D\in\mathcal D:g_D(U(x))=1\}.
$$
On $F_s$ these sets have size at most one. Moreover they are exactly the singleton naming $U(x)$ when the latter is nonzero, and empty otherwise.

Descend through $r=s-1,s-2,\ldots,0$. Suppose the current sets $A(x)$ have size at most $b$ on $F_{r+1}$, starting with $b=1$. For any $b+1$ distinct names, the conjunction testing their simultaneous presence in $A(x)$ depends on boundedly many original positions and vanishes on $F_{r+1}$. By the local assertion above, only boundedly many distinct words of $F_r$ pass this conjunction. Consequently the family of distinct sets $A(x)$ for $x\in F_r$ has bounded multiplicity on $(b+1)$-subsets. It is definable since the words are represented by tuples. Apply the preceding suppression construction to this family, and replace $A(x)$ for **all** inputs $x$ by the resulting transformation of $A(x)$. The sizes are now bounded on $F_r$. Previous bounds persist, all singleton and empty values are unchanged, and each membership test still queries only boundedly many original positions. This proves the induction.

Denote the final sets by $A_s(x)$, retaining the advice at each step. Update
$$
 U'(x)=U(x)+\sum_{D\in A_s(x)}1_D .
$$
This annihilates $F_s$ and all higher levels. Each output position still depends on boundedly many input positions, since dictionary membership has bounded point multiplicity. The global sum has boundedly many terms on $F_0$ as well. The transformation fixes zero. This justifies the next elimination step. There are only finitely many steps, and each new bound is fixed on a tail of the sequence before the next local assertion is applied.

## Recovery

Keep one representative of each original row word by a unary mark. Restoring copies of identical rows preserves bounded clique-width, since a row leaf in an expression can be replaced by a disjoint union of copies of its label. We may refine construction labels by the side tags to ensure this replacement on the row side alone.

Start the modified elimination at $s=k-1$ with the identity, since $F_k$ has no nonzero word, and stop after $s=1$. Write $T$ for the final transformation and $\mathcal D_s$ for each step's dictionary. On representative rows the relation $T(x)(a)=1$ has bounded column degree by the local assertion at level zero, since each coordinate test vanishes on $F_1$. For each $s$ retain two more relations, the row-to-name relation $D\in A_s(x)$ of bounded row degree and the column-to-name relation $a\in D$ of bounded column degree. These are all simultaneously MSO-transduced on a common tagged domain. For $k=1$ there are no dictionaries and the same residual argument applies.

Form a single undirected graph by taking the union of these relations, with separate unary tags for the two original sides and each dictionary. The tags of the endpoints identify each relation. Orient each edge from the side with bounded degree in that relation. Since there are only boundedly many relations, the total outdegree has a uniform bound $w$. A square biclique of side $2w+1$ is impossible by counting its edges against the total outdegree of its vertices. Thus this transduced graph has bounded clique-width by the [weakly sparse theorem](Foundations.md) under nonuniversality. It recovers the matrix on representatives by
$$
 M(x,a)=T(x)(a)+\sum_{s=1}^{k-1}\sum_{D\in A_s(x)}[a\in D].
$$
This is the telescoping sum of the updates and only bounded sums occur. Hence ordinary MSO suffices. Closure of bounded clique-width under fixed interpretations with finitely many unary colors now gives bounded clique-width of the representative matrices, a contradiction. This proves the theorem.
