# Birational involutions from separated cycles

Consider an exact connected cubic point–line configuration over $\mathbb Q$ with $n\ge9$ points and $n$ lines. All vertices are labelled. Work with reduced components. Moduli here means configurations up to projectivity, birationally described by normalizing an ordered projective frame of four point labels wherever that frame exists. Different admissible frames define birationally equivalent charts on an irreducible component. We may impose further projectively invariant open conditions defined over $\mathbb Q$.

A positive-dimensional geometric component is called uniruled if rational curves pass through its general point, in the sense of a dominant rational family. This property is birational.

**Theorem.** There is at most one positive-dimensional geometric component of moduli that is not uniruled. If it exists, it descends to $\mathbb Q$. Its function field has degree two over a stably rational field, via projection away from any induced cycle whose exterior contains a frame at its general point. Its group of birational automorphisms defined over $\mathbb Q$ contains an elementary abelian 2-group of rank at least

$$
\max\left\{1,\left\lfloor \frac{n}{16L}\right\rfloor\right\},
\qquad L=4\lceil\log_2(2n)\rceil+10 .
$$

The assertion is conditional on existence of this component. It gives birational maps, with no assertion that they act regularly on a particular compactification. [E. Sink, Line configurations and K3 surfaces](https://arxiv.org/abs/2312.07542) gives examples of $10_3$ configurations with K3 compactifications.

## Finding an exterior frame

A set of at least five distinct points without a projective frame is collinear except for at most one point. Indeed, take a noncollinear triangle if possible. Any other point lies on one of its sides. Two additional points in the interiors of different sides, together with the two triangle vertices opposite those sides, form a frame. Here interior means simply with endpoints removed.

An induced exterior with $m\ge5$ points and $m$ lines and more than $m+3$ incidences therefore contains a frame in every exact realization. Otherwise all but possibly one point lie on a line containing at least four points. No labelled line can equal this line by exactness and the degree bound. Each labelled line contains at most one of the collinear points, and the exceptional point contributes at most three further incidences.

Choose a shortest cycle of length $2g$ in the cubic Levi graph. Assuming realizability, $g\ge3$. Growing two binary trees of depth $g-1$ on the two sides of an edge yields distinct vertices, since any collision would produce a cycle shorter than $2g$. Thus $n\ge 2^g-1$. The cycle is induced and its exterior has $m=n-g$ points and $m$ lines, with $3n-4g$ incidences. For $n\ge9$ we have $m\ge5$ and $3n-4g>m+3$. The frame criterion applies.

## The unique possible component

Use the cycle projection of [B. Roy, §§10–12](https://arxiv.org/abs/2612.08355), as explained in *Quadratic witnesses for subcubic point–line configurations*. Before taking the quotient, the exterior base $B$ is rational of dimension $n$ and every component of the exact space has dimension at least $n$. The fibre is an open in a projective line cut out by a binary quadratic. If a component does not dominate $B$, its generic fibre over its image must have dimension one. If it dominates $B$ and has positive-dimensional generic fibre, the same description applies. In either case the generic fibre is open in a projective line. It gives rational curves also in moduli whenever the exterior contains a frame at the general point, since a projectivity fixing the exterior is then the identity. More explicitly, over the field of the image, the initial carrier is a projective line with a rational basis and the cycle is reconstructed from a free parameter.

A dominating component of generic degree one is rational before quotienting. Its quotient is unirational, hence uniruled if positive-dimensional. Indeed a dominant rational map from affine space gives rational curves by restriction to general lines. Thus a positive-dimensional component that is not uniruled must dominate with generic degree two. This already exhausts the geometric generic quadratic fibre, so there is at most one such component, using the shortest cycle above. Normalized frames introduce no component ambiguity because the projectivity group is geometrically irreducible and the frame chart before normalization is the product of this group with its normalized slice.

The unique component, when it exists, is Galois invariant and hence descends to $\mathbb Q$. The same argument applies to any induced cycle with generically available exterior frame on it. Choose four exterior labels that work generically. The corresponding normalized exterior base is stably rational over $\mathbb Q$, since its product with the rational group $\mathrm{PGL}_3$ is birational to the rational exterior base. The generic degree stays two under normalization, as the discarded projectivity factor is the same on both sides. The quadratic is separable in characteristic zero.

## Independent involutions

For each such cycle exchange the two roots of its return equation and reconstruct its objects by the successive projections. This defines the nontrivial birational involution of the quadratic extension over $\mathbb Q$. It is defined on a dense open. Both roots are legal there since the geometric degree is two. The construction fixes the exterior and commutes with projectivities.

Choose induced cycles vertex-disjoint and with no edge between distinct chosen cycles, such that the common exterior contains a frame generically. Normalize this common frame. For each chosen cycle, its other root and the reconstructed points and lines depend only on the current cycle and its immediate exterior neighbours. Neither is affected by changing another chosen cycle. Hence the involutions commute. Any nonempty product changes the objects on each participating cycle and fixes the common frame, so it is nontrivial even modulo projectivities. The group has rank equal to the number of chosen cycles.

## Packing short cycles

We give a direct bound to ensure a growing rank. Any graph on at most $2n$ vertices with average degree at least $5/2$ and maximum degree at most three has a cycle of length at most $L$. Delete vertices of degree at most one until none remain. The average degree does not decrease, and at least half the remaining vertices have degree three. Start from a uniform directed edge and repeatedly extend the walk by choosing uniformly among neighbours other than the preceding vertex. The directed edge remains uniform at each step, since every directed edge leaving a vertex of degree $d$ has $d-1$ possible predecessors, each continuing to it with probability $1/(d-1)$. Thus the probability of a binary choice is at least one half at every step.

Take $h=2\lceil\log_2(2n)\rceil+4$ extensions. The expected number $b$ of binary choices is at least $h/2$. Conditional on a starting directed edge, a given continued walk has probability $2^{-b}$, so the expected value of $2^b$ equals the average number of possible continuations per starting directed edge. By convexity this is at least $2^{h/2}>2n$. Some starting edge therefore has two different continuations ending at the same vertex. Their union contains a cycle of length at most $2(h+1)=L$, since a walk without immediate reversals in a tree is a simple path.

Greedily take a shortest cycle in the remaining induced graph and remove its vertices and all their neighbours. Each step removes at most $2L$ vertices, since every cycle vertex has at most one outside neighbour. For $k=\lfloor n/(16L)\rfloor$ steps we remove at most $n/8$ vertices in total. At every step at least $3n-3n/8$ edges remain on at most $2n$ vertices, giving average degree greater than $5/2$. The chosen cycles are induced and separated. To obtain their common exterior in the original graph remove just the cycle vertices. If their lengths sum to $2r$, this leaves $m=n-r$ points and lines on each side and $3n-4r$ incidences. Here $r\le n/16$, so $m\ge5$ and $3n-4r>m+3$. The common frame criterion applies. When $k=0$, one shortest cycle already gives an involution. This proves the bound.

*Verification status.* Written mathematical proof, without formal verification.
