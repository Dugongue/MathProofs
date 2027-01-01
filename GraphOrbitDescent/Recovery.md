# Recovering the full group from actions on elementary abelian layers

Let $X$ be a finite simple graph on $n$ vertices, possibly with named vertex colors, and put $G=\operatorname{Aut}(X)$. Fix an isomorphism-invariant polynomial-time rule giving a set $\pi$ of primes up to $n$. The choice of all primes is allowed. Write $A=O_\pi(G)$ for the largest normal subgroup of order supported on $\pi$.

**Theorem 1.** Suppose $A$ is nilpotent and $|G/A|$ is prime to every prime in $\pi$. Assume the test in Section 1 passes for $(X,A)$. On this promise one can recover $G$ and its order unambiguously in polynomial time. On pairs satisfying the promise one can recover the full comparison coset, including emptiness, in the same sense. In particular comparison belongs to promise $\mathsf{UP}\cap\mathsf{coUP}$.

Neither groups nor partitions nor generating sets are input. There is no bound in the test on the number of point orbits per invariant vertex color, the number of generators of the transitive Sylow images, or their center ranks. Instead we use spanning families of subspaces on certain layers and require control of the permutations of the names of these data. The names may include a large connected structure that becomes discrete under refinement after a bounded number of individualizations. Section 5 gives an explicit family where both the number of orbits per color and the generator numbers exceed the earlier bounds.

The main ingredient from the preceding transport results is [Links, Theorem 1](../GraphOrbitExtensions/Links.md). Let $\widehat\Gamma_t$ consist of the groups all of whose composition factors, including cyclic ones, embed into $S_t$. For a generated group $U$ acting on a finite set and $K\trianglelefteq U$ given by generators with $U/K\in\widehat\Gamma_t$, put
$$
            M=\max_{\Delta\text{ a }K\text{-orbit}}
                  [K^\Delta:F(K^\Delta)] .
$$
Here $F$ is the largest nilpotent normal subgroup and superscripts denote induced permutation images. The cited theorem gives complete string transport under $U$, also on tuples of any fixed length, in time $2^{O(\log^2(t+2))}(L+M)^{O(1)}$ for explicit length $L$. The class $\widehat\Gamma_t$ is closed under sections and extensions. We use the same [Ye](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf) and [Ye, Chu and Zhang](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf) preprint inputs as that result.

## 1. The test

Fix constants $b,c\ge1$, $k\ge0$ and a polynomial-time computable integer $t=t(n)\ge5$ with $\log^2(t+2)=O(\log(n+2))$. Use a fixed polynomial-time rule to form the data below for a nilpotent subgroup $H\le G$. Require the rule to be invariant under graph comparisons conjugating the given groups. More precisely these comparisons must induce the indicated maps of the data. The test can fail if the rule does not produce the required spanning families. We give explicit choices below. All data have polynomial total size.

### Elementary abelian layers

For each orbit $B$ of $H$, called a cell, and each $p$ dividing $|B|$, use the prime coordinate $B_p$ given by the orbits in $B$ of the other Sylow subgroups. The map $B\to\prod_p B_p$ is bijective since each point stabilizer in a nilpotent group is the product of its Sylow intersections, by taking powers. The image $P$ on $B_p$ is a transitive $p$-group.

Take a chain
$$
             P=P_1\ge\cdots\ge P_{h+1}=1,
             \quad [P_i,P]\le P_{i+1},\quad P_i^p\le P_{i+1}
$$
carried to the corresponding chain by conjugating comparisons. For instance use $P_{i+1}=P_i^p[P_i,P]$ until reaching $1$. Each nontrivial step is strict in that series since $P$ has a nonzero fixed functional on the nonzero Frattini quotient of $P_i$, by orbit counting on its dual. One may also use the successive order-dividing-$p$ subgroups of the centers in successive quotients, in reverse order. The standard operations on permutation groups and their quotients are polynomial by [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf).

In the tree of orbits of the $P_i$, a parent at step $i$ has as children the $P_{i+1}$-orbits inside it. Their regular translation group is the additive space
$$
              V_i=P_i/\big(P_{i+1}(P_i)_x\big)
$$
for any point $x\in B_p$. Indeed the preimage in $P_i$ of the stabilizer of the child containing $x$ is the indicated denominator. It does not depend on $x$ since $P$ is transitive and acts trivially on $P_i/P_{i+1}$ by conjugation. Thus the **same space** acts on all child sets at this level. Suppress zero spaces. The vectors can be listed by the regular action on one child set and their coordinates found by successively adjoining independent vectors and tabulating sums. We have
$$
                      \prod_i |V_i|=|B_p|.
$$
A conjugating comparison acts by a single linear bijection of the spaces at this level, with an additional translation possibly depending on the parent when origins are chosen on the child sets.

### Spanning subspaces

For each $V_i$ take an invariant flag
$$
                 0=V_{i0}<V_{i1}<\cdots<V_{is}=V_i ,
$$
possibly just the endpoints. For each successive factor use either that factor or its dual as a space $W$, marking the choice. On a dual use the inverse transpose action. A family of nonzero subspaces $S\le W$ is required to span $W$. They can overlap and have arbitrary linear dependencies. Regard different occurrences as separately named objects. The following bounds use $r=\dim S$ over $\mathbb F_p$.

* If $p^r\le t$ call the occurrence small.
* For the occurrences with $p^r>t$ and $r>b$ require
$$
                 \prod_{S} |\operatorname{GL}_{r}(p)|\le(n+2)^c
                                                               \tag{1}
$$
where the product ranges over all such occurrences in one cell $B$, including all layers and all prime coordinates of that cell.

There is no product bound on the occurrences with $r\le b$. In particular any spanning family of lines satisfies the dimension requirements. Taking $S=W$ alone, with a trivial flag, recovers the type of linear order bound used in [Hall, Corollary 6](../GraphOrbitExtensions/Hall.md).

### Names and refinement

Make a finite colored auxiliary graph on names, with directed relations allowed. Include the cells, prime coordinates, layers, flag factors and subspace occurrences, with their incidences. Distinguish roles, ordered levels, flag positions, primes, dimensions, choices of dual and original cell colors. There is no individual naming of bases or individual vectors. One can add any further polynomially constructed invariant vertices and relations. For example attach pair data of cells using sizes and cross-edge counts. The actual concrete subspaces in the vector spaces are kept separately for the algorithm. Their coordinates need not be encoded into the colors of this graph.

Require that after individualizing at most $k$ vertices of this auxiliary graph the following process produces singletons. Refine vertex colors using neighbor counts by current class, direction and edge color. In addition, split every class of size at most $t$ into singletons with separate names, retaining their old class. Continue until stable. Only the resulting partition matters in this test, so arbitrary distinct names inside a split suffice. This is the bounded color-class individualization used in the refinement algorithm of [Ye, Chu and Zhang, Section 4](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf). A bounded number of initial pins can be found by enumeration.

**Choices requiring no supplied data.** As an example of the rule, on each $V_i$ take just the endpoints of the flag. Color each displacement $v$ by the number of original ordered adjacent pairs within $B$ whose projections in $B_p$ have children in the same parent at this level, with displacement $v$ from the first child to the second. One can also use a vector of counts by any fixed invariant pair data. These numbers transport by the common linear map since translations cancel. Alternatively color each functional $\lambda$ by the sum of the displacement counts at $v$ with $\lambda(v)=0$, or use all the sums for prescribed values of $\lambda(v)$. These colors transport by the dual action.

Color a line by the multiset of its nonzero vector colors. Take the lines in classes of multiplicity at most $t$ within the space. If they span in the original space use that family, otherwise try the dual and fail if neither spans. Use these line colors in the graph of names. This is a polynomial-time choice, since each $V_i$ and its dual have size at most $n$. A further option is to use the span of the chosen primal lines as the first nonzero flag term and repeat on its quotient, adding counts over fibers. One can use ordinary equality and adjacency of cell names as further refinement data, independently of the choice of lines.

## 2. Transport on the names

For clarity, in a comparison of two auxiliary graphs fix a successful list of pins on the source and try all target images. Each trial gives the entire coset of comparisons respecting those images, with source group in $\widehat\Gamma_t$, or fails. We recall the argument since the names may move in large classes even among different cells.

Start with the required matching of the old colors and individualizations. At a refinement step encode each new class by its old class, its size and its neighbor counts to each old class by direction and edge color. Distinct new classes have distinct records. Use subsets of positions marking the old name and the binary digits of the counts, with separate slots for each kind of data. The previous class group acts on this explicit set of positions. Impose matching of the family of records by [AllSets, Theorem 1](../GraphOrbitExtensions/AllSets.md) with trivial normal kernel, retaining the old names. The new names are then carried uniquely by their defining records. At a split allow any bijections of the newly named singleton sets within matched old classes. Lift the previous group by common coordinates and include the independent symmetric groups on these sets. Each has degree at most $t$, preserving the composition bound. Reject mismatched steps. All operations use polynomially many names by storing records on earlier names rather than expanding them.

At discreteness check the full auxiliary graph by string transport. Include all original colors and incidences. The result is exact for the trial because no actual permitted comparison was eliminated. One can keep induced actions on auxiliary data or project them away. This proves the assertion on the names.

## 3. Lifting the names through the spanning families

Fix a nonempty trial on the names. We compute the full coset on names and spaces for which the subspace occurrences can be matched by common linear maps on their respective $W$. These maps have to be consistent across a family. This section extends the sum construction of [Pairs, Section 3](../GraphOrbitLifting/Pairs.md) to local groups of unbounded composition width.

For each occurrence $S$ of dimension $r$ make a tagged copy of its vectors. Choose a basis for it independently. Lift the name maps by matching these coordinates and include independent groups $\operatorname{GL}_r(p)$ on all the copies. This is a coset allowing arbitrary local linear bijections. The generators can be obtained by elementary basis operations. Subsequent auxiliary maps will be forced by these initial data. Retain the tagged copies and the names throughout.

Let $U$ denote any current right group. Let $K$ be its kernel on the names and on the tagged vectors of **small** occurrences. This is normal, computed by pointwise stabilization. We always have $U/K\in\widehat\Gamma_t$. Initially the extra actions on the small sets are extensions by subgroups of products of permutation groups of degree at most $t$. Subsequent restrictions preserve the assertion. For tagged vectors in any single cell $B$, the action of $K$ on one tagged set has polynomial order by (1) or by the constant dimension bound and $p\le n$. It fixes every name. Thus [Links](../GraphOrbitExtensions/Links.md) applies. Require transport of the equivalence on tagged vectors of representing the same vector in the same space. This gives an induced action on the union $T$ of the indicated subspaces of each $W$, including zero.

Grow the set of represented vectors simultaneously in all spaces. On the current set $T$ require preservation of the relation
$$
                      x+y=z+w,\qquad x,y,z,w\in T
$$
within each space. This is a string test on quadruples using a separate value off the indicated domains. Then adjoin $T+T$ by passing to the quotient of pairs in that space according to equality of sums. The new points have forced images. They include the old points by $x=x+0$ since zero is preserved. Every proper $T$ grows, for otherwise it is closed under addition and contains the spanning family over the prime field. Continue to the full spaces and impose the addition table there. Equality of each old and new occurrence of a vector is respected throughout by the forced images. Incompatible sizes are rejected. At the end the maps are additive bijections and therefore linear. Conversely every compatible collection of linear maps survives. Each step either restricts the current coset or extends it by forced images.

Here is why the uses of Links during growth still take polynomial time. At a given step a represented vector in a space of dimension $d$ is a sum of some number of original tagged vectors. After $j$ doublings the available bound on that number is $2^j$. To obtain an expression of length at most $\min(d,2^j)$, choose a basis from the summands of an expression of length at most $2^j$, express the vector in that basis and absorb coefficients into the summands, which stay in the same subspaces. This expression can be evaluated by the same number of doublings, padding with zeros. Hence it is respected by every current map.

For this particular vector consider the subgroup of $K$ fixing all tagged vectors in those at most $d$ chosen occurrences. This is normal in $K$, since $K$ fixes every occurrence as a set. It fixes the vector and therefore fixes the entire $K$-orbit of the vector pointwise. Its index is bounded by
$$
                         p^{b^2 d}(n+2)^c .
$$
Indeed small occurrences cost nothing. At most $d$ occurrences with rank at most $b$ each cost at most $p^{b^2}$. All remaining occurrences used in the expression belong to one cell and are covered by (1), counting each at most once. As $p^d\le n$, the bound is polynomial. This proof applies to every intermediate orbit and gives the required local order bound on the faithful domain of tagged copies, names and all represented vectors. The fixed-power version of Links handles the relation tests there. It would be insufficient merely to bound the number of images of one vector.

There is also a bound on the action of $K$ on **all the final spaces belonging to one cell**. In each such $W$ choose a basis from the spanning family, using at most $d$ occurrences. Fixing these occurrences pointwise forces the identity map on $W$. Multiply the preceding estimates using (1) only once per cell. Across all primes and flag factors we have
$$
             \prod_{p,i,W\text{ in }B} p^{\dim W}
                    =\prod_{p\mid |B|}|B_p|=|B| .
$$
Thus the order of the joint image of $K$ on these spaces is at most $|B|^{b^2}(n+2)^c$. Dualizing a map back to the original factor does not change this bound. The number of occurrences of any rank at most $b$ was unrestricted.

## 4. Restoring all vertices and certifying the group

Each surviving map of the flag factors lifts to the full $V_i$. Choose splittings of the flags and lift block diagonally in the chosen coordinates. Adjoin the full group preserving the flag and acting trivially on its factors. It is a $p$-group of block unitriangular matrices, generated by single-entry operations in the allowed off-diagonal blocks. Every lift is obtained, as the ratio of two lifts belongs to that kernel.

On a prime coordinate use these linear maps commonly across all parents at a given step. Use arbitrary origins in the child sets and adjoin independent translations at each parent. Lift a map with zero translation in the chosen coordinates, respecting the map of the parent names down the tree. Generators for independent translations at one parent act by a translation there, keeping all subsequent path coordinates unchanged. Thus the full coset of these tree maps is obtained. The kernel on all the common linear maps on this coordinate is a $p$-group by the successive translation actions. Take the product of the resulting maps across the prime coordinates in each cell and match the cells as prescribed by the name action.

Let $\widetilde U$ be the resulting right group and $\widetilde K$ the preimage of the last $K$ from Section 3. Then $\widetilde U/\widetilde K\in\widehat\Gamma_t$, and $\widetilde K$ fixes all cell names. On a cell $B$, the subgroup of $\widetilde K$ fixing all its flag factors pointwise acts through a nilpotent group. Indeed for each prime the action is an extension of a $p$-group of translations by a subgroup of a product of unitriangular $p$-groups. The action on the cell embeds in the product of these prime-coordinate images. The subgroup in question is normal in $\widetilde K$, of index at most $|B|^{b^2}(n+2)^c$ by the joint bound in Section 3. Its image on each $\widetilde K$-orbit inside $B$ is contained in the corresponding Fitting subgroup. The old data still satisfy their original local bounds because the new action on them is the previous one. This verifies every hypothesis of Links for imposing the full original adjacency and vertex colors. Project the result onto the original vertex set.

For the chosen pins in the source, take the union of these trial answers over all target images. Before projection this is exactly the family of simultaneous comparisons respecting the unpinned name graph, the linear conditions, the affine tree conditions and the original graph. Each condition is closed under composition and inversion between matching objects. In particular the arbitrary origins or splittings used in the construction did not specify any further restrictions on these maps. Thus the projected union is a coset if nonempty. Use one representative, all the constituent right stabilizers and differences of the representatives to generate the result. The number of trials is polynomial. Standard generator compression can be used throughout.

Every graph comparison conjugating $H$ onto its counterpart induces all the required auxiliary maps. The converse is unnecessary here. In a self-comparison the output is a subgroup $L$ satisfying
$$
                               N_G(H)\le L\le G .               \tag{2}
$$

For Theorem 1 use the argument of [Hall, Section 2](../GraphOrbitExtensions/Hall.md). Guess one subgroup table, recording for every successive prefix stabilizer in the vertex order the lexicographically first group element realizing each attainable next image and blanks elsewhere. These permutations generate by successive cancellation. Regenerate the table from its group using stabilizer chains and successive greedy point restrictions in cosets, and require equality in a fixed encoding. Require a nilpotent subgroup $H\le G$ with order supported on $\pi$. Apply the test in Section 1, compute (2) and require that the part of $|L|$ supported on $\pi$ equal $|H|$.

On the promise, $H\le A$ by the order of $G/A$. A proper subgroup of a nilpotent group is strictly smaller than its normalizer there. The first term in the upper central series not contained in the subgroup supplies an element outside the subgroup normalizing it. Thus $H<A$ contradicts the order test. For $H=A$ all tests pass and (2) gives $L=G$. There is exactly one successful transcript. On two such inputs with matching degree and prime set every graph comparison conjugates the two recovered subgroups $A$, so the output coset is exact. A mismatch gives an empty comparison. This proves Theorem 1. $\square$

**Further applications.** The respective promises of [Hall, Theorems 3–5](../GraphOrbitExtensions/Hall.md) also allow the test in Section 1 in place of their point-orbit test, retaining their other hypotheses. Their only required interface is (2) and its comparison counterpart. In particular the bounded-index variant requires testing the indicated subgroups separately. The present test is not assumed hereditary. None of these conclusions gives an ordinary unambiguous verifier for arbitrary graphs outside the stated promises.

## 5. Many interchangeable cells with unbounded ranks

Let $T$ be obtained by subdividing the edges of the complete graph on four vertices into paths of six distinct lengths, each at least two. Write $d=|V(T)|$ and allow the largest length to grow. The graph is triangle-free, has minimum degree two and is asymmetric. The degree-three vertices identify the original endpoints, and the six distinct path lengths force all six edges of the original complete graph to be fixed as sets. This fixes every vertex.

On $V=\mathbb F_2^d$ let $Y$ be the Cayley graph with connection set
$$
            \{e_i:i\in V(T)\}\ \cup\
            \{e_i+e_j:ij\in E(T)\}
$$
using the coordinate basis. The number of common neighbors of the ends of an edge with difference $e_i$ is $2\deg_T(i)$, by pairing $e_j$ with $e_i+e_j$ for each neighbor $j$. For a difference $e_i+e_j$ from an edge of $T$ the count is two. The only pair is $e_i,e_j$, since two weight-two vectors giving that difference would require a common neighbor of $i,j$ in $T$. Thus the edges of the ordinary hypercube are distinguished. A cube automorphism fixing zero permutes its coordinate neighbors and is then determined on every vertex by distances to zero and to those neighbors. Preservation of the other edges requires this coordinate permutation to preserve $T$. Consequently the group of $Y$ is exactly the translation group $V$.

Set $m=2^d+1$. Replace each vertex of a cycle of length $3m$ by a copy of $Y$, with complete rectangles between consecutive copies and no other cross edges. Give each copy the vertex color of its cyclic index modulo three. Within a color the copies are recognized by equality of neighborhoods in the next color. The induced group on the copies consists precisely of rotations by multiples of three, since reflections do not preserve the colors. The full group is
$$
                         V^{3m}\rtimes C_m .
$$
Here $A=V^{3m}$ is a normal Hall subgroup for $\pi=\{2\}$ since $m$ is odd. Its cells are the copies. All $m$ cells of a given color lie in a single full-group orbit, so even an arbitrary isomorphism-invariant vertex coloring cannot distinguish them.

In each cell the coordinate action is regular elementary abelian of dimension $d$. Use one layer and the trivial flag. As the spanning family use precisely the lines of nonzero displacements giving edges inside the cell with at least four common neighbors inside the cell. This can be defined by a fixed invariant rule using the displacement counts described in Section 1, with common-neighbor counts included. It selects exactly the $d$ coordinate lines. In the graph of names join consecutive cells as recognized by their complete rectangles, with no other cell links. After one cell is individualized the two adjacent cells have different original colors, and refinement then determines all cells by successive distances along the two directions. More explicitly, at each individual cell there is a single neighbor of each adjacent color. The layer and factor names are unique at their respective parents and the $d$ line names can be split as one class for $t\ge d$.

Take for instance $t=\max(5,\lceil\log_2(n+2)\rceil)$. We have $n=3m2^d$, so $m>t$ for all sufficiently large $d$ and $d\le t$. The product in (1) is empty for $b=1$. Both the center and generator orders tested through the full linear blocks in [Hall, Corollaries 6–7](../GraphOrbitExtensions/Hall.md) would include $|\operatorname{GL}_d(2)|\ge 2^{d(d-1)}$, superpolynomial in $n$. Thus the present sufficient conditions work with large point multiplicities and large linear groups on the same family. This comparison concerns the stated criteria only.
