# Prescribing Galois actions on shortest Waring decompositions

Work in characteristic zero. An unordered weighted Waring decomposition over $K$ is a Galois-stable collection of geometric summands $c_i l_i^d$, with each weight absorbed into the corresponding point of the punctured Veronese cone. The summands need not be individually rational. On shortest geometric lists they are distinct and linearly independent, since a dependence would shorten the list. The Galois actions on summands and on projective directions therefore agree.

The **type** of such a collection is its finite étale algebra $A$ over $K$, the algebra of equivariant functions from the summands to $\overline K$. Equivalently, for length $r$ and $\dim_K A=r$ the question of realizing type $A$ is the question of an expression
$$
                     T=\operatorname{Tr}_{A/K}(c l^d)
$$
with $c$ a unit and $l$ a linear form over $A$ nonzero in every factor. Indeed each projective direction has a representative over its field of definition. By a smooth decomposition we mean a smooth point of the fixed-sum incidence scheme on punctured cones. This can be tested after ordering over $\overline K$, since ordering distinct points gives a finite étale cover.

**Theorem 1.** Fix a geometrically nonempty affine scheme $X$ of finite type over $k$, a degree $d\ge3$, an integer $B\ge1$ and a real $\epsilon>0$. There is a concise absolutely irreducible degree-$d$ form $T$ over $k$ of geometric weighted Waring rank $r=ds$, also of geometric ordinary rank $r$, and an integer $N\ge B$ with $N>(1-\epsilon)s$, with the following properties over **every** extension $K/k$.

For every finite étale $K$-algebra $A$ of dimension $r$ whose field factors have degree at most $N$, a shortest decomposition of type $A$ exists if and only if

* there is a unital finite étale $K$-subalgebra $D\subseteq A$ such that $A$ has constant rank $d$ as a $D$-module, and
* some field factor $L$ of this $D$ satisfies $X(L)\ne\varnothing$.

For smooth decompositions replace $X$ by its smooth locus. The criterion allows all permutations within the geometric blocks of size $d$ compatible with the fields. Section 3 gives an exact refinement for arbitrary $A$, without a bound on the degrees. In particular a single field of degree $r$ can never be the type in this construction.

Moreover [§5](#5-stable-birational-types-of-all-components) realizes any geometrically integral variety up to stable birational equivalence as a component of the unordered shortest-list scheme.

Two consequences will be useful.

1. For an extension $L/K$ of any degree $m\le B$, the type
$$
                          A=K^{r-dm}\times L^d                         \tag{1}
$$
occurs precisely when $X(L)\ne\varnothing$. This includes nonnormal and imprimitive extensions. The analogous smooth assertion holds.
2. Suppose $X(K)$ is empty and its least closed point degree is $m\le B$. Among all Galois-stable shortest decompositions, the minimum number of summands **not individually rational** is exactly $dm$. This holds for smooth shortest decompositions using the least degree on the smooth locus if it has no $K$-point.

The construction combines [the Waring realization](../WaringAndCurveArithmetic/Waring41.md) and [the minimum-list normal form](../ShortestListsAndSmoothPoints/Frames42.md). For general orbit types we need to fill a basis by conjugate points with prescribed Galois action. Spanning with an arbitrary collection of rational boundary points does not suffice. We first build a single geometrically integral rational boundary spanning a hyperplane.

## 1. A single spanning component

Set $e=d-1$. Present $X$ by equations $f_i(x)=0$ of degree at most two by adjoining gate variables. Use homogeneous coordinates $x,h,v$ together with an $e\times e$ matrix $M$ of variables. Let $G_i$ be the homogenizations of the $f_i$ to degree $e$ by $h$, and include one more equation
$$
                         G_*=v h^{e-1}-\det M .
$$
Write $a$ for the number of equations including this last one. Introduce matrices $P,U$ of size $e\times 2a$, with columns indexed by pairs $(i,c)$ where $1\le c\le2$. Introduce also $n$ free coordinates $z$ and write $V$ for the entire coordinate vector space. Impose
$$
 MP=0,\qquad I_2(P)=0,\qquad
 F_i=G_i+\sum_{j=1}^e\sum_{c=1}^2 P_{j,ic} U_{j,ic}^{\,e-1}=0,          \tag{2}
$$
where $I_2$ denotes all two-rowed minors. Take the degree-$e$ piece of this ideal, including all degree-$e$ multiples of the quadrics. Let $W\subseteq\operatorname{Sym}^e V$ be its annihilator for the pairing in which $l^e$ evaluates homogeneous polynomials at $l$. Then $Y=\{[l]\in\mathbb P V:l^e\in W\}$ has exactly equations (2) scheme-theoretically, as can be checked by inverting any one coordinate.

On $\det M\ne0$ one has $P=0$ and $h$ invertible. Normalize $h=1$. The chart is $X$ times $\mathrm{GL}_e$ times affine space in $U,z$, with $v=\det M$. In particular $W_0=W\cap\ker(\det M)$ is a hyperplane since there is a geometric chart point.

**Boundary lemma.** On $\det M=0$ equations (2) define a geometrically integral rational projective scheme. Its points in a rational smooth open of $Y$ have powers spanning $W_0$ over every extension of $k$.

To see this, start on the affine cone with
$$
                  MP=0,\quad I_2(P)=0,\quad \det M=0 .
$$
This is the variety of complexes with ranks bounded by $1,e-1$ for the successive maps $P,M$. Its coordinate ring with the displayed ideal is Cohen–Macaulay by the [De Concini–Strickland theorem](https://doi.org/10.1016/S0001-8708%2881%2980004-7), in the formulation recalled in [Yoshino, p. 39](https://doi.org/10.1017/S0027763000020729). The underlying variety is irreducible, as is seen by choosing a line $L$ with $\operatorname{im}P\subseteq L\subseteq\ker M$, then choosing arbitrary maps into $L$ and from the quotient by $L$. This parametrization is an isomorphism on $P\ne0$, since $L$ is then determined regularly. On this open write $P_{j,ic}=w_j\lambda_{ic}$ with $w$ a generator of $L$ normalized on a projective chart. The $\lambda_{ic}$ are free coordinates subject only to not all vanishing.

Adjoin the equations $F_i$. For $P\ne0$ the two coefficients of $\lambda_{ic}$ at equation $i$ are $\sum_j w_j U_{j,ic}^{e-1}$ for $c=1,2$. They use disjoint variable blocks and each is nonzero as a polynomial for every fixed $w$. Where at least one coefficient per equation is nonzero we can solve for one $\lambda$ per equation. Before removing the zero vector of $\lambda$ this gives an affine bundle over a rational open base. Removing it leaves a nonempty open since one free $\lambda$ remains per equation. This locus is smooth, rational and geometrically integral of codimension $a$.

If $b>0$ equations lose both coefficients the base loses at least $2b$ dimensions, while at most $b$ equations are lost. The stratum $P=0$ already has codimension $2a$ before imposing the $F_i$, by the line parametrization and uniqueness of $L$ for a general matrix of rank $e-1$. All these estimates hold geometrically. Thus the $a$ equations have expected codimension and every component meets the smooth open. In the Cohen–Macaulay ambient ring they form a regular sequence locally along the intersection. The resulting scheme has no embedded primes and is generically reduced with one component, hence is geometrically integral.

On $P\ne0$ the determinant equation holds already in (2), by multiplying $MP=0$ by the adjugate. Thus the smooth locus just constructed gives smooth points of $Y$ itself. It meets $h\ne0$, where the same solution with $h=1$ gives a rational projective chart. Over any extension the rational points of this chart are dense. The vanishing ideal of the cone is exactly the ideal we used. Its degree-$e$ piece differs from that defining $W$ by the single generator $\det M$, giving the claimed spanning statement. In degree one it is zero, so the boundary vectors span $V$ too.

## 2. Intrinsic groups of Waring summands

Take $s=\dim W$, $Z=W^*$, and $T$ the symmetric tensor of [the minimum-list normal form](../ShortestListsAndSmoothPoints/Frames42.md). Its diagonal is $d\sum_i y_i Q_i$ in dual bases of $Z,W$. Since $W$ contains powers spanning in the underlying directions, its members have neither a common factor nor a common null direction for differentiation. Linearity in the $y_i$ and independence of the $Q_i$ therefore give absolute irreducibility and concision. The boundary and one exterior geometric point give a power basis, so the cited theorem gives both geometric ranks $ds$.

Here is the Galois content of that normal form. In any geometric shortest weighted Waring list, the $Z$ projections of the summands' linear directions are all nonzero. Group the summands by equality of the corresponding projective $Z$ directions. By §3 of the normal form, there are $s$ groups of size $d$, using the lines of a basis of $Z$. The dual lines in $W$ are precisely the powers of a frame in $Y$. In particular the grouping and the frame are intrinsic and Galois-equivariant. Smoothness of the list is equivalent to smoothness at **every** frame point by the product charts there.

Conversely, let a Galois-stable frame be given, indexed by the geometric points of a finite étale algebra $D$, and let $A/D$ be finite étale of constant rank $d$. Normalize all frame vectors by a common $K$-linear functional nonzero on the finitely many directions. Write $l_i$ for these vectors and $y_i$ for the basis dual to their powers. Choose $d$ distinct centered scalars over each geometric point $i$ of $D$ with exactly the given Galois action on the fibre of $\operatorname{Spec} A$. Indeed take a primitive element of each étale algebra over a field factor of $D$ and subtract its trace divided by $d$. A primitive element exists since coincidence between any two geometric readings is a proper linear condition over the algebraic closure and the field is infinite.

For the scalars $u_p$ of group $i$ the summands are
$$
                     \frac{(y_i-u_p l_i)^d}{\prod_{q\ne p}(u_q-u_p)} .
$$
The sum in that group is $d y_i l_i^{d-1}$ by interpolation at the nodes $-u_p$, using their zero sum for the degree-$d$ moment. The list realizes exactly type $A$. This also proves sufficiency for smooth lists when the frame is smooth.

## 3. An exact criterion without a size bound

For any $A$ of dimension $r$, use the same subalgebra condition of Theorem 1 and the following refinement of its second requirement. There must be a factor $L$ of $D$ and an exterior chart point over $L$ such that
$$
       \text{the degree-}e\text{ monomials in its normalized coordinates
                   span } L\text{ as a }K\text{-vector space}.             \tag{3}
$$
For smooth lists require its $X$ coordinate smooth. This criterion uses just **one** exterior point. All other orbits can be put on the boundary.

Indeed condition (3) is equivalent to linear independence of the powers of the conjugates indexed by the embeddings of $L$. The matrix of these powers has rows obtained by evaluating the monomials at those embeddings, up to fixed nonzero coordinate scalings. Its rank equals the dimension of the span in (3) by the isomorphism $L\otimes_K\overline K\simeq\prod_{L\hookrightarrow\overline K}\overline K$. Necessity follows from §2 since some frame point is exterior, the boundary powers lying in a hyperplane.

Conversely the chosen independent orbit has span projecting onto $W/W_0$ geometrically. The boundary therefore supplies all remaining frame points with the required linear independence. To impose the prescribed action, take the rational smooth chart from §1 and for each other field factor $L'$ of $D$ take its Weil restriction from $L'$ to $K$ after base extension. Over $\overline K$ these are products of independent charts, one per embedding. The full determinant condition is a nonempty open there by boundary spanning and successive choice of points. It descends to $K$, since the chosen orbit is stable. These Weil restrictions have dense rational points, as the restriction of a nonempty rational chart contains an open of an affine space by choosing a basis of $L'/K$. Thus one can fill the frame equivariantly. This proves the criterion by §2.

A transitive Galois action on the summands would force transitivity on the frame and thus put the entire frame in the exterior chart. This is impossible. All such points have $P=0$, while some boundary power has a nonzero coordinate in a pure $P$ monomial. This proves the field exclusion.

For the simpler criterion, let
$$
                          N=\binom{n+e}{e}.
$$
Whenever $[L:K]\le N$ and an $X(L)$-point is given, take $M$ the identity, $h=v=1$, $P=U=0$ and vary the free coordinates $z$ over $L$. The monomials in $z$ of degree at most $e$ are normalized degree-$e$ readings upon multiplying by powers of $h$. Geometrically the conjugate $z$ tuples are independent variables on the Weil restriction of affine space. Any required number up to $N$ of tuples can be chosen with linearly independent evaluation vectors, since these vectors span the dual of the polynomial space by the polynomial identity principle. The nonempty open of independent choices contains a $K$-point of that restriction, giving (3).

The number of variables other than $z$ is fixed, say $c$, so
$$
              N\le s\le\binom{n+c+e-1}{e}.
$$
The first inequality follows by varying $z$ over one geometric chart point, the second by dimension. Thus $n$ can be fixed to give both claimed bounds on $N$. Any field factor of $D$ embeds in a field factor of $A$, proving Theorem 1.

For type (1), take $D=K^{s-m}\times L$, embedded diagonally on each group of $d$ copies. Conversely a field factor supplying the point embeds into $L$ or $K$, and in either case the point extends to $L$. For the minimum number of nonrational summands, any exterior frame orbit has size at least the least point degree, since its field gives a point of $X$. If the latter degree is greater than one then none of the summands above that orbit can be rational. Type (1) for a field of minimum degree realizes equality. The smooth versions follow identically.

## 4. Independently prescribed primitive orbit fields

Here is an arithmetic application of the classification. Fix $B\ge2$ and let
$$
             F=\mathbb Q(t),\qquad F_J=F(\sqrt{p_i t}:i\in J)
$$
for the sequence of large primes in [the primitive-degree theorem](../ShortestListsAndSmoothPoints/Geometry42.md). For each $2\le m\le B$ prescribe independently a computably enumerable family $\mathcal W_m$ of finite sets and write
$$
                P_m(J)\iff\exists I\in\mathcal W_m\quad I\subseteq J .
$$

**Theorem 2.** For each $d\ge3$ there is one form as above over $F$ such that for every $J$, including infinite $J$, its Galois-stable shortest weighted Waring decompositions over $K=F_J$ have the following behavior.

* None has individually rational summands throughout. Over every completion at a nontrivial absolute value there is a smooth shortest list with all summands rational over the completion.
* For every primitive extension $L/K$ of degree $m$ in $[2,B]$, type (1) occurs if and only if $P_m(J)$ holds and $L\simeq K M_m$ over $K$, with fixed number fields $M_m$ of degree $m$. The same criterion holds for smooth decompositions.
* More generally consider any orbit type of total size $r$ whose fields are all rational or primitive of degree at most $B$. For it to occur, one must be able to remove $d$ copies of some one field $K M_m$ with $P_m(J)$ true, and partition the remaining field factors into packets of either of the following kinds. A packet may have total degree $d$, or may consist of $d$ copies of an identical field up to $K$-isomorphism. This condition is also sufficient, even for smooth decompositions.

There is a second version with a supplied all-rational shortest list, the **same** smooth type criteria, and no smooth all-rational shortest list over any $F_J$. Every ordered all-rational optimum over $F_J$ can be required to have an element of any prescribed exact nilpotence order $b\ge2$ in its completed local ring, choosing $b$ before the construction.

**Proof.** Use a finite disjoint union of affine opens covering the smooth projective generic fibre of the primitive-degree theorem as $X$. That theorem uses [Li's preprint on sections](https://hexagonmath.org/2612.12118v1), specifically Lemma 3.1 and Proposition 4.2. The scheme $X$ is smooth and lacks points over $K$. A point over a primitive extension $L/K$ must have full residue field $L$. Hence $X(L)$ is nonempty exactly for the listed fields and predicates by the residue-field assertion of the primitive-degree theorem. This proves the first two claims by Theorem 1.

For the third, take the subalgebra $D$ in Theorem 1. Its field factors partition the factors of $A$ according to which idempotents act as one. A rational factor gives a packet of total degree $d$. Every nonrational factor must coincide up to isomorphism with each field above it by primitivity, and therefore has exactly $d$ copies. One such nonrational factor must admit an $X$-point. Conversely the indicated packets give the subalgebra by the diagonal embeddings, proving sufficiency.

In the second version adjoin the disjoint component $\operatorname{Spec} F[z]/(z^b)$ to $X$. This changes none of its smooth points. The extra rational point supplies one exterior vector and a smooth rational boundary basis completes it. Section 2 gives a shortest all-rational list. In any such list, the frame is individually rational and some frame point is exterior, hence on the added component in its $X$ coordinate. By the product charts in the minimum-list normal form the completed local ring admits the pointed thickening as a retract by freezing all other coordinates and factors at the given point. This proves the nilpotence assertion, as in [the smooth-list argument](../ShortestListsAndSmoothPoints/Smooth42.md).

For example take $B=3$, with $P_3$ always true and $P_2$ computably enumerable complete on singleton inputs. In the first version the minimum number of nonrational geometric summands in a Galois-stable shortest list is $2d$ or $3d$ according to the undecidable test. In the second version the same holds among **smooth** lists despite the supplied split optimum. The field on every singleton is a rational function field $\mathbb Q(u)$, with the input entering by $t=u^2/p_i$. This is an obstruction to splitting the summands of an unordered optimum, distinct from finding a point of the ordered list scheme over a specified extension.

The primitive hypotheses in the packet description matter. Over a nonprimitive extension a witness may come from a proper intermediate field. Theorem 1 covers such types through the subalgebra condition, without asserting independent ordinary closed-point masks.

## 5. Stable birational types of all components

**Theorem 3.** In every fixed degree $d\ge3$, every geometrically integral variety over a characteristic-zero field is stably birational to a geometrically irreducible component, taken with its reduced structure, of the scheme of unordered shortest weighted Waring decompositions of a concise absolutely irreducible form.

More precisely, take $X$ geometrically integral affine in Theorem 1. Let $c_0$ be the dimension of the linear span of the powers from the exterior chart over $\overline k$. The components of the unordered scheme are geometrically irreducible, indexed by
$$
                      1\le j\le c_0 .
$$
The component indexed by $j$ is birational over $k$ to $\operatorname{Sym}^j X$ times affine space. In particular $c_0\ge N>(1-\epsilon)s$, while $c_0<s$ by the field-exclusion argument. This gives the assertion for an arbitrary variety by taking a nonempty affine open and $j=1$.

**Proof.** The two geometric irreducible components of $Y$ are the single boundary of §1 and the closure of the exterior chart. Indeed the latter is irreducible and lies in $P=0$, so cannot contain the boundary. A general frame on any component of the ordered frame space has $j$ points exterior and $s-j$ in the boundary with $P\ne0$, since the frame condition is open in $Y^s$. This is possible precisely in the indicated range. At least one exterior power is necessary and any $j$ independent exterior powers can be completed by boundary powers by the spanning lemma. Each choice of the $j$ positions gives one geometrically irreducible frame component.

For clarity, the passage to unordered decompositions can be made on dense charts. Use a single $k$-linear normalization $\rho(l)=1$ meeting both components densely. Once the frame is ordered and the terms of each group are ordered, the additional coordinates are a fixed vector space and for each group a centered configuration of $d$ distinct scalars, by §3 of the minimum-list normal form. The vector space is the kernel of the fixed map sending $D:Z\to V$ to $\sum_i D(y_i)l_i^e$, independent of the frame. The factors in each group are the directions $y_i+D(y_i)-u_p l_i$. Thus $D$ is intrinsic after normalization, obtained by averaging the $V$ parts with $Z$ part set to $y_i$, and is unchanged by all reorderings. The centered configurations modulo the internal permutations are open in affine space of dimension $d-1$ by the coefficients of their monic separable polynomial with zero trace.

These charts meet every component. Indeed every ordered shortest list is in a product chart by the normal form, possibly using a different normalization and partition of the term labels. Varying the frame there moves each line to the chosen normalization open and to the dense open of its component. The partition is intrinsic by the $Z$ projections. Hence passage to unordered lists identifies exactly the choices of label orderings and of positions with the same $j$ at general points. Equivalently, on the open with each frame point in just one component, the designated groups and their labels can be ordered after a finite étale cover, and forgetting the order takes the quotient by the within-group permutations followed by the permutations of the groups. This gives one component per $j$.

It remains to quotient the freely varying groups by $S_j\times S_{s-j}$. The basis condition merely restricts to a nonempty invariant open. Each boundary group varies birationally in affine space, and each exterior group in $X$ times affine space, by §1 and the configuration coordinates. For a positive-dimensional integral variety $U$, the symmetric power of $U\times\mathbb A^q$ is birational to $\operatorname{Sym}^m U$ times $\mathbb A^{mq}$ at multiplicity $m$. Over distinct points of $U$ the extra coordinates form a vector bundle by descent from the ordering cover, trivial at the generic point. Symmetric powers of affine spaces are rational by the same argument with one coordinate distinguished and the elementary symmetric functions in that coordinate. This also covers the case $X$ a geometric point defined over $k$. Empty groups contribute a point. The stated birational descriptions follow.

The same component statement applies to the projective variety of sums of powers defined by taking the reduced closure of these length-$r$ supports in the Hilbert scheme. Compare [Ranestad and Schreyer](https://arxiv.org/abs/math/9801110). On the distinct independent locus the coefficients are recovered regularly by a nonzero minor, locally after ordering. The condition that the span contain the form is closed there and all coefficients are nonzero by minimality. Thus the decomposition locus is open and dense in the closure, preserving components and birational types. This argument makes no claim about extra components in the full apolar Hilbert scheme.
