# An explicit finite region for exact planar Hadwiger–Debrunner numbers

Let $\mathcal F$ be a finite family of at least $p$ nonempty compact convex sets in the plane. The $(p,q)$ property means that every $p$ members include $q$ having a common point. Let $\tau$ be the minimum number of points meeting the entire family, $\nu$ the maximum number of pairwise disjoint members, $t=p-q+1$ and $\mathrm{HD}_2(p,q)$ the largest possible $\tau$ under the property.

**Theorem.** For integers $p\ge q\ge3$,
$$
         81p\le q^2\quad\Longrightarrow\quad
         \mathrm{HD}_2(p,q)=p-q+1.
$$
This gives a numerical cutoff with no implicit initial range. For example it applies to every $q\ge162$ and $q\le p\le2q$, and for every integer $a\ge2$ to all $p\le a q$ with $q\ge81a$ and $p\ge q$. The bound is intended for finite parameters. [Keller's Theorem 1](https://arxiv.org/pdf/2611.40068v2#page=2) gives the stronger asymptotic range $q\ge p^{1/3+\varepsilon}$ for every fixed $\varepsilon>0$ and sufficiently large $p$. This is partial progress on [ProofAtlas 457](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). Section 4 proves the separate two-sided bound $6\le\mathrm{HD}_2(12,7)\le7$.

The idea is to cap the individual probabilities in a packing linear program. Upon independent sampling, an offending pair of sets can be repaired by deleting a number of other sets equal to the excess above a threshold. Charging this excess instead of requiring no offenses makes the estimate effective even for relatively small parameters. We include numerical details for reproducibility.

## 1. A planar net with an explicit constant

For any finite nonempty point multiset and $\varepsilon>0$, at most
$$
                 \frac{147}{23}\varepsilon^{-2}
                 \tag{1}
$$
points meet every convex set containing at least an $\varepsilon$ fraction of the multiset. Here and below nets may use points outside the multiset. We give a short bisection proof of the constant.

The claim is trivial above one. Otherwise partition the $n$ points in half by sorting along one axis and take a separating line between the halves, allowing ties on the line. At every recursion node we may repeat every point twice to make the count even, preserving masses. Take the two nets recursively with parameter $12\varepsilon/7$. The recursion terminates because the parameter increases by a fixed factor.

If an $\varepsilon$-heavy set escapes both nets, its two counts $u,v$ satisfy
$$
          u+v\ge\varepsilon n,\qquad
          \max(u,v)<6\varepsilon n/7,\qquad
          uv\ge6\varepsilon^2 n^2/49 .
$$
For each of the $n^2/4$ cross pairs mark one point of its segment on the separating line, retaining multiplicities even for coincident endpoints. The heavy set contains a consecutive block of at least $L=\lceil6\varepsilon^2n^2/49\rceil$ marks in line order by convexity. Select every $L$th mark. This costs at most $49/(24\varepsilon^2)$ points. The two recursive calls contribute at most $(49/72)(147/23)\varepsilon^{-2}$. Adding proves (1).

## 2. An alteration estimate

Assume
$$
          q\ge161,\qquad 2q-2\le p\le q^2/81.
$$
Put $a=2q/3$, $s=21p/20$, $j=q-2$. Maximize the sum of weights $w_A$ subject to
$$
        0\le w_A\le1,\qquad\sum_{A\ni x}w_A\le a
        \quad\text{for every point }x.
$$
One point per realizable membership pattern suffices, so the program is finite.

We claim the maximum is less than $s$. If it is at least $s$, scale feasible weights to sum $s$ and sample each member independently with probability $w_A$. For an intersecting pair $A,B$, write $x_{AB}$ for the lexicographically first point of its intersection. Every intersecting $q$-tuple has first common point $x_{AB}$ for some two of its members. Indeed adjoin the convex strict lexicographic initial segment before the first common point and apply Helly to the resulting empty intersection. The witness uses the segment and at most two original members, which one can pad to two.

For every selected intersecting pair let $Z$ count the other selected sets containing $x_{AB}$. Mark $\max(0,Z-j+1)$ of those other sets for deletion. Deleting the union of all marks leaves no intersecting $q$-tuple, by the preceding pair certificate. Conditional on selecting the pair, $Z$ is a sum of independent indicators of total mean at most $a$. Taking $\lambda=\log(j/a)>0$ in the exponential moment estimate gives for $\ell\ge0$
$$
 \Pr(Z\ge j+\ell)\le e^{a(e^\lambda-1)-\lambda(j+\ell)}
           =e^{-I}(a/j)^\ell,\qquad
 I=j\log(j/a)-j+a.
$$
Thus the expected deletions are at most
$$
          \frac{s^2}{2}\frac{e^{-I}}{1-a/j}.
$$
The factor $s^2/2$ bounds the sum of all pair selection probabilities.

Here $a/j<7/10$, and convexity of $x\log(x/a)-x+a$ at $x=q$ gives
$$
 I\ge q(\log(3/2)-1/3)-2\log(3/2)>\frac{7q}{100}-1 .
$$
Consequently the deletion bound divided by $p$ is at most
$$
        \frac{2q^2}{81}e^{1-7q/100}<\frac1{20}.
$$
Indeed this decreases from $q=161$, where the first factor is below $650$ and the exponential below $e^{-10}<1/13000$ (use $e>8/3$). The logarithmic estimates follow, for example, from $1/2-1/8+1/24-1/64+1/160-1/384<\log(3/2)<1/2$.

The expected number remaining is greater than $s-p/20=p$, contradicting the property. This proves the claim.

By finite linear programming duality take rational optimal nonnegative $y_x,z_A$ with
$$
        a\sum_x y_x+\sum_A z_A<s,\qquad
        z_A+\sum_{x\in A}y_x\ge1 .
$$
The exceptional family $E=\{A:z_A>0\}$ has size below $s$ by complementary slackness, since $w_A=1$ for every such member in an optimal primal solution. Every other member has $y$-mass at least one. Unless all are exceptional, normalize the $y_x$ and represent the resulting rational distribution by a multiset. By (1) the nonexceptional members cost at most
$$
       \frac{147}{23}\left(\frac{s}{a}\right)^2
       =\frac{147}{23}\left(\frac{63p}{40q}\right)^2
       <\frac p5.
$$

From $E$ repeatedly pierce and remove intersecting $q$-tuples while at least $p$ members remain, at cost at most $s/q$. Extend the remaining members to $p$ within $\mathcal F$. One point then leaves at most $p-q=t-1$ unpierced. Match intersecting pairs among them maximally, leaving at most $\nu$ unmatched members, since those are pairwise disjoint. In all,
$$
        \tau\le \frac{t-1+\nu}{2}+\frac p5+\frac{s}{q}+1 .
        \tag{2}
$$
In particular $\nu<t/10$ implies $\tau<t$, since $t\ge p/2$ and $p/5+s/q+1< 9p/40$ by $q\ge161,\ p\ge320$.

## 3. Induction for large packings

We recall the family-level shift from the proof of [Keller, Proposition 1](https://arxiv.org/pdf/2611.40068v2#page=5). For $p>q\ge5$ with
$$
       q\ge2(\lfloor\log_2(p-q+1)\rfloor+1)^2+3,
       \tag{3}
$$
a $(p,q)$ family with $\tau>t$ has the $(p-3,q-2)$ property.

Indeed if a violating list $S$ of $p-3$ members exists, adjoining any three other members forces all three to intersect and $q-3$ members of $S$ to intersect. Thus $Y=\mathcal F\setminus S$ intersects by Helly. Fix an intersecting $X\subset S$ of size $q-3$. The remaining $p-q$ members of $S$ must be pairwise disjoint, since any intersecting pair there would save one point. Denote those members by $D_i$. Neither $X$ nor $Y$ can be pierced by choosing one point per $D_i$, and $X\cup Y$ cannot intersect, or $t$ points would suffice.

Apply the [Kaiser–Rabinovich theorem as stated by Keller](https://arxiv.org/pdf/2611.40068v2#page=4) to the tuples $(A\cap D_i)_i$ for each of $X,Y$. Each has a witness of size at most $(\lfloor\log_2(p-q+1)\rfloor+1)^2$ with no common point inside any $D_i$. Empty entries cause no difficulty. If needed make $p-q+1$ copies of each tuple with all empty occurrences replaced by distinct private singletons outside all genuine entries. At most $p-q$ copies overall can be served by such singletons. A witness to failure of strong intersection still gives one on the original tuples after collapsing copies.

Take both witnesses and a Helly witness of size at most three that $X\cup Y$ fails to intersect. By (3) enlarge their union to $q$ members in $X\cup Y$ and adjoin all $D_i$. An intersecting $q$-tuple uses exactly one $D_i$ and omits only one of the enlarged $q$ members, so it contains at least one entire witness in that $D_i$, a contradiction.

We prove the theorem by induction on $p$. The classical Hadwiger–Debrunner theorem handles $q>p/2+1$. Otherwise $2q-2\le p\le q^2/81$, forcing $q\ge161$ and $p\ge320$. Condition (3) holds. For $161\le q\le164$ use $p-q+1<256$, and for $165\le q\le202$ use $p-q+1<512$. For $q\ge203$ use
$$
            2(2\log_2(q/9)+1)^2+3\le q .
$$
At $203$, $203/9<2^{9/2}$ by squaring. The left derivative $8(2\log_2(q/9)+1)/(q\log 2)$ is decreasing and below one throughout.

Suppose $\tau>t$. By (2) a maximum disjoint packing has $\nu\ge t/10\ge p/20$. By the shift it has $\nu\le p-q$ since otherwise $p-q+1$ disjoint members could be extended to $p-3$ members with no intersecting $q-2$. Remove the packing. The residue has the $(P,Q)$ property with
$$
           P=p-3-\nu,\qquad Q=q-3.
$$
Indeed adjoin the packing and use that at most one of it participates in the intersecting tuple. Now $P\ge Q\ge3$ and
$$
         9\sqrt P\le \sqrt{19/20}\,q\le (39/40)q\le q-3.
$$
Induction costs at most $P-Q+1$ on the residue. Including $\nu$ points for the packing gives $t$, a contradiction. The lower bound follows from $p-q$ separated singletons and $q$ distinct disks sharing a point and missing all the singletons.

## 4. Seven points for twelve and seven

This section is independent of the numerical region above. Use [Lee's Theorem 1.1](https://arxiv.org/pdf/2612.11695#page=1), the four-point upper bound for planar $(4,3)$ families. Call a four-member subfamily of depth at most two a bad quartet, where depth is the largest size of a subfamily with a common point.

**Theorem.** $6\le\mathrm{HD}_2(12,7)\le7$. Suppose a $(12,7)$ family has $\tau>6$. Then the following conclusions hold.

* Its packing number is at most three.
* If its packing number is three, deleting **any** three pairwise disjoint sets leaves a $(4,3)$ family with piercing number exactly four. Each of the three deleted members, added back individually, raises that number to five.
* If the packing number is at most two, the family has all three properties $(5,3),(7,4),(9,5)$. In this case $\tau=7$.
* For every eight members of depth at most four, the complementary family has the $(4,3)$ property and the eight require at least three points. For packing number at most two the eight have depth exactly four and each member is omitted from some intersecting four.

Here are the details. By extension we have $\nu\le6$. A list of $n\le9$ members of depth $m$ with $n>2m$ and $n-m\ge\nu+1$ is impossible. Indeed one point and maximal matching as in Section 2 cost at most $1+\lfloor(n-m+\nu)/2\rfloor\le n-m$. The complement has the $(12-n,7-m)$ property, and $7-m>(12-n)/2+1$, so the classical theorem costs $6-n+m$.

For $\nu=6$ take six disjoint sets $D_i$. Any six members of the residue must meet in some $D_i$ by adjoining the packing. The residue has a common point $v$ by Helly. Unless it belongs to a $D_i$, project the traces $A\cap D_i$ centrally from $v$ onto a strictly separating line chosen for each $D_i$. The projected traces are compact intervals, possibly empty. Every six tuples have a common point in some coordinate, hence so do every three. Apply Kaiser–Rabinovich in dimension one, with $\lfloor\log_2(6+1)\rfloor+1=3$. One point per line hits every tuple in at least one coordinate. Lift a used point along its ray to the first point of $D_i$ on that ray. It lies in each associated $A$ by convexity since $v\in A$. Fill unused coordinates arbitrarily. This costs six.

For $\nu=5$ every seven members of the residue have six meeting by adjoining the packing. We use [Jobson, Kézdy and Lehel, Proposition 1](https://arxiv.org/pdf/2010.01228#page=2). An inclusion-minimal obstruction to becoming intersecting by one deletion has size $n>7$, depth $n-2$, and each member omitted by some maximum intersecting subfamily. The 3-uniform hypergraph of intersecting triples has these precise maximum cliques by Helly. Their intersection is empty, so that proposition gives $n\le\binom42=6$, impossible. Thus one point leaves at most one member of the residue, which must meet a packing member by maximality. Five more points suffice.

For $\nu=4$, either the residue has the $(5,4)$ property and costs two, or adjoining the four packing members to five of depth at most three gives a forbidden nine of depth at most four. For $\nu=3$ a bad quartet in the residue would similarly give a forbidden seven of depth at most three. Hence the residue costs at most four by Lee and at least four by assumption. Adding back any one packing member must raise this to five, since two more points would otherwise suffice.

For $\nu\le2$ the stated three properties follow from the forbidden lists. The complement of any eight of depth at most four has the $(4,3)$ property by adjoining the eight. Thus such an eight costs at least three. When $\nu\le2$, applying the seven-set property to these eight gives the depth and omission claims. In particular to prove $\tau\le7$ it suffices to find such an eight costing at most three. For $\nu=3$ we already have $\tau\le7$ by the residue argument.

Assume henceforth $\nu\le2$. Write $G$ for the graph on the members joining pairs of disjoint sets and $k$ for its maximum matching size. Any six members cost at most three. Indeed take an intersecting triple, then a pair among the remaining three, then one more point.

If $k\ge4$, take the eight endpoints of four matching edges. Their depth is at most four. Every point attaining four defines a binary word on the edges by the endpoints it hits. Both signs occur in each coordinate by the omission claim. If two words differ in at least three places, their two points leave at most one set.

Otherwise, after changing sign conventions, the four unit words occur. To see this translate a realized word to zero. All supports have size at most two. Two-element supports pairwise meet by the distance bound and every singleton support must meet each two-element support. With no pairs the claim follows by variation. A single pair cannot allow variation on all four letters. With at least two pairs they form a star or a triangle, the latter again excluding variation at the fourth letter. In the star all three spokes must occur, since only the center can be a singleton support. Flip the central bit to get all four unit words, using also the original zero. Now two of the positive endpoints intersect since $\nu\le2$. The unit words at the other two indices leave only those two endpoints, proving the three-point bound.

For $k=2$ or $3$ fix a maximum matching. Outside it all members meet pairwise. Unless there is a bad quartet there, Lee and the at most three points needed for the endpoints suffice. Otherwise combine this quartet with any two matching edges to make eight members of depth at most four. Each depth-four point hits two quartet members and one endpoint on each edge. As before the resulting two-bit words vary in each coordinate. They contain a complementary pair, since otherwise at most two words could occur and those would vary in at most one coordinate. Their points leave at most two quartet members, which meet.

Finally for $k\le1$ delete at most one vertex so the remaining family is pairwise intersecting. This is possible because $G$ is triangle-free and all its edges intersect one another. If two bad quartets sharing no member remain, their eight members have depth at most four. A point attaining four leaves four pairwise intersecting members which cost two points. Otherwise remove one bad quartet if present at a cost of two. Lee gives four on the rest and one point pays for the possible deleted vertex. Families smaller than four in any application of Lee can simply be pierced individually.

This proves the seven-point upper bound. The separated-singleton construction gives six as a lower bound. Whether $\mathrm{HD}_2(12,7)=6$ remains open here.
