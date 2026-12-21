# Affine avoidance when the columns vary polynomially with the row

For finite spacing tests and sumsets compare animeinc, [Left to Solve, Erdős 120, R2.H2, notes 970722 and 972551](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2). Our assumptions impose no rate of decay between the selected scales.

An infinite set $A\subset\mathbb R$ is measure universal if every measurable subset of $\mathbb R$ of positive Lebesgue measure contains some $x+tA$ with $t\ne0$.

The [two-summand construction in Cinna Davis's collection](https://itsdavis.com/solved-conjectures/results/erdos-120-similarity/) uses common column increments. See also [Mora Cuellar, Iosevich, Kulkarni, Rojas Aravena and Yavicoli](https://arxiv.org/abs/2607.03584) and [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454) for related results and routing arguments. We give a variant where *every row can have different increments*. The key is to count the possible vectors of phases contributed by earlier stages, even if the earlier frequencies have no size bound.

## Statement

Fix an integer $d\ge0$. Suppose for arbitrarily large $n$ there are real numbers $r_0,r_1,\dots,r_n$ and a polynomial $P$ of degree at most $d$ and reals $w_1,\dots,w_n$, possibly depending on $n$, such that

* $r_i\in A$ for $0\le i\le n$ and $r_i+P(i)w_j\in A$ for $1\le i,j\le n$.
* The distances $u_i=|r_i-r_0|$ for $1\le i\le n$ are positive with $u_{i+1}\le u_i/2$.
* All $P(i)w_j$ in the array are nonzero. Write $V_j=\max_i|P(i)w_j|$ and $v_j=\min_i|P(i)w_j|$. Then $V_1\le u_n$ and $V_{j+1}\le v_j/2$.

**Theorem.** For every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ containing no nonconstant affine image of $A$.

Already $P(i)=i$ gives examples with no large approximate additive grids, as shown below. No polynomial relation is assumed on the anchors $r_i$.

## A finite phase selection lemma

Write $\|z\|$ for distance to the nearest integer. Fix $0<p<1/8$, $k=\lceil100/p\rceil$ and $L=100k$. For all sufficiently large $m$ depending on $p,d$, consider any nonzero row increments $v_{ij}$ for $1\le i\le m$, $1\le j\le k$ of the form $v_{ij}=c_i w_j$ with
$$
 |v_{i,j+1}|\le |v_{ij}|/L .
$$
There are coefficients
$$
 B_i=\sum_{j=1}^k\frac{b_{ij}}{L v_{ij}},
 \qquad b_{ij}\in\{0,\ldots,2L-1\}
$$
such that for **every** $1\le|t|\le2$ and every collection of real polynomials $Q_j$ of degree at most $d$, some single $i$ satisfies
$$
 \|Q_j(i)+t v_{ij} B_i-j/k\|<1/k\qquad(1\le j\le k).
$$

To prove this, first fix $t$ and all $Q_j$. In each row, choose the digits in order $k,k-1,\ldots,1$. At digit $j$, the possible changes are $t b_{ij}/L$. The multiples of $|t|/L$ from zero up to one, reduced modulo one and reflected if necessary, have circular gaps at most $2/L$. Thus the current error can be made at most $2/L$. All later choices together change this by at most $4/(L-1)$. If all digits are drawn independently uniformly, the chance of errors below $1/(2k)$ in that row is at least $(2L)^{-k}$.

For the uniform estimate, record the residues modulo one of the $k^2$ numbers
$$
 t w_j/(L w_\ell)
$$
and of the $k(d+1)$ coefficients of the polynomials $Q_j$. The first group controls even the unbounded ratios with $\ell>j$. For a fixed choice of digits every phase in the claim is an integral linear combination of these residues and the constant $-j/k$. The sum of absolute coefficients is at most $H=2Lk+(d+1)m^d$. Divide each circle into $\lceil 4kH\rceil$ equal intervals and choose one realized parameter tuple per occupied box. For each representative the probability of failing in all rows is at most $\exp(-m(2L)^{-k})$. Since
$$
 \lceil4kH\rceil^{k^2+k(d+1)}\exp(-m(2L)^{-k})<1
$$
for large $m$, one digit assignment works on every representative with error less than $1/(2k)$. Perturbation within a box contributes at most $1/(4k)$. This proves the lemma.

The proof allows general row arrays if the joint phase data admit sufficiently small covers. More precisely one may replace the polynomials by any family of nuisance phases $q_{ij}$ and remove the assumption $v_{ij}=c_i w_j$, provided that the realized arrays
$$
 (q_{ij}\bmod1,\ t v_{ij}/(L v_{i\ell})\bmod1)_{i,j,\ell}
$$
can be covered using fewer than $\exp(m(2L)^{-k})$ sets of maximum circle diameter at most $1/(4k(1+2Lk))$. The same representative argument applies.

## Proof of the theorem

It suffices to construct a relatively open deletion of measure less than $4p$ from $[0,1]$ meeting every contained copy $x+tA$, $1\le|t|\le2$. Indeed, apply this statement also to all $2^a A$ with $a\in\mathbb Z$, with budgets of sum less than $\eta$, and take the compact complement of the union.

Choose $m$ as in the lemma and $D$ so large that $(1-16^{-m})^D<p$. Put $M=Dm$ and
$$
 \epsilon=p/(10^5(M+Dk+1)).
$$
If no copy fits the interval there is nothing to prove. Otherwise all distances $u_i$ are at most one. Select $M$ row indices in arithmetic progression starting at 1, with step $s$ large enough that $2^{-s}\le\epsilon$. Keep $Dk$ columns starting at $1+s$ with the same step. This is possible for large enough $n$. Relabel the rows in order as $(h,i)$ with $1\le h\le D$, $1\le i\le m$, and put $U_{h,i}$ for their anchor distances, $U_*$ for the last distance. Consecutive distances have ratio at most $\epsilon$. Relabel the columns in order
$$
 (D,1),\ldots,(D,k),(D-1,1),\ldots,(1,k).
$$
For row $(h,i)$ take only columns $(h,j)$, writing $v_{hij}$ for the resulting increments. They are at most $\epsilon U_*$ in magnitude. Each selected column has every magnitude at most $\epsilon$ times every magnitude in the previous selected column. For fixed $h,j$, the increments are polynomials of degree at most $d$ in the new row index $i$, because the old index is affine in $i$. For each $h$ use the phase lemma on its $m$ rows to obtain $B_{hi}$, and put $B_{h0}=0$.

### Routing

Independently for each position $(h,i)$ take a uniformly translated periodic union of half-open intervals of length $U_{h,i}/2$ and period $8U_{h,i}$. A point passes at that position if it belongs to the union. Define $I_h(z)$ to be the first failing index within stage $h$, or zero when all pass. The expected measure in $[0,1]$ of points with every label nonzero is $(1-16^{-m})^D<p$. Fix a realization with that measure less than $p$ and delete all those points. Also delete points within $4\epsilon U_{h,i}$ of any endpoint of the corresponding periodic test. There are at most $10/U_{h,i}$ relevant endpoints per test, so this costs at most $80M\epsilon<p$.

Set
$$
 B(z)=\sum_{h=1}^D B_{h,I_h(z)} .
$$
Delete also the set of $z\in[0,1]$ satisfying $\|z B(z)+\gamma\|<p$ for a shift $\gamma$ giving cost at most $2p$. Such a shift exists by averaging over $[0,1]$.

### Verification

Suppose an entire copy survives. Write $z_0=x+t r_0$. Take a stage $h$ with $I_h(z_0)=0$. For each $i$ let $y_i$ be the image of the corresponding row anchor. Its displacement from $z_0$ has magnitude between $U_{h,i}$ and $2 U_{h,i}$. Thus all preceding tests agree by the boundary margins and the scale gaps. The test at $(h,i)$ fails at $y_i$ since the displacement is larger than an interval length and smaller than a gap. Hence $I_h(y_i)=i$ and $I_\ell(y_i)=I_\ell(z_0)$ for $\ell<h$. All labels at $y_i$ are unchanged at $y_i+t v_{hij}$ by the same boundary margins.

Put $A_0=\sum_{\ell<h} B_{\ell,I_\ell(z_0)}$. The unknown $A_0$ may be arbitrarily large, but $Q_j(i)=t A_0 v_{hij}$ is polynomial in $i$. The phase lemma gives a single row $i$ satisfying
$$
 \|t v_{hij}(A_0+B_{hi})-j/k\|<1/k
$$
for every $j$. Choose $j$ with $\|y_i B(y_i)+\gamma+j/k\|\le 1/(2k)$. For $\ell>h$ all denominators $|v_{\ell ab}|$ exceed or equal $|v_{hij}|/\epsilon$, so those stages contribute at most $4Dk\epsilon$ in absolute value to $t v_{hij} B(y_i)$. Consequently at $z=y_i+t v_{hij}$ we have
$$
 \|z B(z)+\gamma\|\le 3/(2k)+4Dk\epsilon<p.
$$
This point was deleted, a contradiction. Outer regularity permits enlarging the deletion to a relatively open set of measure less than $4p$.

## A pattern outside the approximate sum-grid criterion

Choose positive numbers in consecutive blocks $b=2,3,\ldots$, in the order
$$
 r_{b1},\ldots,r_{bb},w_{b1},\ldots,w_{bb}.
$$
After the first number, take each number in block $b$ less than $10^{-6}/b$ times the preceding number, including across block boundaries. Set
$$
 A=\{0\}\cup\bigcup_{b\ge2}\bigcup_{i=1}^b
 \{r_{bi},r_{bi}+i w_{b1},\ldots,r_{bi}+i w_{bb}\}.
$$
This compact set satisfies the theorem with $P(i)=i$. We show it has no two 100-point sets $S,T$ such that all sums are within $\delta/100$ of $A$, where $\delta$ is the smaller minimum separation of $S,T$.

Suppose such sets exist. Exchange them so that $S$ has larger or equal diameter $R$. Choose three points of $T$ in an interval of length $R/40$ by partitioning its hull into 40 intervals. Using the two extreme points of $S$, we obtain two triples in $A$, with each pair of corresponding points separated by at least $R-2\delta/100$. The diameters are at most $R/40+2\delta/100$ and differ by at most $4\delta/100$. Each internal distance is at least $0.98\delta$. In particular the ratio of the diameters is less than two.

Call the finite group at $r_{bi}$ its cluster. A triple meeting two or more clusters, or containing zero, has diameter between $0.99 r_{bi}$ and $1.01 r_{bi}$ for its largest anchor. Every point lies within twice that diameter of zero. A triple within one cluster has diameter between $0.99 i w_{bj}$ and $1.01 i w_{bj}$, where $j$ is the earliest satellite represented. More precisely its diameter differs from $i w_{bj}$ by at most $10^{-6}w_{bj}$, and the two smaller points are within $10^{-6}w_{bj}$ of each other.

The intervals of possible diameters associated with distinct numbers in the original list are separated by factors greater than two, even allowing multipliers $1\le i\le b$ for a satellite. Hence both triples have the same associated number. For an anchor both triples would lie within twice the larger diameter of zero, impossible by their separation. For a satellite $w_{bj}$ we have $0.98\delta\le10^{-6}w_{bj}$ from the smaller points. Therefore the two integer multipliers coincide since distinct multipliers would force a diameter difference at least $(1-2\cdot10^{-6})w_{bj}$. Both triples then lie in the same interval $[r_{bi},r_{bi}+i w_{bj}]$, again impossible.

This also rules out arbitrary large dense approximate sum grids with errors $o(n\delta)$ on a fixed positive fraction of the pairs of two $n$-point factors. Indeed, for error $e$ split each ordered factor into index classes modulo $1+\lceil100e/\delta\rceil$. Some pair of classes retains at least the original edge density, their cardinalities tend to infinity and their separations are at least $100e$. A bipartite graph of fixed positive density $\alpha$ on sides of sizes $u,v$ tending to infinity contains a complete 100 by 100 subgraph. At least $\alpha v/2$ vertices have degree at least $\alpha u/2$ on the first side, so some 100-subset there has at least
$$
 (\alpha v/2)\binom{\lfloor\alpha u/2\rfloor}{100}/\binom{u}{100}
$$
common neighbors, which tends to infinity. This contradicts what was just proved.

The argument requires a family of nearby points at each selected anchor. It does not settle the conjecture for arbitrary single sequences.
