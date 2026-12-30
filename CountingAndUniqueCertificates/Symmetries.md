# Counts from symmetries and probability laws

We use [counting equivalence](Counting.md) to mean that unique evaluation is equivalent to $\mathrm{PP}=\mathrm{UP}$. The upper bounds below follow by summing polynomial-bit weights over permutations, colors and other explicit polynomial-length choices. Quotients have known or separately summed denominators. The proofs give the reverse reductions.

## Cycle counts and returns

Let $A$ be the automorphism group of a vertex-colored graph. Both $\sum_{g\in A}q^{c(g)}$, with $c$ counting cycles including fixed points, and $\sum_{g\in A}t^{|S\cap gS|}$ for a specified subset have counting equivalence. Use a full interpolation grid of consecutive positive integers, beginning at two or one respectively.

For a graph $H$ make a distinctively colored pair per vertex. For each edge $uv$ add $R$ separate color classes of size four indexed by $(a,b)\in\{0,1\}^2$, linked to the indicated points of the $u,v$ pairs. The only automorphisms are independent pair flips with the induced translations on the four-point sets. If $R>|V(H)|$, the number of points minus cycles is

$$
\#\text{flipped vertices}+2R\,\#\text{edges covered by those vertices}.
$$

Read off the vertex covers, complements of independent sets. For the return count take $R=1$ and mark just the zero point in each four-point class. The exponent is the number of uncovered edges, so the constant coefficient counts covers.

## A signed alignment sum

Sum $\operatorname{sgn}(\pi)t^{d(\pi)}$ over color-respecting bijections, where $d$ counts adjacency disagreements. Allow all integer nodes from one through one plus the number of possible edges. Make a pair of points for every vertex of $H$ and a separate duplicate pair for each, with distinct colors per pair. In $X$ join the zero points of original pairs along the edges of $H$, and the zero points of each original and its duplicate. In $Y$ join the one points along the original edges and put the off-diagonal perfect matching on each original-duplicate link. The coefficient at $|E(X)|+|E(Y)|$ counts maps with no overlap, with signs. The links require synchronized swaps, making all signs positive. The swapped originals must be independent and this suffices. Thus even the signed sum has counting equivalence.

## Partial alignments and a hub

The conflict graph on $(i,a)$ joins distinct pairs repeating a coordinate or disagreeing on the adjacency of their two indices in input graphs $G,H$ of order $n$. Take $G$ edgeless. Its independence problem on these sites then has optimum $\alpha(H)$, giving decision equivalence for the general maximum. For size $k$, the number of independent sets of sites is the number of independent $k$-sets of $H$ times the falling factorial $(n)_k$. This proves counting equivalence for the independence polynomial.

Attach a hub and sum over two spin values at each vertex the weight $u^s v^{2h}$, with $s$ sites opposite the hub and $h$ conflict edges inside those sites. Interpolate in $v^2$ through the conflict edge count. At zero divide by two for the hub to get the independence polynomial in $u$. This proves the same equivalence on grids with one more node than each degree.

## Collisions under edge noise

On $2N$ vertices let $G$ be a perfect matching and $H$ an arbitrary graph $H_0$ padded by isolates. Independently relabel both uniformly, then independently flip each edge bit with probability $1/4$ in each graph. The probability of identical results is

$$
(5/8)^{\binom{2N}2}(3/5)^{N+|E(H_0)|}
\,\mathbb E_{M}\,(25/9)^{|M\cap E(H_0)|}
$$

for a uniform perfect matching $M$. This follows by agreement probabilities $5/8$ and $3/8$. Write $d=\lfloor |V(H_0)|/2\rfloor$. Multiply the expectation by $(2N-1)!!$ and expand in subsets of common edges to obtain

$$
\sum_{j=0}^d m_j(H_0)(25/9-1)^j (2N-2j-1)!!,
$$

where $m_j$ counts matchings of size $j$. After division by $(2N-2d-1)!!$ the multipliers are polynomials in $N$ of distinct degrees $d-j$. Values at $d+1,\ldots,2d+1$ recover every $m_j$. For balanced bipartite $H_0$ the last is a binary permanent. Thus a single fixed noise rate suffices for counting equivalence.

So do the level sums of products of unnormalized Walsh coefficients of the two relabeling laws. For each subset of possible edges use the character $(-1)$ to the number of its present edges. Sum this over all permutations for each graph and sum products over subsets of size $k$ to get $W_k$. For graphs on $n$ points and $M=\binom n2$ possible edges, the collision above equals $\sum_k 4^{-k}W_k/(2^M(n!)^2)$ by multiplying the one-bit equality tests and using attenuation $1/2$ per flip channel.

## Odd occupancies

For graphs $G,H$ of equal orders and equal edge counts let $f$ range over graph homomorphisms. Write $o(f)$ for the number of odd fiber sizes. The maximum with default $-1$ has decision equivalence. The sums $\sum_f t^{o(f)}$ have counting equivalence even at $t=1$. In the signed presentation sum $\prod_a(1+t\epsilon_a)\prod_i\epsilon_{f(i)}$ over all target spins $\epsilon_a=\pm1$ and maps. This multiplies the same polynomial by $2^n$ by independent summation.

Indeed add up to two separate edges to a nonempty three-coloring instance to reach $3r>0$ edges. Use $r$ disjoint triangles as target and pad by isolated vertices to equal orders. Existence is precisely three-colorability. For a direct hardness proof, use the not-all-equal triples in [Alignments](Alignments.md). Start with a triangle of palette colors for true, false and a third color. A literal and its negation are adjacent and both adjacent to the third palette point. Give each triple a fresh triangle, with each of its points also linked to the corresponding literal. This triangle is colorable exactly when both truth colors occur in the triple. Indeed choose a position of each color, put the opposite colors at those two positions and the third color at the remaining one. For counts, each nonisolated connected source component has $r$ choices of triangle followed by a proper coloring. Isolated source vertices have the full padded order of choices. Divide out those factors and the six colorings per added edge, restoring the original factor three for each original isolate. Counting three-colorings is hard by the [homomorphism dichotomy of Dyer and Greenhill](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf) for the triangle. By contrast, making every occupancy odd requires a bijection, hence an isomorphism by edge counts.
