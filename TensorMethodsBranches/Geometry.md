# Exact diagonal graph aggregation with matrix products

Can a graph have adjacency rank logarithmic in its size and still require superlinearly many two-sided matrix operations for exact aggregation? Yes, subject to the published crossing exponent. The restriction on operations is essential.

For a field $F$ and an $N$ by $N$ weight matrix $W$, consider the linear map

$$L_W(X)=\operatorname{Diag}(W\operatorname{diag}X).$$

Here $\operatorname{diag}$ extracts the diagonal, and $\operatorname{Diag}$ places a vector on a diagonal. The input $X$ is arbitrary. Count the minimum number $C_F(W)$ of summands $AXB$ or $AX^\top B$, with constant matrices, needed to realize this map on **all** inputs. This is a constrained representation problem. Direct access to diagonal extraction and injection would change the problem.

## Transfer by relabelling and diagonal scaling

Write $J$ for the all-ones matrix and $P_F(N)$ for Naslund's crossing partition rank. Then

$$C_F(J)=P_F(N),\qquad C_F(W)\leq \operatorname{rank}_F(W)P_F(N).$$

Indeed, the coefficient of $X_{k\ell}$ in output $(i,j)$ is $[i=j][k=\ell]W_{ik}$. For $J$ this is precisely the crossing tensor, with the two allowed pairings $(ik)(j\ell)$ and $(i\ell)(jk)$ from the two types of summand. For $W=uv^\top$, multiply the input on the left by $\operatorname{Diag}(v)$ and the output on the left by $\operatorname{Diag}(u)$ in a representation for $J$. Both operations preserve the summand types, even when transposing. Expand a general $W$ into rank-one matrices.

Any permutation of rows or columns of $W$ preserves $C_F$, by conjugating the output or input by permutation matrices. More generally, if a sum of $s$ independently row- and column-permuted copies of $W$, each with arbitrary row and column scalings, equals $J$, then

$$C_F(W)\geq P_F(N)/s.$$

This follows by implementing the sum with $s$ copies. It allows cancellations over the coefficient field.

## A dense graph with no large complete square

Let $N=2^{m+1}$ and take vertices on both sides indexed by $(x,b)$ in $\mathbb F_2^m\times\mathbb F_2$. Define the zero-one adjacency mask

$$W_{(x,b),(y,c)}=(x\cdot y+b+c)\bmod 2.$$

Interpret the resulting bits in $F$. Every row and column has $N/2$ ones. Flipping $b$ complements the entire mask, so $s=2$ over **every** field. In characteristic two its rank is at most $m+2$, by expanding the dot product and two offsets. Therefore

$$\tfrac12 P_F(N)\leq C_F(W)\leq (m+2)P_F(N)\qquad(\operatorname{char}F=2).$$

Using the [Euclidean tensor geometry crossing theorem](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) in the form of [Corollary 2 on restricted partition rank](https://hexagonmath.org/pdf/2611.01470v1#page=3), this gives $C_F(W)=N^{\sqrt 2+o(1)}$ in characteristic two. The finite inequalities above are independent of that preprint.

Why does studying a complete subgraph miss this bound? In any nonempty all-ones rectangle $R\times S$, no two rows share $x$ and no two columns share $y$, since those duplicates would be complements. Taking the sum modulo two of the four corners shows $(x-x')\cdot(y-y')=0$. Thus the row and column difference spans are orthogonal and their dimensions sum to at most $m$. Consequently $|R||S|\leq 2^m=N/2$. Restricting just to a complete rectangle can supply at most $N/2$ individual nonzero coefficient entries. The permutation argument recovers the full crossing exponent despite that limitation.

**Scope and priority.** This transfers the known full crossing exponent to a weighted graph family through an exact two-copy reduction. The [formal description of the crossing problem](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/Arxiv/%C2%AB1701.04475%C2%BB/CrossingPartitionRank/) and the restricted partition rank paper concern the unmasked problem. A targeted search for weighted crossings, partial transposition and trace maps found no matching statement for this mask. Priority remains open. No general graph-processing time bound follows.
