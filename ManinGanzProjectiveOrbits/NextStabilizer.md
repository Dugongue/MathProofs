# Isomorphism of smooth projective fourfolds from two curves on a K3 surface

*Research draft. The three geometric theorems are unconditional. The application to undecidability of ordinary smooth projective isomorphism has a remaining group-theoretic hypothesis.*

## 1. A criterion involving only a surface

Let $S/\mathbb Q$ be a K3 surface with disjoint smooth rational curves $C,D$, each equipped with a rational parametrization identifying it with $\mathbb P^1$. For an extension field $k$ of $\mathbb Q$, write

$$
 H_k=\{(f|_D,f|_C): f\in\operatorname{Aut}_k(S_k),\ f(C_k)=C_k,\ f(D_k)=D_k\}
 \subseteq \mathrm{PGL}_2(k)^2 .
$$

**Theorem A.** There is a smooth projective family of geometrically integral fourfolds over $\mathrm{PGL}_2$ such that, for any $u,v\in\mathrm{PGL}_2(k)$,

$$
 X_u\simeq_k X_v
 \quad\Longleftrightarrow\quad
 v=xuy^{-1}\quad\text{for some }(x,y)\in H_k .
$$

These are ordinary isomorphisms of varieties, with no polarization or auxiliary structure. The fibres are all birational to $S^2$ and their complex manifolds are diffeomorphic. The construction from a fixed surface and the matrix parameter is effective.

The [previous four-coordinate criterion](https://github.com/Dugongue/MathProofs/blob/8c88fcc914259311b787c971fcf8627bada9ac59/ManinGanzArithmeticLoci/BBProjective.md) asked for a prescribed action in the projectivized tangent space at one point. Here we can build that left-right action from two separate projective lines. Section 3 describes the quotient of the restriction group that matters. Section 4 constructs K3 surfaces on which three pairs of involutions can be prescribed simultaneously.

## 2. Three blowups and intrinsic recovery

Use the following centers in succession.

1. The diagonal $\Delta$ in $S\times S$.
2. The strict transform $B$ of $C\times C$.
3. The graph $\Gamma_u\subset C\times D$ of the isomorphism $u$ from $C$ to $D$.

The pullback of the diagonal ideal to $C\times C$ cuts out its diagonal $\Delta_C$, a Cartier divisor. Thus $B\simeq C\times C$, and the first exceptional divisor meets it precisely along $\Delta_C$. The graph is disjoint from both earlier centers by disjointness of $C,D$. All three blowups work over the parameter space since the graphs form a smooth relative center. This proves the smoothness and birationality assertions, and proper smooth local triviality over a connected complex base gives diffeomorphism.

Write $E,F,J$ respectively for the final exceptional divisors, taking strict transforms as needed. Since $K_{S\times S}$ is trivial, the blowup formula yields the effective canonical divisor

$$
 E+F+2J .
$$

It is unique in its linear system. Top forms downstairs pull back, and conversely regular top forms on the blowup extend downstairs across codimension at least two. The multiplicity distinguishes $J$. Among the other two divisors $E$ admits a nonzero regular two-form, pulled back from the diagonal $S$, whereas $F$ is a projective-line bundle over $C\times C$ and admits none. For the latter assertion, any regular two-form on a rational smooth projective variety pulls back by a birational parametrization to one on projective space, extending across its codimension-two indeterminacy locus. Thus every isomorphism preserves the three roles.

We give details recovering the contractions, since a preserved exceptional divisor alone need not specify a ruling.

* The fibres of $J\to\Gamma_u$ are projective planes. Any morphism from $\mathbb P^2$ to $\mathbb P^1$ is constant, since two distinct fibres would be disjoint positive-degree plane curves. Thus the isomorphism descends through the last blowup.
* The intersection with $E$ cuts out on $F$ exactly the inverse image of $\Delta_C$. Indeed the first exceptional divisor does not contain $B$, so its total pullback is its strict transform. A fibre of $F\to C\times C$ outside this intersection maps over the affine variety $(C\times C)\setminus\Delta_C$ on the target side. This complement is affine because the diagonal is a hyperplane section under the Segre embedding. Thus projection of the image fibre to the target base is constant by properness. Constancy on all fibres follows by separatedness on the fibre square of the projective bundle, where pairs over the indicated open form a dense subset. This recovers the second blowdown.
* On the first blowup the exceptional divisor is a $\mathbb P^1$-bundle over $S$. Its image projected to the target diagonal is constant along fibres. Indeed the resulting dominant map to $S$ pulls a nowhere vanishing two-form back to a generically nonzero form. Every two-form on the bundle is pulled back from $S$, as one sees on trivializing opens using the absence of regular one-forms on $\mathbb P^1$. Hence its contraction with a vertical tangent vector vanishes. At points where the dominant map is submersive its differential must kill the vertical tangent line by nondegeneracy. In characteristic zero this implies constancy on general fibres, hence all by the same fibre square argument.

At each stage, composing with the target blowdown gives a morphism constant on fibres of the source blowdown. Its graph image over the source below the blowup is proper, quasi-finite and birational over a normal variety, hence isomorphic to it. This argument applies also to the inverse and works over the field of definition, with constancy checked geometrically.

The resulting automorphism of $S\times S$ preserves $\Delta,C\times C$ and matches the two graphs. To classify it, write $\omega_1,\omega_2$ for the two pullbacks of a volume form on $S$. They span the two-forms since a K3 surface has no regular one-forms. The square-zero locus in this space is exactly the union of the two coordinate lines. The automorphism therefore permutes the two kernel distributions, hence the two factor foliations. Explicitly, after an optional interchange, the differential of each projected map vanishes along the complementary factor, giving constancy there in characteristic zero. Preservation of $\Delta$ makes the two factor maps identical. Interchange is impossible since it would send the second projection of the graph to $C$, whereas the target second projection is $D$. Thus the map is $(f,f)$ with $f$ preserving $C$ and $D$ separately. Matching graphs gives exactly $v=f|_D\,u\,(f|_C)^{-1}$. The converse follows by lifting $(f,f)$ three times. This proves Theorem A.

## 3. A quotient test for ordinary isomorphism

Assume first that $H_k$ is contained in $L^2$ and contains its diagonal for a group $L\le\mathrm{PGL}_2(k)$. Set

$$
 N=\{x\in L:(x,1)\in H_k\}.
$$

This is the image on $D$ of the subgroup fixing $C$ pointwise and preserving $D$. Diagonal conjugation makes $N$ normal, and $(x,y)\in H_k$ precisely when $xy^{-1}\in N$. For $u,v\in L$, Theorem A now gives

$$
 X_u\simeq_k X_v
 \iff uN,\ vN\text{ are conjugate in }L/N .
$$

Indeed $xuy^{-1}=v$ implies the conjugacy, and given conjugacy by $yN$ one takes $x=vyu^{-1}$. In particular **isomorphism to the single fixed $X_1$ tests membership in the pointwise stabilizer image $N$**. No finiteness condition on the kernel of either restriction map is needed.

Thus if $k=\mathbb Q$, $L$ is finitely generated by fixed rational matrices, and $N$ has undecidable membership on words of $L$, ordinary isomorphism of smooth projective fourfolds over $\mathbb Q$ is undecidable. Even the diagonal condition may be dropped for the fixed reference test, provided one instead establishes undecidability of membership in the set $\{xy^{-1}:(x,y)\in H_{\mathbb Q}\}$.

For universal pairwise classification a sufficient example would have $L$ free and $L/N=G\ast\langle t\rangle$, with $G$ a finitely presented group having a universal word equivalence relation as in [the group construction in §2 here](https://github.com/Dugongue/MathProofs/blob/b04e5628dd52cc4a52796c5d12626a2cda80ad1a/ManinGanzUniversalIsomorphism/README.md). Use lifts of $h_i t$ for words $h_i$ in $G$. Two such elements are conjugate precisely when the $h_i$ are equal in $G$, by cyclically reduced free-product normal form. This specifies one possible target for the restriction group.

## 4. Prescribing three pairs of restrictions

**Theorem B.** On each of two copies of $\mathbb P^1$ specify three rational projective involutions of order two. On either copy identify $\mathbb P^1$ with a plane conic by the quadratic Veronese. Each involution has an isolated projective eigendirection off the conic. Assume the three resulting points on either side are noncollinear. There exists a K3 surface $S/\mathbb Q$ with disjoint parametrized rational curves $C,D$ and three rational involutions preserving them, whose restrictions to the two curves are exactly the three specified pairs.

To see the description of eigendirections, diagonalize a lift of an involution over an algebraic closure. Its eigenvalues are opposite. In the quadratic representation the isolated eigendirection is the mixed monomial, off the conic, and the fixed line joins the two pure squares. It is the polar line of the isolated direction. Both eigenspaces are rational since they are distinguished by dimension. Thus the projective action is reflection for the conic form in that nonisotropic direction.

On each side choose rational vector representatives of the three isolated directions as a basis. The two conics now have nonsingular ternary quadratic equations $q_0,q_\infty$ whose pure-square coefficients are all nonzero. Each prescribed involution is the operation of exchanging the roots in its corresponding coordinate while the other two coordinates stay fixed, by the reflection formula.

In $(\mathbb P^1)^3$ with affine coordinates $(x,y,z)$ prescribe the following equation of multidegree $(2,2,2)$ by separate homogenization,

$$
 q_0(x,y,z)+R(x,y,z)+x^2y^2z^2 q_\infty(1/x,1/y,1/z)=0 ,
$$

where $R$ ranges over homogeneous cubics with each individual exponent at most two. The opposite vertices $(0,0,0)$ and $(\infty,\infty,\infty)$ are ordinary double points with the specified tangent cones.

For general coefficients these are the only singularities. Indeed, on the product of projective lines a monomial from the cubic system can be nonzero at a point precisely when a triple of exponents in $\{0,1,2\}$ summing to three can be chosen, with exponent zero at zero coordinates and two at infinite coordinates. This fails exactly on edges with at least two zero coordinates or at least two infinite coordinates. On each such edge the remaining fixed terms give a nonzero multiple of the square of the free affine coordinate in the corresponding chart, with only the designated vertex as zero. Bertini applied to the span of the cubic system and the fixed sum gives smoothness elsewhere, and the open choices include rational coefficients.

The hypersurface is geometrically connected by the hypersurface exact sequence, and geometrically integral by smoothness off the nodes and local irreducibility there. The same sequence gives $H^1(\mathcal O)=0$, and adjunction gives trivial dualizing sheaf. Resolving the two ordinary double points by blowing up is crepant and preserves $H^1(\mathcal O)$ since these are rational double points. The resulting surface is K3, with $C,D$ the split exceptional conics. For background see [Huybrechts, Lectures on K3 surfaces, Chapter 1](https://ncatlab.org/nlab/files/HuybrechtsLecturesOnK3.pdf).

Each projection forgetting one coordinate gives a quadratic function field extension. Its deck involution extends to an automorphism on the smooth K3 surface by minimality. Its action near either node is particularly explicit. With the forgotten local coordinate $x$ and equation $a(y,z)x^2+b(y,z)x+c(y,z)=0$, the coefficient $a$ is a unit there. The involution is $x\mapsto -x-b/a$. The derivative is precisely root exchange in the quadratic tangent cone. The projectivized derivative therefore gives the required action on the exceptional conic. This proves Theorem B.

## 5. Controlling the full stabilizer in Picard rank five

**Theorem C.** In the family of §4 suppose the geometric Picard number of the resolution is five, and the only ambient automorphism preserving the equation and fixing both nodes individually is the identity. Then the full geometric stabilizer of the ordered curves is generated by the three deck involutions. There are Zariski dense rational choices of coefficients satisfying both conditions with both conics split, when the two quadratic forms and the cubic are allowed to vary together.

Let $H_i$ be the pullbacks of the three coordinate line bundles of degree one, in additive notation, and $H=\sum_i H_i$. The $H_i$ have square zero and distinct ones pair to two, by the multidegree. Each pairs to zero with $C,D$, which have square $-2$ and are disjoint. These five classes are therefore independent. Also $h^0(H_i)=2$ by normality of the nodal model and the hypersurface exact sequence on the ambient product. For instance the kernel bundle for the first projection has multidegree $(-1,-2,-2)$ and zero cohomology.

In rank five, the integral orthogonal complement of $C,D$ in the Néron–Severi lattice is exactly the span of the $H_i$ over $\mathbb Z$. Indeed their Gram determinant is $16$, so a proper enlargement would give an element of order two modulo this span. Half a sum of two or three of the $H_i$ has odd square, impossible in the even K3 lattice. If $H_i=2B$ then $B^2=0$ and $H\cdot B>0$. Since $H$ is nef, $-B$ is not effective, so Riemann–Roch gives two independent sections of $B$. Their pairwise products give three independent sections of $H_i$, a contradiction. Here the Picard group equals the Néron–Severi group.

The deck involution $\tau_i$ fixes the other two classes and sends
$$
 H_i\longmapsto -H_i+2H_j+2H_k,\qquad \{i,j,k\}=\{1,2,3\}.
$$
Indeed projection from the nodal model forgetting coordinate $i$ is finite in this rank. Otherwise a whole coordinate line would lie on the model. Such a line misses both nodes by the nonzero pure-square coefficients, so its strict transform belongs to the integral complement but pairs to one with $H_i$, impossible. A general coordinate section in direction $i$ and its conjugate add up to the pullback of its image of bidegree $(2,2)$. This follows also by pushing forward and pulling back that divisor under the finite double cover, away from the nodes. The sections and their images can be chosen to miss the nodes and their projections.

For any automorphism preserving both curves write its pullback of $H$ as $\sum x_iH_i$, with integral coefficients. We have
$$
 x_1x_2+x_1x_3+x_2x_3=3,\qquad \sum_i x_i>0 .
$$
The second inequality follows by pairing the two big nef classes. Whenever $x_i<0$, applying $\tau_i^*$ decreases the positive integer sum by $-2x_i$. The process terminates with nonnegative coefficients. The only possibilities are $(1,1,1)$ and permutations of $(0,1,3)$. The latter pair with some $H_i$ to give two, whereas $H$ pairs with every element of this complement in a multiple of four. Thus the remaining automorphism fixes $H$. It permutes the $H_i$, since square zero and pairing four with $H$ imply that the integral coordinates have sum one and sum of squares one.

The three complete pencils give the original map to the ambient product, so this remaining automorphism descends to an ambient automorphism, allowing factor permutations. It fixes both nodes individually. By hypothesis it is trivial, proving generation. In particular all stabilizer elements are defined over $\mathbb Q$ for these rational models, and the full restriction image over every extension of $\mathbb Q$ is exactly the group generated by the three indicated pairs.

**Existence over the rationals.** The full coefficient space in §4 is projective of dimension $6+7+6-1=18$. Work on its open of models with exactly the two prescribed ordinary double points and nonzero pure squares. The blowups at the two constant nodes form a smooth projective family. On a further nonempty open the ambient stabilizer fixing both vertices individually is trivial. Indeed an ambient automorphism of the product permutes the factors and acts on each separately, as follows from its permutation of the three extremal nef rays and their complete pencils. Fixing both vertices leaves just permutations and coordinate scalings. A general quadratic part at zero has no nonidentity permutation symmetry up to scalings, since its three ratios of squared mixed coefficient to product of the two corresponding pure coefficients are distinct. Its mixed coefficients are nonzero, forcing any remaining scalings to be equal. A nonzero cubic then forces their common value to be one.

We justify the generic Picard number. Locally over the complex numbers, the period map has fibres of dimension at most three. By [local Torelli for K3 surfaces, Huybrechts, Chapter 6](https://ncatlab.org/nlab/files/HuybrechtsLecturesOnK3.pdf#page=107), a fixed local period gives a fixed isomorphism class after restricting to a small deformation neighborhood. On a fixed K3 surface there are countably many choices of the three line bundles. Each triple determines the map by its complete pencils up to ambient changes of coordinates. The two singular image points must be the specified pair, leaving only the three-dimensional group of scalings and finitely many permutations and interchanges. Thus each local period fibre is contained in a countable union of algebraic sets of dimension at most three, taking closures of these orbits. A larger-dimensional analytic component is impossible by Baire on its smooth locus.

The local period image therefore has dimension at least fifteen by the analytic rank theorem. In the twenty-dimensional K3 period domain the locus with six independent algebraic classes including the five displayed classes is contained in a countable union of loci of dimension at most fourteen. Indeed each fixed rank-six lattice of algebraic classes containing $H$ is nondegenerate by the Hodge index theorem and imposes six independent period conditions. A local image of rank at least fifteen cannot be contained in this union, again by Baire. This gives geometric generic rank five, since any six independent generic divisor classes would spread over a finite cover of a nonempty open with nondegenerate intersection matrix after choosing their span to contain $H$.

Finally replace both quadratic parts independently by invertible linear transforms of one fixed split ternary conic form, retaining all seven cubic coefficients. This gives a dominant parametrization over $\mathbb Q$ from an open of affine space because nonsingular ternary quadratic forms are equivalent over an algebraic closure. The geometric generic rank stays five. By [Maulik and Poonen, Definition 8.1 and Theorem 8.3](https://arxiv.org/pdf/0907.4781#page=19), the Picard jumping points on this new base are sparse. Shrink to make the generically finite cover witnessing sparsity finite étale and surjective. Hilbert irreducibility gives rational points in any further nonempty open with irreducible fibre on this cover, hence outside the jumping set. Both conics split by construction. This proves Theorem C.

## 6. What the construction leaves to prove

Theorem B puts a prescribed subgroup **inside** the restriction image. Theorem A tests the **full** restriction image. Theorem C removes extra stabilizer elements on a dense set of models, but it does not establish Picard rank five after fixing two particular triples. There is a second concrete limitation. A group generated by three involutions has no nontrivial torsion-free image, whereas the particular $L$ in the free-group example of §3 is torsion-free. Even passing to even words in three involutions gives a group generated by two elements, since all products of pairs are generated by the products of the first involution with each other one. It cannot surject onto a free group of rank greater than two.

Thus the three deck involutions on their own do not produce the indicated free-group example. An undecidable restriction orbit problem as required in §3 remains to be realized.
