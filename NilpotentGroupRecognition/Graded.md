# Propagating projective actions through a nilpotent group

A comparison of two colored graphs can come with a nilpotent subgroup of each automorphism group. If the subgroups are exact, every comparison must conjugate one to the other. The following criterion exploits this requirement without constructing the full permutation normalizer. It charges the linear actions on the first elementary abelian quotient of each local Sylow group. A single choice there controls every subsequent layer.

## 1. Statement

Let $X,Y$ be vertex-colored graphs on $n\ge 2$ vertices each, and give by generators nilpotent groups $A\le\operatorname{Aut}(X)$ and $A'\le\operatorname{Aut}(Y)$. In the definitions below use the same rules on the two sides. One may refine vertex colors first by ordinary color refinement with a common palette, replacing each color by the pair consisting of that color and the multiset of neighbor colors until the partition stabilizes.

Take a vertex orbit $O$ of $A$. For each prime $p\mid |O|$ let $O_p$ be the set of orbits on $O$ of the product of the Sylow groups at primes different from $p$. Write $P$ for the permutation group induced on $O_p$ by the Sylow $p$-subgroup of $A$. This is a transitive $p$-group. We have a canonical identification

$$
O\simeq\prod_{p\mid |O|} O_p .
$$

Indeed, every point stabilizer in a finite nilpotent group is the product of its intersections with the Sylow subgroups, as the primary parts of each element are powers of it. The separate orbit coordinates are the corresponding coset coordinates. This also proves that a permutation conjugating $A$ to $A'$ acts between matched orbits by separate maps on these coordinates.

On $V_1=P/\Phi(P)$ take a flag computed in polynomial time and respected by every graph isomorphism conjugating the given groups. The trivial flag is allowed. For a canonical choice, let $M=P/[P,P]$ in additive notation, so $V_1=M/pM$. Take the kernels of the maps

$$
V_1\longrightarrow p^jM/p^{j+1}M,\qquad x\bmod pM\longmapsto p^j x\bmod p^{j+1}M
$$

in increasing order of $j$, dropping repeated terms. Each jump dimension is the multiplicity of one cyclic order in $M$. Write $d_{p,j}$ for the dimensions of the nonzero successive quotients of the chosen flag at $O,p$.

**Theorem.** Fix $c\ge1$. Test the following conditions on each side.

1. For each individual orbit $O$,
$$
\prod_{p\mid |O|}\ \prod_j |\operatorname{PGL}_{d_{p,j}}(p)|\ \le n^c .
$$
2. Group the orbits by color, size and the compatibility test in Section 3. For each class of $r$ orbits, $r!\le n^c$. It suffices to impose this earlier, grouping only by color and size.

Under these bounds one can compute in deterministic polynomial time a coset of graph isomorphisms, possibly empty, containing **every** graph isomorphism conjugating $A$ onto $A'$. In particular if the supplied groups are exact the algorithm computes the full isomorphism coset. With inexact groups it can include maps that do not conjugate them. The bounds can be checked in polynomial time, checking the first before the second.

As usual $\operatorname{PGL}_d(p)$ is the quotient of the invertible linear group by the nonzero scalars. A one-dimensional jump costs one. There is no product bound over different vertex orbits, no bound on the primes, and no charge for the dimensions of the deeper central quotients. For a singleton orbit take the empty product.

## 2. Central layers and their affine actions

For one of the groups $P$ above put

$$
P_1=P,\quad P_{i+1}=P_i^p[P_i,P],\quad V_i=P_i/P_{i+1}.
$$

These are characteristic subgroups and central elementary abelian sections. The first section agrees with Section 1. Every nontrivial term decreases strictly. Indeed on the dual of the nonzero Frattini quotient of $P_i$, the $p$-group $P$ has a nonzero fixed vector by counting orbits. The resulting homomorphism from $P_i$ to the additive group of the prime field vanishes on $P_{i+1}$.

For $x\in O_p$ let

$$
D_i=((P_i\cap P_x) P_{i+1})/P_{i+1},\qquad W_i=V_i/D_i.
$$

Transitivity and centrality make $D_i$ independent of $x$. The $P_i$-orbits form a tree of partitions of $O_p$, from one part to individual points. In a $P_i$-orbit the children are its $P_{i+1}$-orbits. The action on the children is transitive with abelian acting group $V_i$, and a child stabilizer there is exactly $D_i$. Thus the children form an affine space with translation group $W_i$. Any conjugating map acts between corresponding child sets by an affine map with linear part induced by the map on $V_i$. Indeed evaluations of a translation and its conjugate agree under the point map. The same linear part works at all nodes of this level.

There are natural maps

$$
b_i:V_i\otimes_{\mathbb F_p} V_1\longrightarrow V_{i+1},
\qquad
s_i:V_i\longrightarrow V_{i+1}/\operatorname{im} b_i .
$$

The first takes a pair of representatives to their commutator. In $P/P_{i+2}$ all such commutators are central of exponent dividing $p$, so the pairing is multiplicative in each argument and kills $P_{i+1}$ in the first argument and $P^p[P,P]$ in the second. The second map takes a representative to its $p$th power modulo $P_{i+2}$ and the commutator image. Changing the representative by $P_{i+1}$ has no effect since that subgroup is central of exponent dividing $p$ modulo $P_{i+2}$. After removing the commutator image the powers are additive even in characteristic two. Both maps are linear on their displayed domains and $s_i$ is surjective by definition of $P_{i+1}$.

All these data are polynomial to construct. Use [permutation group algorithms](https://doi.org/10.1016/j.ic.2006.02.002) for orbits, generators of point stabilizers, membership and orders, and the [Sylow algorithm](https://doi.org/10.1016/0022-0000(85)90052-2). Generate $P_{i+1}$ by taking the normal closure in $P$ of the indicated powers and commutators on generating sets. Killing these in the quotient makes the image of $P_i$ central of exponent dividing $p$. Normal closure uses generator conjugations and strict subgroup enlargements. There are at most $\log_2(n!)$ strict decreases or enlargements in a chain.

For elementary abelian sections, independence is membership testing modulo earlier basis lifts and the lower subgroup. Coordinates also have polynomial cost. For example, for each coordinate take the subgroup generated by the lower subgroup and all other basis lifts. Test the $p\le n$ possible coefficients by membership after removing that power of the remaining lift. Compute $D_i$ from a point stabilizer in $P_i$. The height flag of Section 1 uses these same operations on consecutive power images modulo the derived group. Affine child coordinates use one chosen origin and traversal by the translation generators.

## 3. Which actions need to be listed?

Suppose $V_i$ already has the flag $F_0=0<\cdots<F_a=V_i$ and denote the initial flag on $V_1$ by $J_0=0<\cdots<J_b=V_1$. Form a flag on $V_{i+1}$ by adding the following spaces successively to the running span.

* Add $b_i(F_u\otimes J_v)$ for $1\le u\le a$, $1\le v\le b$ in lexicographic order of $(u,v)$.
* After reaching $\operatorname{im} b_i$, extend by the preimages of $s_i(F_u)$ in increasing order of $u$.

For the first part each new quotient receives a specified surjection from

$$
(F_u/F_{u-1})\otimes(J_v/J_{v-1}).
$$

Indeed both earlier-factor terms have already been included. For the second part the surjection is from $F_u/F_{u-1}$. Record the source indices even for a zero increment and drop the zero increments before the next iteration. Finally project the flag on each $V_i$ to $W_i$, again recording the surjection from each graded piece to the corresponding increment of the projected flag.

For a proposed match of orbits $O,O'$ require equal colors, sizes, flag shapes and increment data, where the latter means the sequence of indices and dimensions. For each $p$ list tuples of invertible maps between the corresponding first graded pieces up to a separate scalar on each piece. There are exactly the factors counted in condition 1. One can normalize the first nonzero entry to one. Even enumerating all matrices for one piece at a time is polynomial, since

$$
p^{d^2}= |\operatorname{PGL}_d(p)|(p-1)\left(\prod_{j=1}^d(1-p^{-j})\right)^{-1}
$$

and the last product is bounded below by a positive absolute constant.

Propagate each tuple through the recorded surjections. For a surjection from a tensor product, take the tensor product of the two available maps. For a single source piece take its available map. Require the resulting map to carry the source kernel onto the target kernel. This forces an invertible map on the quotient. Changing either input representative multiplies the result by a scalar, so it forces a **projective** map without any choices of scalars. For a zero quotient only the kernel test is needed. This proves inductively that every surviving tuple determines all projective maps on the successive quotients of the flags of $W_i$. The cost is polynomial as every layer has polynomial dimension, each tensor product uses only two such spaces and each next flag has at most the dimension many nonzero increments.

Call two orbits compatible if some tuple survives all these checks. Compatibility is an equivalence relation on orbits of the two structures taken together. Identity tuples pass, inversion reverses every kernel test and composition preserves every test, with the induced projective maps composing on every nonzero quotient. Every actual conjugating comparison supplies a surviving tuple by the naturality of $b_i,s_i,D_i$ and the initial flags. These checks need not recognize the tuples arising from actual group isomorphisms.

## 4. Constructing a group of candidate maps

At each node whose children form an affine $W_i$-space, refine the children by the coset partitions of the projected flag in descending order, starting at the full space. The new child sets are affine spaces for the individual graded pieces. Choose origins to coordinatize all of them. Omit trivial splits. Form the tree on $O$ by following its prime coordinates in increasing prime order, grafting the next coordinate tree at every leaf of the preceding one. The canonical product identification in Section 1 identifies the leaves with $O$.

Between compatible orbits allow all tree maps with the following rule. Choose one surviving tuple for the whole orbit. At every node require an affine map with linear part in the projective class forced at that step. Translations and scalar multiples of the linear part may be chosen independently at every node. This contains all required comparisons. The rule is closed under composition and inversion by Section 3. A map satisfying it exists for every surviving tuple by choosing one linear representative and zero translation at each node.

For a single orbit this gives a permutation group. Mapping each tree automorphism in this group to its list of induced projective classes is a homomorphism. The list uses one class per nontrivial branch level, independent of the node at that level. Read it from the action on the children at any one node of the level, using the origin and a basis to obtain the linear part. Its image has order at most $n^c$, since different first tuples may give the same list. The kernel allows exactly the independent local maps

$$
x\longmapsto b+\lambda x,\qquad \lambda\in\mathbb F_p^\times .
$$

Indeed the identity tuple realizes every such assignment. On a child set of size $q=p^a$ the local order is $q(p-1)\le q^2$. Thus the product of local kernel bounds along a path is at most $|O|^2$, since the child numbers multiply to $|O|$. Generate the kernel by lifting local generators with unchanged coordinates below each node. Add one representative per surviving tuple to generate the entire group.

Match the two sides by compatibility classes, rejecting unequal class multiplicities. Within each class choose a fixed reference orbit and one allowed identification with it for every member. Allow all permutations of the member orbits and all independent allowed maps within them. The reference identifications and closure under composition give generators for this group on the source and one coset representative to the target. The number of generators and the sizes of their permutation descriptions are polynomial. Every desired conjugating graph isomorphism is in this coset.

## 5. Imposing the graph relations

We detail the complexity because enumerating independent projective lists on every orbit at once could be exponential. Color the ordered pairs of vertices by adjacency and the endpoint colors. Process one ordered pair of compatibility classes at a time inside the current coset of candidate maps.

First split by the induced permutations of the two classes of orbits. The image of the current source subgroup has order at most $n^{2c}$ by condition 2. For each choice the domain subgroup now fixes all individual orbits within the two classes setwise. Process their ordered orbit pairs successively. For one such pair split by the two projective lists of Section 4. This costs index at most $n^{2c}$, using the actual joint image. Both splits work also for repeated classes or orbits. Every projected image here can be enumerated with lift representatives and kernel generators by traversal and Schreier generators.

For a fixed choice of the lists, use the ordered-pair tree obtained by grafting the second orbit tree at the leaves of the first. The remaining source subgroup acts on this tree with product of child action bounds along each path at most $n^4$. To test colors on a subtree, use a representative specifying its target and a source subgroup stabilizing its root. Enumerate the induced permutations of the children, and for each chosen permutation impose the color conditions in the child subtrees successively inside the kernel coset. At a leaf compare the colors directly. The number of visits to a node in a tree call is at most the product of the action bounds at its ancestors. The trees have polynomial size.

At every split combine all successful cosets before proceeding to the next constraint. On a domain invariant under the current source subgroup, the solutions of a color condition are empty or a coset of the source color stabilizer there. This follows by comparing any two solutions. Thus one successful representative, the source subgroups of the successful cosets and the relative representatives generate exactly the answer coset. During recursion the corresponding invariant domains are the classes, the individual orbits after fixing their permutation, and the child subtrees after fixing the parent permutation. Keep generators on the original vertex set, shortening by permutation membership after each operation. The polynomial factors for the class split, the projective split and the tree call multiply only once per ordered orbit pair within a class choice. Summing over the polynomially many pairs proves the running time. The remaining coset satisfies every graph constraint, proving the theorem.

## 6. Use in table verification

Apply the [two-pin verification](Recognition.md) to a proposed subgroup $H$ of the full group $K$. At every missing image $i\mapsto y$ test the ordered pins $(i,z)$ versus $(y,i)$ with the earlier points fixed, for every possible preimage $z>i$. Take the corresponding subgroups of $H$ fixing the earlier vertices and both pins. Use the criterion directly when these groups are nilpotent. One may also first apply the [Sylow partition construction](../IsomorphismWithFewWitnesses/Nilpotent.md) to obtain nilpotent subgroups, using the same deterministic rule on both sides of a comparison. Require every required test to meet its budgets and report no comparison.

If $H=K$, each test starts with exact groups and nonisomorphic inputs. Exactness and existence of comparisons are preserved by the partition construction. If $H<K$, take the last level where the candidate point stabilizer is proper. The next point stabilizer is exact, and orbit-stabilizer gives a missing image and a preimage producing an isomorphic pair with both supplied groups exact. This test either fails a budget or finds a comparison. Hence every passing table is full. With a canonical table encoding there is exactly one witness whenever the true table is covered. This argument needs no nilpotence assumption on $K$ itself.

## 7. Example with large costs at deeper levels

For $r\ge 2$ put

$$
D=\prod_{j=2}^{r+1} C_{3^j},\qquad m=|D|.
$$

Take three copies of its directed Cayley graph with one separate edge color for each standard generator. Add an anchor adjacent to all original Cayley vertices of each respective copy. Arrange the three anchors in a directed triangle. Give the anchors a new color. Represent each directed edge by an undirected path with two new internal vertices colored by its type and their ordered positions, keeping the original Cayley vertices in their own color. This includes a distinct edge type for the triangle.

A color-preserving comparison within a Cayley copy is forced by the image of the identity since it respects each generator step. The full group is therefore $D^3\rtimes C_3$ with cyclic rotation of the copies. On the orbit of the Cayley vertices and on each orbit of a generator path role it acts faithfully with degree $3m$. On the anchors and each triangle path role the induced group is $C_3$. The abelianization of $D^3\rtimes C_3$ is $D\times C_3$, by identifying the three factors in the abelian quotient. Every height jump is one-dimensional. Thus the projective cost is one and each color has one orbit.

In the [earlier affine tree bound](../IsomorphismWithFewWitnesses/Nilpotent.md) the first Frattini split on the main orbit separates the three copies. Indeed the commutator subgroup contains every translation with opposite entries in two copies and zero in the third, and the Frattini subgroup fixes the three copies. The subsequent action on one copy is regular by $D$. Its successive Frattini branch dimensions are $r,r,r-1,\ldots,1$. The product of local affine orders along this path is $3^{\Theta(r^3)}$, superpolynomial in the graph size $O(rm)=3^{\Theta(r^2)}$.

One can keep this difference on a two-pin test in a graph with nonnilpotent full group. Adjoin the disjoint union of an ordinary triangle and a four-cycle with a common fresh vertex color. Order a triangle vertex first. In the test with this vertex as $i$ and $y,z$ on the four-cycle, the additional group on either side is a product of two order-two groups and the entire action on the main part remains. The original full group contains a direct factor $S_3$.

In fact every two-pin test in this ordering has nilpotent supplied groups for the true table, since the first vertex is pinned on both sides. In the main part any pin fixes the anchor rotation. Each copy then either retains its translations or has a fixed Cayley vertex. A pinned generator path position fixes its incident Cayley endpoint. Color refinement distinguishes all Cayley vertices in such a copy by propagation along the directed generator steps, then distinguishes their path positions as well. A pinned triangle path position fixes the anchors without requiring a pin on a Cayley vertex. Consequently each main color after refinement has at most three orbits, with the nontrivial copy actions still of the indicated cyclic product type. The added part has bounded size. Thus fixed polynomial budgets work throughout.
