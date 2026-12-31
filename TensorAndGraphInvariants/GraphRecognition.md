# Isomorphism of graphs characterized by their symmetries

**Theorem.** Isomorphism of two graphs, both promised to be characterized by their symmetries, is decidable in deterministic polynomial time from the adjacency matrices. The same conclusion holds with one arbitrary input if the promised graph is outside the Peisert family.

**Further reduction.** For the one-sided promise without exclusions, the remaining task is recognition of the ordinary Peisert graph at each admissible order against an arbitrary graph. Recognition of the entire symmetry-characterized class also reduces to that task. Complements of Peisert graphs already belong to the family.

This settles the two-sided promise in [Grochow and Urisman, Open Question 1.9](https://arxiv.org/pdf/2606.26244v2#page=10). We give recognition tests for all the other families. The two-sided result uses the fact that only one isomorphism type per order can be left unrecognized. The proof concerns the decision problem. The exponents of the polynomial bounds need not be small.

## 1. Reduction and basic recognition tests

A simple undirected graph $X$ is characterized by its symmetries if the only graphs invariant under $\operatorname{Aut}(X)$ are, up to isomorphism, $X$, its complement, and the two trivial graphs. We use the following classification reductions.

- By the [unordered-pair orbit criterion and three-orbit analysis](../TensorSubrankAndGraphSymmetry/GraphSymmetry.md), apart from trivial graphs, stars, equal-sized unions of cliques and complements, the full group is primitive. It has either two or three orbits on unordered pairs. Outside bounded orders the three-orbit case is a cubic Paley graph or its complement. These are symmetry-characterized since the translations and cube scalars already restrict the connection set to a union of three cosets, and all single cosets give isomorphic graphs.
- In the two-orbit case the full group has rank three outside bounded orders. Indeed in an affine action inversion followed by translation interchanges any two vertices and preserves the undirected Cayley graph. For non-affine actions this follows from [Allen, Theorem 2.3](https://arxiv.org/pdf/2510.25410v2#page=6) excluding a reversed pair at rank four outside degree 36, and the odd-order theorem excluding rank five, as detailed in [the reduction to rank three](../BorderSubrankAndGroupActions/RankThree.md). Conversely each nontrivial graph admitting a rank-three group is symmetry-characterized.
- We use [Skresanov, Theorem 1 and Table 3](https://arxiv.org/pdf/2007.14696#page=2) and [Wang, Vasil’ev and Revin, Propositions 1–3](https://www.mathnet.ru/php/getFT.phtml?jrnid=timm&option_lang=eng&paperid=2150&what=fullt#page=9) for the rank-three list. The full group is 2-closed because preserving its orbitals preserves adjacency. The finite exceptions in these classifications cause no asymptotic problem. A fixed bounded range can be handled by exhaustive permutation and edge-set tests. As usual, existence of an absolute cutoff suffices for the polynomial-time assertion.

For every model considered below the recognition test is exact on arbitrary input, and we apply it also to the complement. Candidate field sizes and dimensions for an $n$-vertex input can be enumerated in polynomial time. The field sizes, numbers of vectors in the ambient spaces and numbers of points in the auxiliary geometries are polynomial in $n$, by the dimensions and point counts of the families. Finite fields can be constructed by enumerating monic polynomials and checking irreducibility by trial division within this bound. Every test can reject malformed intermediate data exceeding its model bounds. A *type* below includes all parameters specifying a unique graph, with the choice of taking the complement retained. It is harmless if several descriptions specify isomorphic graphs, since one compares the sets of successful types for the two inputs.

Trivial graphs, stars and equal unions of cliques have immediate tests. A rectangular grid graph, with adjacency in a common row or column, can be recovered by taking the common closed neighborhoods of the endpoints of each edge. These are exactly the rows and columns, whose disjointness gives their two parallel classes. Check the intersections and the entire graph. For triangular graphs on pairs of a set of size $s$, assume $s\ge5$. The common closed neighborhood of three different pairs through one symbol is its full star. Enumerate triples and retain the complete such neighborhoods of size $s-1$ or more, checking that the recovered stars have exactly the incidences of symbols and pairs and recover the given graph. In a genuine triangular graph every clique with at least four vertices has a common symbol.

The following earlier results supply exact tests used here.

1. [Recognition of classical polar spaces and Grassmann graphs, Theorem 1](../GraphAndGroupSymmetryFrontiers/SymmetryGraphs.md) gives polynomial recognition of classical polar point graphs of rank at least three and projective line Grassmann graphs, including variable dimension.
2. [Uniform cyclotomic recognition](../GrochowDirectionalAndGraphClosures/CyclotomicGraphs.md) treats Paley, cubic Paley and all Van Lint–Schrijver graphs. The growing index $k$ presents no uniformity problem since the orders of the last family satisfy $n\ge2^{k-1}$. These and Peisert exhaust the one-dimensional affine rank-three list by [Muzychuk, Theorem 3](https://arxiv.org/pdf/2005.05563#page=2).
3. [The affine ovoid theorem, Theorem 2](../ThreeOrbitGraphIsomorphism/PROOF.md) compares an affine ovoid graph with an arbitrary input. Apply it with an explicit model for the Suzuki–Tits ovoid, or an elliptic quadric in projective dimension three. These models have polynomial size and are given by the equations in [Skresanov, Propositions 8 and 11 and the construction preceding Proposition 11](https://arxiv.org/pdf/2007.14696#page=14). This covers the four-dimensional elliptic affine polar case as well.

## 2. Quadrangles and exceptional geometries

For the point graph of a generalized quadrangle, every edge determines its line as the intersection of the two closed neighborhoods. Deduplicate these sets and check the full generalized quadrangle axioms, including the prescribed numbers $s+1$ of points per line and $t+1$ of lines per point, the unique collinear point on a nonincident line, and exact recovery of adjacency. One may interchange points and lines in this incidence structure to test the dual.

Write $A^\perp$ for the common closed neighborhood of a point set. The following classical characterizations are in [Payne and Thas, *Finite Generalized Quadrangles*](https://doi.org/10.4171/066), also stated in [K. Thas, Theorems 1.2.1–1.2.4](https://backoffice.biblio.ugent.be/download/522069/1874232#page=35).

- At order $(s,s)$ the symplectic quadrangle is characterized by all points being regular. Every noncollinear pair has double perpendicular of size $s+1$. Its dual is the parabolic quadrangle.
- At order $(s,s^2)$ the elliptic quadrangle $Q^-(5,s)$ is characterized by all points being 3-regular. Check that every triple of pairwise noncollinear points has double perpendicular of size $s+1$. In odd order even one 3-regular point suffices, and the classical quadrangle has all points 3-regular. The dual is $H(3,s^2)$.
- At order $(s^2,s^3)$ the Hermitian quadrangle $H(4,s^2)$ is characterized by every noncollinear pair having double perpendicular of size at least $s+1$.

These bounded-tuple tests and their duals cover every classical rank-two action needed here. The lines used for dualization are intrinsic in the original graph, so recognizing the dual identifies the original incidence structure.

A $b$-clique extension replaces each vertex by a clique of size $b$ with all edges between cliques of adjacent vertices. When the base graph has distinct closed neighborhoods, the fibers are exactly the classes of equal closed neighborhoods. Check their sizes, the quotient, and the extension relation. The relevant bases are grids with both sides at least two and connected noncomplete strongly regular graphs with connected complements. Such a strongly regular graph cannot have adjacent twins, since then every adjacent pair would be twins, making the connected graph complete.

By [Ihringer et al., Main Result 1.1](https://arxiv.org/pdf/2310.09649#page=2), each of $D_{5,5}(q)$ and $E_{6,1}(q)$ is determined among connected graphs by its local graphs. The local graphs are the $q$-clique extensions of the Grassmann graph $J_q(5,2)$ and the half-spin graph $D_{5,5}(q)$, respectively. Indeed the $q$ other points on a line through the vertex give one fiber, and adjacency of distinct fibers is collinearity in the point residual. The residuals are listed in [Mitrović, Schillewaert and Van Maldeghem, Table 2](https://cage.ugent.be/~hvm/artikels/280.pdf#page=8). Check connectedness and these local tests at every vertex. This recursion uses at most two levels.

## 3. The remaining affine geometries

For $q>2$ use [Mitrović, Schillewaert and Van Maldeghem, *Local recognition of affine rank 3 graphs*, Theorems A, C and D](https://cage.ugent.be/~hvm/artikels/280.pdf#page=2). For the listed connected graphs the prescribed local structure with the correct vertex count identifies the model, restricting to diameter two in the polar case. In every case also require that the common neighbor count on distinct nonadjacent pairs be constant, as in Theorem A. The following are the bases of the local $(q-1)$-clique extensions.

| Affine graph | Local base |
|---|---|
| Bilinear forms $H_q(2,m)$, $m\ge2$ | Rectangular grid with side lengths $q+1$ and $(q^m-1)/(q-1)$ |
| Affine polar $\mathrm{VO}_{2m}^{\pm}(q)$, $m\ge3$ | Corresponding projective quadric point graph |
| Alternating forms in dimension five | $J_q(5,2)$ |
| Affine half-spin in dimension sixteen | $D_{5,5}(q)$ |

These descriptions follow by taking the singular directions through zero, each with $q-1$ nonzero representatives. In the polar row the elliptic rank-two base is covered by §2. The four-dimensional split affine polar graph is the two-by-two bilinear forms graph by the determinant. Thus the preceding recognition tests suffice.

For $q=2$, the two fixed-dimensional cases are bounded. For a binary affine polar graph on $2^{2m}$ vertices, choose an origin $o$. Put $d(x,y)=0$ for equality or adjacency, and $1$ otherwise. Then
$$
B(x,y)=d(x,y)+d(o,x)+d(o,y)
$$
over $\mathbb F_2$ is the Gram matrix of a nondegenerate alternating form on the difference vectors based at $o$. Take the row space as coordinates. In a genuine model, the map to rows is linear and injective on the whole vector space, by nondegeneracy. Check dimension $2m$, bijectivity, and that $Q(x)=d(o,x)$ has the indicated polar form and gives all the differences. The number of zeros determines the type. These checks are also sufficient.

The binary bilinear graph has vertices $(x,y)$ with $x,y\in\mathbb F_2^m$. Two are adjacent when they agree in one of $x,y,x+y$. This is a Latin square graph of order $s=2^m$. For $s>4$ the three partitions into coordinate fibers are recovered by taking the common closed neighborhoods of any three distinct vertices on a fiber. An outside vertex sees at most two members of a given fiber. Moreover, any clique of size at least five lies in a fiber. To see this, choose a member. Its companions lie on its three fibers, so two lie together on one fiber, forcing the clique into that fiber. Hence enumerating triples and retaining clique intersections of size $s$ gives exactly the fibers. Partition by disjointness and check the Latin square incidence conditions and exact graph recovery.

To recognize the square up to relabeling, choose any order of the three coordinates and an origin cell. Identify rows with symbols by the origin column, and columns with symbols by the origin row. The table now defines a binary operation on symbols. For the model this operation is an elementary abelian group law, since $x+y+z=0$ is symmetric and moving the origin just translates the labels. Conversely, checking associativity, identity, commutativity and exponent two certifies the claimed square. Small orders have bounded size.

## 4. Recovering a projective space from orthogonality on a subset

The remaining non-affine actions on nonsingular points and hyperplanes have fixed fields and growing dimension. We give the details of a reconstruction that avoids enumerating large ordered bases. We may assume the vector dimension $d$ exceeds 100, since smaller dimensions in these fixed fields have bounded order.

Let $V$ carry one of the following forms. In each case $S$ is the indicated subset of its projective points.

1. A nondegenerate quadratic form over $\mathbb F_3$, with $S$ the points of one prescribed nonzero norm.
2. A nondegenerate Hermitian form over $\mathbb F_4$, with $S$ all nonsingular points.
3. A nonsingular quadratic form in even dimension over $\mathbb F_8$, with $S$ all singular points.

The given relation on $S$ is orthogonality for the bilinear or Hermitian form $B$, including the diagonal exactly in case 3. We show how to recover projective coordinates on $S$ and the form up to scalar and field automorphism, with polynomial work. All assertions about reconstruction below are on true models. On arbitrary data we require the stated dimensions and incidences and finally check the model directly.

### Small spans

Every subspace of codimension at most 20 contains a nondegenerate sum of two hyperbolic planes. Indeed its radical for $B$ has dimension at most 20, so a complement to the radical has dimension at least $d-40$ and is nondegenerate. Over these finite fields it has Witt index at least two. We use the elementary classification of finite classical forms, for instance [Cameron, *Classical Groups*, Chapters 3, 5 and 6](https://webspace.maths.qmul.ac.uk/p.j.cameron/class_gps/cg.pdf).

Every subspace $W$ containing such a four-space $U$ is spanned by its points in $S$. In the singular case a hyperbolic basis spans $U$. For prescribed nonzero norm each hyperbolic basis vector is a difference of two vectors of that norm, by adding a vector of the prescribed norm in the other plane. For $x\in W\cap U^\perp$, add a vector of $U$ with the norm needed to put the sum in $S$, which is possible since a hyperbolic plane represents every norm value. This proves the assertion by orthogonal decomposition.

Consequently for at most 20 specified points of $S$ the double perpendicular taken within $S$ is exactly $S$ intersected with their projective span. The first perpendicular spans the entire ambient perpendicular, by the preceding paragraph. We can therefore find the dimension of a span of at most 20 given representatives by successively testing membership in previous spans. All subspace dimensions used below are vector dimensions.

### Missing points and lines

Call a subspace supported if it is spanned by its points in $S$. Enumerate supported subspaces of dimensions five and six by tuples, identifying equal ones using their traces on $S$. Dimensions of sums of up to three such spaces, and hence pairwise intersection dimensions, are known from the small-span tests.

Represent a projective point by a pair $A,B'$ of supported five-spaces meeting in dimension one. Write $P=A\cap B'$. Every point occurs. Given a one-space $P$ and a space $W$ containing it of dimension at most 15, choose a nondegenerate hyperbolic four-space $U$ in $W^\perp$. It meets $W$ trivially since it is nondegenerate, and $P+U$ is supported. Two successive choices taking $W=P$ and then $W=P+U$ give the representation.

For any supported five- or six-space $F$, decide $P\subset F$ by the following test. For every supported five-space $C$ with
$$
\dim(C\cap A)=\dim(C\cap B')=\dim(C\cap(A+B'))=1,
$$
require $\dim(C\cap F)\ge1$. All these $C$ contain $P$. If $P$ is outside $F$, choose the preceding $U$ perpendicular to $A+B'+F$, whose dimension is at most 15. Then $C=P+U$ passes the three dimension conditions and misses $F$. This proves the test without assuming that triple intersections can be read off from pairwise dimensions.

Identify equal points by their lists of containing spaces. Distinct points are separated by the same construction. A point of $S$ is identified by its own incidence list. The line through two distinct points is the intersection of all supported six-spaces containing them. Indeed any point outside their span can be excluded by adjoining to their span a nondegenerate hyperbolic four-space perpendicular to all three. This recovers the full projective space. Only a bounded number of nested enumerations of fixed-length tuples is needed.

### Coordinates and forms

For clarity, projective coordinates can be chosen without searching over frames. Greedily choose independent points $e_1,\ldots,e_d$ using closure under lines for span. On each line $e_1e_i$ choose an additional point to represent $e_1+e_i$. Such choices amount to rescaling representatives in a genuine space. In the affine chart with hyperplane at infinity $\langle e_2,\ldots,e_d\rangle$, label the first axis by trying all bijections with the fixed field respecting zero and one. Transfer labels to every other axis by parallel projection in the coordinate plane along the direction joining the two unit points. Project an affine point onto each axis parallel to the other axes to read its coordinates. Each point at infinity is the direction from the origin to some nonzero affine point. All these joins and intersections use only points and lines, and one of the constantly many labelings gives the true coordinates. Check the whole line structure.

For $x\in S$ its perpendicular points in $S$ span the ambient hyperplane $x^\perp$. The corresponding dual point is thus known. Solve for a matrix taking each $x$ to that dual point up to a scalar, conjugating the input coordinatewise in the Hermitian case. These are homogeneous linear constraints. On genuine data their solution space has dimension one. Indeed $S$ is not covered by two hyperplanes. Choose a vector outside both, then adjust its norm in a hyperbolic plane perpendicular to it and inside the intersection of the hyperplanes. Composing any solution with the inverse of a true solution gives a linear transformation preserving each projective point of $S$ in the sense of sending its line into itself. Such a transformation is diagonal in a basis drawn from $S$. Unless scalar, its eigenvectors lie in a union of two proper subspaces by grouping eigenspaces, a contradiction.

In case 1 the quadratic form is determined up to scalar by polarization, and in case 2 the recovered matrix can be scaled to be Hermitian. Try the constantly many scalars. In case 3, with polar form fixed, solve for a quadratic form vanishing on $S$. It is unique since two solutions differ by the square of a linear functional and $S$ spans. Check nondegeneracy, the entire prescribed point set, and the relation on it. This proves the claimed reconstruction.

## 5. Nonsingular point graphs

We now use the list in [Wang, Vasil’ev and Revin, Proposition 3, cases 5, 8, 9, 15 and 16](https://www.mathnet.ru/php/getFT.phtml?jrnid=timm&option_lang=eng&paperid=2150&what=fullt#page=10). The unitary action at $q=2$ and the orthogonal actions in characteristic three are recognized by §4, cases 2 and 1 respectively. In odd orthogonal dimension over $\mathbb F_3$ the hyperplanes of fixed type correspond by polarity to points of a fixed nonzero norm. Orthogonality is invariant and nontrivial, hence gives one of the two complementary rank-three relations.

For the even-dimensional binary orthogonal action the vertices are all vectors of norm one, and each represents its projective point uniquely. The binary Gram matrix has entry zero on the diagonal and on orthogonal pairs, one elsewhere. These vectors span, by the two-hyperbolic-plane argument in §4. Thus the rows recover their vector coordinates and their nondegenerate alternating form. The quadratic refinement taking value one on these vectors is unique since they span. Solve for it and verify that the point list and orthogonality relation are exact.

For these tests the field, dimension, form type and chosen point type specify a graph uniquely by isometry of classical forms. They can be checked by direct field arithmetic. Equivalently one may convert the forms to standard bases by splitting hyperbolic planes successively and handling the bounded-dimensional anisotropic remainder. All vectors can be enumerated, so this takes polynomial time.

## 6. Hyperplane actions in characteristic two

Let $q=4$ or $8$, let $V$ have even dimension $d=2r$ over $\mathbb F_q$, and let $Q$ be nonsingular with polar form $B$. We may assume $d>100$ as before. We use a model in which a chosen graph vertex is the form $Q$ itself. Write $\operatorname{Tr}$ for absolute trace. All forms with polar form $B$ are
$$
Q_x(z)=Q(z)+B(x,z)^2,\qquad x\in V.
$$
These are the hyperplane sections of the odd-dimensional parabolic form $Q(z)+t^2$ by hyperplanes $t=B(x,z)$ missing the radical point. A section has the same type as $Q$ exactly when $\operatorname{Tr} Q(x)=0$. Indeed the sum of $(-1)^{\operatorname{Tr}Q_x(z)}$ over $z$ is the corresponding sum for $Q$ multiplied by $(-1)^{\operatorname{Tr} Q(x)}$, by translating $z$ by $x$. The two types have sums $\pm q^r$, as follows by splitting off hyperbolic planes, each contributing $q$, with an anisotropic plane contributing $-q$ by the norm map. Thus the vertex set is
$$
D=\{x\in V\mid \operatorname{Tr} Q(x)=0\}.
$$

Use adjacency of distinct vertices defined by $Q_x(x+y)=0$, or equivalently
$$
Q(x)+Q(y)+B(x,y)+B(x,y)^2=0. \tag{1}
$$
This is intrinsic. The vector $x+y$ represents the square root of the difference of the two forms under $B$. Symplectic transformations preserve the condition and field automorphisms preserve vanishing. In even characteristic a symplectic similitude can be normalized by a scalar to a symplectic map. This gives the invariant relation in the hyperplane action, up to complement. More explicitly, the stabilizer of the reference form is transitive on its nonzero singular vectors, and each nonzero norm level is a single isometry orbit by Witt's lemma. Frobenius permutes the nonzero trace-zero values transitively for $q=4,8$, and field twists of $Q$ are isometric to $Q$. Thus there are exactly the two nontrivial relations. For the action on forms with fixed polarization see [Cameron, Chapter 6](https://webspace.maths.qmul.ac.uk/p.j.cameron/class_gps/cg.pdf#page=70).

### 6.1. Four elements

Let $\omega^2+\omega+1=0$ in $\mathbb F_4$. Over the underlying binary space put
$$
Q_0=\operatorname{Tr} Q,\qquad Q_1=\operatorname{Tr}(\omega Q)
$$
and let $B_i$ polarize $Q_i$. On $D$ the value of $Q$ is binary and equals $Q_1$. Let $d(x,y)$ be zero for equality or adjacency and one otherwise. Since $b+b^2=\operatorname{Tr} b$ here, (1) gives
$$
Q_1(x)=d(0,x),\qquad B_0(x,y)=d(x,y)+d(0,x)+d(0,y).
$$
The binary form $B_0$ is nondegenerate by nondegeneracy of $B$ and of the trace pairing. The singular cone of $Q_0$ spans, so the rows of the last matrix recover binary vector coordinates on $D$ as in §3. Use any vertex as origin.

Recover $Q_0$ by its polar form and its vanishing on $D$, then verify that $D$ is its full zero set. Interpolate a binary quadratic form $Q_1$ with the prescribed values on $D$. There are exactly two choices on genuine data. To see this, any binary quadratic form $R$ zero on the singular cone of $Q_0$ has polar form $C$ satisfying $C(u,v)=0$ for orthogonal singular vectors $u,v$. For each nonzero singular $u$, the singular vectors of $u^\perp$ span it by the hyperbolic-plane argument. Consequently $C(u,-)=c_u B_0(u,-)$. Nonorthogonal singular vectors have equal coefficients by symmetry. Two distinct orthogonal singular vectors also have a common nonorthogonal singular vector. Solve the two pairing equations with right sides one, then add a multiple of the first vector to make the result singular. Thus the coefficient is constant. Since the cone spans, subtracting this multiple of $Q_0$ from $R$ leaves a linear functional vanishing on a spanning set. This proves the two-choice assertion.

For each choice recover the binary operator $T$ by $B_1(x,y)=B_0(Tx,y)$. In the true coordinates it is multiplication by $\omega$, or by $\omega+1$ for the other choice. Require $T^2+T+I=0$, making the binary space into an $\mathbb F_4$-space. The two trace values recover the unique $\mathbb F_4$ value $Q(x)$ for every vector by the trace pairing. Verify the quadratic form, type, vertex set and equation (1) in these coordinates. At least one choice succeeds on every true model, and direct verification gives soundness.

### 6.2. Eight elements

The neighbors of zero form the nonzero singular cone $S_0$ of $Q$. For $u,v\in S_0$ local adjacency or equality means $B(u,v)\in\{0,1\}$. We first recover the fibers of the projection onto singular projective points.

For distinct proportional $u,v$, the intersection of their closed local neighborhoods consists of nonzero singular vectors satisfying $B(u,z)=0$. Its size is $q^{d-2}-1$ with error at most $q^{d/2}$. For linearly independent $u,v$ it has size $4q^{d-3}-1$ with error at most $4q^{d/2}$, using the four pairs of prescribed binary values. To justify the bounds, impose $j$ independent linear equations and $Q(z)=0$ by additive-character orthogonality. The zero quadratic coefficient contributes exactly $q^{d-j-1}$. Each sum with nonzero quadratic coefficient and arbitrary linear term has modulus $q^{d/2}$, by squaring the modulus and summing over differences, since nonzero differences give a nontrivial linear character by nondegeneracy. Averaging gives the asserted error per system. For $q=8$ and $d>100$ the two intervals are disjoint.

Group proportional vectors using this test and check fibers of size seven. Two distinct fibers are completely joined precisely when the corresponding projective points are orthogonal. Otherwise the cross edges form a perfect matching, since for fixed representatives the scalar labels satisfy
$$
\lambda\mu B(u,v)=1.
$$
Thus §4, case 3 recovers the projective points, $B$ and $Q$ up to the stated ambiguities. Try all seven common scalings of the forms. In the correct scale the matching equation propagates an entire labeling of one fiber to every fiber nonorthogonal to it. The graph of nonorthogonality on singular points is connected. For two orthogonal points solve the two pairing equations and adjust the norm as in §6.1. Try all $7!$ initial labelings, propagate along a spanning tree and verify every local edge. This gives the singular vector coordinates for at least one choice.

Finally consider a vertex $x$ outside the closed neighborhood of zero, so $Q(x)$ is nonzero with trace zero. In a singular fiber $\{\lambda u\}$ adjacency means that $\lambda B(x,u)$ is one of the two roots of $z^2+z=Q(x)$. Both are nonzero and their sum is one. Thus the empty incidence pattern means $B(x,u)=0$, and otherwise the sum of the two adjacent labels is $1/B(x,u)$. These values determine $x$ uniquely since the singular vectors span. Solve the linear equations and check the entire vertex set and (1). This completes exact recognition of both hyperplane families.

## 7. Assembly

Run every parameterized recognition test on the graph and its complement. All loops have polynomial bounds. In §4 the subspace tests use fixed-length tuples over a fixed field. In §6 the ambient spaces have size polynomial in the vertex count since $|D|=(q^d\pm q^{d/2})/2$. Matrix operations, enumerating these vectors and checking all incidences therefore take polynomial time. Local recognition in §§2–3 has bounded nesting independent of the dimensions. In particular, the variable-rank classical polar recognition in §1 uses incidence axioms and does not recurse down the rank.

These tests cover every family in the classification except Peisert. They have no false positives, since a successful type is an exact graph description. If one graph has a successful type, the two graphs are isomorphic exactly when the other succeeds for the same type. This proves the one-sided assertion with the stated exclusion.

If both graphs are promised and neither has a successful type, each must be Peisert. At order $p^{2a}$ with $p\equiv3\bmod4$ this graph uses the quartic classes $0,1$ in exponents of a primitive element. Changing the primitive element can replace $\{0,1\}$ by $\{0,-1\}$, a scalar translate in exponent coordinates. The complementary two classes also differ by a scalar translate. Thus the common order determines a single isomorphism type and the answer is affirmative. Unequal orders are rejected at the outset. This proves the two-sided theorem.

For an arbitrary input the failure of all these tests leaves exactly the Peisert recognition question at admissible orders. A Peisert recognition algorithm would therefore recognize the whole symmetry-characterized class and solve the unrestricted one-sided comparison. Conversely, the unrestricted one-sided comparison would recognize Peisert graphs by comparison with their explicit field models. Recognition of the whole class would also suffice, by first testing the promise on the second input and then invoking the two-sided result. These reductions do not assert an unconditional one-sided algorithm for the remaining family.
