# Counting all exchanges in a linear triple system

Let $P$ consist of the $m\ge1$ coordinate axes and one projective point $[t^T]$ supported exactly on each triple $T$ of a linear triple system. Thus distinct triples meet in at most one vertex. The coefficients on a triple are arbitrary nonzero elements of a field. Let $C(P)$ be the projective points whose ordered squares belong to the span of the ordered squares of the list. Comparisons are linear projectivities of the ambient space carrying one completion onto the other.

**Product theorem.** From the original list alone one can find positive integer pairs $(r_D,s_D)$ in polynomially many field operations and equality tests. The generating polynomial of the admissible sets of [Equivalence, §2](../SupportThree/Equivalence.md) is

$$
L_P(z)=\sum_{I\ \mathrm{admissible}}z^{|I|}
      =\prod_D(1+r_Dz^{s_D}).
$$

The sum of the $r_D$ is at most three times the number of triples. In particular the exact number of choices, including the identity, is available in polynomial time over explicit finite fields. The potentially large completion never has to be listed.

For a second list $P'$ over $\mathbb F_q$ of the same ambient dimension, let $H(P,P')$ consist of coordinate permutations that carry the source to the target after suitable invertible diagonal scaling. Write $c$ for the number of source components, counting isolated coordinates. If $a(A)$ counts the axes sent to triple points by a projective comparison $A$, then

$$
\sum_{A:C(P)\to C(P')}z^{a(A)}
 =|H(P,P')|(q-1)^{c-1}L_P(z).
$$

At $P'=P$ and $z=1$ this gives the projective automorphism group order. The permutation factor can still involve general graph isomorphism. We prove below that for unary field sizes the count of projective comparisons and the count of graph isomorphisms reduce parsimoniously to each other. For binary field sizes we give restricted accepting counts even for thresholds on the number of actual comparisons.

## 1. The exchange rules

We use the unique factorization from [Equivalence](../SupportThree/Equivalence.md), based on [intrinsic recovery](../SupportThree/Matching.md). Every comparison has a unique expression $M R_I$, where $M$ is a projective monomial comparison of the original lists. The set $I$ of active vertices satisfies the following conditions.

1. Every triple has zero, one or three active vertices.
2. Each active $i$ has exactly one triple $C_i$ on which it is the only active vertex. Call this its boundary triple.
3. Put $w_i=t^{C_i}/t_i^{C_i}-e_i$. On every fully active triple $T$ we have $\sum_{i\in T}t_i^T w_i=0$.

The map $R_I$ sends $e_i$ to $-e_i-w_i$ at active vertices and fixes all other basis vectors. It interchanges axis $i$ and the point on $C_i$ and fixes every other listed point projectively. In particular these exchanges are disjoint transpositions on the list. An admissible set means any set satisfying the three conditions. A nonempty one is connected if its active vertices are connected by fully active triples. A singleton counts as connected. Splitting into these connected components preserves admissibility because every fully active triple stays together and every boundary triple keeps its unique active vertex in the corresponding component.

The finite-field comparison formula now follows once we prove the product theorem. For a fixed feasible permutation the possible scalings differ by a diagonal map constant on each source component, since all three coordinates on each triple have to scale together. There are $(q-1)^{c-1}$ choices modulo global scalars. A monomial map preserves the distinction between axes and triples, so the statistic $a(MR_I)$ equals $|I|$.

## 2. A single exchange determines its connected set

A four-point circuit is a minimally dependent set of four listed points. The possibilities are a triple point with its three axes, or four triple points meeting pairwise at six distinct vertices with coefficients permitting a dependence. Indeed two triple points have at least four coordinates exclusive to one of them, too many for two axes to cancel. Three triple points each have an exclusive coordinate, too many for one axis. With four triple points each coordinate of each triple must be shared and linearity forces three distinct meetings with the other triples. With a single triple point its three axes are forced. The latter circuit will be called the original circuit of that triple.

Suppose an admissible set exchanges $i$ and $C_i$. Write $d_i$ for the number of triples through $i$. Axis $i$ lies on precisely $d_i$ four-point circuits, so the point on $C_i$ does also. One is its original circuit. Each other triple $T=\{i,j,k\}$ through $i$ is fully active. Its original circuit maps under $R_I$ to the four triple points

$$
T,\quad C_i,\quad C_j,\quad C_k.
$$

These $d_i-1$ circuits are distinct and exhaust the remaining possibilities. Among the three other triples in such a circuit only $T$ meets $C_i$ at $i$. Consequently for a specified $T$ there is exactly one circuit of four triple points containing $C_i,T$. Its remaining two triples are distinguished as $C_j,C_k$ by their intersections with $T$.

Starting at any incident pair $(i,C)$, prescribe $C_i=C$. For every other triple through each prescribed vertex require the unique four-triple circuit just described, and prescribe the two forced partners. Reject if uniqueness or consistency fails. Process each prescribed vertex once. Finally test the full exchange rules on the prescribed vertices, including the actual coefficient equalities and the prescribed boundary triples. Each newly prescribed vertex was joined by a fully active triple, so a successful result is connected. If a connected admissible set contains the initial exchange, every prescription is forced in it and all its vertices are reached. Thus two connected sets sharing even one identical exchange coincide.

There are three initial pairs per triple. Testing all four-subsets of the original list for circuits and removing duplicate outputs gives all connected choices in polynomial time.

## 3. Conflicts are equivalence classes

For a connected choice $U$ write $C_i^U$ for its boundary triple at $i$. Its exchange at $i$ has two endpoints, the axis $i$ and the point on $C_i^U$. Two distinct choices conflict if their exchanges share any endpoint. We prove a stronger local statement.

**Lemma.** If $U,V$ conflict, every exchange of $U$ shares exactly one endpoint with the exchanges of $V$.

An exchange of $U$ cannot share both endpoints. If $i$ is active also in $V$, the boundary triples at $i$ differ by §2, so $C_i^U$ is fully active in $V$ and its point is fixed there.

Call an exchange touched if it shares an endpoint. We show that being touched propagates across any fully active triple $T=\{i,j,k\}$ of $U$.

First suppose $i$ is active in both. If $T$ is fully active in $V$, all three exchanges are touched. Otherwise $T=C_i^V$, so $j,k$ are inactive in $V$. The four-triple circuit of §2 shows that $C_j^U,C_k^U$ each meet $C_i^U$ at a vertex active in $V$, since $C_i^U$ is fully active there. Each therefore contains one active vertex and one inactive vertex of $V$. It must be a boundary triple of $V$, touching the respective exchange.

Now suppose $i$ is inactive in $V$ but $C_i^U$ is a boundary triple of $V$ at $x$. In the four-triple circuit, $C_j^U,C_k^U$ meet $C_i^U$ at its two vertices other than $i$. Say $x$ belongs to $C_j^U$. The unique boundary triple at $x$ in $V$ is already $C_i^U$, so $C_j^U$ is fully active in $V$. Thus $j$ is active in both choices and the first case applied at $j$ finishes the propagation. Connectedness proves the lemma.

Each shared endpoint pairs one exchange of $U$ with one of $V$. Applying the lemma in both directions gives a bijection, hence $|U|=|V|$.

For transitivity let $U,V$ conflict and $V,W$ conflict, with three distinct choices. Take any exchange $(i,C_i^V)$ of $V$. Each of $U,W$ touches it. If they touch the same endpoint they conflict. Otherwise say $i$ is active in $U$ and $C_i^V$ is a boundary triple in $W$. Then $C_i^V$ is fully active in $U$, so its active vertex in $W$ is active in $U$ too. This again gives conflict. Consequently conflict together with equality partitions the choices into classes $D$. Let $r_D$ be their sizes and $s_D$ the common number of exchanges in a member.

## 4. Independence and the product

Distinct components of an admissible set have disjoint exchange endpoints. Conversely take any collection of connected choices with pairwise disjoint endpoints. Their active vertices are disjoint. A triple meeting two choices could not be fully active in either one. It would have to be a boundary triple in both, giving a shared endpoint. Thus every triple meets at most one choice, the rules persist in the union, and the chosen sets are exactly its connected components. This proves the product theorem by choosing no member or one member from each class. The empty product is one.

All coefficients are bounded by $2^m$ because the choices encode distinct vertex subsets. They can be obtained by ordinary polynomial multiplication up to degree $m$. For instance with unit entries in odd characteristic there is no fully active triple, since a meeting of two boundary triples would contribute two to the required zero sum. Each triple with $r$ degree-one vertices then contributes $1+rz$. The general formula allows connected choices of size greater than one.

## 5. Parsimonious count equivalence for unary field sizes

Suppose $q$ is fixed or given in unary, with the field explicitly represented. We construct a pair of graphs whose isomorphisms are in bijection with projective comparisons. The reverse direction uses the connected unit-entry family of [Graphs, §6](../SupportThree/Graphs.md), which realizes each graph isomorphism by exactly one projective comparison.

First encode just the projective monomial maps as isomorphisms of finite colored relational structures. Keep the coordinate set with its triple relation. For **every** ordered pair $(i,j)$, including equal indices, attach a fiber of elements $(i,j,x)$ indexed by $x\in\mathbb F_q^\times$. Record its ordered endpoints by two relations. Within each fiber color the ordered pair of entries $x,y$ by $y/x$. Also record all triples of fiber elements

$$
((i,j,x),(j,k,y),(i,k,xy)).
$$

Whenever $i\ne j$ lie in a triple $T$, mark the element of their fiber with entry $t_i^T/t_j^T$. Linearity makes this unambiguous.

Over a coordinate permutation $\pi$ a fiber map must multiply entries by a constant $b_{ij}$, by the ratio colors. The ternary relation requires $b_{ij}b_{jk}=b_{ik}$ for every $i,j,k$. These solutions are exactly $b_{ij}=d_i/d_j$, with $(d_i)$ unique up to one common scalar, as seen by fixing $k$. The marks require

$$
\frac{d_i t_i^T}{d_j t_j^T}
  =\frac{t'^{\pi T}_{\pi i}}{t'^{\pi T}_{\pi j}}
$$

on each triple. This is precisely the monomial comparison condition. The use of all ordered pairs retains the relative scalings of disconnected components while removing the global scalar.

For each source class $D$ adjoin to **both** structures a separately colored directed cycle of length $1+r_D$. Use different colors for distinct cycles. The rotations give exactly $1+r_D$ choices independently, with a two-cycle having both directed edges. Match the rotations in a fixed order to the empty choice and the connected choices in that class. The product theorem now gives the bijection, even when the comparison set is empty.

For clarity, replace every relation tuple by a vertex colored by its relation and one intermediate vertex for each position, colored by position. Join each intermediate vertex to the tuple and to the element in that position. Use disjoint color types for elements, tuples and positions. Record unordered triples by all ordered versions. Every structure isomorphism extends uniquely and every colored graph isomorphism restricts to one. Finally number the colors consistently starting at one and attach to every vertex of color $h$ three pendant paths of lengths $1,2,h+2$. The old vertices are exactly those of degree at least three. The three lengths distinguish the attached paths and determine the color, giving unique extension again. All sizes are polynomial in the stated regime.

## 6. Restricted counts for thresholds over binary-encoded fields

Allow arbitrary triple coefficients over an explicit finite field with binary prime and a dense defining irreducible polynomial. Fix a set of allowed values of $a(A)$ given by a bit mask on $0,\ldots,m$, possibly all values. Given a positive binary integer $B$, consider the assertion that at least $B$ projective comparisons satisfy this mask.

**Threshold theorem.** This assertion belongs to every restricted-count class $\mathrm{RC}_T$ in [Targets](../IsomorphismAndRestrictedCounts/Targets.md) under its printing hypothesis. Namely, for positive unary $u,v$ one must be able to print in polynomial time $u$ positive elements of $T$ whose binary lengths start at least at $v$ and increase by at least $v$ at each step. In particular the verifier can have zero accepting words on negatives and $2^p-1$ on positives for some prime $p$. These are auxiliary counts.

Let $D$ be $(q-1)^{c-1}$ times the sum of the permitted coefficients of $L_P$. This is a known polynomial-bit integer. Reject outright if it vanishes. Let $H=H(P,P)$ and $X=H(P,P')$. Membership of a permutation in either set is polynomial-time testable. Check the triple permutation and propagate the required ratios of the diagonal entries from one chosen vertex per component, rejecting conflicts. This only uses field arithmetic. Composition and inversion of monomial maps show that $H$ is a permutation group and that a nonempty $X$ is a single coset $gH$. The question is therefore whether $X$ is nonempty and $D|H|\ge B$.

Use the permutation subgroup records of [Targets, §3](../IsomorphismAndRestrictedCounts/Targets.md). Guess a subgroup $K\le H$ in its canonical stabilizer-chain table and $g\in X$ least in $gK$. Require $D|K|\ge B$. Score the record by $\lfloor\log_2|K|\rfloor$. The table uses the least representatives for successive point images in a fixed point order. The permutation-group procedures cited there reconstruct it from generators, check least coset representatives and compute the order in polynomial time. Checking membership in $H$ on the generators suffices. Pad uniquely.

No record can pass on a negative instance. On a positive instance $K=H$ passes with exactly one least representative of $X$. Every proper subgroup has order at most half as large, so the highest nonempty score has exactly one record. There are at most $1+\lfloor\log_2(m!)\rfloor$ score rows.

For completeness let $c_i$ be the number of passing records at score $i$, using $b$ bits per record, and let $s$ be the last score index. Pick targets $t_0,\dots,t_s$ from the printing hypothesis with $t_{i+1}\ge(1+2^b)t_i$. Begin with a test rejecting on a domain of size $t_0$. At step $i$ retain the preceding test on its domain of size $t_i$ and add $2^b$ copies of that domain indexed by the record words. In a copy require a passing record at score $i$ and rejection by the preceding test on the given index. Pad by rejection to size $t_{i+1}$, using $(1+2^b)t_s$ as the last output domain size. The test uses only one recursive call per step and all domain indices have polynomial bit length. Binary words outside the domain are rejected. If the preceding count was $f$, the new count is $f+c_i(t_i-f)$. All counts remain zero on negatives. The highest occupied row $j$ on a positive input resets the count to $t_j$, and later rows preserve it. This proves the theorem.
