# Comparing real point sets by distance thresholds

All sets are finite, with distinct points and optional named colors. We use squared distances, needing only an exact total order on the distances of both inputs together, including ties. For example supply the two distance matrices with values replaced by joint ranks. The promise is that these ranks describe Euclidean point sets of affine dimension at most $d$. One does not have to recover the coordinates. An extra marked origin can impose linear rather than affine comparison.

**Theorem 1.** A deterministic algorithm computes all color-preserving isometries between the sets, returning emptiness or a bijection and generators of the source isometry group. Its cost for explicit size $L$ is
$$
  2^{O(\log^2(d+2)+\log^2(m+2))}L^{O(1)}
     \ \le\ 2^{O((d+1)^2)}L^{O(1)} ,
$$
where $m$ is the maximum number of foreign children touched at one point in the hierarchy below, taken over both inputs. One can replace $m$ by the smaller quantity in Section 3.

The inputs to this result include [Linear, Theorem 1](Linear.md), [Blocks, Theorem 1](Blocks.md), and [the fixed normal series theorem](../GraphOrbitDescent/Tower.md), hence their preprint dependencies. We give the full reduction. In particular there is no enumeration of a whole geometric automorphism group. This matters for real configurations. In $r$ orthogonal planes place one regular $s$-gon per plane with common center zero. There are $rs$ points but at least $s^r$ linear symmetries.

For context, see [Evdokimov and Ponomarenko on geometric isomorphism](https://doi.org/10.1016/S0022-4049(97)00014-5), [Arvind and Rattan on rational point sets](https://eccc.weizmann.ac.il/report/2014/070/) and their [reduction using eigenspace projections](https://arxiv.org/abs/1408.3510). We will use projected point sets too. For them we use exact distance comparisons without assuming the existence of a discrete lattice spanned by real projected points.

## 1. The hierarchy and group bounds

Starting at singletons, take the connected components after adding all edges in increasing order of distance, handling ties simultaneously. Keep each new component once as a node. The maximal proper subnodes of a node are its children. Nontrivial nodes have at least two children and carry the threshold $\delta>0$ at which they formed, in ordinary distances for this proof. The root is the full set. Empty sets are compared directly.

Two children of the same node are neighbors if some cross pair is at distance $\delta$. This neighbor graph is connected. All cross distances are at least $\delta$. A point in one child touches another child if the latter contains a point at distance $\delta$ from it. Choose one such point in each child touched. These chosen points have pairwise distances at least $\delta$, so the open balls of radius $\delta/2$ around them are disjoint and inside a ball of radius $3\delta/2$. By volume in dimension $d$, the number of children touched is at most $3^d$. This proves $m\le3^d$ with the maximum taken to be zero if there are no such points.

The hierarchy on any node is intrinsic to its point set. Before a node forms, its earlier components have no edges leaving the node at those earlier thresholds. Its least connecting threshold is its formation threshold. Consequently every isometry of two nodes respects this hierarchy and the neighbor relation.

Every group of distance-preserving permutations of a subset lies in $\mathcal C_1(t)$ for $t=\max(5,10^{10}\max(1,d)^2)$ by [the linear group bound](Linear.md). Indeed the permutations preserve the centroid and the Gram matrix of the centered points by double centering the squared distances. They therefore induce orthogonal operators on the real span, faithfully since points are distinct. This argument works also after imposing any number of additional named predicates. Here $\mathcal C_1(t)$ means a nilpotent normal subgroup with quotient having **all** composition factors embedding in $S_t$. Its Fitting subgroup can be used as that normal subgroup. The argument needs no construction of the linear representation.

## 2. Assembling one pair of nodes

Compute transporters for all ordered pairs of nodes in both hierarchies, including pairs on the same side and self-comparisons. Process in increasing maximum node size. Different sizes, distinct formation thresholds of nontrivial nodes and different singleton colors give immediate rejection for the pair concerned. The remaining singleton case is direct.

In a pair of nontrivial nodes fix one starting child of the source and try every target child as its image. For a fixed choice grow the two sets of known children by successive graph distances in the respective neighbor graphs, starting with those children alone. Reject a size mismatch at any stage. Maintain the complete comparison coset on their points respecting the starting choice, the child partition and all distance layers so far, the point colors and the entire distance matrix there. Initialize from the previously computed child answer.

Let $A$ be the union of known source children, and $B$ the corresponding target set. The current comparison is a representative $f:A\to B$ and a source group $G\in\mathcal C_1(t)$. For each new child $C$ form its nonempty contact set
$$
               M(C)=\{a\in A : \exists x\in C,\ \|a-x\|=\delta\}.
$$
Tag it by the isometry type of $C$, using the already computed comparisons. Compute the analogous tagged family on the target. Match these families with multiplicities, pulling the target back by $f$. Use [Tower, Theorem 1](../GraphOrbitDescent/Tower.md) for subset families in $G$. This gives the entire restricted old coset. Every isometry under consideration must pass this test.

For a fixed tagged set there are at most $m$ new children giving it, by choosing any one point of that set. Within matched classes of these children allow all bijections. They are realized by using arbitrary coordinates inside each class for a lift and including independent symmetric groups on the classes. This gives the full coset on old points and new child names matching the tagged data. Its source group has a lower layer in a product of symmetric groups of degrees at most $m$, with quotient in $\mathcal C_1(t)$. Thus it is in $\mathcal D_{1,1}(\max(t,m))$ as in Tower. The lower layer meets the chief factor condition by [Index, Section 1](../GraphOrbitDescent/Index.md). It is supplied explicitly.

Use singleton blocks for the old points and one block per new child. At each new name use the complete comparison of that child, with coordinates chosen by isometries to a reference child of its type. The allowed maps before imposing further distances therefore form a coset with the preceding action on block names and independent local groups. The action of each block stabilizer inside its block belongs to $\mathcal C_1(t)$ by Section 1. Apply [Blocks, Theorem 1](Blocks.md) on ordered pairs for all distances, retaining point colors. This imposes even the distances that the contact sets did not record.

Every intended map was retained, and every surviving map meets the enlarged list of requirements. In particular the entire new group on the enlarged union of points again consists of actual isometries. It belongs to $\mathcal C_1(t)$ by Section 1, independently of the number of previous layers. There are no anonymous extra choices on new child names since their nonempty point sets determine their images. This proves the maintained assertion by induction.

At the root of this subproblem take the union over starting images. Every isometry respects all the imposed layers for its own starting image. Consequently the union is exactly the desired transporter. From a nonempty such union take one representative $f$, the source stabilizer generators of the constituent cosets, and each constituent representative followed by $f^{-1}$. The generated subgroup is exactly the full source stabilizer since the resulting coset contains the union and the generators all preserve the source data.

## 3. Cost and variants

There are linearly many nodes, quadratically many node pairs, linearly many starting choices per pair and linearly many layers per choice. The input to each group algorithm consists of polynomially many explicit names, matrices of distance colors or subset entries and recompressed permutation lists. Previously computed answers are reused without recursive calls on each choice. The group bounds of Section 2 therefore give the cost of Theorem 1. $\square$

Only the largest multiplicity of identical tagged contact sets in a single growth step enters the proof. This maximum over all nodes, starting children and layers is a possible replacement for $m$. Even the original $m$ can be small for high affine dimension. With all off-diagonal distances distinct, each merger has just two children and $m\le1$. If each ball of positive radius can be covered by at most $2^b$ balls of half its radius in the point set, cover twice in the packing argument. Each ball of radius $\delta/4$ contains at most one chosen point, giving $m\le 2^{2b}$.

**Consequence for exact Gram data.** Suppose a polynomial-time isomorphism-invariant rule gives a polynomial-size list of named positive semidefinite real matrices indexed by the vertices, or by tuples of fixed length. The names correspond without guessing, and each matrix is transported by every graph isomorphism. Assume exact polynomial-time comparisons of all squared distances
$$
                 P_{ii}+P_{jj}-2P_{ij}
$$
for each name across the two inputs, with the origin allowed as a marked extra point. Rank at most $d$ suffices to apply Theorem 1. Quotient the indices of each matrix by zero distance, representing the origin by a separate mark on its point if already present. Use one point name per resulting distinct vector in this cloud. For each cloud keep the coset of all origin-preserving isometries. Names of the clouds stay fixed. The product of the source groups is in $\mathcal C_1(t)$, since products of nilpotent groups are nilpotent and the top composition condition is closed under direct products.

This gives an initial code of each tuple, the list of its point names across the clouds. The code components need not be mutually orthogonal and the individual code maps need not be injective. The point names are allowed to move by the computed cosets. If the tuple domain consists of vertices and the codes separate them, impose the family of code words by subset comparison in the product, one position per tagged point name. Then the map on codes induces a unique vertex map. Impose every original relation by a string on the resulting tuples and project the answer to vertices. All graph isomorphisms lift by transport of the matrices, while the last check excludes every extraneous answer.

## 4. Tuple refinement and spectral inputs

Here is a more general criterion. Use tuples of length $k\ge2$ fixed. Add original tuple types (equality, vertex colors and arc colors) to their codes. Vertex codes may be used on each coordinate too. Form the initial classes of tuples by identical codes and types. At each subsequent stage give a tuple its previous class together with the multiset, over vertices $v$, of the ordered list of $k$ classes obtained by replacing respectively each coordinate by $v$. Stop at stability.

**Theorem 2.** If the diagonal tuples $(v,\ldots,v)$ are distinguished from one another by the final classes, full graph comparison, including automorphism group recovery, takes time
$$
                  2^{O(\log^2(d+2)+\log^2(m+2))}L^{O_k(1)}.
$$
Here $d,m$ bound the parameters of the individual clouds, and $L$ includes all data and their polynomial construction costs. In particular this is polynomial for $d=O(\sqrt{\log n})$ with no restriction on $m$, or if both $d$ and $m$ are at most $2^{O(\sqrt{\log n})}$. It applies to rigid and nonrigid graphs alike.

**Proof.** Retain all old names. First match the family of distinct initial codes with types and class sizes. Then at each stage match the family of new descriptions with class sizes. These are explicit subsets of positions indexed by old names, or $k$-tuples of old names, with tags for roles, coordinate numbers and count bits as needed. Class sizes and original types have separate fixed slots. A map on the old names preserving the descriptions induces precisely one map on the new class names by lookup. Thus the group remains isomorphic to a subgroup of the original product and is still in $\mathcal C_1(t)$. Each of these comparisons uses the subset algorithm of Tower. There are at most $n^k$ strict refinements, each described in terms of immediate predecessors. Original equality types distinguish diagonal tuples from nondiagonal ones throughout. When diagonal tuples separate vertices finish by testing the original graph on those names, as in Section 3. Each genuine comparison lifts throughout, so projecting gives the full coset. The argument gives an explicit test of the hypothesis by formation of the classes, without computing any isomorphisms between graph inputs. $\square$

The criterion also allows a bounded number of additional individualizations. Include the distinct pin colors when constructing the matrices and codes. Find one successful source pin tuple by enumeration and test every matching target tuple by the preceding procedure. A matching graph map must carry a successful trial to a successful trial. The union over all choices is again the full comparison coset.

**Spectral example of the rule.** For any polynomial list of equivariantly given rational symmetric matrices include the orthogonal projectors onto selected small eigenspaces. The matrices need not commute. Use the names of the matrices and the order of their distinct real eigenvalues as projector names. Check equality of the corresponding characteristic polynomials between inputs first. For such a matrix $A$ and a distinct eigenvalue $\lambda$ let $f$ be the square-free part of its characteristic polynomial and $g_\lambda(z)=f(z)/(z-\lambda)$. The projector is
$$
                        P_\lambda=g_\lambda(A)/f'(\lambda).
$$
This follows by evaluation on the eigenspaces. All its entries are rational functions of the same real algebraic number $\lambda$. Products of at most the matrix degree, synthetic division and elementary polynomial arithmetic give polynomials of polynomial degrees and coefficient bit lengths after clearing denominators. For example one common denominator for the matrix entries is their product, of polynomial bit length, and the $j$th power needs at most its $j$th power as denominator. Deterministic univariate real root isolation and sign testing suffice for all comparisons. One can isolate the real roots of the square-free part of the product of $f$ and each test polynomial and identify common roots by gcd, evaluating signs off the test roots by rational samples. See [Emiris and Tsigaridas on exact univariate root isolation](https://arxiv.org/abs/cs/0604066). No common splitting field for all names is required.

**One uncontrolled eigenspace.** For a simple graph use the adjacency matrix and keep all eigenspace projectors but one. If distinct vertices $u,v$ have the same code, then $e_u-e_v$ lies in the omitted eigenspace. Thus the two adjacency columns agree off $u,v$. Every such code class has identical adjacency to outside vertices and is a clique or an independent set internally, since any pair agrees away from itself. Between classes adjacency is constant. It follows that for arbitrary graphs one may compare the class codes with sizes as in Section 3, test the quotient graph including the internal adjacency bits, and lift by **all** bijections inside corresponding classes. The result is exact. In particular rigid graphs already have distinct codes in this case. There is no multiplicity restriction on the omitted eigenvalue.

The more general rule in Theorem 2 can omit any number of spaces and test the combined codes, allowing other matrices to compensate. Neither separation nor the dimension bound has been proved here for every rigid graph.

## 5. Removing the dimension condition by intermediate group tests

Here and in Section 6 we additionally use [Transport, Theorem 1](Transport.md). Write $\mathcal R_h(t)$ for groups $G$ with a given normal subgroup $K\in\widehat\Gamma_t$ such that $G/K\in\mathcal C_h(t)$. In particular this includes all the fixed series groups $\mathcal D_{r,h}(t)$, by taking the product of the lower layers in the sense of the top term of their normal series. It is closed under sections and finite products, with the new kernels obtained by intersection, projection or product. The class also tolerates **any** further normal subgroup below it in $\widehat\Gamma_t$, by taking the preimage of the previous kernel under the quotient map.

The proof of [Blocks, Theorem 1](Blocks.md) works with $\mathcal R_h(t)$ on the names and on each block. In the embedding for a block stabilizer, take the inherited kernel from the product. In a vertex test, do the same for the image of the stabilizer of the witness block. These are sections of such products, and the table, affine and string calls there use Transport. The compact simple actions are unchanged as all nonabelian composition factors still embed in $S_t$. The final inner corrections are still in $\widehat\Gamma_t$. This also deals with ordered pairs by the same product argument.

**Corollary 3.** For arbitrary symmetric distance colors with a total order off the diagonal, run the hierarchy of Theorem 1. There is no Euclidean hypothesis. Suppose that the largest multiplicity of identical tagged contact sets is at most $t$ and that the following groups on each input admit $\mathcal R_h(t)$ data.

* Take the entire isometry group of each node, with its original colors.
* For every choice of a starting child and every successive union of full distance layers, take the group on that union preserving all distance colors there, point colors, its child partition, the starting child and the layers. Here the layers use graph distance in the neighbor graph.

The complete transport bound is $2^{O_h(\log^2(t+2))}L^{O_h(1)}$, provided the kernel data can be obtained within this bound from the groups as recovered. A fully deterministic test follows below. Thus even intermediate groups can have many successive small-factor layers and nontrivial actions on preceding layers.

**Proof.** Formation of the hierarchy and the arguments for contact sets and exactness of each comparison used only the order of the colors and equality. The geometric packing bound is replaced by the stated multiplicity bound. Use Transport for tagged families and use the preceding extension of Blocks after matching them. The independent symmetric groups within matched classes of new children are in $\widehat\Gamma_t$ and therefore preserve $\mathcal R_h(t)$ on the enlarged name group. Once the additional distances are imposed, the result is the exact group on the enlarged union, to which the indicated group test applies.

One can test each input separately. At a node, perform the self-comparison with the same starting child on both sides, for each possible starting child. Before imposing new distances, check the tagged multiplicities. After imposing them check the enlarged group. To find the full group at the node, also compare starts with all target images and take the union as in Section 2. Then test this full group. These tests can stop at the first failure and are made in increasing node size. Every partial self-comparison with the same start has the identity as a witness, so its recovered group is always the actual group in the second bullet. For comparisons with a different target or different start image, whenever a layer has any matches at all, its comparison is a coset of that same source group. Thus no extra admissibility test is required on such a comparison. $\square$

**A deterministic group test.** Require all indicated groups to be in the preceding class with both occurrences of $\widehat\Gamma_t$ replaced by the class $\mathcal P_t$ of groups all of whose composition factors have order at most $t$. This is a sufficient test, possibly stricter. Indeed $\mathcal P_t\subseteq\widehat\Gamma_t$ by regular permutation representations. Here is an explicit procedure for extracting the kernel. We use composition factors, minimal normal subgroups, centralizers of normal subgroups, Fitting subgroups and quotient computations as in [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf).

The class $\mathcal P_t$ is closed under sections and extensions, by intersecting and refining a composition series or lifting one across a normal subgroup. Hence there is a largest normal subgroup $R(G)$ in that class, since a product of two such normal subgroups still belongs. It is characteristic. In a nontrivial group choose a minimal nontrivial normal subgroup $N$, a direct product of isomorphic simple groups.

* If $N\in\mathcal P_t$, take the preimage of $R(G/N)$.
* Otherwise $R(G)$ intersects $N$ trivially and centralizes it. If $C_G(N)<G$, compute $R(C_G(N))$. It is normal in $G$ by characteristicity and equals $R(G)$.
* In the remaining case $N$ is central of prime order $p>t$. Let $D$ be the preimage of $R(G/N)$. Then $N$ is a central Hall subgroup in $D$. By Schur–Zassenhaus there is a complement, and the product with $N$ is direct. This complement is characteristic in $D$ as the set of elements of order prime to $p$, so equals $R(G)$. Generate it by the $p$th powers of generators of $D$. These powers lie in the complement, and each generator image in the quotient lies in the cyclic subgroup of its own $p$th power there.

The recursion uses a single smaller group at each step, with logarithmically many steps in the group order. After computing $R(G)$ take the quotient by it, compute the $h$th upper Fitting term there and check that the remaining composition factors have order at most $t$. This is exact for the stronger condition since any admissible bottom kernel is contained in $R(G)$ and passing to a further quotient preserves the required form. The subgroup $R(G)$ supplies valid kernel data for Transport.

## 6. Repeated small splits in the graph test

In Theorem 2 one may now run tuple refinement to stability, split every nonsingleton class of size at most $s$ into individual names, and run refinement again, repeating until no such split is possible. A split allows all bijections within corresponding classes. Colors of tuples are their current class names, transported by the name group. The number of rounds can be unbounded. It still suffices that the final diagonal tuples separate vertices.

Indeed the product of cloud groups is in $\mathcal C_1(t)$ initially, with trivial lower kernel. More generally one may use clouds passing Corollary 3 with a common fixed $h$, starting with the product in $\mathcal R_h(t)$. At each split take coordinate-preserving lifts and all independent internal permutations. The preimage of the previous kernel now lies in $\widehat\Gamma_{\max(t,s)}$ by extension closure, and the former quotient is retained. At every ordinary step the matching of description families uses Transport in this same class, inherited by subgroups. At most $n^k$ strict increases of the number of tuple classes occur. This proves the result with the additional cost parameter $\log^2(s+2)$ in the exponent. On the graph domain passing the explicit tests, both comparison answers are deterministic polynomial time whenever $\log^2(s+2)$ and the other logarithmic squares in the respective bounds are $O(\log(n+2))$ for fixed tuple length.

## 7. Only one side of the spectrum is needed

**Corollary 4.** Let $A$ be the adjacency matrix of a simple graph. Theorem 2's cost bound for complete comparison applies with either of the following choices, without a separation test.

* Use only the eigenspaces of $A$ for eigenvalues strictly below zero.
* Use only the eigenspaces of $A$ for eigenvalues strictly above $-1$.

In each case $d$ is the largest multiplicity among the selected eigenvalues and $m$ is taken only over the selected clouds. Empty maxima may be set to zero. In particular the first choice imposes no multiplicity bound at all on the nonnegative spectrum. The smaller of the two maximum multiplicities may be used for the $2^{O((d+1)^2)}$ bound. Compare characteristic polynomials first, so either rule makes the same selection on the two inputs that remain.

**Proof.** If $u\ne v$ have equal codes then $x=e_u-e_v$ has zero projection to all selected spaces. In the first case
$$
                  0\le x^\top A x=-2A_{uv}\le0 .
$$
The restriction of $A$ to the sum of unselected spaces is positive semidefinite. Equality forces $Ax=0$, so $u,v$ are nonadjacent twins. In the second case
$$
                  0\ge x^\top (A+I)x=2-2A_{uv}\ge0 .
$$
Negative semidefiniteness on the remaining sum gives $(A+I)x=0$, so $u,v$ are adjacent twins. Thus in either case one may compare the code classes with internal adjacency and sizes and lift all bijections as in Section 4. In a rigid graph either code alone separates the vertices. $\square$

**Several matrices.** The first choice works for any invariant polynomial list of named symmetric nonnegative rational matrices with zero diagonals, if the union of their supports is the graph's edge set. Select the negative eigenspaces separately for each matrix and use their joint code. For two equal codes the first displayed argument shows $Mx=0$ for every listed matrix $M$. The supports then give identical adjacency rows. The cost takes the maximum parameters over the individual selected clouds and polynomial dependence on the total explicit data. This version can split the edges among named relations without requiring the matrices to commute.



