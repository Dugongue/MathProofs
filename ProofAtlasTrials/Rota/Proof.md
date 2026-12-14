# Rota arrangements with hyperplane excess up to five sixteenths of the rank

**Theorem (partial result for Rota's basis conjecture).** Let $B_1,\dots,B_n$ be disjoint bases of a rank-$n$ matroid. Restrict to their union. If every hyperplane in the restriction has size at most $n-1+\frac{5}{16}n$, then for all sufficiently large $n$ a deterministic polynomial-time independence-oracle algorithm arranges the bases as rows so that every column is a basis.

This improves the sufficient constant $1/4$ of *Rota arrangements with bounded hyperplane excess and forbidden positions* for an empty array with no forbidden positions. We give a self-contained proof. Each switching estimate uses the actual number of blocked columns of an individual occurrence. A second count charges earlier blockages against the nullity available for future blockages.

Put $b=5/16$, $L=29/50$, $h=1-L=21/50$. Every proper flat has nullity at most $bn$. Indeed, extend a basis of the flat to size $n-1$ and close it. Each added basis element was outside the flat.

## 1. Process

Fill rows successively by legal perfect matchings. An unplaced occurrence is blocked in column $j$ if it belongs to the closure of its current independent set $S_j$. Stop before a row if any unplaced occurrence has at least $Ln$ blockages. Thus every stopped column has size at most $n-1$.

Before placing row $t$, let $a_{tj}$ count its occurrences blocked in column $j$, and let $H_x$ count columns blocking each unplaced occurrence $x$. Freeze $H_x$ just before placing its own row. Allow every unblocked edge between columns and the current row. We have $a_{tj}\le bn$ by nullity and $H_x<Ln$ before stopping. Any nonempty set of at most $n-bn$ columns has enough neighbors by any one column. A larger set meets every occurrence's neighbors since $b+L<1$. Thus Hall's condition holds. Each legal matched edge $(j,x)$ can be removed by at least
$$
 d_{tjx}=n-1-a_{tj}-H_x\ge (h-b)n-1
$$
legal transpositions, by excluding the two sets of forbidden partners.

For a strictly later occurrence $y$ unblocked at $j$, let $D_{tj}(y)$ consist of legal neighbors of $j$ in $\operatorname{cl}(S_j\cup\{y\})$. Otherwise use the empty set. By exchange these are exactly the choices newly blocking $y$. On any history through completed rows put
$$
 D_j(y)=\bigcup_t D_{tj}(y),\qquad
 P_j(y)=\sum_t\sum_{x\in D_{tj}(y)}1/d_{tjx}.
$$
If $B=|D_j(y)|>0$, then
$$
 B+\max_{s:D_{sj}(y)\ne\varnothing} a_{sj}\le bn. \tag{1}
$$
Indeed, just before the last contributing row, the flat spanned by $S_j\cup\{y\}$ has an independent spanning set of size at most $n-1$. It contains every dangerous occurrence outside that set, since earlier ones were avoided or $y$ would already be blocked. It also contains the $a_{sj}$ closed occurrences of any contributing row, which were never used in that column and are disjoint from all dangerous occurrences by row labels and same-row disjointness. Nullity proves (1). In particular $P_j(y)=O(1)$.

## 2. Deterministic simultaneous control

Choose matchings so at every prefix and uniformly in $y$,
$$
 H_y\le\sum_j P_j(y)+o(n). \tag{2}
$$
Here is the algorithm. In a single row suppress $t$. Set $N=n^2$, $e=1/\lceil n^{1/4}\rceil$, $c=1+e$, $\beta=1-6e$, taking $n$ large enough that $e<1/20$. For each legal edge $f=(j,x)$ let $z_f(s)=e(1-\beta d_f/N)^s$. Write $E_y$ for this row's dangerous edges for $y$. Put
$$
 U_y(s)=N^{-1}\sum_{f\in E_y}z_f(s),\qquad
 F_y(s,M)=\prod_{f\in M\cap E_y}(1+z_f(s)),\qquad
 K_y(s)=\prod_{u=0}^{s-1}(1-cU_y(u)).
$$
Propose each unordered column pair with probability $1/N$, otherwise stay. Reject illegal swaps. Let $M'$ be the result from a legal matching $M$. Each absent edge can enter via at most one pair. Every matched edge leaves via at least $d_f$ pairs. If $A,B$ are sums of $z_f(s)$ on inserted and removed dangerous edges, each is at most $2e$. With at most two new factors the ratio $F_y(s,M')/F_y(s,M)$ is bounded by $(1+cA)/(1+B)\le1+cA-(1-2e)B$. Thus for $T=N^{-1}\sum_{f\in M\cap E_y}d_f z_f(s)$,
$$
 (1-cU_y(s))\mathbb E[F_y(s,M')]/F_y(s,M)
 \le 1-\beta T\le F_y(s+1,M)/F_y(s,M).
$$
The first step uses $U_y(s)\le e$ and $(1-2e)(1-ce)\ge\beta$. The second multiplies factors $1-\beta d_f z_f(s)/(N(1+z_f(s)))$.

Start the whole procedure with weights $W_y=1$. Within each row start with any legal matching. For $s=N-1,\dots,0$ choose a legal swap or no change minimizing
$$
 \sum_y W_y\frac{K_y(N)}{K_y(s)}F_y(s,M').
$$
The expectation estimate bounds this by the previous expression at $s+1,M$. At the end of the row replace each weight by $W_y K_y(N)c^{|M\cap E_y|}$ using the final matching. Since $F_y(N,M)\le\exp(ne\exp(-\beta((h-b)n-1)))$, telescoping bounds total weight at every prefix by $n^2\exp(o(1))$. Geometric summation gives
$$
 -\log K_y(N)\le\frac{ce}{(1-ce)\beta}\sum_{f\in E_y}1/d_f.
$$
The powers of $c$ count exactly $H_y$. Taking logarithms and dividing by $\log c$ proves (2) since $\sum_j P_j(y)=O(n)$ and $\log n/e=o(n)$.

All choices use only independence tests, augmenting paths and polynomially many rational operations on polynomial-bit numbers. The $z_f$ have exponents at most $n^2$, and the products defining weights and objectives involve polynomially many factors with no iterated powering of the weights.

## 3. Sharing a proper flat

Suppose the algorithm stops with witness $y$ having $H_y\ge Ln$. Let $A_j$ consist of processed occurrences blocked at $j$ immediately before their own row. Put $D_j=D_j(y)$. These sets are disjoint. When $y$ remains unblocked at $j$, use two separate sets $A_j,D_j$. When blocked, use their union as a single set.

Order each resulting set by row, breaking ties arbitrarily. For processed $x$ in such a set let $r_j(x)$ count elements after it in that set. Otherwise set $r_j(x)=0$. We claim
$$
 hnP_j(x)\le bn-r_j(x)+O(1). \tag{3}
$$

Let $C=|D_j(x)|$ and let $a$ be the largest $a_{sj}$ over its contributing rows, or zero if none. All occurrences counted by $C$ or by this one $a$ have strictly earlier rows than $x$, so the $r_j(x)$ later occurrences are disjoint from them. We show $C+a+r_j(x)\le bn+2$.

* For the separate set $A_j$, use the closure of the stopped column. All of $A_j$ are in it and unused there. It contains $x$, hence all its dangerous predecessors. Only the occurrence selected when $x$ became blocked could have been used there among them. The $a$ closed occurrences were never used.
* For the separate set $D_j$, use the flat from (1) for $y$. It contains $x$ and every column element preceding its row, hence all dangerous predecessors of $x$ and the $a$ closed occurrences. None were used in that column since $x$ was unblocked before its row. The independent spanning set also includes $y$, in a later unprocessed row.
* For the union, use the closure of the stopped column. It contains all of $D_j$ since it contains $y$. At most one element of $D_j$ was selected there. It contains $x$, hence all its dangerous predecessors and the $a$ closed occurrences. At most one such predecessor was selected. This accounts for both possible exceptions.

In each case nullity proves the count. Since $P_j(x)\le C/(hn-1-a)$ and $C+a\le bn<hn-1$ by (1) for large $n$, we get $(hn-1)P_j(x)\le C+a$. This proves (3), including occurrences outside the sets by (1).

## 4. A quadratic inequality

For $s\in[19/64,L)$ take processed occurrences with $t_x=H_x/n\ge s$, forming a set $T_s$. Write $k_x=|\{j:x\in D_j\}|$ and put
$$
 R_s=|T_s|/n,\qquad X_s=\sum_{x\in T_s}t_x/n,\qquad
 Y_s=\sum_{x\in T_s} k_x/n^2.
$$
Since $A_j$ consists of unused elements of the stopped column's closure, $|A_j|\le bn$. Thus $X_s\le b$ and $R_s=O(1)$.

Intersect all ordered sets in Section 3 with $T_s$. Their total size is $n^2(X_s+Y_s)$ since the $A_j$ count actual blockages. There are at most $(2-L)n$ sets. A set of size $m$ after intersection contributes at least $\binom m2$ to the sum of the $r_j(x)$ over its retained occurrences. Summing (3) and (2) over $T_s$ and applying Cauchy–Schwarz to these sizes gives
$$
 bR_s-hX_s\ge \frac{(X_s+Y_s)^2}{2(2-L)}-o(1). \tag{4}
$$
The scale before division is $n^3$. The linear terms from the binomial coefficients and the bounded errors in (3) total $O(n^2)$.

## 5. Charging individual edge costs

Put $C=4/9$, $a_0=1-b/C=19/64$. For $0\le t\le L$ define
$$
 g(t)=\max\left(0,\max_{0<z\le b}
 \left\{\frac{1}{1-t-b+z}-\frac{C}{z}\right\}\right).
$$
The maximum inside occurs at $z=\min(b,2(1-t-b))$. Indeed the sign of the derivative in $z$ is the sign of $\sqrt C(1-t-b+z)-z$. Thus $g$ vanishes up to $a_0$, then equals $1/(1-t)-C/b$ up to $t=1-3b/2$, then equals $1/(9(1-t-b))$. It is strictly increasing above $a_0$.

For an edge contributing to $P_j(y)$ put $v=a_{tj}/n$ and $z=|D_j|/n>0$. By (1), $v\le b-z$. Hence
$$
 \frac n{d_{tjx}}\le \frac1{1-t_x-b+z}+O(1/n)
 \le C/z+g(t_x)+O(1/n).
$$
All denominator errors are uniform since $h>b$. In a nonempty column the $zn$ contributions of $C/z$ cost precisely $C$ in $P_j(y)$. An empty dangerous set costs zero. Thus (2) implies
$$
 L\le C+\frac1{n^2}\sum_x k_x g(t_x)+o(1). \tag{5}
$$
The sum uses only processed occurrences.

Set $s_i=a_0+(L-a_0)i/100$ for $0\le i\le100$. Take $U_0=W_0=0$ and for $1\le i\le100$ set
$$
 U_i=g(s_i),\qquad W_i=U_i/(b/s_{i-1}-h),\qquad
 u_i=U_i-U_{i-1},\quad w_i=W_i-W_{i-1}.
$$
Both increments are positive. In (4) with $s=s_{i-1}$ complete the square to get
$$
 u_i Y_s\le w_i bR_s-(hw_i+u_i)X_s+
 \frac{(2-L)u_i^2}{2w_i}+o(1).
$$
Sum over $i$. On the left every occurrence with $s_{i-1}\le t_x<s_i$ receives cumulative coefficient $U_i$ on $k_x/n^2$, at least $g(t_x)$. On the right its total contribution to the first two terms is
$$
 \frac1n\left(b W_i-(hW_i+U_i)t_x\right)\le0.
$$
Occurrences below $a_0$ contribute zero and every processed occurrence satisfies $t_x<L$. The remaining constant obeys
$$
 \sum_{i=1}^{100}\frac{(2-L)u_i^2}{2w_i}<0.135.
$$
The accompanying [exact rational check](Check.py) verifies this finite inequality directly from the displayed definitions. Thus (5) would imply $0.58\le 4/9+0.135+o(1)$, impossible for sufficiently large $n$. All rows can be placed, proving the theorem.

## Scope and comparison

For an example separating the numerical hypotheses, take $\lfloor 0.30n\rfloor$ disjoint rank-two triangles in direct sum with enough coloops to reach rank $n$, then adjoin free elements at rank $n$ up to ground size $n^2$. Every proper flat has nullity at most the number of triangles since a free extension adds no point to any old proper flat. Deleting one old coloop from the old ground set realizes this nullity in a hyperplane. Distribute one point per triangle to the first row, the other two to the second row and distribute the coloops within capacity. Fill the rows with the free elements.

For context see Montgomery and Sauermann on [asymptotically tight packing and covering](https://arxiv.org/abs/2508.05601), work on [large girth](https://arxiv.org/abs/1908.01216), [dimension equal to characteristic](https://arxiv.org/abs/2612.11136), and the Hexagon preprint on [split and paving matroids](https://hexagonmath.org/abs/2612.01857). The proof above does not depend on these results. No priority claim is made.

With $n$ copies of each of $n$ independent points a hyperplane contains $n(n-1)$ occurrences. Our lower bound on the number of legal transpositions can then be vacuous. The unrestricted conjecture remains open here.
