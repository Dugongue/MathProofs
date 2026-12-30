# Period means beyond classification by countable structures

Use the arc in *A single arc tracing the hyperspace of compact star-shaped sets* with four observed coordinates. Define $x\sim y$ if the two compact sets of limiting individual period means $M_x,M_y$ are homeomorphic. The field, arc and observation remain fixed.

**Theorem.** Homeomorphism of all nonempty compact subsets of the plane Borel reduces to $\sim$. In particular countable graph isomorphism is strictly below $\sim$ in Borel reducibility. This holds even though every $M_x$ is contractible and every moving orbit of the field is periodic.

The surjection and Borel section of the arc theorem give both reductions between $\sim$ and homeomorphism of compact stars in the four-ball. It suffices to construct stars encoding planar compacta. Compress the plane homeomorphically into the open unit square, which induces a continuous map on nonempty compact subsets.

## 1. Padding a compactum

For nonempty compact $X\subset[0,1]^2$ form a compact space $D_X$ in three-space. Include $X\times\{0\}$ and, at each height $2^{-j}$ for $j\ge1$, all points above the mesh $2^{-j}$ square grid in the unit square whose horizontal distance to $X$ is at most $2\cdot2^{-j}$. These added points are isolated and their set of accumulation points is exactly the base. This follows from the distance bound and nearest grid approximation.

Any homeomorphism of bases extends to a homeomorphism of padded spaces. Enumerate the isolated points on both sides. Alternately take the first unmatched point on one side and match it to an unused isolated point on the other within $1/j$ of the image of a nearest base point at step $j$, using the inverse on reverse steps. Infinitely many choices exist near each base point. This is a bijection. For any sequence of distinct matched pairs, distances of both points to their respective bases tend to zero by finiteness away from the bases. By uniform continuity of the base homeomorphism and its inverse, the distance between the image of the first nearest base point and the second nearest base point tends to zero, regardless of the direction of the matching step. This proves continuity both ways.

## 2. Recovering the base intrinsically

Embed $D_X$ in the unit sphere of four-space by $u\mapsto (u,1)/|(u,1)|$ and take the union $S_X$ of the closed radii to those directions. This is the topological cone on $D_X$. The assignment is Borel in the Hausdorff hyperspaces. At each finite stage use only finitely many closed grid tests and the continuously varying base. The truncations converge in Hausdorff distance, and taking directions and radii is continuous.

Inside $S_X$ recognize the points having an open neighborhood homeomorphic to $[0,1)$ with the marked point corresponding to zero. These are exactly the outer endpoints of isolated directions. Indeed such endpoints have the specified neighborhoods. Any point strictly inside a radius lies on an arc passing through it from both sides, which cannot happen at zero of a half interval by injectivity on a small subarc. The apex also lies inside an arc using two different directions. At a base direction's outer endpoint one could shrink a proposed half interval to stay away from the apex. Every open neighborhood there away from the apex meets an isolated direction and its complement, which separate that neighborhood by the continuous direction projection. This contradicts connectedness.

Consequently the accumulation set of the intrinsically recognized points is a copy of $X$. A homeomorphism of stars recovers a homeomorphism of bases. Conversely the extension of Section 1 induces a homeomorphism on cones. Composing with the arc section proves the reduction.

## 3. Separation from the stable Cantor problem

By Cheng Chang and Su Gao, [The Complexity of the Classification Problems of Finite-Dimensional Continua](https://arxiv.org/abs/1904.09634), Theorem 2 for $C_2$, homeomorphism of subcontinua of the unit square is strictly above countable graph isomorphism. These continua are nonempty, so the reduction applies. This proves strictness. The standard coding of countable structures by graphs then rules out complete countable-structure invariants assigned Borelly.

In contrast, the homeomorphic equidistance problem on the Cantor subsets in OrbitSpectra, *Equidistance on one compact set of stable equilibria*, has exactly countable graph degree. Assuming the theorem stated by Dai, Deng, Shi, Wu and Yang in [The Borel complexity of conjugacy for Cantor minimal systems](https://zenodo.org/records/22764617), the periodic-mean problem above therefore also strictly exceeds minimal Cantor conjugacy. No upper bound by general minimal conjugacy is needed for this separation.