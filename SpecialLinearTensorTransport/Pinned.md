# Determinants after fixing the three quotient maps

**Lemma.** Work over each fixed finite field $k$, including characteristic two. Let $T$ be a trilinear form on $V_i=W_i\oplus U_i$ for $1\le i\le3$ with $T(W_1,W_2,W_3)=0$. Give the corresponding data on $T'$ and prescribe the three invertible quotient maps $V_i/W_i\to V'_i/W'_i$. Then deterministic polynomial time with **one ordinary TI feasibility query** suffices to recover the full set of simultaneous determinant triples of comparisons preserving the subspaces and inducing the prescribed maps. No dimensions, ranks or symmetries are restricted.

This is a written proof. The reduction keeps the ground field. Use $T'(f_1x_1,f_2x_2,f_3x_3)=T(x_1,x_2,x_3)$ and identify the quotient spaces by the prescribed maps. Choose bases accordingly and restore all known basis-change factors at the end. We assume the corresponding dimensions agree, rejecting otherwise.

## 1. Why the top term can be discarded after feasibility

Test existence of a comparison with the prescribed conditions. This is an ordinary TI query by including inclusions, quotient projections and the pinned quotient bases. Omit zero spaces and their marks. Pin a basis by its first vector and a forward shift. These are a constant number of tensors of order at most three, so [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) applies. Return the empty set on failure.

Classify the remaining terms of the form according as one, two or three inputs come from $U_i$, calling them leading, middle and top terms. Let $G$ be the group of triples of upper block triangular maps of the source inducing identity on the quotients. The subspace of pure top forms is fixed pointwise by $G$. Hence on the subgroup preserving $T$ modulo top forms the difference $T\circ g-T$ is an additive homomorphism. Its image is a group of characteristic-primary order. Consequently the subgroup preserving all terms has exactly the same determinant image, since $(k^\times)^3$ has order prime to the characteristic. More explicitly every element has a power in the kernel with unchanged determinant, by choosing an exponent divisible by the characteristic and congruent to one modulo $q-1$.

Because a full comparison exists, it translates both source groups to their respective cross-comparison sets. Thus the determinant set is unchanged by forgetting the top term. This use of feasibility is essential.

## 2. Encoding the middle term as a distinguished vector

For each pair $i,j$ and each basis vector of the remaining $U$ space, the leading term gives a bilinear form on $W_i,W_j$. Form a diagram with the six vertices $W_i,W_i^*$ and arrows in both directions $W_i\to W_j^*$ and $W_j\to W_i^*$ defined by that form and its transpose. Here the dual vertices are initially independent. A diagram morphism $f:T\to T'$ is a tuple of six linear maps $(a_i,b_i)$ on the primal and dual vertices commuting with all arrows. The adjoint $f^*:T'\to T$ exchanges the primal and dual maps and transposes each. This is an involution reversing products, since both arrows were included. Invertible morphisms with $f^*f=1$ have precisely $b_i=a_i^{-t}$ and implement comparisons of the leading terms.

Let
$$
 C_T=\bigoplus_{i<j}\operatorname{Hom}(U_i\otimes U_j,W_l^*),
 \qquad l\notin\{i,j\}.
$$
This is the space of middle terms. Define $\Phi_T: \bigoplus_i\operatorname{Hom}(U_i,W_i)\to C_T$ by inserting one shear into the leading terms. In the component $ij$ at $(u_i,u_j)$, evaluated at $w_l$, it is the sum of the terms with $(s_i u_i,u_j,w_l)$ and $(u_i,s_j u_j,w_l)$ in their respective slots. In particular the image is linear. Put $D_T=C_T/\operatorname{im}\Phi_T$ and let $m_T$ be the middle term's class there. The arrow equations imply that applying $a_i$ to each shear and $b_l$ to each middle output intertwines the two $\Phi$ maps. Every diagram morphism thus induces a map $D(f):D_T\to D_{T'}$, linearly and compatibly with composition.

For a unitary morphism $f$, the condition $D(f)m_T=m_{T'}$ is exactly the possibility of matching the middle terms by some shears. Indeed the diagonal map acts on middle outputs by the indicated inverse transposes, and with the leading terms fixed the target shears add exactly $\operatorname{im}\Phi_{T'}$. There is no quadratic middle contribution because the triple restriction to the $W_i$ vanishes. The shears have determinant one.

For each ordered pair of the two objects, including self pairs, form the linear space of pairs $(f,\epsilon)$ satisfying
$$
 D(f)m_T=\epsilon m_{T'},\qquad D(f^*)m_{T'}=\epsilon m_T,\qquad\epsilon\in k.
$$
Use componentwise composition, multiplying the scalars, and let $*$ fix the scalar. These spaces are closed under composition and adjoint, with identities $(1,1)$. We call $\epsilon$ the augmentation. The desired maps modulo the top term are precisely their unitary isomorphisms of augmentation one. The slack scalar is retained even if the marked vectors vanish.

## 3. A linear refinement in characteristic two

In odd characteristic proceed directly to Section 4. In characteristic two repeat the following operation on **all four spaces simultaneously**. In each current endomorphism algebra $R$ write
$$
 \operatorname{Alt}(R)=\{v+v^*:v\in R\}.
$$
For a map $x$ from one object to another retain it only if in the current source and target endomorphism algebras, respectively,
$$
 x^*x-\epsilon(x)^2 1\in\operatorname{Alt}(R_{\rm source}),
 \qquad xx^*-\epsilon(x)^2 1\in\operatorname{Alt}(R_{\rm target}).
 \tag{1}
$$
These tests are linear after taking field square roots of scalar equations modulo the indicated subspaces. Indeed the cross terms are alternating and the remaining coordinates are linear combinations of squares. The field is perfect.

The spaces stay closed under composition. For example the first error for $yx$ is
$$
 x^*(y^*y-\epsilon(y)^2 1)x+\epsilon(y)^2(x^*x-\epsilon(x)^2 1),
$$
and conjugation takes alternating elements to alternating elements. The second test follows by adjoints. Identities and all augmentation-one unitary maps survive. Every strict step decreases the sum of four dimensions, so stabilization takes polynomial time. At stabilization (1) is true using the final algebras on the right. This last fact is needed in Section 5.

## 4. A linear reference map and determinant coordinates

Let $R$ be the final source endomorphism algebra, $J$ its radical, and $M$ the final source-to-target space. Feasibility gives an unknown unitary isomorphism $u$ of augmentation one. Thus $M=uR$ as a right module, with this identification bijective. Compute a right generator $Q$ by linear algebra. Namely decompose
$$
 R/J=\prod_i R_i,\qquad R_i=\operatorname{Mat}_{t_i}(F_i).
$$
Here and below use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), deterministic in fixed characteristic. The right module $M/MJ$ is regular. On factor $i$ take an $F_i$-basis $w_1,\ldots,w_{t_i}$ of the image of the first diagonal matrix unit acting on the right. Then $\sum_j w_j e_{1j}$ generates that component by multiplication with matrix units. Lift the sum of these generators to $M$. It generates by nilpotence of $J$, so $Q=u b$ for a unit $b\in R^\times$. Scale $Q$ so its augmentation is one.

Write $D=Q^*Q\in R^\times$. Every desired diagonal comparison has form $Qb$ with
$$
 \epsilon(b)=1,\qquad b^* D b=1. \tag{2}
$$
There is at least one solution. The involution on $R$ preserves $J$ and permutes its simple factors in orbits of size at most two. The augmentation picks one fixed factor $k$, with $b_i=1$ there.

Set $z_i=N_{F_i/k}(\det_{F_i} b_i)$. On any primal vertex $W$, its comparison determinant is
$$
 \det Q_W \prod_i z_i^{m_{Wi}},
$$
where $m_{Wi}$ is the multiplicity of the simple column module of factor $i$ on the radical layers $J^a W/J^{a+1}W$ added over $a$. These integers are computed by matrix units and dimensions. Radical units contribute one. We next determine the exact possible norm coordinates in (2).

## 5. Exchanged factors, including the lifting argument

If $i,j$ are exchanged, the norm coordinates satisfy
$$
 z_i z_j=N_{F_i/k}(\det D_i)^{-1}. \tag{3}
$$
Indeed the anti-isomorphism is transpose followed by a field identification and inner conjugation, as follows by aligning the field and then the matrix units. We show that arbitrary changes $(z_i,z_j)\mapsto (c z_i,c^{-1}z_j)$ occur independently through right multiplication by unitary elements of augmentation one. A lift of quotient isometries is not assumed.

Lift a rank-one diagonal matrix unit of $R_i$ supported on that factor to an idempotent $e\in R$. One can start with any lift and iterate $x\mapsto 3x^2-2x^3$, which squares the ideal of idempotency errors and preserves the residue. In particular $\epsilon(e)=0$. Both $e^*e$ and $ee^*$ are in $J$. We need
$$
 e^*e=v+v^*,\quad v\in e^* R e,\qquad
 ee^*=w+w^*,\quad w\in e R e^*.
$$
In odd characteristic take the halves. In characteristic two use (1) and sandwich the respective witnesses by $e^*,e$ or $e,e^*$. Both corner spaces lie in $J$ because the residual idempotents are on different factors.

Find $x\in e^* R e$ by iterating from zero
$$
 x=-v-x^* w x.
$$
This stabilizes after polynomially many steps since differences in $J^a$ map to differences in $J^{a+1}$ and $J$ is nilpotent. Now $z=e+x$ satisfies $z^*z=0$. Indeed $e^*x=x$, $x^*e=x^*$ and $x^*x=x^*ee^*x$, so adding the fixed-point equation to its adjoint cancels all terms. Applying the same construction to $e^*$ gives $z'$ with $z'^*z'=0$, $z'\equiv e^*\pmod J$. We have $z=ze$ and $z'=z'e^*$, so $z'^* z$ is a unit in $eRe$ with residue $e$. Put
$$
 P=z(z'^*z)^{-1}z'^* .
$$
This is an idempotent lifting the prescribed matrix unit, with $P^*P=PP^*=0$ by the two isotropy equations.

Lift any nonzero element of $F_i$ to a unit $t$ of the corner $PRP$ by nilpotence. Then
$$
 t+(t^{-1})^*+(1-P-P^*)
$$
is unitary, has augmentation one, and acts on the two residual factors by that one diagonal value and its transported reciprocal, leaving the others unchanged. Surjectivity of finite-field norm proves the asserted freedom in (3).

## 6. Fixed factors and assembly

On any fixed factor other than the augmentation the involution induces a field automorphism $\sigma$ of order dividing two. Consequently
$$
 z_i^2=N_{F_i/k}(\det D_i)^{-1}.
$$
In characteristic two this determines $z_i$ uniquely. If $\sigma$ is nontrivial, with fixed field $F_0$, then $\det b_i\,\sigma(\det b_i)=(\det D_i)^{-1}$ and hence $z_i=N_{F_0/k}((\det D_i)^{-1})$. Existence in (2) ensures consistency.

In odd characteristic with trivial $\sigma$, write $x^*=H^{-1}x^t H$ by the matrix-unit argument, solving the intertwining equations for $H$. Any nonzero solution is invertible by simplicity of the column module. The involution identity makes $H$ symmetric or skew-symmetric. The equation is $b_i^t H D_i b_i=H$.

* In the skew-symmetric case $HD_i$ is alternating since $D$ is self-adjoint. Thus $\det b_i=\operatorname{Pf}(H)/\operatorname{Pf}(HD_i)$ by the Pfaffian congruence identity. Both values are computable by alternating elimination.
* In the symmetric case take both square roots of $(\det D_i)^{-1}$ in $F_i$ and their norms. The roots can be found deterministically by finite-field factoring in fixed characteristic. Both signs occur before taking norms. Indeed a reflection in a vector of nonzero $H$-length is a quotient isometry of determinant $-1$, taken to be identity on all other factors. To lift it, choose any unit lift $y$ of this quotient element. Let $a=y^*y-1\in J$. Replace $y$ by $y(1-a/2)$. Its new error lies in the square of the current error ideal, since $a=a^*$. Iteration reaches a unitary lift by nilpotence, keeping augmentation one and the given residues.

This lists exactly the allowed coordinates on every orbit of factors. All stated variations are independent because the lifts affect no other residues and can be multiplied. A reference solution of (2) need never be computed. Map the choices of each orbit to triples by the multiplicity formula of Section 4 and accumulate setwise products in the constant-size group $(k^\times)^3$. Include the reference determinants, quotient determinants and basis changes. Section 1 identifies the resulting set with the actual full answer. This completes the proof.

**Using the lemma when only the subspaces are fixed.** If the three subspaces have been aligned but their quotient comparisons are free, pin quotient basis images one at a time by ordinary TI feasibility. The source self-comparisons fixing the preceding vectors form a subgroup. For every feasible image of the next vector in that subgroup, complete one feasible set of quotient images greedily. Use the lemma for each such representative, for the subgroup fixing the whole quotient bases, and for one completed source-to-target task if one exists. The representatives and final stabilizer generate the source group by successive coset decomposition. Their determinant tuples generate the source image, which one attained cross tuple translates to the answer. The number of tasks is bounded by a sum of orbit sizes plus two. With total quotient dimension $s$ the time and query count are $q^{O(s)}\operatorname{poly}(N)$. Empty quotients simply require no pins.
