# One unlabelled graph problem on one smooth cubic for all affine schemes

Let $k$ be infinite and finitely generated over its prime field. Use a smooth cubic hypersurface $Y$ and the vector dimension $f$ of the intersection common to all its largest geometric planes. For a finite simple graph $G$ put one largest plane at each vertex. Use just one test on every edge,
$$
                              \dim(U\cap V)=f+1 ,
$$
with its determinantal rank-stratum structure. Write $\mathcal S_Y(G)$ for the resulting scheme. There are no named planes, signs, or labels.

**Theorem A.** There exists a fixed $Y/k$ such that its full scheme of largest planes is a disjoint union of copies of $\mathbb P^2$ and every affine $k$-scheme of finite type, in arbitrary dimension, is isomorphic to an entire $\mathcal S_Y(G)$. The graphs can be connected and of bounded degree. Equations given by arithmetic circuits admit a translation of linear size in the written circuits and variables.

The dimension two cannot be decreased, even with arbitrary locally closed unary and binary relations on any fixed projective space of variables. The same cubic works for all finite diagrams of affine schemes, with arrows induced by graph homomorphisms and composition respected. For diagrams we do not require bounded degree.

**Theorem B.** Given $s\ge0$, one may choose a single cubic realizing every affine scheme as above and also every quasi-projective $k$-scheme of dimension at most $s$. Its plane scheme is a disjoint union of copies of $\mathbb P^r$ with
$$
                                 r=\max(2,2s+1).
$$
No bound on the dimension of the affine schemes is needed. The chosen cubic may depend on $s$.

The mechanism is that the exact intersection stratum can express both closed and open conditions on different pairs of components. The stratum in these theorems need not be closed on the entire product. The closed version in [Bounded dimension universality](BoundedDimensionUniversality.md) has a different scope.

## 1. Expressing open and closed relations with the same dimension test

Fix a finite language of unary and binary relations on projective types embedded in $\mathbb P^r$, allowing a relation to be either closed or the open complement of a closed relation. We use the graph construction of [Unlabelled plane graphs](UnlabelledPlaneGraphs.md), with one change.

As there, use argument copies on private paths, ordinary identity edges and a rigid graph of singleton types to recognize all types by unlabelled tests. For an open relation between two types, put the complementary closed relation on the private pair in the middle of the path. All those copies, including their original embedded subscheme conditions, are recognized by the ordinary positive tests. The graph of types still has all the same permitted adjacencies.

In the assigned subspaces of [Intrinsic incidence](IntrinsicIncidence.md), add a new one-dimensional fixed summand shared by exactly the two vertices of each such private pair. Use a separate summand for each pair. Do this before the private padding that gives every individual type at least two private fixed coordinates. These modifications preserve the linear kernel descriptions of the assigned spaces and the choice of dimensions required by the smooth cubic construction. Enlarge all type spaces to copies of $\mathbb P^r$ as in the unlabelled graph argument, with original memberships enforced by the recognition edges.

On an ordinary pair of distinct types the only possible excess intersection is the usual tensor line. On a modified pair there is one fixed line beyond the universal common space, and the tensor line appears in addition exactly on the complementary closed relation. Thus the exact test of excess one holds precisely on the desired open. This is also the scheme condition. Removing the universal common space and the extra fixed line leaves the same rank matrix as in the closed construction, and the test is the open of full column rank. Elsewhere on distinct nonadjacent types the excess is zero. On the same type it is at least two by private padding. Nonadjacent vertices of a rigid cycle witness that the universal common space has not increased.

In particular every successful edge still projects to an allowed edge of the abstract type graph. The proof by cliques and odd cycles fixing the rigid graph, and the uniqueness of the resulting auxiliary assignments, apply verbatim. Every test now uses the one equality in the statement. The projective closure and rank-stratum equations give the desired locally closed schemes even over nonreduced bases.

## 2. Affine schemes, morphisms and the lower bound

Use the fixed projective arithmetic language of [Affine intersection cost](AffineIntersectionCost.md), with its one type of open chart test. Two projective planes in the open chart relation give four free affine coordinates. Extra coordinates may be set to zero. All arithmetic then occurs on finite values forced by the equations and the chart tests. Consequently the auxiliary points are unique and impose no additional scheme equations. Section 1 realizes the language by one cubic with $r=2$. The bounded-degree and connected versions of the graph construction are unchanged. This proves the size and object assertions of Theorem A.

For morphisms, choose presentations of the finitely many affine coordinate rings by generators and relations. Each arrow is specified by polynomial expressions for the target generators in the source generators. Add their arithmetic and equality tests to two object blocks. Projection to the source block is an isomorphism from this graph of the morphism.

For a finite diagram, use the construction of [Projective diagram graphs, Section 4](ProjectiveDiagramGraphs.md). At object $i$ use one copy of the endpoint object block per outgoing arrow $a$, including the identity, and one copy of a morphism block for each composable pair $a,b$, comparing the copies for $a$ and $ba$. Projection to the identity copy is an isomorphism. Precomposition of arrows sends these blocks and all occurrences to the corresponding blocks and occurrences, strictly preserving composition. The graph replacements are by position in each gadget and so give graph homomorphisms in the opposite direction. The extra fixed lines in Section 1 are properties of the target cubic and change none of these maps.

For sharpness, the finite local obstruction in [Binary dimension threshold, Section 1](BinaryDimensionThreshold.md) applies without change to locally closed relations. A solution over the truncated quadric ring there lifts after second-order restriction to the free second-order ring for every closed test. Each open condition persists because the residue point stays the same. Thus such a language on projective variable spaces of dimension at most one cannot represent all finite local schemes.

For this particular cubic, every solution scheme of every graph is projective over an affine scheme. Indeed split the assignments by their component choices, a finite open and closed decomposition. On a nonempty piece the modified pairs just require specified affine charts at their endpoints. The remaining conditions are closed. Projection to the product of the required affine charts is projective since all other factors are projective. Taking the finite disjoint union of the affine bases proves the assertion. This describes a restriction on the same construction when quasi-projective schemes beyond the affine case are considered.

## 3. A single open condition for a quasi-projective boundary

Let $X$ be quasi-projective of dimension at most $s$, with projective scheme-theoretic closure $Z$ in a projective embedding. Write $D=Z\setminus X$ for its closed boundary as a set. Choose a common positive degree $a$ and a finite list of forms of degree $a$ cutting out $D$ on $Z$ set-theoretically. This follows by multiplying homogeneous generators by all necessary monomials. For empty boundary one may take all monomials in the chosen degree.

There exist $s+1$ linear combinations $g_0,\ldots,g_s$ of these forms whose common zero set on $Z$ is precisely $D$. At a point off $D$ their simultaneous vanishing imposes $s+1$ independent linear conditions on the list of coefficients. The dimension of the points is at most $s$, so the bad choices have closure of smaller dimension than the parameter space. Over the infinite field choose a rational point outside that closure. Similarly take $s+1$ additional forms $h_0,\ldots,h_s$ of degree $a$ with no common zero on $Z$, using the full space of forms.

The resulting morphism
$$
                   Z\longrightarrow\mathbb P^r,\qquad
              [g_0:\cdots:g_s:h_0:\cdots:h_s:0:\cdots:0]
$$
is defined everywhere. Its inverse image of the fixed open where the first $s+1$ coordinates are not all zero is $X$, with precisely the open subscheme structure. This statement needs no equality of boundary ideal sheaves.

Since $r\ge s+1$ and $r\ge2$, the relative presentation of [Projective diagram graphs, Sections 1–3](ProjectiveDiagramGraphs.md) realizes $Z$ together with this morphism as a specified variable in a fixed binary language on $\mathbb P^r$. Use that argument with dimension bound $r-1$. Add the one open test on this variable by pairing with a singleton. Include the affine language of Section 2 in the same finite list. Section 1 gives one cubic for all these requirements and proves Theorem B. $\square$

## 4. Rational point questions

For the cubic in Theorem A, the unlabelled graph feasibility question over $k$ is equivalent for decidability to the existence of $k$-points on arbitrary affine polynomial systems. One direction is the direct circuit construction. For the other use finitely many affine charts of the point spaces, write all rank conditions by minors and express nonvanishing by an inverse variable. This equivalence does not assume a decision for rational polynomial solvability. It uses a single fixed cubic even when both the number of variables and the dimension of the affine schemes are unbounded.
