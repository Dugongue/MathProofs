# The size of an adaptive advantage with visible erasures

Fix a finite ground set $Q$ and an upward closed nonconstant family $\mathcal H\subseteq\mathcal P(Q)$. A fresh coordinate can be requested at each step. The reply either survives or is visibly erased, with at most $s\ge1$ erasures in total. The objective is to acquire a surviving set in $\mathcal H$. Let $D$ be the minimum worst-case number of requests for an adaptive strategy and $P$ the smallest size of a fixed set guaranteeing success. Work with solvable instances and unit costs.

This is also the observation problem in which the possibility of decoding a given transcript depends only on its surviving coordinate set. Indeed, in this case a strategy can ignore the values, or a lower bound can follow one fixed value consistently on every surviving reply whenever all such transcripts are realizable. In particular the full-cube contracts in the classification of lies and erasures have exactly this property. Given any fixed $t\ge0$, they implement any such $\mathcal H$ whose smallest member has size at least $t+1$, even with up to $t$ additional flips. Here is the construction. Worlds are all bit strings. Output $(R,p)$ with $R\in\mathcal H$ and $p$ a pattern on $R$. It is valid if $p$ differs from the world on at most $t$ bits of $R$. Surviving replies on $T\in\mathcal H$ supply such a pair. For $T\notin\mathcal H$, any proposed pair has $R\setminus T\ne\varnothing$. A compatible world can disagree with $p$ on $R\setminus T$ and at least $\min(t,|R\cap T|)$ positions of $R\cap T$, exceeding the allowed distance. Arbitrary observation contracts can depend on the actual observed values and are outside the upper bound below.

## 1. Sharp bounds

Let $M_s(d)$ be the largest possible $P$ with $D\le d$, allowing any finite ground set. For fixed $s\ge1$,
$$
 M_s(d)=\frac{s^s}{s!(s+1)^{s+1}}\,d^{s+1}+O_s(d^s).
$$
For one erasure the exact result for $d\ge2$ is
$$
 M_1(d)=\left\lfloor\frac{(d+1)^2}{4}\right\rfloor .
$$
The leading constant and the one-erasure equality for sufficiently large $d$ remain attainable in the full-cube construction at any fixed flip allowance $t$.

### Upper bound

Take a successful strategy of depth at most $d$, necessarily $d\ge s+1$. Its leaf survivor sets contain a subfamily with the following two properties.

* Every member has at most $d-s$ elements.
* No set of at most $s$ elements meets all the members.

Indeed, any leaf survivor set larger than $d-s$ contains a smaller leaf survivor set. Stop the original path at the moment $d-s$ replies have survived, say with $j$ erasures. At most $s-j$ questions remain, so we can erase every one. This yields a leaf with exactly the chosen survivors. Now for any $s$ or fewer forbidden coordinates, erase exactly the requests from that set. Some leaf avoids that set, hence so does a leaf with at most $d-s$ surviving coordinates.

Choose an inclusion-minimal subfamily $A_1,\ldots,A_m$ satisfying the two properties. Their union is a sufficient fixed set, since after any $s$ erasures one whole $A_i$ survives. For each $i$ there exists a set $B_i$ of size at most $s$ hitting every $A_j$ with $j\ne i$. It misses $A_i$ since a transversal of the whole family cannot have this size. Pad $B_i$ to size $s$ with fresh auxiliary elements if necessary. Put
$$
 U=\bigcup_i B_i,\qquad A'_i=A_i\cap U,\qquad a_i=|A'_i|.
$$
All cross-intersections $A'_i\cap B_j$ for $i\ne j$ remain nonempty. In a uniformly random order of $U$, the events that $B_i$ precedes $A'_i$ are pairwise disjoint. Two such events would put an element of $B_i\cap A'_j$ both before and after an element of $B_j\cap A'_i$. This gives the Bollobás set-pairs inequality in the form
$$
 \sum_i \binom{a_i+s}{s}^{-1}\le1.
$$
Counting the union inside $U$ only once now yields
$$
 P\le\left|\bigcup_i A_i\right|
 \le sm+\sum_i(d-s-a_i)
 \le \max_{0\le a\le d-s}(d-a)\binom{a+s}{s}.
$$
When $s=1$ the last maximum is $\lfloor(d+1)^2/4\rfloor$. For fixed $s$, uniformly for integer $a$ in the specified interval, the expression is $(d-a)a^s/s!+O_s(d^s)$. The leading polynomial has its positive maximum at $a=sd/(s+1)$.

### Lower bound

Take $s\le m<d$ core questions, set $h=d-m$, and give each $s$-subset $S$ of the core its own $h$ further questions $y_{S,1},\ldots,y_{S,h}$. Require the surviving set to meet every edge
$$
 S\cup\{y_{S,j}\}.
$$
Every edge has size exactly $s+1$, so a sufficient fixed set must contain every element in their union. Therefore
$$
 P=m+(d-m)\binom ms.
$$
Ask all core questions. If fewer than $s$ are erased, every edge is already hit. Otherwise only the edges indexed by the specific erased set $S$ are unhit. Ask its $h$ further questions, all of which must survive. This costs at most $d$.

For $s=1$ choose an integer $m$ nearest to $(d+1)/2$ with $m<d$ to attain the upper bound. In general choose $m=sd/(s+1)+O_s(1)$ for large $d$, proving the stated leading constant. Every ordinary hitting set has size at least $\min(m-s+1,h)$ since it either contains all but fewer than $s$ core questions or has to include a whole group of $h$ further questions. Thus the lower example works at any fixed $t$ for large $d$. $\square$

## 2. Two consequences

**Fixed ground set size.** Write $c_s=s^s/(s!(s+1)^{s+1})$. On $n$ coordinates the greatest ratio $P/D$ is
$$
 (c_s^{1/(s+1)}+o(1))\,n^{s/(s+1)}
$$
for fixed $s$ as $n$ grows. Indeed if $D\ge (n/c_s)^{1/(s+1)}$, use $P\le n$. Otherwise use $P/D\le c_s D^s+O_s(D^{s-1})$. For the reverse bound choose $d=\lfloor (n/c_s)^{1/(s+1)}\rfloor-C$ with a sufficiently large fixed $C$ depending on $s$, so that the preceding construction has at most $n$ coordinates and $P=n-O_s(n^{s/(s+1)})$. Add unused questions to reach exactly $n$.

**Arithmetic interpretation.** For the family of inclusion-minimal complements of sets outside $\mathcal H$, the surviving-set condition is ordinary hitting. The fixed price is exactly the least size of an $(s+1)$-cover. In the multiple-coverage construction from independent prime square roots, this is the base-two logarithm of the least field degree attaining the corresponding lowered probe threshold. Thus over instances permitting adaptive depth $d$ the logarithm of the worst necessary degree for this fixed representation has the same sharp leading term. This compares two explicitly specified resources. There is no lower bound here on arbitrary methods of solving the underlying instance.
