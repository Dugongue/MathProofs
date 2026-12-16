# Universality and counting for unordered minimum tensor decompositions

The seven-point extension below is motivated by counting binary cube decompositions. Here the tensors have three ordinary factors and the field is arbitrary.

**Theorem.** Every affine scheme $Z$ of finite type over a field $k$ occurs, with nilpotents, as an open and closed subscheme of the unordered shortest decomposition scheme of a three-way tensor. A shortest decomposition is supplied and attains the first flattening bound. In particular a connected $Z$ gives a whole connected component. Arithmetic circuit presentations give polynomial constructions using field operations. For circuits built from variables, zero, one, addition, negation and multiplication the tensor itself can be binary, uniformly over every field.

For binary tensors supplied with a decomposition meeting the first flattening bound the following hold under polynomial-time nonadaptive counting reductions.

* Counting all unordered minimum decompositions over each fixed finite field is #P-complete.
* Counting all connected components of the unordered minimum decomposition scheme over $\mathbb C$ is #P-hard. The same holds for irreducible components.

There is no promise that the entire scheme is discrete. No components or summands are prescribed in the counts.

## Decomposition conventions

Take a matrix space $W$ of dimension $d$ with an ordered basis as slices of a tensor along its first factor. The first flattening has rank $d$. A decomposition into $d$ nonzero rank-one tensors is equivalent to $d$ rank-one matrix lines forming a direct sum equal to $W$. Indeed the first factors must form an invertible matrix, so the complementary factors span $W$. Conversely expanding the slices in chosen generators of the lines determines the first factors uniquely, with inverse scaling when a generator changes. This holds over base algebras by working locally with generators and inverting the determinant.

Take the rank-one scheme in $\mathbb P(W)$ defined by the two-rowed minors, take the open subset of its $d$-fold power where the determinant is invertible, then quotient by permutation of the factors. The action is free and the quotient exists since the determinant open is affine by the Segre embedding, so one can take the finite group invariant ring. This counts actual rank-one summands, forgetting order and internal factor scalings. Over finite fields we count sets of individually rational summands, excluding nonsplit Galois orbits. In a stratum with fixed isolated lines one may place those lines first in a chosen order and permute only the residual lines.

## A rank-one chart with a decomposable hyperplane basis

Encode the equations of $Z$ with wires, including gate outputs. Gates have unique extensions over all commutative $k$-algebras. Take row and column copies of indices $0,u$ and the wires. Call the submatrix on $u$ and the wires ordinary. Introduce linear forms $B_h$ in its entries. For each wire $l$ include $M_{lu}+M_{ul}$. On the rank-one chart below, $M_{uu},M_{lu},M_{ul},M_{lj}$ will equal $1,x_l,-x_l,-x_lx_j$. Thus one can impose all equations by such forms. Multiplication $z=xy$ uses $M_{zu}+M_{xy}$, addition $z=x+y$ uses $M_{uz}+M_{xu}+M_{yu}$, and negation $z=-x$ uses $M_{zu}+M_{xu}$. Copy a repeated addend by a fresh wire with $M_{vu}+M_{ux}=0$ to avoid coefficient two. Fresh outputs and tests $M_{lu}=0$ and $M_{ul}+M_{uu}=0$ suffice for zero and one. Thus the coefficient-free circuits need only binary forms in the sense of zero-one coefficients.

Add one slack index on each side per form. Define $W$ by

$$
M_{u0}=M_{0u}=M_{00},\qquad M_{h0}=M_{0h}=0,\qquad M_{hh}=B_h(M).
$$

The rank-one chart $M_{00}=1$ is exactly $Z$. The minors through the pivot give $M=xy^t$ uniquely with $x_0=y_0=1$. Both unit coordinates are one, all slack coordinates vanish and the remaining coordinates are forced as above. These are polynomial inverse maps.

Put $D=E_{00}+E_{u0}+E_{0u}$. The kernel of the pivot functional has a rank-one basis $H_1,\ldots,H_s$. Take every free coordinate unit outside the ordinary submatrix except the pivot, together with the following matrices for ordinary pairs $l,j$. With $c_h$ the coefficient of $M_{lj}$ in $B_h$, take

$$
\left(e_l+\sum_{c_h\ne0}c_h e_h\right)
\left(e_j+\sum_{c_h\ne0}e_h\right)^t.
$$

These satisfy the equations and eliminate ordinary entries independently, after which slack diagonals vanish. The remaining free units suffice. Hence $D,H_1,\ldots,H_s$ form a basis of $W$. In the binary construction each displayed factor is binary.

## Parallel seven-point extensions

Fix an integer $t\ge1$. For each $H_i=a_i b_i^t$ attach $t$ private groups of three fresh row and three fresh column coordinates each. In each group adjoin the seven matrices

$$
L_y=(a_i+y)(b_i+y)^t,\qquad y\in\{0,1\}^3\setminus\{0\},
$$

where the two occurrences of $y$ use corresponding private coordinates. Write $W(t)$ for the enlarged span. Modulo the old space the seven columns have coordinates equivalent to the three bits $y_j$ and the three products $y_j y_l$ for $j<l$. These six coordinates are independent by evaluation on singletons and pairs. Different groups have separate new coordinates. The unique relation in projection is given by

$$
\sum_{y\ne0}(-1)^{|y|+1}L_y=H_i,
$$

by summing terms of degree at most two. All coefficients are units. Any six are independent in projection. The enlarged dimension is $d=s+1+6st$. For slices take the old basis and the six singleton and pair columns per group.

The enlarged projective rank-one scheme is the disjoint union of the old scheme and seven isolated reduced points per group. Indeed in a rank-one matrix $xy^t$ write $p,q$ for the private parts of the factors in a given group. For some vector $z$ its mixed blocks equal $a_i z^t$ and $z b_i^t$, and the diagonal of its private square equals $z$. Private blocks between different groups vanish. If $z_j$ is invertible, so are $p_j,q_j$ in local generators. The mixed blocks give $x_{\rm old}=p_j a_i$ and $y_{\rm old}=q_j b_i$. All other groups vanish by the cross blocks. Dividing the factors by $p_j,q_j$ gives identical private vectors with entries $z_l/z_j$, each idempotent by the diagonal equations. Thus this open consists precisely of reduced binary choices with bit $j$ equal to one. On complementary geometric points all mixed blocks vanish. A nonzero private factor would force the opposite old factor to vanish, and a surviving private square would be symmetric rank one with zero diagonal, impossible over a field. Thus both old factors are nonzero. Near these points choose unit entries of both old factors. The mixed equations express each $p_j,q_j$ as multiples of $z_j=p_j q_j$, forcing $z_j=0$ in the local ring because it lies in the maximal ideal. This removes even infinitesimal private directions. The remaining matrix lies in $W$ by the projection relations.

Select all seven points in one distinguished group per $i$ and any fixed six in each other group. These choices specify an open and closed condition on unordered bases since the points are isolated and reduced. Eliminating private projections leaves exactly the $H_i$ and one further old line. The basis condition on this last line is that its pivot be nonzero. This proves the scheme isomorphism. To guarantee a shortest decomposition even for empty $Z$, first replace $Z$ by $Z\sqcup\operatorname{Spec}k$. Use an idempotent selector $e$, require $(1-e)x_j=0$ on original variables and $e f_j(x)=0$ on each original equation. The zero branch is a known isolated point.

## Recovering a sector from the entire space

Let $Y_t$ denote the full unordered decomposition scheme of length $d$. For $I\subseteq[s]$ write $X_I$ for the space of unordered collections of $s+1-|I|$ old rank-one lines completing the fixed $H_i$ for $i\in I$ to a basis of $W$. Thus $X_{[s]}$ is the pivot chart, denoted $Z_*$ including the extra point when used.

Each private group must supply six or seven points to span its projected coordinates. For fixed $i$ at most one group supplies seven, since two would both span $H_i$. The set of indices with such a group is $I$. Eliminating private projections leaves precisely the condition defining $X_I$. This elimination uses constant invertible operations on the chosen columns and so works scheme-theoretically. The choices are open and closed. For each $i$ in $I$ there are $t7^{t-1}$ patterns and for the others $7^t$. Hence for any additive invariant $F$ of disjoint unions, including the three counts above and the class of the reduction in the Grothendieck ring,

$$
F(Y_t)=\sum_{I\subseteq[s]} t^{|I|}7^{st-|I|}F(X_I).
$$

For numerical counts divide by $7^{st}$ and interpolate at $t=1,\dots,s+1$. The leading coefficient is $7^{-s}F(Z_*)$. In the Grothendieck ring the displayed integral identity requires no division. All constructions are polynomial in circuit size. The numerical outputs have polynomial bit length. Over finite fields this follows by counting possible lists. For complex components use the ordered determinant open in a product of projective spaces. On each of exponentially many standard product charts of polynomial description length, polynomially many quadratic equations cut out the ordered configurations before deleting determinant zero. Successive hypersurface intersections by Bézout at most double the sum of irreducible component degrees each time, retaining components already contained. Opening cannot increase their count, and the finite surjection onto unordered configurations cannot increase it either.

Now use the Boolean equations $x_i^2=x_i$ and a formula evaluated by multiplication and $1-x$, requiring output one. With the extra point this is a disjoint union of $1+\#\mathrm{SAT}$ reduced rational points over every field, by splitting each idempotent. All three counts recover this integer. Membership over a fixed finite field follows by guessing the lexicographically sorted nonzero rank-one tensors and testing ranks and sum. One may return zero for inputs failing the supplied decomposition and flattening checks.

## Stable bundles and square-zero classes

Two consequences concern individual open and closed loci.

* For any nonempty finite complex scheme, the same scheme occurs as an open and closed locus of shortest decompositions and, by [Ganz, Theorem 1.1](https://hexagonmath.org/2612.01901v1), as an open and closed locus of slope-stable bundles on a smooth simply connected complete intersection surface with ample cotangent bundle, Picard group generated by the polarization and arbitrarily negative expected dimension. This matches the full local rings. More generally take an affine open cover of any complex projective scheme and realize the finite disjoint union of its charts inside one decomposition space. Every pointed local deformation functor on the corresponding bundle locus is thereby reproduced, without claiming a global embedding of a positive-dimensional projective component into an affine scheme.
* Over any characteristic-zero field, take the two abelian varieties of [Ganz, Theorems 1.1 and 1.2(a)](https://hexagonmath.org/2612.01162v1). Stratify each by successive standard affine charts in a projective embedding, requiring all earlier coordinates zero. Their finite disjoint unions of affine strata are affine and have the original classes by scissors. Realize both unions together, with one extra point, by the preceding construction. Two open and closed loci of the **same** minimum decomposition scheme now have classes whose difference is nonzero, square-zero and outside the ideal of the affine line even after field extension. This concerns classes of loci and does not require multiplication by any affine-space factor.
