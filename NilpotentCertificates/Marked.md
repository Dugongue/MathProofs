# A normalizer test by marking vectors

Let $X$ be a vertex-colored graph with $n$ vertices, $K=\operatorname{Aut}(X)$ and $1\ne H\le K$ a nilpotent group given by generators. Assume the $H$-orbits within each color have distinct sizes. The test below allows a bounded number of vectors to be distinguished **separately in each elementary abelian section on each orbit**. They need not be invariant under any automorphisms. Their images are handled locally, so the cost is independent of the number of choices made on other orbits.

## The local condition

Use the characteristic series of [the moment test](../OneVertexKernels/Moments.md#the-linear-constraints). Reduce one Sylow factor $P$ at a time in increasing prime order, starting with $P_1=P$ and taking $P_{j+1}=P_j^p[P_j,P]$. This gives successive groups $F_i$ from $H$ to the identity. Each $V_i=F_i/F_{i+1}$ is a central elementary abelian section. For each $H$-orbit $O$ and $x\in O$ put

$$
 W=W_i(O)=V_i/D_i(O),\qquad
 D_i(O)=((F_i\cap H_x)F_{i+1})/F_{i+1}.
$$

Centrality makes the subspace independent of $x$. Within each $F_i$-orbit the set of child $F_{i+1}$-orbits is a torsor for $W$, since the child stabilizer is $(F_i\cap H_x)F_{i+1}$. Thus $m=|W|\le n$. Omit trivial sections. Each element of $N_K(H)$ fixes $O$ setwise and acts between corresponding child sets by affine maps with a common linear part on $W$, induced by conjugation.

Give $W$ a labeling $\ell$ preserved by these linear parts. For example, use the histogram of invariant ordered-pair colors over vertex pairs in $O$ whose children have the prescribed difference in a common parent. A normalizer element preserves these histograms because it transports differences by the same linear part everywhere on this level. All constructions of labels are fixed deterministic polynomial procedures. The group and quotient operations are as in [the graded construction](../NilpotentGroupRecognition/Graded.md#2-central-layers-and-their-affine-actions).

Fix constants $k\ge0$ and $c\ge1$. For a tuple $s=(s_1,\ldots,s_j)$ of at most $k$ vectors, refine the label at $v$ to

$$
 \ell_s(v)=\big(\ell(a v+\textstyle\sum_i b_i s_i)\big)_{(a,b_1,\ldots,b_j)\in\mathbb F_p^{j+1}}.
$$

Include indicators of equality to each $s_i$ as well. The indexing of the entries is fixed. Any linear label-preserving map taking $s$ to $t$ carries $\ell_s$ to $\ell_t$. For every refined label $u$ form the second moment

$$
 T_u(s)=\sum_{v\mid\ell_s(v)=u}vv^{\mathsf T}
$$

in fixed coordinates over $\mathbb F_p$. Missing classes have matrix zero. Form the matrix algebra

$$
 B_s=\{A\mid \exists B,\quad A T_u(s)=T_u(s)B\ \text{for every }u\}.
$$

This is the projection of a linear system closed under coordinatewise multiplication and containing the identity pair. It is computed by linear equations. In particular if $g$ is a linear label-preserving map fixing $s$, then $g\in B_s$, using $B=g^{-\mathsf T}$.

Choose a composition series $0=S_0<\cdots<S_b=W$ under $B_s$. In the current quotient choose a nonzero vector with smallest dimension of its $B_s$-span and take this span as the next piece. Any proper nonzero submodule would give a smaller span. The choice costs polynomial time by enumerating the at most $m$ vectors and applying an algebra basis. For a piece $D=S_i/S_{i-1}$ let $B_D$ be the induced image of $B_s$.

Require that **some** tuple $s$ of length at most $k$ satisfies

$$
                      \dim B_D\le c\dim D
$$

on every piece. Try all tuples and use the first passing one in a fixed order. A commutative $B_s$ suffices with $c=1$. Indeed its image on a simple piece is a field because every nonzero operator has invariant kernel, hence is invertible with inverse in the algebra by finiteness. Evaluation on any nonzero vector is then injective. The condition does not bound the order of the linear group before marking.

**Theorem.** If the local condition holds on every indicated $W$, there is a deterministic polynomial construction of a group $E$ satisfying

$$
                         N_K(H)\le E\le K.
$$

Thus $E=H$ certifies $N_K(H)=H$ and $E>H$ proves $K>H$. There is no claim that $E$ itself is the normalizer.

## Transporting the flags

First compute exactly

$$
 G=\{g\in\mathrm{GL}(W):\ell(gv)=\ell(v)\ \text{for all }v\}.
$$

The tuple $s$ and its flag are fixed. Try all $m^j$ possible image tuples $t$. The issue is that a transporter from $s$ to $t$ need not preserve the source flag. Solve the linear equations

$$
 \mathcal A_{s,t}=\{A\mid \exists B,\quad A T_u(s)=T_u(t) B\ \text{for every }u\}.
$$

If some $g\in G$ takes $s$ to $t$, then $T_u(t)=gT_u(s)g^{\mathsf T}$ and

$$
                              \mathcal A_{s,t}=g B_s .
$$

Indeed multiplying a solution on the left by $g^{-1}$ in the first coordinate and by $g^{\mathsf T}$ in the second identifies the two systems. Consequently the spaces

$$
                S'_i=\operatorname{span}\{A v:A\in\mathcal A_{s,t},\ v\in S_i\}
$$

must equal $gS_i$. Discard the tuple if their dimensions disagree with those of the source spaces. Every $A$ induces a linear map from $D=S_i/S_{i-1}$ to $D'=S'_i/S'_{i-1}$. The space of induced maps in a successful case is $g_D B_D$, where $g_D$ denotes the induced isomorphism. Discard an image tuple if any such space has dimension larger than $c\dim D$ or contains no isomorphism. This test costs polynomial time by enumerating at most $|D|^c$ maps after the dimension check.

For each piece choose any isomorphism $a_D$ in the computed space, and allow linear maps in $a_D B_D^\times$, where $B_D^\times$ denotes the invertible elements. In a successful case this includes every required induced map, since $a_D=g_D b$ for some invertible $b\in B_D$ and $b^{-1}\in B_D$. No simultaneous lift of the chosen $a_D$ to a single linear map is needed.

Use the trees of cosets of the source and target flags in descending order. The children at corresponding nodes are affine spaces for $D,D'$. Choose origins, allow the indicated linear parts, and allow all translations independently at every node. These maps form a coset of the source tree group. A representative uses $a_D$ and zero translation in the chosen coordinates. The source group allows arbitrary translations and linear parts in $B_D^\times$. Its generators are the local generators lifted with identical coordinates below the node. The order bound at a node is $|D|^{c+1}$, so the product on a path is at most $m^{c+1}$.

Inside this coset impose the original labels, the ordered marks and the ternary relation $x+y=z$. For the ternary relation graft three copies of the respective tree successively, with the **same** permutation acting in all three coordinates. The path bound is at most $m^{3(c+1)}$. Use [ordered-tuple tree intersection](../NilpotentGroupRecognition/Graded.md#5-imposing-the-graph-relations). At a node traverse the current subgroup image on the children with lifts and kernel generators. In each image choice process child subtrees successively in the kernel coset. Merge all successful cosets before continuing. Indeed on an invariant source domain the solutions to a label comparison are empty or a coset of the source label stabilizer, by comparing two solutions. One representative, the successful subgroups and the relative representatives therefore suffice. The number of visits to each node is at most the product of the bounds at its ancestors. The tree has polynomial size. Membership tests keep the generator lists polynomial.

The ternary test forces additivity, hence linearity over the prime field. Thus the output for $t$ is precisely the transporter in $G$, including when it is empty. The transporter for $s$ itself gives $G_s$. Adjoining representatives for all successful $t$ generates $G$. This computation avoids enumeration of $G$.

## Using a large local group

At each original child set allow independently the affine group of all translations by $W$ and all linear parts in $G$. This generates a tree group containing the required normalizer, with separate roots for the distinct $H$-orbits. To intersect with the graph use the ordered-pair tree on each pair of orbits, with one additional split at each original node.

In a comparison at such a node the current source subgroup stabilizes the node. Its induced affine action on the children has a homomorphism to $G$ by taking the linear part. Split by the image of the ordered tuple $s$ under this homomorphism. There are at most $m^j$ choices. Traversal with lifts gives coset representatives and generators for the subgroup whose linear part fixes $s$. This is a point stabilizer calculation on the tuple orbit and does not require that stabilizer to be normal.

In each choice the residual source subgroup preserves the partitions of the child set into cosets of the flag for $B_s$, because the linear parts belong to $G_s\le B_s^\times$. Insert this flag temporarily between the original node and its children. Use its image by the current coset representative on the target. The actions in this temporary refinement are affine with linear parts in $B_D^\times$ on the successive pieces. At the bottom of the refinement one has the original child subtrees, and the same procedure applies recursively. The target refinement may depend on the image choice. The source domain for the entire node is unchanged, so merging successful cosets after the split is exact by the same stabilizer argument.

The cost multiplier on a path through this node is at most $m^{k+c+1}$, including both splits. The original child counts multiply to the orbit size, so the path bound on the ordered-pair tree is $n^{2(k+c+1)}$. The temporary refinements add only polynomially many nodes per invocation. Equivalently one can use a fixed source refinement at every node for counting visits, since only the target refinements vary. The split costs multiply along a path, and successive constraints on different orbit rectangles add their costs after merging. This proves the theorem.

## Total recognition

Fix the labeling rule and the constants. The following language is in UP. The full group is a nontrivial abelian $p$-group for some prime $p$, acts transitively on every color, and satisfies the marked condition above.

Guess the [canonical table](../NilpotentGroupRecognition/Recognition.md) for $H$ and check the stated structural conditions and $E=H$. The [single-prime criterion](../OneVertexKernels/Fusion.md#consequence-for-transitive-colors) implies fullness, since $N_K(H)=H$ and no graph map can move a point outside its color. When $H=K$ and the stated conditions hold, all checks pass. The choices of tuples and all other operations after the table guess are deterministic. This proves the total language claim. The same argument allows nonabelian $p$-groups on adding any fixed applicable sufficient polynomial test for the transfer condition, such as those in [Transfer](../OneVertexKernels/Transfer.md). For general nilpotent groups the procedure supplies the normalizer test in [the extension theorem](../OneVertexKernels/Extension.md) when its other conditions are verified separately.

## An example where the unmarked second moments all vanish

Let $r\ge7$, let $A=\mathbb F_2^r$, and use the group $W=A\oplus A\oplus\mathbb F_2$ with vectors $(x,y,b)$. Let $f$ on $A$ record the four membership bits for the sets

$$
 \{0\},\qquad \{e_i:1\le i\le r\},\qquad
 \{e_i+e_{i+1}:1\le i<r\},\qquad \{e_i:1\le i\le\lfloor r/2\rfloor\}.
$$

Take $C$ to be the union of the span of $e_1,e_2,e_3$ and the translate by $e_7$ of the span of $e_4,e_5,e_6$. This union has no nonzero period. In fact a translate of the first flat is either that flat or disjoint from it, and in the latter case cannot be contained in the other flat since their directions differ. A period must therefore preserve both flats, whose directions intersect trivially.

Use the following labels on differences in $W$. For $b=0$ record $(0,f(x))$. For $b=1$ record $(1,f(y),1_C(x))$. Realize the labels on a colored simple graph by taking one main copy of $W$ and a separately colored copy for each label. Join each additional copy to the main one by the identity matching. Inside that copy join distinct points if their difference has the designated label. Take no other edges. The matchings recover all difference labels on distinct pairs and force diagonal action on all copies. On equal pairs use the label at zero, or a separate equality label.

The full group is the simultaneous translation group. To prove this, the bit $b$ of differences forces a common shift of the last coordinate. Within either layer, equality of the $x$-coordinates is preserved by the first bit of $f$. The induced permutation of $x$ preserves the hypercube graph and hence is a translation followed by a coordinate permutation, since distances to zero and its neighbors determine every word. The path-edge set restricts the permutation to a path automorphism and the first half excludes reversal. Thus $x$ shifts by a constant in each layer. Across the two layers preservation of $1_C$ makes the difference of the shifts a period of $C$, so the shifts coincide. Equality of $y$ across layers forces the same permutation of $y$ independent of $x$ in both layers, by comparing any two equal values to a common point in the opposite layer. It preserves all the difference labels $f$ and hence is a translation by the same hypercube argument. Conversely translations work.

Use the indicated pair labels transported to every copy as the histogram rule. They can be read from the adjacency bits in the other copies via the matchings, with equality recorded separately. Fix this rule on the designated colors and use constant labels if the required matching structure is absent. The action is regular on every copy with a single nontrivial section $W$. Its difference histograms give exactly the indicated classes up to equality. Every unmarked second moment is zero. Indeed summing a polynomial of degree at most two on an affine flat of dimension at least three over $\mathbb F_2$ gives zero by expanding in its coordinates. In the first layer sum over $y$, and in the second sum over $x$ in $C$ or its complement. Separating the zero vector changes no moment. The common unmarked algebra across the copies therefore permits all endomorphisms of $W$.

Mark $s=(0,0,1)$. The refined labels recover $f(x)$ and $f(y)$ in both layers by comparing $v$ and $v+s$. In the layer $b=0$ restrict first to $y=0$ and then to $x=0$. Sums of the refined class matrices give the identity projections onto the two $A$ summands from the basis sets, and the corresponding path matrices

$$
 T=\sum_{i=1}^{r-1}(e_i+e_{i+1})(e_i+e_{i+1})^{\mathsf T}.
$$

The singleton $s$ gives the remaining identity projection. Hence the two unknowns in the moment equations agree, by adding the projections, and they preserve the three summands individually. On each $A$ summand they commute with $T$. The vectors $e_1,T e_1,\ldots,T^{r-1}e_1$ form a basis by the unit subdiagonal of the tridiagonal matrix. Every commuting operator is consequently a polynomial in $T$, as it is determined by the image of $e_1$. The marked algebra is commutative. Thus $k=c=1$ suffice, whereas the unmarked algebra on its only simple piece has dimension $(2r+1)^2$.
