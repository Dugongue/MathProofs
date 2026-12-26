# How many Gram matrices realize an extremal rank drop?

An observed real symmetric array $A$ may have several positive semidefinite explanations differing from it on at most $t$ unordered off-diagonal pairs. Each edit changes rank by at most two. We classify and count all explanations when the required rank drop is the largest possible.

**Theorem.** Suppose $\operatorname{rank} A=r+2t=N$, $t\ge1$, $r\ge0$. The number of positive semidefinite matrices of rank at most $r$ with the same diagonal as $A$ and at most $t$ pair changes is at most
$$
 \prod_{i=1}^t \binom{a_i}{2},
 \qquad \sum_i a_i=N,\qquad |a_i-a_j|\le1.
$$
This is sharp even for rational entries, and for $r\ge t$ even with unit diagonal. The size of the ambient array does not appear. We characterize equality, give a stability estimate and prove equivalence of the decision problem to finding a clique of size $t$ under parameterized reductions.

The proof turns a list of numerical completions into induced matchings of a graph whose independence number is at most $t$. For $t=1$ all possible edits form a single clique and each possible pair has exactly one replacement. This extends the [one-pair rank jump](../BlockSizePhaseTransition/README.md). The counting question is related to [Pippenger and Golumbic's inducibility problem](https://doi.org/10.1016/0095-8956(75)90084-2), with an additional clique constraint on the complement. We include the counting proof.

## 1. Inverse form on the image

Write $U=\operatorname{im}A$. Its inverse form is the nondegenerate symmetric pairing
$$ Q(Ax,Ay)=x^{\mathsf T}Ay. $$
Its inertia is the nonzero inertia of $A$. For invertible $A$ its matrix is $A^{-1}$.

If a solution $L$ exists, write $A=L+D$. Rank subadditivity forces rank $r$ for $L$, exactly $t$ nonzero edits and rank $2t$ for $D$. Thus the pairs are disjoint, since the number of incident labels bounds this rank. Furthermore
$$ U=\operatorname{im}L\oplus\operatorname{im}D. $$
This is an orthogonal direct sum for $Q$, with the two inverse forms on the summands. Indeed take bases of the two images and concatenate them into a full column rank matrix $B$. In the expression $A=BJB^{\mathsf T}$ the middle matrix is block diagonal with invertible blocks representing $L,D$ in their respective image bases. The inverse form in these bases is $J^{-1}$.

In particular $Q$ must have exactly $t$ negative directions. On the edit endpoints, the coordinate units belong to $U$, are isotropic for $Q$, and have nonzero pairings only with their matched partners. For an edited pair $ij$ the nonzero entry of $D$ is $1/Q(e_i,e_j)$.

Conversely assume the negative index is $t$. Call $i$ active if $e_i\in U$ and $Q(e_i,e_i)=0$. Form a graph $G$ on these labels joining pairs with nonzero pairing. Each induced matching of $t$ edges gives a solution, by subtracting the reciprocals just described in both positions. Indeed on the span of the endpoints the inverse form is a direct sum of hyperbolic planes. Its orthogonal complement is positive definite since all negative directions have been exhausted. Expressing $A$ in this direct sum shows that the subtraction leaves exactly the positive part of rank $r$.

This is a bijection. Moreover an independent set of active labels spans a totally isotropic space, of dimension at most the negative index by injectivity of projection to the negative subspace in a diagonalization. Thus $\alpha(G)\le t$. There are at most $N$ active vertices since their coordinate units are independent.

## 2. Exact enumeration bound

Let $H$ be the complement of $G$ on the active labels. It has clique number at most $t$. A solution is an induced complete $t$-partite graph with two vertices in each part.

We recall the elementary clique bound. A graph on $n$ vertices with clique number at most $t$ has at most $P_t(n)$ cliques of size $t$, where $P_t(n)$ is the maximum product of $t$ nonnegative integers summing to $n$. For $n\ge t$ equality requires the balanced complete $t$-partite graph. For a proof, choose any $t$-clique if one exists, and induct on $n$, the case $n<t$ being immediate. Count cliques by the number $j$ of their vertices outside the chosen clique. The outside graph has at most the number of $j$-cliques of the balanced complete $t$-partite graph on $n-t$ vertices, using the simultaneous induction for every $0\le j\le t$. An outside $j$-clique has at most $t-j$ common neighbors in the chosen clique, so at most $\binom{t-j}{k-j}$ extensions to a $k$-clique using only inside vertices, for $j\le k\le t$. All bounds are attained simultaneously for the balanced graph. If there is no $t$-clique, use induction on $t$ and note that splitting a part of size at least two strictly increases the number of $k$-cliques for $2\le k\le t$ when $n\ge t$.

For equality in the $t$-clique bound with $t\ge2$, each outside vertex must miss just one inside vertex by the $j=1$ term. Group each with its unique missed vertex. Groups are independent by the clique bound $t$ on size, and any missing cross edge would destroy a transversal. All cross edges are therefore present and the product bound forces balance by transferring a unit between any two sizes differing by at least two. The case $t=1$ is immediate.

Fix a $t$-clique in $H$. A partner for its $i$th vertex must miss that vertex and see all other clique vertices. The $t$ partner pools are disjoint, so at most $P_t(N-t)$ tuples of partners are available. Each solution contains $2^t$ choices of initial clique, and its partition into pairs is intrinsic. The number is consequently at most
$$
 2^{-t}P_t(N)P_t(N-t)=2^{-t}\prod_i [a_i(a_i-1)],
$$
with the balanced sizes above. Equality requires all $N$ labels active by strict increase of $P_t$ beyond $t$, and $H$ balanced complete multipartite. Conversely this suffices at negative index $t$.

Thus equality means that apart from zero coordinates the inverse form is a direct sum of $t$ hollow blocks of balanced sizes with all off-diagonal entries nonzero, each having exactly one negative direction. Each must have at least one since it contains an isotropic vector and is nondegenerate. To attain equality take $I-J$ in each block, with $J$ all ones, and invert. For block size $a_i\ge3$ the inverse $I-J/(a_i-1)$ has positive constant diagonal and can be scaled rationally to diagonal one. For size two use the unscaled inverse. This proves the sharpness claims.

## 3. Stability

Suppose the count is at least $1-\epsilon$ times the maximum with $0\le\epsilon<1$. Some initial clique extends to at least $(1-\epsilon)P_t(N-t)$ successful partner tuples by averaging. Let its partner pool sizes be $b_i$. The product $\prod b_i$ is at least this large. Each pool together with its corresponding initial vertex is independent in $H$. Among all partner tuples at most a fraction $\epsilon$ fail, since $\prod b_i\le P_t(N-t)$. For every two pools the fraction of missing cross edges is therefore at most $\epsilon$, by taking uniformly independent partners.

At most $\epsilon(N-t)$ of the $N$ potential active positions lie outside this description, including the deficit in active count. Indeed if $L=N-t-\sum b_i$, adding $L$ to a smallest pool increases the product by a factor at least $(N-t)/(N-t-L)$. Compare to $P_t(N-t)$. This gives a multipartite description of the zero pattern with controlled exceptions, without asserting closeness of the nonzero numerical values.

## 4. Complexity at the same rank drop

For rational input, existence of a solution is equivalent under parameterized reductions to finding a clique of size $t$, even for nonsingular observations with diagonal one. For the forward direction compute the rank and inverse form by rational linear algebra and test inertia. Make a vertex for each allowable pair and join two if their endpoints are disjoint and the cross pairings vanish. Then solutions are exactly $t$-cliques in this auxiliary graph. This gives enumeration in $N^{O(t)}$ times polynomial input cost.

Conversely, given a graph and a requested clique size $t$, use $t$ classes of copies of the vertex set, with two copies of each vertex per class. Join vertices in distinct classes exactly when their originals are adjacent. Enlarge small instances beforehand by isolated vertices to give class sizes at least four, taking $t\ge2$. Call the resulting graph $H_0$ on $M$ vertices. A $t$-clique in the given graph gives an induced complete $t$-partite graph with classes of size two by taking both copies of one chosen vertex per class. Conversely any such induced graph contains a $t$-clique using all classes and giving distinct adjacent originals.

Build a rational symmetric matrix $Q_0$ with diagonal blocks $I-J$ on these classes. Across classes use zero for edges of $H_0$ and $1/(4M)$ for nonedges. The perturbation from the block diagonal matrix has operator norm at most $1/4$ by row sums. Thus $Q_0$ is nonsingular with exactly $t$ negative eigenvalues since the original eigenvalues have absolute value at least one. All labels are isotropic and the orthogonality graph is exactly $H_0$. This already gives the reduction by inversion.

To enforce unit diagonal, put $A_0=Q_0^{-1}$ and choose positive rational $\lambda$ so that every $\lambda(A_0)_{ii}<1$. Construct a rational matrix $B$ with squared row norms $1-\lambda(A_0)_{ii}$. A positive rational $u/v$ with positive integer numerator and denominator is a sum of polynomially many rational squares: expand $uv$ in binary, split every odd power of two into two equal even powers and divide the square roots by $v$. Use separate coordinates per row. Now put
$$
 A_*=\begin{pmatrix}
 \lambda A_0+BB^{\mathsf T}&B\\ B^{\mathsf T}&I
 \end{pmatrix}.
$$
Its diagonal is one. The Schur complement is $\lambda A_0$, giving the required inertia and inverse on the original labels proportional to $Q_0$. The new inverse diagonal entries are one because the lower inverse block is $I+B^{\mathsf T}Q_0 B/\lambda$ and each column of $B$ uses only one original label. Thus no new label is active. Taking the target rank equal to the order of $A_*$ minus $2t$ completes the reduction with polynomial bit size. $\square$
