# A support formula for low-rank weighted aggregation

Let $W\ne0$ be $N$ by $N$ over a fixed field $F$, with rank $r$. As in the parity example, $C(W)$ is the minimum number of terms $AXB$ or $AX^\top B$ representing $X\mapsto\operatorname{Diag}(W\operatorname{diag}X)$ on all matrices. Allow rectangular weights as well, with input dimension the number of columns and output dimension the number of rows. Write $P(p,q)=C(J_{p,q})$ for the all-ones instance. All costs count exact summands, with no bit complexity assertion.

Call $(p,q)$ **admissible** if deleting any $p-1$ rows and $q-1$ columns leaves at least one nonzero entry, where $1\le p,q\le N$. This test uses only the support. Define

$$M(W)=\max_{(p,q)\text{ admissible}} P(p,q).$$

**Finite comparison, independent of the crossing preprint.**

$$\boxed{\frac{M(W)}{r^2}\ \le C(W)\le\big(1+2\lceil\log_2 N\rceil\big)r\,M(W).}$$

### Lower bound by disjoint bases

Multiplication of $W$ on either side by a weighted partial permutation (at most one nonzero per row and column) cannot increase cost. The operation simply selects, reorders, scales and zero-pads input or output diagonal coordinates. On full matrices this can be implemented by left and right multiplication, which preserves both allowed term types. For example, for a partial permutation $U$ and its zero-one support $D$, $\operatorname{diag}(UYD^\top)=U\operatorname{diag}(Y)$, and diagonal $Y$ remains diagonal.

Fix an admissible pair. Peel off a basis of the remaining rows of $W$ a total of $\lceil p/r\rceil-1$ times. Do the same independently on columns of the original matrix for $\lceil q/r\rceil-1$ steps. At most $p-1$ rows and $q-1$ columns have been removed. Pick a surviving nonzero entry $W_{ij}$. Each peeled row basis spans row $i$. Include one final basis from the remaining rows, and proceed likewise for column $j$.

From each row basis form $r$ copies of row $i$ using its expansion in that basis. Truncate to $p$ copies overall. The resulting $p$ by $N$ matrix $U$ of coefficients is a sum of $r$ weighted partial permutations. Indeed, number the row slots of each group and the basis vectors from $0$ to $r-1$, padding missing vectors with zeros. Assign coefficient $(a,b)$ in that group to layer $(a-b)\bmod r$. A layer has at most one entry in each row and column, since distinct groups use disjoint source bases. Independently obtain a $q$ by $N$ matrix $V$ from column bases. Thus

$$UWV^\top=W_{ij}J_{p,q},\qquad P(p,q)\le r^2 C(W).$$

This construction does not require a nonzero $p$ by $q$ submatrix.

### Upper bound by successive covers

Let $c(t)$ be the minimum number of nonzero columns left after deleting $t$ rows. Choose one optimal row set $R_t$ at each budget $t=1,2,4,\ldots$ capped at $N$. For $c(t)>0$, the pair $(t+1,c(t))$ is admissible. The initial set $R_1$ contributes at most $rP(1,c(0))\le rM(W)$ by expanding a weight matrix into rank-one terms and scaling the two sides of the all-ones instance.

At the next budget $u=\min(2t,N)$, take the rows of $R_u$ not used at any earlier budget. There are at most $2t$ such rows. They lie outside $R_t$, so their nonzeros occur in at most $c(t)$ columns. Split them in two groups of at most $t$ rows each. Each group costs at most $rP(t+1,c(t))$ by the same scaling argument and zero padding, or zero if $c(t)=0$. The final set covers all rows. Summation gives the stated bound, without assuming the optimal covers are nested.

### The Euclidean exponent

For $r=N^{o(1)}$, the [sharp common crossing exponent, Corollary 6.2](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) implies

$$\log_N C(W)=\max_{(p,q)\text{ admissible}}\sqrt{(\log_N p)^2+(\log_N q)^2}+o(1).$$

Indeed, grouping by orientation gives two flattening ranks whose minimum possible maximum lies between $P/2$ and $P$. For fixed positive $a,b$ the cited result gives exponent $\sqrt{a^2+b^2}$ for widths $2^{am+o(m)},2^{bm+o(m)}$. For dimensions $N^{a+o(1)},N^{b+o(1)}$ sandwich by that sequence at $m=\lfloor(1\pm\epsilon)\log_2 N\rfloor$ using monotonicity. At a zero exponent use $P(1,q)=q$ (each term is a rank-one functional on the input and trace has rank $q$), its transpose, and $P(p,q)\le pq$. The error is uniform on all pairs by subsequence compactness of $[0,1]^2$. The factors in the finite comparison contribute $o(1)$ on the logarithmic scale.

Thus **any two families of subpolynomial rank with identical supports have the same cost exponent up to $o(1)$**, even with arbitrary nonzero weights. This is a structural formula and does not assume an efficient algorithm for the cover problem.

### Two sparse families of the same density order

Take $N$ a fourth power. All weights below are sums of rectangle indicators. Use disjoint rectangles as specified so there is no cancellation in any characteristic.

| Support | Rank bound | Nonzeros | Exponent |
|---|---:|---:|---:|
| First $\sqrt N$ rows, plus first $\sqrt N$ columns on remaining rows | 2 | $\Theta(N^{3/2})$ | $\sqrt5/2$ |
| Leading $N^{3/4}$ square, plus first row to its right and first column below it | 3 | $\Theta(N^{3/2})$ | $3\sqrt2/4$ |

Both touch every row and column. Each displayed exponent follows by restricting to the most expensive rectangle and summing the costs of the three or fewer constituent rectangles. These examples illustrate why density and active dimensions alone are insufficient.

**Prior work and status.** [Restricted partition rank of products of diagonal tensors](https://hexagonmath.org/pdf/2611.01470v1#page=3) gives the square unweighted specialization. [Bipartite partial vertex covers](https://pmc.ncbi.nlm.nih.gov/articles/PMC7254907/) study separate budgets on the two sides. A targeted search found neither this weighted comparison nor the two-sided disjoint basis argument in these references. The novelty of the comparison remains unverified.
