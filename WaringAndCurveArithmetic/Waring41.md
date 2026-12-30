# Murphy's law for shortest Waring decompositions in every degree at least three

Work over a field $k$ of characteristic zero. We use the **scheme** of ordered weighted Waring decompositions. A summand is a nonzero vector on the affine Veronese cone, recorded locally as $c\ell^d$ with one coordinate of $\ell$ set to one and $c$ invertible. The list scheme is the scheme-theoretic fibre of addition. We do not give this fibre the reduced structure.

**Theorem.** Let $X$ be any affine scheme of finite type over $k$ and $d\ge3$. There is a concise absolutely irreducible degree-$d$ form $F$ and a number $r$ with these properties.

1. For every field extension $K/k$, ordinary tensor rank of the polarization and weighted Waring rank are both at least $r$. Equality for either is equivalent to $X(K)\ne\varnothing$, and then both are equalities.
2. For every $x\in X(K)$ there is an ordered shortest decomposition $p$ over $K$ for which the completed local ring of the length-$r$ scheme over $K$ is
$$
                 \widehat{\mathcal O}_{X_K,x}[[t_1,\ldots,t_b]]
$$
for some $b$. More precisely the pointed schemes are equivalent by smooth morphisms preserving the residue field. The conclusion holds also for the corresponding unordered distinct supports with the incidence scheme structure.
3. The same form works for all points of $X$. If $X$ is geometrically nonempty, $r$ is already the minimum over the algebraic closure.

Thus even for cubics the singularities can be prescribed up to smooth factors, with their nilpotents. For instance start with $k[u]/(u^a)$ to get a local model of exact nilpotence order $a$, or with an arbitrary reduced singularity. No assertion about the entire decomposition scheme being a product is needed.

The construction is inspired by [Alter's incidence construction](https://hexagonmath.org/2612.12331v3) and [product charts](https://hexagonmath.org/2612.12537v1), [the rank-one boundary method](../ArithmeticRankAndLocalDimension/Pencil38.md), and [symmetric slice substitution](../CurveTestsAndOptimalLists/Transfer40.md). Compare [Shitov's rank reduction](https://arxiv.org/abs/1611.01559). A retraction alone does not give the local-ring assertion. The two ingredients below are a boundary spanned by **smooth** points and a local parametrization of the sums having no terms of degree two or more in the auxiliary variables.

## 1. A linear section of the Veronese with a smooth spanning boundary

Put $e=d-1$. Present $X$ by affine equations $f_i=0$ of degree at most two using intermediate gate variables, which does not change its scheme. We construct a vector space $V$ and $W\subseteq\operatorname{Sym}^e V$. Write
$$
                  Y=\{[l]\in\mathbb P V:l^e\in W\}
$$
with its inverse-image scheme structure. The coordinates below are coordinates of $l$. We use the perfect pairing in which a degree-$e$ polynomial $G$ pairs with $l^e$ as $G(l)$.

Introduce $e$ coordinates $r_j$. Homogenize each $f_i$ to degree $e$ with $r_1$ and add a separate variable $z_i$ and common variables $v,w$. Make the following list $G_\nu$:
$$
       f_i^{\rm hom}+z_i^e,\qquad z_i v^{e-1},\qquad
       v w^{e-1}-r_1^e .
$$
The last equation occurs once. The restrictions to $r_1=0$ are linearly independent, by the displayed new monomials.

For each $\nu,j$ introduce two pairs of variables $a_{\nu j b},b_{\nu j b}$ with $b=1,2$ (the last subscript is just a label). Write $B_j$ for the block consisting of $r_j$ and all the $a$ variables with that $j$.
Define $W$ by the following linear conditions on degree-$e$ powers:
$$
 \begin{split}
  F_\nu&=G_\nu+\sum_{j,b}a_{\nu j b} b_{\nu j b}^{e-1}=0,\\
  \prod_j u_j&=0\quad (u_j\in B_j)
      \qquad\text{except for the product }R=\prod_j r_j .
 \end{split}
$$
Here the second line lists monomials by choosing one coordinate from each block. Set $W_0=W\cap\ker R$. This is a hyperplane, since the listed linear conditions and $R$ are independent by the private slack monomials.

On $R\ne0$ every $a$ vanishes scheme-theoretically. Set $r_1=1$. The last equation makes $v,w$ units, so $z_i=0$ and the remaining equations are exactly the given ones. This chart is $X$ times a torus and an affine space. In particular the change from the original equations is scheme-theoretic even when $X$ is not reduced.

**Boundary claim.** $W_0$ has a basis of powers of smooth $k$-points of $Y$.

Fix $j$ and set the whole block $B_j$ equal to zero. In the remaining affine space the equations $F_\nu=0$ cut out a geometrically integral complete intersection with dense rational points. Indeed, on the open where for every $\nu$ some $b_{\nu i b}$ with $i\ne j$ is nonzero one solves for one $a$ per equation. This is an affine bundle over an open in the variables other than the remaining $a$'s. On the stratum where $q>0$ equations lose all these coefficients, at least $2q$ independent variables vanish and one loses at most $q$ equations. This stratum has dimension strictly less than the expected dimension. The argument works over the algebraic closure. The equations therefore have expected codimension and give a generically smooth complete intersection with no embedded primes, proving the claim of integrality. The solved charts are rational.

At a general point of this locus all other $r_i$ are nonzero and at least one remaining $a$ is nonzero, since at least two coefficients per equation are available. Here the product equations cut out $B_j=0$ locally. For its $a$ coordinates use all other $r_i$, and for $r_j$ use the indicated nonzero $a$ and the remaining markers. The general points are therefore smooth in $Y$ itself.

If a degree-$e$ form vanishes at these smooth rational points for all $j$, its restriction to each $B_j=0$ is a constant linear combination of the restricted $F_\nu$, by the proved reducedness and homogeneity. The constants agree pairwise, by restricting further to two zero blocks. Indeed the restrictions remain independent even if all blocks are zero, by the extra monomials in $G_\nu$. Subtracting the common combination gives a form in the intersection of the disjoint coordinate ideals $(B_j)$, hence a linear combination of their degree-$e$ products including $R$. This proves the boundary claim by duality. The same argument in degree one shows that the boundary vectors span $V$.

## 2. A form and its exact minimum

Let $s=\dim W$, $n=\dim V$ and choose a basis $Q_i$ of $W$. With $Z$ a separate $s$-dimensional space of linear forms with basis $y_i$, set
$$
                       F=\sum_{i=1}^s y_i Q_i,\qquad r=ds.
$$
The boundary contains powers of independent linear forms spanning $V$, so the coefficients have no common factor and have no common null direction for differentiation. This proves absolute irreducibility by degree one in the $y$'s, and concision by comparing degrees in $y$ in a directional derivative.

In the ordinary polarized tensor eliminate the $s$ slices corresponding to $Z$ in each of the first $d-1$ modes. At each step they are independent, with values $Q_i/d$ in the other $V$ factors. Earlier eliminations do not change them because the initial tensor has no term with two $Z$ factors.
Explicitly choose $s$ list terms whose vectors in the current $Z$ coordinates form an invertible matrix and map that mode to $V$ by the identity on $V$ and the unique correction on $Z$ killing these terms. The remaining last-mode $Z$ slices still span $W$. Thus at least $(d-1)s+s$ terms were needed. At equality the final $s$ products give a basis of $W$. A nonzero pure tensor in a symmetric subspace has proportional factors by pairwise transpositions. Thus $W$ has a basis of powers, one of which is outside $W_0$, giving a point of $X$.

Conversely any point of $X$ gives a basis of powers $l_i^e$ of $W$ by adjoining its chart lift to a smooth boundary basis. Then $F=\sum_i L_i l_i^e$ with $L_i$ a basis of $Z$. Each summand takes $d$ weighted powers at $d$ distinct points on its binary line. Indeed choose nonzero distinct rational numbers $t_a$ whose reciprocals sum to zero, for example with reciprocals $1,\dots,d-1,-d(d-1)/2$. The derivative at zero on polynomials of degree at most $d$ is a combination of evaluations at the $d$ nodes since the node polynomial has derivative zero at zero. The weights are all nonzero by differentiating the Lagrange basis. Apply this to $(l_i+t L_i)^d$ and divide by $d$. This proves the rank assertion.

## 3. A local parametrization before fixing the sum

Work at the displayed decomposition over $K$, using the $L_i$ as the new $y_i$. Normalize each $l_i$ on a chosen affine chart of $\mathbb P V$, absorbing scales into $y_i$. Consider the list scheme $\mathcal D$ where the sum need only have degree at most one in $Z$, so its part in $\operatorname{Sym}^d V$ is unrestricted. We construct a map to $\mathcal D$ from the following smooth parameter space around our point.

* Vary each normalized $l_i$ in its chart and vary each $M_i$ freely in $V\oplus Z$, starting at $y_i$.
* Independently choose, near the interpolation list, a length-$d$ binary weighted decomposition of the fixed binary form $U^{d-1}T$. Evaluate it at $(l_i,M_i)$ for each $i$. This binary fibre is smooth of dimension $d-1$ at our list. Indeed the tangent image of addition spans the whole binary degree-$d$ space because the $d$ distinct node powers of degree $d-1$ form a basis and one can multiply by either variable. The domain has dimension $2d$.

The map has injective differential. If its output variation vanishes, so does that of each group sum $l_i^{d-1}M_i$. At the base point this says
$$
                 (d-1)y_i\,\dot l_i+l_i\dot M_i=0 .
$$
Thus $l_i$ divides $\dot l_i$, forcing $\dot l_i=0$ by normalization, and then $\dot M_i=0$. The binary variations vanish by injectivity of evaluation on the independent pair.

We now check the entire tangent space of $\mathcal D$. In the $i$th group an infinitesimal change in the list gives a change of sum
$$
                  \sum_{k=0}^{d-1}l_i^{d-1-k} y_i^k (A_{ik}+B_{ik}),
                 \qquad A_{ik}\in V,\quad B_{ik}\in Z .
$$
Before summation the indicated vectors are independent coordinates on the ambient tangent space. Indeed each term's tangent is a linear form times its node power of degree $d-1$, with an invertible change of basis between those powers and the binary monomials. This does not require independence of the resulting products after summing.

For $k\ge2$ the monomials $y_i^k y_j$ with $j\ne i$ force all off-diagonal entries of $B_{ik}$ to vanish. For $k=1$ the coefficient of $y_i y_j$ has two contributions with independent factors $l_i^{d-2},l_j^{d-2}$, so the same conclusion holds. The coefficient of $y_i^d$ forces $B_{i,d-1}=0$. For $2\le k\le d-1$ the coefficient of $y_i^k$ forces
$$
                    A_{ik}=-[y_i]B_{i,k-1}\, l_i .
$$
This leaves per group $A_{i0},A_{i1},B_{i0}$ and $d-2$ diagonal scalars, a total of $2n+s+d-2$. It equals $(n-1)+(n+s)+(d-1)$, the dimension of the smooth source per group.

Hence the map is étale at the chosen point. Explicitly, in completed local rings with residue field $K$, lift generators of a basis of the target cotangent space. The power series ring on them surjects onto the target completion. The composite to the smooth source completion is an isomorphism by the invertible linear term. Thus both maps are isomorphisms, giving the étale criterion for schemes of finite type over a field.

## 4. Fixing the polynomial

Base change this étale chart by the condition that the sum equals $F$. Write $M_i=D_i+N_i$ with $D_i\in V$, $N_i\in Z$. The $N_i$ still form a basis on an open neighborhood. Comparing the $Z$ coefficients now says that the $l_i^e$ form a basis of $W$, and determines the $N_i$ uniquely and regularly. This holds scheme-theoretically by inverting the coefficient matrix. The remaining equation is
$$
                          \sum_i l_i^e D_i=0 .
$$
It is the kernel of the fixed multiplication $W\otimes V\to\operatorname{Sym}^d V$ in the varying basis of $W$, hence a trivial vector bundle in those coordinates.

The basis condition alone is an open in $Y^s$. At the chosen tuple, $s-1$ points are smooth boundary points and the remaining chart is a product with $X$. The binary factors are smooth as well. This proves the asserted smooth equivalence and completed local ring formula. The directions of the summands are distinct and their powers are independent since the list is shortest. On this open the coefficients are uniquely and regularly recovered by a nonzero minor. Ordering distinct supports gives a finite étale cover, so the same local assertion holds after forgetting their order, at the image of the given rational tuple.

The result concerns the natural incidence equations. It does not assert the nilpotent statement for a reduced closure of a locus of supports.

## 5. One varying coefficient, with prescribed local geometry

Fix any affine scheme $Z_0$ of finite type over $\mathbb Q$ with a specified rational point $z_0$, possibly nonreduced. Let $K=\mathbb Q(E)$ for $E:y^2=x^3+x$. For **each** $d\ge3$ there is a rational pencil of forms $F_a$ in which a single monomial coefficient varies affinely with $a$, and an integer $r$, such that for integer inputs $a$:

* Every form is concise and absolutely irreducible. The two ranks of §2 are $r$ geometrically and over every completion of $K$ at a nontrivial absolute value.
* Testing rank $r$ over $K$ is computably enumerable complete for either rank.
* Over $K$ whenever successful, and over every such completion unconditionally, some shortest weighted decomposition has completed local ring that of $Z_0$ at $z_0$ after base field extension and adjoining formal variables.

To prove this use [constant-coefficient arithmetic](Constants41.md), case 2. The rational group of $E$ has order two by [the descent in §1 here](Fields41.md). We get an affine test $T\to\mathbb A^1_{\mathbb Q}$ with the required point predicates on its fibres. Replace it by a finite disjoint union of affine locally closed pieces of its reduction, preserving points over all fields, so that **all geometric fibres are smooth**. Indeed on an irreducible reduced piece dominating the line, generic smoothness in characteristic zero gives a dense open smooth over the line. On a piece mapping to a closed point take a smooth dense open over that residue field. Take affine opens in these smooth loci away from other components and proceed by Noetherian induction on the remainder. The vertical pieces thereby include exceptional parameter values. The disjoint union is affine and its fibres are smooth, though the morphism need not be flat.

Take the product of this test with $Z_0$. At any solution one may choose $z_0$ on the second factor. The completed local ring in the fibre is then the one prescribed up to formal variables, by smoothness of the first factor. Present the resulting affine total space with an extra coordinate $u$ for the map to the line. Use the same equations for each fibre except for $u-a=0$. Apply §§1–4. The local lifts give the stated singularity and the rank equivalence gives the predicate. Local points ensure geometric nonemptiness, since a nonempty finite type scheme over a field has a point over its algebraic closure.

Here the format and coefficient assertion are literal. In the linear system defining $W$ use the forbidden products and one private slack monomial per $F_\nu$ as pivot coordinates. Each such slack monomial occurs once with coefficient one. The only change with $a$ is the coefficient of $r_1^e$ in the homogenized equation for $u-a$. This is a free coordinate since $e\ge2$. The basis obtained by lifting standard free-coordinate vectors therefore changes in a single entry. The dual monomial basis differs from the ordinary polynomial monomial basis by fixed nonzero scalings. Hence exactly one coefficient in $\sum y_i Q_i$ changes, and $s$ is constant.

Two further consequences trade the varying coefficient for a varying field.

* By [the common Jacobian theorem](Fields41.md), a **single rational form** can realize any computably enumerable set by attainment of its geometric minimum over the indicated genus-one fields. Every successful field, and every completion in that theorem, admits the same prescribed singularity up to smooth factors. Use the affine test there, stratified as above over a point, times $Z_0$.
* By [the fixed branch theorem](Geo41.md), a **single form over $\mathbb Q(t)$** has the corresponding property for the substitutions $t=u^2/p_i$ over $\mathbb Q(u)$. Use a finite affine open cover of the smooth variety there, taking its disjoint union times $Z_0$. The same construction gives the finite-subset predicates on the full composita.

In both cases a shortest list of the prescribed length already forces a solution by §2, irrespective of its local geometry. The statement specifies the existence of a particular local model among successful lists. It places no smoothness restriction on the others.
