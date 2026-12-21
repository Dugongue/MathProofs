# Arbitrarily large finite sum grids obstruct measure universality, even with errors

A real pattern $A$ is measure universal if every Lebesgue measurable set of positive measure contains $a+sA$ for some $s\ne0$. Our finite configurations need not nest. Their scales may be unrelated, and the entries need not satisfy any exact additive relations.

For a finite set $P$ with at least two elements write $\operatorname{sep}(P)$ for its least distance between different points. Put $\delta=\min(\operatorname{sep}(P),\operatorname{sep}(Q))$. There is no separation requirement on the sums themselves.

**Theorem 1.** Suppose for arbitrarily large $n$ there are two $n$-point sets $P,Q$ and $R\ge0$ such that
$$
 \max_{p\in P,\ q\in Q}\operatorname{dist}(p+q,A)\le R,
 \qquad R/(n\delta)\longrightarrow0
$$
along these choices. Then for every $\eta>0$ some compact $E\subset[0,1]$ of measure greater than $1-\eta$ contains no nonconstant affine image of $A$.

The case $R=0$ includes the sum of two arbitrary infinite sets. The approximate version includes rationally independent sequences with a single accumulation point. There is also a dense incidence version below. The argument does not establish the Erdős similarity conjecture for arbitrary infinite sets.

See [Mora Cuellar, Iosevich, Kulkarni, Rojas Aravena and Yavicoli](https://arxiv.org/abs/2607.03584) on the two-summand regime and Bourgain's three-summand result, [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454) on routing by nested grids, and [the reciprocal-frequency method in Cinna Davis's collection](https://itsdavis.com/solved-conjectures/results/erdos-120-similarity/). We give the full argument here.

## 1. A finite test for the whole problem

For a nonempty finite $F$ define $c(F)$ to be the infimum of $|H|$ over relatively open $H\subseteq[0,1]$ meeting every $a+sF$ contained in $[0,1]$ with $1\le |s|\le2$. Put
$$
 C_j(A)=\inf_{\varnothing\ne F\subseteq A,\ F\ {\rm finite}} c(2^j F)
 \qquad (j\in\mathbb Z).
$$

**Proposition 2.** A nonempty set fails measure universality if and only if $C_j(A)=0$ for all $j$. Equivalently it suffices that these costs vanish for arbitrarily negative $j$.

Indeed a positive-measure avoiding set yields compact avoiding sets of measure arbitrarily close to one in $[0,1]$, by the density theorem, affine normalization of an interval and inner regularity. Given such a compact set $E$, fix $j$ and $a_0\in A$. Among parameters $(b,s)$ with $1\le|s|\le2$ and $b+s2^ja_0\in E$, a compact set, the open tests $b+s2^ja\notin E$ indexed by $a\in A$ form a cover. Take a finite subcover and include $a_0$. This gives the required finite test with $H=[0,1]\setminus E$.

Conversely take one test per $j$ of cost less than $\eta 2^{-|j|}/4$. The complement of their union is compact and works by dyadic decomposition of $|s|$. If $i<j$ then $c(2^jF)\le 2^{j-i}c(2^iF)$ by shrinking the whole configuration towards zero by $2^{i-j}$ and pulling the deletion back. This proves the last assertion.

One can restrict to finite unions of intervals with rational endpoints relative to the unit interval. For a given finite $F$ the parameters with the whole copy in $[0,1]$ form a compact set, so finitely many such subintervals of a working open deletion suffice.

## 2. Finite rows with independent errors

**Theorem 3.** For $0<p<1/8$ there is $N(p)$ with the following property. Given finite real sets $P,Q$ each of size at least $N(p)$, one relatively open deletion $H\subseteq[0,1]$ of measure less than $4p$ meets every array contained in $[0,1]$ of the form
$$
 z_{ij}=a+sP_i+tQ_j+e_{ij},\qquad
 1\le|s|,|t|\le2,\qquad |e_{ij}|\le\delta/100.
$$
The entries may coincide, and the errors are arbitrary subject to this bound.

**Choice of scales.** Take $C=\lceil100/p\rceil$, $k=C$, $m=(2C)^k$, and $D$ so large that $(1-16^{-m})^D<p$. Put
$$
 M=Dm,\quad L=M+Dk+2,\quad
 \epsilon=\frac{p}{10^5(M+Dk+1)},\qquad
 q=\lceil10/\epsilon\rceil,\quad N(p)=2q^{L+1}.
$$
Assume at least one array fits in the interval. Then each factor has diameter at most $1+\delta/50\le2$, using $\delta\le\operatorname{diam}(P)$.

In each factor find an anchor and $L$ other points whose distances from that anchor decrease with each successive ratio at most $\epsilon$, the first distance being less than one. Indeed first retain a most populated one of $q$ equal subintervals of the hull. At each following step retain a most populated such subinterval of the current hull, recording the endpoint of the old hull farther from the middle of that subinterval. Take the anchor in the final subset. Each recorded distance is at least $(1/2-1/q)$ times the old diameter and the next diameter is at most $1/q$ times it. The cardinality bound keeps each hull nontrivial.

Exchange factors if necessary so the $M$-th distance in the first list is at least its counterpart in the second. Use the first $M$ distances $u_n$ from the first list, grouped in order into $D$ successive stages of $m$ rows. From the second list take the next $Dk$ distances after position $M$, retaining the **signs** of the differences from its anchor. Arrange the signed differences $v_{h,j}$ in decreasing absolute size in the order
$$
 (D,1),\ldots,(D,k),(D-1,1),\ldots,(1,k).
$$
The first magnitude is at most $\epsilon u_M$. The unused next distance is at least $\delta$, so $\delta\le\epsilon v_{\min}$ where $v_{\min}$ is the smallest used magnitude.

Write $x$ for the actual entry at the two anchors, and $w_{h,i}$ for the entry in the indicated row at the column anchor. At position $n=(h-1)m+i$ we have
$$
 0.9u_n\le|w_{h,i}-x|\le 2.1u_n.
$$
The entry in that row at column $(h,j)$ equals $w_{h,i}+t v_{h,j}+e$ with $|e|\le\delta/50$.

**Forcing all labels.** At each position $n$ take an independent uniform translate of a periodic union of half-open intervals of length $u_n/2$ and period $8u_n$. The label $I_h(z)$ is the first index $i$ failing membership at stage $h$, or zero if all tests pass. By integration the expected measure of points having no zero label on $[0,1]$ is $(1-16^{-m})^D<p$. Fix translates making that measure less than $p$ and delete these points.

Also delete the points within $4\epsilon u_n$ of any boundary at position $n$. There are at most $10/u_n$ relevant endpoints, so the cost is at most $80M\epsilon<p$. If all entries survive, choose $h$ with $I_h(x)=0$. For each row $w=w_{h,i}$ all tests preceding its position $n$ agree with those of $x$ by the boundary margins. The displacement at position $n$ exceeds an interval length and is less than the gap, so $I_h(w)=i$. Moreover $I_\ell(w)=I_\ell(x)$ for $\ell<h$. All tests at $w$ are stable under shifts of at most $3\epsilon u_M$, covering the designated column entries.

**The common test.** Enumerate the vectors of $\{0,\ldots,2C-1\}^k$ as $b_i$. Set
$$
 B_{h,0}=0,\quad B_{h,i}=\sum_{j=1}^k\frac{b_{i,j}}{C v_{h,j}},
 \qquad B(z)=\sum_{\ell=1}^D B_{\ell,I_\ell(z)} .
$$
For any real $A$ and $1\le |t|\le2$, there is an $i$ such that
$$
 \|t v_{h,j}(A+B_{h,i})-j/k\|<3/C\quad(1\le j\le k)
$$
where the norm denotes distance to an integer. Choose the digits from $k$ down to $1$. At step $j$ the increments $t b_j/C$ can bring the phase within $2/C$ of its target, since consecutive multiples of $|t|/C$ up to the last one below one leave circular gaps of at most $2/C$. Subsequent choices perturb that phase by at most $4\epsilon/(1-\epsilon)<1/C$.

Delete $\{z\in[0,1]:\|B(z)z+\gamma\|<p\}$ for a shift $\gamma$ with cost at most $2p$, which exists by averaging over $[0,1]$. Use the digit claim with $A=\sum_{\ell<h} B_{\ell,I_\ell(x)}$. For its chosen row $w$, pick $j$ with $\|B(w)w+\gamma+j/k\|\le1/(2k)$. At the corresponding entry $z=w+t v_{h,j}+e$, we have $B(z)=B(w)$. Each denominator magnitude $|v_{\ell,r}|$ for $\ell>h$ is at least $|v_{h,j}|/\epsilon$ by the reverse order. Also $|B(w)|\le2Dk/v_{\min}$. Therefore
$$
 \|B(z)z+\gamma\|
 \le 1/(2k)+3/C+4Dk\epsilon+
          (2Dk/v_{\min})\delta/50<p .
$$
This contradicts survival. Outer regularity enlarges the measurable deletion to a relatively open set still costing less than $4p$. This proves Theorem 3. $\square$

## 3. Transfer and consequences

To prove Theorem 1, thin each ordered factor by keeping every $b$-th point starting at the first, with $b=1+\lceil 400R/\delta\rceil$. Then $b=o(n)$, the new minimum separation is at least $b\delta$, and every sum can be represented within $b\delta/300$ by a point of $A$, by the definition of distance. Fix $j$ and $p$. For large enough $n$, apply Theorem 3 to the thinned factors multiplied by $2^j$. The selected representatives form a finite subset of $A$. In a normalized copy after multiplication by $2^j$ the errors are at most $2\cdot 2^j b\delta/300$, within the tolerance of that theorem. Thus $C_j(A)\le4p$ for every $p$, proving the result by Proposition 2.

**Dense incidences.** The same conclusion holds if the distance bound holds on only a fixed positive proportion $\alpha$ of pairs. Use the same $b$ and split each ordered list into residue classes of indices modulo $b$. Some pair of classes has edge density at least $\alpha$, and both sizes tend to infinity. For any fixed $r$, this bipartite graph eventually contains a complete $r$ by $r$ subgraph. Indeed with side sizes $u,v$, at least $\alpha v/2$ vertices on the second side have degree at least $\alpha u/2$. Some $r$-subset on the first side has at least
$$
 (\alpha v/2)\binom{\lfloor\alpha u/2\rfloor}{r}/\binom ur
$$
common neighbours by averaging. This tends to infinity. Use $r=N(p)$ in the preceding argument.

**Cubes.** In particular, if $A$ contains translates of all subset sums of arbitrarily long lists of nonzero real numbers, it fails universality. Partition each list into two halves. Each half has at least one more distinct subset sum than its length, by successively adjoining a nonzero translate to a finite set. The two families of sums furnish grids, even if many entries coincide.

**No exact rectangles required.** For each $n\ge2$ choose $P,Q$ of $n$ points each so that their sums are distinct in $(2^{-n},2^{-n}+2^{-n-2})$. For example use steps $h$ and $nh$ with $h$ sufficiently small and translate one factor. Move each sum by less than $\delta/1000$, staying in that interval and avoiding the rational span of all previously chosen points. Each avoidance excludes a countable set. The resulting sequence converges to zero, is linearly independent over the rationals, and satisfies Theorem 1. No exact nontrivial two-by-two sum grid can occur even in its closure, since opposite corners would give a nontrivial rational relation among the nonzero entries. This example only illustrates the difference between exact and inexact grids.
