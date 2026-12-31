# Unambiguous comparison at bounded slice rank in odd characteristic

## 1. Statement

**Theorem 1.** Fix $s$. Over explicitly presented finite fields of **odd** characteristic, ordinary and special-linear three-tensor isomorphism belong to $\mathsf{UP}\cap\mathsf{coUP}$ on a polynomial-time test domain containing every source of geometric slice rank at most $s$, against arbitrary targets. Use rejection on failed source tests. One can prescribe the three determinants. The time is deterministic polynomial with complete finite-field polynomial factorization, hence deterministic polynomial at polynomially bounded characteristic. Field size need not be polynomial. No subspaces or decompositions are given. More generally the test applies to a fixed number of determinant product equations with polynomially bounded integer exponents and prescribed nonzero values.

The domain is the passing test of [Subspaces, Theorem 1](Subspaces.md). Here geometric slice rank means slice rank after extending the field to its algebraic closure. This is not a claim that the test computes the minimum slice rank. We prove decision, without a count or a rational witness. See also [bounded matrix ranks](Rectangles.md) for a different theorem valid in characteristic two as well.

The ingredients are an additive category encoding **all** the shear terms, a bounded-coordinate description up to component signs and a simultaneous test for those signs. The last step matters because the number of independent orthogonal factors need not be bounded. We use the companion [component argument](Signs.md) and the fixed-variable methods of [Determinants](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md). For related approaches see [Ivanyos and Qiao on algebras with involution](https://arxiv.org/abs/1708.03495) and [Ganz on trilinear comparison with prescribed quotient maps in characteristic two](https://hexagonmath.org/pdf/2612.01549v1#page=58).

## 2. Keeping the shears in the morphism space

Use trilinear forms and argument maps with the determinant convention of [Subspaces](Subspaces.md). Obtain spaces $A_i$ with $T(A_1,A_2,A_3)=0$ and corresponding spaces for the target. Choose splittings $V_i=A_i\oplus Q_i$ with each $Q_i$ of bounded dimension. Identify quotient coordinates at the two ends. The unknown quotient maps form a parameter
$$
                            h\in H=\prod_i\mathrm{GL}(Q_i).
$$
At parameter $h$ replace the target by its pullback under $\operatorname{diag}(I,h_i)$ in each slot. We now seek comparisons with identity on the quotient. In restoring determinants include $\det h_i$ and the known target/source basis determinant ratio in each slot. The algorithm uses $h$ as geometric coordinates, never as a list of rational candidates.

For objects $X,Y$ at fixed quotient coordinates, expand the trilinear form of $X$ on $x_i+u_i$ with $x_i\in A_i^X$, $u_i\in Q_i$ as
$$
            C_X(u)+\sum_i D^X_i(x_i)+\sum_{i<j}B^X_{ij}(x_i,x_j).
$$
In each term all missing slots are occupied by the corresponding $u$'s. Subscripts in reverse order mean transposition. All identities below are multilinear identities with this convention. In particular $D_i^X(b_i)$ abbreviates insertion of $b_i u_i$ and $B_{ij}^X(x_i,e_j)$ inserts $e_j u_j$.

A morphism $f:X\to Y$ consists of a scalar $\lambda$ and two families of block matrices
$$
       f_i^+=\begin{pmatrix}P_i&b_i\\0&\lambda I\end{pmatrix},
       \qquad
       f_i^-=\begin{pmatrix}R_i&e_i\\0&\lambda I\end{pmatrix},
$$
going forward and backward respectively, with the scalar separately recorded even when there are zero-dimensional blocks. Require the following linear equations for all arguments.
$$
\begin{aligned}
 B^Y_{ij}(P_i x,y)&=B^X_{ij}(x,R_j y) &&(i\ne j),\\
 D^Y_i(P_i x)&=\lambda D^X_i(x)+\sum_{j\ne i}B^X_{ij}(x,e_j),\\
 D^X_i(R_i y)&=\lambda D^Y_i(y)+\sum_{j\ne i}B^Y_{ij}(y,b_j),\\
 \ell(f):=\sum_i\big(D^Y_i(b_i)-D^X_i(e_i)\big)
      &=2\lambda(C_X-C_Y).
\end{aligned}                                                    \tag{1}
$$

Compose forward matrices in forward order, backward matrices in reverse order and multiply the scalars. Interchange the two families for the adjoint $f^*$. These make a linear category with identity and contravariant involution, with scalar augmentation $\epsilon(f)=\lambda$. To verify closure take $g:Y\to Z$ with scalar $\mu$ and tildes on its blocks. The composite shear blocks are
$$
                 \widetilde P_i b_i+\lambda\widetilde b_i,\qquad
                 R_i\widetilde e_i+\mu e_i .
$$
The first equation composes directly. For the second expand $D^Z_i(\widetilde P_iP_i x)$ by the second equation twice and move $P_i$ in the mixed term by the first. This gives exactly the composite backward shear. Interchanging the families gives the third equation. Finally
$$
                        \ell(gf)=\mu\ell(f)+\lambda\ell(g).
$$
The cross terms cancel in the sum because $\sum_{i\ne j}B^Y_{ij}(b_i,\widetilde e_j)=\sum_{i\ne j}B^Y_{ij}(\widetilde e_i,b_j)$. Thus the last equation composes too. The additive closure can be formed by block matrices of morphisms with transpose and entrywise adjoint.

An isomorphism is called unitary if its adjoint is its inverse. Unitary morphisms with $\epsilon=1$ correspond bijectively to the required comparisons at fixed quotient. In fact $R_i=P_i^{-1}$ and $e_i=-P_i^{-1}b_i$. The first three equations are precisely preservation of the two-large-argument terms and the one-large-argument terms, the latter also written in reverse. For the remaining term the second equation gives
$$
                  \sum_i D_i^X(e_i)
                      =-\sum_i D_i^Y(b_i)-2\sum_{i<j}B^Y_{ij}(b_i,b_j).
$$
To see the last summand, insert $e_i$ and use the first equation with $P_i e_i=-b_i$ and $P_j e_j=-b_j$. Hence $\ell(f)/2$ is exactly the change contributed by the shears to the all-quotient term of $Y$. This proves the assertion, including its converse. The backward family is then unique. In particular no unspecified multiplicities of representatives enter this encoding.

## 3. The parameter space of raw isomorphisms

Write $Y_h$ for the target after pullback. The strict endomorphism algebra $E=\operatorname{End}(X)$ with involution is fixed on the source. Endomorphism dimensions and semisimple dimensions on the target are independent of $h$, by changing quotient coordinates and transporting the shear blocks. All Hom spaces between $X$ and $Y_h$ are kernels of linear equations with polynomial parameter entries of bounded degree. Composition uses ordinary block matrix operations.

We detail why [Determinants, Sections 3–4](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md) apply to this category, even though a morphism has a backward part. Over a geometric field form the algebra of the direct sum of the two objects with idempotents $e,f$. Its four corners are the two endomorphism algebras and the two Hom spaces. Modulo the radical write $s_j,t_j$ for the ranks of $e,f$ in each simple matrix factor. The semisimple dimensions of the endomorphism algebras are $\sum s_j^2,\sum t_j^2$ by the corner radical identity. The rank of composition against the reverse Hom modulo the source radical is $\sum s_j t_j$, by rectangular matrix units. Equality of the three numbers is equivalent to equality of ranks factorwise, which gives inverse maps in the two corners modulo the radical. Lifts are mutually invertible after correcting the products by units in the corners, so the two objects are isomorphic. Conversely an isomorphism forces these equalities and equality of all four Hom dimensions.

Use the rank, radical and polynomial kernel constructions of the cited proof. The same geometric rank tests give the raw isomorphism locus with an affine auxiliary presentation in a fixed number of variables. They also give polynomial spanning families for the Hom spaces. There is a faithful linear representation on each object's direct sum of its three forward spaces, the duals of its three backward spaces and a scalar line. A morphism acts by its forward matrices, the transposes of its backward matrices and its augmentation. On a pair of isomorphic objects a morphism is an isomorphism precisely if this representation is invertible. Indeed compose with a known abstract inverse-direction isomorphism and apply Cayley–Hamilton to the resulting endomorphism in the faithful unital representation.

Consequently the section construction of [Determinants, Lemma 3](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md) gives a polynomial family of raw isomorphisms on an open set with a fixed number of auxiliary parameters $z$ meeting every geometric fiber of the raw locus. To spell out the sampling step in this setting, at a sample over a finite reduced coefficient algebra use the two-object algebra over that coefficient algebra, regarded by restriction of scalars as a finite algebra over the base field. Over the algebraic closure it is a product over the sample points. Thus the two idempotents are equivalent in every geometric matrix factor. The greedy corner construction there yields an isomorphism over the coefficient algebra, using only linear equations over the base. Express it in the spanning families by the same linear algebra. All degree and proper-cut bounds use just the fixed number of parameters and the polynomial dimension of the representation. Invert the determinant of this representation, and normalize the section by dividing by its nonzero augmentation. Denote it by $s=s(h,z)$, with $\epsilon(s)=1$. Rational functions in this proof always have their denominators inverted on the stated loci.

Over the algebraic closure a raw isomorphism of augmentation one always gives a unitary isomorphism. The unit $A=s^*s\in E$ is self-adjoint. An inverse square root of $A$ exists as a polynomial in $A$ over the algebraic closure, by choosing the roots on the distinct residue fields of the monogenic algebra and lifting through its nilpotent radical. The derivative of squaring at each chosen root is invertible. Use value one at the augmentation. Right multiplication of $s$ by this polynomial gives the assertion. This step concerns geometric existence only.

Let $X_{\rm iso}$ be the geometric transporter of the original tensors respecting the subspaces and the determinant prescriptions, including $h$. It is empty or a coset of an algebraic group since quotient maps are induced and all determinant restrictions are characters. We use reduced geometric groups. Its strict kernel means the kernel of the projection of its source group onto $H$. On a prescribed quotient the unitary description just proved identifies strict automorphisms with the units of $E$ satisfying $u^*u=1$, $\epsilon(u)=1$ and the homogeneous determinant conditions. We next keep the determinant information at the section and reduce the remaining component ambiguity to signs.


## 4. Reducing the strict group

Write $J=\operatorname{rad}E$. It is stable under the involution. The augmentation gives a distinguished one-dimensional factor of $E/J$ with trivial involution. We always fix its unit to one. Over $\bar k$ write the other factors as $M_{n_j}$, with $*$ permuting their indices by an involution $\tau$. On a fixed factor the involution is adjoint to either a nonsingular symmetric form or a nonsingular alternating form. Indeed after transpose the automorphism is inner, and squaring the involution implies the form matrix is equal to its transpose up to a sign. Interchanged factors have mutually inverse anti-isomorphisms. Frobenius permutes the factors compatibly with these types.

The strict unitary group before determinant restrictions maps onto the corresponding group modulo $J$ with connected kernel. To lift a unitary residue choose any lift $v$ and correct on the right by $(v^*v)^{-1/2}$ with residue one, using successive lifting in the algebra generated by $v^*v$. The kernel is parametrized by the skew subspace of $J$ by the Cayley transform $x\mapsto(1-x)(1+x)^{-1}$ with inverse of the same form. These are regular maps since $J$ is nilpotent and two is invertible. The lift can be regular as a map of varieties by starting with a linear splitting and performing the nilpotent corrections. The residue group consists of a general linear group per exchanged pair, a symplectic group per alternating factor and an orthogonal group per symmetric factor. Over an algebraically closed field the first two and the determinant-one parts of the last are connected. We use the usual structure results as in [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2022.pdf).

Every unitary comparison above $(h,z)$ has the form $s u$ with $u$ a unit of $E$ satisfying
$$
                      u^* A u=1,\qquad \epsilon(u)=1 .
$$
Write $t_j=\det(u_j)$ in a geometric residue block. The possible determinant data, **before** imposing the requested characters, are as follows.

* For an exchanged pair $j,\tau j$ the product $t_j t_{\tau j}$ is $\det(A_j)^{-1}$. Either coordinate is free.
* At an alternating factor choose a form matrix $S$ for $*$. The value is forced to be $\operatorname{Pf}(S)/\operatorname{Pf}(SA_j)$, by the Pfaffian transformation rule. Indeed $SA_j$ is nonsingular alternating. This ratio is independent of the scalar of $S$ and of the chosen basis.
* At a symmetric factor $j$ in an index set $I$ one has $t_j^2=\det(A_j)^{-1}$ and both choices occur.

These assertions follow from the geometric existence of one solution and right multiplication by the strict unitary group. Fibers at fixed block determinants are connected by the group description. Under Frobenius all data transform by coefficient twist and the same permutation of indices, since changes of matrix coordinates are inner.

For each of the stated determinant characters write its value on $su$, including the quotient map and basis changes, as
$$
                         a_i(h,z)\prod_j t_j^{m_{ij}} .
$$
Here $a_i$ includes the value on the section, and $m_{ij}$ is the corresponding weighted sum of composition multiplicities of the forward vertex modules. This follows by taking a composition series for the action of $E$ on each forward space. Multiplicities are constant along Frobenius orbits. At exchanged pairs the remaining exponents after using the product formula are $m_{ij}-m_{i,\tau j}$. For pairs exchanged within a Frobenius orbit these differences are zero. The product contributions of the eliminated coordinates then depend only on the unordered pairs, as $\det A_j=\det A_{\tau j}$. For all other pairs choose representatives consistently along Frobenius orbits. The formulas are thus defined over $k$ after forming the indicated products.

Write the matrix of differences, on chosen representatives of pairs from distinct orbits, as $B U$ with $B$ an integer basis of its column lattice. The construction and polynomial bounds are as in [Determinants, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md). The number $r$ of columns of $B$ is bounded by the fixed number of prescriptions. The columns of $U$ generate $\mathbb Z^r$ and are constant along Frobenius orbits. Record $\lambda\in\mathbb G_m^r$ given by the $U$-monomials in the free coordinates. This is a split projection of geometric tori with connected kernel. It is rational over $k$ because the exponent rows are Frobenius invariant. For $r=0$ omit these variables.

On the symmetric factors let $V=\mathbb F_2^I$ be the sign group, with addition corresponding to multiplication of signs. Let $W_0\le V^*$ be the row span of $(m_{ij}\bmod2)_{j\in I}$ over all prescriptions. Its dimension is bounded and each row is fixed by Frobenius. For a binary row $w$ write $t^w=\prod_{j:w_j=1}t_j$. Record this quantity for a basis of $W_0$. Any needed product in their binary span is obtained by multiplying basis values and correcting even exponents by known squares $\det(A_j)^{-1}$. We now have enough coordinates to impose every prescribed value by Laurent equations. We may also retain **any bounded-dimensional Frobenius-stable extension** $W$ of $W_0$ in $V^*$ with a basis defined over a bounded extension under the permutation action. The next section makes this precise.

## 5. Fixed-coordinate sign models

For such a $W$ use variables $\theta_w$ for **all** $w\in W$, a constant number. Write $D_J=\prod_{j\in J}\det(A_j)^{-1}$ for a subset of symmetric indices in this paragraph. Impose
$$
          \theta_0=1,\qquad
          \theta_w\theta_v=\theta_{w+v}D_{\operatorname{supp}w\cap
                      \operatorname{supp}v}\quad(w,v\in W).
$$
These are exactly the possible products $t^w$. Indeed any one choice of the geometric square roots gives a solution. Ratios to it are characters of $W$ into $\{\pm1\}$, every one of which extends to the whole dual sign space by linear algebra. Impose the determinant equations from Section 4. Call the resulting system on $(h,z,\lambda,\theta)$, with the raw-locus and section conditions, $Y_W$. Keep the affine presentation variables as part of $z$, independent of the section if necessary. Negative powers and rational denominators can be handled by a single inverse for their product. Include the equations for $Y_{W_0}$ verbatim so there is a forgetful morphism to it.

To work over $k$, Frobenius permutes the $\theta_w$ coordinates. For each cycle of length $l$ write its $l$ entries using the conjugate rows of a basis of $\mathbb F_{q^l}$ over $k$ applied to $l$ new variables. This is an invertible geometric coordinate change by separability, with ordinary Frobenius on the new variables. Take the equations together with their conjugates and equate coefficients in a field basis. This works on geometric points too, since the entire orbit of equations is present and the matrix of conjugate basis rows is invertible. Here $l$ and the common period of these permutations are bounded.

All the required data are computable with polynomially many field operations and complete finite-field polynomial factorizations. We give some details about sizes.

1. Compute $J$ and split the center of $E/J$ into finite fields by the procedures in [Determinants, Section 3](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md) and [Centroid fields, Section 2](../FrobeniusActionsAndTensorComparison/Centroid.md). For each simple factor over its center use the matrix units of [Projective generators, Section 2](../UnambiguousTensorComparisonBySliceAlgebras/Slices.md). The geometric factors correspond to the embeddings of each center. Determine the induced involution directly on the factors and embeddings. A form matrix at a fixed factor is found by the linear adjoint equations. Composition multiplicities are read from the ranks on the radical grades, exactly as in the determinant construction.
2. No common splitting field for all centers is required. Quantities for a single factor orbit are computed over its own center and transported by conjugation. A product indexed by a set invariant under the $l$th power of Frobenius can be computed one factor orbit at a time in the compositum of that center with the field of degree $l$. Its coefficients, after using conjugate numerators and denominators separately, lie in the latter field. Thus the product can be accumulated there. In particular this works for intersection products of sign supports using the bounded common period. Use compatible field embeddings for factors related by $*$, choosing one center model for each degree. Equivalently, embed into a common field for one such pair and the bounded period at a time.
3. Determinants, Pfaffians and products involve polynomial orders, polynomial powers and only constantly many scalar variables. Pfaffians can for example be computed by alternating elimination over the rational function field, clearing and canceling intermediate fractions. After a nonsingular pivot block the remaining entries are ratios of bordered Pfaffians to the pivot Pfaffian by alternating block elimination, so reduced degrees are polynomial. Alternatively interpolate over a polynomial-degree extension on a grid exceeding the degree bound in each variable, after clearing denominators. Such a grid is polynomial in size and if an extension is needed the smallest adequate field has polynomial cardinality. Products contributing to the prescribed values have polynomial total degree after clearing denominators.
4. Factor lists are uniquely verified by monicity, irreducibility, sorted order and the product identity with multiplicities. Make all basis and root choices by fixed rules on verified data. This gives a single completed transcript. At polynomial characteristic one can factor deterministically as detailed in [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md).

## 6. Why the models give the correct component orbits

Let $\widehat X$ be the open part of $X_{\rm iso}$ times the affine space of auxiliary parameters on which the affine presentation is valid and $s$ is invertible. Redundant inverse variables are determined. It has the same geometric connected components as $X_{\rm iso}$, equivariantly, since every component of the latter is irreducible and every geometric fiber meets the open set. Mapping $g$ to the recorded coordinates of $u=s^{-1}g$ gives surjections
$$
                           \widehat X\longrightarrow Y_W .
$$
Here $g$ in the section formula denotes the unitary morphism in the quotient coordinates. The fibers are orbits of a fixed subgroup $L_W$ of the strict source automorphisms. In the unitary group of augmentation one require the $U$-monomials to be one and the sign vector to lie in $W^\perp$. This already implies all homogeneous determinant conditions. By Section 4 its component group is exactly $W^\perp$. Its identity component $L_*$ is independent of $W$ and equals the identity component of the full strict kernel. For the last statement note that the map with exponent matrix $B$ has finite kernel, and the sign choices form a finite set. Hence on the connected component the $U$-monomials and all signs are trivial. Conversely their common kernel is connected by Section 4.

These surjections are open on geometric varieties. We give the local argument to exclude accidental gluing of components. Étale locally in the raw section parameters one can choose the correcting inverse square root of $A$ used in Section 3. At a geometric point choose a polynomial square root $v$ of $A^{-1}$ with just one root for each distinct eigenvalue, including value one at augmentation. The derivative of squaring on the algebra is $x\mapsto vx+xv$, invertible because the commuting left and right multiplication operators have no opposite eigenvalues. Indeed each is annihilated by the same polynomial with no opposite roots, and they triangularize simultaneously. Restricting to the self-adjoint subspace with augmentation fixed preserves invertibility of the derivative on its tangent space. The Jacobian criterion therefore gives the asserted local choice by base change of an étale neighborhood. This uses odd characteristic.

With this local unitary section in hand the map before determinant constraints is a product with the projection from the strict unitary group onto the recorded torus and signs, in translated coordinates. This projection has geometric regular sections. Use an integer right inverse to $U$, put the free determinants into diagonal matrices of the general linear factors and choose representatives of the finitely many sign classes by reflections. Lift through the radical as in Section 4. It is therefore a product projection with fiber $L_W$. The prescribed equations are imposed in the target of this projection, so the same description holds by base change after imposing them. Product projections are open, and openness descends from a surjective étale cover. In particular this proof does not require the power maps defined by $B$ to be separable.

It follows that the components of $Y_W$ correspond exactly to the orbits of $L_W$ on the components of $X_{\rm iso}$. Indeed the images of two components are equal if they are translates under the group and disjoint otherwise, since the fibers are orbits. Each resulting image is connected and open and its complement is a union of such open images. The correspondence is Frobenius-equivariant. It also respects the maps obtained by forgetting sign coordinates.

Now apply [the simultaneous sign lemma](Signs.md) with $V,W_0,L_*$ as above and exterior group $H$. The bound on $\dim H$ is constant by [Subspaces](Subspaces.md). The lemma decides whether $X_{\rm iso}$ has a fixed geometric component, using polynomially many of the fixed-coordinate systems just constructed. By [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) this is equivalent to a rational point of the actual transporter, as each stable component is a torsor under the connected reduced identity group of the source stabilizer satisfying the homogeneous prescriptions. The tensor comparison equations identify these points exactly with the required comparisons, with no auxiliary rational-point requirement. This proves Theorem 1.

## 7. A family with three large spaces

For instance in each slot take $A_i=k^n$ and $Q_i=k$. Use the form
$$
               u_1 x_2^t x_3+u_2 x_1^t x_3+u_3 x_1^t x_2
                  +\sum_i u_j u_k\,d_i(x_i)+c\,u_1u_2u_3 ,
$$
where $\{i,j,k\}=\{1,2,3\}$ in each summand, with arbitrary linear $d_i$ and constant $c$. Its slice rank is at most three by vanishing on the product of the $A_i$. Every mode has a contraction of rank at least $n$. For $n\ge2$ the form is concise, since a nonzero quotient component is detected on the other two large spaces, and a nonzero remaining vector is detected by pairing with a large argument and a quotient argument. The theorem allows arbitrary independent changes of bases and arbitrary targets. Neither this example nor the general theorem needs a choice of complements killing the mixed terms.

