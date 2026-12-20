# One planar price and the optimal precision for shared-index networks

Fix $n$ labelled sites. At each hyperedge $E$ with at least two vertices put an independent diagonal tensor of dimension $q_E\ge2$, and group all incident indices at each site. Parallel edges and unused sites are allowed. The observation problem is partial integral restriction. By [Theorem A](Classification.md) the decidable networks are exactly matchings of ordinary edges of dimension two, including the empty matching. Indeed the singleton rank is the product of incident dimensions, and a shared bit on three or more vertices does not have a zero-cost pair isolating any two of them.

Use the Euclidean price in which a diagonal costs the normalized mean width of the convex hull of its sites times $\log_2 q_E$. This is the shared-bit formula of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (24 November 2026, Theorem 1.1). Additivity on products gives the network price. In a plane normalized mean width is half the perimeter, counting a segment twice around its boundary. For a polygon this follows by projecting its edges onto a unit direction. The sum of absolute projected edge lengths is twice the width, and the average absolute projection of a segment is $2/\pi$ times its length.

For a placement $P$ define its relative separation as the infimum, over a decidable network and a hard network, of
$$
\frac{|a-b|}{\max(a,b)}
$$
where $a,b$ are their prices. Identical prices, including two zeros, give separation zero.

**Theorem C.** For $n\ge3$ no single line placement distinguishes the two classes. In the plane a single placement depending only on $n$ suffices for all networks, with no bound on edge dimensions. The best possible relative separation over planar placements is
$$
2^{-\Theta(n^{3/2})}.
$$
One can use integer coordinates of $O(n^{3/2})$ bits. After scaling by a further factor of that bit size, absolute errors of one price unit can be tolerated. No efficient decoding time is asserted.

On a line the bit joining the extreme sites has the same price as the three-site bit including any intermediate site. If sites coincide the same example works, allowing ties. The first is decidable and the second hard.

## Boundary data

Choose a planar configuration with no three sites collinear. For each pair $i,j$ set $Q_{ij}$ equal to the product of the edge dimensions over polygons whose boundary includes segment $ij$. An ordinary edge contributes its dimension **twice** to that product, that is, a factor $q_E^2$. Empty products are 1. With distances $d_{ij}$ the price is
$$
a(Q)=\tfrac12\sum_{i<j}d_{ij}\log_2 Q_{ij}.
$$
An easy array has entries 4 on a matching and 1 elsewhere. No hard network gives such an array. A larger hyperedge contributes an entire cycle to the support even if it has interior sites. A repeated edge or an ordinary dimension greater than two forces some entry greater than 4. Thus it suffices to separate the easy arrays from all other arrays of positive integers, including those that are not realizable.

## A small open box of placements

Choose distinct integer points $(a_i,b_i)$ in a square grid of side $\lceil\sqrt n\rceil$, with indices $1\le i\le n$. Take a prime $n<p\le2n$, set $L=100p$, and start with
$$
(x_i,y_i)=\left(a_i+(i^2\bmod p)/L,\ b_i+i/L\right).
$$
All heights are distinct. On multiplying by $L$ the points reduce modulo $p$ to $(i^2,i)$, so every triple has nonzero orientation determinant by Vandermonde. Before multiplying, its absolute value is at least $L^{-2}$. Perturb each $x_i$ independently in $[0,\delta]$ relative to its starting value, with $\delta=1/(100nL^2)$. Orientations stay fixed since each determinant changes by at most $6n\delta$. All distances are at least $1/2$ and at most $4\sqrt n$. Differences in height are at least $1/L$. The convex hull boundaries are fixed throughout this box.

All easy prices are at most $2n^{3/2}$. For hard prices above $4n^{3/2}$ the relative gap is at least $1/2$. Let $l_{ij}$ be the minimum distance for that pair in the box. Any array capable of coming closer satisfies
$$
\sum_{i<j} l_{ij}\log_2 Q_{ij}\le8n^{3/2}.
$$
There are at most $2^{O(n^{3/2})}$ such arrays. Weight each array by $\prod Q_{ij}^{-4l_{ij}}$. Every candidate has weight at least $2^{-32 n^{3/2}}$. The sum over all arrays is $\prod_{i<j}\zeta(4l_{ij})=\exp(O(n))$. Indeed $\log\zeta(s)=O(2^{-s})$ for $s\ge2$ by the integral test, and at any vertex only $O((r+1)^2)$ other vertices have $l_{ij}$ in $[r,r+1)$ by disk packing at the starting locations, since perturbations are tiny. Sum the exponential bound over these annuli. This counting step avoids a logarithmic loss from treating all pairs as nearest neighbors.

## A grid avoiding every near collision

Take one easy array and a distinct candidate, and write $F$ for their price difference. At some pair $i,j$ the difference of the logarithmic coefficients including the half is at least $\tfrac12\log_2(5/4)$ in absolute value, since the easy entry is 1 or 4. The mixed partial in $x_i,x_j$ kills every other term. For the surviving distance it is
$$
-\frac{(y_i-y_j)^2}{d_{ij}^3}.
$$
Thus the mixed partial of $F$ has constant sign and magnitude at least $\gamma=c n^{-5}$ for an absolute positive $c$, throughout the box.

Choose the offsets independently on an $M$-point grid of spacing $h=\delta/(M-1)$. Fix all offsets except $i,j$. The grid points with $|F|\le\gamma h^2/8$ cannot contain the four corners of any nondegenerate axis-aligned grid rectangle. Integrating the mixed partial would give a four-corner difference at least $\gamma h^2$, whereas summing the four absolute values gives at most half that. A rectangle-free subset of the $M$ by $M$ grid has at most $M^{3/2}+M$ entries. If its row counts are $r_i$, then $\sum_i\binom{r_i}2\le\binom M2$ since no column pair repeats, and Cauchy–Schwarz gives the bound.

The bad probability for this comparison is consequently at most $2/\sqrt M$. Take $M=2^{\lceil C n^{3/2}\rceil}$ with sufficiently large absolute $C$. A union bound over all candidate pairs leaves a good placement. Dividing the absolute gap by the price bound gives relative separation at least $2^{-O(n^{3/2})}$. Clearing the common grid denominator gives the asserted integer bit count. Scaling further to make the smallest absolute difference greater than 4 also stays within that bit count. A finite search with certified interval estimates finds a placement, using a slightly smaller target gap and the explicit candidate bound. Decoding can compare with the finite list of prices of matchings.

## Why the precision loss is necessary

If two locations coincide, the empty network and an edge of dimension three between them have the same price. Otherwise normalize the minimum separation to 1. Each point has at most $O((r+1)^2)$ neighbors within distance $r$ by disjoint disks. For a sufficiently small absolute $c'>0$ and large $n$, greedily choose $\lfloor n/4\rfloor$ disjoint pairs of distance at least $c'\sqrt n$. At every step at least half the sites remain and not all can be close to a chosen site. The easy matching price $A$ is therefore $\Omega(n^{3/2})$.

On a nearest pair place one edge with integer dimension nearest $2^A$. For large $n$ it is at least three, hence hard, and its price differs from $A$ by $O(2^{-A})$ by the mean value theorem for the logarithm. This proves the converse bound.

This result trades measurement count for precision on a specified network family. For general integral tensors the singleton and pair cut test needs only constant precision per reading. The planar statement concerns prices of shared-index networks, with the placement chosen before seeing the network.
