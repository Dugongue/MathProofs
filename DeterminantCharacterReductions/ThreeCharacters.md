# One three-tensor carrying three arbitrary determinant characters

Let $F=\mathbb F_q$, $m=q-1$. A system consists of named based spaces and an explicit list of tensors of bounded order, allowing dual factors. One comparison uses one invertible linear map per name simultaneously throughout the list. This includes fixed data and tied copies of maps. For two systems of matching signature let $\mathcal D$ be the set of joint determinant tuples of their comparisons. Take any three products of powers of these determinants, written as a homomorphism
$$
 L:(F^\times)^r\longrightarrow(F^\times)^3
$$
for $r$ roles. We allow dependent characters, including trivial ones, and integer exponents encoded in binary.

**Theorem.** There is a deterministic construction of two ordinary covariant three-tensors whose set of transporter determinant triples is **exactly** $L(\mathcal D)$. It preserves emptiness. Each original comparison lifts with its prescribed triple and every output comparison yields one original comparison accounting for all three values. The construction is polynomial in the explicit input length and $q$, hence polynomial for every fixed finite field. It works in characteristic two and for nonsquarefree $m$. It uses no root extraction. Fixed offsets in any of the three answers can be incorporated by a diagonal change on the target tensor.

The construction extends the [ternary compiler](../TensorSignChain/RetainedSigns.md) and complements the [single-character construction](../TensorDeterminantProfileMethods/TruncatedCornerCharacters.md). Replacing two by $q-1$ directly in the ternary proof can introduce independent scalar actions on the auxiliary module summands with nontrivial determinant. We use a module whose endomorphisms are only scalars. Quotient maps with a whole summand as kernel neutralize both left and right units and their own marker scalars.

## 1. Preparing the three characters

Denote the desired three output values by $x,y,z$. Use three roles with determinants
$$
 a=(xyz)^{-1},\qquad b=xz,\qquad c=yz.
$$
They satisfy
$$
 ((ac)^{-1},(ab)^{-1},abc)=(x,y,z).
$$

Adjoin these as named direct sums of original roles, using exponents reduced modulo $m$ and marking the individual inclusions. A fixed line can always be included to keep a sum nonempty. All marks may be put into the form of bilinear maps $\phi_t:V_i\times V_j\to V_k$. Indeed use a scalar role $V_0=F$ with its multiplication to fix it, evaluation into that role to force duals, tensor product maps to build longer words, and scalar arguments for vectors and linear maps. At bounded order all these products have polynomial dimension. In particular the procedure applies to ordinary TI pairs directly.

Pad each nonscalar role by fixed lines to positive dimension $n_i\equiv1\bmod m$, extending existing operations by zero and marking the injections and projections for every new coordinate. This does not alter any role determinant. Include enough extra named copies of roles by identity maps that the product of the determinants of **all** roles equals $a$. Namely take each unselected nonscalar role with total multiplicity $m$, keeping just the selected $a$ role once. The three selected roles have distinct names. Add fixed lines as roles so the number of roles including $V_0$ is divisible by $m$. In the following construction every role participates in some input position of a gate, by adjoining zero maps as needed. In particular use one gate with first input the $b$ role, and one with second input the $c$ role.

## 2. The algebra

Use vertices $O,P$ and a private vertex $M_t$ for each gate. The corner $v\to w$ means $e_v R e_w$ and products follow path order. Fix
$$
 h=2m,\qquad W=\bigoplus_i V_i,\qquad \ell=j_0(1)
$$
with $j_i$ the standard inclusions in $W$. Use $W$ at $O\to P$. At $O\to M_t$ and $M_t\to P$ use respectively
$$
 A_t=\bigoplus_{s=1}^{h-1} F e_{ts}\oplus V_i,\qquad
 B_t=\bigoplus_{s=1}^{h-1} F f_{ts}\oplus V_j .
$$

All three corner dimensions are multiples of $m$. The products into $W$, for all anchor choices and vectors $u\in V_i,v\in V_j$, are
$$
 e_{ts}f_{tl}=\ell,\qquad u f_{tl}=j_i(u),\qquad
 e_{ts}v=j_j(v),\qquad uv=j_k\phi_t(u,v).
$$
Each $A_t$ has $h$ specified summands, including its last one. For **each** summand $D$ add a private sink $p_D$, a line $M_t\to p_D$ and the quotient $A_t/D$ at $O\to p_D$. Multiplication by that line is the quotient map times the scalar. For each summand of $B_t$ add a private source, a line into $M_t$ and a quotient ending at $P$, with the mirrored multiplication. Each quotient has dimension $-1\bmod m$. Use the ordered complementary summands as its basis.

At each vertex use a diagonal corner $F[t]/(t^{N_v})$ with all lengths distinct positive multiples of $2m$. Only the residue acts on off-diagonal corners. Give every unlisted product of off-diagonal spaces value zero. These operations are associative: all triple products of off-diagonal elements vanish on both associations and the diagonal actions are compatible. The radical $J$ is the sum of the off-diagonal spaces and the positive diagonal powers, by nilpotence and the split quotient.

Every row dimension $\dim e_vR$ and column dimension $\dim Re_v$ is zero modulo $m$. Indeed each private vertex contributes a line and its quotient to the relevant sum there. Each middle vertex receives $h$ extra lines and sends out $h$ extra lines. At $O,P$ the extra quotients occur in lists of length $h$, all of dimension $-1\bmod m$. Hence **every** left or right regular unit action has determinant one. This follows first for a diagonal list of residue scalars by those dimensions, then for $1+J$ by unipotence.

## 3. All algebra comparisons

An isomorphism $\phi:R\to R'$ carries the ordered vertices to their counterparts after conjugation by a radical unit. Indeed it permutes the quotient idempotents, lifts congruent to a complete orthogonal family can be matched by the sum of corresponding idempotent products (one modulo the radical), and distinct corner lengths then force the vertex permutation to be trivial. This normalization is determinant-neutral.

Each of the $h$ summands in a gate space is recovered as an individual quotient kernel. Thus maps between the gate spaces respect all summands. The anchor products force all $e_{ts}$ for fixed $t$ to have the same multiplier $\alpha_t$, and all $f_{tl}$ to have one multiplier $\beta_t$, with $\alpha_t\beta_t=\lambda$ independent of $t$ by the common $\ell$. The mixed products force the $W$ map to be $\bigoplus_i \lambda g_i$ with $g_0=1$, the maps on the variable summands of $A_t,B_t$ being $\alpha_t g_i,\beta_t g_j$. Finally the variable products give precisely
$$
 \phi'_t(g_i u,g_j v)=g_k\phi_t(u,v).
$$
Thus one genuine system comparison accounts for all gates. Conversely use any system comparison with all scalar multipliers one, the induced quotient maps and identity diagonal maps.

A diagonal automorphism with linear coefficient $\rho$ has determinant $\rho^{N_v(N_v-1)/2}=1$. At each gate let $H$ be the comparison on $A_t$. A quotient marker with line multiplier $\gamma_D$ acts on $A_t/D$ by $\gamma_D$ times the induced quotient map. Counting both its line and quotient, the $\gamma_D$ power vanishes modulo $m$. Multiplying over all markers and including $H$ itself gives
$$
 \det H\prod_D\det(H\bmod D)=(\det H)^h=1.
$$
The same holds for $B_t$. Only $W$ contributes to the algebra determinant and its dimension kills $\lambda$. Therefore $\det\phi=a$.

## 4. Two determinant modules

For the $b$ role use its selected $A=A_t$ to define a left module $L_b$. Put $F^m$ at $M_t$, $A$ at $O$ and zero elsewhere. On $F^m$ take $h$ nonzero linear forms $\ell_D$, one per summand of $A$, including all coordinate forms and their sum. Fill spare places by repeats. For $m=1$ all forms can be the coordinate. The arrow action is
$$
 (u_D)_D\cdot p=(\ell_D(p)u_D)_D .
$$
All other off-diagonal spaces and positive diagonal powers act by zero. This defines a module since products from $J^2$ cannot reach the chosen arrow.

Its endomorphism ring is $F$. Indeed an endomorphism on $F^m$ must preserve the kernel of each $\ell_D$, so its dual acts by scalars on the coordinate lines and on their sum vector. Hence it is scalar, and the arrow images span $A$, forcing the same scalar there. Unit actions on this module have determinant one, since both vertex dimensions are multiples of $m$.

For a normalized comparison $\phi$ the identity on $F^m$ and the arrow comparison on $A$ define a $\phi$-semilinear comparison to the target module. Its determinant is $b$ since $\dim A$ kills $\alpha_t$. For the $c$ role use the mirrored right module $L_c$ with $F^m$ at $M_t$, $B_t$ at $P$, and arrow action given by the same formula on the right. Its determinant is $c$. Undoing normalization uses a radical unit, without changing determinants.

Choose a multiple $l$ of $m$ strictly above $\dim R$. Put
$$
 M_b=R^{\oplus l}\oplus L_b,\qquad M_c=R^{\oplus l}\oplus L_c
$$
on the left and right respectively. Regular summands contribute determinant one to the reference comparisons, using $l$ copies of $\phi$. Units still act with determinant one.

Every module automorphism here has determinant one. Decompose the regular copies into the projectives at vertices. Each has dimension a multiple of $m$ and local endomorphism ring with residue field $F$. These properties hold also for the additional indecomposable just constructed. By the usual Krull–Schmidt description, modulo the radical of the endomorphism ring one has a product of matrix rings over $F$ on the multiplicities of the distinct isomorphism types. Indeed distinct indecomposables give nonisomorphic primitive summands and their diagonal residue rings are $F$. Each multiplicity matrix lifts by scalar blocks with determinant raised to the dimension of its indecomposable. The remaining radical unit is unipotent. This proves the assertion even if a type is repeated. Any other $\phi$-semilinear comparison differs from the reference by such an automorphism.

## 5. The tensor comparison

Take the bilinear map
$$
 (R\oplus M_c)\times (R\oplus M_b)\longrightarrow R\oplus M_b\oplus M_c,\qquad
 ((r,u),(s,v))\longmapsto (rs,rv,us).
$$
The module subspaces on both inputs are intrinsic. Contraction there has rank at most $\dim R$. A nonzero algebra component acts on the opposite regular copies with rank at least $l$. The two module summands on the output are recovered separately by taking the corresponding product spans. Pass to the three quotients to obtain an isotopy of the algebra products. By evaluating at the two units the maps on the quotients are
$$
 r\mapsto U\phi(r),\qquad s\mapsto \phi(s)V,\qquad
 t\mapsto U\phi(t)V
$$
for one algebra isomorphism $\phi$ and units $U,V$ of $R'$. Indeed $U,V$ are the images of the respective units, their multiplications are surjective by the isotopy identity, and stripping these multipliers makes all three maps equal and multiplicative.

If $H_b$ is the input map on $M_b$, multiplication by the first input unit shows the output map there must be $U H_b$. The general product then gives $H_b(rv)=\phi(r)H_b(v)$. Likewise the map $H_c$ on $M_c$ satisfies $H_c(us)=H_c(u)\phi(s)$, with output map $H_c(\cdot)V$. Extra shears from quotient spaces into subspaces do not affect these identities or the determinants. The bilinear input maps therefore have determinants $ac,ab$, and the output map has determinant $abc$. Conversely a system comparison extends by the displayed constructions with zero shears and $U=V=1$.

Dualizing both input maps for covariant tensor coordinates yields exactly the claimed triple. All sizes are polynomial: use consecutive multiples of $2m$ for the tags and the first admissible $l$. The tensor is concise by the unit and the two module actions. Its three dimensions are multiples of $m$.

## 6. Why this does not remove the last determinant

The compiler retains three characters of one comparison, or of independent comparisons by using disjoint names. It has no step that forces the resulting scale to equal one inside ordinary TI. The equivalence of the ordinary and special-linear decision classes remains a separate question. For the underlying notation see [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).
