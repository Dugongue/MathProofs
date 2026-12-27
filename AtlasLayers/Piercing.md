# An explicit planar range for exact Hadwiger–Debrunner numbers

Let $p=t+q-1$ and $q\ge3$. Consider finite families of at least $p$ nonempty compact convex sets in the plane in which every $p$ members include $q$ with a common point. Write $\mathrm{HD}(p,q)$ for the worst-case minimum number of piercing points. The classical formula is $t$ when $q>t+1$.

**Theorem.** Write $h(t)=(\lfloor\log_2(t+1)\rfloor+1)^2$ and $L=3\binom{23}{3}$. Then $\mathrm{HD}(p,q)=t$ in either of these ranges.

* $t$ is even, $q=t+1$ and $q\ge L$.
* For some integer $B\ge6$ and any certified upper bound $H\ge B$ on $\mathrm{HD}(B,3)$,
$$
 q\ge\max\left\{L,\ h(t)+1,\ 4H+4,\ 4+2\left\lfloor\frac{t-1}{B-2}\right\rfloor\right\}. \tag{1}
$$

One may take $H=(20B^2)^3$, as proved below. For example, for any fixed $B\ge6$ this gives an explicit threshold with slope $2/(B-2)$ in $t$. The even boundary assertion needs no such large auxiliary bound. The lower bound in both cases is given by $t-1$ separated singletons and $q$ other sets with a common point away from the singletons.

[Keller](https://arxiv.org/abs/2611.40068) obtains a much stronger asymptotic exponent. The purpose of the argument here is a finite criterion using the packing number and explicit thresholds. We use the [Kaiser–Rabinovich theorem](https://link.springer.com/content/pdf/10.1007/PL00009421.pdf) as in Keller's absorption argument, and only the upper-bound theorem of [Lee, Theorem 1.1](https://arxiv.org/abs/2612.11695) for the planar $(4,3)$ case. The proof does not settle general $(p,q)$.

## Depth and disjoint sets

For a subfamily $S$ write $a(S)$ for its maximum depth, the largest number hit by one point. If $a(S)<q$, then
$$
 |S|-a(S)\le t-1. \tag{2}
$$
Indeed $|S|<p$ and extending to $p$ adds at most $p-|S|$ to its depth. In particular a maximum disjoint family $\mathcal D$ has size $\nu\le t$. Put $T=t-\nu$ and let $\mathcal R$ be the rest.

If $T=0$, every $q-1$ members of $\mathcal R$ intersect together in some member of $\mathcal D$, by adjoining $\mathcal D$. Use the tuples $(A\cap D:D\in\mathcal D)$ for $A\in\mathcal R$. Since $q-1\ge h(t)$ in the stated ranges, Kaiser–Rabinovich gives a choice of one point in each $D$ hitting all the sets. Unused coordinates can be moved inside their sets. For the first range the log bound follows, for instance, from $(k+1)^2\le2^k-1$ for $k\ge6$ by induction.

Suppose $1\le T\le20$. Every subfamily of $\mathcal R$ of size at most $T+q-1$ can be made intersecting by deleting at most $T$ members. Extend it to that size in $\mathcal R$ and adjoin $\mathcal D$. At least $q-1$ of the intersecting sets come from the extension.

The same holds for all of $\mathcal R$. Indeed take as edges all nonintersecting subfamilies of order at most three. Their transversal number counts the fewest deletions by Helly. If it exceeds $T$, choose a minimal edge list still having transversal number above $T$. For each edge $E_i$ there exists a set $Y_i$ of at most $T$ vertices meeting all other listed edges and missing $E_i$. In a uniform random ordering of the vertices, the events that all of $E_i$ precedes all of $Y_i$ are mutually exclusive by the two cross intersections. Each has probability at least $1/\binom{T+3}{3}$. Thus the union of the edges has size at most $3\binom{T+3}{3}\le L\le T+q-1$, a contradiction.

Pierce the intersecting remainder by one point. If there are $T$ deletions, combine one with a member of $\mathcal D$ it meets by maximality. This costs at most $\nu+T=t$ points altogether, as does the case of fewer deletions.

## Four-member blocks

Suppose $T\ge21$ and $q\ge T+4$. Remove successively from $\mathcal R$ groups of four of depth at most two until none remain. If there are $r$ such groups, then $2r\le T$. Otherwise use the first $\lfloor T/2\rfloor+1$ groups together with $\mathcal D$. Their total depth is at most $T+3<q$, whereas size minus depth is at least $\nu-1+2(\lfloor T/2\rfloor+1)\ge t$, contradicting (2). Lee's upper bound gives four piercing points for the remaining family, trivially also if fewer than four remain.

Take a maximal collection of member-disjoint intersecting triples among the $4r$ removed sets. If there are $a$ triples, the $4r-3a$ others have depth at most two. Together with $\mathcal D$ they have depth at most three, so (2) gives
$$
 3a\ge4r-T-2 .
$$
Pierce these triples, then take a maximal matching of intersecting pairs among the remaining members of the removed groups **and** $\mathcal D$. At most $\nu$ unmatched members remain. Thus the full cost is at most
$$
 4+\left\lfloor\frac{\nu+4r-a+\nu}{2}\right\rfloor
 \le \nu+4+\left\lfloor\frac{5T+2}{6}\right\rfloor\le t.
$$
The last inequality uses $T>20$. The two applications of maximality count the same original packing number.

For the even boundary case this leaves only $\nu\le2$. Take four-member groups from the entire family instead. Now $r\le t/2-1$, since $t/2$ groups would violate the hypothesis on $2t$ members. The analogous triple choice gives $3a\ge4r-t-1$ by (2). Hence the cost is at most
$$
 4+\left\lfloor(4r-a+\nu)/2\right\rfloor
 \le4+\left\lfloor(5t-1)/6\right\rfloor\le t
$$
for $t\ge L-1$. This proves the first assertion.

## Larger blocks

In (1) it remains to treat $T>q-4\ge4H$. Remove member-disjoint groups of $B$ sets of depth at most two from $\mathcal R$ until none remain. Their number $r$ satisfies $(B-2)r\le T$. Otherwise $\lfloor T/(B-2)\rfloor+1$ groups together with $\mathcal D$ have depth at most $3+2\lfloor(t-1)/(B-2)\rfloor<q$, violating (2). The residual family costs at most $H$. Matching intersecting pairs on the removed groups together with $\mathcal D$ gives total cost at most
$$
 H+\nu+Br/2\le H+\nu+3T/4\le t .
$$
This proves (1). The argument extends to infinite families of compact sets satisfying the same condition. In the one-point compactification of the plane the constraints on a tuple of $t$ points are closed and have the finite intersection property. Replace any unused points at infinity by ordinary points.

## An elementary choice of the auxiliary constant

Give the members of a finite $(B,3)$ family arbitrary probability weights. Let $w$ be the maximum mass hit by one point. The chance that three independent draws intersect is at most $3w$. For each intersecting triple the lexicographically least point of its intersection is already the least point of a pair. Indeed intersect the three sets with the convex open-in-order initial segment strictly preceding this point and apply Helly to the empty intersection of the four convex sets. At most two original sets suffice with that initial segment. The pair determines the point, and the independent third draw contains it with probability at most $w$.

Take $2B$ independent draws. Delete one position per repeated pair and per intersecting triple, allowing overlaps. At most $B-1$ distinct survivors remain. Thus
$$
 B+1\le\left(\binom{2B}2+3\binom{2B}3\right)w\le5B^3w .
$$
Here the probability of a repeated pair is at most the largest single weight, bounded by $w$. Finite minimax on the incidence matrix of realizable membership patterns now gives a probability distribution on points giving each set mass at least $1/K$, $K=5B^2$. Rational weights suffice by rational linear programming. Represent them by a multiset of $M$ points with $M$ a multiple of $(4K)^2$.

Sort the points by horizontal coordinate. Take vertical lines through each rank divisible by $M/(4K)$. In every convex set containing at least $M/K$ points, one such rank falls between its first and last quarters in the ordering, leaving at least $M/(4K)$ of its points on each closed side, using disjoint index groups. On each line record one intersection with each segment between sampled positions meeting the line, using ordered pairs and an arbitrary choice for segments on the line. At least $(M/(4K))^2$ records lie inside the given set on its chosen line by convexity. Sort the records along each line and take every $(M/(4K))^2$-th record. The records inside the set form an interval in this ordering. Thus at most $4K(4K)^2$ points suffice. This completes the explicit bound.
