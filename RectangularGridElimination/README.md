# Breaking all rectangular outlines in a rectangular grid

Let $1\le h\le n$. In a grid of $h$ rows and $n$ columns of unit cells, delete unit edges so that every positive-area axis-parallel rectangle with grid vertices loses at least one perimeter edge. Squares count. Write $S(h,n)$ for the minimum number of deletions.

**Theorem.** The four narrowest heights give

| $h$ | $S(h,n)$ |
|---|---|
| 1 | $n$ |
| 2 | $\lceil 3n/2\rceil$ |
| 3 | $2n+1$ |
| 4 | $\lceil 30n/11\rceil$ |

For $h\ge5$, put $A=hn$. Take $e$ to be the least positive integer congruent to $A$ modulo three. If $e=1$ and either dimension is odd, replace $e$ by four. Then

$$S(h,n)=\frac{2A+e}{3}.$$

Moreover, every optimal deletion set on a $4\times11k$ grid factors uniquely into $k$ optimal eleven-column blocks. Each block has 72 choices, giving exactly $72^k$ sets on the labeled grid. For instance, $S(4,22)=60$ with 5,184 optimal sets.

This is a written proof with [finite certificates and executable checks](Certificates.md). No proof assistant verification is claimed.

## Background

[Dreyer and Biedl](https://archive.dimacs.rutgers.edu/TechnicalReports/abstracts/1997/97-53.html) distinguish the square-only and all-rectangle problems. [Niu and Tang](https://doi.org/10.1016/j.tcs.2026.116199) report exact results at heights one through three and bounds within one at height five. [Frédéric D. W. Heidenthal-König](https://hexagonmath.org/2612.02056v1) treats square boards. We use his component argument, adaptation of [Reid's Proposition 3.2(a)](https://ajc.maths.uq.edu.au/pdf/40/ajc_v40_p115.pdf#page=7), elbow notation and idea of checking bounded windows. Here the two axes repeat independently, height six uses a different period, and the narrow strips require a separate calculation.

## Lower bound for $h\ge5$

Make a graph on cells and one exterior vertex. Each deleted edge joins the two regions it separates. After $d$ deletions there are at least $A-d$ components disjoint from the exterior. At least one cell belongs to the exterior component since the whole perimeter must be broken. Any other component has at least three cells since a rectangular component would have an intact perimeter. Thus $3(A-d)\le A-1$, and $3d-2A$ is positive and congruent to $A$ modulo three.

If this excess equals one, there is exactly one exterior cell and every other component is an L-shaped triple. A straight triple would be rectangular. If a side length is odd, choose a side of that length avoiding the exterior cell. Some L meets this side in a single cell. Up to symmetry its cells are $(0,0),(0,1),(1,1)$ with the side at $y=0$ and positive $y$ inward. The cell $(1,0)$ must join $(2,0)$ since the first L blocks its other available neighbors. The only free completion is $(2,1)$. If these cells are unavailable the partition is impossible. Otherwise two components fill a rectangle, again leaving its perimeter intact. This proves the extra three units in $e$ when required.

## Construction for $h\ge5$

Partition into L-shaped triples and $e$ boundary singletons. Delete the two internal edges of each triple and one external edge of each singleton. The cost is $2(A-e)/3+e$.

Each certificate record supplies a base board, a period $p$ and zero-based starting indices of row and column blocks. A negative index disables repetition. Replace each active block of $p$ consecutive rows or columns by any positive number of copies, independently. The letters N, E, S, W are elbows with arms pointing respectively up and right, right and down, down and left, left and up. A dot marks an arm and lowercase o a singleton. For each singleton choose the first available outer edge in the order top, bottom, left, right.

* For heights five through eleven other than six, widths below twelve are fixed. Reduce larger widths modulo six to the range 12 through 17 and repeat the column block.
* At height six, widths six through eight are fixed. Reduce larger widths modulo four to nine through twelve and repeat the column block.
* When both dimensions are at least twelve, reduce each independently to 12 through 17 modulo six. Order the reduced lengths, transposing the intended axes if necessary. Expand each to its respective original length and undo any transposition.

The 86 records have no singletons in repeated bands. Increments of six preserve parity and residue modulo three, and height six always gives $e=3$.

### Why finite checking suffices

The checker expands each active axis to one, two and three copies in all combinations, giving 334 boards. It checks the partition, cost and every rectangle. On boards with an active axis it also checks that every segment of $\min(7,n)$ consecutive edges along an interior horizontal line has a deletion, and likewise for $\min(7,h)$ along an interior vertical line. Dimensions here refer to the expanded orientation.

Every window of at most eight cells along each axis, including its boundary incidences, occurs in a checked expansion. For more than three copies an interval of this length cannot meet both fixed ends. An interval meeting one end can be matched at that end in three copies. An interval inside the repetitions meets at most three copies, since meeting four requires at least $2p+2\ge10$ cells. Match it at the same offset in three copies. Both fixed ends are nonempty. Apply the argument independently on both axes.

Each cell having exactly one owner is a three-by-three window test. The segment checks need at most two rows by seven columns or the transpose. Both properties therefore persist. An intact proper rectangle of full width or full height would have an interior side spanning that dimension, violating a segment check. The whole board has an exterior deletion. Any other intact rectangle has an interior horizontal and an interior vertical side, hence both dimensions at most six. Including one cell of margin wherever available gives a window of at most eight by eight determining all perimeter deletions. This contradicts the checked boards.

## Exact strip calculation

Number the horizontal lines from $0$ through $h$. Just before processing vertical line $j$, keep a set $s$ of unordered pairs of levels. A pair belongs to $s$ if some earlier line has a complete vertical segment joining them and both corresponding horizontal runs reach line $j$ intact. Let $D_j(s)$ be minimum cost so far, omitting unreachable states. Initially only the empty set occurs at cost zero.

Choose a mask of retained edges on line $j$. Let $v$ consist of all pairs joined by a complete segment in that mask. Reject exactly when $s\cap v$ is nonempty, since that closes a rectangle. Otherwise pass to $s\cup v$. The resulting minimum table is $F_j$. At the final line the answer is its smallest entry. To proceed one more column, choose a mask of retained horizontal edges and intersect the state with the set of pairs whose two levels are retained. This gives $D_{j+1}$. Each half-step charges the number of omitted edges. Every deletion set determines one sequence of masks and a rectangle is detected at its right side.

The strip check compares whole tables, including the sets of reachable states. Adding a number shifts every finite entry.

| Height | Identity | Initial minima of $F_j$ starting at $j=0$ |
|---|---|---|
| 1 | $D_2=D_1+1$ | 0, 1 |
| 2 | $D_4=D_2+3$ | 0, 2, 3, 5 |
| 3 | $D_6=D_5+2$ | 0, 3, 5, 7, 9, 11 |
| 4 | $D_{21}=D_{10}+30$ | 0, 4, 6, 9, 11, 14, 17, 20, 22, 25, 28, 30, 33, 36, 39, 41, 44, 47, 50, 52, 55 |

Transitions commute with uniform shifts, so the identities propagate indefinitely. These initial values and increments give the formulas for $n\ge h$.

### Counting and factoring the height-four optima

Keep only tight transitions, where the source minimum plus the mask cost equals the destination minimum. Every optimal path is tight at every step, since a cheaper prefix in the same state could replace a more expensive one. Count masks separately even when they produce the same state.

At width eleven only the empty state followed by the complete final vertical mask attains the minimum. Pull its weight one backward through the last column, summing over tight masks. The result at $D_{10}$ is a single weight one at the state $\{(0,1),(3,4)\}$, encoded by 513 with pairs in lexicographic order starting at bit zero. Pulling a unit weight at this state from $D_{21}$ back to $D_{10}$ returns weight 72 at the same state alone. Pulling it from $D_{10}$ to $D_0$ gives weight 72 at the empty state. The checker verifies these finite assertions. By the table identity the tight transitions repeat every eleven columns from $D_{10}$ onward. Hence the count is $72^k$.

Every optimal eleven-column block retains its right boundary and by reflection its left boundary. Glue any $k$ such blocks. A surviving rectangle crossing a seam would yield a surviving rectangle cut off at that intact seam inside its first block. The construction therefore gives $72^k$ distinct solutions of cost $30k$. This exhausts the count and restriction to the blocks recovers the choices uniquely.

