# A bijection preserving the hit statistic on equivalent level rook boards

We address two questions in [Barrese, Loehr, Remmel and Sagan, §6.2](https://arxiv.org/pdf/1508.05944#page=22) about the statistic of Briggs extending Dworkin’s hit statistic.

**Theorem.** For every Ferrers board inside the rectangle with $n$ columns and $mn$ rows, the hit polynomial (6.1) of that work at $p=1$ is given by the statistic in (6.2). In particular all its coefficients are nonnegative, including for every nonsingleton board. For any two $m$-level rook equivalent Ferrers boards inside that rectangle there is an explicit bijection of full placements preserving both the number of hits and this statistic.

The bijection uses two orders for reading cells in a level. It never orders the sets of placements by their statistic. We give a further homogeneous two-variable version in §5. The positivity assertion above concerns the original hit numbers at $p=1$.

## 1. The statistics and the first column

Take integers $m\ge 1$ and $n\ge 0$. Rows are numbered from the bottom. A level consists of $m$ successive rows, starting with rows $1,\ldots,m$. A Ferrers board $B$ has weakly increasing column heights from left to right, all columns starting on the bottom row. Write $w_j$ for the cell count of its $j$th level **from the top** of the rectangle, including empty levels. Boards with at most one partially occupied column per level are called singleton.

An $m$-level placement uses distinct columns and distinct levels. Two boards are equivalent if their placement counts agree at every size. On placements $\pi$ in $B$ write $\operatorname{inv}_m(\pi)$ for the number of unoccupied cells in $B$ having no rook strictly above in their column and no rook strictly to their left in their level, as in [§3.1 of the same work](https://arxiv.org/pdf/1508.05944#page=10). Put

$$
r_i(B;q)=\sum_{|\pi|=i}q^{\operatorname{inv}_m(\pi)}.
$$

A full placement $P$ uses all $n$ columns and levels of the rectangle, allowing cells outside $B$. Its hits are the rooks inside $B$. To record the statistic $\xi_B(P)$, process the columns from left to right, removing each occupied level from subsequent columns. Count available cells in the current column as follows.

* For a hit, count only cells of $B$ strictly above the rook.
* For a miss, count all available cells above the rook and also **all** available cells of $B$ in its column.

This exactly counts the uncanceled cells of [formula (6.2) and the rules following it](https://arxiv.org/pdf/1508.05944#page=22). In particular, with $b$ the first column height, a first rook in row $r$ contributes

$$
d(r)=
\begin{cases}
 b-r,&1\le r\le b,\\
 b+mn-r,&b<r\le mn .
\end{cases}
\tag{1}
$$

All further contributions are given by the same statistic on $B^r$, the board with the first column and the whole level of row $r$ deleted. The remaining rows close up in order. Thus $B^r$ is Ferrers inside the smaller rectangle.

## 2. A decomposition using extra columns

For $s\ge0$ let $\mathcal A_B(s)$ be the set of placements with one rook in each of the $n$ levels of $B$ augmented by $s$ full columns on its right. Again the columns of the rooks must be distinct. Use the following digits for such placements. Visit the levels from the top down, removing each used column from all lower levels. Scan the available cells of the current level from left to right by columns, and from top to bottom within each column. Record the zero-based position of its rook, called the left digit. The weight is the sum of the digits.

There is also a right digit system, scanning columns from right to left and still scanning each column from top to bottom. In either system the digits independently have ranges

$$
0\le d_j<ms+w_j-m(j-1),\qquad 1\le j\le n .
\tag{2}
$$

Indeed any column used in a higher level is full at this level. If any upper bound is nonpositive the placement set is empty, as is the set of digit tuples. Otherwise one reads any digit tuple uniquely in either system. Changing systems while keeping the digits fixed will generally move the rooks. This change is reversible and preserves the digit sum. We use the left system by default. The same observations apply when there are fewer than $n$ original columns.

For $n>0$ and with negative arguments interpreted as empty sets, we construct the following disjoint decomposition by a weight-preserving bijection. The notation $[a]+\mathcal S$ here means shifting the weights of a set by $a$.

$$
\mathcal A_B(s)\ \longleftrightarrow
([mn]+\mathcal A_B(s-1))
\ \sqcup
\bigsqcup_{r=1}^{b} ([b-r]+\mathcal A_{B^r}(s))
\ \sqcup
\bigsqcup_{r=b+1}^{mn} ([b+mn-r]+\mathcal A_{B^r}(s-1)).
\tag{3}
$$

First separate the placements using the first column. If it bears a rook at row $r$, delete that column and level. The total loss of left digits is $b-r$. Every cell of the first column in a higher level preceded its rook in the scan, the rook level contributes just the cells above row $r$ in that column, and the lower levels had the column unavailable. The remaining placement is unrestricted in $\mathcal A_{B^r}(s)$, since reinserting the rook uses a fresh column. These are the middle summands of (3).

If the first column is unused, delete it at cost $b$ in left digits. Necessarily $s\ge1$. Change the remaining placement to the right system keeping its digits. Examine the rightmost extra column.

* If it holds a rook in row $r$, erase that column and its rook level. The loss of right digits is $mn-r$, since the column was full and came first in the right scan. Convert the remaining placement to the left system keeping its digits. It belongs to $\mathcal A_{B^r}(s-1)$. For $r>b$ this gives exactly the last group of (3). For $r\le b$, reinsert the level and the original first column with a rook in row $r$. This restores $b-r$ in left digits, leaving a net loss of $mn$. These outputs are exactly the placements in $\mathcal A_B(s-1)$ using the first column.
* If unused, erase the rightmost extra column at cost $mn$ in right digits. Convert back to left digits and restore the unused original first column, gaining $b$. These outputs are exactly the placements in $\mathcal A_B(s-1)$ avoiding the first column, again with net loss $mn$.

In each case the output specifies the branch, including the row when required, so all steps can be reversed. The distinction between a change of digit system and merely reading the same rooks backwards is essential for (3).

Iterate (3). A step staying on the same board of size $j$ spends one extra column and adds $mj$ to the weight. A step recording a rook spends one extra column for a miss and none for a hit. It adds exactly (1) at the current size. When the size is zero there is just the empty placement, even if extra columns remain. Thus we have a weight-preserving bijection

$$
\mathcal A_B(s)\ \longleftrightarrow
\left\{(P,u_0,\ldots,u_n):
P\text{ full},\quad u_j\ge0,\quad
n-\#\operatorname{hits}_B(P)+\sum_{j=0}^{n}u_j=s\right\}
\tag{4}
$$

with weight $\xi_B(P)+m\sum_{j=0}^n j u_j$. Here the $u_j$ are integers. For $j>0$ they record the number of steps staying at size $j$ before recording a rook, and $u_0$ is the unused remainder. In reverse, these numbers and the successive rook rows in the shrinking rectangles specify every summand of (3).

## 3. Passing between equivalent boards

Equivalent boards $B,C$ have equal multisets

$$
\{w_j-m(j-1):1\le j\le n\}
$$

with their respective level sizes. This is the level factorization of [Barrese et al., Theorem 26](https://arxiv.org/pdf/1508.05944#page=20). Indeed for $s\ge n$ the count in (2) is the product of the upper bounds. It is also the sum over sizes $i$ of the ordinary placement count in $B$ times the number of ways to fill the other $n-i$ levels with distinct extra columns and a row choice in each. That multiplier is $\prod_{a=0}^{n-i-1}m(s-a)$. Equality for all $s\ge n$ identifies the linear factors of the product with multiplicities.

Match equal multiset entries in order of occurrence. Permuting the left digits accordingly and using (4) in both directions gives for each $s$ a weight-preserving bijection between the two decorated sets on the right of (4).

We now remove the decorations by finite cancellation, using the alternating paths of the [Garsia–Milne principle](https://arxiv.org/pdf/1508.05944#page=13). Induct on $s=0,\ldots,n$ to match placements with exactly $s$ misses. At stage $s$, the undecorated objects with $u_j=0$ for all $j$ have exactly $s$ misses. All other objects have fewer misses, and are already matched by the earlier bijections carrying the decoration unchanged. Call this latter matching $g$ and the decorated bijection from the digit permutation $f$.

Starting at an undecorated placement on $B$, use $f$ to reach the $C$ side. If the result is decorated, use $g^{-1}$ and then $f$ again, continuing to the first undecorated result. These alternating paths terminate and pair the undecorated objects bijectively. Indeed in the finite bipartite multigraph of the two matchings the decorated vertices have degree two, the others degree one. Each path from an endpoint begins and ends with an $f$ edge, so its endpoints lie on opposite sides. All edges preserve weight. This gives the requested bijection on actual placements, preserving $\xi$ and the hit number simultaneously.

## 4. Identification with the hit polynomial

Write $[a]_q=1+q+\cdots+q^{a-1}$ for $a>0$, with $[0]_q=0$. Put $Q=q^m$, $D_j=\prod_{a=1}^j[ma]_q$ and let $A_B(s)$ be the weight enumerator of $\mathcal A_B(s)$ with weight variable $q$. By (4),

$$
\sum_{s\ge0} A_B(s) z^s
=\frac{\sum_P q^{\xi_B(P)}z^{n-\#\operatorname{hits}_B(P)}}
{\prod_{j=0}^n(1-Q^j z)}.
\tag{5}
$$

Alternatively, fix the $i$ rooks lying inside $B$. In the left digits the contribution from cells of $B$ is exactly their $m$-inversion number. Indeed cells already blocked by higher rooks are excluded. In a level with a rook in $B$, the digit counts available cells to its left and above it in its own column. In a level filled from the extra columns it counts all remaining cells of $B$. The extra-column part of the digits gives independent choices of ranges $m s,m(s-1),\ldots,m(s-(n-i)+1)$ at the $n-i$ levels requiring them when $s\ge n-i$. It follows that

$$
A_B(s)=\sum_{i=0}^n r_i(B;q) D_{n-i}
G(s,n-i),
$$

where $G(s,j)$ is the Gaussian binomial with parameter $Q$, zero for $s<j$. This uses $[ma]_q=[m]_q[a]_Q$. The Gaussian recurrence $G(s,j)=G(s-1,j-1)+Q^jG(s-1,j)$ gives

$$
\sum_{s\ge0}G(s,j) z^s
=\frac{z^j}{\prod_{a=0}^j(1-Q^a z)}
$$

by induction starting at $j=0$. Substituting in (5), clearing the denominator and reversing polynomials by $z=1/x$ and multiplication by $x^n$ yields

$$
\sum_P q^{\xi_B(P)}x^{\#\operatorname{hits}_B(P)}
=\sum_{i=0}^n r_i(B;q)D_{n-i}
\prod_{\ell=n-i+1}^n (x-q^{m\ell}).
\tag{6}
$$

The right side is precisely [equation (6.1) at $p=1$](https://arxiv.org/pdf/1508.05944#page=21). This proves the claimed interpretation on all boards of the indicated shape.

## 5. A complementary cell statistic

A related [question in §6.2](https://arxiv.org/pdf/1508.05944#page=21) asks for an alternative $p$-weight preserved by rook bijections with a factorization. Here is a homogeneous choice. It is determined by the $q$-weight at fixed board and rook count and gives no independent refinement there.

For a placement $\pi$ of $i$ rooks in $B$, remove columns of higher rooks as in the left scan. For each occupied level count all available cells after the rook in that level’s scan of $B$. Add $m$ for each pair consisting of an occupied level and a lower unoccupied level. Call this total $c(\pi)$. Then

$$
c(\pi)+\operatorname{inv}_m(\pi)=|B|-i-m\binom i2 .
$$

Indeed every occupied level loses one rook cell. Each occupied level also removes $m$ cells in every lower level, but these are credited back for lower unoccupied levels. Hence any inversion-preserving size-preserving bijection between equivalent boards preserves $c$, since the board areas are the one-rook counts. Such bijections are given in [Barrese et al., Theorem 16 and its proof](https://arxiv.org/pdf/1508.05944#page=13).

Set $R_i=\sum_{|\pi|=i}p^{c(\pi)}q^{\operatorname{inv}_m(\pi)}$ and $[a]_{p,q}=\sum_{h=0}^{a-1}p^{a-1-h}q^h$ for positive integers $a$. For $s\ge n$ we have

$$
\prod_{j=1}^n [ms+w_j-m(j-1)]_{p,q}
=\sum_{i=0}^n p^{mi(s-n+i)}R_i
\prod_{a=0}^{n-i-1}[m(s-a)]_{p,q}.
$$

In each augmented level weight available cells before the rook by $q$ and those after it by $p$. This gives the product. On fixing the internal rooks, the extra-column levels give the last product on the right. Each internal rook has $m(s-n+i)$ extra cells after it in columns never occupied, and $m$ more per extra-column rook at a lower level. This accounts for both the power in front of $R_i$ and the pair term of $c$. This factorization concerns the alternative weight only. It leaves the original two-variable positivity classification open.
