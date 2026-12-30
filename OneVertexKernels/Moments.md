# A normalizer test from second moments

Let $X$ be a finite vertex-colored graph on $n$ vertices, $K=\operatorname{Aut}(X)$, and $1\ne H\le K$ a nilpotent group given by generators. Assume that within each color the $H$-orbits have distinct sizes. In particular this holds when $H$ is transitive on each color. A normalizer element in $K$ preserves every $H$-orbit individually.

We give a deterministic polynomial procedure that either certifies $N_K(H)=H$ or proves $K>H$, under a condition on matrix algebras computed from the proposed action. The test uses no bound on projective group orders or on the ranks of elementary abelian sections.

## The linear constraints

Use the characteristic series of [Verification](Verification.md#no-projective-enumeration-when-all-factors-are-seen). Process the Sylow factors successively in increasing prime order, reducing the current $P$ by $P_1=P$ and $P_{j+1}=P_j^p[P_j,P]$, leaving all later factors unchanged. Write $F_i$ for the successive subgroups of $H$ beginning with $H$ and ending with $1$. Each $V_i=F_i/F_{i+1}$ is elementary abelian over the current prime field and central in $H/F_{i+1}$.

For an $H$-orbit $O$ put

$$
D_i(O)=((F_i\cap H_x)F_{i+1})/F_{i+1},\qquad W_i(O)=V_i/D_i(O),\qquad x\in O.
$$

Centrality makes $D_i(O)$ independent of $x$. Within any $F_i$-orbit in $O$, the set of child $F_{i+1}$-orbits is a torsor for $W_i(O)$. Indeed $F_i$ is transitive on the children and the stabilizer of the child containing $x$ is $(F_i\cap H_x)F_{i+1}$. In particular $|W_i(O)|\le n$. These subgroups, quotients and coordinates can be formed in polynomial time by the operations in [the graded construction](../NilpotentGroupRecognition/Graded.md#2-central-layers-and-their-affine-actions).

For $g\in N_K(H)$, conjugation induces a linear map $\alpha_i$ on $V_i$ preserving each $D_i(O)$. On the children of every corresponding parent in $O$, $g$ acts affinely with the same linear part $\alpha_W$ induced on $W=W_i(O)$. This follows by conjugating the translations that send one child to another.

Fix any polynomial-time graph-invariant labels on ordered vertex pairs, for example adjacency and counts of walks of fixed lengths with prescribed vertex colors. For each $W$ label a vector $v$ by the histogram of pair labels over all $(x,y)\in O^2$ lying in a common $F_i$-orbit for which the difference of their children, target minus source, is $v$. The difference is independent of the choice of affine origin. The map $\alpha_W$ preserves every histogram class $C\subseteq W$, since $g$ permutes the pairs with their labels. Form the matrices over the corresponding prime field

$$
T_C=\sum_{v\in C}v v^{\mathsf T}.
$$

Thus $\alpha_W T_C\alpha_W^{\mathsf T}=T_C$ for every $C$. Sums of class matrices can be used as well. No nonsingularity is required.

For each fixed $i$ solve simultaneous homogeneous linear equations for $X_i\in\operatorname{End}(V_i)$ and $X_W,Y_W\in\operatorname{End}(W)$, one pair for every orbit at that level. With $\pi_W:V_i\to W$ the projection, the equations are

$$
X_W\pi_W=\pi_W X_i,\qquad X_W T_C=T_C Y_W\quad\text{for all classes }C\text{ in }W.
$$

The solution space contains the identity tuple and is closed under componentwise multiplication. For example $XX'T_C=XT_CY'=T_CYY'$. Its projection $B_W$ to the $X_W$ coordinate is a unital matrix algebra. The tuple with $X_i=\alpha_i$, $X_W=\alpha_W$ and $Y_W=\alpha_W^{-\mathsf T}$ is a solution. Hence every required linear part belongs to $B_W$. The common $X_i$ allows one orbit to constrain another via their quotient maps. These are linear equations of polynomial total size even if $|V_i|$ is large. Only the $W$ need to be enumerated.

## The test

For each nonzero $W$ choose a deterministic composition series as a $B_W$-module. In the current quotient enumerate its nonzero vectors and choose one whose span under $B_W$ has least dimension. This span is a simple submodule, since any nonzero vector in a proper nonzero submodule would give a smaller span. Its basis is found by applying an algebra basis to the chosen vector. Pass to the quotient and repeat. This is polynomial since each quotient has at most $n$ elements. Write $B_S$ for the image algebra on a simple piece $S$ of the series.

**Theorem.** Fix $c\ge1$. Suppose on every simple piece of every such chosen series we have

$$
\dim_{\mathbb F_p} B_S\le c\,\dim_{\mathbb F_p} S.
$$

Then in deterministic polynomial time one can construct a subgroup $E$ with $N_K(H)\le E\le K$. Requiring $E=H$ certifies $N_K(H)=H$, and always succeeds at $H=K$ under the given structural conditions.

In particular the dimension test holds with $c=1$ whenever the algebras $B_W$ are commutative. In this case the image of the algebra on a simple piece is a finite field. A nonzero member has invariant kernel and hence is invertible, with inverse in the algebra by finiteness. Evaluation at any nonzero vector injects this field into the piece. Even a large algebra with a long invariant flag is permitted.

**Proof.** In each $H$-orbit use the tree of partitions by the $F_i$-orbits. Refine each child set, a torsor for $W$, by the coset partitions of its composition series in descending order. The new child sets are torsors for the simple pieces $S$. Choose origins at every node and omit trivial splits. Each normalizer element preserves this refinement, since its linear part lies in $B_W$ and preserves every submodule in the chosen series. The choices of flags need not be canonical under arbitrary changes of the input graph, since we are testing a normalizer on a single supplied action.

Allow independent affine maps at every new node with linear part any invertible member of $B_S$. This contains all the necessary maps. The allowed linear parts form a group since inverses are positive powers in a finite group. Their list is obtained by enumerating the algebra and testing invertibility. The local affine group has order at most

$$
|S|\,p^{\dim B_S}\le |S|^{c+1}.
$$

Generate the resulting tree group by lifting the local maps with unchanged coordinates below each node. No permutation of orbit roots is needed. The product of the local order bounds along a path within $O$ is at most $|O|^{c+1}$, since the numbers of children multiply to $|O|$.

Intersect this group with the graph constraints by [the ordered-pair tree procedure](../NilpotentGroupRecognition/Graded.md#5-imposing-the-graph-relations). On a pair of orbits graft the second tree below each leaf of the first. At each node enumerate the image of the current subgroup on its children with lifts and kernel generators. For each image choice process the child subtrees successively, merging successful cosets before continuing. The solutions of a color constraint on an invariant domain form a coset when nonempty, which justifies merging by relative representatives and subgroup generators. The number of visits to any node is bounded by the product of the local order bounds above it, at most $n^{2(c+1)}$. The trees have polynomial size and permutation group membership keeps generating sets polynomial. Imposing the adjacency rectangles for all orbit pairs gives the claimed $E$. This proves the theorem.

The computed $E$ can contain graph maps that do not normalize $H$. Therefore $E>H$ already proves $K>H$, but need not decide whether $N_K(H)>H$. The test is used for fullness.

## Unambiguous recognition

**Corollary.** For fixed $c$ and a fixed label rule, the following total language belongs to UP. The full graph group is a nontrivial abelian $p$-group for some prime $p$, it is transitive on every vertex color and it satisfies the simple-piece dimension test. The abelian hypothesis can be replaced by a fixed sufficient structural test for transfer, such as the [projected tests](Transfer.md), keeping transitivity on colors and the dimension test.

Guess the [canonical subgroup table](../NilpotentGroupRecognition/Recognition.md) and check the specified conditions on that table. Construct $E$ and require $E=H$. This proves the normalizer equality. The [single-prime criterion](Fusion.md#consequence-for-transitive-colors) now forces fullness, since an automorphism cannot move a point outside its color, which is a single $H$-orbit. On the stated language the full table passes. Every other table fails, including on graphs outside the language. The same normalizer construction works with [the general extension theorem](Extension.md) whenever its other tests are verified separately.

## Example

For $r\ge4$ take four separately colored copies of $\mathbb F_2^r$. Match the first to each other copy by identity matchings and put no other edges between copies. Inside the four copies use respectively the Cayley connection sets

$$
\varnothing,\quad \{e_i:1\le i\le r\},\quad \{e_i+e_{i+1}:1\le i<r\},\quad \{e_i:1\le i\le\lfloor r/2\rfloor\}.
$$

Every graph automorphism acts diagonally by the matchings. On the hypercube it is a translation followed by a coordinate permutation. Indeed after fixing zero it permutes the neighbors of zero, and distances to zero and its neighbors determine every word. The third copy forces a path automorphism on the coordinates. The fourth prohibits reversal. Hence the full group consists precisely of simultaneous translations.

Use the pair labels recording adjacency in each of the last three copies transported via the matchings. This is an invariant rule, returning constant labels when the designated colors and matchings are absent. On every copy the sums of class matrices for the basis set and the path-edge set are $I$ and

$$
T=\sum_{i=1}^{r-1}(e_i+e_{i+1})(e_i+e_{i+1})^{\mathsf T}.
$$

Thus $X_W=Y_W$ and $X_W T=T X_W$. The vectors $e_1,T e_1,\ldots,T^{r-1}e_1$ form a basis because the tridiagonal matrix has all subdiagonal entries one. A map commuting with $T$ is determined by the image of $e_1$, hence is a polynomial in $T$. The algebra $B_W$ is therefore commutative. The theorem applies with $c=1$, although the unrestricted first projective group has order $2^{\Theta(r^2)}$ and the graph has only $4\cdot 2^r$ vertices.
