# Unambiguous Sylow certificates from intersections of conjugates

Let $X$ be a loopless multigraph, given by the multiplicities $m_{uv}$ on its $n\ge 2$ vertices. Vertex colors with fixed names are also allowed. Let $G$ be its group of vertex permutations preserving colors and multiplicities. Fix a prime $p\le n$.

**Theorem.** For each fixed positive integer $c$ there is a polynomial-time verifier with a single subgroup table as certificate. The verifier takes a cutoff $1\le L\le n^c$. Every accepted certificate gives the correct $v_p(|G|)$. Suppose a Sylow $p$-subgroup $P$ passes the three bounds below. Then there is at least one accepting word, and the following claims hold.

* If the graph on Sylow $p$-subgroups with edges between distinct $S,T$ satisfying $[S:S\cap T]\le L$ is connected, there is **exactly one** accepting word. It also yields generators of $G$.
* Connectivity holds in particular if the number of Sylow $p$-subgroups is at most $L$. It can also hold when that number is superpolynomial.
* Without connectivity the number of accepting words is an index dividing the number of Sylow $p$-subgroups and congruent to 1 modulo $p$.

Thus on the family satisfying the bounds and connectivity, threshold questions and their complements have unambiguous polynomial-time certificates. This is a promise result. The verifier does not need an algorithm recognizing connectivity. The degree, the prime and the orders of the other Sylow subgroups need no fixed bounds.

## Application to line graphs

For a simple bipartite graph with left degrees $d\ge3$ and right degrees 2, suppress the right vertices to obtain $X$. Its subdivision has line graph $H$ consisting of the incidence cliques of size $d$ and a matching between them. The edges in triangles are exactly those inside the cliques, so $H$ recovers $X$ in polynomial time. The matching counts between cliques are the multiplicities.

Every element of $G$ lifts by choosing a bijection between each bundle of matching edges and its image. The kernel permits independent permutations in those bundles. Consequently

$$
v_p(|\operatorname{Aut} H|)=v_p(|G|)+\sum_{u<v}v_p(m_{uv}!).
$$

The second term is computable directly. For $p>n$ the first term is zero. Otherwise apply the verifier to $X$ and filter the result by the required inequality or its negation. In this application $L$ can be any prescribed polynomial-time choice from the input within the bound, for example $L=p$.

## The first bound and the projected subgroups

For a proposed $p$-subgroup $P\le G$ use its orbits $\Omega_i$ on vertices and the restriction maps $\pi_i$ on $P$. Start a list with $P$. From a listed $A\le P$ with $p[P:A]\le L$, add every subgroup

$$
\{a\in A: \pi_i(a)\in M\},
\qquad M\text{ maximal in }\pi_i(A).
$$

Use all $i$, eliminate duplicates by subgroup equality, and continue until closed.

**Bound 1.** The list has at most $n^c$ distinct groups. The verifier stops and rejects upon exceeding this bound.

For each $Q\le P$ with $[P:Q]\le L$ there is a listed $A$ with $Q\le A$ and $\pi_i(A)=\pi_i(Q)$ for all $i$. Indeed start with $A=P$. If some projection of $Q$ is proper in that of $A$, take a maximal subgroup containing it. The preimage is of index $p$ in $A$ and contains $Q$, so the cutoff permits the step. The orders strictly decrease until all projections agree. This argument allows many subgroups of small index in $P$ that never have to be listed.

We use the standard [polynomial-time permutation group algorithms](https://hdl.handle.net/1813/6282) for membership, order, point stabilizers and shortening generators. For a finite $p$-group $B$ write $\Phi(B)=B^p[B,B]$. Its quotient is elementary abelian. Every maximal subgroup of $B$ is normal of index $p$, so the maximal subgroups are exactly the inverse images of hyperplanes. For the normality assertion, every proper subgroup of a finite $p$-group is strictly contained in its normalizer. This follows by induction on the order, using the center if it is outside the subgroup and passing to the quotient by the center otherwise. A maximal subgroup is therefore normal and the simple quotient has order $p$.

Given generators of $B$, take the normal closure of their $p$th powers and pairwise commutators to compute $\Phi(B)$. The quotient by that closure is already abelian of exponent dividing $p$. If $|B/\Phi(B)|=p^r$, the number of hyperplanes is $(p^r-1)/(p-1)$, counting linear forms up to nonzero scalar. For $B=\pi_i(A)$ at a branching step, more than $n^c$ hyperplanes force rejection since their preimages in $A$ are distinct. Otherwise the quotient has polynomial size. Enumerate its elements by products of generators modulo $\Phi(B)$ using membership, and choose a basis by successive span enlargement. Compute the homomorphism from $A$ to this vector space on generators. Each hyperplane preimage in $A$ is the kernel of the corresponding map to the additive group of order $p$, found by coset representatives and Schreier generators. The list construction is therefore polynomial even on inputs violating the bound.

## The other two bounds and a group containing each normalizer

For any listed $A$, build a forest with its vertex orbits as roots. A singleton is a leaf. At a nonsingleton node $T$ with transitive induced group $B$ on $T$, split into the orbits of $\Phi(B)$. Start with $B$ the restriction of $A$ to a root. On a child continue with the induced action of its setwise stabilizer in $B$. This is transitive since it contains the action of $\Phi(B)$. Such a stabilizer is a point stabilizer in the action on the children.

The children number $p^r$ for some $r\ge1$. Indeed a point stabilizer in $B$ is contained in a maximal subgroup containing $\Phi(B)$, so $\Phi(B)$ is intransitive. The induced group on the children is elementary abelian, transitive and faithful, hence regular. Choose an origin and a basis of this translation group to identify the children with $\mathbb F_p^r$. The group has size at most $n$, so these coordinates take polynomial time. All children have the same subtree shape, since the construction is carried along by conjugation. The sequence of branching dimensions on any path from a root to a leaf is therefore a well-defined profile of the root.

Group the roots into buckets by profile, vertex color and the multiset of incident multiplicities of a vertex in the root. These data are constant on the root because $A\le G$. Impose the next two bounds for every listed $A$.

**Bound 2.** In every bucket with $b$ roots, $b!\le n^c$.

**Bound 3.** On every path from a root to a leaf, the product of $|\operatorname{AGL}_r(p)|$ over the nonsingleton nodes is at most $n^c$, using the dimension at each node. A fixed bound on all these dimensions suffices for a suitable $c$, since $|\operatorname{AGL}_r(p)|\le(p^r)^{r+1}$ and the product of the child counts along the path equals the root size.

The bounds use only polynomial-bit integers. One can count invertible linear maps by choosing successive independent columns, and multiply by $p^r$ for the translations.

Let $E_A$ allow arbitrary root permutations within each bucket and independent affine maps between corresponding sets of children at each node. These choices form a group of permutations of the leaves. It has generators obtained by lifting the individual local actions, matching descendants by identity coordinates. Indeed one can first realize the root permutations and then successively correct each level independently. Every allowed local group can be listed in polynomial time by the bounds, enumerating independent columns for the linear parts. A change of affine coordinates at either end of a child map preserves the set of allowed maps. Thus the group is independent of the choices of origins and bases.

Every member of $N_G(A)$ belongs to $E_A$. It transports root actions, then the characteristic subgroups $\Phi(B)$ and the successive child actions. Its map on children conjugates the regular translation groups, so after subtracting the image of the origin it is additive and hence linear over $\mathbb F_p$. All bucket data are preserved. Moreover the entire forest with its translation groups is determined by the individual transitive actions on the roots. If $Q\le A$ has the same projections as $A$ on all the original $\Omega_i$, the restrictions have identical orbits and identical actions on each such orbit. Hence $E_Q=E_A$ for the same forest construction. Combining this observation with the first bound gives

$$
K(P)=\left\langle G\cap E_A:A\text{ listed}\right\rangle
\quad\supseteq\quad N_G(Q)
\qquad(Q\le P,\ [P:Q]\le L).
$$

In particular $P\le N_G(P)\le K(P)\le G$. The list, bounds and groups commute with relabeling by every $g\in G$. With the same fixed cutoff this gives

$$
K(gPg^{-1})=gK(P)g^{-1}.
$$

## Computing the intersections without knowing $G$

Encode $X$ as labels on ordered vertex pairs, including multiplicities and endpoint colors. Starting from $E_A$, impose these labels for each ordered pair of buckets in succession. Every current subgroup preserves each bucket as a whole. For one bucket pair make a tree with leaves the corresponding ordered vertex pairs. From the top first choose a root of the first bucket, descend its tree to a vertex, then attach the second bucket tree there, starting with its root choice. This tree is preserved by the current action even if the buckets coincide. The product of bounds on local action orders along any path is at most $n^{4c}$.

Here are details of the recursion for a subtree. A coset $gJ$ is under consideration, with $J$ stabilizing the current node and $g$ specifying its target. Enumerate the image of $J$ on the children and obtain representatives and the kernel $D$ by Schreier generators. The image is a subgroup of the corresponding local group. For each representative $u$, restrict $guD$ by the label conditions below each child in sequence. The current subgroup fixes every child, and the coset representative determines each child's target. At a leaf simply check the label. Keep permutations on the original vertex set throughout, so kernels on subtrees are retained.

The successful maps in a coset for any such restriction form a coset if nonempty, since two solutions differ on the right by an element preserving the source labels on the constrained subtree. For successive child restrictions use the same fact on the union of children processed so far. Merge all successful branches at the node by taking one representative $h$ and generating with the returned subgroups and the differences $h^{-1}h'$ of representatives. This recovers exactly the solution coset. Shorten generators after each group operation. Each node is visited at most the product of the local order bounds at its ancestors, and the tree has polynomial size. At the top the identity is a solution. After all bucket pairs the resulting group is $G\cap E_A$, computed in polynomial time.

## The verifier and the exact ambiguity

Use the input vertex order $1,\ldots,n$. A subgroup table has one entry for each $i,j$. It is blank if the group contains no permutation fixing $1,\ldots,i-1$ and sending $i$ to $j$. Otherwise it contains the lexicographically least such permutation, ordered by the list of images. Use fixed-width entries and a unique blank encoding. The entries generate the group by successive point stabilization. Given generators, each nonempty set in a table entry is a coset of a pointwise stabilizer. Its least element is computed by successively choosing the least available image in the current coset, restricting by a point stabilizer after each choice. This gives a polynomial-time canonical table for each subgroup on the labeled set.

Guess one table. Check that the nonblank entries are automorphisms and that the generated group $P$ is a $p$-group. Recompute its table and require exact agreement. Check all three bounds and form $K=K(P)$. Require

$$
v_p(|K|)=\log_p|P|.
$$

Finally run a fixed deterministic [polynomial-time Sylow algorithm](https://doi.org/10.1016/0022-0000(85)90052-2) on the canonical table of $K$ in fixed order and require its chosen Sylow subgroup to equal $P$. The last choice need only be deterministic on identical labeled groups. The table of $P$ is the entire guessed word.

If $P$ were proper in a Sylow subgroup $S$ of $G$, then $N_S(P)>P$ by the normalizer property. But $N_S(P)\le K$ would violate the valuation check. Hence every accepted table is Sylow in $G$. Conversely for a Sylow satisfying the bounds, the valuation check always holds.

Suppose one Sylow satisfies the bounds. By conjugacy they all do. Fix one such $P$ and put $K=K(P)$. Every Sylow subgroup of $K$ is conjugate to $P$ by an element of $K$, so equivariance gives exactly the same $K$ for each of them. Conversely every Sylow yielding this $K$ lies in $K$. Thus every distinct group $K$ arising this way gives exactly one accepted table. The groups obtained are all the $G$-conjugates of $K$, and $N_G(K)=K$. Indeed if $g$ normalizes $K$, the subgroup $gPg^{-1}$ can be conjugated back to $P$ by some $k\in K$. Then $kg\in N_G(P)\le K$.

There are therefore precisely $[G:K]$ accepting words. Writing $n_p(D)$ for the number of Sylow $p$-subgroups of a group $D$, we have

$$
n_p(G)=[G:K]\,n_p(K).
$$

Both Sylow counts are 1 modulo $p$, proving the divisibility and congruence assertions.

## Why connectivity is sufficient

For any Sylow $S$ of $G$ contained in $K$, conjugacy within $K$ transports the normalizer inclusions from $P$ to $S$. We show that any neighbor $T$ of $S$ in the stated graph also lies in $K$. Induct on $[S:S\cap T]$ simultaneously for all such $S$, including the trivial case of index one.

Put $Q=S\cap T$ and suppose $Q<S$. In $N_G(Q)\le K$ take Sylow subgroups $U,V$ containing $N_S(Q),N_T(Q)$ respectively. Choose $y\in N_G(Q)$ carrying $V$ to $U$ by conjugation. A Sylow subgroup $R$ of $G$ containing $U$ meets $S$ in at least $N_S(Q)$ and meets $yTy^{-1}$ in at least $yN_T(Q)y^{-1}$. Both contain $Q$ strictly by the normalizer property. Thus both new indices are smaller. Induction first puts $R$ in $K$, then $yTy^{-1}$ in $K$, and $y\in K$ finishes the step.

Connectivity puts every Sylow in $K$. Since $N_G(P)\le K$, the count formula forces $K=G$. Finally the stabilizer of $T$ under conjugation by $S$ is $S\cap T$, because $T$ is the unique Sylow $p$-subgroup in $N_G(T)$. Hence $[S:S\cap T]$ is an orbit size bounded by $n_p(G)$. This proves the asserted small-count case.

## Example with many nonnormal Sylow subgroups

Take $p=L=3$, $t=m=3^a\ge27$ and $k=\lfloor m/4\rfloor$. Form $t$ blocks indexed by $i=1,\ldots,t$, each on $\mathbb Z/m\mathbb Z\times\{1,2,3,4\}$. Within each of the four layers in block $i$, join positions at circular distances $1,\ldots,k$ with multiplicity $3i$. Join vertices in the same column across layers with multiplicity $(6t-2i)k+1$. Between distinct blocks give every pair multiplicity 1. The multigraph is connected with constant degree on all vertices equal to

$$
2k(3i)+3((6t-2i)k+1)+4m(t-1)=18kt+3+4m(t-1).
$$

In particular it supplies connected examples of the line graphs in the question by subdivision. Both the degree and the number of neighbors having an equal multiplicity can grow.

The three edge roles are intrinsic, since the column multiplicities exceed $3t$ and the layer multiplicities identify the blocks. In the simple support graph within one layer, endpoints at circular distance $1\le s\le k$ have $2k-s-1$ common neighbors, by intersecting their two intervals and excluding the endpoints. There is no second overlap since $m>3k$. The edges of distance one are therefore recoverable. The layer group is dihedral of order $2m$, and the columns force a common dihedral action in each block. Each block also permits arbitrary permutations of its four layers. Thus $G$ is a direct product of $t$ groups $D_{2m}\times S_4$, with $|D_{2m}|=2m$.

A Sylow 3-subgroup has the form $\prod_i(C_m\times C_3)$, with four choices for the order-three subgroup of $S_4$ in each block. There are $4^t$ Sylows, and changing one choice gives intersection index 3. The graph of Sylows is connected.

A chosen Sylow subgroup $P$ has elementary abelian Frattini quotient of rank $2t$, so listing all its maximal subgroups would be superpolynomial. The projected list only needs one step. There are two vertex orbits per block, and each projection has generator rank at most two. Thus only $O(t)$ subgroups are listed. Each listed subgroup splits each original orbit into at most three orbits. Incident multiplicity multisets distinguish blocks, giving bucket sizes at most six. Every induced group at a tree node is abelian of generator rank at most two, since it is a quotient of a subgroup of the corresponding block projection. Consequently the path bound holds with product at most $n^3$. For example $c=4$ suffices for all three bounds. The verifier gives a unique certificate here despite the superpolynomial number of Sylow choices.
