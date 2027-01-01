# A single ordinary comparison in characteristic zero

**Theorem.** Fix a bound on one tensor dimension. Over a characteristic-zero field $k$, prescribed-determinant three-tensor comparison with all three determinants specified reduces to one ordinary three-tensor comparison over $k$ if the endomorphism algebra of the ordered source slices modulo its radical is a product of split matrix algebras over $k$. The bound is polynomial in field operations. No matrix units or splitting are supplied. In particular this applies when the quotient is just $k$, without any bound on the radical.

This argument addresses rational descent. It uses a truncated algebra of functions to retain a point over $k$. Deciding geometric nonemptiness alone would lose information.

## 1. Functions on the transporter

Use the bounded first site and the slice convention of [FiniteFields](FiniteFields.md). Write $X$ for the prescribed transporter from $T$ to $U$, and $G,H$ for the determinant-one stabilizers of $T,U$. Use reduced geometric varieties, retaining their $k$-structures. First test whether $X$ is geometrically empty using the small-site chart. This uses just the ordered slice representation, so no concision is required. A chart point lifts geometrically by the unit-group projection, and each transporter has a nonempty open parameter fiber. Emptiness is polynomial by fixed-variable ideal membership. Reject if empty.

For $x\in X$ write $R_x$ for its first matrix and $M_x=(Q_x,H_x)$ for its ordered pair of slice maps with $H_x=g_3^{-\mathsf T}$. These pairs compose in the same order as the transporters. Use **positive** determinant exponents on the two modules of this representation and prescribe the inverse third determinant on $H_x$. Put $E=\operatorname{End}(T_{\rm slices})$. This algebra is unchanged by any invertible remixing of the slices. Conjugation by $M_x$ identifies it with the target endomorphism algebra, preserving both composition multiplicities.

In [Sections, Section 4](Sections.md) choose coordinates of the determinant lattice for which every $b_{js}$ is nonnegative. In rank one orient the generator positively. In rank two take the sum of the two ambient coordinate forms on the lattice, divide by its content to make it primitive, and complete it to a dual basis by Bézout. Add a sufficiently large multiple of the first form to the second to make it nonnegative on every generating column. The first form is positive on every nonzero column and the entries needed are polynomially bounded by the two-dimensional bounds there. Use the same basis throughout. The characters $\rho_j$ thus extend to multiplicative polynomials on $E$, including singular elements.

Write $Y_X(R,t)$ for the polynomial pair in the seven auxiliary variables $t$ of [Sections](Sections.md), before imposing the nonzero tests. Whenever an isomorphism exists at $R$, it satisfies the intertwining equations identically in $t$, by density of the open rank test. Define $W_X$ to be the span of one, the entries of $R_x$, and all coefficients in $t$ of

$$
F_j(x,t)=\rho_j\big(M_x^{-1}Y_X(R_x,t)\big).
$$

The argument of $\rho_j$ belongs to $E$. These are regular functions on $X$. The polynomials have bounded polynomial degree in a fixed number of parameters.

**Lifting property.** Every $k$-point of the affine closure of these coordinate values gives an actual $k$-transporter. Indeed the projection to $R$ of $X$ is a coset of an algebraic group image, hence closed in GL. It is closed in affine matrix space as its determinant is prescribed and nonzero. Here the group-image fact follows since a constructible subgroup contains an open subset of its closure and its translates give the entire closure. Thus the proposed $R$ admits a geometric transporter. Choose $t_0$ over the infinite field $k$ with $Y_X(R,t_0)$ invertible. Write $Y$ for this pair.

On the invertible locus, the two determinant ratios of $Y$ to the prescribed pair are given by applying the lattice monomials to $F_j(x,t_0)$. Moreover, a positive power of each $F_j(x,t_0)$ is a Laurent monomial of those ratios, because the lattice columns are linearly independent over the rationals. These equations hold on the closure there, by clearing denominators and using positive and negative powers of the nonzero ratios only in the latter identities. Thus all proposed values $f_j$ at $t_0$ are nonzero and satisfy the determinant equations. Since the semisimple quotient is split, $\rho:E^\times(k)\to(k^\times)^l$ is surjective. The integral right inverse on torus coordinates, diagonal matrices and lifting units modulo the radical prove this directly. Take $e$ with $\rho_j(e)=f_j^{-1}$. Then $Y e$ has both prescribed determinants and, together with $R$, gives the claimed transporter. This is an existence argument and requires no choice of matrix units in the reduction.

## 2. Compatible function spaces on the two sides

On $H\times X$ consider every function $f(hx)$ for $f\in W_X$. Take its coefficient span in the second argument, meaning all contractions in the first factor of the tensor product of the two coordinate rings. Call the sum of these spans $V_X$. On $X\times G$ use $f(xg)$ in exactly the same way to define $V_G$ in the second argument. Then $W_X\subseteq V_X$ by evaluation at the identity. Both spaces contain one. If $x_0\in X(k)$, pullback by $g\mapsto x_0g$ identifies $V_X$ and $V_G$, since $h\mapsto hx_0$ identifies the first arguments. This holds without knowing $x_0$.

Here are details ensuring the function spaces can be constructed within the bound. Use the small-site charts of [FiniteFields](FiniteFields.md) separately for $X,G,H$, with their corresponding endomorphism algebras and the positive pair convention. On a chart write $M_x=Y_x e_x$ with $Y_x$ its chosen invertible pair and $z_x=\rho(e_x)$. Only $R_x$, the auxiliary parameters and $z_x$ are chart coordinates. For any composable pair $h,x$ with product in $X$ the formula is

$$
F_j(hx,t)=(z_{x,j}z_{h,j})^{-1}
 \rho_j\big(Y_x^{-1}Y_h^{-1}Y_X(R_hR_x,t)\big).
$$

Indeed move $e_h^{-1}$ through $Y_x$ by conjugation. The conjugation preserves both multiplicities and hence the chosen characters. The same formula applies with first argument in $X$ and second in $G$. Each chart point has a geometric lift, and every geometric transporter is covered. Consequently evaluating functions that descend to these charts is injective as a test for equality on the original varieties. The coefficient spaces in the formula descend as well. For example, after extension to $\bar k$, evaluations at geometric points span the dual on each finite-dimensional space of regular functions on a reduced variety. The two-variable formula therefore gives exactly the pullbacks of the required coefficient spaces.

To compute the polynomial $\rho_j$ on a matrix family with a bounded number of variables, first project linearly onto the appropriate endomorphism algebra off the locus of interest. Clear scalar denominators and later restore them by homogeneity. For clarity, the following procedure avoids splitting the simple factors.

* In characteristic zero the radical is the kernel of the trace pairing of the left regular representation. On geometric simple factors the pairing is a positive integral multiple of the matrix trace pairing by a composition series of the regular module, so it is nondegenerate there.
* Group the geometric simple factors by their multiplicity pairs using the idempotent refinement of [Sections, Section 4](Sections.md). The sum in $C$ for each pair is central modulo the radical because it includes every diagonal coordinate of each selected factor.
* Filter the two modules by radical powers. On each graded layer take the image of this sum, and multiply the determinants of the given element on these images over all layers of one module having positive multiplicity $a$ for the pair. The result is the $a$-th power of the product of the selected simple determinants. Recover that product by doing the calculation first on $1+sD$ for the polynomial algebra element $D$. The root with constant term one is unique by recursion on coefficients, dividing by $a$. Retain terms through the total simple matrix size of the selected factors, which equals the dimension on the selected layers divided by $a$. The top coefficient is the desired product for $D$, including when it is zero.
* Multiply these products with exponents $b_{js}$, constant within each group. Degrees are polynomial. Inverses on the charts are expressed using inverse determinant variables.

This gives polynomial representatives in fixed numbers of variables for all functions used above. For a product of charts reduce the monomials in each argument separately modulo equality on geometric points, then take ordinary matrix coefficient spans. The needed linear test is explained below.

## 3. Finite truncation and ordinary TI

The closure of the $W_X$ coordinate image is defined set-theoretically by equations of degree at most a computable polynomial $D$. Indeed its chart uses a fixed number of variables, polynomially many equations of polynomial degrees and polynomial coordinate functions. The sum of degrees of the chart components is polynomial by the Bézout argument of [Components](Components.md). For a component of dimension $r$ and degree $\delta$, a polynomial map of degree at most $e\ge1$ has image closure of degree at most $\delta e^r$. To see this, slice the image by general affine hyperplanes to a finite set in the actual image, pull back the equations, and cut the remaining generic fibers to nonempty finite sets by general source hyperplanes. Apply Bézout. Sum over components and use the separating projection argument of [Components](Components.md) in the output space. The degree bound is independent of the number of output coordinates.

For $Z=X,G$ form the graded vector space

$$
\bigoplus_{i=0}^{D} s^i V_Z^i,\qquad V_Z^0=k,
$$

where $V_Z^i$ is the span of products of $i$ members, with multiplication truncated above degree $D$. Mark the vector $s\cdot1$ and the linear operator acting by $i$ on degree $i$. These are one bilinear map, one vector and one endomorphism. Bases are built by successive multiplication and linear dependence on the chart. All products have polynomial degrees in fixed numbers of variables. Thus the dimension and construction cost are polynomial.

A $k$-transporter gives an isomorphism of the marked systems by Section 2. Conversely a marked isomorphism from the $X$ system to the $G$ system preserves degrees since the characteristic is zero. Evaluate its degree-one map at the identity of $G$, forgetting $s$. This gives a linear functional on $V_X$ taking one to one. Its values on the $W_X$ coordinates satisfy all equations of degree at most $D$ on their image. Indeed homogenize each equation with the marked degree-one copy of one, apply the isomorphism to its zero product relation, then evaluate at the identity in that degree. The functional therefore gives a $k$-point of the closure. Section 1 lifts it to a $k$-transporter.

Reject unequal dimensions. Otherwise this constant-size system of tensors of order at most three reduces to one ordinary TI instance by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1, reformulating Futorny, Grochow and Sergeichuk](https://arxiv.org/pdf/2306.03135).

## 4. Linear tests on reduced chart functions

Here the charts are equidimensional. Over $\bar k$ each lifted chart is a nonempty open subset over every component of a group translate times an affine space. It is also the chart times the same connected irreducible fiber by [Sections, Section 4](Sections.md). This proves equidimensionality, including when the original equations have nilpotents.

To test linear relations among polynomial functions on such a chart, cut by as many generic affine hyperplanes as its dimension. Use independent indeterminate coefficients, still a fixed number, over a rational function field. The dimension is the largest number of such cuts with nonempty geometric intersection, testable by fixed-variable ideal membership. A generic complementary section is finite and meets every component. A polynomial over $k$ vanishes on this section geometrically exactly when it vanishes on the chart. Indeed a proper closed subset of a component has smaller dimension and is avoided by that generic cut. This argument tests each linear combination with coefficients in $k$.

Compute the finite quotient algebra over the rational function field by linear algebra and the membership bound in [Components](Components.md). Explicitly its geometric support has polynomially many points by Bézout. For each coordinate the product of the linear factors for its distinct values has polynomial degree, and a polynomially bounded power belongs to the ideal by the same extra-variable argument. Thus bounded-degree monomials span by reduction in each coordinate, also over the rational function field by scalar extension. This gives a polynomial basis search bound without first finding the points. The radical of the trace pairing in characteristic zero is precisely the nilradical. Test pairing with the basis, clear denominators and compare coefficients of the generic hyperplane parameters. This is a linear test over $k$. All matrices have polynomial dimensions, and rational function linear algebra uses polynomial-degree minors in a fixed number of variables. This finishes the field-operation bound.
