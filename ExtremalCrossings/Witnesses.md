# One rational rate selects an entire path space

In the closed vector-linear index coding region of a finite undirected side-information graph, rates are message lengths divided by broadcast length, with limits allowed. Let $F$ maximize the unweighted sum. Take extreme points **before** imposing a coordinate condition.

**Theorem.** For every odd $g\ge3$ one graph and receiver $v$ work simultaneously over all fields of characteristic different from two. The graph of unknown pairs has maximum degree three and girth $g$. The sum optimum is a known integer. The optimal face $F$ is computably compact of affine dimension three and all its extreme points are exposed in $F$.

Given any index $e$ for an effectively closed set $P_e\subseteq\mathbb N^{\mathbb N}$, one can compute a distinct positive rational $r_e$ such that
$$
\{x\in\operatorname{ext}F:x_v=r_e\}
$$
is computably homeomorphic to $P_e$, uniformly in the index. This includes empty sets. Each witness and the corresponding rate vector compute one another. No finite attainment is asserted.

[One coordinate of the extreme points of a convex body](../OptimalRateGeometry/Proof.md), Theorem 3, already establishes the complexity of nonemptiness. Here we control the whole space of witnesses, including multiplicities and Turing degrees.

## Construction

Enumerate programs listing forbidden finite prefixes. Encode a sequence by successive runs $1^{n_i}0$. The image of $P_e$ is a uniform effective intersection $\bigcap_{j\ge0}O_{ej}$ of open subsets of Cantor space. Require arbitrarily many zeros and, at every stage, avoidance of the finitely many encoded prefixes forbidden by then. The inverse counts runs.

Set $q_e=2^{-e-1}$ and put a rescaled middle-thirds Cantor set on $[q_e,3q_e/2]$. Work in coordinates $(t,t^2,z)$. At each Cantor point of address $u$ place a vertical closed segment centered at height $q_e$. Its half-length is zero for successful addresses, and $q_e\sqrt2\,2^{-j-4}$ if $j$ is the least index with $u\notin O_{ej}$.

For every finite word $w$ of length $s$ place an extra segment over the midpoint of its removed middle third. Use the same center and the half-length formula with $j$ replaced by the least $i<s$ for which no prefix of $w$ has been listed for $O_{ei}$ by stage $s$, using $s$ if all succeeded. Extra endpoints always have irrational heights. Add the origin to form $D$, and put $K=\operatorname{conv}D\subset[0,1]^3$.

Along extensions the finite indices never decrease and converge to the first failed test, or infinity. Near an infinite address all sufficiently close bases share any prescribed finite prefix. Thus the limiting upper half-length cannot exceed the assigned half-length. Gap midpoints are isolated and all coordinates tend uniformly to zero as $e$ increases. This proves compactness of $D$, hence also of $K$.

Retain the origin and the extra segments with $e,s\le N$. Every omitted segment for a retained component lies above a depth $N$ interval, and its height interval is contained in that of the retained midpoint for its prefix. Moving to this midpoint changes the first two coordinates by at most $2\cdot3^{-N}$ and preserves height. Later components lie within $2^{-N}$ of the origin in sup norm. Approximate the retained endpoints by rationals. Convex hulls do not increase the Hausdorff error, proving computable compactness. Three parabola points span the projection and a vertical segment supplies the third dimension.

The linear functional $(x,y,z)\mapsto 2ax-y$ exposes the segment over $a$ for every base point $a$. Its endpoints, including singletons, are extreme. There are no other extreme points since every hull point is a finite convex combination of generators.

All endpoints are exposed. For a singleton the displayed functional suffices. At a positive half-length with first failure $j$, a long enough prefix has certified all smaller indices. Thus near that base all heights lie between its own endpoints. The same holds at isolated midpoints. Perturb the functional by a small positive or negative multiple of $z$. This selects the desired endpoint locally. Outside the neighborhood the loss $(t-a)^2$ dominates a sufficiently small perturbation since $0\le z\le1$.

The only extreme points at height $q_e$ are therefore the successful singletons in component $e$. Every nondegenerate endpoint has irrational height. The Cantor map and inverse are computable on their domains using the gaps between children. This proves the effective homeomorphism.

Apply [Every effectively closed convex set as the whole optimal rate set of an undirected graph](../UnweightedRankUniversality/Proof.md), Theorem 1, once to $K$. Its rational affine injection has designated rates reading the three coordinates divided by a fixed positive integer $b$. Take $r_e=q_e/b$. The inverse is computable, and affine isomorphisms preserve relative exposure and extremality. This transfer depends on the cited realization theorem.

## Consequences

**Dimension three is necessary.** In dimension two the extreme set is closed. At any nonextreme boundary point take a boundary segment containing it in its relative interior. The triangle joining the segment to an interior point fills an inner half-neighborhood there, excluding extreme points locally. Lower dimensions are immediate. Hence every coordinate fiber in the extreme set is compact in dimension at most two, excluding even the full Baire space.

**A unique witness beyond arithmetic.** Take arrays of naturals with row zero identically zero. Entry $i$ in row $n+1$ must be zero if oracle program $i$ on input $i$ never halts with oracle the nonzero support of row $n$, and otherwise the first halting step plus one. A false positive time is detected by finite simulation and a false zero by eventual halting. Each detection uses only finitely many entries. Thus violations are effectively open after pairing coordinates. Induction gives a unique array. Its supports compute the join of all finite jumps, and the join computes every entry by deciding halting first and then simulating positive cases. The resulting rational rate has a unique extreme witness of degree $\mathbf 0^{(\omega)}$. More generally one may index rows by a computable well-order, using the join of earlier supports as oracle at each stage. The same finite detection works and well-founded recursion gives uniqueness.

Uniqueness here is among extreme points of the original optimal face. The slice can contain additional nonextreme points. There is no claim of a noncomputable unique maximizer of a computable functional on a computably compact set.
