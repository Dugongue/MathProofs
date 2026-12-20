# Recovering both ends of a central edge from a pooled product

This is a sufficient theorem for Stanley's tree chromatic symmetric function conjecture. The key is to identify the branches at two sites **before deciding which site they belong to**. The shorter side need not expose enough coefficients to identify its own branches. The unrestricted conjecture remains open here.

## Statement

For each edge of a finite tree take the smaller of the two orders after deleting it. Suppose the maximum $b$ occurs just once, on an edge with side orders $a\ge b$. Cut it and root each side at the corresponding endpoint, giving rooted trees $A,B$ of orders $a,b$. Pool all child branches at the two roots. For each occurring branch order $s$, let $m_s$ count the branches and $h_s$ count the distinct rooted types of that order in the pool.

**Theorem.** Put $D=b-1$. The ordinary chromatic symmetric function distinguishes the tree from all other trees if for each $s\ge2$ occurring in the pool at least one of the following holds, independently at each size. Write $m=m_s$ and $h=h_s$.

$$
D\ge (m+1)s,\qquad (m=1\ \text{and}\ D\ge 2s-1\ \text{and}\ a>b),\qquad
D\ge 2h(2s-1).
$$

In particular, if the branch orders above one are all distinct in the pool, it suffices that every such order be at most $b/2$ for $a>b$, or strictly below $b/2$ for $a=b$. Balanced edges are allowed.

For example, take $c\ge 8$. Give one endpoint branches of orders $c,c-1,1$ and the other branches of orders $c-2,c-3,4$. All six shapes and their roots are arbitrary. The two sides have orders $2c+1,2c$, and every other smaller side has order at most $c$. The theorem applies with $D=2c-1$. The smaller endpoint alone exposes only weights through $c-1$ in the two-component extraction below. For a balanced example change the second list to $c-2,c-3,5$ with $c\ge9$. Both sides then have order $2c+1$.

## What the data determine

Write $U$ for the spanning forest generating polynomial of a tree, summing over all edge subsets and using one variable $x_i$ per component of order $i$. By inclusion-exclusion on edges forced monochromatic, the chromatic symmetric function replaces the variables by power sums and gives each forest with $r$ components sign $(-1)^{n-r}$ for a tree of order $n$. The power sums indexed by partitions form a basis over the rationals, so $U$ is known. Two-component terms count edge splits, determining $a,b$ and identifying the unique maximal split in any rival.

Let $c$ be the largest other smaller side, or zero if none. Every edge inside either side has its part toward the central edge of order at least $b+1$. Thus its part away from that edge has order at most $c<b$. In particular $c$ is the maximum pooled branch size if the pool is nonempty. If $c=0$ the tree is a single edge.

For a rooted tree $X$ let $R_X$ count the same forests omitting the variable of the root component. Give $x_i$ weight $i$ and denote weight layers by brackets. For $X$ of order $u$ one has

$$
U_X=\sum_{j=0}^{u-1}x_{u-j}[R_X]_j,\qquad
R_X=\prod_{Y}(R_Y+U_Y),
$$

where $Y$ runs over child branches at the root. The second identity keeps or cuts each attachment. All $R_X$ have constant term one. The factor for a branch $Y$ of order $s$ is $x_s+V_Y$, monic linear in $x_s$, with $V_Y$ involving smaller variables only, of weight at most $s$ and constant term one. Its layers below $s$ give $R_Y$. Such factors are irreducible, so unique factorization and induction recover a rooted tree from $R_X$. In particular different types of size $s$ have $V_Y$ differing in some layer of weight at most $s-1$.

Put $P=R_A R_B$. In a forest keeping the central edge the only component possibly larger than $b$ is the merged root component. In a forest cutting the edge no component exceeds $a$. Accordingly the terms in $U$ with a variable of index greater than $a$ give $P$ through weight $b-1$ by removing that variable.

Every component larger than $c$ contains at least one endpoint. Over the field of rational functions in $x_1,\ldots,x_c$, the degree-two part in variables of index greater than $c$ is

$$
H_A H_B,\qquad H_X=\sum_{j=0}^{u-c-1}x_{u-j}[R_X]_j.
$$

Indeed two such components require cutting the central edge and keeping a large root component on each side. Factorization recovers the two linear forms, normalized to coefficient one on the highest variable. This gives $R_A$ through $a-c-1$ and $R_B$ through $b-c-1$, up to exchange for equal orders.

## Recovering pooled factors

We prove a product lemma for a visible maximum order $s\ge2$. Suppose a product of branch factors has $m$ of order $s$, with $h$ distinct types at that order and all other factors smaller. A truncation through weight $D\ge s$ reveals the maximum variable and the number $m$ by the coefficient of the single monomial $x_s$. The same applies in any rival having all orders at most $D$. We show any bound in the theorem identifies the order-$s$ factors. Write the product as

$$
L\prod_{i=1}^m(x_s+V_i),
$$

where $L$ is independent of $x_s$ and has constant term one.

For $D\ge(m+1)s$ or for $m=1$ with $D\ge2s-1$, let $e_j$ be the elementary symmetric polynomial of degree $j$ in the $V_i$. Start with $e_0=1$. If $e_j$ is known exactly for $j<m$, the coefficient of $x_s^{m-j}$ gives $Le_j$ through weight at least $(j+1)s-1$. Division by $e_j$, whose constant term is $\binom mj$, determines $L$ to that weight. For $D\ge(m+1)s$ the division reaches $(j+1)s$ and the coefficient of $x_s^{m-j-1}$ gives $e_{j+1}$ through its entire weight range by division by $L$. This completes induction and the resulting monic polynomial gives all factors. For $m=1$ the original bound $D\ge2s-1$ suffices since $V_1$ through weight $s-1$ is the full $R_Y$ and already identifies the branch.

For the bound involving $h$, the formal logarithm at constant term one gives

$$
(-1)^{j-1}j[x_s^j]\log P=\sum_{i=1}^m V_i^{-j}
$$

for $j\ge1$, writing $P$ here for the product under consideration. These sums agree with any competing factorization through weight $D-js$. Moment zero is the known count. Thus through order $2h$ all moments agree through weight $2h(s-1)$. Write $W_1,\ldots,W_h$ for the distinct original values and let $Q(t)=\prod_i(1-W_i t)$ over those values. Sum $Q(1/V)^2$ over factors on each side. Through the stated weight the sums agree since multiplication by series of nonnegative weight respects truncation. On the original side the sum is zero. A competing value $V$ outside the list gives

$$
Q(1/V)=V^{-h}\prod_i(V-W_i),
$$

whose first nonzero weight is at most $h(s-1)$ since first weights add in a polynomial domain. The first surviving layer of the sum of squares cannot vanish over the reals. Hence every competing value occurs on the original list. Repeating with one linear factor omitted isolates the corresponding multiplicity, since its square is visible through weight $2(h-1)(s-1)$. This proves the lemma without any assumption on the rival's number of distinct types.

Apply the lemma to the pooled product through weight $b-1$. All orders are at most $c\le b-1$. After identifying each size, cancel those factors by formal series division, preserving the truncation. Descend to size one, where the only possible branch is a vertex and the factor is $1+x_1$. Thus both trees have exactly the same pool.

## Assigning the factors to the two ends

Match the larger ends of two rival trees using the recovered forms $H_A$ and $H_B$, breaking ties by matching equal forms. Cancel the common branches of the two larger ends. The two residual multisets have equal total order $t$ and consist precisely of branches exchanged between the ends. Their products agree through weight $E=a-c-1$ by division in the known larger-end series. If $t\le E$, these are the full products and unique factorization finishes.

If a branch of order $c$ is common to the two larger ends then $t\le a-1-c$. If one is common to the two smaller ends then $t\le b-1-c$. Hence in the remaining case every order-$c$ branch must change sides. For $c=1$ both ends are stars of prescribed orders and there is nothing to prove. Otherwise the bounds at $c$ give $E\ge c$. Indeed $a\ge 2c+1$ even in the exceptional single-branch case because there $a>b$. The coefficient of $x_c$ in each residual product now gives the same count $r$ on both sides. Thus $m_c=2r$ and $r\ge1$.

If the first bound applies at $c$, then

$$
E\ge D-c\ge 2rc\ge (r+1)c.
$$

The product lemma at order $c$ therefore identifies the residual order-$c$ branches, contradicting the cancellation of every common type. If the sparse bound applies, the two residual lists of order-$c$ types are disjoint, so one contains at most $h_c/2$ distinct types. Calling that number $h'$, we have

$$
E\ge 2h_c(2c-1)-c\ge 2h'(2c-1).
$$

Apply the product lemma with that list as the original. Again there must be common branches, a contradiction. The exceptional single-branch case is impossible because $m_c$ is even. This proves the assignment and completes the theorem.

## Connection with earlier methods

The [centroid-layer notes](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/) discuss extracting rooted information by large components. The [repeated-branch argument](../AtlasTensorReturns/Stanley.md) uses inverse moments, and [the central subtree argument](../AtlasCrossProducts/Branches.md) factors the layer with the maximum number of large components. Here the one-component layer first supplies a joint branch product. The two-component layer then resolves how to distribute its factors. Neither end needs to pass the earlier separate piece tests.