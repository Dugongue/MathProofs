# Intrinsic pivots for three alternating corners and a cubic

Let $K$ be a field. Work with the covariant action of three independent general linear groups on a three-tensor. Ordinary tensor isomorphism asks for a transporter. Special-linear isomorphism prescribes determinant one on each mode. We allow any prescribed triple of nonzero determinants in the given bases.

Write
$$
 U=K^n,\qquad W=(\Lambda^2 U)^*,\qquad
 b=\binom n2,\qquad D=n+b,\qquad n\ge4 .
$$
Let $\Gamma_i$ be supported on $W$ at slot $i$ and on $U$ at the other two slots, in increasing slot order. Its contraction by $W^*=\Lambda^2 U$ is the inclusion $x\wedge y\mapsto x\otimes y-y\otimes x$. Our block in $(U\oplus W)^{\otimes3}$ is
$$
 T=\Gamma_1+\Gamma_2+\Gamma_3+L,\qquad L\in U^{\otimes3}.
$$
Write $F$ for the image of $L$ in $\operatorname{Sym}^3 U$. All cubics are formal polynomials, including over small finite fields. A **split triple-product cubic** has $n=3r$ and in some basis of $U$ is
$$
 F=\sum_{j=1}^{r} c_j x_{3j-2} x_{3j-1} x_{3j},\qquad c_j\in K^\times .
 \tag{1}
$$
Here the variables denote basis vectors, so the polynomial takes arguments in $U^*$. The geometric version of this condition allows the basis over an algebraic closure.

**Theorem.** For each of the following promises on the two inputs, prescribed-determinant comparison reduces deterministically to a single ordinary three-tensor isomorphism instance over $K$.

* One block with arbitrary $L$, if every nonzero element of $K$ has $(n-2)$nd power one. This includes every even $n$ over $\mathbf F_3$.
* One block with geometric triple-product cubic and even $n$, over every field.
* The direct sum of any positive number $s$ of blocks of the same size with split triple-product cubics, over every field. In particular $s$ may grow with $n$ fixed at six.

The input consists of the raw arrays, up to arbitrary independent changes of basis over $K$. The common parameters $n,s$ are given. No decomposition, cubic, or compatible frames are required. The construction uses polynomially many field operations and equality tests, with polynomial bit complexity over the rationals and explicitly represented finite fields. All comparison witnesses remain over $K$. The split case does not require extracting the roots of any split polynomial. The reductions address these families of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). They do not give the general inclusion.

For arbitrary cubics over any field we also give an exact determinant formula with a single remaining determinant on an $n$-space. The method uses rational basis choices on intrinsic subspaces. For the distinction between such choices and monomial-equivariant encoders on an ambient neighborhood, see the [degree-free obstruction](DegreeFree.md).

## 1. The two-slot stabilizer finds the hidden subspace

A block is concise. Contraction with a covector nonzero on $U$ gives a nonzero component with a $W$ on another leg, while the contraction on the annihilator of $U$ is injective by the alternating inclusion.

Use the following elementary fact. For an endomorphism $P$ of $U$, if $(P\otimes I)$ preserves the alternating subspace of $U\otimes U$, then $P$ is scalar. Apply this map to each $e_j\otimes e_k-e_k\otimes e_j$. Vanishing of the diagonal entries gives zero off-diagonal entries of $P$, and skew symmetry then gives equality of the diagonal entries. This uses both conditions also in characteristic two.

Solve the linear equations
$$
 (X_1^{[1]}+X_2^{[2]})T=0 ,
$$
where the superscript indicates the acted-on slot. Each $X_i$ preserves its hidden $U$. Indeed the component with $W$ in positions one and three can arise only by applying the lower-left block of $X_1$ to $\Gamma_3$. Its vanishing forces that block to vanish, since the first legs of the alternating inclusion span $U$. The same argument applies to $X_2$. The components with just $W$ in the first or second position now imply that $X_2|_U$ and $X_1|_U$ are scalars by the elementary fact. They also force the opposite scalars on the respective quotient spaces of the other party. The component with just $W$ in the third position says the two scalars on $U$ sum to zero.

The remaining equation says that the two upper-right blocks produce opposite tensors in $U^{\otimes3}$. Their common range of possibilities is the intersection of the subspaces alternating in slots $2,3$ and in slots $1,3$. This is the image of $\Lambda^3 U$ by signed alternation. Indeed coefficients at repeated indices vanish by the two transposition rules and the zero-diagonal requirements, and coefficients at distinct indices have the prescribed signs. The same argument works in every characteristic. Thus the first projected solution space is
$$
 \mathcal A_1=K I\oplus\mathcal J_1
$$
where the second summand consists of upper-right blocks indexed by $\Lambda^3 U$. Their pairwise products vanish and their images span $U$.

This description is effective without knowing $U$. Write $X=\alpha(X)I+Z$ in this decomposition. For two elements independent modulo $K I$ the identity
$$
 XY\equiv \alpha(X)Y+\alpha(Y)X\pmod{K I}
$$
determines both coefficients. Use a basis modulo $K I$ and $\alpha(I)=1$. Such independent classes exist since $n\ge4$. The sum of the images of the kernel of $\alpha$ gives $U$. Permuting slots gives the three subspaces.

Recall the centroid, consisting of triples whose individual actions on $T$ agree. Applying the same argument to differences of actions shows that the centroid of one block is the local algebra
$$
 K\oplus\Lambda^3 U,\qquad (\Lambda^3 U)^2=0 .
 \tag{2}
$$
Indeed every common alternating three-tensor determines a unique shear at each position producing it. On a direct sum of concise blocks the centroid is the product of the individual centroids. Off-block entries in any one action must vanish by comparing with action on a different slot, since the third slot still records the original block and each individual block is concise. In particular the primitive idempotents recover the unordered summands, and isomorphisms permute them. Compare the general centroid argument of *Direct-sum cancellation and local branches of tensor degenerations*.

## 2. Frames and determinant calibration for one block

Use arbitrary complements to the recovered $U_i$ and write $W_i$ for the quotient at position $i$. The components with one quotient position define intrinsic inclusions
$$
 W_k^*\ \longrightarrow\ U_i\otimes U_j.
$$
After choosing a basis on $U_1$, recover identifications of $U_2,U_3$ with $U_1$ by requiring the corresponding images in $U_1\otimes U_j$ to become alternating. These are linear equations on the identifications. In the hidden bases their solution spaces consist exactly of the scalars by Section 1. Hence any nonzero solution works, and all three images become alternating. Now choose the quotient bases to give precisely the three $\Gamma_i$. In these frames take the remaining component $L$ and project it to $F$.

Write $C_i,C'_i$ for the matrices with columns these adapted frames in the input bases at the source and target. Throughout, replace the requested determinant $t_i$ by
$$
 \tau_i=t_i\det C_i/\det C'_i .
$$

All transporters preserve the $U_i$. Their restrictions must be $\lambda_i A$ with a common $A\in GL(U)$ and scalars $\lambda_i\ne0$. Indeed, preserving the three alternating images gives this by canceling the same invertible map on both legs and applying Section 1. With $p=\prod_i\lambda_i$ their quotient actions are forced to be
$$
 \frac{\lambda_i}{p}\Lambda^2(A^{-t}) .
$$
The resulting cubic equation is $p\,(\operatorname{Sym}^3 A) F=F'$. It also suffices because arbitrary shears at the three target positions add to $L$ the sum of the three subspaces alternating in two slots. This sum is exactly the kernel of the map to the symmetric cube, by the presentation using transposition differences. No product of two shears contributes since no term has two quotient legs.

Since $\det(\Lambda^2 A)=(\det A)^{n-1}$ by triangularization over an algebraic closure, the exact comparison is therefore
$$
 p\,(\operatorname{Sym}^3 A)F=F',\qquad
 \lambda_i^D p^{-b}(\det A)^{2-n}=\tau_i
 \quad (i=1,2,3).
 \tag{3}
$$
One may fix $\lambda_1=1$ by absorbing that scalar into $A$. Over an algebraically closed field one can instead arrange $p=1$ by extracting a cube root. In that case the scalar equations have a solution exactly when
$$
 (\det A)^{3(n-2)}=(\tau_1\tau_2\tau_3)^{-1}.
$$
Indeed choose the first two $D$th roots and fix the third scalar by their product. Over general fields we retain (3) without any root assumption.

The first promise of the theorem removes $\det A$ from (3) outright. For the other promises we derive an explicit square of a determinant.

## 3. Recovering simultaneous frames for split sums

Here assume the third promise. For a single block the preceding procedure suffices. In a general sum one must handle the possibility that the individual primitive idempotents are not available by the allowed field operations. The following procedure works with the full product algebra at once.

Solve the three-slot linear equations
$$
 \sum_{i=1}^3 X_i^{[i]}T=0.
$$
All solutions are block diagonal across the hidden summands by the same support argument as for (2). Within a summand the lower-left blocks $U_i\to W_i$ vanish. To see this take the component with $W$ in slots $i,j$ and contract there with disjoint basis wedges $e_a\wedge e_b,e_c\wedge e_d$. The contribution of the lower-left block at $i$ lies in the span of $e_c,e_d$ in the remaining slot, and is, up to sign,
$$
 (X_i)_{ab,c}\,e_d-(X_i)_{ab,d}\,e_c .
$$
Here the entries indicate the lower-left block. The other contribution lies in the span of $e_a,e_b$. Thus $(X_i)_{ab,c}=0$ for $c$ outside $\{a,b\}$. Next use the two wedges $e_a\wedge e_b,e_a\wedge e_d$ with $d$ distinct from $a,b$. In the $e_d$ direction there is no contribution from slot $j$, so $(X_i)_{ab,a}=0$. Exchanging $a,b$ gives the last required zero.

By the one-quotient components and the elementary fact of Section 1, the restrictions are $Y+a_i I$ with common $Y$ and scalars $a_i$. The action on the quotient at $i$ is minus the dual of the derived exterior-square action of $Y$, minus $(a_j+a_k)I$ for the other positions $j,k$. This follows by applying the sum of the two actions on the alternating inclusion. Projecting the remaining equation onto the symmetric cube shows that the derivation of $F$ by $Y$ is proportional to $F$.

In the basis of (1) every such $Y$ is diagonal. An off-diagonal replacement of a variable in a triple leaves the other pair in the monomial and inserts either a repeated variable or a variable of a different triple. This monomial has only that one source and coefficient a nonzero multiple of the indicated entry. The diagonal derivations killing $F$ include all diagonal arrays with sum zero separately on each triple. They occur as actual three-slot solutions with all $a_i=0$, by the same shear-spanning argument used for (3).

Consequently the commutators of any two projected solutions at position $i$ have image in the sum of the $U_i$ of the blocks, since the two diagonal actions commute on each layer. Their images span that sum. Indeed an arbitrary upper-right block at $i$ occurs in the projected solution space. Its contribution can be canceled by the other two shear slots since two transpositions already generate all permutations, so the corresponding pair of alternating subspaces spans the kernel of projection to the symmetric cube. For any basis vector $e_a$ of $U_i$, choose an elementary shear from a wedge coordinate of a different triple into $e_a$. Use a diagonal derivation supported on the triple of $a$ with value one there and opposite value at another index. Its commutator with this shear gives the shear itself. This works on one summand at a time. The sum of images of commutators, computed on bases, thus finds all three total subspaces without splitting the summands.

Compute the centroid by linear equations. Its image on the first recovered total subspace is a split algebra $E\simeq K^s$ by (2), with square-zero kernel. Lift this image back into the centroid as a unital algebra. To do so start with a linear section and add a linear map into the kernel, imposing the unit and multiplication equations. They are linear since the kernel squares to zero. A solution exists by (2) and is unique, since the standard primitive idempotents of a product of fields have unique idempotent lifts in this commutative extension. Indeed two such lifts $e,f$ have $e(1-f)$ and $f(1-e)$ idempotent in the kernel, so both vanish.

All modes and their recovered subspaces are now free $E$-modules. We can use $E$-bases and take the image of $T$ under the canonical quotient from the ground-field tensor product to the tensor product over $E$. This loses no data here. In the hidden splitting it takes each summand to its corresponding component, with only off-component terms killed. In particular $E$-semilinear comparison over an algebra isomorphism $\pi:E\to E'$ is equivalent to comparison of the original arrays, since every transporter induces such a $\pi$ by centroid conjugation.

Carry out the frame construction of Section 2 over $E$, choosing generators of the free rank-one solution modules for the identifications. The resulting $F$ is a cubic over $E$. Choose an ordered $K$-basis of $E$ and expand the adapted frames using it, in the same order convention at the two endpoints. Use the expanded frames in the definition of $\tau_i$. We also include the single-block geometric case by taking $s=1$. For every case with $s=1$ take $E=K$ with basis $1$.

## 4. A discriminant calculation from the cubic

The following constructions commute with base extension. Inside $\operatorname{End}_E(U)$ generate the unital algebra $R$ over $E$ by the derivations killing $F$, meaning the matrices $Z$ for which the coefficient of $t$ in $(\operatorname{Sym}^3(I+tZ))F$ is zero. After splitting, these are the diagonal matrices with sum zero on each triple. They separate every pair of coordinates even in characteristic two, using the third index in a triple when needed. Hence they generate the entire diagonal algebra. Indeed to isolate a specified point, multiply functions separating it from the other points after scaling and translating each to have values one and zero on the indicated pair.

Thus $R$ is finite étale of rank $n$ over $E$, and $U$ is free of rank one over $R$. Recover the grouping algebra $R_0\subseteq R$ by requiring the three individual slot actions of an element to agree on the polarization of $F$. Use the sum over the six permutations of a cubic monomial in tensor space, with no division. This is well-defined on the symmetric cube. In the split basis (1) each of the six distinct words of a triple has coefficient $c_j$. Hence $R_0$ consists geometrically of the arrays constant on each triple and has rank $r=n/3$ over $E$. These constructions are natural under semilinear equivalence of cubics up to multiplication by a unit of the base algebra.

Choose an $R$-generator $e$ of $U$. The isomorphism $G:R\to U$, $z\mapsto ze$, identifies $U^*$ over $E$ with $R$ by sending $x$ to the functional $ze\mapsto\operatorname{Tr}_{R/E}(xz)$. In these coordinates
$$
 F(x)=\operatorname{Tr}_{R_0/E}\big(c\,N_{R/R_0}(x)\big)
 \tag{4}
$$
for a unit $c\in R_0$. Indeed this is (1) after splitting, in the bases supplied by $e$. The coefficient is recovered over the ground field by
$$
 dF_1(y)=\operatorname{Tr}_{R/E}(cy).
$$
The trace pairing is perfect, as seen after splitting. This argument involves neither division by three nor a choice of roots.

Suppose that in (3) we allow $A:U\to U'$ to be $\pi$-semilinear with $p$ a unit of $E'$. It induces an isomorphism $\phi:R\to R'$ carrying $R_0$ to $R'_0$ by conjugation, and satisfies
$$
 A(ze)=u\,\phi(z)e',\qquad
 p\,N_{R'/R'_0}(u)\,\phi(c)=c'
 \tag{5}
$$
for some unit $u\in R'$. This follows by matching coefficients in (4) after splitting and uses the covariant action on the cubic. Conversely (5) suffices for the cubic equality.

For any of $R,E$ and the primed versions, let $\Delta$ with the appropriate subscript denote the determinant of the trace pairing to $K$ in the chosen ground-field basis. Use any fixed $K$-basis of each $R$. All these determinants are nonzero. Put
$$
 a=\det_K A,\qquad P=N_{E'/K}(p),\qquad
 \epsilon=\det_K\pi,\qquad \Lambda_i=N_{E'/K}(\lambda_i).
$$
So $P=\prod_i\Lambda_i$. In these definitions the $\lambda_i$ are units of $E'$ applied after $A$. The formulas of Section 2 apply componentwise over the splitting, including after a permutation of components. From (5) we obtain
$$
 \epsilon^2=\frac{\Delta_E}{\Delta_{E'}},\qquad
 a^2=\left(
 \frac{\det_K G'}{\det_K G}
 \frac{N_{R'_0/K}(c')}{N_{R_0/K}(c)}
 \right)^2\frac{\Delta_R}{\Delta_{R'}}\,P^{-2r}.
 \tag{6}
$$
Indeed $A=G'\,m_u\,\phi G^{-1}$, where $m_u$ is multiplication. Taking norms down to $K$ in (5) gives $\det_K m_u$. The squared determinants of $\phi$ and $\pi$ are the respective ratios of trace discriminants, by invariance of the trace form.

Write $A=A_0\pi^{\oplus n}$ in the chosen $E$-frames. Its $E'$-linear part $A_0$ has ground-field determinant $a\epsilon^{-n}$. The quotient action in slot $i$ is given by the componentwise application of $\pi$ followed by
$(\lambda_i/p)\Lambda^2(A_0^{-t})$ over $E'$. Taking the ground-field determinant on the subspace and quotient gives the equations
$$
 \epsilon^D \Lambda_i^D P^{-b}
       (a\epsilon^{-n})^{2-n}=\tau_i,\qquad i=1,2,3 .
 \tag{7}
$$
In particular the block permutation contribution is retained even when the blocks are indistinguishable.

### One block, even $n$, geometric cubic

Here $\epsilon=1$ and the right hand side for $a^2$ in (6) substitutes directly into (7), since $2-n$ is even. Retain the actual cubic equation in (3) along with those resulting scalar equations and $p=\prod_i\lambda_i$. This is exact because every actual comparison of cubics induces (5), so its determinant automatically has the required square. We have assumed no surjectivity for a norm of a nonsplit algebra.

### Any number of split blocks

In the split case keep only (6), (7) and $P=\prod_i\Lambda_i$ on nonzero ground-field scalars, adding $\epsilon=1$ if $s=1$. These conditions are necessary by the preceding calculation.

For sufficiency, the possible isomorphisms $E\to E'$ have precisely the determinants specified for $\epsilon$. At least one exists, and for $s\ge2$ a transposition reverses its sign, giving both roots whenever they are distinct. Choose such a $\pi$. Each $\Lambda_i$ lifts to a unit $\lambda_i$ since the split norm is a product of coordinates. Put $p=\prod_i\lambda_i$. There is an isomorphism of the split towers $E\subseteq R_0\subseteq R$ and $E'\subseteq R'_0\subseteq R'$ over $\pi$, by matching the triples. For any such $\phi$ the equation for $u$ in (5) has a solution since it specifies a product in each triple. The resulting $A$ satisfies the cubic equation. Its ground-field determinant has the requested square. To reverse its sign if needed, postcompose $\phi$ with a transposition within one target triple. This keeps $\pi$ and $\phi(c)$ unchanged, so the same $u$ works and the determinant reverses. Thus we obtain the precise $a$ and hence the required three determinants. Section 2 gives the remaining shears. Only existence was used in choosing these split coordinates. The reduction itself never needs the hidden idempotents.

## 5. Cost and conversion to ordinary tensors

We explain how to find the free bases used above. Over a finite étale $K$-algebra $H$ a free module of specified rank can be based by linear algebra. For a nonzero vector $v$, find its annihilator in $H$. If this is zero, $v$ spans a free summand of rank one, as seen over the product of fields, and one continues on the quotient. Otherwise the annihilator and its own annihilator split $H$ into two strictly smaller product algebras with units found by decomposing $1$. Continue in each part and combine. There are at most $\dim_K H$ terminal parts and at most the module rank many quotient steps along any branch. This applies also to spaces of solutions of $E$-linear equations, by writing them first over $K$.

For a bit bound over $\mathbf Q$ one may instead start with a zero tuple of the required length and increase the ground-field rank of the tuple's $H$-span. In any deficient field component one of the entries is redundant there, and some ground-field basis vector has projection outside the current span there. Adding a generic scalar times this vector to that entry increases the rank. All other component ranks persist generically by minors. Thus a ground-field minor witnessing an increase is a nonzero polynomial of degree at most the module dimension over $\mathbf Q$. Trying all positions, basis vectors and positive integers through one more than this dimension finds an increase without any decomposition. The selected tuples have polynomial bit length since only polynomially many small integer additions of the original basis vectors are used.

All other steps use polynomial-size linear algebra, trace pairings and determinants. For an algebra generated by matrices, retain a basis of actual words, closing under multiplication by generators. Their lengths need not exceed the ambient algebra dimension. Their bit lengths over $\mathbf Q$ are polynomial by using a common denominator for the generators. Apart from these word and basis procedures there are a bounded number of successive linear algebra stages, each with the usual minor bounds. Powers of endpoint constants have polynomial magnitude exponents.

The remaining equations involve a bounded number of nonzero scalar variables and monomial equalities. Where (3) retains a cubic comparison, include a space carrying $A$ and its second and third symmetric powers with the bilinear multiplication maps. These force exactly the induced actions since products span. A scalar variable is the unknown multiplier on a line. A specified power $x^j$ for $j>1$ is carried by the top line of $K[t]/(t^{j+1})$ with multiplication, the inclusion of the first line as $Kt$ and the inclusion of the top line as $Kt^j$. Products of line actions use bilinear maps and inverses use pairings into a fixed line with a marked nonzero vector. Forcing a multiplier equal to a known constant uses a vector on the source and the requested multiple on the target. The equation $p\,(\operatorname{Sym}^3 A)F=F'$ uses a marked vector in the tensor product of the $p$ line and the cubic space, with their tensor product map. These choices give a constant number of tensors of order at most three, even for growing exponents. [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14) converts the bounded system to one ordinary three-tensor pair with polynomial size. This proves the theorem.
