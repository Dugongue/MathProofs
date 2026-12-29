# Sylow intersections and unambiguous comparison with odd-index projections

Suppose $B_1,\ldots,B_s$ are permutation groups on disjoint finite sets, $B=\prod_i B_i$, and $H\le G\le B$. Write $H_i,G_i$ for their coordinate projections. We are given generators of the $B_i$ and of $H$, but $G$ is a hidden subgroup, typically the stabilizer of an object. The following two results recover $G$.

1. If $H_i=G_i$ for every $i$, it suffices to compute $G\cap P$ for one explicit $p$-group $P\le B$ per relevant prime $p$. The number of factors and their orders are unrestricted.
2. If $B_i$ are full symmetric groups, it suffices that **each $H_i$ have odd index in $B_i$**, with no equality requirement. Here one needs intersections with subgroups whose nonabelian composition factors have bounded order. The index of $H$ in $G$ may be even or odd.

In both statements the recovery is deterministic polynomial time given the indicated intersection procedures, returning generators. In particular, when these procedures are efficient one can use an unambiguous certificate for the full group by supplying its canonical permutation table as the initial $H$. In the second statement the existence of odd-index projections itself becomes a condition in UP. Applications include graph comparisons with named vertex classes, nested objects and linear representations. All statements concern exact groups. A pointwise kernel tying different classes together need not be trivial.

## 1. Sylow intersections

For every prime $p$ dividing $|B|$, choose $S\in\operatorname{Syl}_p(H)$ and form
$$
P=\prod_i S_i,\qquad S_i=\pi_i S .
$$
If every $[G_i:H_i]$ is prime to $p$, then
$$
G\cap P\in\operatorname{Syl}_p(G).
$$
Indeed $S_i$ is Sylow in $H_i$, since the image of a Sylow subgroup under an epimorphism is Sylow. Thus $S_i$ is also Sylow in $G_i$. Extend $S$ to a Sylow subgroup $Q$ of $G$. Its projections contain $S_i$ and are $p$-groups, hence equal $S_i$. This puts $Q$ inside $G\cap P$, itself a $p$-group, proving equality.

When $H_i=G_i$ for all $i$, take the union of generators obtained this way over all primes. Their group is contained in $G$ and has order divisible by every prime power dividing $|G|$, so it equals $G$. This proves the first statement. Notice that the Sylow subgroups are chosen in $H$ before projection. Independently chosen Sylow subgroups of the $H_i$ need not be aligned in a subdirect product.

We use [polynomial-time Sylow computations in permutation groups](https://doi.org/10.1016/0022-0000(85)90052-2), including [Sylow normalizers](https://doi.org/10.1016/0196-6774(90)90009-4), and [standard permutation group operations](https://doi.org/10.1109/SFCS.1980.34). All relevant primes are at most the total permutation degree.

### Variants using different maps at different primes

For a given prime it suffices to know that $S$ extends to a Sylow subgroup of $G$ inside some effectively constructed group $R_p\le B$ for which one can compute $G\cap R_p$. That intersection need not itself be a $p$-group. Again the collected generators over all primes generate $G$ by orders.

For instance, take any ambient permutation group $B$ and specified homomorphisms $\pi_j$ to permutation groups. At $p$ retain just those with $[\pi_j(B):\pi_j(H)]$ prime to $p$. Use
$$
R_p=\bigcap_{j\ \mathrm{retained}}\pi_j^{-1}(\pi_j S).
$$
The same projection argument gives the required containment. This group can be computed by imposing the conditions successively. The current subgroup always contains $S$, so for each restriction take the current kernel of $\pi_j$ and adjoin $S$. If the common kernel of the retained maps has bounded nonabelian composition factors, so does $R_p$, since its image modulo that kernel is a $p$-group.

For testing just $H=G$, one may further replace $R_p$ by $N_{R_p}(S)$. If $S<Q$ for a $p$-group $Q$ as above, then $S<N_Q(S)$ by the normalizer property of finite $p$-groups. Thus $G\cap N_{R_p}(S)$ contains elements outside $H$, since $S$ was Sylow in $H$. This variant requires a way to find the normalizer or a suitable containing group on which intersections are efficient. The Sylow normalizer algorithm alone would not generally apply to $S$ in $R_p$. Sections 2–5 construct such containing groups for a family of restrictions of a Sylow subgroup.

## 2. Odd-index subgroups of symmetric groups and binary trees

From now on $B_i$ is a full symmetric group. Write $U_a$ for the Sylow $2$-subgroup of $S_{2^a}$ given by the rooted complete binary tree of height $a$, acting on the leaves. Here $U_0=1$ and
$$
U_a=(U_{a-1}\times U_{a-1})\rtimes C_2 .
$$
For an arbitrary degree $m$, take the forest with one such tree per nonzero binary digit of $m$, of the corresponding size. Its group is Sylow by the formula
$$
\nu_2(m!)=m-s_2(m),
$$
where $s_2$ counts ones in the binary expansion. Every Sylow $2$-subgroup has these coordinates by conjugacy. They can be found in polynomial time by conjugating two Sylow subgroups.

On one tree the invariant partitions are exactly the partitions at the successive levels. Indeed if two different leaves are equivalent, their orbit as a pair gives every pair lying on opposite sides of the split at a node of the same height as their common ancestor. This identifies every leaf under each such node. Use the largest common-ancestor height attained by an equivalent pair. In particular isomorphisms between these tree actions preserve the tree, and $U_a$ is self-normalizing. The trees of the forest have distinct sizes.

Call an interchange a permutation swapping two disjoint subtrees of equal size by a tree isomorphism and its inverse, fixing the rest. Single leaves are allowed. We need only try one fixed tree isomorphism per pair when a group already contains the whole forest group. Other choices differ by internal tree automorphisms.

**Generation lemma.** A subgroup $D\le S_m$ containing a Sylow $2$-subgroup $U$ is generated by $U$ and the interchanges in $D$ for the forest of $U$. Given $U$ and membership in $D$, this gives deterministic polynomial-time recovery of $D$.

Make the graph on points whose edges are the transpositions in $D$. The group $D$ permutes its components and contains the full symmetric group on each component separately, since transpositions on a connected graph generate it. At most one component is a singleton, because the forest supplies disjoint pairs covering all but at most one point. This starts an induction on the degree, with degrees zero and one immediate.

The ambient stabilizer of the component partition contains $U$, so $U$ is Sylow there too. Its action on components is therefore a full product of Sylow $2$-subgroups on the sets of components of each size. Also $U$ contains a full product of internal Sylow $2$-subgroups of the components, by intersection with the normal kernel.

If there are $t\ge2$ components of common size $c$, then $c$ is a power of two. Otherwise grouping those $ct$ points into $t$ parts already loses a factor of two, since the valuation of the partition index is
$$
\nu_2\frac{(ct)!}{(c!)^t t!}
=t(s_2(c)-1)+s_2(t)-s_2(ct)
\ge (t-s_2(t))(s_2(c)-1)>0.
$$
Here $s_2(ct)\le s_2(c)s_2(t)$ follows by binary multiplication. The index would divide the index of the full partition stabilizer, impossible.

For a repeated size $c=2^j$, each component is a node of the original forest. In fact the internal Sylow groups act transitively, so components lie in individual tree orbits and are precisely the parts of an invariant level there. Thus the component trees for this size are obtained by cutting off the bottom $j$ levels in those trees.

Each projection of $D$ on components of a given size is a group of smaller degree containing a full Sylow $2$-subgroup, hence by induction is generated by elements of $2$-power order. The whole component action is the product of these projections. Indeed it already contains their individual Sylow subgroups acting independently. Conjugating each by the whole component action therefore supplies all conjugates inside its own projection and generates that projection. The interchanges in each projected generating list lift to interchanges in the original tree by the preceding level description and the independent symmetric groups inside components. The kernel is generated by transpositions within components. This proves the lemma.

## 3. Effects of fixing two nodes

Here we analyze how a restriction in one factor of a subdirect product of Sylow $2$-subgroups can appear in the other factors.

In $U_a$ for $a\ge1$ the bottom pairs are the pairs of sibling leaves. The group $E_a$ of independent flips on these pairs is the kernel of the action on pairs. The center consists of the identity and the simultaneous flip $z_a$. Indeed a central permutation fixes every pair setwise by commuting with its transposition, and then has constant flip choice by transitivity on the pairs.

### Epimorphisms of tree groups

**First fact.** In any epimorphism from a product of groups onto $U_b$ with $b\ge2$, one factor maps onto $U_b$ and the other factors have central images.

The images are commuting normal subgroups generating $U_b$. For $b=2$ every proper subgroup is abelian and $U_2$ is nonabelian, proving the assertion. For $b\ge3$, choose an image $D$ moving a bottom pair. It moves every pair by some element, by normality and transitivity. For $d\in D$ moving pair $x$, the product of the flips at $x$ and $dx$ belongs to $D$ by taking a commutator. Thus every other image preserves $\{x,dx\}$ on the set of pairs. If another image moved $x$, then $dx$ would have to be the same other point for every $d$ moving $x$. The $D$-orbit of $x$ would have size two and be preserved by all images, contrary to transitivity on at least four pairs. Therefore all other images fix all pairs. They are in $E_b$ and commute with $D$, which acts transitively on pairs, hence are central. Finally the center lies in the derived subgroup for $b\ge2$, since products of two distinct bottom flips are commutators and there are an even number of pairs. Thus $D=U_b$. This proves the first fact.

**Second fact.** An epimorphism $U_a\to U_b$ with $b\ge3$ sends the subgroup preserving the two top halves individually onto the corresponding subgroup in the target. Up to interchanging the target halves, each source half group maps onto its corresponding target half group by projection, and has at most central image in the other half.

Write $M$ for the image of the source half-preserving subgroup. It has index at most two and is generated by two commuting normal subgroups of $M$ interchanged by conjugation in $U_b$. It is proper by the first fact. If $E_b$ is not contained in $M$, then $M$ induces the full $U_{b-1}$ on bottom pairs by index. The two generating images there are normal in $U_{b-1}$ and conjugate in it, hence equal. Since they commute this would make $U_{b-1}$ abelian.

Thus $E_b\le M$. If $M$ were transitive, both generating images would move bottom pairs by their conjugacy. The two-flip argument of the first fact applies inside $M$ since all the flips are present, again impossible. So $M$ is intransitive. Its two orbits form the top halves by the invariant partition description and the index of $M$. It equals the full half-preserving subgroup by order. Apply the first fact to the two projections and use the conjugating interchange of halves. This proves the second fact.

### Orbits after restriction

In a binary tree group restrict to the subgroup fixing individually at most two specified disjoint nodes, meaning setwise preservation of each corresponding set of leaves. Under any epimorphism $U_a\to U_b$ the image of this subgroup has the following properties, also after optionally adjoining the central flip.

* There are at most $16$ orbits of any given size.
* On every orbit larger than four the induced action is a full Sylow $2$-subgroup of its symmetric group.

To see this, stop on any target tree of at most four leaves. Also stop whenever the current source tree has no proper node specified, in which case the entire target tree group occurs. Otherwise both source halves are preserved. By the second fact the target halves are preserved, and the projection onto either is the same problem for one source half with its assigned nodes, up to adjoining a central flip. Indeed the choices in the source halves are independent and the cross image is central. A flip adjoined before the split also projects to a central flip. At each depth at most two branches still contain specified nodes, yielding at most four pieces at the next depth. All pieces terminating with full group have their own size as orbit size. At the final depth of target trees of size four there are at most sixteen leaves altogether on the continuing branches and their siblings. This proves the bounds.

## 4. Small composition factors for the relevant normalizers

Let $S$ be any subgroup of $B$ projecting to a full Sylow $2$-subgroup $S_j$ of each $B_j$, and suppose $S$ itself is a $2$-group. In one coordinate $i$ prescribe two disjoint nodes of equal size in the forest for $S_i$. Let $V$ be their individual setwise stabilizer in $S_i$ and
$$
R=\{s\in S : \pi_i(s)\in V\}.
$$
Such stabilizers are polynomial-time computable by the action on the nodes.

**Normalizer bound.** One can find in deterministic polynomial time a subgroup of $B$ containing $N_B(R)$ with all nonabelian composition factors of bounded order. The bound is absolute.

For a coordinate $j$ put
$$
K_j=\pi_j(S\cap\ker\pi_i)=\pi_j(R\cap\ker\pi_i),\qquad
R_j=\pi_j R.
$$
Here $K_j\triangleleft S_j$ and $K_j\le R_j$. Each projection of $N_B(R)$ normalizes both $K_j$ and $R_j$, by the second expression for $K_j$. We construct a group containing this simultaneous normalizer on each coordinate.

### The action on the orbits of $K_j$

On an $S_j$-tree the $K_j$-orbits are exactly the nodes of one level, since $K_j$ is normal there. Say there are $2^b$ of them on that tree. Then $S_j$ induces $U_b$ on these blocks. The homomorphism
$$
S_i\longrightarrow S_j/K_j,\qquad
\pi_i(s)\longmapsto \pi_j(s)K_j
$$
is well-defined and onto. Composing with the actions on blocks gives a surjection from $S_i$ onto the product of the $U_b$ over the different $S_j$-trees, since the actions of $S_j$ on its trees are independent. On these same blocks the actions of $R_j$ are the images of $V$.

For each target with $b\ge3$ its full $U_b$ comes from just one source tree by the first fact of Section 3. No two such targets can use the same source tree. Indeed by the second fact their maps to the permutation of the two top halves would both be the same top interchange bit of the source tree. All other source factors have only central images, fixing the halves, contradicting simultaneous surjectivity.

Consequently at most two targets with $b\ge3$ can have their images changed by restricting to $V$. On each of these the orbit bounds of Section 3 apply. On the others the induced action is still $U_b$.

In particular, for any fixed size $l$ of a $K_j$-block and any orbit length $w$, there are at most $45$ orbits of $R_j$ of length $w$ on blocks of size $l$. The targets with $b\le2$ have at most four blocks each, and at most three trees are possible because their sizes are $l,2l,4l$. The two affected large targets contribute at most $32$ orbits of that length together. The remaining targets contribute at most one, since an unaffected tree would have size $lw$ and the forest has distinct tree sizes. On an orbit of length $w>4$ the induced action is a full Sylow $2$-subgroup of $S_w$.

Thus on blocks we have a group with bounded nonabelian composition factors containing the required action. Allow arbitrary permutations of the at most $45$ orbits of each type $(l,w)$. Between orbits of a type with $w>4$ allow the tree isomorphisms in their induced Sylow actions, and on smaller ones allow all bijections. These groups are explicit by Sylow conjugacy. They contain every permitted normalizing map since it conjugates the corresponding induced actions.

### The actions inside the blocks

Let $D$ be one $K_j$-block and $L=K_j^D$. This transitive $2$-group is normalized by the full tree group on $D$, using normality in $S_j$ and the independent internal tree action. Therefore its symmetric normalizer $A$ contains a Sylow $2$-subgroup and is computable by the generation lemma, since normalizing $L$ is tested by generator membership.

We record why $A$ has bounded nonabelian composition factors. More generally let a permutation group on $2^a$ points contain a full Sylow $2$-subgroup and have a transitive normal $2$-subgroup. If primitive in nontrivial degree, the subgroup of elements of order dividing two in the center of that normal subgroup is nontrivial and normal, hence transitive. It is elementary abelian and regular, so the whole group lies in the affine group on $\mathbb F_2^a$, by identifying the points with this regular group. But
$$
2^a-1 > a+a(a-1)/2\qquad (a\ge3),
$$
so the affine group has insufficient $2$-part for the required Sylow group except in degrees up to four. In the imprimitive case pass to blocks and to the stabilizer action on a block. Both actions have the same two properties. The full Sylow orders follow by projection and intersection inside the partition stabilizer, and the transitive normal subgroup induces transitive actions on blocks and within each block by its block stabilizer. Induct on the degree, using that the kernel on blocks is a subgroup of a product of the internal groups. In fact this proves solvability.

It remains to align the internal groups when blocks move. Use a fixed ordering of each tree action to put $L$ in standard tree coordinates. Two such groups on equal-sized blocks are conjugate in the symmetric group exactly when their standardized subgroups coincide. Indeed a conjugator carries a full tree group inside the first normalizer to a Sylow subgroup of the second. Adjust by the second normalizer to match the two tree groups. The adjusted conjugator in standard coordinates then belongs to the self-normalizing tree group, which normalizes both standardized subgroups. This proves the claim.

Refine the action on blocks obtained above by requiring preservation of the color given by this standardized subgroup, using equality by generator membership. This is a bounded composition factor string stabilizer problem, polynomial by [Luks](https://doi.org/10.1016/0022-0000(82)90009-5). Lift generators by the standard tree identifications and adjoin the independent internal normalizers $A$. This still has bounded nonabelian composition factors, and it contains every simultaneous normalizer of $K_j,R_j$. Take the product over $j$ to prove the normalizer bound.

## 5. Recovering the missing projections

Suppose now that $[B_i:H_i]$ is odd for every $i$. Let $S^0$ be a Sylow $2$-subgroup of $H$. Section 1 gives a Sylow $2$-subgroup
$$
S=G\cap\prod_i \pi_i S^0
$$
of $G$. Its projections $S_i$ are full Sylow subgroups of the $B_i$.

For each $i$ and each pair of disjoint equal-sized nodes of the forest of $S_i$, use the groups $V,R$ of Section 4. Construct the group $D$ of bounded nonabelian composition factors there containing $N_B(R)$. Adjoin generators of $G\cap D$ to the initial group generated by $H$ and $S$. There are polynomially many node pairs.

We show that the resulting subgroup $H'\le G$ has $H'_i=G_i$ for every $i$. It suffices by Section 2 to obtain all interchanges $x$ in $G_i$ as projections. Such an $x$ normalizes $V$. Indeed $V$ permits independent internal tree automorphisms on the two nodes, and the induced permutations on the complement can be taken to fix both nodes pointwise, so they commute with $x$.

Choose any lift $g\in G$ of $x$ for the proof. Put
$$
F=G\cap\pi_i^{-1}(V).
$$
Then $R=S\cap F$ is Sylow in $F$. To see this, $S\cap\ker\pi_i$ is Sylow in the kernel on $G$ by normality and $R$ maps onto $V$, a $2$-group. The element $g$ normalizes $F$. Hence $gRg^{-1}$ and $R$ are conjugate by some $f\in F$, giving
$$
fg\in N_G(R)\le G\cap D,\qquad \pi_i(fg)=\pi_i(f)x .
$$
Since $\pi_i(f)\in V\le S_i$, this places $x$ in $H'_i$ as required. The choices of $g$ and $f$ are not part of the procedure.

Finally apply Section 1 with $H'$ instead of $H$ at every prime. This recovers $G$ exactly, proving the second statement.

## 6. Unambiguous recognition and applications

Assume the object to be compared has named point classes of sizes $m_i$ and ambient group $B=\prod_i S_{m_i}$. Let $G$ be its stabilizer. Suppose membership in $G$ and computation of $G\cap D$ for subgroups $D\le B$ with the fixed composition factor bound above are deterministic polynomial-time tasks. Then the condition
$$
[S_{m_i}:G_i]\ \text{is odd for every }i
$$
belongs to UP. On acceptance the unique computation returns generators of $G$.

Guess $H$ in the canonical table format of [the overgroup argument](TransitiveOvergroups.md). In each successive pointwise stabilizer of a prefix in the fixed order of the points, store all possible images of the next point and the lexicographically least permutation for each such image. The entries generate, and one can check the unique encoding by rebuilding the table from the group they generate. Greedy pointwise minimization within a coset uses only orbits and stabilizers. Verify $H\le G$ by membership and check the odd indices of the $H_i$ by group orders. Use Section 5 and require that the recovered group equal $H$. These tests force $H=G$. On qualifying inputs this true table passes.

If realizability of a prescribed comparison on the point classes is itself polynomial-time checkable, the positive comparison language restricted by the source condition is in UP. Run the source recognition, guess a realizable bijection, and impose that it be least under right composition by the recovered group. The realizable maps form one coset on a positive input. An arbitrary kernel is allowed when the permutation action is an induced action and the intersection procedure is for that projected group.

A corresponding unambiguous conclusion holds for the first statement of this note when the projected groups $G_i$ are prescribed or obtained by unique certificates. Require the corresponding equalities for $H_i$ and use just the Sylow intersections of Section 1. For precise soundness, if given groups are merely conjectured projections with no independent verification, one needs to know independently that each given group contains $G_i$. For example the ambient groups can themselves be those upper bounds, and the condition on the source is then surjectivity onto each.

Here are classes with the requisite intersection procedures.

* For graphs on the named classes use bounded composition factor string stabilizers on ordered pairs. The same method handles fixed-arity relations.
* For nested sets and ordered tuples, with arbitrary sharing and depth as in [the nested object construction](NestedMotion.md), process distinct reachable subvalues in increasing order of height. Maintain the subgroup preserving the family of reachable subvalues of each height so far, together with its induced action there. Start with the action on all ground atoms and fixed symbols, preserving the subset of reachable atoms by string stabilization. At each new height a set-valued subvalue is a hyperedge on the preceding values. Preserve the family of these hyperedges under the current group using [Neuen, Theorem 1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol168-icalp2020/LIPIcs.ICALP.2020.88/LIPIcs.ICALP.2020.88.pdf#page=3). A decision algorithm gives stabilizers by finding all possible successive images with prefix points fixed, restricting to the corresponding subgroup cosets and transporting one input back. For a family of tuples use hyperedges of position-value pairs with fixed positions, separating tuple lengths. Lift the resulting restrictions through the current action and extend that action to the new height. Any stabilizer of the root preserves the reachable families, and preservation through the last height fixes the root, which is alone at that height. This yields polynomial time without expanding shared values.
* For a specified linear representation of the ambient permutation group over a fixed finite field, a vector or a subspace has such an intersection procedure by [Luks and Miyazaki, Theorem 1.4](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=4). Lists of constraints can be imposed successively, retaining stabilizers and restricting the actions on generators. In particular this applies when the representation is a tensor product or when the point classes are full vector sets for prescribed groups on spaces of logarithmic dimension over the fixed field. The latter application uses Section 1 with the given permutation groups on the vector sets.

For an illustration of why odd index can be less restrictive than small index, take the full binary tree group $U_a$ on $m=2^a$ leaves. Its index in the symmetric group is $m!/2^{m-1}$, odd and superpolynomial. It occurs as the projection of the automorphisms of a rooted complete binary tree on its leaves. One can also take any number of copies of the leaf set as named classes, record the common-ancestor heights as pair colors in each, and put identity matchings between consecutive classes. The projections are all $U_a$ while the full group is diagonal. No general odd-index assertion is made for arbitrary graphs or tensors.
