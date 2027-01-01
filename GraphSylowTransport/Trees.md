# Local losses on trees, and comparison from one good tree

We extend [Recovery](Recovery.md) to unbounded depth and to a polynomial family of candidate trees. The group can move the tree used by the certificate. We pay the local loss at a single node at a time. The sum of the losses and the number of nodes with nonzero loss are unrestricted.

Use a colored graph or explicit table of fixed arity on $n$ points, with automorphism group $G$ and explicit length $N\ge n$. Logs are binary. Fix a polynomial-time rule listing at most $(N+2)^b$ rooted trees on the points as leaves. The **set** of trees must be carried to the corresponding set by isomorphisms. Its enumeration order need not be invariant. Take unordered children, no unary nodes, and represent each node by its leaf set. Colored trees with intrinsic node colors work too. A list with one invariant tree suffices. For a tree $T$ let $P=G_T$ be the subgroup preserving it. For a node $v$ let $P_v$ be its stabilizer in $P$, and let $P(v)$ be the image of $P_v$ on its $m_v$ children. Define
$$
            t(T,p)=\max_v \left(v_p(m_v!)-v_p(|P(v)|)\right).
$$
Say $T$ qualifies at $p$ if
$$
             \log^3(2p(t(T,p)+1))\le C\log(N+2).               \tag{1}
$$
Use fixed constants, ceiling conventions as in Recovery, invariant input lengths and a fixed polynomial list of primes of polynomial value. Empty and singleton inputs may be handled directly.

**Theorem.** The property that **some one tree qualifies at some one prime** is in UP. On that domain one successful transcript recovers the full $G$, a canonical representative and a map to it. For two inputs on the domain, comparison, noncomparison and exact counts have unique certificates for their correct answers. With just the source on the domain the positive comparison is in promise UP. All algorithms use the same external string results as Recovery, Section 6, and canonization uses the cited canonization result there. The group generation argument itself has no graph algorithm assumption.

## 1. One fixed tree

We first certify $P$ for a fixed $T,p$. Work with permutations required to preserve $T$, so its membership test is included in that of the object. The intersection machines below only use groups preserving $T$.

Let $S$ be Sylow in $P$. Though $S_v$ may fail to be Sylow in $P_v$, the loss it adds is at most $\log n$. Indeed
$$
           v_p([P_v:S_v])=\log_p |Sv|-v_p(|Pv|)\le\log_p n.
$$
Distinct translates of a node are disjoint subtrees. The extra loss of the image on children is bounded by the same quantity. More generally for $R\le S$, $[S_v:R_v]\le [S:R]$, by injection of coset sets. The projected loss of $R_v$ on children is therefore at most
$$
                   t(T,p)+\log n+\log[S:R].                    \tag{2}
$$

### A single group for all nodes

Given $R$, put the characteristic rooted tree of Recovery, Section 2 for the action of $R_v$ on the children at **each** node $v$. Substitute these trees into $T$ by identifying the local root with $v$ and the local leaves with its original children. Keep the original vertices of the tree and their types distinguished from inserted nodes by colors. The expanded tree has polynomial size. Its automorphisms induce permutations of the original leaves preserving $T$, and include every tree permutation normalizing $R$. Indeed a normalizer transports $R_v$ to $R_{gv}$ on children. More generally any tree isomorphism conjugating the two indicated groups carries one expanded tree to the other. The construction uses the groups on child sets as permutation groups, independently of generator choices.

For $[S:R]\le n^{12}2^{K B^2}$, where
$$
                 B=\left\lceil\log(2p(t(T,p)+3+3\lceil\log(n+1)\rceil))\right\rceil ,
$$
(2) and Recovery, Section 2 bound **every** branching by $2^{O(B)}$. Here $B^3=O_C(\log(N+2))$. There is no product of running times along a branch. A single application of string transport to the group of the whole expanded tree intersects it with the given relations on the original leaves. Denote the induced tree group there by $D_R$. Thus
$$
                         N_P(R)\le P\cap D_R\le P .
$$
Rooted tree comparisons without the relations use the usual order of rooted subtree types and local interchanges, as in Recovery.

### Producing the lists locally

Start with $H=S$, keep the test at $R=S$, and enlarge as in Recovery. For each original node $v$ use the two lists of Recovery, Section 2 on its child set as a single named set. The groups playing the roles of $S,H$ there are now the induced images of $S_v,H_v$. The lists themselves only use subgroup containments and loss bounds. The smaller image need not be Sylow in the larger one. Use $t(T,p)+\lceil\log(n+1)\rceil$ as the loss budget and $B$ as the logarithmic parameter. Lift each listed local subgroup by **full preimage in $S_v$** and include $S_v$ itself. The original index cutoff in the local image, followed by $[S:S_v]\le n$, satisfies the expanded cutoff above. Preimages are computed by lifting listed generators and including the kernel on children. The number of nodes is at most $2n-1$, and there are polynomially many strict enlargements. All actual intersections are made on the **entire input** with the expanded tree groups.

To prove generation, insert into each original child set the conceptual hierarchy of orbits and primitive actions for $P(v)$ described in Recovery, Section 3. Transport the choices across the orbit of $v$. If several child orbits occur, separate them first. On that branching the action of the stabilizer is trivial, so there is no contribution to a level kernel. Unary steps for padding likewise contribute nothing. These hierarchies can be inserted equivariantly since choices at $v$ are invariant under $P_v$. Use the normal sections of Recovery, Section 4 for $P$ on this refined forest. Every nontrivial primitive action encountered comes from the refinement at some original node $v$, with primitive loss at most $t(T,p)$ by Recovery, Section 1.

For such a primitive coordinate at a conceptual node $C$ inside the refinement at $v$, its stabilizer in $S$ lies in $S_v$ and is the preimage there of the stabilizer of the corresponding block of children. This holds also for $H$. The child stabilizations and intersections in List I therefore lift to exactly the groups required in Recovery, Section 4. For List II the induction hypothesis $E\le H$ on a visible section $E<F$ implies that the image of $E$ at $C$ lies in the local action of $H_v$ at that block. When this image is nontrivial it acts transitively on the children of $C$, so the single-orbit reconstruction inside the child set of $v$ works verbatim. The full preimage in $S_v$ then gives exactly the subgroup in formula (5) of Recovery. This includes all elements of $S$ acting trivially at $v$ that stabilize $v$, even if their actions elsewhere are nontrivial. In the natural sign case where the local list needs just the node stabilizer, it is included.

The lifting proof in Recovery, Section 5 now uses the **global** Sylow subgroup $S$ of $P$ and these global preimages. In particular $S\cap F$ is Sylow in $F$. All normalizers required by that proof are in the terminal group by the expanded tree intersections. It follows that the terminal group is $P$.

For certification guess a canonical table for $J\le P$, test (1) on the local images of $J$, and take $S$ Sylow in $J$. Bounds (2) for building the first tree apply with $J$ in place of $P$. Require $P\cap D_S\le J$. The normalizer condition forces $S$ Sylow in $P$. The measured local losses in $J$ may exceed the true losses in $P$, so they give valid upper bounds. Run generation using the measured bounds and require equality to $J$. This forces $J=P$, and the true table passes whenever the chosen tree and prime qualify.

## 2. Recovering all maps moving the tree

The preceding step leaves a group of index at most the list size. We now remove even that ambiguity. Assume $P=G_T$ is certified and let $U$ be **any** tree in the list. We want an automorphism taking $T$ to $U$. It need not take $U$ back to $T$.

Try all trees $V$ in the list as the prospective inverse image of $T$. The groups
$$
                 K_V=P_V,\qquad K_U=P_U
$$
are known. Compute them by point stabilization for the action of $P$ on the explicit list. Both have index at most the list size in $P$. Seek maps
$$
                        (T,V)\longmapsto(U,T).
$$
Any such map conjugates $K_V=G_T\cap G_V$ onto $K_U=G_U\cap G_T$. Take Sylow $p$-subgroups $A$ of $K_V$ and $A'$ of $K_U$. If a map exists it can be postcomposed by an element of $K_U$ to carry $A$ to $A'$, without changing either prescribed tree image.

Expand **the source tree $T$ using $A$**. Its branching still has the desired bound. In fact $A$ lies in some Sylow of $P$ with index at most $[P:K_V]\le(N+2)^b$, so (2) adds at most $b\log(N+2)$ to the local loss. The logarithm of this additive term does not affect the asserted asymptotic range. Expand the target tree $U$ using $A'$. If the two expanded trees have different types reject the trial. Otherwise their isomorphisms form a coset of the bounded-branching source tree group. Impose the graph and the second tree constraint $V\mapsto T$ in that coset. The second tree can be imposed by a ternary table: for each pair of leaves record membership of each third leaf in the smallest cluster containing the pair. Every nonsingleton cluster arises from some pair of leaves in distinct children, so this records the tree exactly. One can include the node color of the smallest cluster as well, using identical pairs for leaves.

Every returned map is genuine. If a map carrying $T$ to $U$ exists, one trial succeeds by the adjustment argument. Keep one map for each successful $U$. Together with $P$ they generate $G$, since two maps with the same image of $T$ differ on the right by $P$. In particular this test does not assume that every listed tree is good or that a map between arbitrary listed trees is available.

## 3. Removing the choice of certificate

After recovering $G$, compute $G_U$ for every listed $U$ by its action on the list and test (1) for all pairs of a tree and a prime directly from the groups. Require that the guessed pair was the first successful one in a fixed order. This proves uniqueness with existence exactly on the stated domain.

To canonize, now use **every** qualifying pair, with a Sylow subgroup in its certified tree stabilizer. Pass to a standard ordered model of the corresponding expanded tree and canonize the transported graph or relation table under its tree group. Take the least output on the standard ordered leaf set over all trials. The set of outputs is invariant, since corresponding trees have conjugate stabilizers and Sylow choices can be adjusted within a tree stabilizer. Every output is attained by a leaf bijection. Keep one deterministic witnessing map. This yields comparison and counts as in Recovery. With only the source promised, use the least isomorphism modulo its full group.

For example, on $m=2^k$ disjoint triangles the component tree has local loss zero at $2$ at every node. The group is $S_3\wr S_m$ on $3m$ vertices. Treating all vertices as one set gives loss $(3m-2)-(m+(m-1))=m-1$. This example illustrates the difference in parameters. The tree theorem also permits arbitrary cross-block relations subject to the local action hypotheses, without requiring independent local automorphisms.

An arbitrary polynomial-time list depending on vertex numbering need not be carried to itself by the automorphism group. Invariance of the family is essential in the second part. The theorem supplies no such qualifying list for all graphs.
