# Optimal slice subspaces of graph tensors

For graph tensors we determine **all** optimal tuples of slice subspaces. Over every field they are coordinate tuples, even after extending the field. There are at most $d^k$ tuples for order $d$ and slice rank $k$, with equality precisely for disjoint edges. In order three the points can carry nilpotents. We identify their local rings and show that computing the multiplicity at one specified optimal tuple is #P-hard even with the rank supplied. The same sharp upper bound $d^k$ holds counting multiplicity, with additional equality cases in order three.

Applied to a Boolean verifier, the same argument realizes its accepting witnesses as an entire slice incidence scheme, including its behavior in families over the integers. The resulting sparse tensors have a rank gap of one. A variant has rank fixed across the parameters and one designated solution, and deciding uniqueness is coNP-complete. We count ordered decompositions over finite fields as well. These conclusions concern specific families. They leave unrestricted P versus NP open.

The starting points are [Ganz's graph tensors](https://hexagonmath.org/2612.04195v3), the study of equivalence of slice decompositions by [Karam](https://arxiv.org/abs/2308.07101), and the witness construction in [Theorem 4 of the companion note](../BooleanComplexityAndSymmetry/algebra.md). A minimum vertex cover and a minimum cover of the tensor entries can be different objects. A single graph edge already gives two vertex covers of size one but $d$ different optimal slice tuples.

## 1. The incidence scheme

Let $T\in\bigotimes_{i=1}^d V_i$, with $d\ge 3$. For a dimension vector $r$ let $\mathcal S_r(T)$ be the closed subscheme of $\prod_i\operatorname{Gr}(r_i,V_i)$ cut out by
$$
 T=0\quad\text{in}\quad\bigotimes_i(V_i/U_i).
$$
Here $U_i$ are the tautological subspaces. Let $\mathcal S^{[k]}$ denote the disjoint union over $\sum r_i=k$. Over a field the smallest $k$ admitting a rational point is the slice rank. Indeed the kernel of the quotient is the sum of the spaces with one factor restricted to $U_i$, by expanding in adapted bases. This description also specifies the equivalence on minimal decompositions used below. Two have the same tuple when the one-variable factors span the same subspace in each mode.

Take a simple graph with vertices properly colored by modes $1,2,3$. For each edge use its two vertex indices in their modes and a **private** index in every other mode, different for every edge. Sum the corresponding elementary tensors with any nonzero weights. Isolated or unused indices are allowed. The support forms a $d$-partite hypergraph $\mathcal H$ in which any two distinct edges share at most one index. A transversal is a set of indices meeting every hyperedge.

**Theorem 1.** Write $k$ for the minimum vertex cover number of the graph. Its tensor has geometric, partition and slice rank $k$. The reduced scheme underlying $\mathcal S^{[k]}$ is the disjoint union of one copy of the ground field spectrum for each minimum transversal of $\mathcal H$. For $d\ge4$ the full scheme is reduced. For $d=3$ its local rings are given in Section 2.

More explicitly, choose a set $A$ of original vertices. Write $G-A$ for the induced residual graph. The number of tuples is
$$
 \sum_{\substack{A\subseteq V(G)\\|A|+|E(G-A)|=k}}(d-2)^{|E(G-A)|}.
$$
All these residual graphs are matchings together with isolated vertices.

**Proof of the rank claims.** A vertex cover gives a transversal, and any transversal becomes a vertex cover of no greater size by replacing private indices by endpoints. The minimum sizes therefore agree. In order three the geometric rank equality follows from the bilinear stratification in [Section 1 of the companion note](../BooleanComplexityAndSymmetry/algebra.md). For $d\ge4$ use mode $d$ as output. Each output equation of the multilinear zero locus is one monomial times a unit, since each output index is private. Its codimension is the smallest number of input indices meeting all the monomials. The same replacement argument gives $k$. In every order geometric rank is at most partition rank. For each partition summand set its factor on the side away from the output equal to zero. These homogeneous equations have a common zero and their number bounds codimension by the height theorem. Partition rank is at most slice rank and the transversal gives $k$ slices.

Every selected index in a minimum transversal has an **exclusive** edge, one meeting that transversal only there. A selected private index is therefore the sole choice on its edge. Two such edges cannot meet, since one could replace the two choices by their common vertex. Given the original choices $A$, precisely the edges of $G-A$ require one private choice each. This proves the formula for transversals.

### Why a noncoordinate point would give a tangent at a coordinate point

Give every original vertex a separate formal weight. On each edge give all but one of the private indices new independent weights and set the last weight equal to the negative sum of the others on the edge. All index weights within each mode are distinct, using simplicity of the graph. Give unused indices independent weights. A specialization to integers avoiding the finitely many equality hyperplanes keeps them distinct. The resulting diagonal action of the multiplicative group preserves $T$ since each edge has weight sum zero.

Over an algebraic closure every tuple has a specialization along this action at zero to a coordinate tuple of the same dimensions. Indeed order the basis in each mode by increasing weight and take row echelon bases of the subspaces. Scale each row by the inverse of the weight monomial of its pivot. All nonpivot entries to the right acquire strictly positive powers of the parameter. At zero only the pivot entries remain. The quotient equations are closed, so the limit is again a solution. At a coordinate tuple they say precisely that the selected indices form a transversal.

If the original point is noncoordinate, the first nonconstant coefficient of this curve in the pivot chart is nonzero and solves the linearized equations. This follows by taking the lowest positive power in the equations after substitution, including in positive characteristic. More generally, it suffices to show that each coordinate optimum has an Artinian local ring. No nonconstant curve can specialize to such an isolated point.

### The linearized equations

In the pivot chart at a minimum transversal $S$, write $x_{v,a}$ for displacement of a selected index $v$ toward an unselected index $a$ of the same mode. Modulo the subspaces the selected basis vector is replaced by $-\sum_a x_{v,a}e_a$. Thus each exclusive edge at $v$ contributes a nonzero scalar times $x_{v,a}$ to the row indexed by the edge with $v$ replaced by $a$. Other edges contribute no linear terms. A cancellation in this row needs a different exclusive edge with at least $d-2$ common indices with the first edge. For $d\ge4$ this is impossible. This part applies to any support with pairwise intersections of size at most one and any diagonal action as above.

Suppose $d=3$. First consider an original selected $v$ with at least two exclusive edges. Each has the form $(v,b,p)$ up to mode order, where $b$ is an outside vertex and $p$ is the private index of the edge. In the row $(a,b,p)$ no different contributing edge can contain $p$, which occurs only once. The only possible partner is an exclusive edge on $a,b$ and a selected index in the mode of $p$.

* If $a$ is private it must label a graph edge from $b$ to a selected vertex. It cannot do so for two distinct outside neighbors $b$ of $v$.
* If $a$ is original, the edge from $a$ to $b$ would have to use a selected private index. Such edges form a matching, so again at most one neighbor is possible.

Consequently at least one row forces $x_{v,a}=0$ for every $a$. All remaining possible nonzero displacements have sources with exactly one exclusive edge. Cancellation would now require two such exclusive edges meeting in an outside vertex $b$. Replace their two sources by $b$. An edge containing both sources could obstruct this exchange. We check this issue next.

If one source is private, it occurs only on its own exclusive edge and no such obstruction exists, contradicting minimality. If both sources are original, the exchange works unless they are adjacent in the graph. Thus only triangles remain.

## 2. The exact local ring in order three

At the given transversal call $x,y$ a pair if they are adjacent selected original vertices, each having just one outside neighbor, the same vertex $b$. For fixed $b$ all selected vertices whose only outside neighbor is $b$ must be pairwise adjacent by the exchange just proved. There are at most two of them since the graph is properly three-colored. Consequently pairs are disjoint. Let $H$ have one vertex per pair, joining distinct pairs when a graph edge connects their members.

**Local formula.** The local ring is
$$
 F[t_i:i\in V(H)]/(t_i^2,\ t_i t_j\text{ for }ij\in E(H)).
$$

Indeed write $p_x,p_y$ for the two private indices on $xb,yb$. For this pair the two surviving displacements are $x\to p_y$ and $y\to p_x$, in the correct modes because of the triangle. The row $(b,p_x,p_y)$ relates them by a single linear equation with two nonzero coefficients. There are no other linear constraints on them since both sources have just one exclusive edge. Take one displacement as $t_i$ and the other as its specified nonzero scalar multiple.

To justify this substitution in the full local ring, take the ideal $J$ generated by all other displacements and all those linear relations. The linear parts of the equations on rows containing at least one outside original vertex span the generators of $J$ as linear forms, by the preceding tangent analysis. All linear contributions occur on such rows, as every exclusive edge retains at least one original vertex. Nonlinear terms only arise from edges with two selected original vertices. Their private coordinate is unselected, so to contribute on these rows at least one displacement must target an original vertex and hence belong to $J$. Thus $J\subseteq\mathfrak m J$ for the local maximal ideal $\mathfrak m$, and Nakayama's lemma gives $J=0$.

After the linear substitution, an edge joining two selected pair members contributes their parameter product times a unit to a row of three private indices. This row is unique. Its stationary private index labels the edge with both endpoints selected, whereas each of the two displaced indices labels an edge with only one endpoint selected. Each member has only one surviving target. Hence the resulting equations are exactly the indicated monomials, including each square from its own pair edge. The quotient is already local and Artinian. For $d\ge4$ the zero tangent calculation gives the residue field by Nakayama's lemma. The specialization argument proves Theorem 1 over the algebraic closure, and all coordinate points and local presentations are defined over the given field.

The length at the point is the number of independent sets of $H$, by the surviving monomials. The largest degree of a nonzero power of the maximal ideal is the independence number. Both statements hold in every characteristic.

**Realization.** Every simple graph $H$ arises this way. For each vertex $i$ take a disjoint triangle $x_i,y_i,b_i$ in colors $1,2,3$. Orient each edge $ij$ of $H$ arbitrarily and add $x_i y_j$ for orientation $i\to j$. Select every $x_i,y_i$. The disjoint triangles certify optimality at $2|V(H)|$. The formula gives precisely the prescribed $H$. Consequently computing local length is #P-complete on this explicit family under polynomial-time Turing reductions, by the complement bijection between independent sets and vertex covers and [Valiant's counting theorem](https://doi.org/10.1137/0208032). Testing $\mathfrak m^s\ne0$ is NP-complete by [Independent Set, equivalently Vertex Cover](https://doi.org/10.1007/978-1-4684-2001-2_9). This uses a specified point and a known rank. It requires neither finding the point nor solving the rank problem first.

**Point bound.** For a transversal number $k>0$ branch on one hyperedge and select one of its $d$ indices. In each branch delete the edges hit by that choice. The residual transversal number is at least $k-1$, and a larger number gives no solutions of size $k$ in that branch. Induction from the empty hypergraph gives at most $d^k$ optimal transversals. If two edges share $v$, branch first on the first edge. Equality requires all branches to attain their bound and have disjoint outputs. Choose an index different from $v$ on the first edge. The second edge remains since intersections have size at most one. By branching next on that second edge, equality forces a solution also choosing $v$, duplicating an output in the original $v$ branch. Thus equality requires disjoint edges, which suffice. This counts geometric points, without multiplicity.

**Theorem 1.1.** The length of $\mathcal S^{[k]}$ is at most $d^k$. For $d\ge4$ equality requires and suffices that all nonisolated components be single edges. For $d=3$ the allowed nonisolated components are single edges and triangles.

**Proof.** Only order three remains. Count transversals decorated by an independent set of pairs in the local formula. This number is the length, and it multiplies over disjoint components. Induct on the number of graph vertices. Suppose $v$ has degree $b\ge3$.

* If $v$ is selected, no incident private index is selected. Deleting $v$ leaves an optimum of size $k-1$ in $G-v$, since a smaller solution could be extended by $v$. All pairs avoiding $v$ persist since their outside neighbors are unchanged. At most one pair includes $v$. Given the reduced transversal, restoring $v$ determines that possible pair, so the decoration has at most two lifts. This contributes at most $2\cdot3^{k-1}$.
* If $v$ is outside, either all its neighbors are selected, or one neighbor is omitted and the corresponding private index selected. This follows from the matching property. In each case remove $v$ and all its selected neighbors and discard the incident private indices. The remainder is optimal of size $k-b$, since the $b$ fixed choices cover every discarded edge. Every remaining selected vertex retains its outside neighbors, as none was adjacent to $v$. A pair involving a removed selected neighbor would have to consist of two such neighbors with common outside vertex $v$. There is at most one such pair. When a private index at $v$ was selected there is none, since a selected neighbor with sole outside neighbor $v$ and that private index could both be replaced by $v$. Thus the all-neighbor choice has at most two lifts of each residual decoration and the $b$ omission choices have at most one each. The contribution is at most $(b+2)3^{k-b}$, or zero when $k<b$.

The sum is strictly less than $3^k$ since $(b+2)/3^b\le5/27$ for $b\ge3$. For maximum degree two, triangles are isolated components. A triangle has three ordinary two-vertex covers of local length two each and three choices of a vertex and the opposite private index of length one each. Its total length is $9$. Every other component has no triangle and therefore is reduced, so the point bound applies with equality exactly for isolated vertices and single edges. This proves the theorem.

## 3. A verifier as a family of slice incidence schemes

Let a Boolean circuit on $w$ have outputs $V(w),P_1(w),\ldots,P_m(w)$. Put $R=\mathbb Z[z_1,\ldots,z_m]$ and $J_w=(z_i:P_i(w)=0)$.

**Theorem 2.** For every fixed $d\ge3$ there is an order-$d$ tensor over $R$ and an integer $k$ such that
$$
 \mathcal S^{[k]}(T)\ \simeq\
 \coprod_{w:V(w)=1}\operatorname{Spec}(R/J_w)
 \quad\text{over }\operatorname{Spec}R .
$$
The tensor has a binary constant part plus the $m$ parameters in disjoint superdiagonal positions. Each mode length is at most linear in the circuit description including inputs and outputs. Each index occurs at most three times, different support positions share at most one index, and every specialization to a field is concise. In each such fiber write $N$ for the number of accepting $w$ with all $P_i(w)=1$ when $z_i\ne0$. The geometric, partition and slice ranks are all $k+[N=0]$. One can arrange a single prescribed dimension vector $r$ for every tuple at level $k$, independent of the witness and the parameters.

Thus the entire incidence projection at this level is finite. Its image ideal is $\bigcap_{w:V(w)=1}J_w$ already scheme-theoretically, by the map to the product of the displayed coordinate rings. Repetition of a coordinate plane contributes separately to the incidence scheme even when it does not change the image.

### The graph and the dimension vector

Use the graph construction in [Theorem 4 of the companion note](../BooleanComplexityAndSymmetry/algebra.md), up to and including the vertex-cover step. Recall the properties used here. On the witness and an extra bit $g$ the circuit computes $g\wedge V$ and $e_i=g\wedge\neg P_i$. Cycles encode bits by parity classes of independent sets. Gate input patterns have uniquely determined indicator bits, using exactly-one constraints and binary exclusions. Each constraint clique permits exactly its true occurrence at equality. A final singleton demands $g\wedge V$. Each marker is a leaf of a three-leaf star and its optional edge forbids $e_i=1$ when active. These edges run from color 1 to color 2. The independence upper bound $B$ adds half each cycle length, one per clique and three per star. Equality enforces exactly the specified witnesses with unique extensions. The choice $g=0$ always achieves at least $B-1$ by omitting the output singleton. Every selected vertex in a cover complementary to an equality case has at least two **fixed** edges to outside neighbors. The graph has maximum degree three. Ports of prescribed parity and color on each cycle can be added at constant cost per port.

Here is how to balance the dimension vector. Use three copies, cyclically rotating the first three colors. In copies two and three omit the final output singleton and its edge, keeping the unused port. Omit the optional edges in these two copies as well, keeping all stars. Couple each input bit, including $g$, across the three copies by a cyclic chain of implications. Use one binary exclusion per implication, joining a new port for value one in a copy to a new port for value zero in the next. Give both types of ports color 1 before rotation, so these links are proper. Use identical cycle lengths, port orders and colorings before rotation in all copies. There is no change to the degree bound.

Take the sum of the three individual independent-set bounds, omitting the two absent singleton contributions. Equality forces the inputs to agree. Deterministic gate choices then force all copies to agree, with the first copy alone checking the final output and the enabled predicates. Taking $g=0$ in all three still loses only one. The two-fixed-neighbor property persists. At equality the three selected vertex sets correspond exactly before rotation, because the first output singleton is outside the cover. Hence the number selected in each of the first three modes is the same known integer $h$, equal to the first copy's vertex count minus its bound. The graph cover number is $3h+[N=0]$.

### Keeping all mode indices active

Make the graph tensor of Section 1, keeping all private labels even for absent optional edges. On optional edge $i$ use coefficient $z_i$. Each of its $d-2$ private indices $p$ could disappear. For each such $p$ choose a new index $u_p$ in mode 1 and add three weight-one entries. The first uses $u_p,p$ and fresh indices elsewhere. The other two use $u_p$ and entirely fresh indices elsewhere, with no reuse. Write $L=m(d-2)$ and $k=3h+L$. The degree and pairwise intersection claims follow directly. Every index occurs in a fixed entry, so the row supports of each flattening are nonempty and disjoint. The optional entries have no indices in common with one another and can be placed first on the superdiagonal.

Each $u_p$ costs one additional slice. For the reverse bound project away the fresh mode-2 indices in the first and third new entries at every $p$. What remains is the graph tensor plus $L$ disjoint scalar products of $d-1$ input coordinates, each with its own output. The codimensions add. Restricting the input variables to a linear subspace cannot raise the codimension of this homogeneous zero locus, by the dimension bound for intersecting a largest component through the origin with linear equations. Geometric rank therefore gives the same lower bound on the original tensor.

At level $k$ a transversal in any fiber has to use at least $L$ new indices to meet the second and third entries at each $p$. None helps cover a graph edge. Hence exactly one per $p$ must be selected, necessarily $u_p$. The graph choices then form a minimum transversal of size $3h$. None is private. Otherwise replace every private choice by one of its endpoints, obtaining a graph cover of size at most $3h$ and therefore exactly $3h$. No replacement could duplicate another choice. A replacement vertex could have only its replaced edge leading outside this cover, contrary to the two-fixed-neighbor property. We have the required bijection on coordinate tuples, with dimension vector
$$
 r=(h+L,h,h,0,\dots,0).
$$

### Excluding extra points and infinitesimal structure

Extend the formal weights from Section 1. Give each $u_p$ its own weight. On each added entry choose independent weights for all fresh indices except one, solving the weight-sum equation for that one. Take mode 2 as the solved mode. Within that mode the dependent weights are distinct. Across different $p$ they involve different $u_p$, and for the same $p$ their remaining summands are distinct by freshness and the presence of the old $p$ in just the first entry. This works also when $d=3$.

In any fiber the specialization argument applies. At a coordinate solution each $u_p$ has an exclusive entry with all other indices occurring only once. Its displacements vanish in the tangent equations. For a selected graph vertex there are two exclusive fixed edges with distinct outside neighbors. Their fixed private indices occur only once. In order three the argument of Section 1 for two exclusive edges applies after the $u_p$ displacements have vanished. For higher order use the pairwise intersection argument there. Thus the tangent space in the fiber is zero. Every geometric point is coordinate.

We give the relative argument since reduced fibers alone need not determine the family. Work on the pivot chart of the tuple for a particular accepting $w$ at parameters zero. The only coordinate tuple in this chart is that same tuple. In the chart ring of the incidence scheme let $I$ be the ideal of all displacements. All geometric points annihilate $I$, so it lies in every maximal ideal. On any residue field the rows used to eliminate the displacements above have zero constant term **over $R$**. For the $u_p$ rows this follows from the fresh indices. For the graph rows it follows from the fixed private index, which occurs only once, on an edge containing the selected source. In particular no optional parameter occurs as a bare constant on these rows. The linear coefficient matrix on these rows has full column rank at every maximal ideal of the chart by the same tangent calculation. Locally at each such ideal an invertible minor gives $I\subseteq I^2$. Nakayama's lemma now gives $I=0$ everywhere on the chart.

With displacements zero the surviving quotient entries are exactly $z_i$ for $P_i(w)=0$. The marker is outside the cover and the port for $e_i=1$ is outside precisely for these $i$. This gives the claimed chart ring $R/J_w$. The charts are disjoint and exhaustive since a geometric point is coordinate and fits only its own pivot chart. This proves Theorem 2.

## 4. Counting subspaces and actual decompositions

Supply a universal circuit verifier, guessing its instance bits together with the witness. Use two predicates per instance bit to pin its value, and require zero padding for unused witness bits. On parameters specifying exactly one value for each bit, $N$ is the number of accepting witnesses of that instance. This includes every #P function under parsimonious reductions by verifying a string of nondeterministic choices with unique padding. Thus on a polynomial-time constructible sequence of sections the following hold on binary parameters.

* Nonemptiness at level $k$ is NP-complete. Counting **all** tuples at that level is #P-complete under parsimonious reductions, over every field. For membership one guesses an index set in fixed bit encoding, using the proven classification.
* To have rank fixed across the parameters, replace $w$ by $(b,w)$ and accept either $b=0,w=0$ or $b=1,V(w)=1$. Use $\neg b\vee P_i(w)$ as predicates. The count is $1+N$, with a designated tuple known before the parameters are supplied. Thus finding a second optimal tuple in the decision sense is NP-complete, and deciding uniqueness of the optimal tuple is coNP-complete. The count is #P-complete under polynomial-time metric reductions, subtracting one. This variant has rank exactly $k$ everywhere, with $k$ taken from its own construction.

Over a fixed finite field $\mathbb F_q$ we can also count ordered length-$k$ decompositions. Specify each term by its mode, a one-variable vector and the complementary tensor, keeping both factors and all scalar choices. Put $n_i=\dim V_i$ and
$$
 D=\sum_i r_i\prod_{j\ne i} n_j-\prod_i n_i+\prod_i(n_i-r_i).
$$
For each level-$k$ tuple in Theorem 2 the number is exactly
$$
 \binom{k}{r_1,\ldots,r_d}
 \left(\prod_i|\mathrm{GL}_{r_i}(\mathbb F_q)|\right)q^D.
$$
Indeed a minimal decomposition has independent vectors in each mode, since any dependence shortens it by collecting terms. Choose the mode order and an ordered basis of each $U_i$. The remaining summation map from complementary tensors is linear with image precisely the kernel of the quotient in Section 1. Its nullity is $D$, giving the claimed fiber size. No zero summands occur by minimality. Every slice has a unique possible mode on this family. Changing its mode in the decomposition would give a different dimension vector at level $k$, contrary to Theorem 2. For ordered slices recorded only as tensors, divide by $(q-1)^k$ for the rescalings. For unordered slices divide further by $k!$, since two proportional summands would shorten the decomposition. These factors have polynomial bit length for fixed $d$ and explicit arrays.

The total is this common factor times $N$, or times $1+N$ for the fixed-rank variant. Hence counting ordered length-$k$ decompositions is #P-complete under polynomial-time metric reductions, even on the known-rank family. Membership for this convention just verifies the explicit list. This does not assert #P membership for counting *minimum* decompositions of an unrestricted tensor when the minimum is unknown.

## 5. Optimization, counting and the P versus NP question

A different specialization separates the proof obligations of several approaches. On the edges of the complete graph on even $n$ vertices let $w$ select a perfect matching and let $P_e(w)=\neg w_e$. Then nonzero parameters forbid edges. Theorem 2 realizes the set of perfect matchings of every remaining graph as the full lower-level fiber. The rank test is in P by [Edmonds's matching theorem](https://ftp.eecs.umich.edu/~pettie/matching/Edmonds-paths-trees-flowers.pdf). Counting that fiber is #P-complete under polynomial-time Turing reductions by restriction to bipartite graphs and [Valiant's permanent theorem](https://doi.org/10.1016/0304-3975%2879%2990044-6).

There is a stronger statement for the real convex hull of the index indicators of the level-$k$ tuples. Choose the verifier so this polytope is affinely isomorphic to the perfect matching polytope of the remaining graph. At each vertex check exactly one incident edge by a running OR and a test for simultaneous truth of the preceding OR and the next bit. Require final coverage and absence of conflicts at every vertex. On a perfect matching every running OR is the sum of its prefix bits. For its two successive inputs $a,b$ the four pattern indicators are $1-a-b,b,a,0$, since they cannot both be one. The conflict test has the same input patterns. Subsequent conjunctions of satisfied demands have constant inputs. The flag $g$ is one, and predicates and their enabled versions use only unary operations or one constant input. Thus every gate bit and every pattern indicator in the graph construction is affine on the matching vectors. The auxiliary exactly-one bit is a sum of pattern indicators. Each cycle choice, unique selectable clause occurrence, complementary cover choice and tag choice is consequently affine as well. Conversely each original bit is read from a designated cycle position, complementing if necessary. These two affine maps are inverse on the vertices and hence on their convex hulls.

At zero parameters this gives extension complexity $2^{\Omega(n)}$ by [Rothvoß](https://arxiv.org/abs/1311.2369), with mode lengths $O_d(n^2)$. Yet linear optimization over the whole tuple polytope is in P by [weighted matching](https://nvlpubs.nist.gov/nistpubs/jres/69B/jresv69Bn1-2p125_A1b.pdf). To enforce perfect cardinality one may add to each edge weight a common bonus exceeding twice the sum of absolute weights.

The universal verifier shows that a polynomial-time test for a second optimal tuple on the designated constant-rank family would imply P equals NP. The matching example explains why neither counting hardness nor a lower bound for ordinary linear extended formulations implies a general decision lower bound. Likewise, a known rank, a supplied optimal point, or an explicit local presentation need not make the associated counting tasks easy. No general Boolean circuit lower bound or polynomial-time satisfiability algorithm follows here.

## 6. A degree-three versus degree-four threshold at a supplied optimum

The local ring formula and the exact witness transfer give a sharp transition **within order-three graph tensors**. Here degree is the maximum vertex degree of the simple properly three-colored graph, equivalently the maximum number of support positions incident to any one index for a nonempty graph. The graph, a minimum transversal and its size are supplied. We study the local ring at this point of the optimal slice incidence scheme. Let $\mathfrak m$ denote its maximal ideal, and take $\mathfrak m^0$ to be the full local ring.

**Theorem 3.** In every characteristic the following hold.

* For maximum degree at most three, the entire Hilbert function, the length and the nilpotency index are computable in deterministic polynomial time.
* At maximum degree four, deciding $\mathfrak m^s\ne0$ is NP-complete, and computing $\dim_F(\mathfrak m^s/\mathfrak m^{s+1})$ is #P-complete under parsimonious reductions. This holds already when $\mathfrak m^{s+1}=0$ and $\mathfrak m^{s-1}\ne0$ are guaranteed for the specified $s\ge1$.
* At maximum degree four computing the total local length is #P-complete under polynomial-time Turing reductions.

The hardness assertions hold for explicit constructions with a known rank and optimum for every input. For membership on supplied optimal transversals we use the promised input convention. The combinatorial tests below also give total extensions to arbitrary well-formed graph and subset descriptions by just forming the indicated pair graph whenever the local pair rules hold, with a fixed default on malformed descriptions.

**Proof.** By Section 2 the Hilbert series is exactly the independence polynomial
$$
 I_H(z)=\sum_{A\ \mathrm{independent\ in}\ H} z^{|A|}.
$$
Indeed monomials for the independent sets form a basis, and $\mathfrak m^s$ is spanned by those of degree at least $s$. This gives the membership assertions by guessing subsets in their fixed binary encoding.

Each member of a pair uses two of its graph edges on the defining triangle. For maximum degree three this leaves at most one edge per member, so the pair graph has maximum degree at most two. Compute the polynomial on its path and cycle components and multiply. On a path of $j$ vertices use $P_0=1$, $P_1=1+z$ and $P_j=P_{j-1}+zP_{j-2}$. On a cycle of $j\ge3$ vertices use $P_{j-1}+zP_{j-3}$ by conditioning on one vertex. The integer coefficients have linear bit length. Evaluation at one and one plus the polynomial degree give length and nilpotency index.

Conversely **every** simple graph $H$ of maximum degree four is the pair graph of a degree-at-most-four example. Orient $H$ with both indegree and outdegree at most two. To do this connect the odd-degree vertices in each connected component to an auxiliary vertex and orient an Euler tour, then remove the added edges. Use the triangles of Section 2 and the edge $x_i y_j$ for every oriented edge $i\to j$. The two triangle edges at each $x_i,y_i$ leave room for these new incidences. This graph has rank $2|V(H)|$ and the specified optimum selecting all $x_i,y_i$.

Given any verifier, take as $H$ the maximum-degree-three graph in [the earlier witness construction, Theorem 4](../BooleanComplexityAndSymmetry/algebra.md#5-a-version-preserving-the-number-of-witnesses), before the edge tensor step. Let $s$ be its independence upper bound. Its independent sets of size $s$ correspond bijectively to accepting strings, and it always has an independent set of size at least $s-1$. Thus in the new graph tensor
$$
 \mathfrak m^{s+1}=0,\qquad \mathfrak m^{s-1}\ne0,\qquad
 \dim_F\mathfrak m^s=\#\{\text{accepting strings}\}.
$$
This gives the claimed hard coefficient without cancellation, and one bit of nilpotency decides existence. The original graph of the verifier and the graph of triangles play different roles. The former carries the witness information. In the latter the disjoint triangles alone certify the optimum, independently of whether any string is accepted.

Finally let $H$ again be that subcubic verifier graph and $v=|V(H)|$. For $j=1,\ldots,v+1$ attach one private path of $j$ new vertices to every vertex of $H$, joining its first vertex to the old one. Call the result $H_j$. It has maximum degree at most four. If $a_j=P_j(1)$ is the number of independent sets on a path, then
$$
 I_{H_j}(1)=a_j^v I_H(a_{j-1}/a_j).
$$
Indeed an included old vertex forbids its first new neighbor. The ratios are distinct since consecutive $a_j$ are coprime by their recurrence and the positive denominators strictly increase. Each left side is the local length at the specified triangle optimum realizing $H_j$. Interpolation over the rationals recovers the hard coefficient in polynomial time. The integers $a_j$ have $O(j)$ bits, and the products and rational differences in the interpolation formula have polynomial bit length. This interpolation is on integer counts regardless of the ground field. $\square$

### An individual hard bit with easy witness restrictions

Apply the last construction for the hard coefficient to the explicit binary unions in [Theorem 4 of the signed recovery note](counting.md#6-counts-slices-and-the-boundary-with-sat). Use the polynomial-time predicate that checks membership of the guessed binary point in the union. The integer $\dim_F\mathfrak m^s$ equals the union size, so one specified bit of this dimension is PP-hard. Yet feasibility after any affine restriction of the original witness bits is decidable here in deterministic polynomial time by intersecting the given list of coordinate flats with the restriction. No inference about the difficulty of existence follows from hardness of this bit. This example distinguishes the unstructured verifier reduction in Theorem 3 from its application to a structured family.

## 7. A fixed optimum carrying the whole verifier family

There is a relative form of the hard coefficient that keeps both rank and the specified geometric point fixed as the parameters vary. Use the notation $R,J_w$ of Theorem 2.

**Theorem 4.** A linear-size construction in the verifier description gives a concise three-tensor family with disjoint superdiagonal parameters $z_i$, pairwise support intersections of size at most one, and at most four potential entries per index. There is a fixed indicated tuple of coordinate subspaces which is optimal over every field at all parameters. The geometric, partition and slice ranks have a common value independent of the parameters. The incidence chart of this tuple has coordinate ring $\mathcal A$ finite over $R$, with an ideal $I$ defining the specified section. For a known positive integer $s$,
$$
 I^{s+1}=0,\qquad I^s\simeq\bigoplus_{w:V(w)=1} R/J_w .
$$
This formula for the highest possible layer commutes with base change, interpreting the powers after base change in the resulting algebra. In each field fiber the chart has a unique geometric point, with maximal ideal the image of $I$, and the power just below $s$ is nonzero. The uniqueness assertion is local to this chart.

**Proof.** Form the maximum-degree-three verifier graph $H$ used in Theorem 3, retaining all optional edges as potential edges. Label fixed edges by one and optional edges by their respective parameters. Its independent-set bound ignoring the optional edges is $s$. Orient the potential graph as in the degree-four construction. Form the disjoint triangles and add the edges $x_i y_j$ for oriented edges $i\to j$ with their assigned coefficients. Every triangle edge has weight one. Use the order-three graph tensor. For each optional private index $p$ in mode three add a fresh $u_p$ in mode one and the three fixed terms of Theorem 2, one using $p$ and two using only new coordinates apart from $u_p$. Let the indicated tuple select all $x_i,y_i$ and all $u_p$.

This tuple covers every entry. Projection as in Theorem 2 leaves the graph tensor plus one independent scalar product per $u_p$. The triangles alone require two vertices each, and the selected original vertices attain that bound regardless of the optional edges. The three ranks are therefore $2|V(H)|+m$. The degree bound follows from the orientation and the attachments. The optional edges in $H$ have disjoint endpoints, so the varying tensor positions are on a partial superdiagonal. The fixed terms keep all indices active and give concision by the same disjoint-support argument.

Compute on the whole pivot chart, with no localization. The quotient equations from a fresh second attachment term force every displacement of $u_p$ to vanish, since its two other indices occur nowhere else. Denote the triangle's private labels for $x_i b_i,y_i b_i$ by $p_x(i),p_y(i)$ respectively. They lie in modes two and one. In rows with third index $b_i$ only those two triangle terms occur. Equating coefficients forces every displacement of $x_i$ except toward $p_y(i)$ to vanish, and every displacement of $y_i$ except toward $p_x(i)$ to vanish. The two remaining displacements sum to zero. Denote the first by $t_i$. Every remaining graph edge has its own third index and yields one product equation. Consequently the chart ring is exactly
$$
 \mathcal A =
 R[t_i:i\in V(H)]/
 \big(t_i^2,\ c_{ij}t_i t_j\text{ for }ij\in E(H)\big),
$$
where $c_{ij}$ is the assigned coefficient. The signs cancel from the equations because their factors are units, including in characteristic two. The ideal $I=(t_i:i\in V(H))$ is nilpotent and $\mathcal A/I=R$.

For each squarefree monomial $t^S$, its coefficient module is $R$ modulo all $c_{ij}$ on edges internal to $S$. Distinct supports do not mix since the relations are monomials with scalar coefficients. Thus only independent sets of the fixed graph can contribute. There are none above size $s$, and those of size $s$ correspond to accepting witnesses for the zero parameters. For the set of witness $w$, exactly the optional edges with $P_i(w)=0$ have both endpoints in that set. Its coefficient module is therefore $R/J_w$. The proof works over any base ring by the same direct sum by degree and support. The fallback choice $g=0$ gives an independent set of size at least $s-1$ even with all optional edges present. This proves the theorem. $\square$

Theorems 2 and 4 realize the same verifier in two ways. In the first, witnesses are distinct points. In the second, they are basis monomials at one specified point in a single chart. Over any field the dimension of its highest possible layer is exactly the number of active witnesses as an integer. In particular deciding whether that layer survives for binary parameters on one uniform sequence of sections is in P if and only if P equals NP. The construction gives no shortcut for evaluating this power of an ideal presented by generators and relations.
