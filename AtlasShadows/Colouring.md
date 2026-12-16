# The second vertex of a blue edge in random greedy colouring

Let $m(n)$ be the minimum size of an $n$-uniform family with no proper two-colouring. All logarithms are natural.

**Theorem.** For all sufficiently large $n$,

$$
m(n)>0.7927\cdot 2^n\sqrt{n/\log n}.
$$

This proposed improvement concerns the leading constant. The order remains open. Radhakrishnan and Srinivasan, *Improved bounds and algorithms for hypergraph 2-coloring*, Theorem 2.1, give $0.7$. We use the greedy approach of [Cherkashin and Kozik](https://mathsoc.spb.ru/prize/2022/1.pdf) and the first-vertex integral of [Grill and Linzmayer](https://arxiv.org/pdf/2403.05674), equations (6)–(7). With the trivial pair bound their integral gives constant $1/\sqrt{2}$ as one also sees by dropping the second test below.

Our argument uses a second witness. Conditional on the first, there must be either a deficit in the chance of a second witness or a substantial chance of multiple witnesses. The exception occurs when exchanging two vertices guarantees the second witness, and many such exchanges force repetitions elsewhere.

## Two necessary tests

Take $1\le m\le0.7927\cdot 2^n\sqrt{n/\log n}$ distinct edges of size $n$. Assign independent uniform times in $[0,1]$. In time order choose red unless that would complete a red edge, in which case choose blue. Failure produces an all-blue edge $B$. For **every** $v\in B$ there is an edge $A$ meeting $B$ just at $v$ whose other vertices are earlier, since these were coloured red.

Set $p=(\log n)/(2n)$ and $I=[(1-p)/2,(1+p)/2]$. If the first time in such a $B$ is outside $I$, some witness is entirely early or $B$ entirely late. This costs probability at most $2m((1-p)/2)^n=o(1)$.

For fixed $B,v\in B$ use only times outside $B$ to count

$$
N_v(t)=\sum_{A\cap B=\{v\}}\mathbf1_{E_A(t)},\qquad
E_A(t)=\{\text{all vertices of }A\setminus\{v\}\text{ have times below }t\}.
$$

Call ordered pairs $(A,B)$ meeting in exactly one point eligible. Write $L$ for their count divided by $m^2$, and $\delta=1-L$. Define

$$
J=m^2\int_I t^{n-1}(1-t)^{n-1}\,dt,\qquad
D=\sum_B\sum_{v\in B}\int_I(1-t)^{n-1}\mathbb E(N_v(t)-1)_+\,dt.
$$

Since $(1-t)^{n-1}dt$ is the density element for $v$ to be first in $B$ at $t$, the sum of probabilities of passing the first test $N_v(t)>0$ in $I$ equals $LJ-D$. Also $J\le m^2p4^{1-n}\le2(0.7927)^2$.

Given this first vertex and time, the second vertex $w$ is uniform in $B\setminus\{v\}$ and its time $u$ satisfies

$$
1-u=(1-t)e^{-r/(n-1)},\qquad r\ \text{has density }e^{-r}\text{ on }[0,\infty).
$$

These choices are independent of each other and of the outside times, by the minimum law for $n-1$ independent uniforms above $t$. The second test requires $N_w(u)>0$.

## A singleton estimate

Consider finitely many increasing events in independent coordinates, each of probability at most $1/2+o(1)$ uniformly. Let $p_0,p_1,p_2$ denote the probabilities of zero, exactly one and at least two events. For every row below,

$$
p_0+a p_2\ge k-o(1).
\tag{1}
$$

| $a$ | $k$ |
| --- | --- |
| 0.9254 | 0.45146 |
| 0.8504 | 0.43642 |
| 0.7695 | 0.41734 |
| 0.6834 | 0.39348 |

Indeed the mass $d_i$ of event $i$ alone satisfies $d_i\le(1/2+o(1))(p_0+d_i)$ by negative correlation with avoidance of the rest. Thus $d_i\le(1+o(1))p_0$. Partition the indices into two groups by always putting the next mass on the lighter side. The sums $x,y$ differ by at most the largest mass. The events that each group sees at least one occurrence are positively correlated by Harris's inequality. In their joint table the off-diagonal cells have masses at least $x,y$, and the diagonal cells have masses $p_0$ and at most $p_2$. Hence $xy\le p_0p_2$ and

$$
p_1^2\le(1+o(1))p_0^2+4p_0p_2.
$$

By positive association of avoidance events $p_0>0$ for large $n$. Set $z=\sqrt{1+4p_2/p_0}$. Then $1\le p_0(1+z+(z^2-1)/4)+o(1)$. For every row the polynomial $(a-k)z^2-4kz+4-a-3k$ is positive by its discriminant. This gives (1), uniformly in the number of events, including the trivial empty case.

## Exchanging one vertex

Sample $A,B$ independently and uniformly from the family. For an eligible pair write $\{v\}=A\cap B$ and sample $w$ uniformly from $B\setminus\{v\}$. Let $S$ be the unconditional probability of eligibility and the exchange $A-v+w$ belonging to the family. This notation deletes $v$ and adjoins $w$.

Call an eligible pair heavy if there are at least $\sqrt n$ **distinct** $y\notin A\cup B$ such that $A-x+y$ belongs to the family for some $x\in A\setminus\{v\}$. Other eligible pairs are light. Let $H$ be the unconditional probability of a heavy pair. We claim

$$
S\le H+3\delta+o(1).
\tag{2}
$$

Write $b_x$ for the probability a uniform edge contains $x$. Then $\sum_x b_x^2=\mathbb E|A\cap B|\le1+n\delta$. On successes the unnormalized expectation of $b_w$ is at most $\sum_x b_x^2/(n-1)\le\delta+o(1)$ by dropping the exchange condition and summing over $B$. The same holds for $b_v$ since $(A,B,v,w)\mapsto(A-v+w,B,w,v)$ is a measure-preserving involution on successes.

Draw an independent edge $B'$. Discard successes where $(A,B')$ is ineligible or $B'$ contains $v$ or $w$. This costs at most $3\delta+o(1)$. On what remains, $A-v+w$ supplies an alternative for $(A,B')$, since the common point differs from $v$ and $w$ lies outside $A\cup B'$. For fixed $A,B'$ forming a light pair, fewer than $\sqrt n$ such $w$ are possible, each sampled with probability at most $1/(n-1)$ over $B,w$. This proves (2).

Split $D=D_H+D_L$ by charging each occurring witness $1-1/N_v(t)$ and sorting these charges by heavy and light pairs. Then

$$
D_H\ge HJ-o(1).
\tag{3}
$$

Given $E_A(t)$ on a heavy pair, an alternative witness for each distinct $y$ occurs if $y$ has time below $t$. These independent tests have probability $t$ bounded away from zero. Thus the count tends to infinity in probability uniformly, and the conditional expected charge tends to one. Since $J$ is bounded, the integrated error is $o(1)$.

## Charging the second test

Fix $r\in[0,0.648]$ and one row $(a,k)$. Let $F(r)$ be the sum over $B,v$ of integrals over $I$ with weight $(1-t)^{n-1}$ of

$$
\mathbb E_w\mathbb P\{N_v(t)>0,\ N_w(u)=0\},
$$

where $u$ is determined by $r,t$ and the probability uses outside times. We show

$$
F(r)\ge k(L-H-S)J-D_L-a e^{r+r/(n-1)}D-o(1).
\tag{4}
$$

Take $T=\mathbf1_{\{N_w(u)=0\}}+a\mathbf1_{\{N_w(u)\ge2\}}$. For a light pair without the exchange to $w$, condition on $E_A(t)$. The events counted by $N_w(u)$ are increasing in reversed time coordinates. The coordinates remain independent under this conditioning. Each event uses at least one vertex outside $A\cup B$, since a witness consisting of $w$ and the $n-1$ conditioned vertices would be the excluded exchange. Hence each has probability at most $u=1/2+o(1)$. By (1), $\mathbb E(T\mid E_A(t))\ge k-o(1)$.

If $\mathcal A$ denotes these light witnesses without the exchange, the pointwise inequality used for summation is

$$
\mathbf1_{\{N_v(t)>0\}}T
\ge\sum_{A\in\mathcal A}\mathbf1_{E_A(t)}
\left(T-\left(1-\frac{1}{N_v(t)}\right)\right)
$$

with right side zero when no witness occurs. Since $0\le T\le1$, each present summand is at most $T/N_v(t)$. The integrated lower bound is therefore $k(L-H-S)J-D_L-o(1)$.

The left side includes the second-test failures and an extra term bounded by $a(N_w(u)-1)_+$. Averaging over $w$ and summing over $v$ counts each $w$ once. Change variables from $t$ to $u$, obtaining weight $e^{r+r/(n-1)}(1-u)^{n-1}du$. The image of $I$ extends past its upper endpoint by $O(1/n)$. This extra segment costs at most $O(m^2 4^{1-n}/n)=o(1)$ by the first moment, uniformly in $r$. This proves (4).

## Constants and conclusion

Set $d=0.162$. On four successive intervals of length $d$ starting at zero use the four rows $(a_i,k_i)$ in order, indexed from zero. Put

$$
q=1-e^{-4d},\qquad g=(1-e^{-d})\sum_{i=0}^3 k_i e^{-id}.
$$

Exact rational checks using the alternating exponential series give

$$
q+d\sum_i a_i<1,\qquad
2g<q,\qquad 4g<1,\qquad
2(0.7927)^2(1-g)<1.
$$

Failure has probability at most $LJ-D-\int_0^{4d}F(r)e^{-r}dr+o(1)$. Inserting (4) and using $D_L=D-D_H$ leaves the bound

$$
LJ-g(L-H-S)J-qD_H+
\left(q+d\sum_i a_i-1+o(1)\right)D+o(1).
$$

Drop the nonpositive term and use (2) and (3). The result is at most

$$
\big(1-g+(4g-1)\delta+(2g-q)H\big)J+o(1)
\le 2(0.7927)^2(1-g)+o(1)<1
$$

for all sufficiently large $n$. Thus a proper colouring exists.

The checker verifies the constants, tests (1) on all collections of nonempty subsets of a four-element ground set by taking their all-present events, and checks the exchange accounting on small hypergraphs. The optional finite constraint computation counts the events of seeing exactly one witness. The general statements use the arguments above.

[Back to overview](README.md)
