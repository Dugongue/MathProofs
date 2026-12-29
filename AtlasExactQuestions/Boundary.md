# The planar Hadwiger–Debrunner boundary from sixteen sets onward

Let $\mathrm{HD}_2(p,q)$ be the maximum piercing number of finite families of at least $p$ nonempty compact convex sets in the plane for which every $p$ members contain $q$ with a common point. We say a subfamily intersects when its members have a common point. Write $\tau$ for minimum piercing number and $\nu$ for the maximum size of a pairwise disjoint subfamily.

**Theorem.** For every integer $t\ge8$,
$$
                        \mathrm{HD}_2(2t,t+1)=t .
$$
This is the first boundary line beyond the strict inequality $q>p/2+1$ of the classical Hadwiger–Debrunner theorem. [Keller's Theorem 1](https://arxiv.org/pdf/2611.40068v2#page=2) includes this line asymptotically in a much larger exact range. An [earlier finite criterion](../AtlasLayers/Piercing.md) applied directly on this line for even $t$ with $t+1\ge 3\binom{23}{3}$. Here the only boundary case needed is $(16,9)$. A separate proof in [Fourteen](Fourteen.md) lowers the cutoff to $t=7$. We use the upper bound from [Lee, Theorem 1.1](https://arxiv.org/pdf/2612.11695#page=1) that a planar $(4,3)$ family can be pierced with four points. The theorem resolves a subrange of [ProofAtlas 457](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), leaving the general question open.

The lower bound is given by $t-1$ separated singletons together with $t+1$ distinct small disks containing a common point and missing the singletons.

## Two reductions for the base case

Let $\mathcal F$ have the $(16,9)$ property. For a nonempty subfamily $E$ put $n=|E|$ and let $m$ be its depth, the maximum number of members containing one point.

**Removal rule.** If $n\le13$, $n>2m$, and $\tau(E)\le n-m$, then $\tau(\mathcal F)\le8$.

Indeed the complement has the $(16-n,9-m)$ property by adjoining $E$ to any $16-n$ members there. The inequality $9-m\le16-n$ follows by the same argument, and $9-m\ge3$ by the size assumptions. Since $9-m>(16-n)/2+1$, the classical theorem costs $8-n+m$ points on the complement.

**Matching rule.** Any $b$ members are pierced by at most $\lfloor(b+\nu)/2\rfloor$ points, where $\nu=\nu(\mathcal F)$. Match intersecting pairs maximally, since the unmatched sets are pairwise disjoint. In particular if $s=n-m$ then
$$
                 \tau(E)\le 1+\left\lfloor(s+\nu)/2\right\rfloor
$$
by first taking a point of depth $m$. This is at most $s$ when $s\ge \nu+1$.

## A six-member lemma

Any six members with the $(5,3)$ property are pierced by three points.

Suppose otherwise. Any intersecting triple $A,B,C$ must leave three pairwise disjoint sets $D_1,D_2,D_3$, since even one intersecting pair among the latter would suffice. Omitting $A$ gives an intersecting triple $B,C,D_i$ for some $i$. Likewise there are triples $A,C,D_j$ and $A,B,D_k$. The complement of $B,C,D_i$ must again be pairwise disjoint, so $A$ misses every $D_\ell$ with $\ell\ne i$. Therefore $j=k=i$. All four triples of $A,B,C,D_i$ intersect, hence the four sets intersect by Helly. Two more points suffice, a contradiction.

## Small packings

Assume $\nu\le3$. First, suppose some five members have depth at most two. They cost at most four points by matching. If the complement has the $(4,3)$ property, Lee supplies four more points. Otherwise add to the five a disjoint list of four members of depth at most two, where disjoint lists share no members. The resulting nine have depth at most four, so $n>2m$ and $s\ge5\ge\nu+1$. The two rules finish.

We may now assume the $(5,3)$ property on $\mathcal F$. Successively remove lists of four with depth at most two until none remains. There are at most three such lists since the union of four would have depth at most eight on sixteen members. The residue costs at most four by Lee, or trivially if its size is less than four. Let $E$ be the union of the removed lists. We either finish by the two rules or pierce $E$ with at most four points.

* Zero or one list is immediate.
* With two lists, $n=8$ and $m\le4$. If $m<4$ the two rules already prove the full result. At $m=4$ take one point and use matching on the remaining four members, costing at most three more.
* With three lists, $n=12$ and $m\le6$. If $m<6$ the two rules again finish. At $m=6$ take one point and use the six-member lemma on the rest.

## A packing of four or five

Fix a maximum disjoint family $\mathcal D$ and write $\mathcal R=\mathcal F\setminus\mathcal D$. Suppose $\nu=4$ or $5$. If $\mathcal R$ has the $(7,5)$ property, it costs three points by the classical theorem, which suffices. Otherwise let $E$ consist of $\mathcal D$ and seven members of $\mathcal R$ of depth at most four. Then $n=\nu+7\ge11$ and $m\le5$, so $n>2m$ and $s\ge\nu+2$. Apply both rules.

## A packing of six or seven

Write $T=8-\nu\in\{1,2\}$. Adjoining $\mathcal D$ shows that every $8+T$ members of $\mathcal R$ contain eight with a common point. By extension, every subfamily of size at most $8+T$ can be made intersecting by deleting at most $T$ members.

Suppose this deletion bound fails for $\mathcal R$ itself, and choose an inclusion-minimal failing subfamily $S$ of size $n$. Thus $n>8+T$. Its depth is exactly $n-T-1$, since deleting any one member brings the deletion cost down to at most $T$. Moreover, for every member there is a maximum intersecting subfamily omitting it.

On $S$ take the 3-uniform hypergraph of intersecting triples. Its largest cliques are precisely the largest intersecting subfamilies, by Helly, as $n-T-1\ge3$. Their intersection is empty. Thus [Jobson, Kézdy and Lehel, Proposition 1](https://arxiv.org/pdf/2010.01228#page=2), the small-parameter Szemerédi–Petruska theorem with parameter $T+1$, gives
$$
                 n\le\binom{T+3}{2}\le 8+T ,
$$
a contradiction.

Take one point for the intersecting remainder of $\mathcal R$. At most $T$ members and $\mathcal D$ are left, so matching costs at most $\nu+\lfloor T/2\rfloor$. This proves the desired eight-point bound.

## A packing of eight

There cannot be nine disjoint members by extension to sixteen. For $\nu=8$ adjoining $\mathcal D$ to any eight members of $\mathcal R$ forces all eight to meet in a member of $\mathcal D$. In particular $\mathcal R$ has a common point $v$ by Helly. If $v$ belongs to a packing member, we are done.

Otherwise apply the one-dimensional absorption argument of [Piercing, Section 2](Piercing.md). In each coordinate $D_i$ project $A\cap D_i$ from $v$ onto a strictly separating line for every $A\in\mathcal R$. Every subfamily of at most eight projected tuples has a common point in some coordinate by extension. The [Kaiser–Rabinovich theorem](https://link.springer.com/content/pdf/10.1007/PL00009421.pdf#page=12) in dimension one needs only $\lfloor\log_2(8+1)\rfloor+1=4$ tuples. Thus one point per line suffices in the sense that every tuple is hit in at least one coordinate. For each used coordinate lift its selected point along the ray from $v$ to the first point of $D_i$. Convexity and $v\in A$ preserve all its incidences. Use an arbitrary point in each unused $D_i$. This proves the base case.

## Induction along the boundary

Let $t>8$ and assume the preceding boundary case with parameter $t-1$. Among all intersecting pairs of the given $(2t,t+1)$ family, choose $A,B$ whose lexicographically first common point $x$ is lexicographically largest. Such a pair exists. Any member meeting $A\cap B$ contains $x$. Indeed the first common point of an intersecting triple is already the first common point of a pair. Adjoin the strict lexicographic initial segment before this point as a fourth convex set, then apply Helly to the empty intersection. The resulting obstruction includes the segment and at most two original sets. Applied to a triple containing $A,B$, this observation bounds its first common point above by $x$, and inclusion in $A\cap B$ bounds it below by $x$.

Let $\mathcal R$ now denote all members missing $x$. If $|\mathcal R|\ge2t-2$, adjoining $A,B$ to any $2t-2$ members of $\mathcal R$ shows the $(2t-2,t)$ property there, since an intersecting $(t+1)$-tuple cannot contain both $A,B$ and any member of $\mathcal R$. Induction costs $t-1$ more points.

If $t\le|\mathcal R|<2t-2$, extend $\mathcal R\cup\{A,B\}$ to $2t$ members. Every intersecting $(t+1)$-tuple in this list contains a member of $\mathcal R$, since at most $t$ members lie outside it. Thus it omits at least one of $A,B$. At least $|\mathcal R|-t+2$ of its members lie in $\mathcal R$. Pierce these with one point and the others of $\mathcal R$ individually, costing at most $t-1$ more. The case $|\mathcal R|<t$ is immediate. Including $x$ completes the induction.
