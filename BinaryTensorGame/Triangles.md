# A seven-vertex determinant gadget for the binary Tensor Game

## Result

Let $G$ be a simple graph with $n$ vertices and $e$ edges. One can construct in polynomial time a binary signature tensor with

$$
m=7n+3,\qquad d=4+\binom m2-(15n+3+e)+4m,\qquad N=d+m+4
$$

and length at least $4d$, attaining this bound precisely for 3-colourable graphs. The improvement here concerns the size of the reduction in [Obozov et al., §§3–5](https://hexagonmath.org/pdf/2612.02107). Their marker lower bound and equality theorem (§6, Theorem 6.1) are used unchanged.

For the same graph the decrease in wire count is exactly $16n^2+n-5$. In particular, on sparse graphs the ratio of explicit dense tensor sizes tends to $(49/81)^3$, about 22%. This comparison counts all entries of the order-three tensor. It gives no approximation gap for the optimum.

## A pinned triangle over any characteristic-two field

Write $[x,y]=x_1y_2+x_2y_1$. Require determinant one along every edge. Fix a triangle of anchors $A,B,C$. In a common determinant-one basis these are $(1,0),(0,1),(1,1)$, respectively. Indeed the first two form such a basis and both coordinates of the third are forced.

Attach another triangle $P,Q,R$ by the matching $AP,BQ,CR$. The vectors at $P,Q$ are $(x,1),(1,y)$, and $PQ$ gives $xy=0$. Since $P,Q$ are a determinant-one basis, $R=P+Q$. Now $CR$ gives $x+y=1$. Thus $(x,y)$ is either $(0,1)$ or $(1,0)$, even over an infinite extension. Conversely both choices work. In particular $P$ can be either $B$ or $C$, and $Q$ can be either $A$ or $C$.

## Encoding one vertex

Use a single shared anchor triangle. For each vertex make two separate matched triangles as above. Select $P$ from the first and $Q'$ from the second. Add a fresh output $Z$ and the three edges of the triangle $P,Q',Z$. This uses seven new vertices and fifteen edges. The choices for the two selected vertices are independent until the edge $PQ'$ excludes the pair $(C,C)$. Again $Z=P+Q'$.

| First selection | Second selection | Output |
|---|---|---|
| $B$ | $A$ | $C$ |
| $B$ | $C$ | $A$ |
| $C$ | $A$ | $B$ |

Connect outputs along the original edges of $G$ to obtain $H$. Over any characteristic-two field, every determinant representation of $H$ now gives a 3-colouring of $G$. Conversely every labelled 3-colouring has a unique extension to a determinant representation with the anchors fixed. This gives a bijection even over extension fields. It concerns representations of $H$ and makes no assertion about uniqueness of cube decompositions.

## Transfer to signatures

Use the construction in §4 of the cited paper with this $H$. In detail, adjoin four data coordinates $a_0,a_1,b_0,b_1$, identified with unit vectors. Use one marker per nonedge of $H$ and per vertex–new-coordinate pair, with slice $e_r\wedge e_s$ for pair $\{r,s\}$. The four remaining slices are $B_H+a_i\wedge b_j$, where $B_H$ is the zero-extended adjacency matrix and $u\wedge v=uv^t+vu^t$. Set entries with two or more marker positions to zero. The data-only tensor is the sum of $r^{\otimes3}+s^{\otimes3}+(r+s)^{\otimes3}$ over the unit-vector pairs for the pair markers and the four pairs $(a_i,b_j)$. These prescriptions are symmetric and obey the repeated-index condition for signatures.

Every slice retains its private pair. Thus Theorem 6.1 gives the lower bound and, at equality, a rank-two alternating combination with distinguished coefficients summing to a nonzero scalar. Divide by this scalar to obtain a rank-two alternating matrix with ones on the edges of $H$. Such a matrix is $u\wedge v$ by elimination on any nonzero off-diagonal entry, so the row pairs $(u_i,v_i)$ give the required representation. Conversely a colouring of $G$ extends to $H$ by the table. Proposition 5.1 of the cited paper applies since its four-column construction uses just a binary colouring of $H$ and the specified pairs. This proves the claim. The same wire bound holds for the diagonal circuits from its Proposition 2.2.

## Numerical comparison

For either five-vertex example in §11.1 of the paper, $e=6$. We obtain $m=38$, $d=775$, $N=817$ and threshold $3100$, compared with $1217$ wires and threshold $4664$ there. The complete bipartite graph $K_{2,3}$ attains $3100$, while $K_4\sqcup K_1$ strictly exceeds it.

This is a mathematical derivation. The Lean certificate reported in the source paper covers its original construction.

