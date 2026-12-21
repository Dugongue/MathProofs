# Computing tensor network bond dimensions on every fixed graph

Let $G$ be a fixed finite simple undirected graph. Put a space of dimension $D$ on every edge. At each vertex allow an arbitrary linear map from the tensor product of incident edge spaces to the physical output space. Apply these maps to the product of edge tensors $\sum_{i=1}^D e_i\otimes e_i$. Equivalently one contracts one array at each vertex, summing over a common index at the two ends of every edge. All arrays can differ. The input is a **fully specified** output tensor, written densely, and the bound $D$. Ask for exact realization over a field $K$.

**Theorem.** For every fixed graph containing a cycle, this decision on binary tensors is polynomial-time equivalent to feasibility over $K$ of systems of polynomial equations with integer coefficients interpreted in $K$. The reduction producing tensors is uniform over all fields. The statement holds already for a triangle, that is, restriction from square matrix multiplication, or a periodic matrix product state on three sites. For forests, flattening ranks give a polynomial-time decision for binary inputs over each fixed field. The dichotomy also holds with a separate dimension bound supplied on each edge.

Thus in the cyclic case the problem is NP-hard over every field, NP-complete over each fixed finite field and complete for the existential theory of the reals over the reals. Over the complex numbers the comparison is to the Hilbert Nullstellensatz decision problem. We make no assertion of membership in NP over arbitrary fields.

For the graph rank convention and the tree algorithm see [Ye and Lim, Tensor network ranks, Section 8](https://arxiv.org/abs/1801.02662). With multiple incomparable minimal tuples we ask whether **some** tuple fits the supplied bounds. All data here are exact. The question differs from evaluating a contraction, completing missing entries and testing membership in the closure.

## Normalizing the triangle

Write a three-way tensor as a matrix $(T_{ij})$ of vectors spanning $H$ of dimension $D^2$. With bonds $D,D,D$, realization means that there are $D$ by $D$ matrices $A_i,B_j$ and a linear map $L: \operatorname{Mat}_D(K)\to H$ such that
$$
                          T_{ij}=L(A_iB_j).
$$
This is the index formula for the three vertices. Spanning makes $L$ invertible. Hence the exact test is
$$
                  \operatorname{rank}[\phi(T_{ij})]_{ij}\le D
               \quad\text{for some isomorphism }\phi:H\to\operatorname{Mat}_D(K).
$$
Indeed a rank factorization with inner dimension $D$ gives the stacked $A_i$ and concatenated $B_j$, padding with zeros. The bracket denotes a single block matrix. Putting vector matrices on disjoint diagonal blocks, with zeros elsewhere, adds their rank costs under the **same** $\phi$.

## A frame leaving independent matrix variables

Use circuit variables to reduce integer polynomial feasibility to $x+y=z$, $xy=z$, $x=0$, $x=1$. Integers use doubling and addition, negatives use addition to zero and binary exponents use repeated squaring. Provide each primary variable $x$ with a negative name $\bar x$ by adding a test $x+\bar x=0$. These final auxiliary tests need no further names. Include a dummy variable if necessary.

Let $p$ count all variables including the new names, $q=1+2p$. Index the basis of $H$ by a $D$ by $D$ grid, designating a $2$ by $q$ rectangle. Use rows $0,1$ and columns consisting of a singleton $0$ and a pair $(j,1),(j,2)$ for each variable $j$. Write $e_{a,c}$ for a basis vector. We choose $D>q$ below.

For each row of this rectangle put the horizontal strip $[e_{a,c}]_c$ on the block diagonal $W$ times. Each copy costs at least one. When both strips cost one their images have the form $u_a v_{a,c}^{\mathsf T}$ with one fixed nonzero left vector per row. The right vectors in each row are independent by injectivity.

For each column group put the vectors of the two rows in that group into **one vertical stack**, one basis vector per cell. Under the row condition its cost is at least the width of the group. Equality says the two right spans for that group coincide. Under equality throughout, $u_0,u_1$ are independent because the two singleton images are independent. By common invertible changes of left and right coordinates we can now arrange
$$
 \phi(e_{0,c})=E_{0,c},\qquad \phi(e_{1,0})=E_{1,0},
 \qquad
 \phi(e_{1,(j,s)})=\sum_{t=1}^2(X_j)_{st} E_{1,(j,t)}
$$
with $X_j$ invertible two by two matrices, and $E$ denoting matrix units. These changes preserve all rank charges. Conversely any such family extends to an isomorphism by using standard units on the complement.

Cover the complement by two disjoint rectangles, the remaining rows in all columns and the first two rows in the remaining columns. Include each as a separate rectangular array of its basis vectors in natural order. Each costs at least one and exactly one in the standard extension, by the outer product of the stacked left and right coordinate vectors. This makes the output span $H$.

## Testing equations with binary entries

Represent the value of variable $j$ by $-(X_j^{-1})_{11}$ using one-based indexing in the little matrix. Every value $z$ occurs independently by taking
$$
                       X_j^{-1}=\begin{pmatrix}-z&1\\1&0\end{pmatrix}.
$$
We charge the rank of a small scalar matrix of linear expressions, plus two per variable occurrence. For each scalar row and column allocate one block row and column. Use $e_{0,0}$ for constant one and a zero vector for zero. For each occurrence of variable $j$ to be added in cell $(r,c)$ allocate two fresh block rows and one fresh block column. In the new column put $e_{1,(j,1)},e_{1,(j,2)}$ in the new rows respectively and $e_{0,(j,1)}$ at row $r$. Put $e_{1,0}$ in the first new row at column $c$. All unspecified cells are zero.

After applying the normalized $\phi$, delete unused scalar rows and columns inside the blocks. The original rows and columns use label zero. The two new rows use label one and the new column uses the pair of labels for $j$. Thus each new pivot is $X_j$, with a first-coordinate arm in row $r$ and another in column $c$. Different pivots do not interact. Block elimination adds $-(X_j^{-1})_{11}$ to the desired cell and charges rank two. This is an exact Schur complement computation in every characteristic.

Test the one-entry matrices $[x+y+\bar z]$, $[x]$, $[1+\bar x]$, $[x+\bar x]$ at rank zero for the corresponding equations. For multiplication test
$$
                         \begin{pmatrix}x&z\\1&y\end{pmatrix}
$$
at rank one. Its rank cannot be smaller. Use one separate block per test. Let $B$ be twice the total number of variable occurrences in the tests plus the number of multiplication tests.

## Forcing equality

Repeat each vertical stack $U=B+1$ times in total. Set
$$
                 W=Uq+B+3,\qquad D=2W+Uq+2+B.
$$
If a horizontal strip costs more than one, the two sets of horizontal copies cost at least $3W>D$. With the row condition established, a vertical excess costs at least $U$ beyond the total baseline $Uq$ for those strips, exceeding all allowed equation cost. Consequently the normalization applies. The complement charges at least two, leaving at most $B$ for the tests. Every test must therefore attain its minimum, producing a solution. Conversely any solution specifies the $X_j$, and the standard extension attains total rank $D$. This proves the reduction. All counts and dimensions are polynomial, and each input cell is zero or a single basis vector. In particular the tensor is binary.

## From a triangle to an arbitrary cycle and then an arbitrary graph

Choose a shortest cycle. It has no chords. On this cycle place the triangle problem at three vertices and use physical dimension one at all other vertices. Along each subdivided edge the extra sites supply a product of matrices, which can be absorbed into an adjacent vertex. Conversely identity matrices propagate every original index. Thus realization on the cycle is equivalent to the original test.

Write $S$ for the vertices of the cycle, $F$ for its complement and $b$ for the number of crossing edges. At each endpoint of every crossing edge append a physical register of dimension $D$. The target consists of the cycle instance tensored with a copy of $\sum_i e_i\otimes e_i$ on every crossing edge. Sites in $F$ use no other physical dimensions. The forward construction sends each crossing edge to its registers and selects index one on all edges internal to $F$.

In any realization group together the sites of $F$. The map from its $D^b$ boundary indices to their physical registers is invertible since the target flattening across this cut has rank $D^b$. Thus the map on the cycle side has image precisely the span of the prescribed cycle tensor tensored with arbitrary vectors in its boundary registers. Feed it a nonzero product basis vector on the crossing edges. Its output is nonzero by injectivity. Contract the cycle-side boundary registers with a product of coordinate functionals giving a nonzero scalar on the boundary part. This realizes the original cycle tensor up to scalar on the cycle alone. The argument includes an empty cut with the scalar convention. All dimensions are polynomial since the graph is fixed.

## Upper bounds

For a tree, deleting an edge bounds the corresponding flattening rank by its dimension. Conversely root the tree and use for each subtree the image of contraction against its complement. This space sits in the tensor product of the local physical space with the child image spaces, since the tensor lies in each of those support spaces on disjoint groups of factors. Expanding bases recursively gives a realization meeting all the lower bounds at once. For separate components require rank one across each component cut for a nonzero tensor and apply the tree test to each component. Zero is always realizable for a nonempty graph.

With polynomial bounds the vertex entries give a polynomial size system of equations, since the graph is fixed. Even binary-encoded dimension bounds can be capped polynomially. Start with $N$ the larger of two and the number of entries of the input. Among the successive intervals $(L,L^{2|E|+2}]$ starting at $N$ and using each right endpoint as the next left endpoint, one of the first $|E|+1$ contains no edge dimension. For the corresponding $L$, contract all edges larger than $L$ within their connected components, leaving the smaller edges as open ports on their respective ends, even if both ends are in one component. Each resulting tensor has at most $NL^{2|E|}$ entries. Spanning trees of the large edges suffice to realize those tensors at the selected right endpoint by the tree construction, ignoring extra large edges. This gives a polynomial cap depending only on $G$ and $N$.

Finally polynomial equations already encode Boolean satisfiability via idempotent variables, complements and products. Over finite fields a solution is a polynomial certificate. Over the reals positive tests $f>0$ are encoded by $fy^2=1$, and nonzero tests by $fy=1$. Boolean combinations after pushing negations to atoms use conjunction and disjunction, combining scalar zero tests by sums of squares and products respectively with fresh witnesses. This proves the asserted complexity comparisons.
