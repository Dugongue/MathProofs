# Polynomially sheared arrays in the Erdős similarity problem

For every $0<\eta<1$ we construct a compact subset of $[0,1]$ of Lebesgue measure greater than $1-\eta$ avoiding a class of triangular arrays. We include an example without approximate three-by-three additive grids. This informal proof leaves the general similarity problem unresolved and makes no priority claim.

## Simultaneous avoidance

Fix positive sequences $u_i,v_j\to0$ and any positive integer cutoffs $J_i$. Suppose that for every $\lambda>1$,

$$
u_{\lceil\lambda i\rceil}/u_i\longrightarrow0.
$$

For example, eventual geometric decay suffices. There is no rate hypothesis on $v_j$.

**Theorem A.** One compact set of the stated measure contains no array

$$
\{x+w_i+v_j P_j(i)\mid i\ge i_0,\ j\ge J_i\}
$$

where $x$ is arbitrary, $|w_i|$ is bounded above and below by positive constant multiples of $u_i$, and the real polynomials $P_j$ have a common degree $d\ge0$, uniformly bounded coefficients and leading coefficients bounded away from zero in absolute value. The constants, degree, polynomials, starting row and signs may all vary. In particular the set avoids all nontrivial affine copies of $\{u_i+i v_j\mid j\ge J_i\}$.

We adapt the translated masks and reciprocal frequencies of [David Ganz, *The two-summand case of the Erdős similarity conjecture with independent dilations*, §§3–4](https://hexagonmath.org/pdf/2612.05234v1). For additive arrays the column increments agree on every row. Here the increments may differ. The key is that polynomial evaluation at integers makes all the relevant phases integer combinations of a fixed number of circle coordinates.

### A simultaneous choice of digits

Write $\|z\|$ for distance to the nearest integer. Fix $0<p<1/8$, $K\ge1$ and $d$. Set $k=\lceil100/p\rceil$, $C=\lceil100K/p\rceil$. There exists an integer $m$ depending only on these parameters with the following property. For any positive $V_1,\ldots,V_k$ with $V_{j+1}<V_j/(100CK)$, choose frequencies

$$
B_i=\sum_{\ell=1}^k\frac{b_{i\ell}}{CV_\ell},
\qquad b_{i\ell}\in\{0,\ldots,4C\},\qquad 1\le i\le m
$$

so that for every real $A$ and every array

$$
r_{ij}=\sum_{a=0}^d\beta_{aj}(m+i)^a,\qquad 1/2\le |r_{ij}|\le K,
$$

some single row $i$ satisfies

$$
\|(A+B_i)r_{ij}V_j-j/k\|<p/4\qquad(1\le j\le k). \tag{1}
$$

**Proof.** Choose all digits independently and uniformly. For fixed data each row has a successful digit vector even with tolerance $p/10$. Choose digits in descending order of $j$. At step $j$ the phase moves in steps of magnitude $|r_{ij}|/C$ through at least two turns, so can be brought within $K/C$ of target. The remaining digits perturb it by at most $4K/(100CK-1)<1/C$. Hence the failure probability over all rows is at most $\exp(-m/(4C+1)^k)$.

Reduce the following $(d+1)k(k+1)$ numbers modulo one,

$$
\beta_{aj}AV_j,\qquad \beta_{aj}V_j/(CV_\ell).
$$

Partition each unit interval into intervals of width at most $p/[100(d+1)(2m)^d(1+4Ck)]$, using the ceiling of the reciprocal as the number of equal pieces. In each occupied box take one attainable representative. The number of boxes grows at most polynomially in $m$. Within a box every phase changes modulo one by at most $p/100$ for every digit choice, because the coefficients $(m+i)^a$ and $(m+i)^a b_{i\ell}$ are integers. A union bound for sufficiently large $m$ proves (1). $\square$

### Routing the rows

It suffices to fix $i_0,d$ and an integer $L\ge2$ with $u_i/L\le|w_i|\le Lu_i$, all coefficients at most $L$ in magnitude and leading magnitudes at least $1/L$. We can intersect countably many compact sets using a summable sequence of positive loss budgets with sum below $\eta$.

Set $K=2^{d+2}L^2$ and choose $p$ so small that $5p$ is below the present budget. Choose $m$ as above, then $D$ with $(1-1/(8L^2))^D<p$ and put $N=Dm$. At stage $h$ choose the $m$ row indices

$$
I_{hi}=a_h(m+i),\qquad 1\le i\le m,
$$

with $a_h$ a sufficiently large positive integer. List the scales $U_n=u_{I_{hi}}/L$ in stage order, $n=(h-1)m+i$. Make all indices increasing and at least $i_0$, $U_1<1$, and $U_{n+1}/U_n<p/(1000 L^2 N)$. This is possible within each stage by the hypothesis with $\lambda=(m+i+1)/(m+i)$ and between stages by convergence. Append an auxiliary $U_{N+1}>0$ with the same bound. Increase the choices of $a_h$ during selection enough that, uniformly in the permitted polynomials,

$$
1/2\le\left|\frac{L P_j(a_h(m+i))}{(a_h m)^d}\right|\le K.
$$

Indeed the leading term has magnitude between $1$ and $L^2 2^d$ and the lower terms tend uniformly to zero for fixed $m,d,L$.

Independently translate each periodic mask $[0,U_n/2)+4L^2 U_n\mathbb Z$ uniformly over its period. Let $I_h(z)$ be the first position $i$ in stage $h$ whose mask misses $z$, or zero if all contain it. The expected measure of points in $[0,1]$ with no zero stage is $(1-1/(8L^2))^D<p$. Fix translations achieving loss below $p$ and delete these points. Also delete the $2L^2 U_{n+1}$ neighbourhood of every boundary of mask $n$ for all $n$. At most $10/U_n$ endpoints per mask meet the corresponding enlarged unit interval, so this costs less than $p$ by the ratio bound.

If $x$ survives, take a zero stage $h$. Each row centre $z_i=x+w_{I_{hi}}$ agrees with $x$ on all masks preceding its position since its displacement is at most $L^2U_n$. It exits its own mask since the magnitude lies in $[U_n,L^2U_n]$. Thus $I_h(z_i)=i$, and earlier stage labels agree with those of $x$. If $z_i$ also survives, every displacement of magnitude less than $U_{N+1}$ preserves all its labels.

### A single phase test

Process stages backwards. In stage $h$ select $k$ distinct columns $j_\ell$ beyond every selected row cutoff and put $V_\ell=(a_h m)^d v_{j_\ell}/L$. Make them decrease as in the digit lemma, with

$$
K V_1<\min\left(U_{N+1},\frac{p}{20(1+\sum_{g>h}\max_i |B_{gi}|)}\right).
$$

This uses only $v_j\to0$. Take the frequencies $B_{hi}$ from the lemma and put $B_{h0}=0$. For $B(z)=\sum_h B_{h,I_h(z)}$, delete the points with $\|B(z)z+\gamma\|<p$. Averaging over $\gamma$ modulo one gives a choice costing at most $2p$. Take a compact subset of the remainder of measure greater than $1-5p$ by inner regularity.

If an entire array were in this compact set, its row centres and then $x$ would belong by taking limits. At the zero stage above use (1) with $A=\sum_{g<h}B_{g,I_g(x)}$ and $r_{i\ell}=L P_{j_\ell}(a_h(m+i))/(a_h m)^d$. The selected row works for all $\ell$. Its displacements $t_\ell=r_{i\ell}V_\ell$ preserve its labels, and later frequencies contribute less than $p/20$ to each phase increment. Choose $\ell$ with $\|B(z_i)z_i+\gamma+\ell/k\|\le1/(2k)$. Then

$$
\|B(z_i+t_\ell)(z_i+t_\ell)+\gamma\|
<1/(2k)+p/4+p/20<p,
$$

contradicting survival. This proves Theorem A. $\square$

## A sparse example without approximate additive grids

Set $\lambda_n=2^{-2^{n+5}}$, $u_i=\lambda_{2i}$ and $v_j=\lambda_{2j+1}$ for positive indices. By Theorem A,

$$
S=\{u_i+i v_j\mid j\ge i\ge1\}
$$

is non-universal. In fact $S$ cannot even approximate three-by-three additive grids in the following sense.

**Proposition.** For any two three-point sets $P,Q$ let $\delta$ be the smaller of their two minimum spacings. It is impossible to assign to every $p+q$ a point of $S$ within $\delta/100$, even allowing repetitions.

**Proof.** A row $i$ lies in $[u_i,1.001u_i]$. Every later row lies below $.001u_i$. Within one row the difference of two points with smaller column index $j$ lies between $.999 i v_j$ and $i v_j$. These estimates follow from $\lambda_{n+1}=\lambda_n^2$ and $n\lambda_n<10^{-5}$.

Assume $\operatorname{diam} P\ge\operatorname{diam} Q$. The assigned points increase strictly in either coordinate. If their full span is $R$, then each horizontal triple (varying $q$) has span at most $.51R$, since $R$ differs from the sum of the two diameters by at most $.02\delta$ and each diameter is at least $2\delta$. If all points are in one row, the drop from the largest to any smaller assigned point is at least $.999R$, impossible for the top horizontal triple.

Otherwise let $i$ be the earliest represented row. Its distance from all the later rows exceeds $.99R$. Thus the top horizontal triple is wholly in row $i$, and the bottom one lies wholly in later rows. Their spans differ by at most $.04\delta$. If $j$ is the smallest column index of the top triple, its span is within $i v_{j+1}$ of $i v_j$, and the two smaller points give $.98\delta\le i v_{j+1}$.

If the bottom triple crosses rows, its span is between $.999u_r$ and $1.001u_r$ for some $r>i$. This is impossible since for $r\le j$ one has $u_r\ge u_j>100jv_j$, and for $r>j$ one has $u_r\le u_{j+1}<.001v_j$. If it lies in one row $r>i$ with smallest column index $\ell$, its span is within $r v_{\ell+1}$ of $r v_\ell$. Necessarily $\ell=j$, since for $\ell<j$ one has $v_\ell>100jv_j$ and for $\ell>j$ one has $r v_\ell\le\ell v_\ell\le(j+1)v_{j+1}<.001v_j$. But now $r\le j$ and the difference of spans is at least $v_j-2jv_{j+1}>.99v_j$, a contradiction. $\square$

There is also a uniform restriction on finite subsets $F\subset S$ of diameter $R$ and minimum spacing $\rho>0$ with at least two points,

$$
|F|=O\left((1+\log(1+\log(R/\rho)))^2\right).
$$

Indeed, if $b\ge2$ rows occur, their earliest and penultimate indices $i,r$ satisfy $R\ge.999u_i$ and $\rho\le1.001u_r$. Since $r-i\ge b-2$ and $u_r=u_i^{4^{r-i}}$, this bounds $b$ by a constant times the unsquared expression. The same argument within any one row uses its earliest and penultimate columns, cancelling the common multiplier. Multiplication proves the estimate. In particular no growing finite subsets here can have $\log(R/\rho)=o(|F|)$.

