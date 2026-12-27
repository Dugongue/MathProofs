# Two loop shapes obstruct a square-lattice crossing identity

For ordinary square-lattice self-avoiding walks, paired-loop cancellation gives zero weight to wide crossings under a finite memory hypothesis. The weight may depend arbitrarily on integer winding. The motivation is [Duminil-Copin and Smirnov, Lemma 1](https://arxiv.org/pdf/1007.0575) and the [numerical investigation by Beaton, Guttmann and Jensen](https://arxiv.org/abs/1110.1141).

A walk enters a finite vertex set from an external edge midpoint, visits distinct vertices and stops at an edge midpoint. The last half-edge may point toward a previously visited vertex. There is no immediate reversal. Include the starting midpoint with zero vertices and its inward heading. A walk visiting $n$ vertices has $n+1$ headings including the half-edges and weight $z^n F(w)$ for fixed $z>0$ and heading word $w$. The complex function $F$ is independent of domain and absolute position. Absorb any final direction factor in $F$. Winding counts left turns minus right turns without reduction modulo four.

Consider either hypothesis separately.

* **Pair cancellation.** A simple stem enters $v$, then a simple polygon through $v$ disjoint from the stem except at $v$ is followed in either direction, stopping half an edge before returning to $v$. Require the two $F$ values to sum to zero whenever the stem is exterior to the polygon.
* **Local law.** At $v$ sum weights of walks ending on its incident midpoints, with plus sign for a last heading out of $v$ and minus sign for a last heading toward $v$. Require zero for every finite vertex set, boundary source and vertex $v$ in the set. Holes are allowed.

Let $\delta_k$ be the supremum of $|F(w)-F(w')|$ over words with the same initial heading, winding and last $k$ headings, both lengths at least $k$. Finite terminal memory means $\delta_k=0$ for some $k$. A winding phase times a direction factor has $k=1$.

**Theorem.** Fix a rectangle of vertices $[0,W]\times[0,H]$, $W\ge1$, an incoming left midpoint and an outgoing right midpoint. Let $\mathcal P(S)$ consist of crossings between these midpoints visiting exactly the subset $S$ of the rectangle. Take $1\le k\le |S|+1$.

1. Under pair cancellation every such crossing satisfies $|F(w)|\le13\delta_k$.
2. Under the local law, if the right exit is at the top corner,
$$
 \left|\sum_{w\in\mathcal P(S)} F(w)\right|\le13\delta_k|\mathcal P(S)|.
$$

Thus finite terminal memory gives zero in the indicated conclusions once $W+2\ge k$.

## Extracting a cycle

Under the local law use an induced stem with access to the remainder of the set only through its last vertex $v$. Vary the allowed subset keeping its first vertex and $v$. Inclusion-exclusion over all other vertices isolates walks visiting every other vertex. Since the remainder is nonempty, they must visit $v$ as well. They cannot finish outgoing from $v$, since they must use $v$ before visiting the remainder. If the remainder is an induced path joining two other neighbors of $v$ with no further contacts with $v$ or the stem, there are exactly two incoming walks. Both have the same power of $z$, so their $F$ values cancel. More generally the same reasoning sums over all full traversals of the remainder with endpoints at those two neighbors.

## Two integer shifts

For every integer $j$ take a reference word starting east and ending with at least $k$ identical headings and total turn $j$. Denote its value by $A_j$. Such words exist by taking successive turns on an expanding square spiral. Assume $\delta_k$ finite since otherwise the estimate is vacuous.

Relative to a stem arriving east at $v$, use the following rectangle boundaries with $L>k+3$ and $v=(0,0)$.

| Rectangle | First traversal from $v$ | Reverse traversal | Turn increments |
|---|---|---|---|
| $[0,L]\times[0,L]$ | north, east, south, west | east, north, west, south | $-2,+3$ |
| $[0,L]\times[-L,L]$ | north, east, south, west, north | south, east, north, west, south | $-3,+3$ |

Increments include the first turn off the stem and no closing turn at $v$. The last run supplies at least $k$ identical headings. Give the stem any integer turn $s$ from an eastward source by rotating the shape so the arrival heading is east rotated by $s$ quarter turns. Construct the stem backwards along the exterior normal, then turn successively with the same sign for $|s|$ turns, giving total turn $-s$ backwards. Before each turn extend at least three units beyond the bounding box of the polygon and earlier segments in the direction of travel. The new perpendicular run has no unintended contacts. End well outside the box. Reversing gives the required initial heading. The boundaries are induced cycles.

Varying $s$ independently in the two cancellations gives
$$
 |A_j+A_{j+5}|\le2\delta_k,\qquad |A_j+A_{j+6}|\le2\delta_k .
$$
Indeed the initial heading and winding determine the final heading. Follow six steps of size five and five backwards steps of size six. This chain closes after eleven steps. Alternating signs and summing gives $2|A_j|\le22\delta_k$. Hence every word starting east and ending in $k$ identical headings has modulus at most $12\delta_k$.

## Closing a crossing

Let the incoming row be $a$ and the outgoing row $b$. Put $v=(W+1,b)$. From $v$ go north to row $R>H+k+5$, west to column $-4$, south to row $a$, then east to the source, follow a crossing, and stop on its target half-edge into $v$. To enter $v$ from the east, use a stem starting east, turning south and then west, with the bend to the south far to the right of the box. Keep the entire initial eastward segment far to the right as well, at least three rows above $b$. The stem contributes $-2$ turns and the exterior route to the source contributes $+2$ counting from the westward arrival. Thus the new winding equals the old one, the initial heading is unchanged, and the last $k$ headings agree. Reversal of the loop ends with at least $k$ southward headings, of weight bounded in modulus by $12\delta_k$ after removing the fugacity factor.

Pair cancellation proves the individual bound. For the local law let $b=H$ and use the extraction on the union of the stem, the exterior route and $S$. The route above the corner has no extra contacts with $S$, and the left entrance corridor meets it only at the prescribed source vertex. Full traversals are precisely the two orientations for each crossing visiting $S$. Summing and allowing $\delta_k$ for the change of each forward weight proves the second assertion.

## A radius consequence

If $\delta_k\le C e^{-ck}$ for $c>0$, take $k=n+1$ for a crossing with $n$ vertices. At fixed rectangle and endpoints the modulus of the summed coefficient at length $n$ is at most $13C e^{-c(n+1)}c_{n-1}$ where $c_j$ counts ordinary rooted walks. Use the corner condition in the local-law case. The same estimate up to a polynomial factor holds after summing over rectangles anchored at the lower left with all four sides touched and all eligible endpoint rows, since both spans are at most $n$. The resulting power series has radius at least $e^c/\mu$, strictly past the critical fugacity $1/\mu$. The law need only hold at the one fixed $z$ because extraction grouped equal lengths.

This leaves open local laws restricted to simply connected domains without pair cancellation, observables with other geometric information, and the evaluation of the connective constant.
