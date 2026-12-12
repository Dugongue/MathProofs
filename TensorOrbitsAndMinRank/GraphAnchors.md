# Regular incidence graphs for rectangular tensor isomorphism

**Research draft.** Consider ordinary isomorphism of trilinear forms on distinguished spaces $X,Y,Z$ of dimensions $a,n,c$ over $\mathbb F_q$. Fix an integer $d\ge3$. For $n,q\to\infty$, the following formats admit deterministic recognition and listing of **all** isomorphisms against any target on a source class of probability $1-o(1)$, in $q^{o(n)}$ bit operations.

1. $a+c=dn+2$, where $\min(a,c)\ge\epsilon n$ for fixed $\epsilon>0$.
2. $a=n$ and $c=(d-1)n+\delta$ for every fixed integer $2-\lfloor d^2/4\rfloor\le\delta\le2$.

The source is uniform. The class is invariant under independent changes of bases in all three spaces. In particular the second assertion covers $n,n,2n$ and the next two widths. The graph method uses no $XY$ contractions required to vanish on $Z$. Such edges would themselves be rare once $c\ge a+n$.

Write $h$ for a graph size parameter tending to infinity, restricted to multiples of a fixed integer, with $h\le n^{1/4}$. The test and comparison cost $2^{O(nh)}q^{O(h)}$ and the decline probability is at most
$$
    O(1/q)+\exp(-(d-2)h\log h+O(h))+q^{-\Omega(n)+O(h^2)}.
$$
Take the largest allowed multiple below $\min(n^{1/4},\sqrt{\log_2 q})$ once it exists. Constants can depend on the fixed parameters. This is a recognizable-class result and gives no running-time guarantee for completing a declined comparison.

## 1. Graphs and equations

Use simple connected bipartite $d$-regular graphs with $h$ labeled vertices per side and no twins on either side, meaning no two vertices on the same side have the same set of neighbors. The right vertices are projective points of $Z$. Each left vertex is assigned a color $X$ or $Y$ and is a projective point of that space. In each of the three spaces require the marked points to be independent. In case 1 use only color $X$. In case 2 let $p_j$ count the neighbors of color $X$ at right vertex $j$. Require
$$
                   \sum_j p_j(d-p_j)=(2-\delta)h .
                   \tag{1}
$$
Try all labeled graphs and colors satisfying the requirements. Call their number $F_h$.

At each edge impose $A(e_i,-,z_j)=0$, placing each argument in its own mode. For fixed marked lines, use bases extending their representatives. Each edge kills $n$ entries. At a common right vertex each pair of differently colored incident edges has one common entry. There are no further coincidences. Thus the independent equation count is exactly the number $D$ of affine projective coordinates:
$$
 \begin{aligned}
 D&=h(a-1)+h(c-1)=hdn &&\text{in case 1},\\
 D&=h(n-1)+h(c-1)=hdn-(2-\delta)h &&\text{in case 2}.
 \end{aligned}
$$
Here and below displayed equalities use the dimensions of the respective case. The incidence probability is $q^{-D}$.

For the equations as functions of the marked points take ordinary projective charts. For case 2 retain all $XZ$ equations. At each $Z$ vertex discard $p_j$ coordinates from every $YZ$ equation there, using an invertible minor of its $p_j$ neighboring $X$ vectors. Contractions against those neighbors are already zero. On this chart the resulting square system of quadratics is equivalent to the original equations, including at the level of differentials at solutions.

## 2. Differential rank and overlap

Here is the graph estimate used twice. Think of left vectors of the two colors in a direct sum. Let $r$ and $s$ be ranks of two lists of $h$ vectors, one on each side. Choose subsets $I,J$ of indices of bases, of sizes $r,s$. The number $m$ of edges touching at least one of $I,J$ is at least $d\max(r,s)$. Equality at $r=s$ with $0<r<h$ is impossible by connectedness. In particular for $\alpha=a/n$ in case 1 and $\alpha=1$ in case 2,
$$
                  m\ge\alpha r+(d-\alpha)s+\eta
                  \tag{2}
$$
for some fixed $\eta>0$ except at $(0,0),(h,h)$. This follows by separating $r>s$, $s>r$ and $r=s$, since $\alpha,d-\alpha$ are bounded below for large $n$.

Suppose first we have variations at the marked points with external projections $u_i,w_j$ of ranks $r,s$ outside their marked spans. The tensors
$$
                 u_i\otimes z_j+ e_i\otimes w_j
                 \quad(ij\text{ an edge})
                 \tag{3}
$$
span dimension at least $m$. Indeed a coefficient array supported on the edges in a dependence must be in the tensor product of the two relation spaces of the lists. Projection onto the complement of $I$ and of $J$ is injective on the respective relation spaces, hence onto the complementary rectangle on their tensor product. Its support there has at most $dh-m$ positions. This proves the bound. The two colors have separate coefficient spaces.

There is a second version. Given old marked spans and a new tuple, take $r,s$ to be the ranks of the new lists modulo the old spans. The dimension contributed by the new edge tensors modulo the old edge tensors is at least $m$. Indeed a linear combination in the old span dies when projected modulo either old vertex span. Since the new vertex lists themselves are independent, its coefficients again belong to the tensor product of the two relation spaces. The same rectangle argument applies.

## 3. Probability of simplicity

Condition on the incidence of one fixed tuple. For a specified projective tangent vector differentiate every edge equation. If the two external ranks are $r,s$, the number of choices of tangent vector is bounded by
$$
                  q^{\alpha n r+(d-\alpha)n s+O(h^2)} .
$$
Choose independent projections first, then linear combinations and inner coordinates. In case 1 both ranks are ordinary ranks, and in case 2 the left rank is the sum in the two colors.

Test derivatives at coordinates complementary to all marks and variations in the third space, in bases adapted to those spans. Per unit of rank in (3) this costs at least $n-O(h)$ equations in the free entries. Indeed the terms with one external and one marked index in the edge are (3), and testing outside both spans separates the two colors into disjoint blocks. These entries have no prescribed zeros. By (2) all intermediate ranks together cost $q^{-\Omega(n)+O(h^2)}$ in probability. At $r=s=0$ a nonzero inner variation still costs at least $n-O(h)$ equations. A nonzero coefficient toward a different vertex of the same mode gives a nonedge on some incident edge, since the neighborhoods are distinct of equal size. The opposite endpoint variation cannot cancel this coefficient, as the changed index is different.

At $r=s=h$ use **all** tests. Choose external bases containing the independent projections. In the derivative for edge $ij$, use the term varying $z_j$, with entry $A(e_i,-,w_j)$. At an intersection of two edge tests of different colors at $j$ keep just one test as in §1, now in marked coordinates. All retained terms of the indicated kind are distinct free entries. They cannot occur in terms varying left vertices or in inner variations, since those have marked $Z$ index. This gives the full $D$ equations. Counting the $q^D-1$ possible nonzero tangents up to simultaneous scaling gives failure probability at most $1/(q-1)$. A trivial tangent kernel over the ground field also gives geometric simplicity.

## 4. Recovering maps

Use the marked $Z$ slices as maps from the smaller of $X,Y$ to the dual of the larger. Write their dimensions as $b_0\le c_0$. By construction the $h$ matrices are independent uniform subject to killed rows and columns of multiplicity at most $d$ for each coordinate. The variant of [the linear test in §2](CycleExtension.md) applies with no additional entries prescribed. With failure probability at most
$$
               16 b_0 c_0 q^{-(h-2d-b_0/c_0-c_0/b_0)(b_0-1)}
$$
they satisfy strict stability, namely for every nonzero domain subspace $U$ mapped by all of them into a proper range subspace $V$, we have $\dim V/c_0>\dim U/b_0$. This estimate applies for all sufficiently large $h$ as the ratio is bounded. The full $Z$ pencil is injective except at cost at most $q^{c-an+D}$ by dividing the unconditional bound by the incidence probability.

For each marked left vector test that the system $P M_j=M_j Q$ on endomorphisms has only zero solution when the domain endomorphism kills that vector, or the transpose of the range endomorphism kills it if marked on the other side. Strict stability suffices by [§1 of the same proof](CycleExtension.md). For the transpose case use the dual system, since taking annihilators preserves the strict inequality and reverses the maps. The test and injectivity are computable by linear algebra.

Call a tuple good if it satisfies incidence, independence, simplicity, injectivity and these linear tests. For matching tuples try every choice of actual representatives. Solve $P M_j=M'_j Q$ with a domain seed required to go to its target, or the transpose of $P$ required to take a target range-dual seed back to its source. Retain only unique invertible solutions. If a transporter exists matching these representatives, composition with its inverse reduces the homogeneous difference equations to the source tests above, ensuring uniqueness. Use the inverse transpose for the map on the range-dual space. Recover the entire $Z$ map by pencil injectivity, checking target injectivity, invertibility and the original equations. An actual transporter takes each good source tuple to a good target tuple with the same labeled graph, so all are found.

## 5. The second moment

Let $N$ count all good labeled tuples, including their graphs. Write $L=F_h$ and $R=(1-q^{-1})^{-2h}$. By projective point counting and the preceding estimates,
$$
              LR(1-O(1/q)-q^{-\Omega(n)+O(h^2)})
                    \le\mathbb EN\le LR .
$$
Indeed using independent lines in each mode introduces products of factors $1-q^{i-\dim}$ for $0\le i<h$, negligible at this scale.

Count pairs using the ranks of the new lists modulo the old. For the full ranks $(h,h)$, joint independence in each mode means the two sets of constraints use disjoint entries in adapted bases. This contributes at most $(LR)^2$. For intermediate ranks the count of new vertex choices for fixed graphs is at most $q^{\alpha n r+(d-\alpha)n s+O(h^2)}$. The second version of §2, tested on complements of all marks, imposes at least $m(n-O(h))$ fresh equations conditional only on old incidence. Thus the total for intermediate ranks is at most $L^2 R q^{-\Omega(n)+O(h^2)}$.

At zero ranks the new vertex spans agree with the old in all modes, since the combined dimensions on each side are unchanged. Each graph has $dh$ independent edge tensors. Unless their spans agree, a fresh tensor imposes at least $n-O(h)$ additional equations by the same complementary tests, again negligible. If spans agree, work in the direct sum of the two left spaces. For each nonzero left vector $v$ in its marked span the dimension of the space of $z$ with $v\otimes z$ in the edge span is the size of the common neighborhood of the support of $v$. This equals $d$ precisely at the marked lines by absence of twins. The same is true on the right. Hence the two tuples differ only by permutations of the two sides respecting the colors, and the graph is forced by those permutations. There are at most $(h!)^2$ such labeled tuples per original one.

Consequently Cauchy–Schwarz gives
$$
          \Pr[N=0]\le O(1/q)+(h!)^2/L+q^{-\Omega(n)+O(h^2)}.
$$
The normalization by $R$ keeps the first error independent of the number of vertices.

## 6. Supplying many patterns

We construct a fixed admissible base graph with $v$ vertices on each side. For case 1 take the cyclic graph on indices modulo $2d$ joining left vertex $i$ to positions $i,i+1,\ldots,i+d-1$ on the right. It is connected and twin-free. For case 2 put $B=\lfloor d^2/4\rfloor$, $b=2-\delta$. Use $B$ copies of this cyclic graph. In $b$ copies color left vertices periodically with period $d$, using $\lfloor d/2\rfloor$ vertices of color $X$ per period. Each right vertex there contributes $B$ to (1). In all remaining copies color every left vertex $X$. This gives the required sum.

Connect the copies in a chain by swapping endpoints of two edges at a time, one from each of the successive copies, using only $X$ left endpoints. Choose disjoint endpoints in each copy and use only edges outside the cyclic spanning circuit of offsets zero and one. This is possible since $d\ge3$ and there are at least two $X$ vertices per copy, for example using offset two. The circuit survives, the right color counts are unchanged, and there are no twins. Vertices in different copies retain a strict majority of neighbors in their own copy. Within a copy, changed vertices have distinct external neighbors while unchanged ones have none.

Replace each vertex by $t$ indexed copies and each edge by a perfect matching between its two fibers, putting $h=vt$. Distinct base vertices remain distinguishable by projection, and vertices within a fiber have disjoint neighborhoods. Connectivity can be ensured by requiring the product permutation around one fixed simple cycle, using inverses when traversing an edge backwards, to be a single $t$-cycle. This condition has proportion $1/t$ since the product is uniform. Paths from the cycle then reach every sheet over every base vertex. With the fiber labels fixed the distinct resulting graphs give
$$
                     F_h\ge(t!)^{dv}/t.
$$
The elementary estimate $\log h!=h\log h+O(h)$ proves the claimed bound.

## 7. Enumeration and scope

Enumerate all patterns and charts. There are $2^{O(h^2)}$ patterns and $n^{O(h)}$ charts, including all minor choices. List the simple rational zeros of the square systems by [the elimination argument in §4](../TensorCyclesAndSearch/NextSelection.md), testing every chart requirement and all the goodness conditions explicitly. This takes $2^{O(nh)}q^{O(1)}$ time before trying representatives, since $D=O(nh)$. The comparison of all like-pattern pairs, scaling trials, verification and removal of duplicates remain within $2^{O(nh)}q^{O(h)}$. Accept if the source has a good tuple. This concludes the proof. $\square$

Injectivity of the full $Z$ pencil lets the theorem pass to uniform $c$-dimensional spaces of $a$ by $n$ matrices under left-right equivalence. Indeed conditioning on injectivity loses probability at most $q^{c-an}$ and every subspace has equally many ordered bases. Dropping the uniquely determined label map gives each equivalence once. The formats here are specific dimension families. No claim is made for every width beyond the triangle range.
