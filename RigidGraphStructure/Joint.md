# A blockwise alternative for arbitrary graphs

The two sufficient tests can be used on different parts of the same graph. We give a deterministic comparison procedure with a specific alternative on any input on which it stops short. All numerical tests in the procedure are on explicit graph data.

**Theorem.** Fix a nonnegative integer $S$, a positive integer $r$ and an integer $k\ge2$. Use the following stable partition on each graph. Begin with any polynomial-time invariant named coloring, for instance one color. For every current color $D$ use the distance
$$
 d_D(x,z)=|(N(x)\mathbin{\triangle}N(z))\cap D|.
$$
For each $x$, record its old color, its neighbor counts to every color, and for every ordered pair of colors $C,D$ the histogram of $d_D(x,z)$ over $z\in C$. Refine by these records to stability. Use common record names for comparisons, rejecting discrepancies in color populations. This takes polynomial time. In particular for $x\in C$ the number $B_{CD}$ of members of $C$ at distance at most $3r$ in $d_D$ is independent of $x$.

For an ordered pair of stable colors $C,D$ consider these alternatives.

1. Every singular value of the rectangular matrix $M=A[C,D]$ above $S$ is simple.
2. The law $P_{CD}$ of two independent observations on columns $D$ of the same uniform hidden row in $C$ has $r_{1/10}(P_{CD})\le 0.77 k$. Each observation reports $\lceil |D|\log(100n)/r\rceil$ uniform column draws with replacement and their bits.
3. The explicit ball count satisfies $kB_{CD}\ge |C|$.

For fixed $S,r,k$, complete graph comparison is in deterministic polynomial time if **each ordered pair** satisfies at least one alternative. These choices may differ between pairs. No rank promises need to be verified. In fact the algorithm succeeds on a possibly larger, polynomial-time recognizable domain. If it fails its local test, it exhibits **one ordered pair** with both of these properties.

* $r_{1/10}(P_{CD})>0.77 k$.
* There is a singular value $\sigma>S$ of multiplicity at least two, and two rows of $C$ agreeing on all simple left spectral projections above $S$ whose difference has nonzero projection to the left $\sigma$-space.

The law is used only in the assertion. Alternative 2 implies 3. A failure makes no assertion about algorithms outside this test.

**Proof.** For each ordered pair take the left spectral clouds corresponding to **all simple** singular values above $S$. Use the eigenvalues of $MM^{\mathsf T}$ and the projector rule in [Spectra](Spectra.md). These are line clouds with groups of order at most two. If $kB_{CD}\ge |C|$, also form the components of the graph on $C$ at $d_D$-threshold $6r$. By the disjoint-ball and shortest-path arguments of [Paired, Theorem 3](Paired.md), there are at most $k$ components, each of $d_D$-diameter at most $12rk$. Add their names as one more coordinate with full symmetric group allowed. All coordinates are indexed by fixed color pairs and spectral or component roles. One may use a separate fixed symbol off the row color. Compare spectra and other fixed data first.

Form joint codes and perform equitable refinement with movable names as in [Spectra, Sections 1–2](Spectra.md). The naming group stays a subgroup of a product of groups of bounded order. Put $h=\max(2S^2,12rk)$. For any two vertices $x,z$ in one refined cell contained in $C$, the first alternative gives $d_D(x,z)\le 2S^2$ by the rectangular projection argument. The third gives $d_D(x,z)\le12rk$. The second implies the third by [Paired, Theorem 2](Paired.md), using just the columns in $D$. Its proof uses only the number of candidate rows being at most $n$.

Now test that in every ordered pair of refined cells the minority count per row is at most $h$, using the common density for choosing the bit. This test can be done on a single input by ordinary equality of the names. The distance bound on $D$ passes to every subset of $D$. Thus the average disagreement identity of [Spectra, Section 3](Spectra.md) proves the test whenever the hypotheses hold. On passing inputs [Components](Components.md) gives full comparison. All stages in this case use classical algorithms.

Otherwise choose a failing refined block inside $C\times D$. The average identity produces two rows in the same refined cell with $d_D(x,z)>h$. They agree in every retained coordinate. No component coordinate for this block could have been added. Thus $k B_{CD}<|C|$, proving the strict rank bound. With $w=e_x-e_z$, the inequality $\|M^{\mathsf T}w\|^2>2S^2$ forces some contribution from a left singular space above $S$. All simple such spaces annihilate $w$. This proves the two assertions on the same block. $\square$

**Growing parameters.** Subject to the inputs of [Spectra, case 2](Spectra.md), replace simple by multiplicity at most $d$ throughout, and replace at least two in the conclusion by greater than $d$. One may take
$$
 d=O(\sqrt{\log(n+2)}),\qquad
 k=O\left(\frac{\log(n+2)}{\log\log(n+3)}\right),\qquad
 S,r\le 2^{O(\sqrt{\log(n+2)})}.
$$
Use polynomial-time computable parameters. Each geometric coordinate has polynomial Fitting index by the argument in Spectra. Each symmetric coordinate has polynomial order. Their direct product has the same two transport layers by increasing $t$ to cover $k$, $h$ and the geometric bound. Intersecting the series with subgroups retains it. Hence [Cosets, Corollary 3](Cosets.md) and the second regime of Components give polynomial time.

**A consequence for ordinary languages.** Fix the explicit one-input test just proved, with a deterministic starting coloring. The languages of pairs of passing rigid graphs that are isomorphic, and of pairs of passing rigid graphs that are nonisomorphic, both belong to $\mathsf P$. Indeed reject a failing graph and compute the full self-groups on passing inputs to check rigidity. This is stronger than an unambiguous verifier on that restricted domain. Nothing here proves that every rigid graph passes.
