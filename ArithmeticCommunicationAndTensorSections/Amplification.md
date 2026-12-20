# Rank fractions as a quantitative pigeonhole principle

OpenAI's manuscript *The Tate conjecture for divisors in positive characteristic* (December 19, 2026, proof sketch, steps 2–4) amplifies a gap between a correct label and an incorrect guess by multiplying normalized ranks. Here the labels are arguments of an arithmetic certificate. A triangular restriction gives a finite budget inequality directly, without the geometric input of that manuscript.

## Ordered label bound

Let $P_{ij}$ be $d$ by $d$ matrices over any field for $1\le i,j\le M$. Suppose the full block array factors through a space of dimension $w$, meaning $P_{ij}=A_i B_j$ with inner dimension $w$. Set $\rho_{ij}=\operatorname{rank}(P_{ij})/d$. For any integer $l\ge1$ and any ordering of any subset $I$ of the labels,

$$
 (w/d)^l\ \ge\
 \sum_{i\in I}\left(\rho_{ii}^l-\sum_{j\in I,\ j<i}\rho_{ij}^l\right)_+ .
$$

Here $j<i$ refers to the chosen order. Indeed replace each block by its $l$-fold tensor power, still factoring through dimension $w^l$. In row $i$ quotient the output by the sum of the images of the earlier columns. This kills the blocks below the diagonal and loses at most their summed ranks from the diagonal block. The rank of a block upper triangular matrix is at least the sum of the diagonal ranks by selecting nonsingular diagonal minors. Divide by $d^l$. A negative estimate contributes zero.

For correct fractions at least $1-\epsilon$ and wrong fractions at most $\delta$, the bound on any $m\le M$ labels gives

$$
 (w/d)^l\ge m(1-\epsilon)^l-\binom m2\delta^l .
$$

In particular when $l\epsilon\le1/4$ and $(M-1)\delta^l\le1/2$ one has $w/d\ge(M/2)^{1/l}$. The order-sensitive bound can be much stronger. If every nonzero wrong block lies strictly above the diagonal in one order, full diagonal rank already forces $w\ge Md$ with no powering at all.

## Producing the label test from integral rank

In the [exchange construction](Exchange.md) add one ordinary stored integer $z$. On the $s=0$ branch require $z=\mathbf 1_{u=v}$. This is Diophantine, for example impose $z(z-1)=0$, $z(u-v)=0$ and require $(1-z)((u-v)^2-1-\sum_{i=1}^4 q_i^2)=0$ with integral witnesses. Multiply these residuals by $1-s$ and apply the same stored-variable and switch rules. No extra private input occurrence is needed. At $s=1$ take the new variables zero.

On a negative instance take $M$ distinct public labels for each player. Suppose a fixed list of separated factors works for all pairs at minimum width. Let $i_z$ be the row for the tied $2z$ wire. The scalar matrix

$$
 P_{xy}=\sum_{j=1}^{r} a_j(i_z;x)b_j(0;y)
$$

has separation rank at most $r$. Every nonpivot term vanishes by the zeroth tie: if the right zeroth coordinate vanishes this is immediate, and if the left one vanishes use the equal opposite cell. The surviving term is $\pm 2z$. Thus this is a signed diagonal matrix with no coherent choice of signs required. In characteristic zero or after reduction modulo any odd prime it has rank $M$. Consequently the supposed list would give an impossible one-way linear computation for $M>r$.

For $k$ grouped slots, instead of the sum above use the entry in the row carrying **all** $k$ output wires and the all-zero column. A zero pivot alone need not force this multiplied cell to vanish. A safe readout multiplies that cell by the pivot of the same term before summing. The result remains separated with $r^k$ terms since each side multiplies its own two coordinates. By grouped recovery it is $2^k$ times the equality indicator of the label vectors. Its rank is $M^k$.

## Relaxing the decoded test

Even allowing arbitrary $d$-dimensional matrix outputs at each side and replacing scalar products in a separated readout by $\sum_{j=1}^q A_j(x)B_j(y)$, the ordered bound applies with $w=qd$. A correct-label rank fraction at least $1-\epsilon$ and wrong-label fraction at most $\delta$ therefore require

$$
 q^l\ge M(1-\epsilon)^l-\binom M2\delta^l .
$$

This is a relaxation of the **decoded comparison task**. No assertion is made that perturbing the original tensor in a norm preserves exact arithmetic recovery. Unlike equality with bounded-error randomized bits, this model constrains the ranks of the linear outputs for every pair. The budget counts dimension, and the preceding exchange theorem separately counts ordinary transmitted bits.