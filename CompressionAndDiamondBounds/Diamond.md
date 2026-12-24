# Optimal diamond-free selection by size and rank

Let $M_n=\binom n{\lfloor n/2\rfloor}$. A family of subsets of $[n]$ is diamond-free if no two members have two distinct members strictly between them. Those two intermediate sets may be comparable.

[Casey Tompkins, *An Improved Lower Bound for Diamond-Free Families*, Theorem 1 and Remark 5](https://arxiv.org/pdf/2607.09497) labels elements by independent uniform vectors over a finite field and selects from three layers using rank conditions. We optimize over **all** rules using the size and rank of a set. The rule may use every layer and may be chosen after the labels are revealed.

## Theorem

Fix a prime power $Q$. Label the $n$ elements independently and uniformly in $\mathbb F_Q^m$, where $m=m(n)$ is arbitrary. For a set $S$, let $r(S)$ be its label rank. A cell is a class of sets with the same pair

$$
(p,t)=(m-r(S),\,|S|-r(S)).
$$

These coordinates are codimension and nullity. They determine size and rank and conversely. Let $Z_n$ be the maximum cardinality of a diamond-free union of cells divided by $M_n$. Put

$$
\Delta_Q=\prod_{i\ge1}(1-Q^{-i}),\qquad C=2+\frac{29}{135}\Delta_4 .
$$

For every $\varepsilon>0$, $\Pr(Z_n>C+\varepsilon)\to0$. If $Q\ne4$, one may replace $C$ by $2.145$. For $Q=4$ and $m=\lfloor n/2\rfloor$, $Z_n$ converges in probability to $C$. The corresponding limsup bounds and convergence also hold for $\mathbb E Z_n$.

In this last case, with probability tending to one, every maximizing family agrees on any prescribed finite square of cells with the following pattern or its transpose,

$$
(1,0),\quad(0,1),\quad (i,i)\ (i\ge1),\quad (i,i+1)\ (i\ge2).
\tag{1}
$$

The result concerns typical random labels. The unrestricted extremal constant remains open, including the possibility of better constructions using specially chosen labels.

## 1. Cell weights

Set $D_0=1$, $D_j=\prod_{i=1}^j(1-Q^{-i})$ and

$$
w(p,t)=\frac{\Delta_Q Q^{-pt}}{D_pD_t}.
$$

For fixed $p,t$, a random $(m-p+t)$-set has rank $m-p$ with probability tending to $w(p,t)$ as $m\to\infty$, provided the size is available. Indeed, with $r=m-p$ and $s=r+t$, the exact probability is

$$
Q^{-pt}\frac{D_mD_s}{D_pD_tD_r}.
\tag{2}
$$

Count rank $r$ matrices by multiplying the numbers of full-column-rank $m\times r$ and full-row-rank $r\times s$ matrices and dividing by the number of changes of basis in dimension $r$. Counting independent columns successively gives (2) after division by $Q^{ms}$. In particular the probability is at most $\Delta_Q^{-3}Q^{-pt}$, summable on $p,t\ge1$. Summing along a fixed size and taking limits gives

$$
\sum_{i\ge0}w(i,d+i)=1 \qquad(d\ge0).
\tag{3}
$$

The weights are symmetric, increasing towards one on each axis and strictly decreasing in each coordinate in the interior, since

$$
\frac{w(p+1,t)}{w(p,t)}=\frac{Q^{-t}}{1-Q^{-(p+1)}}.
\tag{4}
$$

Order cells by decreasing $p$ and increasing $t$, the directions of inclusion. Every finite collection containing no three-cell chain has weight at most two. Indeed along a random maximal chain of sets the coordinates move by one unit per step in this order. At most two visits are possible. Take expected visits for independent labels with $m\to\infty$ and $n=2m$ and use (2).

## 2. The restriction on chains of cells

Call a collection admissible if every strict three-cell chain $A<B<D$ satisfies

$$
p_A=p_B,\qquad t_B=t_D .
\tag{5}
$$

This suffices for diamond-freeness for every labeling. Between actual endpoints, any intermediate member must have the lower span, and all further additions must be independent modulo that span. Thus the intermediate set consists precisely of the elements of the upper set whose labels lie in the lower span.

Conversely, each violation has a finite configuration producing a diamond. Start with independent vectors and zeros realizing $A$. To reach $B$, add $p_A-p_B$ new independent directions and $t_B-t_A$ zeros. To reach $D$, use the corresponding differences. If the first step adds an independent vector $x$, choose an element in the second step. If it is a zero, replace its label by $x$. If it is a new independent vector, keep it. Either way, exchanging this element for the occurrence of $x$ in the first step gives a second intermediate set of the same rank and size. If the first step adds only zeros and the second adds a zero, exchange those occurrences instead. These exhaust the violations.

For any fixed $K$, with probability tending to one when $m,n-m\to\infty$, all forbidden triples in $[0,K]^2$ have actual witnesses simultaneously. Choose a fixed $H>K$ and expose $m-H$ initial vectors. Dependence has probability at most $\sum_{i>H} Q^{-i}$. Conditional on independence the remaining vectors project independently and uniformly into the $H$-dimensional quotient. With probability tending to one every vector occurs there at least $H+K$ times. This realizes all the configurations just described, with the initial set included throughout. Let $H$ tend to infinity after taking the limit in $n$.

## 3. The weighted optimization

Every finite admissible collection has weight at most $C$. Except when it contains $(1,0)<(1,1)<(0,1)$, we obtain a bound of $2.145$.

Write $R(a,b)=\sum_{p\ge a,t\ge b}w(p,t)$. First $w(2,2)\le35/256$. For $Q=2$ use $\Delta_2\le D_4=315/1024$, and for $Q\ge3$ use $w(2,2)\le Q^{-4}/D_2\le1/48$. By (4),

$$
w(2,3)\le\tfrac27w(2,2),\quad
w(3,3)\le\tfrac17 w(2,3),\quad
w(2,4)\le\tfrac4{15} w(2,3).
$$

The ratios for increasing either coordinate decrease as either coordinate increases. Summing geometric majorants gives

$$
\begin{aligned}
w(2,2)+R(3,3)&\le \tfrac{35}{256}+
(\tfrac76)^2\tfrac5{896}<0.145,\\
R(2,3)&\le\tfrac76\tfrac{15}{11}\tfrac5{128}<0.063,\\
R(2,4)&\le\tfrac{14}{13}\tfrac{31}{23}\tfrac1{96}<0.016.
\end{aligned}
\tag{6}
$$

For $Q\ge3$ the middle estimate improves to $(7/6)(15/11)(2/7)(1/48)<0.010$.

If no three-cell chain occurs we are done by the expected visits argument. Otherwise choose a middle cell $(a,b)$ of a three-cell chain minimizing $a+b$. By (5), $a,b\ge1$ and the two other cells have the form $(a,s)$ and $(r,b)$ with $s<b$, $r<a$. These are its only comparable cells. Any other predecessor would have to share its first coordinate and any other successor its second. Three selected cells on a single row or column violate (5).

All remaining cells therefore have either $p<a,t<b$ or $p>a,t>b$. The former group together with $(a,s),(r,b)$ has no three-cell chain. Neither neighbor can be a middle cell, since this would give a four-cell chain, which (5) forbids. Any other middle cell there would contradict minimality. Thus this group with the two neighbors weighs at most two. If $a,b\ge2$, (6) bounds the total by $2.145$.

By transposing suppose $a=1$. The upper neighbor is $(0,b)$ and the lower neighbor is $(1,s)$. Consider first $b\ge2$. There is room for at most one additional cell $(0,j)$ with $j<b$, and if present it must have $j<s$, since otherwise $(1,s)<(0,j)<(0,b)$ violates (5).

By (3) and (4),

$$
w(0,b)+w(1,b)-1
\le w(1,b)-w(1,b+1)
\le (1-Q^{-1})w(1,b)\le Q^{-b}.
\tag{7}
$$

The last inequality uses $w(1,b)=Q^{-b}w(0,b)/(1-Q^{-1})$. If the additional cell is absent, $w(1,s)\le w(1,0)\le 1-Q^{-2}$, so the three cells weigh at most two. If it is present, $w(0,j)+w(1,s)\le w(0,j)+w(1,j+1)\le1$. For $b\ge3$, (7) and $R(2,4)$ allow excess at most $1/8+0.016$. For $b=2$, $Q\ge3$, the excess is at most $1/9+0.010$. For $b=Q=2$, the additional cell forces $j=0,s=1$, so the additional cell and lower neighbor weigh at most $1-w(2,2)$ by (3). Now

$$
w(1,2)-w(1,3)-w(2,2)=\tfrac27w(2,2),
$$

which together with $R(2,3)$ gives excess less than $0.145$.

Finally take $a=b=1$. The neighbors are forced. All other cells have $p,t\ge2$. On the shell $\min(p,t)=i$ for $i\ge2$, all cells form one chain and at most two may be chosen. Indeed a three-cell chain there would move first by decreasing $p$ or last by increasing $t$, contrary to (5). The two largest weights are $w(i,i)$ and $w(i,i+1)=w(i+1,i)$. Hence the total is at most

$$
2w(1,0)+\sum_{i\ge1}w(i,i)+\sum_{i\ge2}w(i,i+1)
=2+\frac{Q^3-2Q^2-Q+1}{(Q-1)^2(Q^2-1)}\Delta_Q
\tag{8}
$$

by (3). Pattern (1) achieves this infinite sum and satisfies (5). Equality on every shell forces the same orientation throughout, since switching orientation on successive shells puts three selected cells on one row or one column.

The coefficient of $\Delta_Q$ in (8) is negative for $Q=2$, is $7/32$ for $Q=3$, and is $71/384$ for $Q=5$. Using $\Delta_Q\le D_2$ gives the claimed bound of $2.145$ in these cases. For $Q\ge7$ the coefficient is less than $1/Q$. For $Q=4$, $\Delta_4\ge D_3(1-\sum_{i\ge4}4^{-i})$ gives $C>2.145$. This completes the optimization.

## 4. From weighted cells to random families

For fixed $p,t$ and $m,n-m\to\infty$, the fraction of sets in the size layer $m-p+t$ having the required rank converges in probability to $w(p,t)$. For a second moment proof take two independent uniform sets of that size. The number of elements in the first outside the second tends to infinity in probability, since its hypergeometric mean tends to infinity and its variance is at most its mean. Thus their intersection has size $u$ with $m-u\to\infty$ in probability. Its labels are linearly independent with probability tending to one by the geometric sum bound of Section 2. Conditional on these labels and the two sets, the remaining labels project to two independent samples in dimension $m-u$. Formula (2) gives conditional probabilities tending to $w(p,t)$. The second moment therefore tends to $w(p,t)^2$. This proves the assertion simultaneously for every fixed finite square. Normalizing counts by $M_n$ can only decrease these fractions.

To justify optimization after seeing the labels, fix $K$ and discard interior cells outside $[0,K]^2$. Their entire normalized count has expectation at most

$$
\Delta_Q^{-3}\sum_{p,t\ge1,\ \max(p,t)>K}Q^{-pt},
$$

which tends to zero as $K\to\infty$. The axes need different treatment because their weights approach one.

Only count selected cells that are nonempty. Each axis has at most two selected cells. Indeed, given three selected independent sizes, all subsets of the largest independent witness with either smaller size belong to the family. This gives a diamond. Dually, all supersets of a spanning set span, which gives the same conclusion for three selected spanning sizes. On each axis replace the selected coordinates larger than $K$, in increasing order, by consecutive integers starting at $K+1$. The resulting collection is admissible with probability tending to one, simultaneously for all choices. Use the witness property of Section 2 with square size $K+2$ and suppose a violating triple occurs.

If only endpoints changed, restore the lower endpoint by taking a smaller subset of its independent set and the upper endpoint by enlarging its spanning set, as applicable. Both operations preserve the two intermediate witnesses. If the middle cell changed on the independent axis, the lower endpoint is on that same axis. Take one compressed independent middle witness inside the restored upper endpoint. Its size is strictly greater than the original middle size. Inside this independent set choose a lower endpoint of the original size and two distinct supersets of the original middle size. If the middle cell changed on the spanning axis, the upper endpoint is on that axis. Take one compressed spanning middle witness containing the restored lower endpoint. Its size is strictly smaller than the original middle size. Enlarge it to the original upper size, and between these two sets choose two distinct spanning supersets of the original middle size. In every case the actual family would contain a diamond.

Each moved cell has normalized size at most one and new weight at least $w(0,K+1)$. The total cost of moving is at most $4(1-w(0,K+1))$, which tends to zero. Applying the finite optimization, the fixed-square concentration and Markov's inequality for the discarded cells proves the probability bounds by first taking $n\to\infty$ and then $K\to\infty$.

If $m$ or $n-m$ stays bounded above along a subsequence, the interior contributes $o(1)$ in expectation by the summable bound and the factor $\binom n{m-p+t}/M_n$ tending to zero for every fixed available interior cell. On the axes, only independent sets can contribute appreciably when $m$ is near or above $n$, and only spanning sets when $m$ is bounded. Each axis still has at most two selected sizes. This covers arbitrary dimensions by passage to subsequences. The expectation assertions follow since every diamond-free family meets a maximal chain at most three times and hence $Z_n\le3$.

For $Q=4$ and central $m$, every fixed size offset has binomial factor tending to one. Finite truncations of (1) give the matching lower bound by concentration. For rigidity, a missing central chain costs at least $C-2.145$. On each fixed shell a failure to choose the two largest weights costs a strictly positive amount by (4), and inconsistent orientations on successive optimal shells are forbidden. For any prescribed finite square these finitely many gaps have a positive minimum. Apply the same truncation argument with $K$ larger than the square and the errors smaller than that gap. This proves the asserted rigidity. $\square$
