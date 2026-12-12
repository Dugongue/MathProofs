# Quadratic slice determinants of division tensors in characteristic two

Fix $k=\mathbb F_q$ of characteristic two. Use the notation and the comparison convention $hA(x)g^{-1}=A'(fx)$ of [Quadratic factors of slice determinants](Next.md).

**Theorem.** Suppose all three dimensions are $d$, and $A(x)y\ne0$ for all nonzero rational vectors $x,y$. If the formal polynomial $\det A(x)$ has an absolutely irreducible factor of degree at most two, the entire set of simultaneous determinant triples reduces deterministically in polynomial time to ordinary TI over $k$.

Together with [Next, Section 6](Next.md) this gives the division tensor theorem in every characteristic. The hypothesis on an absolute factor is retained. The argument also explains which matrix factors are possible for the adjoint algebra of an anisotropic system of quadratics at the dimension bound.

## 1. An anisotropic tuple and its Pfaffian

The determinant has no nonzero rational zero. By the elementary counting argument of Next it is irreducible over $k$, and after normalization its absolute factors form one Frobenius orbit without repetitions. For linear factors take a single factor and its conjugates. The component linear functionals have zero joint kernel by anisotropy, and there are at most $d$ of them, so they are a basis. The common adjoint algebra of the squares of these functionals as bilinear forms is diagonal in the dual basis, hence basic. This case follows from Next.

Suppose therefore that $d=2r$ and the factors are conjugate quadratics. Normalize one factor $Q$ at a fixed nonzero rational point. Its field $E$ has degree $r$ over $k$. In a basis of $E/k$ write its component forms as $Q_1,\ldots,Q_r$ on $X=k^{2r}$. They have no common nonzero rational zero. Write $B_i$ for their polar forms and $B(t)=\sum_i t_i B_i$.

**Lemma.** The polynomial $\Phi(t)=\operatorname{Pf} B(t)$ has nonzero coefficient of $\prod_i t_i$. In particular $B(t)$ is generically invertible and $\Phi$ has no repeated nonconstant factor even geometrically.

Indeed the sum over $X$ of $\prod_i(1-Q_i(x)^{q-1})$ is one in $k$. A monomial can contribute only when every exponent is a positive multiple of $q-1$, by the power sums of $k$. The maximum degree is $2r(q-1)$. Thus the coefficient of $\prod_j x_j^{q-1}$ in $P^{q-1}$ is nonzero, with $P=\prod_i Q_i$. In the factorization
$$
 P^{q-1}=P\cdot P^2\cdots P^{q/2}
$$
the term taken from $P$ must have every exponent odd, hence every exponent one by its degree $2r$. Thus $\prod_j x_j$ has nonzero coefficient in $P$. Choosing the terms of this monomial pairs the variables and assigns the $r$ pairs bijectively to the $r$ forms. The coefficient for each pair is the corresponding polar entry. This gives exactly the stated Pfaffian coefficient since signs agree in characteristic two. A nonconstant homogeneous square factor would put $\Phi$ in the ideal $(t_1^2,\ldots,t_r^2)$ over the algebraic closure, which is impossible. $\square$

## 2. The joint adjoint algebra

Compute the common adjoint algebra $R$ on $X$ for the $B_i$ as in Next. The adjoint is unique since the joint radical is zero. After any scalar extension the algebra and involution are obtained by base change of the linear equations. We prove the following over the algebraic closure.

* All matrix factors of $R/\operatorname{rad}R$ have size at most two.
* Each size-two factor splits off in $R$ itself as an isolated direct factor $M_2$. It is fixed by the involution, which is adjunction for a nondegenerate alternating form on the two-dimensional column module.
* On its part of $X$ one has coordinates $K^2\otimes U$, writing $K$ for the algebraically closed field. The $B_i$ restrict to $H\otimes C_i$ for a fixed alternating matrix $H$ on $K^2$ and symmetric matrices $C_i$ on $U$. At least one $C_i$ is nonalternating.

Choose $t_0$ giving a nondegenerate $B(t_0)$ and form
$$
 L(t)=B(t_0)^{-1}B(t).
$$
This matrix commutes with $R$ by the adjoint equations, $L(t_0)=I$, and
$$
 \det L(t)=\Phi(t)^2/\Phi(t_0)^2.
$$
Thus no nonconstant irreducible factor occurs with multiplicity greater than two. On any fixed nonzero invariant subspace or subquotient for all $L(t)$, the determinant is a nonzero homogeneous polynomial of positive degree since the induced operator at $t_0$ is identity.

Use lifted orthogonal primitive idempotents in $R$ corresponding to the diagonal units of the semisimple quotient. Within a matrix factor of size $a$, their $a$ images in $X$ are equivalent for $L(t)$ by the lifted matrix units. For example take a semisimple section over the field, available by separability as in [the split transport argument, Section 2.1](../TensorDeterminantsBeyondTriangularLabels/Torus.md). Each image is nonzero by faithfulness. The same determinant polynomial thus occurs $a$ times, giving $a\le2$.

For $a=2$ write $W_1,W_2$ for the two images. Their common determinant polynomial is squarefree and coprime to the determinant on the remaining summands. A nonzero block of $R$ between either $W_i$ and one of those remaining summands would intertwine the $L(t)$ and give a common nonconstant factor by taking its image, also isomorphic to a quotient of its domain. Thus all such blocks are zero. On $W_i$ a nonzero radical corner would contain a nonzero square-zero element by taking a last nonzero power. Its image lies inside its kernel and is isomorphic for $L(t)$ to the quotient by that kernel. This contradicts squarefreeness on $W_i$. Between $W_1,W_2$ the radical blocks are zero as well by multiplication by the opposite matrix unit. This proves isolation.

The involution must fix this simple factor. Otherwise the pairing $B(t_0)$ would perfectly pair its part of $X$ with the part of a different factor. Indeed the central idempotent moves to its adjoint under this pairing, and their ranges then pair nondegenerately. Since $L(t)$ is self-adjoint for $B(t_0)$, the two parts would have identical determinant polynomials, contradicting coprimality.

The involution is therefore adjunction for a symmetric invertible $2$-by-$2$ matrix $H$ by the matrix-unit description in Next. All $B_i$ restrict on $K^2\otimes U$ to $H\otimes C_i$ by moving the matrix units between slots. Equivalently, on any two fixed multiplicity vectors the resulting form on $K^2$ has the same adjoint equations as $H$ and hence is its scalar multiple. The $C_i$ are symmetric. Their generic combination $C(t)$ is nonsingular, and the determinant on $W_1$ is $\det C(t)/\det C(t_0)$. If all $C_i$ were alternating this determinant would be a square of positive degree. Thus some $C_i$ is nonalternating. Since every $H\otimes C_i$ is alternating, $H$ must be alternating. This proves all three assertions.

The statements on isolated size-two factors descend over splitting fields by the linear block and adjoint equations. In particular, after splitting an individual center we can use matrix units, compute $H$ and take the same multiplicity coordinates without having to find $t_0$. It was used only in the proof.

## 3. A normalized cover from the scalar parameters

We explain how to supplement [Next, Sections 2–5](Next.md). Use one absolute quadratic factor and all its conjugates. Apply the deterministic lists there since all absolute factors have degree two. Allow all candidate matches with the same coefficient field and relative Frobenius shifts. For the matched forms impose the **quadratic** equality
$$
 Q'(f x)=t Q(x),\qquad t\in E^\times
$$
on the original comparison. This implies the polar equality used in Next. All genuine comparisons matching the chosen factors satisfy this stronger test. It is expressible by ordinary TI: the quadratic is a vector in $S^2X^*\otimes E$, with $E$ here the moving regular module for its multiplier. Include the dual by evaluation, the symmetric square by the surjective symmetric multiplication of two copies of the dual, and the vector as a map from the dual of the moving module. Include the field and the multiplier coset tests of Next by the same diagram encoding.

Use $C=k1$ in the scalar reduction of Next. There is no assumption at this point that $R$ is basic. Prescribe the small-prime projections of $t$ as there. For one feasible terminal choice, use the independent-arrow relaxation of [Next, Section 4](Next.md) with all polar conjugates. The source centralizer is the graph of $R_E$ on the label and its dual. Use the [split transport theorem](../TensorDeterminantsBeyondTriangularLabels/Torus.md). Projecting onto the label gives an explicit $P_0$ and a split representation $\rho$ with feasible relaxed parameters a coset $\tau H_0$. The maps at a parameter $z$ are
$$
                      P_0\,\rho(z)R_E^\times.
$$
Here and below the subscript $E$ denotes scalar extension. The group $\rho(H_0)$ normalizes $R_E$. This use of split transport needs only the large-prime bound, which is chosen as in Next.

Use also the normalization in [split transport, Sections 2.1–2.2](../TensorDeterminantsBeyondTriangularLabels/Torus.md) on the final centralizer. It provides an invariant semisimple section and removes the inner action on it by right corrections. The resulting $\rho(H_0)$ centralizes that section. When extending the restricted characters to the ambient parameter group, use one extension per **distinct** restricted character on each joint weight space, grouping equal characters before extension. The resulting idempotents are the projections for the restricted representation and commute with the section. The constant change on the parameter coset is absorbed into $P_0$ by that normalization. Thus we may assume $\rho(z)$ centralizes the section and acts by a scalar on each $H_0$ weight space for every allowed $z$. No representative of the coset is needed.

Compute
$$
 \mathcal A=\sum_{h\in H_0}\rho(h)R_E,\qquad
 \mathcal U=P_0\rho(\tau)\mathcal A
$$
by the restricted-character and forced-ratio calculation of Next. With the grouped extensions just specified, $\rho(\tau)$ itself acts by one scalar per weight and belongs to $\mathcal A^\times$. We retain the displayed formula for clarity. In particular every genuine comparison in the chosen branch lies in $\mathcal U$. For one such comparison $f_*$,
$$
                        \mathcal U=f_*\mathcal A .
$$
Indeed the other right factors relating $f_*$ to $P_0\rho(\tau)$ are units of $\mathcal A$. Source self-comparisons in the associated stabilizer then belong to $\mathcal A^\times$.

## 4. Two projective candidates on each exceptional factor

Treat every geometric size-two factor separately. To work with one such factor take a splitting extension $K/E$ for its center. The degrees required are bounded by the dimension of $R_E$. Include every conjugate factor using the corresponding projections. These calculations can be done one center at a time. Neither simultaneous construction of a common splitting field nor enumeration of an extension field is required.

On its summand $V=K^2\otimes U$ in $X_K$, the factor is $M_2(K)\otimes I$. It is isolated by Section 2, so the section contains the entire factor. All restricted weight projections commute with it. Accordingly they act as $I\otimes p_\chi$ for complementary projections $p_\chi$ on $U$. Choose a basis of $U$ consisting of vectors in the individual weight spaces. For each basis vector $u$ consider the plane
$$
                   W=K^2\otimes K u .
$$
For at least one such $u$ the restriction of some polar conjugate to the plane is nonzero. Indeed, the components $B_i$ and the conjugate polars have the same span after scalar extension. Some $C_i$ is nonalternating, so it has a nonzero diagonal entry in any basis, since $C_i(v,v)$ is additive in $v$ with squared coefficients. Find such a plane and conjugate by linear calculations. Denote the corresponding quadratic conjugate by $Q_j$.

Every genuine comparison in the branch takes $W$ to the **known** plane $P_0 W$, since $R_E^\times$ preserves $W$ and $\rho(z)$ acts on it by a scalar. The binary form $Q_j|_W$ has nonzero polar pairing. Hence its projective zero set consists of two distinct lines over an extension of degree at most two of $K$. This follows by factoring the binary quadratic or solving its separable affine equation, with a possible root at infinity. The target conjugate on $P_0 W$ has the same property by feasibility. Choose one source zero line $\ell$ and allow its image to be either of the target zero lines. Use a common quadratic extension if needed. Every genuine comparison has one of these images by the quadratic equality and its conjugates. The associated source self-comparisons permute the two source lines.

The line pins are TI conditions over $k$. For example fix the extension algebra with multiplication, unit and a field generator, include the scalar extension of $X$ by its scalar multiplication and the embedding of $X$, and mark the desired line by a subspace inclusion. Its $k$-dimension equals the extension degree. All maps of the enlarged label are forced by scalar linearity and the embedding. The [polynomial diagram encoding](Operators.md) applies with separate field copies for different centers.

One further linear consequence of each line pin is crucial. Write $Z_\ell$ for the span of the line under the entire commutant of $R$ over the chosen extension. In the summand above it is
$$
                    Z_\ell=L\otimes U
$$
where $L$ is a line in the two-dimensional column module, with scalars extended as needed. Indeed the commutant on this isolated summand is $I\otimes\operatorname{End}(U)$ and preserves the summand. A genuine comparison transports the source joint adjoint algebra to the target one by the polar equations, so it carries this larger subspace to the corresponding subspace computed from the chosen target line and target commutant. This consequence requires no extra branching.

## 5. A basic algebra after the line pins

For a feasible completion of all the pins, intersect $\mathcal A$ with the $k$-rational label matrices preserving every $Z_\ell$. Denote the resulting unital algebra by $\Lambda$. Intersect $\mathcal U$ with the rational matrices taking each $Z_\ell$ into the corresponding prescribed target subspace, obtaining a linear space $U_0$. All constraints are computed by expanding in field bases. A true feasible $f_*$ gives $U_0=f_*\Lambda$ by the translation property of Section 3 and equality of the transported subspaces.

We verify that $\Lambda$ is basic. For this verification only, work over the algebraic closure. On each size-two summand, $\mathcal A$ acts through sums of elements
$$
                  M\otimes p_\chi,\qquad M\in M_2 .
$$
This follows from the isolated factor and the weight projections of Section 4. Preserving $L\otimes U$ forces each nonempty multiplicity block to preserve $L$ in the column factor. In a basis beginning with $L$ all these two-by-two matrices are upper triangular. Commutators thus act strictly upper triangularly and the product of two commutators vanishes there, even with arbitrary intervening members of the subalgebra.

On the complementary summand, $\mathcal A$ is already commutative modulo a nilpotent ideal. Indeed the sum of $\rho(h)\operatorname{rad}R_E$ over $h\in H_0$ is nilpotent by normalization. Modulo this ideal the algebra on that summand is generated by the remaining commutative semisimple section and the commuting $\rho(h)$, which centralize that section. All exceptional central idempotents are preserved by the cover, so these verifications apply on complementary direct summands. The ideal generated by commutators in $\Lambda$ is therefore nilpotent. This implies that its semisimple quotient is commutative.

Use the regular-module calculation of Next to find an invertible rational $P$ with $U_0=P\Lambda$. The [basic label algebra algorithm](../TensorDeterminantsBeyondTriangularLabels/Basic.md) with label restriction $P\Lambda^\times$ now contains every genuine comparison from this completed branch. The original tensor equations are retained, so any additional triples returned are still genuine.

## 6. Number of branches and soundness

Complete the line choices only after a feasible terminal scalar choice. For that choice, first greedily complete one cross path. In its associated source stabilizer, use the ordered list of source lines along the identity path, with at most two choices per next image. For each feasible child complete one path by TI. The source cover in these calculations is $\mathcal A$ in place of $\mathcal U$ because every source stabilizer element lies in $\mathcal A^\times$ by Section 3. The same linear-subspace and basic-algebra calculation applies. One completion per feasible child and the final stabilizer suffice by coset decomposition. Thus the added cost is polynomial, including the source calculations at each earlier scalar-chain choice in [Next, Section 5](Next.md).

For the deterministic candidate lists of Next, genuine factor matches satisfy all the tests in this proof. Extraneous candidates must not be assumed to have the promised structure. In the division setting one can simply use the proposed planes and pins when computable, skipping failed trials. Before using any basic label algorithm test explicitly that the computed rational source space is a unital algebra with commutative semisimple quotient and that the translate has an invertible generator with equality of spaces. If the required calculations fail, omit that contribution. All determinant sets used for the assembly come from equations retaining the original tensor. Products of genuine source automorphism determinants and a genuine cross determinant remain genuine. Conversely a true factor match has the entire coverage proved above, and the lists include the transported factor for every true comparison. Taking the union of the resulting contributions therefore gives the exact determinant set.
