# Encoding a graph by a uniquely recoverable matching

**Theorem 1.** For $m\ge8$ there is a fixed uncoloured simple graph $B_m$ on $N=7\binom m2$ vertices with a designated matching of nonedges indexed by the pairs of $m$ points. For any graph $X$ on these points add the designated edges indexed by $E(X)$, obtaining $F(X)$. Then there is a composition-preserving bijection

$$
\operatorname{Iso}(X,Y)\longrightarrow\operatorname{Iso}(F(X),F(Y)).
$$

The output requires no marked partition or distinguished edges. The added matching is the unique binary correction of row and column weight at most one minimizing rank. The minimum is $m+5$ for odd $m$ and $m+4$ for even $m$. Uniformly in $X$, the rank-width is $\Theta(m)$.

This combines the question of hidden pair actions in [Johnson layers, Theorem 2](../GraphIsomorphismLocalityAndJohnsonLayers/Johnson.md) with the rank parameter in [hidden sparse perturbations](../GraphIsomorphismByLocalActions/Perturbations.md). Here all maps lift uniquely and the optimum can be proved exactly.

## Two coordinates

Write $P$ for the set of pairs, $t=|P|$, and $D$ for the adjacency matrix on $P$ in which pairs are adjacent if they meet in one point. Let $H$ denote both the seven-vertex tree with arms of lengths $1,2,3$ from a common centre and its adjacency matrix. Write $a,b$ for the leaves at distances two and three. Let $J_j$ be the all-ones square of order $j$.

Index vertices by $(A,i)\in P\times V(H)$. Over $\mathbb F_2$ put

$$
L=D\otimes J_7+J_t\otimes H,\qquad A_{F(X)}=L+M_X.
$$

Here $M_X$ is the adjacency matrix of the matching joining $(A,a)$ to $(A,b)$ for $A\in E(X)$. The matrix $L$ is symmetric with zero diagonal. Its graph is $B_m$. All changes are additions since $H_{ab}=0$. Every permutation of the points acts on the pair coordinate, leaving the tree coordinate unchanged.

## Recovering both coordinates

Call the tree coordinate the type. Suppose a union of types $U$ has been identified, starting with the whole graph. Divide its cardinality by $t$ to get the number $u$ of types in it. Let $w=2(m-2)$ be the row weight of $D$. The number of neighbours in $U$ of $(A,i)$ is

$$
uw+(t-2w)e_i(U)+\epsilon,\qquad 0\le\epsilon\le1,
$$

where $e_i(U)$ counts neighbours of $i$ in the corresponding types of $H$. This follows by counting $w$ or $t-w$ neighbours for each type. Since $t-2w\ge4$, the integer $e_i(U)$ is determined. Thus every step of colour refinement on the tree is intrinsic in the output. First recover the degrees. The three vertices of degree two have different neighbour degree pairs $\{3,1\},\{3,2\},\{2,1\}$. The centre is unique and each leaf is then identified by its neighbour. All types are recovered.

Toggle every complete bipartite graph on adjacent types of $H$. The matrix becomes $D\otimes J_7+M_X$. Two rows from the same pair differ in at most two positions. Distinct pairs have different $D$ rows, witnessed by a point in the first pair outside the second paired with a fresh point outside both. Thus the distance between rows from different pairs is at least $7-2>2$. The recovered classes have one vertex of each type. Between classes one reads $D$, and within classes one reads the bits.

The maximum cliques of $D$ are the $m$ stars. A pair meeting both $\{x,y\}$ and $\{x,z\}$ either contains $x$ or equals $\{y,z\}$, and the latter restricts the clique to a triangle. Stars can be recovered by taking three pairs through one point and collecting the pairs meeting all three. Intersections of different stars recover the original pair indices. Consequently every output isomorphism comes from an input isomorphism and has no freedom left within a class. This proves the bijection, including $\operatorname{Aut}(B_m)\cong S_m$.

## Sparse perturbations of matrices with symmetry

**Lemma 2.** Let $L$ be an $N$ by $N$ matrix of rank $r$ over a field. Suppose its column and row spaces lie in spaces of dimensions $u,v$, respectively, each invariant under a transitive permutation group on coordinates. The groups may differ. If $E$ has rank $s$, columns of weight at most $c$ and rows of weight at most $b$, then

$$
\operatorname{rank}(L+E)\ge r+s\left(1-\frac{cu+bv}{N}\right).
$$

**Proof.** For an invariant space of dimension $u$ choose $u$ coordinates on which restriction is injective, by taking independent columns of a basis matrix. Every translate works too. For a fixed set $S$, the average overlap of a translated choice with $S$ is $u|S|/N$ by transitivity. Any subspace supported on $S$ thus has dimension at most $u|S|/N$.

Take $s$ basis columns of $E$. Their union of supports has size at most $cs$ and supports the entire column space. The intersection of the two column spaces of $L,E$ therefore has dimension at most $ucs/N$. Apply the same argument to rows for $vbs/N$. The map $x\mapsto(Lx,Ex)$ has rank $r+s$ minus the dimension of the row intersection. Addition on its image loses at most the column intersection, since kernel vectors have the form $(y,-y)$. This proves the inequality. $\square$

## Exact optimum

Let $C$ be the point-versus-pair incidence matrix. Then $D=C^{\mathsf T}C$ over $\mathbb F_2$. The image of $C$ is the even-weight subspace and the kernel of its transpose consists of constants. Thus $\rho=\operatorname{rank}D$ is $m-1$ for odd $m$ and $m-2$ for even $m$. The all-ones pair vector lies outside the image of $D$ since a cut meets every triangle evenly.

The rank of $H$ is six. Its alternating matrix has even rank, and deleting the short leaf leaves a six-vertex path with nonsingular adjacency matrix by expansion at an end. The two summands of $L$ have disjoint column spaces since a vector constant on each pair block and also constant across all blocks would require an all-ones pair vector in the image of $D$ unless zero. Their row spaces are likewise disjoint. Hence $r=\rho+6$ by the two-stage rank argument in Lemma 2.

Both spaces of $L$ lie in

$$
(\operatorname{im}D)\otimes\langle\mathbf1_7\rangle
+\langle\mathbf1_t\rangle\otimes\mathbb F_2^7.
$$

This space has dimension $\rho+7$ and is invariant under the transitive product action of $S_m$ on pairs and $S_7$ on types. Passing to the larger space allows the estimate to use symmetry even though the tree is rigid.

For any correction $S$ of row and column weights at most $d\ge1$, take $E=M_X+S$. The weights of $E$ are at most $d+1$. Whenever

$$
2(d+1)(\rho+7)<7\binom m2,
$$

Lemma 2 gives strict rank increase for every $S\ne M_X$. The matching attains rank $r$. This includes $d=1$ throughout the stated range and every fixed $d$ for sufficiently large $m$. Symmetry of $S$ is unnecessary.

## Rank-width

Rank-width minimizes, over trees of maximum degree three with the graph vertices as leaves, the maximum binary rank of the adjacency block across an edge cut. Place matched vertices as sibling leaves. Any cut separating a matching edge isolates a single leaf. All other cuts have rank at most $\rho+6$.

For the lower bound retain one tree type, which induces $D$. In any decomposition a cut splits these $t$ leaves with at least $t/3$ on either side. Otherwise orient each edge toward the heavier side and consider a sink, whose at most three incident branches could not account for all leaves. Colour the edges of the complete graph on $m$ points red and blue according to the split. One colour connects all points, since the complement of a disconnected graph is connected. Say red does. The red incidence matrix has rank $m-1$. If the blue one has rank $b$, the blue graph has $m-b$ components including isolates, by the incidence kernel description on each component. It has at most $\binom{b+1}2$ edges by concentrating the nontrivial component sizes. Thus $\binom{b+1}2\ge t/3$. The cut contains the block $C_{\rm red}^{\mathsf T}C_{\rm blue}$ of rank at least $b-1$. This proves the lower bound. $\square$
