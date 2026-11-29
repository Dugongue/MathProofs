# Equality of all outgoing walk counts

Let $A,B$ be square matrices over a field, on the same finite-dimensional coordinate space, and let $u$ be a common column vector. Define
\[
K_A(u)=\operatorname{span}\{A^k u:k\geq0\}.
\]
Then $A^k u=B^k u$ for every $k\geq0$ if and only if $A$ and $B$ agree on $K_A(u)$. In the forward direction, the two maps agree on every generator $A^k u=B^k u$ since their values are the respective equal $(k+1)$st vectors. This extends linearly. In the reverse direction $K_A(u)$ is $A$-invariant and contains $u$. Induction therefore gives equality of every iterate. In dimension $n$, testing agreement on $A^k u$ for $0\leq k<n$ suffices by Cayley–Hamilton. In the graph application $u$ is the all-ones vector. For real symmetric adjacency matrices, the cyclic subspace and its orthogonal complement are both invariant under $A$ and $B$. The two operators agree on the first subspace.

## An example with no common equitable partition

Here are connected, cospectral, nonisomorphic graphs on the same ten vertices with identical outgoing walk-count vectors of every length. Their equitable partitions cannot have the same quotient and cell sizes.

Split vertices $0,\ldots,7$ into two groups $X=\{0,1,2,3\}$ and $Y=\{4,5,6,7\}$. Give signs $+,+,-,-$ to the vertices in each listed group. Join vertex $8$ to $0,2,4,6$ and vertex $9$ to $0,3,4,7$ in both graphs. In graph $G$, join vertices across $X,Y$ if their signs are equal. In graph $H$, join vertices across those groups if their signs are opposite. These are all the edges. Each graph is connected because its two components on the first eight vertices are joined by either marker.

Let $A,B$ be their adjacency matrices. Write $v$ for the sign vector on $X$ extended by zero and $w$ for the sign vector on $Y$ extended by zero. Then
\[
A-B=vw^{\mathsf T}+wv^{\mathsf T},\qquad Av=2w,\qquad Aw=2v.
\]
The difference identity follows from the signs of the modified cross-group edges. For the last two identities, each marker has one neighbor of each sign in either group. Each vertex in the opposite group has two neighbors of its own sign. Thus the plane spanned by $v,w$ is invariant under $A$. The matrices are symmetric, so its orthogonal complement is also invariant. The matrices agree on this complement by the difference identity. Their all-ones vector lies there because both sign vectors sum to zero. It follows that $A^k\mathbf 1=B^k\mathbf 1$ for every $k$.

On the plane, $Bv=-2w$ and $Bw=-2v$ because the signs switch on the cross edges. Sending $v$ to $-v$ and fixing $w$ conjugates these two restrictions. Together with the identity on the orthogonal complement, this is an orthogonal similarity between $A$ and $B$. It fixes the all-ones vector, hence also intertwines the complement adjacency matrices.

The degree vector is $(4,2,3,3,4,2,3,3,4,4)$ in both graphs. In $G$ there are degree-four to degree-two edges, for example $0$ to $5$. In $H$ each degree-two vertex only meets degree-three vertices, so such an edge does not exist. A common equitable partition would have the same row sums of the quotient in corresponding cells. These row sums are the degrees of the corresponding vertices, and whether there is an edge between cells of degree four and degree two is determined by positivity of the corresponding quotient entry. This contradicts the observed difference. In particular, the graphs are distinguished by color refinement after degrees are refined by their neighboring degrees.

## Sources and status

The exact characterization answers cubic lettuce's [MathOverflow question 188626](https://mathoverflow.net/questions/188626). Chris Godsil discusses the full-rank walk matrix case in his answer and in [Controllable Subsets in Graphs](https://arxiv.org/abs/1010.3231). Aaron Meyerowitz's answer gives common equitable partitions as a sufficient condition and asks about the converse. The general separation between the walk matrix and color refinement is known from Verbitsky and Zhukovskii, [Canonization of a Random Graph by Two Matrix-Vector Multiplications](https://doi.org/10.4230/LIPIcs.ESA.2023.100), Theorem 3. The ten-vertex witness above has a direct proof. This note gives informal proofs.
