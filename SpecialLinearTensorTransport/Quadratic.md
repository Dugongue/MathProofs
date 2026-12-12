# Quadratic form tuple isometry in characteristic two

**Theorem.** Given two ordered tuples of $m$ homogeneous quadratic forms in $n$ variables over an explicitly represented field $k=\mathbb F_{2^s}$, determine whether an invertible linear change of variables carries the second tuple to the first. Return such a change if possible and count all such changes exactly. The procedure below is deterministic with time polynomial in $m,n,s$. The field may vary. For a fixed field it also returns a witness and count for each attainable determinant.

The output coordinates are prescribed individually. Arbitrary linear combinations of the forms would give the separate space isometry problem. There are no independence, nonsingularity, common radical or regularity hypotheses. We compare formal quadratic forms. For homogeneous quadratics, equality as functions is equivalent even over $\mathbb F_2$, by evaluating on basis vectors and their pair sums.

Over $\mathbb F_2$ the decision problem is that of [Grochow, Ivanyos, Qiao and Sun, Theorem 1.3](https://arxiv.org/pdf/2610.00874#page=4), which gives time $2^{O((m+n)^{3/2})}$. The involution approach builds on [Ivanyos and Qiao, SIAM J. Comput. 2019](https://doi.org/10.1137/18M1165682), in particular their [Theorem 18 on finite-dimensional algebra decomposition](https://arxiv.org/pdf/1708.03495#page=18). A related subsequent result, [Sun, Theorem 2.1 and Appendix A](https://arxiv.org/pdf/2611.05920#page=11), treats alternating matrix tuples over prime-power residue rings. The result here concerns fields. This is a written argument relying on the characteristic-two lifting proof in [Even](Even.md) and its supporting calculations.

## 1. What the lifting proof requires

We first record its scope because neither reduction below needs a trilinear form. Use two objects, the source and target, with four finite-dimensional $k$-linear morphism spaces, associative bilinear composition with identities, a linear adjoint $*$ reversing products and interchanging the two directions, and a multiplicative linear augmentation $\epsilon$ with $\epsilon(1)=1$, fixed by adjoint. Assume $*^2=1$. All our morphisms are represented by ordinary block matrices closed under these operations. The task is an invertible morphism $u$ satisfying $u^*=u^{-1}$ and $\epsilon(u)=1$.

Run [Pinned, Section 3](Pinned.md) on all four spaces. The refinement is linear after taking field square roots, preserves the category and keeps all desired isomorphisms. This uses only the stated properties. With $R$ the refined source algebra and $M$ the refined forward space, if such $u$ exists then $M=uR$ by multiplication with $u^*$. Try to find a right generator as in [Constructive, Section 2](Constructive.md), testing invertibility and membership of the inverse in the reverse space. A failure excludes a solution. On success normalize the generator $Q$ to augmentation one. All solutions are exactly $Qb$ with $b$ a unit in $R$, $\epsilon(b)=1$ and $b^*(Q^*Q)b=1$.

Now [Even, Sections 1–4](Even.md) require only those identities and the stabilized refinement. They produce a solution or certify failure, and give the order of the unitary group of augmentation one on the source,
$$
                |L_0|\prod_{i\ge1}|P_i|
$$
in that note's notation. This order counts all morphism solutions whenever one exists, by right translation. There are no pure top terms or additional shears in this application. At fixed $k$ the determinant on a distinguished primal space carrying an $R$-module is a product of norm determinants on the residue by [Pinned, Section 4](Pinned.md). [Orthogonal](Orthogonal.md) and the lifts give its image with witnesses. Translate by the determinant of one solution. Counts are equal on all attained values by the group homomorphism property.

## 2. Direct construction with a twisted adjoint

Choose matrices $F_i,G_i$ representing the two forms in position $i$, so the desired equation is
$$
                 x^t F_i x=(a x)^t G_i(a x).
$$
For example use upper triangular matrices. Write $P_i=F_i+F_i^t$ and $P_i'=G_i+G_i^t$ for the polar matrices. Use the same definitions for every ordered pair of objects with its respective matrices.

A morphism from $F$ to $G$ has entries $a,b,T_1,\ldots,T_m$ subject only to
$$
                    bP_i=P_i'a\quad\text{for all }i,
$$
and an independent scalar augmentation. It is represented by the block matrices
$$
     \begin{pmatrix}a&0\\ T_i&b\end{pmatrix}
$$
with $a,b$ shared, together with blocks for $a,b$ themselves and for the augmentation. The extra diagonal blocks also cover $m=0$. Compose by block multiplication, so the product with $(A,B,U_i)$ on the left has entries $Aa,Bb,BT_i+U_i a$. Multiply augmentations. Keep the augmentation fixed under the following adjoint,
$$
       (a,b,T_i)^*=(b^t,a^t,\ T_i^t+a^t G_i+F_i b^t).
       \tag{1}
$$
The transpose of the polar equation is the reverse polar equation. On applying (1) twice, the change to $T_i$ is $bP_i+P_i'a=0$. For a composite from $F$ through $G$ to $H$, the transformed bottom-left entry is
$$
 T_i^t B^t+a^t U_i^t+a^t A^t H_i+F_i b^t B^t .
$$
In the reversed product of adjoints the two additional copies of $a^t G_i B^t$ cancel. This proves the required identities, including preservation of identities since $F_i+F_i=0$.

A unitary morphism of augmentation one has $b=a^{-t}$ and
$$
          T_i^t a+a^t T_i= F_i + a^t G_i a.
          \tag{2}
$$
Indeed these are the diagonal and lower-left equations of $u^*u=1$, which for these square matrices implies invertibility. Equation (2) is soluble for every $i$ exactly when $a$ is the desired quadratic comparison. The right hand side has to be alternating, equivalently it gives zero on the diagonal quadratic evaluation. Every such matrix is $R_i+R_i^t$ using its strict upper part, so set $a^t T_i=R_i$. The polar equation follows by polarization. Conversely (2) implies all the quadratic equations.

For each fixed comparison $a$, all choices of $a^t T_i$ form a translate of the symmetric matrices, independently. Thus every comparison is represented exactly
$$
                    q^{m n(n+1)/2},\qquad q=2^s
                    \tag{3}
$$
times. Divide the count of Section 1 by (3) and read off $a$ from a witness. Its determinant is precisely that of the distinguished $a$ block and the same divisor applies separately to counts at fixed determinant.

### 2.1. Quadratic forms on a linear representation

This same construction can impose a quadratic form on a representation $E$ of any category as in Section 1. Require $E$ to preserve identities and products, and to be linear on each morphism space. For every morphism $u$ put $a(u)=E(u)$ and $b(u)=E(u^*)^t$. Assume the polar forms on the representation satisfy
$$
           P'(E(u)v,w)=P(v,E(u^*)w)
$$
for all $u,v,w$ of the appropriate types. This is exactly the equation $b(u)P=P'a(u)$ in matrix notation. Adjoin a free matrix $T$ to each morphism and use the product and adjoint in (1) on its triangular block, while retaining the original operations and original augmentation on the old morphism. Since $a$ and $b$ preserve products and interchange under transposed adjoint, the same calculation proves all the identities. The new unitary isomorphisms project exactly to the old ones respecting the quadratic form on $E$, with $q^{n(n+1)/2}$ lifts per isomorphism when $\dim E=n$. Several representations or forms can be handled in parallel. All spaces and maps must of course be given in polynomial-size linear coordinates for the algorithmic conclusion.

## 3. Cross-check by projected bilinear forms

Here is a second way to get exactly the same fiber count using [General, Section 4](General.md). It also accommodates additional named bilinear forms or linear maps.

For arbitrary named vector spaces and bilinear forms between them, including forms on a single space, introduce a primal and dual vertex for each name. A form $C:X\times Y\to k$ gives an arrow $X\to Y^*$ and its transpose $Y\to X^*$. Morphisms are tuples $(a_X,b_X)$ of maps on primals and duals commuting with all arrows, together with an independent scalar augmentation. Exchange primals and duals and transpose each map for the adjoint, keeping the augmentation. This preserves the equations because both arrows are present for each form. Thus Section 1 applies. Unitarity forces $b_X=a_X^{-t}$, so the resulting isomorphisms correspond bijectively to simultaneous bilinear isometries with one primal map per name. A named linear map $C:X\to Y$ can also be required by adjoining both $C$ and $C^t:Y^*\to X^*$ as arrows, so its equation is $a_Y C=C'a_X$.

Use one name $X=k^n$ and a separate name $Z_i=X\oplus X^*$ for every position. Include the linear projection $Z_i\to X$. Equivalently one can introduce another named space paired perfectly with $X$ and pair each projection with that space. On $Z_i$ use just the bilinear form with matrix
$$
            \begin{pmatrix}F_i&I\\I&0\end{pmatrix}
$$
on the source and the corresponding one with $G_i$ on the target. If the comparison on $X$ is $a$, commutation with projection forces the comparison on $Z_i$ to be $\left(\begin{smallmatrix}a&0\\ S_i&d_i\end{smallmatrix}\right)$. The two off-diagonal blocks of the form equation give $d_i=a^{-t}$, and the top-left block is
$$
                  F_i=a^t G_i a+a^t S_i+S_i^t a .
$$
This recovers (2) and (3) independently. In particular the projection on every separate copy is essential to this argument.

The construction permits arbitrary simultaneous bilinear constraints on the original spaces, and tuples of quadratic forms on multiple named spaces. The divisors (3) multiply over names. Prescribed vectors can also be included by requiring $a_Xv=\epsilon v'$ and $b_X^t v'=\epsilon v$ in the morphism equations. For a prescribed covector require $b_X\ell=\epsilon\ell'$ and $a_X^t\ell'=\epsilon\ell$. These equations are closed under composition and adjoint and at unitarity impose exactly the indicated matchings. In particular invertible affine substitutions comparing ordered tuples of **formal** polynomials of degree at most two can be handled by homogenizing to degree two and fixing the last coordinate covector. Such a linear transformation is precisely $\left(\begin{smallmatrix}a&t\\0&1\end{smallmatrix}\right)$ and the homogenized comparison is equivalent coefficient by coefficient.

## 4. Uniformity in the field

Take an explicit binary basis with field operations given by structure constants or an irreducible polynomial. The block models and morphism equations have polynomial dimensions. If necessary a unital algebra given abstractly can be embedded by its regular action. The deterministic bound of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) for decomposition and the residue maps is polynomial in matrix dimension, $\log q$ and the characteristic, with the last parameter equal to two. All factor fields have polynomial binary dimension. Radical powers, the refinement, right generators and the error corrections of [Even](Even.md) use polynomially many operations in these fields and linear systems over them or over $\mathbb F_2$. Inverse squaring is repeated Frobenius.

For clarity, the parts of [Residue](Residue.md) and [Orthogonal](Orthogonal.md) needed for decision, witnesses and counts are uniform here.

* In a quadratic field extension, a norm preimage of a nonzero fixed-field element is its square root in the fixed field. Hermitian normalization and trace equations use linear systems over the fixed field or the prime field. A nonzero trace value can be found by testing a basis. No field enumeration is needed.
* For a nonsingular quadratic form the two-dimensional reductions need only absolute trace, a trace-one element found on a binary basis, and linear equations $z^2+z=c$. Alternating elimination is ordinary basis reduction.
* Only additive images are needed for the lift of the comparison and the order of $L_0$. Thus take the first additive image calculation of [Orthogonal, Sections 3–4](Orthogonal.md), omitting all norm determinant generators. A required involution in a nontrivial relevant factor is an elementary addition, a symplectic transvection, an orthonormal swap or a symmetry in a length-one vector, each in computed coordinates. The separate enumeration for dimension four over $\mathbb F_2$ has constant size. The group order formulas use integers of polynomial bit length.

Thus the determinant calculations depending on fixed $k$ are unnecessary for the uniform decision, search and counting statements. In particular neither enumeration of $k^\times$ nor factorization of its order enters those statements.
