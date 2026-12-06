# An odd cycle through all but one vertex of a generalized pancake graph

For every $m\ge3$ and $n\ge3$, the undirected generalized pancake graph $P_m(n)$ has a simple cycle of length $m^n n!-1$. In particular, deleting any one vertex leaves a Hamiltonian graph. Here a positive move $r_j$ reverses the first $j$ pancakes and increments their colors modulo $m$, while $r_j^{-1}$ reverses them and decrements their colors.

## A two-pancake path cover

Fix two labels $A,B$. The word $(r_1^{m-1}r_2)^{2m}$ is a Hamilton cycle. In each block the bottom pancake stays fixed for the length-one moves, which visit every possible color of the top pancake. The final length-two move changes $(a^u,b^v)$ at the start of the block to $(b^{v+1},a^u)$. Applying this transition twice adds one to both colors and restores the label order. Thus the blocks visit each colored bottom pancake exactly once.

Rotate the Hamilton cycle to index its vertices $H_0,\ldots,H_{N-1}$, where $N=2m^2$, so that $H_0=(A^0,B^0)$ and $H_1=(B^1,A^1)$ are joined by $r_2$. For $0\le j<m$ and $0\le r<m$, its vertices are described, with cyclic indices, by
$$
H_{1+2jm+r}=(B^{1+j+r},A^{1+j}),\qquad
H_{1+(2j+1)m+r}=(A^{2+j+r},B^{1+j}).
$$
Put $p=2m+1$, $q=4m$, $y=2m$, $x=N-2m+1$ and $x'=x+1$. In addition to the Hamilton cycle edges, there are the following two edges:
$$
H_{q-1}=(A^1,B^2)\xrightarrow{r_2^{-1}}(B^1,A^0)=H_{x'},\qquad
H_y=(A^1,B^1)\xrightarrow{r_2^{-1}}(B^0,A^0)=H_x.
$$
They give a Hamilton path in this order:
$$
H_p,\ldots,H_{q-1};\quad
H_{x'},\ldots,H_{N-1},H_0,\ldots,H_y;\quad
H_x,H_{x-1},\ldots,H_q.
$$
For $m\ge3$ we have $y<p<q\le x<x'<N$. These three parts cover every index exactly once. The two displayed edges join the parts, and every other step follows the Hamilton cycle in one direction or the other. The path starts at $(B^2,A^2)$, ends at $(A^2,B^2)$, and traverses $H_0H_1$ in that order. Deleting the edge $H_0H_1$ therefore gives two vertex-disjoint paths that together cover the entire graph. Their endpoint pairs are
$$
(B^2,A^2)\longleftrightarrow(A^0,B^0),\qquad
(A^2,B^2)\longleftrightarrow(B^1,A^1).
$$

## Three pancakes

A layer consists of all stacks with the same colored bottom pancake. The cycle $(r_2r_3^{-1})^{3m}$ visits every layer in two consecutive vertices. Each pair of moves rotates the bottom pancake to the top, decrementing its color and leaving the other colors fixed. The bottom labels cycle through all three labels, and after each three pairs all their colors have decreased by one. This proves the asserted layer traversal.

Consider the following nine-cycle $W$, with compatible signed flip word $(1,2,1,-3,1,2,-3,2,-3)$, where a negative index is a color-decrementing flip.

| Vertex | Stack |
| --- | --- |
| $W_0$ | $1^0,2^0,3^0$ |
| $W_1$ | $1^1,2^0,3^0$ |
| $W_2$ | $2^1,1^2,3^0$ |
| $W_3$ | $2^2,1^2,3^0$ |
| $W_4$ | $3^{-1},1^1,2^1$ |
| $W_5$ | $3^0,1^1,2^1$ |
| $W_6$ | $1^2,3^1,2^1$ |
| $W_7$ | $2^0,3^0,1^1$ |
| $W_8$ | $3^1,2^1,1^1$ |

Start the layer cycle at $W_5$. Its first four moves are the last four of $W$, ending at $W_0$. The next move goes to $D=(2^1,1^1,3^0)$. Replace the first four moves by the five-edge path $W_5,W_4,W_3,W_2,W_1,W_0$. In the bottom-$2^1$ layer this replaces $W_6$ by $W_4$. The bottom-$1^1$ layer is temporarily skipped, and the bottom-$3^0$ layer now additionally contains $W_3,W_2,W_1$.

Replace the step $W_0D$ by $(r_3,r_1^{-1},r_1^{-1},r_3,r_2^{-1})$. It enters the skipped layer at $(3^1,2^1,1^1)$, stays there for two length-one moves, and leaves it from $(3^{-1},2^1,1^1)$ to $E=(1^2,2^2,3^0)$. The last step reaches $D$. The resulting layer cycle is simple. Only the layer with bottom $3^0$ is visited in two separate portions, namely $W_3,W_2,W_1,W_0$ and $E,D$. All six of these vertices are distinct for $m\ge3$. The three visited vertices in the layer with bottom $1^1$ are also distinct.

Complete the layers as follows.

- In the layer with bottom $3^0$, replace the two portions by the two disjoint paths proved above, taking $A=1,B=2$. This covers all vertices of that layer and preserves both endpoint pairs.
- In the layer with bottom $1^1$, replace the two-edge path by its complementary path in a two-pancake Hamilton cycle. Such a Hamilton cycle contains any path of two length-one moves in the same direction. For an incrementing path, rotate the word $(r_1^{m-1}r_2)^{2m}$ and relabel and shift the starting colors as needed. For a decrementing path, reverse this cycle. This leaves out precisely the middle vertex of the original two-edge path.
- In every other layer, the layer cycle uses a single internal edge. Replace it by the complementary path in a Hamilton cycle of that layer. The two-pancake Hamilton cycle uses edges of both lengths, and can be aligned to the chosen edge by relabeling and by adding a constant to each label's color independently. Reversing its orientation handles a decrementing edge.

The paths are disjoint inside each layer and preserve all the layer crossings and their connections. The expanded cycle therefore visits every vertex except one in the bottom-$1^1$ layer. It uses a length-three move since the steps between layers are retained.

## Lifting in the number of pancakes

For $n>3$, the cycle $(r_{n-1}r_n^{-1})^{mn}$ visits every layer in two vertices joined by $r_{n-1}$. The same rotation argument applies, since each pair sends the bottom pancake to the top with its color decremented. For a fixed $m\ge3$, Hamilton cycles in all dimensions also follow by induction using this layer cycle. Start from the length-$m$ cycle on one pancake and complete every internal edge with a complementary Hamilton path of its layer. The resulting Hamilton cycle uses full-length flips, so its copies can align with the internal edges at the next stage.

To lift the odd cycle instead, in one layer replace the internal edge by the complementary path of the inductively built cycle missing one vertex. This aligns because that cycle uses a full-length flip in its own dimension. Complete every other layer with a complementary Hamilton path. The omitted vertex is still the only one missed and the new cycle still uses a full-length flip. This proves the result for every $n\ge3$. Relabeling and shifting the color of each label independently acts transitively on vertices, so we may choose which vertex is omitted.

The recursively generated Hamilton cycles of colored pancake graphs were established by Cameron, Sawada, and Williams. The argument above uses a local path cover to obtain a cycle missing precisely one vertex. [A Hamilton Cycle in the $k$-Sided Pancake Network](https://arxiv.org/abs/2103.09256)

The three-sided case is already included in Blanco and Buehrle's pancyclicity theorem. Lai and Hung study broader fault sets for the generalized graphs under a two-pancake fault-tolerance hypothesis. The construction here directly gives a cycle after one vertex deletion in all the stated dimensions. [Blanco–Buehrle](https://arxiv.org/abs/2204.10494) · [Lai–Hung](https://people.dyu.edu.tw/paper/9314764_c.pdf)
