# Canonical direct factors of a permutation action and rigid graph comparison

Let $H$ be a permutation group on a finite set $\Omega$. A direct decomposition
$$
 H=\prod_{a\in I} H_a
$$
into nontrivial subgroups is **compatible with the action** if each point stabilizer is the product of its intersections with the factors. Equivalently, every factor projection preserves every point stabilizer. It is **invariant** if the normalizer of $H$ in the symmetric group of $\Omega$ permutes the factors as a set. The factors need not have disjoint supports. A single orbit may be a Cartesian product with many moving coordinates.

**Theorem 1.** There is a unique finest invariant compatible decomposition. It is computable in deterministic polynomial time from generators of $H$. It is carried to the corresponding decomposition by every permutation conjugating one action to another.

**Theorem 2.** Fix a base bound $b\ge 1$. Suppose the full automorphism group of a graph is given by generators, and each factor in Theorem 1 has a base of size at most $b$ on $\Omega$. A polynomial-time construction gives a rigid colored graph, preserving and reflecting isomorphism between such inputs. A comparison of the constructed graphs yields a comparison of the originals.

There is no bound on the number of factors, their product order or the size of a base for the whole group. Even the induced group on a single vertex orbit can have unbounded base size. We give examples and an unambiguous consequence when full groups are unknown.

## 1. Why central maps matter

Use $K_x=H_x$, $Z=Z(H)$, and
$$
 J=\{f\in\operatorname{Hom}(H,Z):f(K_x)\subseteq K_x\text{ for every }x\}.
$$
Central values will often be written additively. The maps in $J$ form an additive group closed under composition.

In every invariant compatible decomposition the projections commute with every $f\in J$. In fact let $d_a,d_c$ be projections to distinct factors. If $u=d_a f d_c$ is nonzero, then $u$ takes values in $Z$, belongs to $J$ and has square zero under composition. The shear $h\mapsto h u(h)$ is an automorphism with inverse $h\mapsto h u(h)^{-1}$. It preserves all $K_x$ in both directions. Any such automorphism $\tau$ of $H$ is realized by a permutation of $\Omega$. Choose an origin $x$ in each orbit and send $hx$ to $\tau(h)x$. This is well-defined, bijective and conjugates the action by $\tau$. But our shear sends $H_c$ to the graph of a nonzero homomorphism into $H_a$, which cannot be any of the factors. Thus every off-diagonal map vanishes, proving the commutation assertion.

We will construct a compatible decomposition commuting with $J$ that refines every compatible decomposition commuting with $J$. Uniqueness will then give invariance. The trivial group has the empty decomposition, so suppose $H\ne1$.

## 2. Nonabelian coordinates modulo the center

Compute any Remak decomposition, meaning one into directly indecomposable factors. This uses [Wilson, Theorem 1.1](https://arxiv.org/pdf/1005.0548#page=2). Write $A$ for the product of its abelian factors and $B_i$ for the individual nonabelian ones.

Every direct product projection of $H$ agrees modulo $Z$ with projection onto a subset of the $B_i$. Indeed refine the given splitting into a Remak decomposition. By [Krull–Schmidt in the form of Wilson, Theorem 2.10](https://arxiv.org/pdf/1005.0548#page=5), the two Remak decompositions are related by an automorphism commuting with all inner automorphisms. Such an automorphism acts trivially on $H/Z$, since conjugation by $h$ and by its image coincide. This proves the assertion, and the subset is unique since the $B_i/Z(B_i)$ are nontrivial direct factors in $H/Z$.

Partition the nonabelian indices as finely as possible subject to the requirement that projection onto each part preserve every $K_x Z$. Here and below projection onto nonabelian indices kills $A$. To obtain the partition, represent $K_x Z$ on disjoint copies of $\Omega$, one for each $B_i$ and one for $A$, using the corresponding projections. The representation is faithful. Compute its finest disjoint direct product partition by [Chang and Jefferson, Theorem 4.5](https://arxiv.org/pdf/2004.11618#page=13). This is the finest partition of its orbits for which all projections to the parts preserve the group. Coarsen by joining the orbits in each copy and read off the resulting partition of the copies. This is finest among partitions respecting whole copies, since any such partition must coarsen both partitions used in the join. The $A$ copy is separate since $A\le Z$. Discard it. Take the join over all $x$, that is, impose all identifications required by the separate partitions.

Thus the subsets whose projections preserve all $K_xZ$ are exactly unions of the resulting parts. Indeed such a projection automatically gives the complementary projection by pointwise division, and unions of parts work by multiplication. Write $P_1,\ldots,P_t$ for the corresponding projections, and $P_A$ for projection to $A$. Any compatible direct factor projection must agree modulo $Z$ with the sum of a subset of the $P_i$, using sum here for the pointwise product of commuting values.

## 3. A ring encoding the remaining constraints

Take $m=\operatorname{lcm}(1,\ldots,|\Omega|)$, a multiple of the exponent of $H$. Use the additive group
$$
 R_0=(\mathbb Z/m)^t\oplus\operatorname{Hom}(H,Z).
$$
Write $a=(\lambda,f)$ and use $L_\lambda=\sum_i\lambda_i P_i$ formally. Multiplication, with composition in the order of maps acting on the left, is
$$
 (\lambda,f)(\mu,g)
   =(\lambda\mu,\ L_\lambda g+fL_\mu+fg),
$$
where the first product is coordinatewise. Here $L_\lambda g$ is the sum of $\lambda_i P_i g$, and $fL_\mu$ the sum of $\mu_i fP_i$. All sums of actual maps in this formula have values in $Z$. There is no assumption that a power map on a nonabelian factor is a homomorphism. Associativity follows by distributivity and $P_iP_j=0$ for $i\ne j$, $P_i^2=P_i$. More explicitly the formal projections act on $\operatorname{Hom}(H,Z)$ on the left by postcomposition on $Z$, on the right by precomposition, and the two actions commute and associate with compositions of central maps. The identity is $(\mathbf 1,P_A)$, since the full set of projections sums pointwise to the identity on $H$.

For $K=K_x$ let $C=K\cap Z$. For $k\in K$ write
$$
 P_i(k)=k_i z_i(k),\qquad k_i\in K,\quad z_i(k)\in Z.
$$
This exists by Section 2. The classes of $z_i(k)$ in $Z/C$ are well-defined homomorphisms on $K$. Impose for every $x$ and every $k\in K_x$ the equations
$$
 f(k)+\sum_i\lambda_i z_i(k)\equiv0\pmod C. \tag{1}
$$
Denote the resulting additive subgroup by $R$. It contains the identity. For $a=(\lambda,f)\in R$ let $a_Z=L_\lambda|_Z+f|_Z$. Applying (1) to $k\in C$ shows $a_Z(C)\subseteq C$.

**Ring lemma.** The subgroup $R$ is closed under multiplication.

For $a=(\lambda,f)$ and $b=(\mu,g)$ in $R$, fix $x,k$ as above. Since $k_j=P_j(k)z_j(k)^{-1}$,
$$
 z_i(k_j)\equiv \delta_{ij} z_j(k)-P_i z_j(k)\pmod C.
$$
We keep the displayed lifts $z_j(k)$ fixed. Applying (1) for $a$ at $k_j$ gives
$$
 fP_j(k)=f(k_j)+f(z_j(k))
 \equiv -\lambda_j z_j(k)+a_Z(z_j(k))\pmod C.
$$
Consequently the left side of (1) for $ab$ is congruent to
$$
 \sum_j \lambda_j\mu_j z_j(k)+a_Z(g(k))+\sum_j\mu_j fP_j(k)
 \equiv a_Z\left(g(k)+\sum_j\mu_j z_j(k)\right)\equiv0\pmod C
$$
by (1) for $b$ and the preservation of $C$. This proves the lemma.

## 4. Which idempotents give actual projections

Call a vector $\lambda$ binary when each entry is $0$ or $1$ in $\mathbb Z/m$. For binary $\lambda$, the element $(\lambda,f)$ represents an actual homomorphism
$$
 h\longmapsto \left(\prod_{\lambda_i=1}P_i(h)\right) f(h).
$$
This representation is injective on the binary elements by reduction modulo $Z$. It respects compositions by the product formula. Membership in $R$ is exactly preservation of the point stabilizers. Conversely any projection in a compatible splitting has this form. Indeed by Section 2 it agrees modulo $Z$ with the indicated product, so their pointwise difference is a central homomorphism.

A binary idempotent $e\in R$ and $1-e$ give complementary projections. Their product in either order is zero, the images commute because the nonabelian supports are disjoint, and their pointwise product is the identity map. Hence their images give a direct decomposition, omitting trivial factors. The same reasoning applies to any orthogonal family of binary idempotents summing to $1$.

The ideal of $R$ with first coordinate zero identifies with $J$. For any idempotent $e\in R$ commuting with $J$, both $er(1-e)$ and $(1-e)re$ lie in $J$ for every $r\in R$, by coordinatewise multiplication. Commuting each with $e$ forces each to vanish. Thus $e$ lies in the center $Z(R)$. Conversely a central idempotent commutes with $J$. In particular, among binary idempotents centrality is precisely the extra compatibility with central maps needed in Section 1.

Take all primitive idempotents of the finite commutative ring $Z(R)$. They form its unique finest orthogonal partition of the identity. Indeed a split into primitive idempotents exists by repeated splitting of any nonprimitive one, and two such partitions refine one another by pairwise products. Every idempotent is a sum of a subset by the same argument.

For each coordinate $i$ and prime power $p^a$ exactly dividing $m$, one primitive idempotent has a $1$ there modulo $p^a$ and the others have zero. This follows by evaluating the orthogonal partition in the local ring $\mathbb Z/p^a$. For each $i$ join the selected primitive idempotents across all primes. Take the sums within the resulting equivalence classes. These sums are binary and orthogonal. Every binary central idempotent is a sum of whole classes, since its entries must agree across primes.

The resulting decomposition therefore refines every compatible decomposition whose projections commute with $J$. In particular it is the unique finest such decomposition. Conjugation of actions respects this characterization, so the decomposition is intrinsic, including invariance under the permutation normalizer. Section 1 shows it consequently refines every invariant compatible decomposition. This proves the structural part of Theorem 1.

## 5. Polynomial bounds for the construction

We detail how to use the ring without listing the group $H$. We use [standard permutation group operations](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0), including orders, membership, pointwise stabilizers and lifts along a homomorphism given on generators. For the latter, take the joint action, then constrain the images of all points of the target. In particular a kernel is obtained by fixing the entire target. To evaluate the direct factor projections on elements, take generators from the separate factors and retain their simultaneous actions on $\Omega$ and on the disjoint copies used in Section 2.

The center $Z$ can also be obtained this way. On each orbit the centralizer of the transitive image in the symmetric group is determined element by element by the image of one point. Propagate each possible choice along generators, rejecting any failed consistency or bijectivity test. Starting with $H$, restrict successively to elements whose action on each orbit belongs to this list. In the current image keep the listed elements passing membership, lift them and adjoin the current kernel. The resulting restrictions give precisely $Z$.

Use disjoint cycles of the separate prime power lengths to represent $\mathbb Z/m$ additively. Each length is at most $|\Omega|$ and the total degree is polynomial. For a generating list $s_1,\dots,s_d$ of $H$, record word exponents modulo $m$ by adjoining to $s_i$ the $i$-th unit vector in $(\mathbb Z/m)^d$. In this joint group the kernel on $\Omega$ projects onto the group of exponent vectors of relations. A tuple of proposed images in $Z^d$ defines a homomorphism precisely when the corresponding sums for generators of that relation group vanish. This is a kernel calculation in an abelian permutation group. The same joint action supplies a word exponent vector for any element of $H$, sufficient to evaluate the homomorphism there.

Thus $R_0$ and its additive subgroups use polynomial-degree faithful permutation representations. Products of elements can be evaluated on generators by the formula of Section 3. For (1) it suffices to use generators of each $K_x$. Find $z_i(k)$ by taking any element of $Z$ sending $x$ to $P_i(k)x$, possible by Section 2. The sum in (1) is a homomorphism of the additive parameter group into $Z$. Require its image element to fix $x$ by adjoining the corresponding action and taking a stabilizer. All conditions can be imposed together using separate copies. Similarly compute $Z(R)$ additively by imposing commutation with additive generators of $R$. The list sizes are polynomial, as a generating list can always be shortened by discarding each generator already in the preceding subgroup.

It remains to compute primitive idempotents. Split $Z(R)$ into its prime power components by Chinese remainder scalars and consider one nonzero component $D$ killed by $p^a$. In $\bar D=D/pD$ compute the fixed vector space of $v\mapsto v^p$ by linear algebra over $\mathbb F_p$. This map is linear by commutativity. For a basis of $\bar D$, greedily take generators independent modulo $pD$ by subgroup membership. Coordinates can be read by lifting an element through the joint action of the basis generators and their formal coefficient vectors over $\mathbb F_p$, adding generators of $pD$ with zero coefficient vector.

For each fixed-space basis element $v$, the elements
$$
 1-(v-c)^{p-1}\qquad(c\in\mathbb F_p)
$$
give orthogonal idempotents summing to $1$, with $v$ acting as $c$ on the corresponding summand. These identities follow modulo $X^p-X$ by evaluation at all field elements. Refine the partition by products for successive $v$, omitting zeros. There are at most $\dim\bar D$ nonzero terms by linear independence. Every idempotent lies in the fixed space and hence acts by a scalar on each final term, proving primitivity. Each idempotent lifts uniquely through the nilpotent ideal $pD$. Indeed starting with any lift $w$, replacing $w$ by $3w^2-2w^3$ squares the ideal containing $w^2-w$, and two lifts that are idempotents have both cross-products with the other's complement nilpotent and idempotent, hence zero. This also shows that orthogonality and the sum are preserved. These steps take polynomial time since $p\le|\Omega|$. The resulting projections of Section 4 evaluated on generators produce the required subgroups. This finishes Theorem 1.

## 6. Rigid comparison from the individual actions

A base for a permutation group is a tuple with trivial pointwise stabilizer. Test the base bound of Theorem 2 by trying tuples. Allow vertex colors and labels on ordered vertex pairs, including absence of edges.

Write $\Omega_i$ for the $H$-orbits on vertices and define
$$
 D_{ia}=\Omega_i\Big/\prod_{c\ne a}H_c,\qquad D_a=\coprod_i D_{ia}.
$$
Here the quotient is the set of orbits of the indicated subgroup. The map
$$
 \Omega_i\longrightarrow\prod_a D_{ia}
$$
is a bijection. In fact for $x\in\Omega_i$ and $h\in H$ the $a$ coordinate of $hx$ depends precisely on the coset of $h_a$ modulo $K_x\cap H_a$, since $K_x$ splits. All combinations therefore occur exactly once. The action of $H_a$ on $D_a$ is faithful and has the same minimum base size as on $\Omega$. Fixing a vertex under this factor is exactly fixing its $a$ coordinate. When $H=1$, each $\Omega_i$ is a singleton and the empty product convention applies.

Use nodes for the indices $i$ with their vertex colors and nodes of a separate type for the factors $a$. Use the following [tuple data](SubdirectLifting.md) on each $D_a$.

* For ordered tuples of lengths $1$ through $b+1$ use their $H_a$-orbits as nodes. Link them to $a$ and to the indices $i$ of the entries. Record length, equality pattern, size of the tuple orbit and projection to every nonempty increasing subsequence.
* For each length up to $2b+1$ record the list of all these subtuple nodes that occur simultaneously on one tuple. Use a fixed position order and one record per distinct list.

An isomorphism of the data mapping $a$ to $a'$ lifts to a bijection $f_a$ of the respective coordinate domains, unique modulo $H_a$ on the source, conjugating $H_a$ to $H'_{a'}$. For the proof take a nonempty base tuple $t$ of length at most $b$. Its tuple orbit has maximum size, namely $|H_a|$. The same maximum on the target is the target group order. Fix a representative $t'$ of the corresponding target tuple orbit, again a base. For any $u\in D_a$, the image node of $(t,u)$ forces a single corresponding $u'$ over $t'$. Applying the inverse construction gives bijectivity. For any tuple $s$ of length at most $b+1$, the simultaneous list on $(t,s)$ maps to a realized list. Align its prefix with $t'$ by the target group. All remaining entries are then forced by the one-point rule, showing that $f_a$ realizes the node image of $s$. A permutation fixing all tuple nodes lies in $H_a$ by aligning its image of $t$ and applying the same rule. This proves the coset and conjugation assertions.

Finally for each $H$-orbit on ordered vertex pairs add one record with the two orbit indices, the pair label and the incidences to the pair nodes on $D_a$ obtained by projecting the two vertices, one node per factor. These incidences are an unordered set across factors. The two indices and the projected nodes determine the pair orbit uniquely. Indeed on a fixed pair of vertex orbits the pair orbits are exactly products of the coordinate pair orbits because the factors act independently.

An actual graph isomorphism conjugates the full groups and hence preserves all these records by Theorem 1. Conversely, given a correspondence of records, the $f_a$ combine by the product bijections to a vertex bijection. It realizes every pair record, hence preserves the graph, and conjugates each factor to its indicated partner. For a self-comparison this lift belongs to $H$, so it fixes each factor under conjugation, fixes the vertex orbit indices and acts on every $D_a$ through $H_a$. Thus it fixes all tuple and pair nodes. The data are rigid.

The coordinate sets have size at most $|\Omega|$ individually per factor. There are at most $\log_2|H|$ factors. The final pair records can be formed by enumerating actual vertex pairs. Encode each typed relation by a node for each distinct record with position-colored links to its arguments, keeping the unordered incidences separately typed. Subdivide links by typed vertices if needed, with no duplicate links of a given type and endpoints. Auxiliary vertices then have forced images. The whole construction and the recovery of a lift are polynomial, proving Theorem 2.

## 7. Scope and examples

The finest decomposition refines every compatible splitting whose projections commute with $J$. Passing to finer factors preserves a base bound since a base for a group also works for subgroups. Here are three cases.

* A direct splitting into pairwise coprime orders qualifies. Each point stabilizer splits since each component of an element is a power of that element. Off-diagonal homomorphisms vanish by coprimality. This includes nilpotent $H$ when each Sylow subgroup separately has a bounded base.
* A direct splitting in which each factor has a private faithful orbit qualifies **provided** the point stabilizers split. Here a private faithful orbit is one on which that factor acts faithfully and the others act trivially. Every map in $J$ preserves the kernel on that orbit, as it is the intersection of the corresponding point stabilizers. This eliminates all incoming off-diagonal maps to the factor.
* For abelian $H$ the ring $R$ is simply the ring of endomorphisms preserving every point stabilizer. The projections are the primitive central idempotents. There is no merging step since there are no nonabelian coordinates.

For an example of the central correction, let $H=S_3\times C_2$ act through the regular actions of the two quotient maps $(g,a)\mapsto g$ and $(g,a)\mapsto a+\operatorname{sgn}(g)$, with sign in additive notation. Include also a third orbit with the regular action of $H$. The original projection $(g,a)\mapsto(g,0)$ fails to preserve the second kernel. The corrected projection $(g,a)\mapsto(g,\operatorname{sgn}(g))$ and its complement split all stabilizers. Each new factor has a private faithful orbit and the third orbit sees both.

For a larger example fix an odd prime $p$ and take $s\ge3$. Let $P$ consist of triples $(u,v,z)$ for $u,v\in\mathbb F_p^s$, $z\in\mathbb F_p$, with multiplication
$$
 (u,v,z)(u',v',z')=(u+u',v+v',z+z'+u\cdot v').
$$
Write $L=\{(u,0,0)\}$. Its conjugates consist of the graphs $(u,0,\ell(u))$ of all linear functionals on the first vector space. Their intersection is trivial, but intersecting $r$ such graphs leaves dimension at least $s-r+1$. The action on $P/L$ is therefore faithful with base size at least $s+1$. The center is the last coordinate and has order $p$, so $P$ is directly indecomposable since every nontrivial finite $p$-group has nontrivial center.

Use $s$ copies $P_i$ of $P$ and give each of the following vertex sets its own color.

* Take a regular orbit $P_i$ and a coset orbit $P_i/L_i$ for each $i$. Within the regular orbit label the ordered pair $(g,h)$ by $g^{-1}h$. Join the coset points to their members.
* For each consecutive pair take $P_i\times P_{i+1}$ and join each of its points to the corresponding two regular points.

Use a common absent label elsewhere. The automorphisms are exactly $\prod_i P_i$. The pair labels force a left translation on each regular orbit, all other vertices are determined by incidence, and every such choice works. All stabilizers split, and the regular orbits are private and faithful. Thus the factors of Theorem 1 are exactly the $P_i$, with $b=1$. The whole group needs at least $\lceil s/2\rceil$ pins since each vertex involves at most two factors. Its order is $p^{s(2s+1)}$ while the number of vertices is $O(s p^{4s+2})$. The coset orbits show that a bound on the base of each induced orbit action cannot replace the factor condition here. Consecutive mixed orbits also prevent any nontrivial decomposition on disjoint supports.

The example can use ordinary colored graphs by encoding ordered labels with typed pair and position vertices. Every new point then has stabilizer the intersection of the stabilizers of its defining endpoints. Splitting and the private faithful orbits persist. Each point touches at most four factors, so the global base still grows.

Invariance can genuinely prevent a finer splitting. Take $H=\mathbb F_p^{s+1}$ acting by translations on $s$ copies of $\mathbb F_p^2$ via $(a_0,\dots,a_s)\mapsto(a_0,a_i)$ on copy $i$, for $s\ge2$. The coordinate factors split all point stabilizers. But $J$ contains the coordinate projections and each map carrying coordinate $0$ to one other coordinate and killing the rest. Commutation with these forces a scalar matrix. The finest invariant compatible decomposition has only one factor, and a base needs all $s$ copies.

## 8. The unknown group

For fixed $b$ call the factor bound of Theorem 2 the test on a permutation group. It is a polynomial-time test independent of whether that group is full. For a proposed graph group $H$ require it to pass and also require passage by both supplied stabilizers in every [maximum-orbit comparison](MaximumOrbits.md). Call these requirements coverage.

For each $\mathcal C\in\{\mathsf P,\mathsf{NP},\mathsf{UP}\}$ the following statements are equivalent.

1. Rigidity of graphs belongs to $\mathcal C$.
2. The total predicate that $H$ is the full automorphism group of the input graph and satisfies coverage belongs to $\mathcal C$.

Indeed first check coverage and subgroup inclusion on generators. In each comparison use Theorem 2 on the two marked graphs with the supplied groups, and require rigid nonisomorphism of the outputs. For full groups, nonisomorphism of rigid outputs is tested by rigidity of their disjoint union with a new root of a common color joined to the old vertices on each side. Colors can be encoded by asymmetric pendant paths as in the maximum-orbit argument. All operations have polynomial bounds also for incorrect groups.

When $H$ is full all comparisons have full supplied groups and are nonisomorphic. If $H$ is proper, in the chain pinning a largest remaining orbit at each step take the last stage with strict inclusion in the true stabilizer. After pinning the chosen $x$ the two stabilizers agree. A true image $y$ outside the proposed orbit must lie in a proposed orbit at least as large as that of $x$, since the proposed stabilizer of $y$ is contained in its true stabilizer of order equal to the proposed stabilizer order at $x$. Maximality gives equality and fullness at $y$. This is one of the comparisons, with full groups on both sides and isomorphic marked graphs. Its outputs are isomorphic, so the required rigidity fails. This proves the forward direction, with unique words in the UP case for the true group. For the reverse direction take the trivial proposed group.

Thus under rigidity in UP the total language of positive graph comparisons with covered source is in UP. Guess the canonical stabilizer-chain code for the full source group, verify it by the preceding test and use the least comparison in its coset as in the maximum-orbit argument. Nonisomorphism with both sides covered is also in UP by verifying both groups and applying Theorem 2. The latter assertion works with NP in place of UP. Without a rigidity hypothesis one can strengthen source coverage by requiring a fixed polynomial-time invariant to distinguish the constructed graphs on every marked comparison. Positive comparison with this strengthened source condition belongs to UP by the same decisive-pair proof.

For the deterministic search version under rigidity in P, the maximum-orbit group construction applies on graphs for which **every pointwise stabilizer** in the true group satisfies the factor bound. The decisive comparisons have such stabilizers and a map of their rigid outputs can be found by further pinning, then lifted by Theorem 2. Wrong group data can be skipped on test failure, and maps are verified before use. The stronger condition holds for the coprime example under bounded bases per factor, since pinning preserves that splitting into subgroups of pairwise coprime orders. It also holds in the example with regular and coset orbits. Pinning restricts each factor independently, and the old private regular orbit still contains a private faithful regular orbit for each remaining nontrivial factor. No general coverage or rigidity hypothesis has been established here.
