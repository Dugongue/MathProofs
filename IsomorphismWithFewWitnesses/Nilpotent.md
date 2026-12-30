# A single nilpotence test and a normalizer criterion

The first result packs many possible failures of a stabilizer table into one negative comparison. Even a polynomial bound on the number of witnesses for each individual comparison would be lost by multiplying those bounds. The second result gives unique tables without a negative comparison oracle on a family of nilpotent actions.

## One test for fullness

Use finite vertex-colored graphs and color-preserving maps. A promise FewP test has a deterministic polynomial-time verifier with polynomial witness length, between one and polynomially many accepting words on promised yes instances and none on promised no instances. Off the promise the count is unrestricted.

**Theorem 1.** The following conditions are equivalent.

1. $\mathsf P^{\mathrm{GI}}\subseteq\mathsf{FewP}\cap\mathsf{coFewP}$.
2. The language of graphs with nilpotent full automorphism group belongs to $\mathsf{FewP}$.
3. The following comparison admits a promise FewP test. Two colorings of the same graph on the same labeled set have a supplied common nilpotent subgroup $L$ of color-preserving automorphisms. Accept when the colored graphs are nonisomorphic and both full groups equal $L$. Reject when an involution normalizing $L$ takes the first coloring to the second. In the latter case the full groups can be larger than $L$.

The involution in item 3 can even be required to be fixed-point-free. In item 2 one can use plain graphs. The same equivalences hold with UP and coUP throughout in place of FewP and coFewP.

Indeed, item 1 gives item 2 by computing generators of the full group with pinned GI queries and checking normality of its Sylow subgroups. For item 2 to imply item 3, give each input a fresh universal root and join this root to all three vertices of a private directed triangle, giving the three vertices one common fresh color. Use distinct role colors, identical on the two sides. An oriented edge can be encoded by an undirected path with two new vertices in distinct source and target position colors. The triangle contributes a cyclic group of order three. Take the disjoint union of the resulting connected graphs. On acceptance its group is a direct product of nilpotent groups. On rejection there is a swap of order two, obtained by a comparison and its inverse. It fails to commute with a rotation supported on one side. In a finite nilpotent group elements of coprime orders commute. To remove colors numbered by positive integers $j$, add to each vertex three private paths of lengths $1,2,3+j$. Exactly the old vertices have degree at least three, and extensions are unique. Use consecutive color numbers.

For the converse, by [the transcript reduction](Reduction.md) it suffices to certify that a given $H\le G=\operatorname{Aut}(X)$ is full. All preprocessing below is deterministic.

### A transformation of a comparison with supplied subgroups

We recall the [Sylow partition construction](../NilpotentShiftKernels/Tower.md), recording what it guarantees on inexact input. Given a structure and a subgroup $A$ of its automorphisms, go through all primes at most the degree in a fixed order. At prime $q$ choose a Sylow $q$-subgroup $P$ of the current $A$. Add the unnamed partition of ordered pairs, including loops, into $P$-orbits. Replace $A$ by $N_A(P)$. The [Sylow algorithm](https://doi.org/10.1016/0022-0000(85)90052-2) and [Sylow normalizer algorithm](https://doi.org/10.1016/0196-6774(90)90009-4) take polynomial time. Use fixed choices throughout.

The new subgroup preserves the partition. Its Sylow $q$-subgroup is normal, a property inherited by subgroups by intersection. Thus the final supplied subgroup is always nilpotent.

If $A$ was full, the new subgroup remains full. In fact the permutations preserving each $P$-orbital individually form a $q$-group. To see this, embed $P$ in a Sylow $q$-subgroup $R$ of the symmetric group. Preserving each $P$-orbital preserves each $R$-orbital. For a model of $R$, use one block of $q^i$ points per occurrence of $q^i$ in the base-$q$ expansion of the degree. In each block use independent translations of the $q$ children at each node of the rooted tree of depth $i$. The exponent of $q$ in its order there is $(q^i-1)/(q-1)$, giving the Sylow order in total. The diagonal orbitals distinguish the blocks. For pairs in a block the common prefix length and the oriented difference of the first unequal digits are invariant. Preserving these forces the tree structure and a translation at each node. This proves the assertion. The kernel inside $A$ on the partition classes is therefore exactly $P$ by maximality, so the partition stabilizer in $A$ normalizes $P$.

On a comparison with both supplied groups full, any isomorphism can be adjusted by a target automorphism to match the chosen Sylow subgroups, by conjugacy. Thus existence is preserved and every final isomorphism conjugates the two final supplied groups. With inexact groups we rely only on the subgroup guarantee. Encode the partitions after all stages by nodes for classes and for ordered pairs with position-colored incidence nodes, each role distinguished by stage. Every allowed map has one extension, since classes are nonempty.

### Finding one reliable discrepancy

Write $G_i,H_i$ for pointwise stabilizers of vertices $1,\ldots,i$, starting at $G_0=G,H_0=H$. For every $y>i$ absent from the $H_{i-1}$-orbit of $i$, and every $z>i$, compare copies of $X$ with the earlier vertices fixed and the following two ordered pins matched.

$$
(i,z)\longmapsto(y,i).
$$

Supply the groups $(H_i)_z$ and $(H_i)_y$. Apply the transformation to every comparison.

* If $H=G$, every comparison is negative and all resulting groups are exact.
* Otherwise choose the largest $j$ with $H_j<G_j$, and take $i=j+1$. Now $H_i=G_i$. By orbit-stabilizer the orbit of $i$ is strictly smaller under $H_{i-1}$ than under $G_{i-1}$. Choose a missing $y$ attained by a member of $G_{i-1}$ and take its preimage $z$ of $i$. Both supplied groups of this comparison are exact. The resulting positive comparison has an isomorphism conjugating its supplied groups.

No correctness of the other transformed comparisons is needed in the second case.

### Packing without multiplying witnesses

For two comparisons $(A,B),(C,D)$ use the comparison

$$
\{[A,C],[B,D]\}\quad\text{against}\quad\{[A,D],[B,C]\}.
$$

Brackets denote ordered pairs and braces unordered pairs. Encode each tree node by a typed root joined to its child roots, with depth, ordered positions when applicable and original leaf roles recorded by colors. Each leaf graph has a wrapper root adjacent to all its vertices. Isomorphisms therefore follow exactly the indicated pair rules. Supply the direct product of the respective child subgroups, fixing the new nodes.

If both comparisons are negative with exact groups, the two children within each unordered pair are inequivalent. Both product groups are exact and the output comparison is negative. If either comparison admits an isomorphism conjugating its supplied groups, the output admits one too. Use that map and its inverse on the two occurrences of the successful comparison, and identities on the untouched copies. This works independently of the other comparison.

Iterate in a balanced tree. Padding by fixed negative comparisons with trivial groups handles the empty list and incomplete levels. Depth is logarithmic and the duplication at each level is constant. For the resulting pair $A,B$ make one graph consisting of disjoint rooted copies of $A,B$. The first coloring tags their roots red and blue respectively and the second reverses these tags. Other colors agree. Supply $L$ equal to the product of the two candidate groups on the two blocks. For a full table this is item 3's acceptance case. For a proper table the conjugating map and its inverse exchange blocks by a fixed-point-free involution normalizing $L$. This is the rejection case. Only one verifier word is used. This proves Theorem 1.

### A large prime in place of the involution

Fix $0<\delta<1$. Another equivalent promise test uses $p$ equal phases, with $p$ prime and $p>N^{1-\delta}$ for total degree $N$. Use colored relational structures with unary and binary relations. Each phase has a distinguished root and these roots carry a directed cycle in phase order. An additional binary relation joins each root to its own phase. A supplied nilpotent subgroup $B=L^p$ acts separately on the phases, with identical coordinates and roots fixed. Accept if the full group equals $B$. Reject if the group contains $a s a^{-1}$ where $s$ is the coordinatewise cycle of phases and $a$ is an involution normalizing $L$ inside just one phase, fixing its root. Again no exact kernel is assumed on rejection.

Use the first coloring above in $p-1$ phases and the second in one phase, adjoining the distinguished roots. In the full-table case no nonzero rotation preserves the exceptional phase up to isomorphism. In the proper-table case $a$ converts the uniform collection to this collection, so the conjugated rotation works. For phase size $m$, choose a prime larger than $m^{(1-\delta)/\delta}$ using a fixed larger integer exponent, Bertrand's postulate and trial division. Then $N=pm$ satisfies the claimed bound. Conversely fullness is decidable with GI queries, using the usual colored incidence encoding of binary relations, so item 1 suffices. The comparison of sizes here uses the relational degree before encoding.

## Unique tables from local normalizers

**Theorem 2.** Fix a constant $c\ge1$. Let $K$ be the unknown full group of a colored graph on $n\ge2$ points, promised nilpotent. The following two bounds on its action suffice for a unique polynomially verified full group table.

Group the vertex orbits into buckets by color and size. Require $r!\le n^c$ for the number $r$ in each bucket. On each orbit build the following tree. At a nonsingleton node $T$ let $A$ be the transitive action of the setwise stabilizer of $T$ on $T$. Write $p$ for the smallest prime dividing $|T|$ and $P$ for the Sylow $p$-subgroup of $A$. Split $T$ into orbits of

$$
D=A_{p'}\Phi(P),
$$

where $A_{p'}$ is the product of the other Sylow subgroups and $\Phi(P)=P^p[P,P]$. The children form an affine space over $\mathbb F_p$ of size $p^d$. Require, along each individual root-to-leaf path in an orbit, that

$$
\prod_{T\text{ nonsingleton on the path}} |\operatorname{AGL}_{d(T)}(p(T))|\le n^c .
$$

In particular fixed bounds on bucket multiplicity and on $d(T)$ suffice even with unbounded primes, depths and numbers of orbits. Indeed $|\operatorname{AGL}_d(p)|\le(p^d)^{d+1}$ and child counts telescope along a path.

**Tree construction.** The subgroup $D$ is characteristic. For $x\in T$ the subgroup $D A_x$ is proper. Otherwise the image of $A_x$ in $P$ would generate $P$ modulo its Frattini subgroup, hence equal $P$, contrary to $p\mid[A:A_x]$. The children are permuted regularly by $A/(D A_x)$, a nonzero elementary abelian group, since $A/D$ is elementary abelian. The child stabilizer acts transitively within each child because it contains $D$. This proves the recursion. Children have equal sizes and identical branching profiles by transitivity.

Given generators, all data are polynomial to construct. Use ordinary stabilizer and orbit algorithms. The setwise stabilizer of a child inside its parent stabilizer is a point stabilizer in the action on children. To compute $\Phi(P)$ take the normal closure in $P$ of the generator $p$th powers and pairwise generator commutators, as the quotient is elementary abelian. Close by generator conjugations, retaining only subgroup enlargements. For affine coordinates choose an origin and successively independent translations on children, listing their generated orbit to obtain coordinates. Verify the budgets before enumerating affine groups.

**The verifier.** Guess the canonical table of $H\le K$ as in [the reduction](Reduction.md), and check nilpotence and the two bounds on $H$. Construct the indicated forest using $H$. Every element of $N_K(H)$ preserves the buckets and maps orbit trees to trees of the same profile. At each corresponding node its action on child coordinates is affine, because it conjugates the two regular translation groups. Indeed after subtracting the image of the origin the map is additive. Split each bucket further by the sequence of branch parameters on a path.

Allow independent symmetric permutations of the orbit roots in each refined bucket, and independent affine child maps at every internal orbit node. These choices define a group $E$ on the points, using the coordinate identifications of equally shaped subtrees. Its generators are obtained by lifting local generators with identity coordinates below. It contains $N_K(H)$. Require

$$
K\cap E=H .
$$

To perform this test encode the graph as colors on ordered pairs including the endpoint colors. For each ordered pair of refined buckets use a tree that descends to the first point in its bucket, then to the second point in its bucket. Concatenate the two trees by grafting a copy of the second below every leaf of the first. The induced group preserves this tree even for two equal buckets. At each node all children have equally many leaves and the product of the local order bounds on any path is at most $n^{4c}$, including the two bucket permutations.

For clarity, given a coset of a subgroup acting on a tree, to impose the leaf colors enumerate its induced root permutations. For each, take a representative and restrict the kernel on children successively to the prescribed colors below each child, using recursion. These calls use the current subgroup projected onto the child subtree, lifting solutions and including the projection kernel. Equivalently keep the group on the whole original domain and at each node use the homomorphism of its current subgroup to permutations of the children. The current subgroup stabilizes the node and the representative specifies its target. Each nonempty solution set is a coset since two solutions differ by a source color stabilizer. Combine the successful cosets by taking one representative and generating with the subgroups and relative representatives. Compute image representatives and kernels by orbit enumeration in the polynomial-size child action and Schreier generators, shortening by permutation membership. Process the ordered bucket pairs successively in this manner. For each tree the number of visits to any node is at most the product of ancestor action bounds, so the total work is polynomial. The final subgroup is exactly $K\cap E$.

If $H<K$, then $N_K(H)>H$ by the normalizer property of finite nilpotent groups. For instance the first term of the upper central series of $K$ not contained in $H$ normalizes $H$. Thus no proper table passes. The true table passes and its canonical coding leaves one witness. In particular any polynomial-time predicate of the full group table on this promise has unambiguous certificates for both answers. For two graphs individually on the promise a positive comparison also has a unique certificate by requiring the least map in its coset under the verified source group. The result does not assert coverage for all nilpotent actions.

### Example with nonregular actions

Take a complete rooted binary tree of height $m\ge 2$ with vertices colored by depth. Its full group is a 2-group, transitive on each level. On a level of depth $j$ it induces the full automorphism group of the tree truncated at depth $j$. The action is nonregular for $j\ge 2$. In that induced group $P$ the subgroup $\Phi(P)P_x$ is normal since the quotient by $\Phi(P)$ is abelian. It is contained in the kernel of the top swap. It contains every automorphism supported on the root half opposite $x$, so by normality it contains the independent groups on both halves. It therefore equals that kernel, also for $j=1$ when the kernel is trivial. Every split in the construction has $d=1$ by recursion. The path product to depth $j$ is $2^j$ and each bucket has just one orbit. Thus the theorem applies with $c=1$, although fixing a base for the action on the deepest level requires at least one point from each sibling pair.
