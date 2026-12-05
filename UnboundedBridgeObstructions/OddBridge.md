# Face-minimal bridge failures in every odd dimension at least nine

For each even integer $k\ge 4$, the coloring below has dimension $k+5$. Both fibers satisfy ordinary delta exchange through distance three, the full cube fails the three-face bridge property, and every proper coordinate face has the bridge property.

Write a vertex as $(t,h,\ell)$ where $t$ is a single bit, $h$ is a word on $k$ coordinates, and $\ell$ is a word on four coordinates. Write $T$ for the all-ones high word, and set $p=4$, $q=11$ as low words in binary. Thus $p$ and $q$ are antipodal odd words. Denote a flip of coordinate $i$ by addition of $i$.

The red support is the union of the following sets.

| Set | Red vertices |
|---|---|
| $P_0$ | $(0,0,p)$ |
| $P_1$ | $(1,h,p)$ for odd $h$ |
| $Q$ | $(0,h,q)$ for even $h$ |
| $R$ | All odd vertices with $h=T$ |
| $M$ | $(0,T+i,q+j)$ for each high axis $i$ and each low axis $j$ |

Every red vertex has odd parity. Distinct red vertices at distance at most three are at distance two and can exchange directly to the target. For blue, if the prescribed single flip gives red, a second differing coordinate exists and any such flip gives even parity, hence blue. This proves both ordinary exchange hypotheses.

## Bridges with two red parents

In any restricted face, each red vertex is cut-adjacent to all of its even neighbors in that face. Odd blue vertices are isolated. Thus red-red reachability is given by the graph on red vertices with edges at Hamming distance two. A blue pair at distance two can fail only if both endpoints are even and have red neighbors in their component. Call the chosen red neighbors the parents. A common red neighbor gives a direct bridge. A common direction to red neighbors also gives a bridge, using that direction as the single extra coordinate and a two-edge path between the translated endpoints through an even vertex. If the blue pair has no short bridge, every choice of parents gives two red vertices at distance four. The parent directions are distinct and outside the two endpoint differences.

With parents at distance four, the blue endpoints lie in the four-face spanned by the parents. The following two observations will certify several cases.

1. A four-face with at least five red points supplies a short bridge for every even blue pair at distance two. A pair without a short bridge has neither of its two intermediate points red. In each of the two available helper directions at least one translated endpoint must also be missing from red. These are four distinct missing odd vertices among the eight.
2. If two coordinate tiles of odd red points meet at a single even vertex, with disjoint free axes, then distance-four parents in the two tiles have a short bridge in their span. Relative to the junction, exchange the names of the tiles if needed so the parents are $a$ and $bcd$ on four distinct axes. The red points in the four-face include all four singletons and $bcd$. Write the blue endpoints as $a+i$ and $bcd+j$ for distinct $i,j$ in this four-set. If $i=a$, a singleton gives a direct bridge. If $i,j$ are both in $\{b,c,d\}$, the singleton $i$ is a common red neighbor. If $j=a$, flipping $a$ at both endpoints gives red, so it serves as a helper.

Any two red parents in one tile have a direct bridge, since their whole spanned face contains its odd half. This covers pairs within $P_1$, $Q$, and $R$. For $P_0$ and $P_1$, use the tiles with low word $p$ and either $h=0$ or $t=1$. Their intersection is the even vertex $(1,0,p)$. For $P_1$ and $R$, their two tiles meet at the even vertex $(1,T,p)$.

For $Q$ and $R$, the junction $z=(0,T,q)$ is odd. Distances from the junction within either tile are even. If a distance-four parent pair has neither parent at the junction, the two exclusive supports relative to $z$ have sizes two and two. The $R$ support uses at least one low axis because only one switch axis is available. Combining that low axis with either of the two high axes gives two distinct red points from $M$ in the spanned four-face. It therefore has at least five red points including the junction and the two parents. If one parent is the junction, both belong to one tile.

For two parents in $M$ at distance four, their omitted high axes differ, and their flipped low axes differ. The four mixed points on those axes, the junction $z$, and the two red points obtained by changing both high axes or both low axes from $z$ lie in their span. For parents in $M$ and $R$, the span contains four red points in its three-dimensional roof layer plus the parent from $M$.

For parents in $M$ and $Q$, their span has three high axes and one low axis. If the omitted high axis of the $M$ parent is also omitted by the $Q$ parent, the span contains the $M$ parent and four points of $Q$. Otherwise the span contains $z$, four points of $Q$ including $z$, and three mixed points from $M$.

## Pairs that need the roof

Off the roof, there is no red edge between $P_0\cup P_1$ and $Q\cup M$. The low words of $P_0\cup P_1$ and $Q$ differ in four axes, and the low words of $P_0\cup P_1$ and $M$ differ in three. Thus any connecting red path between the two sides must visit the roof $h=T$.

For parents in $P_1$ and $M$, distance four requires the same high word $T+i$, since the switch and low coordinates already differ in four places. Any face in which they are connected contains the roof, and hence frees $i$. Both blue endpoints have high word $T+i$, and shifting either by $i$ puts it at an odd roof vertex. This gives a short bridge. Parents in $P_1$ and $Q$ have distance at least five.

The only distance-four pair from $P_0$ to $R$ occurs for $k=4$ with identical switch and low coordinates. If the switch is fixed to zero, the vertex $P_0$ is isolated in the red distance-two graph of the face. If the switch is free, each even blue endpoint is at odd high weight with switch zero and low word $p$. Flipping the switch puts both endpoints in $P_1$ and gives a short bridge. A parent from $P_0$ and one from $M$ have distance at least six.

The only remaining pair of parents at distance four is $(0,0,p)$ and $(0,0,q)$. A face containing them frees all four low axes. Any connecting path must visit the roof, so the face also frees all high axes. The only red neighbors of $P_0$ in the red distance-two graph are in $P_1$, so that face must free the switch as well. It is the full cube. This proves the bridge on every proper face.

## The global failure

The two blue vertices $(0,0,0)$ and $(0,0,3)$ have sole red neighbors $(0,0,p)$ and $(0,0,q)$ respectively. Their red neighbors use distinct directions, so no short bridge is possible. The first parent reaches $P_1$ and then the roof, using the connectivity of the odd high words under two-flip moves. The second reaches the roof along the even high words in $Q$. The odd roof is connected under two-flip moves. Thus the two blue vertices are in one cut component.

In dimension nine the smaller fiber has 48 vertices. With $t$ given weight 256, $h$ weights 16, 32, 64, and 128, and the low bits weights 1, 2, 4, and 8, a cut path is

\[
0,4,20,276,308,372,373,501,503,499,507,251,235,203,139,11,3.
\]

The standalone [direct verifier](NineWitnessSource.md) checks this coloring, both ordinary exchange hypotheses, the failed pair, and every proper face.
