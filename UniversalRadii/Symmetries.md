# Exact symmetry groups and transporters inside one stable Cantor set

Write $S_\infty$ for the permutations of the natural numbers with pointwise convergence. For a group action the transporter from $z$ to $w$ is the set of elements carrying $z$ to $w$. On a subset of Euclidean space use only the relation $E(a,b,c)$ given by $|a-b|=|b-c|$.

**Theorem.** One compact perfect set $K$ of Hausdorff dimension zero occurs as the stable points on an arc of unit equilibria of a homogeneous integer polynomial field preserving norm and volume with all moving orbits periodic. Its full abstract equidistance automorphism group is $S_\infty$, acting by homeomorphisms. For every closed $H\le S_\infty$ and every Borel action of $H$ on a standard Borel space $Z$ there is a Borel injection $z\mapsto K_z$ into the Cantor subsets of $K$ such that

* every abstract equidistance isomorphism $K_z\to K_w$ extends uniquely to an automorphism of $K$,
* the extensions are precisely the elements of $H$ carrying $z$ to $w$,
* the correspondence respects composition and identifies pointwise convergence of the permutations with the compact-open topology on the isomorphisms.

For continuous actions on compact metrizable zero-dimensional spaces the injection can be a continuous embedding in Hausdorff distance. Every coded domain interprets full second-order arithmetic. Taking a one-point action realizes each $H$ as an entire automorphism group.

We use the arc realization of Cross31, *Universal escape profiles in a volume-preserving polynomial flow with only periodic motion*, Section 7, and refine the independent-angle construction of OrbitSpectra, *Equidistance on one compact set of stable equilibria*. The key change is to remove all freedom to permute auxiliary copies.

## 1. Countable data and rigid labels

Use one main sort $X=\mathbb N$ for the permuted points, a sort $T$ of all nonempty finite tuples of points and a sort $R$ of positions $(t,i)$ with $0\le i<|t|$. Use a separate fixed number sort $N$. Join each position to its tuple, its index in $N$ and its entry in $X$. For an arbitrary relation $A\subset T\times N$ include precisely the corresponding tuple-to-number edges.

Make $N$ rigid by the following additional sorts. Join each number to its own three ports in three port sorts and to its own membership vertex. Table vertices for each ordered pair and each of addition and multiplication join the first two argument ports and the result port of the third sort. Set vertices indexed by all binary sequences join exactly the membership vertices of their 1 bits. The arithmetic operations determine the standard numbers pointwise, since zero and one and then every successor are fixed. All other arithmetic vertices are determined by incidences, using extensionality for sets.

Compactify each countable sort separately by one point at infinity, using fixed effective enumerations. On each listed pair of incident sorts add every edge with an infinite endpoint, independently of $A$. The resulting relations are closed, since finite index tests and individual bit tests detect all missing pairs. Infinities will be marked. On finite indices the position neighbors of a tuple specify its exact length and ordered entries. Thus a sort-preserving isomorphism respecting infinity is precisely the action induced by a permutation $\sigma$ of $X$ with $\sigma A=A'$ for the destination relation, acting only on the tuple coordinate of $A$. Every such action is continuous, since permutations extend over the one-point compactifications.

## 2. Perfect spaces without extra symmetries

Let $C=2^{\mathbb N}$. Introduce five separate Cantor sorts $B,D_0,D_1,F_0,F_1$. For $i=0,1$ join
$$
 B_c\sim D_{i,c},\qquad D_{i,c}\sim F_{i,c},\qquad F_{i,c}\sim B_{ic},
$$
where $ic$ means prefixing a bit. Any sort-preserving automorphism induces the same map on all five copies and commutes with both prefix maps. Iterating forces every finite prefix of every sequence to be preserved, so all five copies are fixed pointwise.

For each compactified or Cantor sort $Y$ of Section 1 take two distinct sorts $Y^0,Y^1$, each $Y\times C$. Join both copies of $(y,c)$ to $B_c$. Join $(y,c)^0$ to $(y',c')^1$ exactly when $y=y'$, irrespective of $c,c'$. Thus the action on the first coordinate is a single bijection independent of copy and Cantor address. Implement each original incidence between zeroth copies at equal Cantor addresses. All these edge sets are closed.

Mark every main sort, including the five anchors and both copies of every sort, with a globally distinct integer $b\ge3$. At each vertex attach private paths of lengths $1,\ldots,b$, one of each. At infinite first coordinates also attach lengths $b+1,\ldots,b+M$, where $M$ exceeds all ordinary marks. Each path level is a separate homeomorphic copy of its attachment domain with identity edges along the path. Original vertices are precisely those of degree at least three. Counts of pendant paths recover each sort and infinity status. Different lengths eliminate all permutations of a vertex's attached paths. These additions are closed and effective for the full relation $A_*=T\times N$. The vertex space is independent of $A$.

All vertex sorts are perfect and so are the nonempty edge spaces. One can vary a shared Cantor address, the free addresses of the copy links, or the input address in a prefix edge. There are finitely many compact zero-dimensional sorts, and edges always run between different sorts.

## 3. One ambient equidistance structure

Use disjoint angle intervals in $(0,1)$ for the vertex sorts, coding each by binary sequences using interleaving and unary indices with the all-zero limit. Inside each successive cylinder choose disjoint rational child intervals of lengths at most $2^{-j^2}$ at depth $j$. Require all nonzero integer linear forms of coefficient bound $j$ on the list of intervals to avoid zero throughout their product. This is possible effectively by avoiding finitely many proper hyperplanes and shrinking around rational interior points. Hence distinct vertex angles are rationally independent in every finite tuple.

Keep vertex angles and add the angular mean of each edge. For $A_*$ this gives the ambient set and for $A$ a subset $K_A$, using the common arc described below. Vertices together with unordered edges form a compact disjoint union, with edges ordered by sort. Its map to angles is a continuous injection by independence, hence a homeomorphism onto its image. Perfectness follows from Section 2 and dimension zero from at most a constant times $4^j$ interval covers of length at most $2^{-j^2}$. For $A_*$ all forbidden address conditions are effectively open, so the full image is effectively closed by compact projection. Explicitly a finite open cover is recognized by pulling it back and finding a finite subcover together with the forbidden cylinders.

Pull the full image back by the angular coordinate $2\arctan x$ of the Cross31 arc. The resulting effectively closed set is an effective intersection of open neighborhoods, so the cited realization gives exactly this stable parameter set. On this arc chord length increases strictly with angular difference. For distinct triples a mean relation can involve only vertices as endpoints and their edge point as center. Indeed in the formal coefficient vectors, a unit vector cannot be a proper mean and the only distinct inputs averaging to a half sum must be its two units by support. Thus noncenters recover the vertices and existence of a center recovers adjacency. Arithmetic is interpreted on the zeroth copies at one fixed anchor address, by quantifying a $B$ vertex and using neighbors of the appropriate marked sorts. All choices give the same structure.

It follows that the isomorphisms between $K_A$ and $K_{A'}$ are precisely the permutations with $\sigma A=A'$. They act continuously on the compact vertex and edge spaces, and extend uniquely to the ambient set since all vertices are retained and every center is determined by its endpoints. Pointwise convergence to a permutation implies the same for inverses, hence uniform convergence on each compactified indexed sort by controlling finitely many indices and their preimages. The same holds on tuples and positions, then on the finite collection of products, paths and edge spaces. The angle homeomorphism transfers uniform convergence. Conversely evaluation on marked finite point vertices detects pointwise convergence. This proves the topology assertion.

The assignment $A\mapsto K_A$ is continuous and injective on the compact space of all relations. If a changing incidence has a large tuple or number index, its midpoint is uniformly close to an always present one with that coordinate at infinity, by uniform continuity. On the remaining finite rectangle the bits eventually agree.

## 4. Encoding all the transporters

In even label slots record the $H$-orbit of each tuple, using one distinct natural label per orbit. A permutation preserving these slots agrees on every finite tuple with some element of $H$, so lies in $H$ by closedness. Conversely all of $H$ preserves them.

First suppose $Z$ compact metrizable zero-dimensional and the action continuous. Choose countably many separating clopens $U_j$. Each has open setwise stabilizer. Indeed joint continuity and a finite cover of $Z$ give an identity neighborhood preserving membership and nonmembership. Choose a nonempty tuple $t_j$ whose pointwise stabilizer in $H$ is contained in this neighborhood. In odd slot $j$ mark $h t_j$ exactly when $h^{-1}z\in U_j$, leaving other tuples unmarked. This is well defined, equivariant and continuous in $z$, and the original tests at $t_j$ give injectivity.

For a general Borel action take a countable separating Borel family $U_j$. For a tuple $t$ of length $n$ put
$$
 V_t=\{h\in H:h(0,\ldots,n-1)=t\}.
$$
The nonempty such sets form a countable clopen basis. In odd slot $j$ mark $t$ when $\{h\in V_t:h^{-1}z\in U_j\}$ is nonmeager in $V_t$, with empty cosets unmarked. Left translation gives equivariance.

These tests are Borel. Give $Z$ a compatible standard Borel presentation in a Polish space. For Borel sets of pairs $(z,h)$ prove the section test simultaneously for every basic coset. For open sets it is nonemptiness of open sections, and countable unions give disjunctions. For complements use existence of a nonempty basic subcoset on which the original section is meager, by the Baire property. This proves the assertion by Borel induction. Equal codes force the sections for two points to agree modulo meager sets for each $j$. Otherwise one difference would be comeager in some basic coset, contradicting equality of its tests. A common $h$ outside all discrepancies exists by the Baire theorem for $H$. Separation then gives $h^{-1}z=h^{-1}w$, hence $z=w$. Combining injectivity with equivariance and the even slots proves the theorem.

## 5. Cantor dynamics and the limit of this classification

For a concrete application enumerate the clopen algebra of Cantor space by $X$. Record meet, complement and the graph of the action of a homeomorphism on clopens as tuple relations in distinct slots. These codes vary continuously for the compact-open topology since each clopen image test is locally constant. Every algebra isomorphism comes from exactly one Cantor homeomorphism by intersection of ultrafilters. Respect for the additional graph is exactly conjugacy. Thus every conjugacy lifts uniquely to an equidistance isomorphism and the full centralizer is recovered topologically, since stabilization of finite clopen partitions gives a neighborhood basis at the identity.

This also distinguishes two results of Xinan Dai, Wenhao Deng, Yingdong Shi, Tailin Wu and Yuchen Yang. Assuming their [Cantor minimal systems theorem](https://zenodo.org/records/22764617), even the minimal Cantor codes reach countable graph degree. All our relation codes reduce back to countable graph isomorphism by the indexed incidence construction in Section 1, with the fixed numbers instead marked individually by distinct finite pendant path counts, omitting the uncountable set sort. For example use disjoint marks at least three for each number and for each of the other sorts, so main vertices are distinguished from all auxiliary vertices.

Assuming their [minimal compact systems theorem](https://zenodo.org/records/22709864), general compact minimal conjugacy cannot reduce Borelly to this coded family. That preprint gives universal Polish orbit degree. Translation by $\ell^1$ on $\mathbb R^{\mathbb N}$ is a turbulent Polish action. Orbits are dense by finite support and meager by closed nowhere dense norm sublevels. In any convex basic neighborhood, finite-support moves within it split along straight segments into arbitrarily small norm steps and give a dense local orbit there. Thus [Hjorth's turbulence theorem, Theorem 8.1](https://logic.berkeley.edu/Tarski/tarski-lectures-hjorth.pdf#page=56) excludes classification by countable structures. Only these last degree comparisons depend on the two preprints.