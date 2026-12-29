# The planar Hadwiger–Debrunner number for fourteen and eight

**Theorem.** For every integer $t\ge7$,
$$
                         \mathrm{HD}_2(2t,t+1)=t .
$$
If in every fourteen members of a finite family of at least fourteen nonempty compact convex sets in the plane some eight have a common point, then seven points pierce the family.

We use the notation, lower bound and lexicographic induction of [Boundary](Boundary.md). That note gives a separate shorter route from $t=8$ onward. Its induction applies unchanged starting at seven. Here we prove the base case $t=7$. The main inputs are the classical strict Hadwiger–Debrunner theorem, [Lee's four-point upper bound for the planar $(4,3)$ property](https://arxiv.org/pdf/2612.11695#page=1) and the deletion and projection arguments in Boundary.

The main step turns a hypothetical counterexample into a set of binary words. Each letter records which end of a disjoint pair contains a point. Constraints on five and nine sets then bound how these words can differ.

## 1. Reductions

Write $\mathcal F$ for the family and $\nu$ for the largest number of pairwise disjoint members. Suppose $\tau(\mathcal F)>7$. We have $\nu\le7$ by extension to fourteen members. The depth of a list is the greatest number of its members containing a single point. Lists use distinct members.

For a list $E$ of size $n\le11$ and depth $m$ with $n>2m$, put $s=n-m$. Then $\tau(E)>s$. Otherwise the complement has the $(14-n,8-m)$ property by adjoining $E$, where $8-m\ge3$ and $8-m>(14-n)/2+1$. The classical theorem would give a cost of $7-s$ on the complement. In particular such a list is impossible if $s\ge\nu+1$, since taking a depth-$m$ point and matching intersecting pairs maximally costs at most $1+\lfloor(s+\nu)/2\rfloor\le s$.

Take a packing of $\nu$ pairwise disjoint members and call its complement $\mathcal R$.

* For $\nu=7$, adjoining the packing to any seven members of $\mathcal R$ forces the latter to meet inside a packing member. The full packing argument in [Boundary](Boundary.md) applies, since $7\ge\lfloor\log_2(7+1)\rfloor+1$.
* For $\nu=6$, every eight members of $\mathcal R$ contain seven meeting. The deletion argument of Boundary applies with $T=1$, since a minimal obstruction of size greater than eight would have size at most $\binom42=6$ by [Jobson, Kézdy and Lehel, Proposition 1](https://arxiv.org/pdf/2010.01228#page=2). The packing and the possible one exception cost at most six by matching, and the rest cost one.
* For $\nu=5,4,3$, respectively, test $\mathcal R$ for the $(5,4),(7,5),(4,3)$ property. Success costs at most two, three or four there by the classical theorem or Lee. Failure gives a forbidden list by adjoining the offending five, seven or four sets to the packing. Respectively $n=10,11,7$ and $m\le4,5,3$.

Consequently $\nu\le2$. Every nine members have depth at least five, every seven have depth at least four and every five have depth at least three, by the same removal argument. Call four members of depth at most two a **bad quartet**. Every family without a bad quartet is pierced by four points by Lee, or trivially for size below four.

**Ten-set test.** Whenever ten members $E$ have depth at most five, they have depth exactly five, and each member is omitted by some intersecting five in $E$, by considering the other nine. Moreover $\tau(E)>3$, because $\mathcal F\setminus E$ has the $(4,3)$ property. Thus it suffices to construct any such $E$ pierced by three points.

Let $G$ be the graph on $\mathcal F$ whose edges are **disjoint** pairs, and $k$ its maximum matching size. Endpoints of different matching edges need not be disjoint as planar sets. The graph is triangle-free since $\nu\le2$.

## 2. At most one matching edge

Use the extremal pair operation of [Boundary](Boundary.md). Choose an intersecting pair whose lexicographically first common point is largest. Discard the sets containing that point. No member left can meet the intersection of the pair, by Helly as proved there.

For $k=0$, perform this operation three times. If a pair is unavailable, at most two sets remain. If there is no bad quartet left, Lee and the three selected points suffice. Otherwise take the three pairs and a surviving bad quartet as $E$. A point in both members of a pair, taking the earliest such pair, meets at most one member of each earlier pair and none of the later members. It has depth at most four. All other points have depth at most $3+2=5$.

Take any intersecting five. The other five are pairwise intersecting. Three of them have a common point and the last two meet. This contradicts the test.

For $k=1$ use a different choice of ten members. The edges of $G$ all share a vertex $u$, since the graph is triangle-free and contains no two independent edges. Take an edge $(u,w)$. If its complement contains two bad quartets sharing no members, combine them with $u,w$ to form a new $E$. Its depth is at most $1+2+2=5$. Every intersecting five uses one of $u,w$, so omitting $w$ in the ten-set test forces $u$ to occur. The remaining five are pairwise intersecting and again cost two.

Otherwise remove one bad quartet outside the edge if one exists. The quartet together with $u,w$ costs at most three points by the six-member lemma in [Boundary](Boundary.md), since every five contain an intersecting triple. With no quartet the edge alone costs two. In either case Lee gives at most four on the residue.

## 3. Two matching edges

Here $G$ is bipartite. A five-cycle contradicts the five-set bound, and a longer odd cycle contains three matching edges. By the bipartite matching theorem there is a vertex cover $\{u,v\}$. Fix it. Any matching of size two can be written $(u,a),(v,b)$, as it must use both cover vertices on different edges. We may use **any** such matching.

Apply the extremal pair operation once on the pairwise intersecting family outside the four endpoints. If no bad quartet then remains, the four endpoints cost at most two points, which with the extremal point and Lee suffices. Indeed each color class on these four endpoints has two vertices, corresponding to intersecting sets. Otherwise let $A$ consist of the extremal pair and a surviving bad quartet. It has depth at most three. With the four endpoints this gives an $E$ of depth at most five.

Every intersecting five in $E$ uses a triple in $A$ and one endpoint of each matching edge. It cannot use $u,v$ together. Otherwise the remaining five are pairwise intersecting and cost two as before. Omitting $a$ and then $b$ shows that both choices $u,b$ and $a,v$ occur. Thus for **every** such matching, $v$ meets $a$ and $u$ meets $b$.

The triples in $A$ for the two choices must all be the same triple $T$. Indeed two different triples, one with each choice, leave at most two members of $A$ and those meet. Write $C=A\setminus T$. We have piercing points for $T$ together with $u,b$ and for $T$ together with $a,v$.

The three members of $C$ cannot meet, or these two points and one more would suffice. Neither $u$ nor $v$ can meet two members of $C$ jointly. For example, if $u$ did, use that point, the point for $T,a,v$, and the intersection of $b$ with the remaining member of $C$. Applying the five-set bound to $C\cup\{u,v\}$ therefore gives $c\in C$ with $u,v,c$ intersecting.

Every intersecting five using $a,b$ must contain $c$. Otherwise use that five, the point for $u,v,c$ and the remaining pair in $A$. For each member of $T$ some five omits it, necessarily using $a,b$. If every such five used two members of $T$, then $a,b,c$ would meet jointly with every pair from $T$. As $T$ intersects, Helly would give depth six. Hence some five uses $a,b,c$, another member of $C$, and one member of $T$.

The five left over are $u,v$, a member $s$ of $C$ and two members of $T$. The set $s$ must miss both $u$ and $v$. If it meets one, the other meets the two remaining members of $T$ jointly. Now change the matching to $(u,s),(v,b)$. The conclusion valid for every matching requires that $v$ meet $s$, a contradiction.

## 4. Words from disjoint pairs

For a matching of length $r$, a point meeting one member of each pair specifies a word of length $r$ by the choices of endpoints. The distance of two words is their number of differing coordinates. A collection of words **varies in every coordinate** if each sign occurs at each position.

We need a small observation. For $r\ge3$, a collection varying in every coordinate and of diameter at most two contains, after relabeling the two endpoints in some positions, all $r$ unit words and at most the zero word in addition, with just one exception. The exception for $r=3$ is the four words of even parity up to relabeling.

Indeed translate an attained word to zero by flipping bits. The supports have size at most two. The two-element supports pairwise intersect, and every singleton support meets each two-element support. With no pairs all units occur. A single two-element support cannot give variation outside it. Two or more such supports either form a triangle, giving exactly the exception, or are a star through one index $a$. Then the only possible singleton is $\{a\}$, and every pair $\{a,j\}$ for $j\ne a$ must occur. Flipping bit $a$ gives the asserted unit words, whether or not the new origin occurs.

## 5. Three or four matching edges

Fix an arbitrary maximum matching with $k=3$ or $4$. Its endpoints can be pierced by three points. For six endpoints use the six-member lemma in [Boundary](Boundary.md), since every five contain an intersecting triple. For eight endpoints every seven contain an intersecting four. The words on the four edges therefore vary in every coordinate, by omitting the opposite endpoint. Two words at distance at least three leave at most one endpoint. Otherwise use the observation above. Some two of the four positive endpoints meet since $\nu\le2$. The two unit words at the other indices cover everything except those two.

The family outside the matching is pairwise intersecting and must contain a bad quartet $B$, or we could finish with Lee. Take **any three** of the matching edges and combine their endpoints with $B$ as $E$. The depth is at most $3+2=5$. Every intersecting five selects a three-bit word and a pair of members of $B$, called its selected pair. All words below in this section refer to these fives unless noted otherwise.

The ten-set test implies variation in every coordinate and omission of each member of $B$ by at least one five. The complement of a realized word cannot even occur on the three matching edges alone. Otherwise these two points and the intersection of the remaining two members of $B$ suffice. Hence the diameter is at most two.

### A star without the opposite triple

Suppose the three unit words occur. Write $P_i,N_i$ for the positive and negative endpoints. Words with two positive signs are impossible even on the matching edges alone, being complementary to a unit word. First suppose also that the three positive endpoints have no common point.

For any member $b$ of $B$ consider the five sets
$$
                 b,P_1,P_2,P_3,N_j .
$$
Every intersecting triple there uses $b$, since $P_j$ misses $N_j$ and the words with two or three positives are impossible. Thus $b$ cannot miss two positive endpoints individually. Indeed take $j$ to be the remaining index. Moreover, if $b$ does not meet any two positive endpoints jointly, it must meet $N_j$ for every $j$.

Choose one five for each unit word. Their three selected pairs cannot cover all four members of $B$, since the three points already cover the matching endpoints. If the pairs are not identical, their union has size three. Let $b$ be the missing member. Every two different selected pairs leave, with their two unit words, just $b$ and the positive endpoint at the third index. These must be disjoint, by the ten-set test. At least two comparisons have different pairs, making $b$ miss two positive endpoints, a contradiction.

Thus all three unit words always select the same pair, say $\{c,d\}$. Write the remaining members of $B$ as $a,b$. Some five omits $c$, hence the zero word occurs and we can name the two members so that some zero word selects $a$. If $b$ meets two positives jointly, that point, this zero word and the remaining unit word cover $E$. Otherwise $b$ meets every $N_j$ by the preceding five-set argument.

Apply the five-set bound to $a,b,P_1,P_2,P_3$. A triple containing $a,b,P_i$ suffices with the other two unit words. A triple containing $a$ and the positives other than $P_j$ suffices with the unit word at $j$ and a point of $b\cap N_j$. All other possibilities have already been excluded.

### Changing the matching

It follows that for any three chosen matching edges, every two endpoints on different edges meet. In the parity case all two-coordinate projections are full. In the unit-word case the three positives must now meet on the matching edges alone, supplying the only missing two-coordinate combinations. This does not require that their point also meet two members of $B$.

The conclusion holds for **every** maximum matching, because the argument began with an arbitrary one. Consequently a member outside a maximum matching can miss endpoints on at most one of its edges. Otherwise replace one such edge by the edge joining this outside member to the endpoint it misses, keeping the other edges. The new maximum matching has a disjoint pair across two edges.

In the unit-word case with the three positives meeting, the zero word cannot occur among the fives. The preceding comparison of three selected pairs still shows that any nonconstant choice would make one outside member miss endpoints on two matching edges. A constant choice for all fives contradicts omission of each member of $B$.

In the parity case fix one five at each of the four words. Two distinct words differ at exactly two coordinates. If their selected pairs differ they must overlap, or the two points leave just one endpoint. Hence they leave one member $b$ of $B$ and the opposite endpoint at the agreeing coordinate. Those two must be disjoint. The other two parity words contain that endpoint, so their selected pairs omit $b$ as well. Thus there is a unique omitted member across this choice of four pairs. Every comparison with differing pairs must use this same $b$, so all such comparisons agree at the same coordinate, by the change of matching argument. The two comparisons agreeing there form a perfect matching on the four words. Its complement is connected, so all selected pairs are identical after all. Since the choices were arbitrary, every five selects the same pair, again contradicting omission. This finishes both matching sizes.

## 6. At least five matching edges

Take as $E$ the ten endpoints of any five matching edges. The words of the intersecting fives vary in all five coordinates. Distance at least four gives a cover by two points and at most one extra point. For diameter at most two the unit words occur after relabeling. Some three of the positive endpoints meet by the five-set bound. With the unit words at the remaining two indices this gives a cover.

It remains to treat diameter three. Any two words at distance three force the two endpoints they leave to be disjoint. Normalize a farthest pair, in coordinate order $a,b,c,i,j$, as
$$
                     x=00000,\qquad y=11100 .
$$
Write $a_0,a_1$ and so on for the endpoints. Thus $i_1$ misses $j_1$. Choose words $z,w$ ending in $10,01$ respectively, possible by variation and this disjointness. Their first three positions have weights one or two by distance to $x,y$. These prefixes differ in at most one bit by distance to each other.

If their weights coincide the prefixes agree. Flipping the first three bits and interchanging $x,y$ if necessary, we can assume the common prefix is $100$. The pairs $y,z$ and $y,w$ force $a_0$ to miss both $j_1$ and $i_1$, contradicting $\nu\le2$.

Otherwise permuting coordinates and interchanging $z,w$ together with $i,j$ as needed gives
$$
                     z=10010,\qquad w=11001 .
$$
Now $y,z$ force $a_0$ to miss $j_1$, $x,w$ force $c_1$ to miss $i_1$, and $z,w$ force $a_0$ to miss $c_1$. Thus there are no intersections across
$$
                       \{a_0,i_1\},\qquad\{c_1,j_1\}.
$$
Adjoin $b_0$ and $b_1$ in turn to these four members and use the five-set bound. A triple $a_0,i_1,b_0$ would suffice with $y,w$. A triple $c_1,j_1,b_1$ would suffice with $x,z$. Otherwise we obtain the two triples $a_0,i_1,b_1$ and $c_1,j_1,b_0$. The remaining four members $a_1,i_0,c_0,j_0$ intersect by Helly. Their triples omitting these members in order are witnessed by $x,z,y,w$, respectively.

This final contradiction proves the base case and hence the theorem. The argument does not determine the smaller boundary values in general or the full set of parameters asked for in [ProofAtlas 457](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).
