# Side exchanges and distance histograms

The two decision problems below are NP-complete. Their associated counts have [counting equivalence](Counting.md). Graphs are simple, and the final instances require no colors.

## Involutions exchanging specified sides

The input is a graph with an ordered division into two equal sides. Internal edges are allowed. Ask whether an automorphism of order two exchanges the sides.

Consider Boolean systems with conditions over $\mathbb F_2$ of the forms $u+v=w$, $u=1$ and $uv=0$. Existence is NP-hard. Introduce a bit fixed to one to implement complements. For each three-literal clause require three selector bits to sum to one with all pairwise products zero. Also require the product of each selector with the false indicator of its literal to be zero. Use intermediate bits for sums. This is feasible exactly for a satisfying assignment. Counting solutions is already hard for just one zero product per edge of a graph, by independent sets.

We first use colored points and typed directed arcs. On a block indexed by a finite group, give each right generator its own arc type and join $g$ to $gt$ for that generator $t$. The preserving permutations are exactly left translations, since the image of the identity determines all others. All groups below have constant size.

* For a bit give its own block to the four points $(s,a)\in\mathbb F_2^2$, of side $s$. An exchange acts as translation by $(1,x)$ for some bit $x$. To impose one, distinguish $s=a$ from $s\ne a$ by two colors within that block.
* For $u+v=w$ add a block of points $(s,a,b)$ of side $s$ with arcs in distinct roles to $(s,a),(s,b),(s,a+b)$ in the respective bit blocks. This gives a unique extension exactly when the translation bits satisfy the equation.
* For $uv=0$ give a new block the right generator relations of the group with elements $(s,a,b,c)$, addition in the first three coordinates and last coordinate of the product $c+c'+ab'$. This is a direct product with the upper unitriangular three by three group. Link each point to its $(s,a)$ and $(s,b)$ in the respective bit blocks in distinct roles. Its translation is forced to be by $(1,x_u,x_v,c_0)$ with $c_0$ free. The square translates only the last coordinate by $x_u x_v$.

Every color is side-balanced. All exchange choices square to the identity precisely on solutions, with multiplicity $2^h$ for $h$ product conditions. Convert each typed arc to a path of length three with two fresh internal vertices colored by type and tail or head role. Put both on the side of the tail. For each type the number of tails counted with multiplicity is balanced. All extensions are unique because these arcs have no duplicate ordered pair within a type. Remove the colors using private pendant paths of lengths $1,2,3+j$ for color $j$, assigned to the side of their attachment. The previous vertices are exactly those of degree at least three. The colors, arcs and sides are recovered and every allowed extension is unique. This gives a polynomial-size graph with equal sides and the same count. Membership in NP and the counting upper bound follow by guessing permutations.

A partial packing consists of disjoint left-right pairs whose simultaneous swaps preserve the graph on their endpoints. For size $n$ on sides of size $n$ these are exactly the desired involutions. For $Z(t)=\sum t^{\text{size}}$ over packings, the mean size is $tZ'(t)/Z(t)$. Values of the mean at $1,\ldots,2n+1$ determine $Z$. Fit a degree at most $n$ polynomial $Q$ with $Q(0)=1$ satisfying the corresponding linear equations. Then $Q'Z-Z'Q$ has too many roots for degree $2n-1$, and normalization gives $Q=Z$. The leading coefficient counts complete packings. Thus the complete count, polynomial evaluations and means all have counting equivalence.

## Equality of scattering traces

Place two graphs with equal numbers of vertices and edges bijectively on the same set of distinct nonnegative integers of unary-bounded maximum. Count edges at each positive length. Equality of these histograms is equivalent to equality on the unit circle of the sums of $z^\ell+z^{-\ell}$ over edge lengths $\ell$, by clearing negative powers. The decision problem is in NP.

Reduce from [Hamiltonicity of cubic graphs](https://doi.org/10.1137/0205049). For a cubic graph $C$ on $n$ vertices use $s=n+16$ slots with positions $a_i,a_i+1$ where $a_i=4(2s^2i+i^2)$ for $1\le i\le s$. Base differences determine the slot pair by quotient and remainder after division by $8s^2$ and then solving for the sum of the indices. From a length between slots first round to the nearest multiple of four. Thus length one identifies within-slot edges, and every other attainable length identifies its slot pair.

Make the first graph in two separate layers of $s$ vertices each. Use an $n$-cycle in one and a perfect matching on $n$ points in the other. In the cycle layer put two disjoint cliques of size eight on the remaining markers. In the matching layer put the complementary complete bipartite graph on the corresponding markers. Connect each matching vertex to the same two markers of its layer. For the second graph take $C$ and a clique on sixteen markers, with each cubic vertex joined to the corresponding two markers. Add $s$ isolated vertices. The edge totals agree by construction.

Every slot of the first placement has an external edge since the minimum degree is two. Therefore each slot in the second contains an active point and hence exactly one. There are no within-slot edges in either. The slots of cubic vertices have five external incidences each. No first-graph marker of degree at least seven can lie there. These slots use all $2n$ ordinary vertices, one of degree two and one of degree three per slot. The projected cycle is a Hamiltonian cycle of $C$. Conversely place the active second graph on the lower positions. Put the first graph's cycle on those positions following a Hamiltonian cycle, and its matching on the upper positions following the remaining matching of $C$. Align corresponding markers. All lengths agree in multiplicity because opposite layers have identical within-layer distances. This proves NP-completeness.

## Minimum discrepancy and its inventory

For a graph $H_0$ with $n$ vertices and $M$ edges test $k$-cliques, $k\ge6$, $K=\binom k2\le M$. Smaller sizes can be counted directly. Add a private leaf per vertex to give $H$. Let $G$ consist of a $k$-clique and $q=M+n-K$ disjoint edges. Pad by isolates to common order $N$. Use one position per slot, $2N^2i+i^2$. Now every length identifies its two positions. The sum of absolute histogram differences is $2(M+n-w)$ where $w$ is the overlap under the relative permutation.

If $a$ clique vertices land on original vertices of $H_0$, the overlap is at most $\binom a2+(k-a)+(n-a)$. Indeed each leaf meets at most one edge and every matched remaining edge needs an unused original vertex. For $a<k$ this is strictly below $K+n-k$ since the gap is $(k-a)((k+a-1)/2-2)$. At $a=k$ that threshold is attained exactly for a clique with all $n-k$ remaining private edges matched. Every matched edge must use exactly one original vertex. Thus the minimum discrepancy has decision equivalence. Per clique, the number of ordered placement pairs attaining that threshold is

$$
N!\,k!\,(q)_{n-k}\,2^{n-k}\,(N-k-2(n-k))!,
$$

where the subscript denotes falling factorial. Choose the first placement, the bijection of the clique, the edges for the remaining originals and their orientations, then place the unused points freely. Interpolating the discrepancy inventory $\sum_{p,q'} t^{d(p,q')}$ at $1,\ldots,2|E(H)|+1$ now counts cliques, proving counting equivalence.
