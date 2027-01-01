# Exact comparison in characteristic two with arbitrary shears and a bounded residue test

Informal proof relative to the indicated earlier geometric algorithms. The result concerns a recognizable sufficient family of dense three-tensors over explicitly represented fields $k=\mathbb F_{2^a}$. The field degree and all three dimensions may grow. **It does not assert the unrestricted bounded slice rank theorem.**

A central extension of the morphism spaces incorporates the all-quotient equation in the unitary condition, including the quadratic term that disappears from the ordinary polarization. The extension itself needs no radical hypothesis. We give an algorithmic consequence allowing a bounded set of residue coordinates to control an unbounded first radical layer.

Related results are the method for prescribed quotient maps in [Ganz, Sections 14–15](https://hexagonmath.org/pdf/2612.01549v1#page=58), the [odd characteristic construction](../TensorComparisonBySliceRankAndSymmetry/Odd.md), and [Ivanyos and Qiao](https://arxiv.org/abs/1708.03495). Here the quotient maps are unknown and their field need not have polynomial cardinality.

## 1. The theorem

Use maps on arguments, so a comparison satisfies $Y(g_1v_1,g_2v_2,g_3v_3)=X(v_1,v_2,v_3)$. Inverse transposes convert to covariant maps and invert the three determinants. Use the [bounded slice rank test, Theorem 1](../TensorComparisonBySliceRankAndSymmetry/Subspaces.md) at a fixed bound. It gives intrinsic subspaces $A_i$ of bounded codimension, for the selected thresholds, with $X(A_1,A_2,A_3)=0$. Require success. Use its target procedure with the same thresholds. The theorem there ensures that these subspaces are respected by all geometric comparisons whenever one exists. The proof below also applies directly to comparison of tensors with specified such subspaces, requiring comparison maps to respect them.

Split $V_i=A_i\oplus Q_i$. At $x_i+u_i$, with $x_i\in A_i,u_i\in Q_i$, write the form as
$$
 C_X(u)+\sum_i D_i^X(x_i)+\sum_{i<j} B^X_{ij}(x_i,x_j).
$$
Fill missing slots by the corresponding $u$'s in all formulas. Reverse subscripts on $B$ mean transpose. The space $W$ of trilinear forms on the three $Q_i$ has bounded dimension. The unknown quotient maps range over the bounded-dimensional exterior group $H=\prod_i\mathrm{GL}(Q_i)$ after identifying quotient bases.

Use either of the following source tests.

1. Use the algebra $E$ of Section 2, with the full data $B,D,C$.
2. Require that a change of splittings can make $D=0$. This is linear in the three shears since the three-large-argument restriction vanishes. In such splittings use the simpler algebra $E$ of Section 3.

In either test $E$ has a scalar augmentation and involution $*$. Put $J=\operatorname{rad} E$ and $S=E/J$. On a space with involution call $x\mapsto x+x^*$ the trace in this proof. Impose the following **residue test**, for a fixed constant $b$.

* On every $J^i/J^{i+1}$ with $i\ge2$, the trace maps onto the fixed subspace.
* There is a central self-adjoint idempotent $\bar e$ of $S$ containing the augmentation factor, with $\dim_k\bar e S\le b$. Put $\bar f=1-\bar e$. On $\bar f(J/J^2)\bar f$ the trace maps onto the fixed subspace.

These are effective tests. Compute $J$ by [Determinants, Section 3](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md), split the semisimple center by finite-field factoring and enumerate sums of at most $b$ rational primitive central idempotents, testing the conditions by linear algebra. Use the first passing choice in a fixed order. Formation of the spaces and the trace tests commute with extension to the algebraic closure. No bound is imposed on the dimensions of $\bar e(J/J^2)\bar e$, $J$, or $\bar f S$.

**Theorem.** For fixed test bounds, one can compute the entire rational determinant image and the exact number of comparisons against any target with any simultaneous monomial determinant constraints, with signed binary exponents, in deterministic polynomial bit time. On failed source tests return the empty set and zero. In particular this gives both ordinary and special-linear comparison on the test domain. No invertible pivot slices are required. The second test includes all removable-$D$ instances with semisimple pair algebra.

## 2. A central extension for arbitrary $D$

First fix the quotient coordinates. On the target pull back by $\operatorname{diag}(I,h_i)$ for $h\in H$ and denote the result by $Y$ in this section. Require identity on the quotients in the remaining maps.

Use the forward and backward matrices
$$
 f_i^+=\begin{pmatrix}P_i&b_i\\0&\lambda I\end{pmatrix},
 \qquad
 f_i^-=\begin{pmatrix}R_i&e_i\\0&\lambda I\end{pmatrix},
$$
with separate scalar $\lambda$. For a morphism $f:X\to Y$ impose the linear conditions
$$
\begin{aligned}
 B^Y_{ij}(P_i x,y)&=B^X_{ij}(x,R_j y) &&(i\ne j),\\
 D^Y_i(P_i x)&=\lambda D_i^X(x)+\sum_{j\ne i} B^X_{ij}(x,e_j),\\
 D^X_i(R_i y)&=\lambda D_i^Y(y)+\sum_{j\ne i} B^Y_{ij}(y,b_j),\\
 L_Y(b)&=L_X(e),\qquad L_T(b)=\sum_iD_i^T(b_i).
\end{aligned}
$$
As usual $b_i$ in an insertion abbreviates $b_i u_i$. Write
$$
 \Omega_T(b,e)=\sum_{i<j}B^T_{ij}(b_i,e_j).
$$
The new morphism also has an unrestricted coordinate $z_f\in W$. For $g:Y\to Z$ with scalar $\mu$, use forward composition and reverse backward composition as usual, and put
$$
 z_{gf}=\mu z_f+\lambda z_g+\Omega_Y(b_f,e_g).
$$
For the adjoint interchange the forward and backward families and put
$$
 z_{f^*}=z_f+L_Y(b_f)+\lambda(C_X+C_Y).
$$
The identity has $z=0$. The augmentation is the scalar. In particular the extra coordinate in the endomorphism algebra is a square-zero ideal acted on from both sides through the scalar.

**Verification.** The first three equations compose by substitution. For example, rewriting the one-large-argument term of $D^Z_i(P_{g,i}P_{f,i}x)$ uses the second equation twice and moves $P_{f,i}$ to the other site by the first equation. This gives precisely the composite backward shear $R_f e_g+\mu e_f$. The third equation uses the reverse calculation. The two $L$ expressions for the composite acquire identical cross terms, since
$$
 L_Z(b_{gf})=\mu L_Y(b_f)+\lambda L_Z(b_g)
       +\Omega_Y(b_f,e_g)+\Omega_Y(e_g,b_f).
$$
The last two terms are the sum over all ordered unequal indices. This proves closure, and the same identity proves reversal of products by the adjoint, since reversing the composite exchanges the two ordered halves. The fourth equation gives involutivity. Associativity in the new coordinate follows by expanding a triple product and using $\Omega_Z(P_g b_f,e_l)=\Omega_Y(b_f,R_g e_l)$ for the third map $l:Z\to Z'$. All operations are linear or bilinear as appropriate. Taking formal direct sums with transpose on morphism matrices gives the two-object algebras used below.

For $\lambda=1$, unitarity first requires $R_i=P_i^{-1}$ and $e_i=P_i^{-1}b_i$ in characteristic two. The first three equations then express precisely comparison on the terms containing large arguments. They imply the fourth, since substitution of $e_i$ makes each paired term occur twice in the sum. The remaining unitary equation is
$$
                 z_{f^* f}=L_Y(b_f)+C_X+C_Y+\Omega_Y(b_f,b_f)=0.
$$
This is exactly the missing all-quotient equation. Conversely these conditions give a unitary isomorphism. Indeed both matrix families are invertible, and the kernel of forgetting $z$ is a square-zero ideal, so a left inverse here is also a right inverse. Explicitly $ff^*$ differs from the identity by a square-zero element and is idempotent. Thus the augmented unitary comparison variety is the actual comparison variety times $W$, with $q^{\dim W}$ lifts over $k$, where $q=|k|$. In particular their geometric components agree.

## 3. Removing mixed terms when possible

If the source allows $D=0$, comparisons force the same on the target by transporting complements. Make such choices before transforming the quotient. Use only the first $B$ equation of Section 2 with $P_i,R_i$ and an independent scalar $\lambda$. The algebra is the direct product of the scalar and the ordinary pair endomorphism algebra. Unitary maps of augmentation one describe precisely the comparisons of the pair data at fixed $h$ without shears.

Given such a comparison, precompose with source shears $t_i:Q_i\to A_i$. Preserving zero mixed terms requires
$$
      t\in K=\{t\mid \sum_{j\ne i} B^X_{ij}(x,t_j)=0\ \text{for all }i,x\}.
$$
The top increment is $P(t)=\Omega_X(t,t)$. Its polarization on $K$ vanishes by the displayed equations, so in any basis $v_j$ of $K$ one has $P(\sum a_jv_j)=\sum a_j^2P(v_j)$. Require
$$
              C_X+C_{Y_h}\in \langle P(v_j)\rangle .
$$
This is a bounded-variable test on $h$. Over every perfect extension the number of shear parameters is the field size to the power $\dim K-\dim\langle P(v_j)\rangle$. Geometrically the reduced fibers are connected affine spaces. In families a choice of a solution uses only linear elimination and taking square roots, available after a finite purely inseparable base change. Such surjective changes are universal homeomorphisms on reduced varieties. The extra shear parameters have no determinant effect.


## 4. Norm correction in the algebra

Use the raw isomorphism construction of [Odd, Section 3](../TensorComparisonBySliceRankAndSymmetry/Odd.md), **only through its normalized raw section**, before the odd-characteristic square-root step. We give the checks for this use. Raw means an isomorphism in the linear category, prior to imposing unitarity. At each $h$ the endomorphism algebras at the ends are constant up to coordinate transport. Indeed the target quotient change transports shears by composition with the quotient change and transports the $W$ coordinate by its induced substitution. This gives isomorphisms with involution. Both Hom spaces are kernels of linear systems with polynomial entries of bounded degree in $h$.

In the two-object algebra the two idempotents have ranks $a_j,b_j$ in the geometric simple factors. The dimensions of the semisimple corner algebras are $\sum a_j^2,\sum b_j^2$, and the rank of composition into the source semisimple corner, viewed from one Hom into the dual Hom with values there, is $\sum a_j b_j$ by matrix units. Equality of all three is equivalent to factorwise equality and hence to raw isomorphism, lifting inverses modulo the radical. Require the two Hom dimensions to equal the endomorphism dimensions too. These are the rank tests of [Determinants, Sections 3–4](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md). The determinant detecting invertible morphisms on this locus can use forward matrices, transposed backward matrices and the scalar line, ignoring $z$. Indeed on endomorphisms a unit modulo the square-zero ideal is a unit, and invertibility on the displayed representation of the quotient implies invertibility in that quotient by Cayley–Hamilton. For morphisms between raw-isomorphic objects compose with any raw inverse-direction isomorphism to apply this argument.

The polynomial section construction there therefore applies. At its finite reduced samples, the two idempotents are equivalent in every geometric matrix factor as above, so the corner construction over the sample algebra produces a generator, including the square-zero ideal. We obtain a normalized raw isomorphism $s=s(h,v)$ on an open auxiliary chart meeting every geometric raw fiber, with boundedly many auxiliary parameters $v$ and polynomial degrees. Inverses of denominators are understood. Put $A=s^*s$. The correction on the source is
$$
                        u^* A u=1,\qquad \epsilon(u)=1 .
$$

Write $\bar u$ for the residue modulo $J$. First require the residue equation. At each fixed geometric factor of $*$ on $S$ the involution is adjoint to a nonsingular symmetric matrix $M$. Indeed after transpose the automorphism is inner, and the scalar from transposing twice is one in characteristic two. The correction there is a congruence from $M\bar A$ to $M$. Exchanged factors admit one arbitrary invertible matrix with the partner then forced.

For fixed factors, congruence requires and suffices that both matrices have the same alternating status over an algebraic closure. This can be tested simultaneously by a single matrix equality in $S$. Mark by a central idempotent all geometric fixed alternating factors for the source involution, and do the same for the target. The idempotents are Frobenius invariant. Require them to correspond under conjugation by $s$ on the semisimple quotients. Indeed this conjugation transports the target involution back to $x\mapsto A^{-1}x^*A$, which on the fixed factors has matrix $M\bar A$. The test uses polynomial equations in the chart, since $s$ has a regular inverse there, calculable by the matrix inverses and the square-zero correction.

For clarity, a nonalternating nonsingular symmetric form $B$ has a nonzero linear functional $\ell(x)=\sqrt{B(x,x)}$ over a perfect field. Its representing vector $w$ satisfies $\ell(w)^2=\ell(w)$ and is fixed by isometries. On $\ker\ell$ the form is alternating. In odd dimension $\ell(w)=1$ and the group is symplectic on the complement to $w$. In even dimension $\ell(w)=0$ and we choose $v$ with $\ell(v)=1$. The pair $w,v$ has Gram matrix with entries $0,1,1,1$ in row order and has a symplectic complement $U$. These assertions follow since the radical on $\ker\ell$ is zero or the line of $w$, and alternating rank is even. In the even case an isometry sends
$$
 v\mapsto v+t+aw,\qquad x\mapsto Px+B(t,Px)w\quad(x\in U)
$$
for arbitrary $t\in U$, scalar $a$ and symplectic $P$, and fixes $w$. Direct pairing verifies the formulas and forces them. Thus these reduced isometry groups are connected. Their orders over size $Q$ are $|\mathrm{Sp}_{n-1}(Q)|$ in odd dimension $n$ and $Q^{n-1}|\mathrm{Sp}_{n-2}(Q)|$ in even dimension. These reductions also give local congruence sections by symplectic elimination after adjoining square roots of diagonal entries, using open pivot choices.

### The only unresolved residue variables to retain

Keep $u_e=\bar e\bar u$ as explicit coordinates, imposing its residue and augmentation equations. There are at most $b$ coordinates. Put $R=E/J^2$ and $L=J/J^2$. Lift $\bar e$ to a self-adjoint idempotent $e$ of $R$ by lifting to $x$, taking $x^*x$ and squaring. This works since the idempotency error lies in $L$ and $L^2=0$. Put $f=1-e$.

For any residue solution choose a lift $v_0$ to $R$ block diagonal in $e,f$. The discrepancy $a=v_0^* A v_0-1$ lies in $L^*_{\rm fix}=\{y\in L:y=y^*\}$. A correction on the right by $1+y$ changes it by $y+y^*$ exactly. In the off-diagonal corners all self-adjoint elements are traces, by taking one of the two terms. In the $f$ corner all are traces by hypothesis. In the $e$ corner require
$$
         v_e^* (e A e) v_e-e\in\{y+y^*:y\in eLe\},
$$
where $v_e$ is any fixed linear lift of $u_e$ to $eRe$. This condition only uses retained variables and linear subspace membership. It does not depend on the other residue coordinates. Hence it is necessary and sufficient for lifting modulo $J^2$.

At every subsequent stage choose a linear lift to the next quotient and correct on the right by $1+y$, now with $y\in J^i/J^{i+1}$. Again the change is $y+y^*$ and the trace test suffices. Every stage has a regular choice by linear splitting and its remaining freedom is an affine space of dimension $\dim\ker(1+*)$ on that layer. For the first layer use all of $L$ in this dimension. Write $d_J$ for the sum of these dimensions. Thus the kernel over the residue group is connected of rational order $q^{d_J}$. Only the first layer requires equations in the chart. There is no degree cost there for the higher lifts.

## 5. Determinants and components

Besides $h,v,u_e$ keep at most three independent multiplicative coordinates, with a bounded number of uniquely determined square-root auxiliaries. On geometric simple factors put $t_j=\det\bar u_j$. Each of the three determinants equals its known factor from the raw section, quotient map and bases, times $\prod_j t_j^{m_{ij}}$, where $m_{ij}$ are composition multiplicities on the forward modules. This follows by filtering the modules by powers of $J$. Compute them by ranks of matrix units on the grades. The $e$ part is known. On the $f$ part a fixed factor has $t_j^2=(\det\bar A_j)^{-1}$ and an exchanged pair has $t_jt_{j'}=(\det\bar A_j)^{-1}$. Use the unique square root for fixed factors. It suffices to introduce one root variable for the **combined** fixed contribution per determinant, by squaring its formula. A pair exchanged within one Frobenius orbit has equal multiplicities on the two entries and contributes a known product. The product over such pairs is also computable by squaring and taking one root.

Orient the other pairs consistently along Frobenius orbits. The coefficients left for the free determinants are the three rows of multiplicity differences. Factor this integer matrix as $B U$ with the columns of $B$ a basis of its column lattice. The columns of $U$ generate $\mathbb Z^r$ with $r\le3$, so the $U$-monomials define a split projection of geometric tori with connected kernel. Keep their $r$ values. The columns are constant along Frobenius orbits. As in [Odd, Sections 4–5](../TensorComparisonBySliceRankAndSymmetry/Odd.md), all products can be computed orbitwise over the individual finite centers without constructing one common splitting field. The integer matrices have polynomial magnitude by the fixed three-row bound of [Determinants, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md). Determinants on $e$ can equally be computed on the bounded residue action using its composition multiplicities. All chart equations use boundedly many variables with polynomial degrees. Use the chart either with all determinant values recorded or with specified values imposed.

Here is why it counts the correct components. Take the actual comparison variety times the auxiliary open set of section parameters, including the free $W$ coordinates in Section 2. It has the original geometric components since each component is irreducible and every fiber meets the open set. Map to the retained chart by writing each unitary comparison as $su$. In Section 3 omit the shear parameters in the map. The image is the full chart by the lifting argument. Fibers are connected. In the $f$ factors the choices are isometries of fixed-type forms and invertible matrices with the stated monomial values. The latter have connected fibers by the split projection and the connected special-linear kernels. Remaining lifts are affine spaces as above.

The map is open as well. After finite purely inseparable surjective base change and reduction, local sections of the fixed-factor congruences are obtained by the basis construction of Section 4. For each exchanged pair the free determinant has a diagonal section, and the $U$-projection has a section by an integer right inverse. These choices give local products with the fixed kernels by translation. Linear splitting in each radical layer gives affine products. Section 3 uses only the additional square roots already explained there. Products are open on geometric varieties and the purely inseparable changes are universal homeomorphisms, so openness descends. Imposing the determinant values only restricts the base of these local products. The open surjection with connected fibers therefore induces a Frobenius-equivariant bijection of geometric components. In particular one never has to select a rational point of the auxiliary chart.

## 6. Counting and returning the image

Use the [fixed-variable component calculation](../TensorIsomorphismBySmallCommutants/Components.md). A rational comparison exists exactly when there is a Frobenius-fixed geometric component, by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) on each stable component of the actual group translate. On the finite reduced component algebra count these by quotienting by $x^q-x$ for basis elements and taking dimension. This gives fixed components, as opposed to orbits. In particular prescribed triples are decidable directly.

For the ordinary count multiply the number of fixed components by the rational order of the connected identity component of the actual source group $G$. Here and below groups are geometrically reduced. Project the source group onto $H$ and call the image $P$ and kernel $K$. Then
$$
                       |G^\circ(k)|=|P^\circ(k)|\,|K^\circ(k)|.
$$
Indeed after quotienting by the connected kernel, Lang gives the connected kernel factor. The remaining surjection of connected groups has finite geometric kernel $Z$. For each $z\in Z$ the Lang equation $x^{-1}F(x)=z$ has exactly as many solutions as the rational order of the domain. Their union is the inverse image of the rational points of the target, with exactly $|Z|$ geometric points above each. This proves the assertion even for inseparable maps.

The bounded group $P$ has equations obtained by projecting the ordinary self-comparison chart to $h$. The projection is closed since it is the geometric image of an algebraic group. Use [fixed-variable elimination, Section 4](../SpectralBandsAndTensorFrames/Operators.md) and the [bounded-matrix connected-order algorithm, Sections 1–4](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). For $K$ use the following factors.

* At $h=1$ take $s=1$ on the source, so $A=1$. In $\bar e S$ the units satisfying the residue and first-lift equations of Section 4 form precisely the projected strict subgroup. All allowed $f$ residues lift with them, independently. Compute the connected order of this bounded group by the same algorithm, embedding units by left multiplication. The $f$ factors and the radical give a connected kernel over this projection.
* Multiply by $q^{d_J}$. For the $f$ factors take one factor per Frobenius orbit of fixed blocks or exchanged pairs. A fixed block orbit of length $l$ gives the alternating symplectic order or the nonalternating order of Section 4 over $Q=q^l$. A pair orbit of length $l$ gives $\mathrm{GL}_n(Q)$ if the return preserves the two blocks, or $\mathrm U_n(Q)$ if it swaps them, by the restriction-of-scalars argument of [Exact, Section 1](../TensorComparisonBySliceRankAndSymmetry/Exact.md). The classical orders there for general linear, unitary and symplectic groups apply unchanged. The semisimple calculations use finite-field factorization and matrix units as in [Odd, Section 5](../TensorComparisonBySliceRankAndSymmetry/Odd.md), deterministic in polynomial bit time in characteristic two.
* In Section 2 divide the result by $q^{\dim W}$ for the extra connected central group. In Section 3 instead multiply by the shear kernel order given there. These corrections use the connected-kernel formula above.

Finally the chart with variable determinant values permits [Images, Sections 2–4](../DeterminantsAndCountsForTensorIsomorphism/Images.md) on nonzero tensors. Indeed the opposite scalar torus preserves the subspaces, the chart projects onto the full geometric determinant image, and the geometric component count of the determinant-one stabilizer has polynomial magnitude by the bounded chart and the component bijection. Thus a finite residual character gives polynomially many candidate values by univariate elimination. In the dense case, if that component count is $M$, the rational homogeneous determinant image contains all coordinatewise $M$th powers by the Lang correction there. The prescribed-triple test selects the successful cosets. For the zero tensor use the full ambient groups in the unmarked case. With marked subspaces use the parabolic groups and ordinary block triangular counts, also for zero dimensions.

This yields a rational coset $d_0\psi(C)$ parametrized by monomials on a product of cyclic groups or the empty set. For ordinary count $B$ and nonempty image the desired count is
$$
                 B\,|\{z\in C: d_0\psi(z)\text{ satisfies the equations}\}|/|C|.
$$
Both parametrization fibers and comparison fibers separately have constant size over this image. The numerator is computed by the relation and Smith form test of [Counts, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Counts.md), so binary input exponents need not appear in chart degrees. This proves the theorem.

## 7. An example without invertible pivot slices

Take $Q_i=k$ for all $i$. At site $i$ take two $n$-spaces indexed by the other sites. Use the ordinary dot product between the two $ij$ registers for $B_{ij}$, multiplied by the remaining quotient coordinate. Add arbitrary $D_i$ and $C$. The mixed terms can all be removed since each register shift contributes a freely chosen functional at exactly the opposite register. Each pair matrix has rank $n$ on spaces of dimension $2n$. Every contraction on $A_i$ has rank at most two, while any nonzero quotient component forces rank at least $n$ on the other two large spaces. Thus for sufficiently large $n$ the constant rank thresholds of [Subspaces](../TensorComparisonBySliceRankAndSymmetry/Subspaces.md) at slice bound three recover precisely the $A_i$.

The pair morphism equations force every forward and backward endomorphism to preserve the separate registers, by preserving the kernels of each pairing. A forward block determines the backward block at the opposite register by transpose, with no relation on the other forward blocks. Hence the pair endomorphism algebra is six matrix factors with involution exchanging opposite registers, together with the augmentation. It passes the second test with $b=1$. All three mode dimensions grow, all three pair matrices are singular, and every mode has a contraction of unbounded rank.

## 8. A family requiring the full mixed-term test

For an unmarked example passing Section 2 but not Section 3, take each $Q_i=k^2$ and at site $i$ take a separate $n$-space $X_{ij,r}$ for each $j\ne i$ and $r=1,2$. For $\{i,j,l\}=\{1,2,3\}$ put
$$
 B_{ij}(x_i,x_j)=\sum_{r=1}^2
 u_{l,r}\,x_{ij,r}^{\mathsf T} x_{ji,r}.
$$
Take $d$ the first standard basis vector in $k^n$, let $C$ be arbitrary and set
$$
 D_1=(d^{\mathsf T}x_{12,1})u_{2,2}u_{3,2},\qquad
 D_2=(d^{\mathsf T}x_{21,1})u_{1,2}u_{3,2},\qquad D_3=0 .
$$
On $X_{12,1}$ every shift of $D_1$ by shears is divisible by $u_{3,1}$, so the displayed $D_1$ cannot be removed. Every contraction outside $A_i$ has rank at least $n$ upon restriction to the other large spaces, while contractions inside $A_i$ have rank at most four. Thus the fixed thresholds at slice bound six recover exactly the stated spaces for sufficiently large $n$. No pair has an invertible slice.

In the endomorphism equations each $P_i,R_i$ preserves all the registers separately. Indeed the kernels of the individual coefficient pairings on that site are the complements of the respective registers, and intersections give each register. The backward block at $ji,r$ is the transpose of the forward block at $ij,r$. In the second equation of Section 2 restricted to $X_{ij,r}$, the shear term is
$$
              u_{l,r}\, x_{ij,r}^{\mathsf T}(e_j u_j)_{ji,r}.
$$
The difference of the two $D$ terms is either zero or supported at $r=1,l=3$ with factor $u_{3,2}$. Hence both sides vanish separately. This forces all $e_j=0$, and the reverse equation forces all $b_j=0$. The two blocks $P_{12,1},P_{21,1}$ must have first row and first column those of $\lambda I$ by the forward and reverse equations. There are no other constraints.

Consequently the residue algebra is the augmentation scalar, two matrix factors of size $n-1$ and ten of size $n$. The radical is precisely $W$, a square-zero ideal with both actions through the augmentation. The trace need not cover its self-adjoint vectors, but the entire first-layer exception lies on the scalar residue factor. The test passes with $b=1$.

## 9. Unbounded first-layer defects with Hermitian lifts

The theorem admits a further extension. Retain the higher-layer test and the bounded part $\bar e$. On the $\bar f$ part of $L=J/J^2$ replace trace surjectivity by the criterion below. The number and sizes of fixed factors with first-layer defects can now both be unbounded.

### The local criterion

Over the algebraic closure use the bimodule decomposition by left and right simple indices. Set aside the diagonal corners $(j,j)$ with $j$ fixed by the involution. Require trace surjectivity on the sum of all remaining corners in $\bar f L\bar f$. Indeed some off-diagonal corners can themselves be stable if their indices are exchanged by the involution. To compute the set-aside corners over $k$, take each rational simple factor $M_n(K)$ in $\bar f S$ with involution fixing its center pointwise. In the corresponding first-layer corner retain the subspace commuting with $K$ and discard the span of the differences $\alpha x-x\alpha$ for $\alpha\in K$. These are complementary bimodules as seen by separating distinct embeddings of $K$ over the algebraic closure.

In $R=E/J^2$ lift the identity of each such factor to a self-adjoint idempotent by Section 4. In its corner quotient by the discarded bimodule, a stable square-zero ideal. The resulting algebra has the form
$$
             M_n(B),\qquad B=K\oplus T,\qquad T^2=0,
$$
where $B$ is commutative. Indeed lift diagonal matrix idempotents successively by squaring lifts in the remaining corner. Lift opposite matrix units connecting the first and each other idempotent in their rectangular corners. Correct by the inverse of their product at one end, since the other product is then an idempotent lifting the identity. Composition gives matrix units. In the first diagonal corner lift a field generator by one Newton step on its separable minimal polynomial, inside the algebra generated by the proposed lift. Its powers give the field, which acts centrally on the square-zero ideal by construction. A field generator can be found by summing generators of subfields of the maximal prime-power degrees dividing $[K:k]$. For each such degree take a vector outside its largest proper subfield over $k$ by Frobenius linear algebra. The sum generates since the individual Frobenius actions lie in the cyclic group on the compositum and the degrees are coprime. The copy of $K$ in $B$ is unique by simple-root lifting. The induced involution $\sigma$ fixes it.

Require an invertible $M$ with
$$
           M X^*=X^{\sigma\mathsf T}M\quad (X\in M_n(B)),
                 \qquad M^{\sigma\mathsf T}=M.
$$
This is a linear test over $K$. Any solution with nonzero reduction is invertible, since its reduction intertwines irreducible matrix actions. Inspect a basis of the solution space. This is the Hermitian lift condition. One may always use the original test separately.

### The marked isometries

Use $N=M$ on the source and $N=MA$ on the other side of the norm equation. Both matrices are Hermitian. Write $N=N_0+N_T$ in the given splitting. Project the diagonal of $N_T$ to coordinates in
$$
                  T^\sigma/\{z+\sigma(z):z\in T\}
$$
and take entrywise square roots to get rows $\ell_{N,j}$. Include also $\ell_{N,0}$, the square root of the diagonal of $N_0$. A residue congruence $P$ from $M_0$ to $(MA)_0$ lifts in the corner exactly when
$$
                \ell_{MA,j}P=\ell_{M,j}\quad\text{for all }j .
$$
Indeed lifting $P$ with zero layer part gives a Hermitian error with entries in $T$. Further corrections give exactly $Y+Y^{\sigma\mathsf T}$ there since the invertible residue pairing absorbs the correction. Off-diagonal entries impose no condition. On the diagonal the cross terms of the transformed form vanish modulo $z+\sigma z$, leaving the squares of the entries of $P$. This gives the asserted equations, with row zero automatic. Compression to the corner computes the correct first obstruction by taking block diagonal lifts of the residue. Contributions passing twice between distinct rational factors vanish by $L^2=0$. After solving on all retained corners the complementary trace test eliminates all remaining errors. Higher corrections are unchanged.

Use the lists $v_{N,j}=N_0^{-1}\ell_{N,j}^{\mathsf T}$. Require equality of the two lists' linear relation spaces and Gram matrices in the respective residue forms. Retain the check of alternating status. These tests suffice for a residue isometry carrying the lists. In alternating spaces, split a nondegenerate part of the marked span, extend a basis of its radical to symplectic pairs in the complement, and complete by a symplectic basis. This extends the given isometry. In even nonalternating dimension replace the form by the nonsingular alternating matrix $N_0+\ell_{N,0}^{\mathsf T}\ell_{N,0}$, which still pairs $v_{N,0}$ by $\ell_{N,0}$. Preserving this marked vector recovers the original form. In odd nonalternating dimension split off the marked unit vector $v_{N,0}$ and project the remaining vectors to its symplectic complement. Relations and Gram equality descend because the unit vector was included.

These constructions give local sections by linear elimination and symplectic basis extension after purely inseparable base change. The pointwise stabilizer of the marks is connected. After fixing the marked nondegenerate part and its isotropic radical, the choices of partners are successive affine spaces followed by the symplectic group on the complement, locally trivial by the same basis choices. Indeed partners pair to the prescribed values against the independent isotropic vectors and to zero against earlier partners, independent linear conditions at each step. In symplectic dimension $m$ after the conversion above, with marked Gram rank $r$ and marked radical dimension $d$ there, the factor contributes
$$
                 \frac{|\mathrm{Sp}_{m-r}(|K|)|}
                 {\prod_{j=0}^{d-1}(|K|^{m-r-j}-|K|^j)}
$$
to the homogeneous order in Section 6. The denominator counts ordered independent isotropic lists by choosing each next vector perpendicular to the preceding ones and outside their span. Determinants are still forced by their squares.

### Size of the chart

The number of marked vectors needs no bound. Square all Gram equations and vector matrices entrywise to eliminate the roots, squaring the constant relation data as well. Require the relations of the constant list and rank at least its rank on the other list. These equations have polynomial degree after clearing denominators. Use all conjugates over each center as in Section 5.

For each matrix needing rank at least $r>0$, compress it on the left by the $r$-row matrix $(x^j y^{ij})_{0\le i<r,\ 1\le j\le\#\mathrm{rows}}$, and on the right by the analogous transposed matrix with two other variables. The compressed determinant is nonzero as a polynomial exactly at rank at least $r$. Indeed restrict to $r$ independent rows before the right compression. In the minor expansion of their compressed determinant the first greedy independent set of columns has strictly minimum index sum, since it has coordinatewise minimal ordered indices by the rank of every prefix. Its Vandermonde coefficient is nonzero. Now apply the same argument to rows over the field of right parameters. The degrees are polynomial. Taking the product over all tests and conjugates gives one open condition on four common auxiliary parameters, defined over $k$. Each valid geometric point has a nonempty open fiber of parameter choices, so this auxiliary open preserves components as in Section 5.

Using the connected marked stabilizers and their local sections in the component argument now proves the theorem with this alternative first-layer test.

