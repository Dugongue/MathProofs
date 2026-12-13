# A graph criterion for dense rational realizations of cubic configurations

## The result

Let $G$ be a finite simple bipartite cubic graph on $n+n$ labelled vertices, with no four-cycle. Its two parts specify points and lines in the projective plane. In the **flag space** $X$ we require all prescribed incidences, exclude every other incidence between a marked point and a marked line, and require distinct labels within each part. Work over $\mathbb Q$, with reduced varieties. We also consider the open $X^\circ$ where every collinear triple of points shares a marked line and every concurrent triple of lines shares a marked point.

A theta $T$ consists of three paths joining the same two endpoints and otherwise vertex-disjoint. We impose these conditions.

1. $T$ is induced, and each path has at least five edges.
2. Each internal vertex has a unique exterior neighbour. These neighbours are all distinct, and their set $S$ spans no edge.
3. The graph $H=G-(T\cup S)$ is connected and nonempty.

Deletion means deleting vertices and all their incident edges. Call $G-T$ the exterior.

**Theorem.** Suppose $G$ is 3-edge-connected and contains such a theta. Then $X$ is nonempty, geometrically irreducible of dimension $n$, and $X(\mathbb Q)$ is Zariski dense. Its function field is either rational or the function field of an elliptic curve of rank at least three over a rational function field in $n-1$ variables.

If in addition every edge cut of size at most three isolates a vertex and there are four vertex-disjoint thetas satisfying conditions 1–3 individually, the same conclusions hold for $X^\circ$. The four sets of exterior neighbours need not be disjoint. The conclusions about density and geometric irreducibility also hold for the intermediate open where only extra collinearities are forbidden, and after normalizing projective frames on nonempty charts. Normalization subtracts eight from the dimension.

**Corollary.** The conclusions for $X^\circ$ hold for asymptotically almost every cubic configuration, by the graph estimates in *Many induced thetas in almost every cubic configuration*.

The first assertion proves rational realizability without assuming real realizability for this graph class. It addresses the rational coordinatization question discussed by [Kocay](https://doi.org/10.26493/2590-9770.1327.9ea). For context, [Kocay's extension construction](https://doi.org/10.26493/1855-3974.1059.4be) uses a ternary cubic, [Sink](https://arxiv.org/abs/2312.07542) studies elliptic fibrations for ten points, and [Roy](https://arxiv.org/abs/2612.08355) uses elimination of low-degree vertices and cycle projections for sparse incidences. The proof below combines the incidence differential with a dimension estimate for the three endpoint matrices.

## The exterior and its accidental incidences

Work first over an algebraically closed field of characteristic zero. At any realization with distinct labels within each part, each incidence equation has a nonzero differential in each of its two vertex variables. At any vertex, the differentials in its projective plane of any two incident flags are linearly independent. This follows from distinctness of the corresponding lines in that plane.

Consequently any nonzero dependence of incidence differentials has a support graph of minimum degree at least three. Here the edges are those with nonzero coefficient, and the vertices are their endpoints. This observation applies equally well when we add a new incidence or vertex, provided the labels of each sort are still distinct.

**Lemma 1.** For a 3-edge-connected $G$, the flag space of any proper induced subgraph $D$ is nonempty, smooth, geometrically irreducible and rational over $\mathbb Q$, of dimension $2|V(D)|-|E(D)|$.

Every nonempty induced subgraph of $D$ has a vertex of degree at most two, since otherwise it is a union of components of $G$. Delete such vertices and then reverse the order. In this construction a new vertex with zero or one earlier neighbour can be chosen freely in a projective plane or pencil, avoiding finitely many equalities and unwanted incidences. With two earlier neighbours its join or meet is unique. It cannot coincide with another label of its sort, since the exact earlier incidences would give a four-cycle in $G$.

Before testing unprescribed flags of the new vertex $w$, this gives a smooth irreducible rational variety by induction. Its edge equations have independent differentials, either by the construction order or by the support observation. If no legal choice remains, some single accidental flag $wz$ holds throughout this variety by irreducibility. Its differential is a combination of the previous ones. In the support of this dependence every vertex other than $w,z$ retains all three original neighbours. Each of $w,z$ retains at least two original neighbours. The set of support vertices is nonempty and proper in $G$, with an edge boundary of size at most two, a contradiction. Thus the exact open is nonempty at each step. The dimension follows by counting choices, each of dimension two minus the number of earlier neighbours. The construction and all its nonempty opens are defined over $\mathbb Q$.

**Lemma 2.** Suppose $G$ is 3-edge-connected, every edge cut of size at most three isolates a vertex, and $D$ omits at least two vertices of $G$. At the generic realization of $D$, three point labels having no common line in $G$ are noncollinear. The dual statement holds as well.

If collinearity were forced, add their line and the three corresponding incidences. This is a distinct new line by exactness. The extended space is the graph of the unique join over the old space, so these three equations add only two to the codimension. Their differentials together with the old incidence differentials are dependent. The old differentials are independent by Lemma 1 and its proof. The support therefore includes the new line and all three new incidences. On deleting the new line from the support, the remaining vertex set has at least three members and at most three outgoing edges of $G$. Its complement has at least two members. This contradicts the cut hypothesis.

## A bound on the endpoint data

Write $t=|V(T)|$ and $b=t-2=|S|$. Removing $T$ removes $t+1$ edges inside the theta and $t-2$ edges to the exterior. By Lemma 1 the exterior flag space $B$ is rational, smooth and geometrically irreducible of dimension $n-1$.

Forgetting everything except the labels in $S$ maps $B$ to a product of $b$ projective planes. **Every fibre has dimension at most $\dim B-2b+1$.** Indeed, with $S$ fixed, order the vertices of $H$ so that each except the last has a later neighbour, using a spanning tree rooted at the last vertex. Then each except the last has at most two earlier neighbours counting $S$. The last is forced by two neighbours. The dimension bound counts the same choices as before, losing the $2b$ free coordinates and allowing one redundant equation at the last vertex. The independence of $S$ and connectedness of $H$ enter here.

Write $U,V$ for the two endpoint coordinates. Dualize if necessary so $U$ is a point. Regard the plane of $V$ as a separate projective plane, possibly dual to that of $U$. Along each path start at $U$ and take successive joins and meets with the corresponding elements of $S$, stopping one vertex before $V$. The final incidence is

$$
 m_i(U)\cdot V=0,\qquad i=1,2,3.
$$

Here $m_i$ is a rank-two linear map up to scale from the vector space of $U$ to the dual of that of $V$. Its kernel point $A_i$ is the first exterior neighbour on the path. Its projective image is a line $B_i$ in the row plane, defined by the last exterior neighbour. Write $K_i$ for that neighbour, viewed as a point of the plane of $V$. The three $A_i$ are distinct and so are the three $K_i$. The first join projects from $A_i$ onto its pencil. Every later step is an isomorphism between projective lines because consecutive exterior neighbours are nonincident. Thus all reconstructions work for $U$ away from the three $A_i$, before testing unwanted incidences.

Let $\mathcal M$ denote the space of ordered triples of rank-two matrices up to individual scalars with these distinctness conditions. A single matrix is given by its kernel point, image line and a projectivity from the kernel pencil to the image line. Hence $\mathcal M$ is irreducible of dimension $3(2+2+3)=21$.

**Lemma 3.** For any constructible locus of codimension at least $r$ in $\mathcal M$, its inverse image in $B$ has codimension at least $r-1$. The same bound holds for any locus of codimension $r$ in the $2b$-dimensional space of exterior-neighbour coordinates.

The latter assertion follows from the fibre estimate above. For the first, it suffices to show that prescribing a single endpoint matrix on the independent neighbour-coordinate space costs at least seven dimensions on that path. We work on the open where neighbours are distinct within each sort and no opposite sorts are incident.

Prescribing the first and last neighbours costs four dimensions. There are at least four internal vertices. Denote the first four exterior neighbours along this path by $A,C,D,L$ in order, with $A,D$ points and $C,L$ lines. Freeze all the neighbours other than $C,D$. Since all later projections are invertible on their pencils, the prescribed endpoint matrix fixes the projectivity

$$
 \lambda(\ell)=D(\ell\cap C)\cap L
$$

from lines through $A$ to points of $L$. This is different from $\ell\mapsto\ell\cap L$. Otherwise for general $\ell$, the two distinct points $\ell\cap C,\ell\cap L$ would lie on a line through $D$, forcing $D=A$. At $\ell=AD$ these projectivities agree. Hence $D$ lies on one of finitely many lines through $A$. Once $D$ is fixed, the points $\ell\cap D\lambda(\ell)$ for general $\ell$ recover $C$ uniquely. Thus $C,D$ together have at most one degree of freedom instead of four. This proves the extra cost of three. The paths have disjoint neighbour sets, so the costs add to 21. This proves the lemma.

## Geometry of the determinant cubic

Put $p_i(U)=m_i(U)$ in the projective row plane where defined and

$$
 F(U)=\det(m_1(U),m_2(U),m_3(U)).
$$

The following counts take place in $\mathcal M$. Conditional on the $A_i,B_i$, the three pencil projectivities are independent and arbitrary.

**The zero polynomial has codimension at least three.** Choose three test points in the $U$-plane whose three rays at each $A_i$ are distinct. The values of $p_i$ at those points are an arbitrary ordered triple of distinct points on $B_i$. At each test point the determinant equation imposes a nontrivial collinearity condition on one point on each of three distinct lines. The three conditions use disjoint coordinates.

**A nonzero reducible cubic over the algebraic closure has codimension at least two.** It has a line component $J$. Consider the following cases.

* If $J$ misses every $A_i$, all $p_i$ restrict to projectivities on $J$. The join $p_1p_2$ must cut $B_3$ in $p_3$ generically. This prescribes $p_3$ uniquely, costing three parameters. The intersection is given by a pair of quadratics on $J$, from crossing the two linear point vectors and intersecting with $B_3$. Since the result is a projectivity, those quadratics have a common zero. There either $p_1=p_2$ or both lie on $B_3$. Each alternative requires a specified value on each of $B_1,B_2$ at the same argument, imposing at least one further condition on the first two projectivities. Allowing the two parameters of $J$ leaves codimension at least two.
* If $J$ contains just $A_1$, then $p_1$ is constant there and the other two vary projectively. The first two maps still prescribe the third uniquely. The line has one parameter, giving codimension at least two.
* If $J$ contains precisely $A_1,A_2$, then $p_1,p_2$ are constant there. They must agree or both lie on $B_3$. Either costs two conditions since each constant is then fixed on its own carrier. The line $J$ is fixed.
* If all three kernels lie on $J$, their collinearity costs one condition, and collinearity of the three constant row values costs another.

The cases include permutations of the indices. The same reasoning handles nonreduced cubics, which also have a linear factor.

**Rank one somewhere has codimension at least two.** Away from all kernels it requires concurrence of $B_1,B_2,B_3$, then three specified row values, with two parameters for $U$. At a kernel it requires equality of the other two row points, which imposes two conditions. Rank zero is impossible. Also, singularity at a kernel $A_i$ costs at least two conditions. Indeed, after excluding rank one, the other two row points must span $B_i$ to annihilate every first derivative, so each is prescribed.

Apply these counts also to the transposed matrices. Lemma 3 shows that over the geometric generic point of $B$ both determinant curves are integral plane cubics, with all kernel points smooth, and the equations have rank two everywhere on each curve. The transformations between the two curves obtained by solving for the opposite endpoint are inverse isomorphisms. Denote this curve by $E$, with its two degree-three line bundles $L_U,L_V$ from the two plane embeddings.

## The bilinear forms on the curve

For later use we record two consequences of the endpoint embeddings. An integral plane cubic has arithmetic genus one and trivial dualizing sheaf, even when singular. Riemann–Roch and duality give $h^0(L)=\deg L$ for any line bundle of positive degree, since a line bundle of negative degree has no nonzero section. In particular the two plane embeddings are given by complete linear systems. Distinct smooth points give distinct degree-one line bundle classes.

**Lemma 4.** The two embeddings and the marked point $A_i$ determine $m_i$ up to scalar. All bilinear forms vanishing on the graph of the two embeddings are linear combinations of the three $m_i$.

Indeed, put $D=L_U(-A_i)$. Projection from the smooth point $A_i$ gives its base-point-free pencil. A bilinear form vanishing on the graph and having $A_i$ in its left kernel belongs to the kernel of multiplication

$$
 H^0(D)\otimes H^0(L_V)\longrightarrow H^0(D\otimes L_V).
$$

The kernel equals $H^0(L_V\otimes D^{-1})$ by tensoring the evaluation sequence of the pencil with $L_V$ and taking sections. The evaluation kernel is $D^{-1}$ by determinants. This gives a one-dimensional kernel by the degree-one calculation, proving the first assertion. Any vanishing bilinear form evaluated at $A_i$ annihilates the corresponding $V$. The other two rows span that annihilator by rank two. Subtracting a linear combination of those two forms therefore reduces to the first assertion.

## The open of genuine realizations

We verify that the geometric generic curve has a nonempty open of exact flag realizations. It suffices to check that no prohibited equality or incidence is an identity on the curve. The following arguments concern its general point.

Each endpoint sweeps an integral cubic in its plane. Each internal label sweeps the entire projective line determined by its exterior neighbour, via the degree-two pencil $L_U(-A_i)$ on its path, followed by projectivities. The last internal label also equals the meet or join of $V$ with $K_i$ generically, so the argument can be run backwards. No moving label can be a fixed exterior object or acquire an extra incidence with one. Two internal labels of the same sort cannot coincide identically, since their carriers differ. Nor can an endpoint coincide with an internal label.

For an internal label on path $i$ to be incident with a label of the opposite sort on a different path $j$ throughout the curve, their two pencil maps would have to agree up to a projectivity. Indeed incidence between objects in those pencils defines a projectivity since their exterior neighbours are nonincident. It would follow that $L_U(-A_i)\simeq L_U(-A_j)$, impossible by distinctness of the smooth points $A_i,A_j$.

For two nonconsecutive internal labels of opposite sorts on the same path, suppose that incidence is forced throughout the curve. Their distance is odd and at least three. The composition of projectivities along the segment between them would have to equal the direct projectivity given by incidence. Consider the four exterior neighbours at the first four vertices of this segment, dualizing if necessary. With the first and fourth and all other outside data fixed except the middle two of the four, the direct projectivity is fixed. So are the later steps. The calculation with $A,C,D,L$ in Lemma 3 shows that prescribing this composition costs at least three dimensions in the space of neighbour coordinates. Lemma 3 excludes this at the generic exterior.

An unprescribed incidence of $U$ with an internal line through an exterior point $Z$ on path $i$ would make projection from $Z$ agree with projection from $A_i$ up to a projectivity on the cubic. The equality of those two pencils is given by a quadratic determinant in $U$, which must then vanish identically on the plane. Two rank-two linear maps to a two-dimensional vector space giving the same projective map everywhere they are defined are proportional, as is seen by evaluating on two independent image vectors and their sum, then adding kernel vectors. Thus $Z=A_i$, which is possible only for the prescribed first line. The argument for $V$ is the same.

It remains to compare the endpoints. When they are of the same sort, identity $V=U$ would force $m_i(U)\cdot U=0$ on the whole plane by the same degree argument. A skew-symmetric matrix up to scalar has dimension two, against seven for rank-two matrices. Lemma 3 excludes this. When the endpoints are of opposite sorts, an extra incidence would require the fixed perfect pairing to belong to the span of the three matrices by Lemma 4. This locus has codimension at least five. In fact if the pairing is outside the span of the first two matrices, the third must belong to the projective plane spanned by them and the pairing. If it already belongs to the span of the first two, the second lies in the projective line spanned by the first and the pairing. The pairing has rank three. Lemma 3 again excludes this.

The finitely many prohibited conditions thus remove only a proper closed subset of the geometric generic cubic. On the legal open every internal vertex is reconstructed by the prescribed joins and meets, and any two of the three distinct final rows determine $V$. The projection to $U$ identifies the generic flag fibre with a nonempty open of the integral plane cubic.

## Vertical components and rational density

Every geometric component of $X$ has dimension at least $n$ by the $3n$ flag equations on an open of a smooth ambient space of dimension $4n$. At any exterior value the legal fibre has dimension at most one unless $F$ vanishes identically, because the ordered joins and meets recover everything from $U$ on the distinctness open. In the exceptional case it has dimension at most two. That case has codimension at least two in $B$ by the zero-polynomial count and Lemma 3. Thus the inverse image of any proper closed subset of $B$ has dimension at most $n-1$. Every component dominates $B$, and the geometric generic fibre proves geometric irreducibility and dimension $n$.

Let $K=\mathbb Q(B)$. If the integral cubic over $K$ is geometrically singular, its unique geometric singular point is $K$-rational in characteristic zero. Projection from that double point gives a rational parametrization, proving the rationality assertion in this case.

Otherwise take $A_1$ for the origin $O$ of the smooth cubic $E/K$. Consider the four $K$-points, written using $E=\operatorname{Pic}^0(E)$,

$$
 A_2-O,\qquad A_3-O,\qquad L_U(-3O),\qquad L_V(-3O).
$$

These four classes span a subgroup of rank at least three. Suppose their rank is $r\le2$. By Lemma 3 the image of $B$ in the space $\mathcal M$ has dimension at least 20. Yet the data just listed allow at most $17+r\le19$ dimensions over the algebraic closure.

To see the latter bound, an elliptic curve with origin varies with one parameter, its $j$-invariant. Choose $r$ of the four classes spanning after tensoring with $\mathbb Q$. Each costs at most one further parameter. After multiplying each remaining class by a suitable positive integer, it is an integral combination of the chosen classes. Thus each remaining class is algebraic over those data, since multiplication by a nonzero integer is finite. These classes determine $A_2,A_3$ and the two degree-three line bundles. The two embeddings are determined up to two projectivities, of total dimension 16. Lemma 4 recovers the individual matrices. Equivalently, over the algebraic closure of the function field of the base, choose a Weierstrass curve over the algebraic closure of $\mathbb Q(j)$ with that invariant. After adjoining the coordinates of the $r$ classes and taking algebraic closure the other classes are defined there as well, so the embeddings and recovered matrices can first be chosen there. Applying the two projectivities adds at most 16 to the transcendence degree. This proves the contradiction without any uniform torsion assumption.

The multiples of the point of infinite order are Zariski dense on the generic curve. For any nonempty open of $X$, its generic fibre therefore contains a $K$-point. This point is a rational section over a nonempty open of $B$. Since $B$ is rational over $\mathbb Q$, that open contains rational points. The same density follows immediately in the rational case.

Finally, with four disjoint thetas, every triple of point labels misses at least one of them. If the triple has no common marked line, apply Lemma 2 to that exterior and use dominance of the corresponding projection of $X$. Thus the triple is generically noncollinear. The dual argument excludes each extra line concurrence. This proves nonemptiness of $X^\circ$, and all the remaining assertions on opens follow. On a frame chart the projectivity group is a rational factor of dimension eight, so the normalized space inherits geometric irreducibility and rational density. Such charts exist on $X^\circ$ by choosing four points with no prescribed triple, for instance by starting with a noncollinear triple and avoiding the three lines it determines when choosing the fourth. This completes the proof.

