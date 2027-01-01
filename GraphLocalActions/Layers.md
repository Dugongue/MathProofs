# Sylow recovery through overlapping sets and hidden Johnson products

Local Sylow loss need only be bounded where we introduce freely permuted points. We can introduce any polynomial number of further points by their memberships in earlier sets. There is **no Sylow loss bound** at those steps. Sets can overlap arbitrarily and the number of successive levels can grow with the input. We also give a version where the set descriptions are themselves unknown and can be uniquely certified.

Use graphs or explicit tables of fixed arity with input size $N$, allowing named colors. All auxiliary sizes have fixed polynomial bounds. Use binary logarithms with fixed invariant ceiling conventions. Write $\widehat\Gamma_d$ for finite groups all of whose composition factors embed in $S_d$, including the cyclic factors.

We use [Recovery](../GraphSylowTransport/Recovery.md), especially the lists in Section 2 and the visible-section argument of Sections 4–5, and [Trees](../GraphSylowTransport/Trees.md). We detail the modifications to their group arguments. We use the explicit string and subset-family results of [Xuda Ye, Chapters 2, 22 and 23](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), including the input from [Ye, Chu and Lin](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf). In particular a listed family of subsets of an explicit permutation domain can be transported or canonized under a supplied group in $\widehat\Gamma_d$ in polynomial time for $\log^2(d+2)=O(\log(N+2))$. These are external manuscript dependencies. We make no priority claim.

## 1. A layered description

Let $X$ have point set $\Omega$ and group $G$. A description has disjoint levels of points, with the original points distinguished as a set. Start from a fixed root. The following operations use only earlier levels. All levels and tags are explicit, and all permutations preserve them.

* **Fibers.** For each parent in a specified set of earlier points attach new children, with a single parent per child. An ordered tuple of bounded length of earlier points can also be a parent, with stabilizer fixing its entries in order. Child maps are initially unconstrained apart from preserving parents and given colors.
* **Subsets.** Each new point has a distinct code consisting of a tag and a subset of a disjoint union of named bounded Cartesian powers of earlier levels. Every allowed map sends codes to codes by the induced action. This includes a single subset of earlier points. For example a point can name a product coordinate by the binary relation of agreement in that coordinate.

Additional explicitly given relations of bounded arity may be imposed on the combined domain. Include the original relations. A point can be used in arbitrarily many later levels. No copies of whole subtrees are required.

For moving a description require each auxiliary point to have a unique external name over $\Omega$ made by successive subset steps starting with the original points. The names and incidences must be preserved. They can use their own order of construction unrelated to the order above. A name can simply be a subset of original points with a type tag. This gives at most one extension of any original bijection between specified descriptions. Identify copies differing only in notation by ordering the names on the labeled input. The naming convention also permits testing an extra description constraint inside a supplied coset on $\Omega$ by the subset-family algorithm. The name incidences are included among the final constraints on the combined domain.

Write $P$ for the stabilizer in $G$ of a fixed description, or equivalently its action on the combined domain by unique extension. For a fiber with parent $v$, write $P_v$ for its parent stabilizer and $P(v)$ for the induced action on its $m_v$ children. At a prime $p$ put
$$
             t=\max_{\text{fibers }v}
               \left(v_p(m_v!)-v_p(|P(v)|)\right)
$$
with empty maximum zero. There is no term for a subset step. Fix a constant $C$ and a polynomial list of primes of polynomial value. The qualification condition is
$$
                \log^3(2p(t+1))\le C\log(N+2).              \tag{1}
$$

**Theorem 1.** Suppose a polynomial-time rule produces a polynomial-size set of descriptions carried as a family by all isomorphisms. If at least one description qualifies at one listed prime, we can recover $G$, a canonical image and a witnessing map with a unique polynomial-time verification transcript. Existence of such a pair is in UP. On two qualifying inputs both comparison and noncomparison are in promise UP, and the exact comparison count has a unique transcript. The source condition suffices for a positive UP verifier.

## 2. Computing intersections and canonical images

Use $M\ge N+2$ polynomially bounding the combined domain, all parent sets and the family size. For $R\le P$ a $p$-group, form the characteristic tree on each fiber for the action induced by $R_v$. Use the orbit partition and recursively the fibers of the order-dividing-$p$ part of the center on each transitive piece as in Recovery, Section 2. Every map of descriptions conjugating the $R$ actions matches these trees. A permutation need not fix a parent in order to transport its tree.

If $S$ is Sylow in $P$ and $R\le S$, then
$$
 v_p([P_v:S_v])=\log_p|S v|-v_p(|P v|)\le\log M,\qquad
 [S_v:R_v]\le[S:R].
$$
Thus the local loss of $R_v$ is at most $t+\log M+\log[S:R]$. Put
$$
          b=\left\lceil\log\big(2p(t+3+3\lceil\log M\rceil)\big)\right\rceil.
$$
For the subgroups of index at most $M^{12}2^{K b^2}$ used below, with a fixed sufficiently large $K$, Recovery, Section 2 gives branching $d\le 2^{O(b)}$. Its elementary bound at local loss $u$ is $O(p(u+1+\log M))$. As $b^3=O_C(\log(N+2))$, both the list costs and the string and family calls are polynomial.

**Transport with the added trees.** Before imposing the final extra relations, calculate all maps by processing the levels in order. Maintain one map and the entire prefix stabilizer, rejecting an empty coset.

* At a fiber level match parent colors recording rooted types of the local trees, with absence a separate color. This is string transport on earlier points or tuples. Lift the remaining maps by fixed correspondences of isomorphic rooted models and include independent rooted automorphism groups within fibers. These are built by permutations of children of equal subtree types. Restriction to the prefix and cancellation give the full extension coset. Its group stays in $\widehat\Gamma_{\max(5,d)}$ by closure under products, sections and extensions.
* At a subset level use the listed codes as a colored family on the earlier tuple domain. Apply subset-family transport in the prefix group. Each successful map extends uniquely by code equality. Carry the prefix along even if the induced action on new points has a kernel. This stage passes to a subgroup.

Finally impose all extra relations by string transport on tagged tuples. The name incidences are relations of bounded arity recording membership in a specified name. In a self-comparison denote the answer group by $D(R)$. We have
$$
                           N_P(R)\le D(R)\le P.
$$

The same calculation canonizes. At each step choose the canonical image of the type string or family under the prefix group, retaining a witness and the full new stabilizer. Use standard tree coordinates, ordering distinct codes by their tags and subsets on the current numbered prefix. For the next step fix a presentation of the group in the chosen coordinates independently of the incoming witness, for instance by least representatives at successive point stabilizers as in Ye, Chapter 2. Two isomorphic decorated prefixes then have identical numbered data. Use the canonical string calculation on the final relations and restrict to the original points in their resulting order. Each call uses domains of the original polynomial size with generator lists compressed on those domains. Costs add over the levels.


## 3. Generation and verification

Start with a Sylow $p$-subgroup $S$ of $P$. Enlarge $H$, initially $S$, by $D(S)$ and the groups $D(R)$ from the following tests until a round makes no change. For each fiber $v$, use Lists I and II of Recovery, Section 2, with the images of $S_v,H_v$ on that fiber in place of the two local groups, loss budget $t+\lceil\log M\rceil$ and parameter $b$. Include $S_v$ and take full preimages in $S_v$ of the listed groups. List I uses intersections of point and block stabilizers on orbits of the smaller group. List II uses nested invariant partitions of orbits of the larger one and preimages on a small intervening section. The list construction needs the loss bound for the smaller group and its containment in the larger one, without local Sylow maximality. The index bound in Section 2 includes the cost $[S:S_v]\le M$ of taking a parent stabilizer. The number of choices is polynomial overhead on $2^{O(b^3)}$, by the list estimates. There are at most $\log_2(M!)$ strict increases.

Here is why these tests generate the whole group even though the earlier levels need not form a tree. Use kernels of the action on **all levels through the current one**. At a subset step the kernel does not change. At a fiber step the kernel before the step acts inside the fibers, and its action there has kernel precisely the next kernel. Thus the intervening quotient embeds into the product of the local groups. In particular a later point with several earlier incidences never has to be assigned to just one of them.

For the proof of generation refine each fiber into the orbits and primitive block systems of Recovery, Section 3. Make choices on one parent per $P$-orbit and transport across its orbit. The choices are $P_v$-invariant, so this is well defined. These intermediate levels exist just in the group argument. The primitive local losses are at most $t$ by Recovery, Section 1. Within each fiber level the kernels of the refined levels give the same product embeddings as for a forest. The groups in these series are normal in $P$ since all hierarchies are transported. For a conceptual block $C$ within a fiber, its stabilizer lies in $P_v$ and is the preimage of the stabilizer of that block in the fiber action. This holds also for subgroups. The resulting lists of local subgroups therefore lift to exactly the subgroups of $S$ required in Recovery, Section 4.

For clarity, consider one step $E<F$ of the resulting ascending normal series, refined on an orbit of primitive actions by one local chief step as in Recovery, Section 4. Suppose $E\le H$. Writing $\theta_C$ for the primitive child action, put $B_C=\theta_C(E)$ and $P_C=\theta_C(F)$. The group $Q=F/E$ embeds subdirectly into the product of $P_C/B_C$ over that orbit. It is elementary abelian or a product of isomorphic nonabelian simple groups by the chief-step embedding. The tests required there are the preimage in $S_C$ of $B_C$, or the special alternating-product tests fixing one position or centralizing a three-cycle. For $B_C=1$ the needed block stabilizers are found by intersecting blocks with the appropriate smaller-group orbits. For $B_C\ne1$ primitivity makes $B_C$ transitive. Thus an $H_v$-orbit meeting $C$ meets every child of $C$, allowing the nested-partition test of List II. These statements involve just that fiber, so taking preimages in $S_v$ retains the full action away from it. They do not constrain any hypothetical independent lifts at other parents.

Now the lifting argument of Recovery, Section 5 applies to these normal sections of $P$. In particular, if a retained $R$ normalizes $E'\triangleleft F$ and contains $S\cap E'$, then $R$ is Sylow in $E'R$ since $S\cap F$ is Sylow in $F$. For $x\in F$ with $xRx^{-1}\le E'R$, Sylow conjugacy gives $ex\in N_P(R)\le H$ for some $e\in E'$, by discarding a left factor in $R$. In the coprime layers use $E'=E$. The fixed subgroups recovered in $Q$ span the elementary abelian layer by the averaged projections of single-coordinate vectors, or contain each simple factor of a nonabelian layer. For a nonabelian layer divisible by $p$ take instead the kernel in $F$ of each coordinate in turn. This gives surjection on the simple coordinates by the local tests. A proper subdirect subgroup would have index divisible by $p$, impossible since the image of $H\cap F$ already contains a Sylow subgroup. Elementary abelian $p$-layers are covered directly by $S$. Thus $F\le H$ at every step. The bottom kernel is trivial since we retain the full combined domain, proving $H=P$.

Guess the canonical subgroup table of $J\le P$, checking its generators on all relations. Use the measured losses in $J$ and require (1). Take $S$ Sylow in $J$ by [Kantor's algorithm](https://doi.org/10.1016/0022-0000(85)90052-2). Require $D(S)\le J$. The bound on the initial expanded trees holds with $J$ in place of $P$. Since $N_P(S)\le J$, the normalizer condition in $p$-groups forces $S$ Sylow in $P$. The measured losses are upper bounds for the true losses. Require equality of the reconstructed group to $J$, forcing $J=P$. Conversely the true table passes at every qualifying pair. For the canonical table use the lexicographically first representatives at every point stabilizer level and reconstruct them from the supplied generators by orbit traversal, as in [Verifier](../GraphSymmetryClosure/Verifier.md).

### A family of descriptions

For a certified description $T$ we know $P=G_T$. To find a map to another description $U$ in the family try every $V$ as inverse image of $T$. Compute $K_V=P_V$ and $K_U=P_U$ by point stabilization on the list. We seek maps carrying $(T,V)$ to $(U,T)$. Such a map takes $K_V$ onto $K_U$ by conjugation. It can be adjusted by $K_U$ to align chosen Sylow $p$-subgroups $A,A'$ of these two groups. Expand $T$ using $A$ and $U$ using $A'$. On the source $A$ lies in some Sylow of $P$ with index at most $[P:K_V]\le M$, so Section 2 applies. Reject a target incompatible with those branching sizes. The transport in Section 2 imposes $T\mapsto U$ with all original data. Inside the resulting permutation coset on original points impose $V\mapsto T$ by the external names, level by level, then their relations. All such groups are still in the required class. If any map $T\mapsto U$ exists, the trial for its inverse image succeeds.

One map for each attainable $U$, together with $P$, generates $G$. Recompute qualification for every pair from $G$ and require the initial guess to be the first qualifying pair. For canonical images take the least result of the Section 2 calculation over **all** qualifying pairs using a Sylow subgroup in each. Corresponding descriptions have conjugate stabilizers and the Sylow choices are adjustable inside them. The collection of outputs is thus invariant and every output is attained by a bijection. Matching canonical images gives a comparison, or inequality proves noncomparison. The positive count is $|G|$. With just the source promised, guess the least comparison modulo its full group. This proves Theorem 1. $\square$


## 4. Hidden products at arbitrarily many nodes

Assume a single polynomially constructed rooted tree on the original leaves, invariant under all comparisons, with an invariant designation of certain internal nodes. Take no unary nodes. A single designated star is allowed. The tree is given by its leaf sets. No coordinates are supplied at designated nodes.

**Theorem 2.** At the undesignated nodes impose (1) using the ordinary local action on children with a common qualifying prime. At each designated node impose instead the following condition on that action $L$. In some identification of the children with
$$
                      \prod_{i=1}^j\binom{[a_i]}{k_i}
$$
assume $L$ contains the independent alternating groups $\prod_i A_{a_i}$ and is contained in the group of independent letter permutations and permutations of positions having equal parameters. Here $a_i\ge7$, $1\le k_i<a_i/2$. Whenever $k_i=1$, assume that $a_i$ is prime. Alternatively a node may have a prescribed number of positions with every $k_i=1$ and every $a_i$ equal, in which case primality is unnecessary. The convention is fixed at each node and respected by comparisons.

On this promise the conclusions of Theorem 1 on group recovery, canonization, exact counts and comparison hold. There is no bound on the local Sylow losses at designated nodes, the number of coordinates, or the sizes of subtrees attached to a product. Actions at different nodes may be coupled.

### Rigidity of proposed coordinates

Suppose a second allowed model with parameters $c_h,q_h$ has its independent alternating actions contained in $L$. Then the two models agree up to reordering positions and relabeling letters. We give the heterogeneous-coordinate version of [Products, Section 3](../GraphSymmetryClosure/Products.md).

A 3-cycle in a proposed coordinate fixes a fraction
$$
                    1-\frac{3q_h(c_h-q_h)}{c_h(c_h-1)}\ge 1/7
$$
of the child set by counting subsets containing either all three or none of the moved letters. The inequality uses $q_h(c_h-q_h)\le(c_h^2-1)/4$. A nontrivial action on true positions would give a cycle of length three there, with at most $1/49$ of the tuples fixed since one value determines the other two. Thus the proposed base fixes every true position.

Every invariant equivalence for the proposed base is equality on a subset of proposed positions. Indeed the point stabilizer $L_h$ on a $q_h$-subset in $A_{c_h}$ is maximal and self-normalizing. It fixes just that subset. A larger subgroup contains a second subset stabilizer, hence the alternating groups on two complements each containing more than half the letters. These generate the alternating group on their union. In general for intersecting sets of at least four letters this follows with two common letters by conjugating 3-cycles through them to adjoin each new letter. With one common letter conjugate the second group by an element of the first moving that letter. The two copies of the second group now have at least two common letters, and their union meets the first set in at least two letters. Further conjugation by $L_h$, transitive on the original subset, proves maximality.

A class stabilizer containing the product of the individual point stabilizers either projects to $L_h$ or onto the full simple group in a position. In the latter case its intersection with that single factor is normal in the projection and contains $L_h$, so the full factor is present. Thus the class stabilizer is a product, and its orbit of the tuple is the whole class by transitivity. This proves the equivalence assertion.

Apply this to equality in each true position. Every true alphabet is a bijective copy of a product of some nonempty set of proposed alphabets. These groups of positions are disjoint by surjectivity onto all combinations of true values and cover all proposed positions by injectivity. For a prime-size true alphabet the group is a singleton and the proposed alphabet natural. Indeed $\binom c q$ for $2\le q<c/2$ is composite, being larger than $c$ and divisible by $c/\gcd(c,q)>1$. For a prescribed number of natural positions all groups are singletons directly.


Consider a remaining true position with parameters $a,k$, $k\ge2$. The proposed simple factors grouped there embed as a product in $S_a$ acting transitively on $k$-subsets. They therefore act transitively on unordered pairs. Indeed mark one orbit on pairs. Every $k$-set has the same number of marked pairs. For two letters $x,y$ subtract the counts on adjoining $x$ or $y$ to any $k-1$ others. Each such sum of differences vanishes. Comparing sums differing by one entry makes the differences constant and hence zero. So all pairs have the same mark.

This letter action is primitive since an invariant partition would distinguish pairs. Each nontrivial normal factor is transitive. If two occur, one acts regularly since its point stabilizer commutes with the other transitive factor. The order of the unique element in that regular normal factor carrying one letter to another is invariant on unordered pairs, since reversal inverts the element. This contradicts pair transitivity since alternating groups here have elements of orders two and three.

Write $c,q$ for the single proposed factor. Then $a\ge c$ by orders and $\binom a k=\binom c q$ implies $k\le q$. We are now in the single-coordinate case of Products, Section 3. The alternating group on the $c-q$ letters outside a chosen $q$-subset fixes the corresponding $k$-subset setwise. It fixes its $k$ letters individually by simplicity and orders when $c-q\ge5$. For $c-q=4$ we have $c=7,q=3$. If $k\le2$ use that $A_4$ has no quotient of order two. If $k=3$ here, $a=c=7$ follows at once and the action on seven letters is natural up to labeling by the automorphisms of $A_7$ (see [Dixon and Mortimer, Chapter 8](https://doi.org/10.1007/978-1-4612-0731-3)).

Outside that exception, the stabilizer in $A_c$ of one of the $k$ letters is maximal by primitivity and contains the alternating group on the $c-q$ outside letters. It must be intransitive on the $c$ letters, since otherwise conjugates of this alternating group cover the letters by intersecting sets and generate $A_c$. Its small orbit of size $v\le q$ has set stabilizer equal to this subgroup by maximality. Thus the letter action is equivalent to the action on $v$-subsets. For $v\ge2$ intersection sizes contradict pair transitivity. Hence $v=1$, $a=c$, and $k=q$. The alphabet bijection now commutes with the alternating action after identifying letters. It is the identity since a point stabilizer fixes just one subset. This proves the assertion.

### Building and checking the description

At each designated node guess the model. Sort positions by parameters, and require the coordinate list in the input order of children to be least under independent letter changes and permutations of equal-type positions. This is polynomial by successive point minimization in the permutation action on the children. The group has explicit generators there. These permutation computations use the usual [Furst–Hopcroft–Luks algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). All parameters and lists have polynomial length.

Expand the tree in order from the root, processing each original depth simultaneously, keeping node designations and conventions as colors. At an undesignated node use the original children as a fiber. At a designated node use these three steps.

1. Attach the positions as a fiber at the node, colored by parameters.
2. Attach the letters as a fiber at each position.
3. Introduce the original children as subset points. A child is encoded by the parent and the selected letters in each position, with the parent and letter sorts disjoint. This is a distinct code for each child.

Use a common schedule of steps, permitting empty sets where needed. The tree nodes have their leaf sets as external names. A position is named by its parent and the relation on pairs of leaves below it saying that their children agree in that coordinate. A letter is named by its position and the set of leaves below children containing that letter there. These names are distinct. For positions this uses the full Cartesian product, and for letters it uses all $k_i$-subsets with $0<k_i<a_i$. Name incidences and the parent restrictions use bounded arity. These names are independent of the chosen ordering of positions and letters.

Require that the computed automorphism group of the guessed description induce every independent alternating base at each original designated node, using the **stabilizer of that node** and membership tests on local 3-cycles. No lift of a 3-cycle is guessed. Check (1) on the expanded description with a fixed enlarged budget. More explicitly, if the allowed original loss at the chosen prime is $t_0$, the expansion needs at most $\max(t_0,1,\lceil\log_2(N+2)\rceil)$, since there are at most $\log_2(N+2)$ positions at a node and each letter action contains its alternating group. The logarithmic term is absorbed in (1) after changing the fixed constant. Use Theorem 1 on the singleton description to certify its stabilizer, enforcing the original loss requirement on the ordinary nodes as well. Only the **fixed-description** part of Theorem 1 is needed before invariance is proved.

On the promise any passing model has its independent alternating actions inside the true local actions. The rigidity argument makes its name system unique. Every genuine comparison transports the system to its counterpart, since transporting a model by the comparison again gives a permitted model on the other side. In particular for self-comparisons the description is invariant and the computed group is the whole group. Conversely choose the true models in least coordinates. They are transported as named systems by this same argument, so the group and all the required local projections pass. This proves unique existence. Canonical images and comparison now follow from Theorem 1. $\square$


## 5. Application on a quotient action

In [Combined, Proposition 1](../GraphSylowTransport/Combined.md), on the set $Z_U$ of orbits or terminal blocks, one can directly replace the family of trees by the family of descriptions of Theorem 1. Use descriptions carried by all admissible comparisons, and evaluate (1) in the corresponding description stabilizer of $J_U$. This preserves unambiguous recognition of the requirement, recovery of the whole admissible group and the two-sided comparison conclusion. Consequently this substitution is also valid at every required test of Combined, Theorem 2.

Indeed the table checks of permutations on $Z_U$ use the prescribed-lift test there. At each intersection in Section 2 above, first construct the prefix groups and impose all auxiliary constraints. Project the resulting coset to $Z_U$, retaining its bounded composition factors, then apply the supplied-coset lift of [Transport, Sections 3–4](../GraphSylowTransport/Transport.md). The additional name constraints for the second description in Section 3 can be imposed before this projection or on the projected coset before lifting. Unique external names ensure the self-comparison generators determine all their actions on the combined domain. No relation on $Z_U$ has to encode the predicate of admitting an actual lift. Once the image is recovered, lift generators and include the kernel as in Combined. On two successful inputs, try all pairs of qualifying descriptions at common primes. Any admissible comparison transports one such pair and can be adjusted by a target stabilizer to match the chosen Sylow subgroups. The same reasoning permits the hidden products of Theorem 2 on its stated structural promise. The latter is a promise argument and does not certify its own structural hypothesis on arbitrary inputs.

For an illustration take a graph whose vertices are the pairs of an $a$-element set, adjacent when they intersect, for $a\ge7$. Its automorphism group is $S_a$ on the pairs. Indeed maximal cliques of size greater than three are precisely stars, since a pair meeting two edges with common endpoint must either contain that endpoint or join the remaining two endpoints. The latter choice restricts the clique to a triangle. Thus every automorphism permutes the stars and their intersections recover the vertices. On the single star-shaped description tree with these vertices as children, the raw local loss at $2$ is
$$
       v_2\!\left(\binom a2!\right)-v_2(a!)=\Theta(a^2),
$$
where the first factorial is of the number of pairs. The designated-node construction uses a single position and $a$ letters with zero loss at that prime. The point of the layered construction is that the same replacement works simultaneously at moving nodes with arbitrary cross-relations subject to the stated local actions.

There is no bound here for a general local action without a qualifying description or a certified product representation. In particular these results do not place unrestricted graph isomorphism in FewP.

