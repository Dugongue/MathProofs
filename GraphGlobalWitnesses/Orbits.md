# Recursing on candidate orbits with coupled actions

Use the notation of [Counting](Counting.md). Handle empty graphs and unequal orders directly. We describe one instantiation of its uniform verifier. No orbit, subgroup, partition or recursive choice is guessed in addition to the comparison. In particular the word count does not sum over successful decompositions for the same map.

## 1. Cutting paired sets

Fix a polynomial-time integer threshold $W\ge 1$ with $\log^3(W+2)=O(\log(n+2))$. For instance, use $2^{b\lfloor\sqrt[3]{\lfloor\log_2(n+1)\rfloor}\rfloor}$ for a fixed positive integer $b$. Fix deterministic polynomial-time partition rules as follows. A rule may inspect both graphs, the current sets $U\subseteq X,V\subseteq Y$ and their orders, but it sees no matching within them. At the root use all vertices. Given a true comparison $f$ with $f(U)=V$, do the following.

1. If $|U|\le W$, keep $(U,V)$ as a final pair.
2. Otherwise choose a proper subdivision $\mathcal A$ of $U$ and any partition $\mathcal B$ of $V$. On the disjoint union of these two lists of parts join $A$ to $B$ for each $x\in A$ with $f(x)\in B$.
3. Each connected component gives a pair of matched unions. If the source union has size at most $W$, keep this pair. For every larger component recurse **separately on each** $(A,f(A))$ in it.

Every recursive call decreases size. Disjointness at a fixed depth gives polynomial total work. The final pairs partition the two sides. Let $\mathcal R_f$ denote the source partition and let
$$
 H_f=\{h\in G:h(R)=R\text{ for all }R\in\mathcal R_f\}.
$$
Then $C_f$ is exactly the set of comparisons respecting all these final pairings.

**Proposition 1.** This rule satisfies (1) of Counting.

**Proof.** Suppose $g=fh$ with $h\in H_f$. At any common call, each old component is preserved on the source as a union of final cells. New edges stay within old components. A small component can only split, with all new pieces still small. In a large component each separate $A$ is itself a union of final cells, so $g(A)=f(A)$ there. All incidences in that component remain unchanged. Its child calls have the same paired sets, hence the same local rules. Induction shows that $\mathcal R_g$ refines $\mathcal R_f$, proving the claim. Only preserving the large union would not justify the induction. $\square$

**Computing the full subgroup.** Give distinct names to the final cells, retaining any old colors. Begin with the product of the symmetric groups of the resulting color classes. For each ordered rectangle of classes, impose preservation of its adjacency string under the projection of the **current** group. This is string stabilizer on at most $W^2$ positions, polynomial here by the [string bound and rectangle lemma](../GraphPinsAndAmbiguity/History.md). Replace the current group by the inverse image of the stabilizer. This uses the kernel on that rectangle and lifts of stabilizer generators, obtainable by point stabilizers in the simultaneous action on vertices and positions. Each step preserves exactly the constraints already imposed and adds the next one. Thus no individual cell action is assumed to lift independently. This also explains why the threshold depends on the ambient input order even deep in the recursion.

The ambiguity estimates (2) and (3) now involve the single index of the **joint** stabilizer. For example one may choose the parts from orbits of available subgroups on the two sides, also using orbits of setwise or pointwise stabilizers computed when available. If the root parts are subgroup orbits, every matched union is within one true orbit pair. Those true partitions need never be recovered.

## 2. Keeping the short bound

For the short version choose $K$ as in (4) of Counting. If a $K$-orbit is larger than $W$, use the default two-sided join of Counting with $A\ge K$ instead on this input. This decision precedes guessing and the short bound remains valid. Otherwise require every source subdivision to consist of unions of $K$-orbits. This is possible since $|U|>W$ at a subdivision and $U$ is a union of such orbits by induction. For instance use a computed coarsening if proper and the orbit partition itself as backup. Then $K\le H_f$ at every comparison. This gives the same unrestricted (4), with the orbit estimates below on the recursive branch. Using $K=1$ and full words is always an option for the recursive rule without that short bound.

## 3. Global counts without multiplying the cuts

For a positive input let $\Pi_f$ be the partition of the disjoint union of both vertex sets into the final matched pairs, regarding each pair as a single set. Put $\Lambda=\bigvee_f\Pi_f$ (connected components under all within-block identifications), and let $E$ be the rational span of all the block indicators of all $\Pi_f$. The following elementary bound will also be useful for repeated components. Write $B_i$ for a Bell number, with $B_0=1$.

**Lemma 2.** For any nonempty family of partitions of a common nonempty finite set, with $\Lambda,E$ defined as above, put $\nu_L=\dim(E|_L)$ for $L\in\Lambda$. The number of distinct partitions is at most
$$
       \prod_{L\in\Lambda}B_{\nu_L}
       \ \le\ B_{1+\dim E-|\Lambda|}. \tag{5}
$$
Indeed each indicator is supported within one $L$, so the dimensions add. On $L$ choose $\nu_L$ coordinates giving injective restriction on the space. Each block in $L$ meets those coordinates and its trace there determines it. For the last inequality glue one distinguished coordinate from each list to a common point, taking the induced partition. Restriction recovers all lists. The same argument permits a coarser known $\Lambda$ and local superspaces of the indicator spaces.

Two maps with the same $\Pi_f$ have the same coset of comparisons respecting those pairings. Thus (5) bounds the number of accepted words. In particular $h=\dim E-|\Lambda|$ polylogarithmic gives quasipolynomial ambiguity, and $h\log(h+2)=O(\log(n+2))$ gives polynomial ambiguity. This is one global excess dimension even if many recursive tests were made. The case $h=0$ gives one word.

## 4. Sharper count for a coset of occurrence matches

The following applies to the root incidence partition when no component needs cutting, or to the occurrence matches of [Trees](Trees.md). A fixed list of packets covers the disjoint union of source and target occurrences, with one packet label per occurrence. A packet may have occurrences on either or both sides. Suppose the allowed bijections $\sigma$ of occurrences form a nonempty coset of a permutation group. Make a partition $\Pi_\sigma$ of the packet labels by identifying the labels at matched occurrences and taking connected components. Use $E,\Lambda$ for this family on labels. With
$$
 m=\min_\sigma |\Pi_\sigma|,\qquad d_*=\dim E-m,\qquad h=\dim E-|\Lambda|
$$
one has
$$
             d_*\le h\le 2d_* . \tag{6}
$$
Consequently the count is at most $B_{1+2d_*}$, with no power of $m$. Compare the [general partition estimate](../GraphActionsBeyondPrimitivity/Packets.md) for families not assumed to come from cosets.

**Proof.** Extend scalars to the reals. For a vector $x$ on labels let $u(x),v(x)$ copy its entries to source and target occurrences. Write $D_\sigma x=u(x)-\sigma^*v(x)$ using pullback. Its kernel is exactly the span of the block indicators for $\Pi_\sigma$, contained in $E$. In $E$ the common kernel consists of all $\Lambda$-constant vectors, since indicators of $\Lambda$-blocks are sums of indicators from any one partition. Thus on the quotient by this common kernel,
$$
           \|x\|_*^2=\mathbb E_\sigma \|D_\sigma x\|^2
$$
is an inner product norm in dimension $h$.

Identify the two occurrence sets by one fixed match. Then the pullbacks range uniformly over an orthogonal group of permutation matrices. Decompose the two vectors into their common fixed-space and perpendicular parts. The average action is orthogonal projection onto the fixed space, by invariance and self-adjointness of the average. The mean squared difference is the squared difference of the fixed parts plus the sum of the squared lengths of the two perpendicular parts. Any single squared difference is at most twice this mean. Hence every induced $D_\sigma$ has squared operator norm at most two. Its rank is $\dim E-|\Pi_\sigma|\le d_*$. Summing squared images of an orthonormal basis and averaging gives $h\le 2d_*$. The other inequality follows from $|\Lambda|\le m$. $\square$

For a single root cut take the source and target parts as distinct packet labels, and use **all** true comparisons. The label and vertex formulations agree by copying to the nonempty parts. If both sides' parts refine true orbits and all true orbits have size at most $W$, no oversize components are possible. The estimate requires neither independence of different orbit permutations nor a solver for their quotient. The coset hypothesis in (6) concerns the full family before filtering. It is not assumed for an arbitrary subset of surviving matches or for the final partitions after adaptive cuts.

**Visible upper spaces.** One may enlarge the occurrence coset to a known one. Within each component of all possible packet edges for that coset, take variables on its labels. On each source orbit of the acting group equate the sum of copied variables to the sum on its image under one match. An orbit pair uses labels in a single component, since every source occurrence can meet every target occurrence there in its orbit pair. The rational nullspace contains every applicable indicator. These superspaces in (5) are computable by orbit traversal and linear algebra. They need not give the same numerical bound as (6).
