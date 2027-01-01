# The tripod constant of the middle Johnson graph on eight points

[Justin Bronder, Open Problem 7.2](https://hexagonmath.org/pdf/2612.12801v1#page=14) asks for the tripod value of $J(8,4)$. We prove

$$
\boxed{L(J(8,4))=\frac{1728}{5}.}
$$

The same example answers the attainment part of Open Problem 7.3 negatively for invariant moment relaxations of the unrestricted problem.

The vertices of $J(n,k)$ are the $k$-subsets of an $n$-set, adjacent for intersection size $k-1$. A tripod assigns each vertex to one of three leaves. Distances on one leaf vanish and distances between leaves are sums of their nonnegative arm lengths. Normalize the distance matrix $D$ by $2p^\top Dp\le1$ for every probability vector $p$. The objective is the sum of distances over unordered edges.

## Restriction to stars

For each ground point its star of four-sets is an induced $J(7,3)$. Restriction preserves feasibility since a probability on a star extends by zero. Each edge lies in three stars. The bound $L(J(7,3))\le648/5$ of Bronder's Theorem 3.4, proved by hand in [the seven-point argument](Tripod.md), gives $3L(J(8,4))\le 8\cdot 648/5$. Equality requires the same tripod to work in all eight stars.

## Coloring four-sets

Use two copies $U,V$ of the additive group $E=\mathbb F_2^2$. Fix a linear automorphism $M$ cyclically permuting the three nonzero vectors, for instance $M(x,y)=(y,x+y)$. The direction of a pair is the sum of its two points. Complementary pairs within a copy have the same direction. Use colors $A,B,C$, identifying subsets of either copy with their coordinates when applying $M$.

1. Color the two whole copies $A$.
2. Color $(U\setminus\{u\})\cup\{v\}$ by $A$ if $v=Mu$ and by $B$ otherwise. Use the same test for $\{u\}\cup(V\setminus\{v\})$.
3. For a union of pairs $I\subset U$, $J\subset V$, use $C$ if their directions agree. For different directions use $B$ if $J=M(U\setminus I)$ and $A$ otherwise.

The last exceptional test always gives different directions because $M$ fixes no nonzero vector.

Each triple determines a clique of five extensions to a four-set. The eight triples inside one copy have counts $(2,3,0)$ in order $A,B,C$, by rules 1 and 2. All other triples have counts $(2,2,1)$.

Indeed take $I\cup\{v\}$ where $I$ is a pair in $U$. Among its two extensions of type three plus one the number colored $A$ is the indicator of $v\in M(U\setminus I)$. Of the three extensions by a second point of $V$, one has matching direction and receives $C$. Exactly when the indicator is one, one of the other two receives $B$, since then the required pair $M(U\setminus I)$ contains $v$. The total number colored $A$ is therefore two in either case. For a pair $J$ in $V$ and a singleton $u$ in $U$ the identical argument uses $M^{-1}(V\setminus J)$, since $J=M(U\setminus I)$ is equivalent to $I=M^{-1}(V\setminus J)$.

## Attainment

The triple cliques partition the edge set. The counts between colors are

$$
(e_{AB},e_{AC},e_{BC})=8(6,0,0)+48(4,2,2)=(240,96,96).
$$

Take arms $12/25,12/25,3/25$. The distances are $24/25,3/5,3/5$. At fixed mass $t$ on $C$ the quadratic form is largest when the other two masses agree. Hence

$$
2p^\top Dp\le\frac{24}{25}(1-t)^2+\frac{12}{5}t(1-t)
=1-\frac{36}{25}(t-1/6)^2.
$$

The objective is $240(24/25)+192(3/5)=1728/5$, proving equality. Each star itself meets the seven-point bound.

## All maximizers

In fact **there are exactly 1680 maximizing tripod distance matrices on the labeled vertex set**, forming one orbit under $S_8$.

Every star must attain equality. In one star order the colors so that the counts are $(90,36,36)$ by the seven-point theorem. The test probability $(5/12,5/12,1/6)$ has coefficients $4p_i p_j$ proportional to these counts, so the normalization test is tight. At this interior maximum each row potential $(Dp)_i$ equals $1/2$ on the three leaves. Solving gives precisely the distances $24/25,3/5,3/5$. Thus all stars identify the same two long-arm colors and the same short-arm color $C$. By [the equality argument](Tripod.md), every star sees a Fano plane with one line deleted in color $C$. Each triple has either one or zero $C$ extensions. In the former case the remaining split is two and two, and in the latter the split is two and three, because all individual clique bounds in that argument are tight.

Call triples without a $C$ extension holes. At any point the holes through it give the edges of a triangle on the other points after that point is removed. It follows that the holes are precisely the internal triples of two disjoint four-sets $U,V$. Indeed if the triangle at $x$ is on $y,z,w$, the triangle at $y$ already contains edges $xz,xw$ and hence $zw$. This fills all four faces and exhausts the holes at those four points. The rest give the second four-set.

Color $C$ now uses only unions of pairs. For any pair $I$ in $U$ the pairs in $V$ completing it to color $C$ form a perfect matching by the unique extension at mixed triples. Also if $I\cup J$ has color $C$, so do the unions obtained by complementing either pair, by the same matching property applied in both directions. This gives a bijection of the three matchings on each side. We can label the two copies of $E$ so that this bijection identifies equal directions, since the linear automorphisms permute the three directions arbitrarily.

The triples having an odd number of $A$ extensions have even incidence at each pair, since each $A$ four-set through that pair contributes twice. Only holes can be odd, so the four internal triples in a copy have identical counts of $A$ extensions. Consequently for each missing point $u$ the number of $v$ giving color $A$ on $(U\setminus\{u\})\cup\{v\}$ is a constant $r_U$. Define $r_V$ analogously. Count incidences of $A$ extensions with mixed triples of type two plus one. Writing $N$ for the number of $A$ four-sets of type two plus two gives $48=12r_U+2N$ and analogously $48=12r_V+2N$. Thus $r_U=r_V$.

This common number cannot be two. Moving both whole copies to $C$ would then give exactly one $C$ and two of each other color through every triple. Restricting to a star would contradict the impossibility of a balanced split outside a Fano plane. By interchanging $A,B$ we can therefore assume the common number is one, which also forces both whole copies to have color $A$. Let $\pi(u)$ be the unique $v$ giving $A$ in the definition of $r_U$.

For a fixed pair $I$ of direction $h$ in $U$, the pairs $J$ in $V$ of directions different from $h$ form a four-cycle, bipartite with parts the two pairs of direction $h$. Select those edges $J$ with $I\cup J$ colored $B$. At $v$ the selected degree equals the multiplicity of $v$ among the two images under $\pi$ of points outside $I$, by the mixed triple count. Thus the two selected degrees in total must be split evenly across the bipartition. There is exactly one selected edge, joining the two images. In particular $\pi$ sends every pair to two distinct points of a different direction, and $J=\pi(U\setminus I)$ is the unique choice giving $B$. The reverse rule from $V$ therefore uses $\pi^{-1}$, since its images of every pair are determined by these same selected edges.

Every permutation between the two copies is affine, since translating the image of zero to zero leaves a permutation of the three nonzero vectors and these all act linearly. The linear part must cycle the directions. Conversely, translating coordinates on $V$ and simultaneously relabeling the directions on both sides reduces either cycle to our construction. This proves the orbit assertion.

There are $\binom84/2=35$ unordered choices of the two copies. Fix an order for each choice. There are six matching bijections and, once these are fixed, $4\cdot2=8$ choices of the affine permutation. All data are recovered from the metric, since the holes identify the two copies and our color convention distinguishes the two long-arm classes. This gives $35\cdot6\cdot8=1680$ matrices.

## An implication for invariant moments

Take any star, delete its common point and average the point evaluations at its tripod metric over the relabeling group $S_7$. This is an invariant probability law on feasible Ptolemaic metrics. A quadruple on three leaves has a repeated leaf, so two opposite products agree and the third vanishes. Consequently every moment truncation of this law satisfies positivity on squares and all valid localized products within the degree bound. The objective remains $648/5$.

This exceeds Bronder's invariant metric value $1575(8-3\sqrt 2)/46$ (equivalently $23625\sqrt 2>33192$). Thus no degree, including four, can lower a symmetry-reduced relaxation of the unrestricted problem to the invariant metric value. This conclusion does not apply if one imposes pointwise invariance equations on the distances. It leaves separate the question of a strict drop below $525/4$ at degree four.
