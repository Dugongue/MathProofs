# Rota arrangements with bounded hyperplane excess and forbidden positions

## Statement

Take $n$ specified bases of a rank-$n$ matroid as rows. Distinguish all $n^2$ occurrences, replacing repeated elements by labelled parallel copies and restricting to these occurrences. In this matroid write $b$ for the maximum of $|H|-(n-1)$ over hyperplanes $H$. Each occurrence in a row has a list of allowed columns.

**Theorem.** Fix nonnegative constants $\alpha,\rho,\sigma,\gamma$ such that

$$
 \rho+\sigma+\gamma<1,\qquad
 4\alpha < (1-\rho-\sigma-\gamma)^2.
$$

Suppose $b\le\alpha n$. A prefix of whole rows may already be placed with independent columns. For every remaining occurrence $y$, at most $\gamma n$ of the current columns span $y$. In each remaining row at most $\rho n$ positions are forbidden to any occurrence and at most $\sigma n$ occurrences are forbidden at any column. Then for all sufficiently large $n$ there is a deterministic polynomial-time independence-oracle algorithm to complete the array, respecting all remaining lists, so every column is a basis.

In particular the one-copy Rota conclusion follows for any fixed $\alpha<1/4$, with no prefix and no forbidden positions. Representability is unnecessary. The unrestricted conjecture remains open here.

The proof has two ingredients. The forbidden edges arising from a column's closure and its accumulated hazards for one future element have a **joint** budget. A deterministic sequence of transpositions controls the use of hazardous edges with a separate denominator for each column. Taking the worst denominator first in the unrestricted-list case would require $4\alpha<(1-\alpha)^2$ by that estimate, giving the smaller threshold $3-2\sqrt2$.

## Legal matchings and the joint budget

Every proper flat $F$ has nullity at most $b$. Extend a basis of $F$ to an independent set of size $n-1$ and take its closure, adding at least $n-1-r(F)$ elements outside $F$.

Write $p=\lfloor\rho n\rfloor$, $q=\lfloor\sigma n\rfloor$, $g=\lfloor\gamma n\rfloor$. Choose

$$
 L=\left\lfloor (n-p-q+g)/2\right\rfloor,\qquad h=n-p-q-L.
$$

Then $h-b$ and $L-g$ are both bounded below by positive constant multiples of $n$ for sufficiently large $n$. Process remaining rows in order. Before a row, an unplaced occurrence is blocked in a column if its current independent set spans that occurrence. Declare failure if some unplaced occurrence is blocked in at least $L$ columns.

Before failure, let $S_j$ be column $j$ and let $a_j$ count the current row's occurrences in $\operatorname{cl}(S_j)$. Thus $a_j\le b$. The legal bipartite graph from columns to current occurrences permits only listed, unblocked placements. It has at most $a_j+q$ missing edges at $j$ and at most $L-1+p$ at any occurrence. A perfect matching exists by Hall's theorem. Indeed a nonempty set of at most $n-b-q$ columns has sufficiently many neighbors by any one column, while a larger set has all occurrences as neighbors. Put

$$
 d_j=h-a_j\ge h-b>0.
$$

Fix an occurrence $y$ in a strictly later row. For each column the dangerous set $D_j(y)$ consists of legal neighbors in $\operatorname{cl}(S_j\cup\{y\})$ if $y$ is unblocked there, and is empty otherwise. By closure exchange, choosing such an edge is exactly the event that $y$ becomes newly blocked there. For occurrences in the current or previous rows put $D_j(y)=\varnothing$.

Restore the row index $t$ on these quantities. On **every** history, including any stopped history,

$$
 \sum_t \frac{|D_{tj}(y)|}{d_{tj}}\le \frac b h.
 \tag{1}
$$

The claim is immediate if the dangerous sets are empty. Otherwise take the last step $t$ with nonempty dangerous set in the column. Put $B=\sum_{i\le t}|D_{ij}(y)|$. At every step $s$ with nonempty dangerous set we have

$$
 a_{sj}+\sum_{i\le s}|D_{ij}(y)|\le b.
$$

Indeed all these occurrences lie in the proper flat spanned by the independent set $S_j\cup\{y\}$ just before step $s$, since columns grow and $|S_j|\le n-2$. Earlier dangerous elements must have been avoided in this column, and the current row's closed and dangerous sets are disjoint. Thus they all lie outside the indicated independent set and count against nullity. In particular $B\le b$. If $B>0$, set $B_s=\sum_{i\le s}|D_{ij}(y)|$. Since $d_{sj}\ge h-b+B_s$, one might try to sum reciprocals with this varying denominator. A stronger observation avoids that loss.

At step $s$ the $a_{sj}$ closed occurrences can never subsequently be used in this column. They stay in its closure through step $t$. They are disjoint from **all** the dangerous sets up to $t$ by the row labels and the same-row disjointness. Counting them at step $t$ therefore gives $a_{sj}+B\le b$ for every $s\le t$. Consequently the sum in (1) is at most $B/(h-b+B)\le b/h$. The case $B=0$ is immediate.

## A deterministic matching lemma

For the current row fix any nonnegative rational weights $W_y$ on the occurrences. For a legal perfect matching $M$, let $I_j(y,M)$ indicate that column $j$ takes a dangerous edge for $y$, and put $X_y(M)=\sum_j I_j(y,M)$. Choose a fixed rational $0<\varepsilon<1/20$ and put

$$
 c=1+\varepsilon,\quad \beta=1-6\varepsilon,\quad N=n^2,\quad
 z_j(s)=\varepsilon(1-\beta d_j/N)^s,\quad
 U_y(s)=\frac1N\sum_j z_j(s)|D_j(y)|.
$$

Here $0\le U_y(s)\le\varepsilon$. Write

$$
 F_y(s,M)=\prod_j(1+z_j(s)I_j(y,M)),\qquad
 K_y(s)=\prod_{u=0}^{s-1}(1-cU_y(u)).
$$

In particular $K_y(0)=1$. We can deterministically choose a legal perfect matching with

$$
 \sum_y W_y K_y(N)c^{X_y(M)}
 \ \le\
 \exp\big(n\varepsilon e^{-\beta(h-b)}\big)\sum_y W_y .
 \tag{2}
$$

**Proof.** Consider one lazy random swap from a legal matching $M$. Each unordered pair of distinct columns is proposed with probability $1/N$, otherwise stay put. Reject an illegal transposition. Denote the resulting matching by $M'$. A currently dangerous match at $j$ can be removed as an edge by at least $d_j$ legal transpositions, because among $n-1$ potential partners at most $(a_j+q)+(L-1+p)$ are excluded. Each specific new edge at $j$ can arise from at most one partner.

For fixed $y,s$, let $A$ be the sum of $z_j(s)$ over newly inserted dangerous edges and $B'$ the corresponding sum over removed dangerous edges. If one dangerous edge replaces another, both are counted. Each sum is at most $2\varepsilon$. The product of inserted factors is at most $1+cA$ by expansion of at most two factors. The reciprocal product of removed factors is at most $1/(1+B')\le 1-(1-2\varepsilon)B'$. Thus, with $T=N^{-1}\sum_j z_j(s)d_j I_j(y,M)$,

$$
 \mathbb E\frac{F_y(s,M')}{F_y(s,M)}
 \le 1+c U_y(s)-(1-2\varepsilon)T .
$$

Multiplying by $1-cU_y(s)$ gives a bound of $1-\beta T$, since $(1-2\varepsilon)(1-c\varepsilon)\ge\beta$. On the other hand

$$
 \frac{F_y(s+1,M)}{F_y(s,M)}
 =\prod_{j:I_j=1}\left(1-\frac{\beta d_j z_j(s)}{N(1+z_j(s))}\right)
 \ge 1-\beta T.
$$

Start with any legal perfect matching. For $s=N-1,\ldots,0$ choose a legal swap or no change minimizing

$$
 \sum_y W_y\frac{K_y(N)}{K_y(s)} F_y(s,M').
$$

Its value is bounded by the expectation, hence by the corresponding expression at $s+1,M$. Telescoping leaves the desired left side at $s=0$. At $s=N$ each $F_y$ is bounded by $\exp(n\varepsilon e^{-\beta(h-b)})$, proving (2).


## Completing the array

Start all weights at one. At each row choose the matching from (2) and replace $W_y$ by $W_y K_y(N)c^{X_y(M)}$, with the factors calculated for that row. Then the total weight is always bounded above by

$$
 n^2\exp\big(n^2\varepsilon e^{-\beta(h-b)}\big).
$$

Since $-\log(1-cU)\le cU/(1-c\varepsilon)$ for $0\le U\le\varepsilon$, a geometric sum gives

$$
 -\log K_y(N)\le \frac{c\varepsilon}{(1-c\varepsilon)\beta}
 \sum_j\frac{|D_j(y)|}{d_j}.
$$

Failure would give an unplaced $y$ with at least $L-g$ new blockages, each counted exactly once. By (1) its log weight would be at least

$$
 (L-g)\log(1+\varepsilon)-
 \frac{c\varepsilon}{(1-c\varepsilon)\beta}\frac{nb}{h}.
 \tag{3}
$$

Write $\eta=(1-\rho-\sigma-\gamma)/2$. Both $(L-g)/n$ and $h/n$ tend to $\eta$. Divide (3) by $n\varepsilon$. The lower limit as $n$ grows is at least

$$
 \eta\frac{\log(1+\varepsilon)}{\varepsilon}
 -\frac{c}{(1-c\varepsilon)\beta}\frac{\alpha}{\eta}.
$$

As $\varepsilon$ decreases to zero this tends to $\eta-\alpha/\eta>0$. Fix a sufficiently small positive rational $\varepsilon$. The lower bound for the log weight then grows linearly in $n$, contradicting the total weight estimate. No failure occurs. All completed columns are independent and have length $n$.

A finite sufficient test is $h>b$, $L>g$, and (3) strictly larger than $2\log n+n^2\varepsilon e^{-\beta(h-b)}$. The algorithm itself uses no logarithms. One may use rational upper bounds for the fixed constants, by strict slack. The legal graph and all dangerous sets are obtained by testing independence of a column enlarged by one or two elements. An initial matching at each row is found by augmenting paths. At every swap step one enumerates fewer than $n^2+1$ candidate matchings and compares rational objectives. Each $z_j(s)$ has bit length $O(n^2\log n)$ for fixed $\varepsilon$. The $U$ values use sums of at most $n$ such terms. Each factor $K$ uses $n^2$ factors and each weight multiplies at most $n$ such products and powers of $c$. Hence exact evaluation with reduced rationals takes polynomial bit complexity. No recognition algorithm for the promised hyperplane condition is needed.

### A shrinking gap to the endpoint

With no lists or prefix restrictions and starting from empty columns, the argument works for

$$
 b\le n/4-10\sqrt{n\log n}
$$

for all sufficiently large $n$, with natural logarithm. Put $x=\sqrt{(\log n)/n}$. Choose a rational $\varepsilon$ between $x$ and $2x$ using the ceiling of $\sqrt{n\lceil\log_2 n\rceil}$ divided by $n$. Its bit size is $O(\log n)$. For $\varepsilon\le 1/32$, direct multiplication gives $c/((1-c\varepsilon)\beta)\le1+12\varepsilon$. Here $h\ge n/2$, $L\ge n/2-1$, and $nb/h\le n/2-20nx$. Using $\log(1+\varepsilon)\ge\varepsilon(1-\varepsilon/2)$, expression (3) is at least

$$
 \varepsilon\left[20nx-1-\tfrac{25}{4}n\varepsilon\right]
 \ \ge\ \varepsilon\left[\tfrac{15}{2}nx-1\right].
$$

This exceeds $2\log n+o(1)$, while $h-b\ge n/4$ makes the residual in the total log weight tend to zero.

## A different matroid for each destination

The same proof allows $m$ rows of $n$ occurrences, $1\le m\le n$, and a separate rank-$m$ matroid $M_j$ on these $mn$ labelled occurrences for each column $j$. The goal is a basis of $M_j$ in column $j$. No assumption of independence of a whole row is needed. Assume the same bounds on forbidden positions, and that each occurrence is a loop in at most $g$ of the matroids. Define

$$
 b_j=\max_{H\ \mathrm{hyperplane\ of}\ M_j}(|H|-m+1).
$$

It suffices to have $\sum_j b_j\le\alpha n^2$ and $\max_j b_j\le (\eta-\delta)n$ for any fixed $\delta>0$, with $\alpha<\eta^2$. Indeed use the closure in $M_j$ separately throughout. A dangerous set can be nonempty only with a later row still to come, so $|S_j|\le m-2$ when its proper flat is needed. Inequality (1) holds with $b_j/h$ for each column. In (2) and the total weight bound use $\max_j b_j$, and replace $nb/h$ in (3) by $\sum_j b_j/h$. There are at most $n^2$ weights and at most $n$ steps. The preceding argument applies without any comparison of different closure operators.

In particular, after placing a prefix of $n-m$ independent entries per column in the Rota problem, contract **only the prefix of column $j$** and restrict to the unplaced occurrences to obtain $M_j$. The loop constraint is exactly the initial blockage constraint. A basis in the contraction completes that column. Every local excess is bounded by the original excess, since the inverse image of a hyperplane under contraction and restriction is contained, together with the prefix, in an original hyperplane. The local test can be much stronger.

For example, take $n$ even and put $n/2$ copies of the same basis in the first rows, cyclically shifted so each column is independent. Add $n^2/2$ new elements freely at rank $n$ and distribute them among the remaining rows in any way. Equivalently, start with $n$ parallel classes of size $n/2$, adjoin the new elements as singleton classes and truncate the partition matroid to rank $n$. The original excess is at least $(n-1)(n/2-1)$. Each contracted restriction is uniform of rank $n/2$ and has excess zero.

## Scope and comparisons

The bound $1/4$ improves the single-matroid worst-denominator argument even for simple examples of girth three. Start with the direct sum of $\lfloor n/5\rfloor$ disjoint rank-two triangles and enough singleton coloops to give rank $n$. Adjoin free elements at rank $n$ up to $n^2$ elements. Every proper flat has nullity at most $\lfloor n/5\rfloor$, and deleting one old coloop from the original ground set gives a hyperplane with this nullity. Put one point of each triangle in the first row, the other two in the second row and distribute the old coloops among these rows. Fill the rows to length $n$ using the free elements. Thus the numerical condition is strictly enlarged. This example only compares hypotheses.

Related work includes [asymptotically tight packing and covering](https://arxiv.org/abs/2508.05601), [girth conditions](https://arxiv.org/abs/1908.01216), [dimension equal to characteristic](https://arxiv.org/abs/2612.11136), [linear saturation](https://arxiv.org/abs/2612.11180), [sparse completion with random bases](https://hexagonmath.org/abs/2612.01757), [few parallel classes](https://hexagonmath.org/abs/2612.01761) and [split and paving results](https://hexagonmath.org/abs/2612.01857). Here the rows are specified in advance, each occurrence is used once, and the hypothesis measures the largest proper-flat nullity in the occurrence matroid or in the individual contractions. The proof uses no results from those preprints. No priority assertion is made.

The algorithm uses knowledge of all future occurrences. The argument breaks down if many blocked positions or large nullities drive the legal-swap counts to zero. Even repeated copies of one basis can violate the global hypothesis dramatically. No unrestricted or adversarial online conclusion follows.


## Local verification

The accompanying [checker](Check.py) tests the one-step inequality by exact rational enumeration at order three and on larger sample graphs. It tests individual transitions of the deterministic matching lemma. It supplies no assumption for the proof and does not verify the unrestricted conjecture.
