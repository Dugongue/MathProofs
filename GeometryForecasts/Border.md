# NP-hardness of complex border rank via finite reduced matrix sections

**Research proof for independent review.** The input is an explicitly listed order-three tensor of integers and a threshold $r$. We study ordinary complex border rank, allowing arbitrary nonsymmetric complex rank-one summands, including when the input has symmetries. This is the hardness question discussed in [Bläser, Ikenmeyer, Lysikov, Pandey and Schreyer, Section 1](https://arxiv.org/pdf/1911.02534#page=2) and [these 2023 Simons Institute slides, pages 10 and 23](https://simons.berkeley.edu/sites/default/files/2023-05/meta-complexity-23.pdf#page=10). We make no priority claim.

**Theorem.** Deciding whether the complex border rank of a given order-three tensor is at most $r$ is NP-hard under deterministic polynomial-time many-one reductions. This holds even when the third flattening has rank $r$ and all third slices are symmetric integer matrices. The yes instances in the reduction have ordinary rational rank $r$. The no instances have complex border rank strictly greater than $r$.

We reduce graph 3-colorability. The geometric point in the proof is to restrict the number of projective rank-one matrices in the slice space on a no instance, while making each one isolated with no tangent direction in that space. Without the latter condition a limit of colliding basis matrices could give a false positive.

## 1. The compatibility graph

Let $G$ be a finite simple graph on $m\ge1$ vertices. Construct a graph $A$ with $k=2m+1$ parts. It has two copies of the following list of $m$ parts, and one more part called the selector.

* The part for vertex $u$ in copy $b\in\{1,2\}$ has four symbols, three colors and a dummy.
* The selector has symbols 1 and 2.
* There are no edges inside a part. Between different parts of one copy allow all edges except equal genuine colors at endpoints of an edge of $G$. Dummies are compatible with everything in other parts of that copy.
* The two copies are completely joined. Selector $b$ is adjacent to every symbol in the two copies except dummies in copy $b$.

Write $V$ for the vertex set of $A$, $a=|V|=8m+2$, and $E$ for its edge set. A $k$-clique selects one symbol in each part. Its selected copy gives a proper coloring, and conversely a coloring of one copy together with dummies in the other gives a $k$-clique.

Let $U\subseteq\mathbb C^V$ be the subspace of vectors whose sums in all $k$ parts are equal. Then $\dim U=a-k+1$. If $G$ is 3-colorable, the characteristic vectors of $k$-cliques of $A$ span $U$ over $\mathbb Q$ in the sense of its rational structure. Indeed, for each ordinary part in one copy, choose the selector of the other copy and color that other copy. Set the inactive copy to all dummies. Any single dummy there can be changed to any one color, giving every color-minus-dummy coordinate difference by subtraction. To obtain the selector difference, color both copies and toggle the selector. These differences span the zero-sum subspaces in the separate parts. Any one clique vector supplies common sum one. This proves the assertion, including the selector coordinate.

## 2. The linear section

Index symmetric matrices by $\{0\}\cup V$. Use the following entries as initial parameters, setting the remaining off-diagonal entries on nonedges in $V$ equal to zero.

$$
 M_{00}=c,\qquad M_{0i}=M_{i0}=M_{ii}=u_i,\qquad
 M_{ij}=M_{ji}=v_{ij}\quad(\{i,j\}\in E).
$$

Define
$$
 q_i=u_i-\sum_{j: \{i,j\}\in E}v_{ij},\qquad
 e=c-\sum_{\{i,j\}\in E}v_{ij}.
$$

The matrix space $W$ is cut out by the additional linear constraints
$$
 q\in U,\qquad 2k e=(k+1)\sum_{i\in V}q_i.                       \tag{1}
$$
The change from $(c,u,v)$ to $(e,q,v)$ is invertible. Thus $v$ is free, $q$ runs over $U$, and $e$ is determined. Write
$$
 r=\dim W=|E|+a-k+1.
$$

Choose an explicit rational basis of integer matrices as follows. For each edge take the unit parameter on that edge and $q=0$. Its matrix is the square $z z^{\mathsf t}$ of $z$ having a one at zero and both endpoints, and zero elsewhere. For the remaining matrices set $v=0$. Within each part take all differences of a nonreference coordinate and a fixed reference coordinate as $q$, giving $e=0$. Finally set $q$ equal to two at the reference of each part, zero elsewhere, giving $e=k+1$. These matrices form a rational basis by the coordinate description. The tensor $T$ has those $r$ matrices as its third slices, so its third flattening has rank $r$. Its format is $(a+1)\times(a+1)\times r$ with $r=O(m^2)$ and entry magnitudes at most $k+1$. The full array can be written in polynomial time.

### Projective rank-one matrices in the section

Any nonzero symmetric matrix of rank one is a nonzero scalar multiple of $z z^{\mathsf t}$. The relations $M_{ii}=M_{0i}$ force $z_i^2=z_0 z_i$. If $z_0=0$, all $z_i$ vanish. Normalize $z_0=1$. Each $z_i$ is zero or one, and the nonedge equations say its support in $V$ is a clique. Let the clique size be $w$. We may take $M=z z^{\mathsf t}$ for this projective point. Then
$$
 q_i=(2-w)z_i,\qquad e=1-\binom w2,\qquad
 2ke-(k+1)\sum_i q_i=(w-2)(w-k).
$$
It follows that $w=2$ or $w=k$. Conversely every edge gives $q=0$, and every $k$-clique gives common part sum $2-k$. Both satisfy (1). This classifies **all** projective rank-one matrices in $W$.

If the graph is colorable, the edge matrices span $\ker(q|_W)$, and the $k$-clique matrices span the quotient by Section 1, since $2-k\ne0$. Thus $W$ has a basis of rank-one rational matrices. Expressing each tensor slice in that basis gives a rational decomposition with $r$ terms. Flattening gives the reverse inequality even for border rank.

On a no instance there are precisely $|E|<r$ projective rank-one points. The next section proves that this shortfall cannot disappear on passage to border rank.

## 3. Why degeneration cannot compensate for the shortfall

Let $\Sigma$ be the projective variety of rank-one matrices in the **full** matrix space. At each point of $\mathbb P W\cap\Sigma$, the intersection has zero projective tangent space. Indeed, work in the chart $M_{00}=1$ where the full rank-one variety is parametrized by $M_{ij}=x_i y_j$ with $x_0=y_0=1$. The linear equations $M_{i0}=M_{0i}$ force $x_i=y_i$, and $M_{ii}=M_{0i}$ forces $x_i^2=x_i$. The derivative $2x_i-1$ is nonzero at zero and one. Hence all infinitesimal variations in that chart vanish. This argument does not assume that nearby decompositions respect symmetry.

Suppose $T$ had complex border rank at most $r$. Take tensors $T_l\to T$ each of ordinary rank at most $r$. The usual Zariski and Euclidean definitions give the same closure here. The rank-at-most-$r$ locus is the polynomial image of a complex affine space of lists of factors. By [Chevalley's theorem](https://stacks.math.columbia.edu/tag/054K) it is constructible, hence contains a dense open in its irreducible Zariski closure. Such an open is Euclidean dense, by the lower complex dimension of a proper algebraic subset. This justifies taking a sequence.

Since the $r$ slices of $T$ are independent, the $r$ slices of $T_l$ are independent for large $l$, and their spans $W_l$ tend to $W$ in the Grassmannian. For example, use a fixed nonzero $r$-row minor of the vectorized slices as a chart. A decomposition of $T_l$ with at most $r$ terms supplies at most $r$ rank-one matrices spanning a space containing $W_l$. Thus there are exactly $r$ of them and they form a basis of $W_l$.

After labelling these $r$ points and passing to a common subsequence, projective compactness gives $r$ limits in $\mathbb P W\cap\Sigma$. Two of them cannot coincide. If they did, normalize the two corresponding sequences at $M_{00}=1$ near their common limit $M$, and call the resulting matrices $A_l,B_l$. Their differences are nonzero by independence. A subsequence of
$$
 H_l=(A_l-B_l)/\|A_l-B_l\|_F
$$
converges to a unit matrix vector $H\in W$ with $H_{00}=0$. For every two-rowed minor $f$,
$$
 0=\frac{f(A_l)-f(B_l)}{\|A_l-B_l\|_F}
   =df_{(A_l+B_l)/2}(H_l),
$$
by the quadratic identity. Hence $df_M(H)=0$. The minors through the pivot already define the rank-one chart, so $H$ is a nonzero tangent direction in the intersection there, a contradiction.

All $r$ limits must therefore be distinct. On a no instance there are only $|E|$ such points. This proves the no case and the reduction. No independence of the limiting points is needed. The same reduction proves hardness for real Euclidean border rank since any real approximation is also a complex one. Padding by zeros to a cube preserves border rank by the two local linear maps of inclusion and projection.

## 4. Interpretation and checks

The geometric requirement here is stronger than retaining an affine solution chart. There must be control of the entire projective boundary and of collisions there. Boolean equations eliminate points at infinity and kill all the tangent directions. The inactive copy provides variation in every required first moment when a solution exists. The two mechanisms give a gap in the **number** of rank-one points before taking any limits.

The proof uses the classical NP-completeness of graph 3-colorability, for example [Garey, Johnson and Stockmeyer, Some simplified NP-complete graph problems](https://doi.org/10.1016/0304-3975(76)90059-1). It does not establish membership in NP for the general border-rank decision problem. [BorderChecks.py](BorderChecks.py) gives finite checks of the reduction and the normalized tangent equations. They supplement the proof.
