# Similar nilpotents with universal joint invariant schemes

The cyclic block method leads to a five-layer construction that retains simultaneous similarity, exact Polynomial Calculus degree, and the entire common invariant-subspace functor. The individual matrices are similar nilpotents. Every scalar linear combination is nilpotent, and the unmarked two-slice pencil has a fixed special-linear strict-equivalence class.

## 1. The five-layer construction

Let $F$ be any field, let $E$ be a nonzero finite-dimensional $F$-space, and take $D,L\in\operatorname{End}_F(E)$ with $D$ invertible. Fix $d\ge5$ and write $\iota_i:E\to E^d$ for layer $i$, numbered from $0$ to $d-1$. Let $A$ be the forward shift, and let $N$ kill every layer except the last, on which
$$
 N\iota_{d-1}=\iota_0 D+\iota_1 L.
$$
Set $C=NA-AN$. For a nonzero scalar $\epsilon$ put $B=A+\epsilon C$. The nonzero columns of $C$ are
$$
 C\iota_{d-2}=\iota_0D+\iota_1L,\qquad
 C\iota_{d-1}=-\iota_1D-\iota_2 L.
 \tag{1}
$$
Since $d\ge5$, its output layers are disjoint from its input layers, so $C^2=0$. Also $N^2=NAN=0$. Thus for any $t$,
$$
 A+tC=(1+tN)A(1-tN).
 \tag{2}
$$
In particular, $B$ is similar to $A$, by a determinant-one shear. Over a normed field $\|B-A\|$ can be made arbitrarily small.

Every scalar combination $xA+yC$ with $x\ne0$ has Jordan type $(d^{\dim E})$. For $x=0$ and $y\ne0$ it has square zero and rank $2\dim E$, by the two invertible leading blocks in (1). This profile holds over every extension field, independently of $D,L$.

## 2. Recovery of the entire common invariant-subspace functor

Use any commutative $F$-algebra $R$ as base. All matrices and layers below are extended to $R$. Define
$$
 M=(LD-DL)D^{-2},\qquad H=-L^2D^{-2},\qquad
 T=1+A\overline M+A^2\overline H ,
$$
where a bar acts by the indicated matrix in every layer. The map $T$ commutes with $A$ and is invertible, since the two added terms raise layers. We claim that the common invariant $R$-submodules of $A,B$ are precisely
$$
 T(U^d),\qquad U\subseteq E_R\text{ stable under }D,L .
 \tag{3}
$$
For such $U$, the maps $D^{-1},M,H$ preserve $U$ because $D^{-1}$ is a polynomial in $D$ over $F$. Thus $T(U^d)=U^d$, and invariance follows from (1).

Conversely, let $W$ be common invariant, so it is stable under $A,C$. Put $U=\{u : \iota_{d-1}u\in W\}$. By (1), $A^{d-2}C\iota_{d-1}=-\iota_{d-1}D$, so $U$ is stable under $D$ and $D^{-1}$. Directly from (1),
$$
 C A^{d-3} C\iota_{d-1}
 =-\iota_0D^2+\iota_1(DL-LD)+\iota_2 L^2.
$$
Composing with $-D^{-2}$ gives $T\iota_0$. Hence $W$ contains $T(U^d)$ by applying the powers of $A$. To show equality, remove a vector's layer coordinates successively in the $T$-basis. If the first $j$ coordinates have been removed, applying $A^{d-1-j}$ shows the next coordinate belongs to $U$. Subtract $T\iota_j$ of that coordinate and continue. Thus $W=T(U^d)$.

Now take $T^{-1}CT$. Its layer-$0$ output on input layer $d-3$ equals $DM$, since $T\iota_{d-3}=\iota_{d-3}+\iota_{d-2}M+\iota_{d-1}H$. Hence $MU\subset U$. Its layer-$2$ output on input layer $d-1$ equals $MD-L$, since $T^{-1}$ subtracts $M$ times the preceding layer from layer $2$ for this vector. It follows that $LU\subset U$. This proves (3). In fact the invariant submodules are the literally repeated submodules $U^d$ in the given coordinates.

A rank-$k$ invariant subbundle and its quotient are locally free. By (3) they split into repeated copies of $U$ and $E_R/U$. Taking the first layer shows each of these is a direct summand and locally free, so the ranks are multiplied by $d$. Conversely any invariant subbundle of $E_R$ gives one of $E_R^d$. These natural inverse maps show
$$
 \operatorname{Gr}_{dr}(A,B)\cong\operatorname{Gr}_{r}(D,L)
 \quad\text{over }F
 \tag{4}
$$
as schemes. The other ranks have empty common invariant Grassmannians. The equations above work over nonreduced bases.

## 3. Transporters and exact proof degree

An $R$-linear intertwiner for the shifts on $E_R^d,(E'_R)^d$ has the unique form $\sum_{i=0}^{d-1}A'^i\overline{X_i}$ for maps $X_i:E_R\to E'_R$, since its values on layer $0$ determine every other column. Let the target difference operator use $D',L'$ with $D'$ invertible, and use the same nonzero $\epsilon$. Comparing $X C=C'X$ on each input layer $j\le d-3$ gives $D'X_{d-2-j}=0$ from layer $0$. This kills $X_1,\ldots,X_{d-2}$. The layer-$1$ equality on input layer $0$ then gives $D'X_{d-1}=0$. On the remaining columns the equalities are exactly
$$
 X_0D=D'X_0,\qquad X_0 L=L'X_0.
$$
Thus every intertwiner is literally $I_d\otimes X_0$, uniquely. This identifies transporter schemes and stabilizers under arbitrary base change and preserves compositions. In particular an encoded simple pair over $\mathbb C$ generates the full matrix algebra, by Burnside's theorem.

There is also equality of the minimum ordinary Polynomial Calculus refutation degree for the two literal similarity systems over any field. Use the intertwiner equations on $X$ with named two-sided inverse $Y$. Restricting $X,Y$ to $I_d\otimes X_0,I_d\otimes Y_0$ maps encoded constraints to original constraints or scalar multiples of them, and does not increase degree. In the other direction, the linear equations on the encoded $X$ have the same generator span as the linear constraints expressing $X=I_d\otimes X_{00}$ and the two original intertwiner equations on $X_{00}$. This follows from the computed equality of their kernels over the field. In the $(0,0)$ block of $XY$ and $YX$, remove all off-diagonal terms using those linear constraints multiplied by entries of $Y$. The resulting inverse equations for $X_{00},Y_{00}$ cost degree two. Now replay any original proof with $X_0,Y_0$ replaced by these blocks. Every refutation has degree at least two, because the linear equations are homogeneous. The two degree inequalities give equality. This is a degree-preserving encoder for the stated literal systems.

## 4. Every unmarked two-slice pencil lies in one strict orbit

Write $n=\dim E$. The pencil is $xA+yC$, which differs from the ordered slices $(A,B)$ by one fixed invertible slice change when $\epsilon$ is fixed. On the chart $x=1$, (2) gives polynomial unimodular equivalence to $A$. Thus the normal rank is $(d-1)n$, and there are no regular elementary divisors on this affine chart. Its right kernel over $F[y]$ has basis
$$
 \iota_{d-1}u+y(\iota_0Du+\iota_1Lu),
$$
over any basis $u$ of $E$. Its left kernel has rows $v\pi_0-yvD\pi_{d-1}$, for any dual basis rows $v$, where $\pi_i$ extracts layer $i$. Both degree-one leading coefficient matrices are injective in their basis coordinates, because $D$ is invertible. Any polynomial kernel vector with polynomial coordinate vector of degree $m$ in either basis therefore has degree $m+1$. This proves that all $n$ left and right minimal indices are exactly one.

The singular part has total size $3n$ by $3n$ and contributes rank $2n$ at every nonzero scalar pair. The pencil at $x=0,y=1$ is $C$ of rank $2n$, so the regular part vanishes there. There are $(d-3)n$ remaining regular rows and columns. Each regular elementary divisor is at $x=0$, and vanishing at that point forces each elementary block to have size one. The regular part is consequently $(d-3)n$ copies of the one-dimensional block $x$. The Kronecker classification over $F$ now makes the strict-equivalence type independent of $D,L$.

In fact the orbit under left and right special-linear matrices is independent of $D,L$. In the displayed Kronecker form, an individual $1$-by-$2$ singular block and an individual $1$-by-$1$ regular block can each be stabilized by scaling all its rows by $u$ and all its columns by $u^{-1}$. The two determinant exponent pairs $(1,-2)$ and $(1,-1)$ form a basis of $\mathbb Z^2$. Thus the stabilizer realizes any pair of determinants in $F^\times$ by these two scalings, and corrects both determinants of a strict equivalence. The argument is valid over finite fields as well.

When the identity slice is included and marked, normalization of its left and right transporters recovers simultaneous similarity. The proof degree above refers to the normalized literal intertwiner system. The two unmarked slices alone have this one strict orbit even when the stable-subspace schemes and transporter schemes of the resulting ordered matrix pairs vary.

## 5. Norm-local universality at quasinilpotents

**Theorem.** Let $\mathcal A$ be a simple unital infinite-dimensional complex AF algebra presented as the norm closure of an increasing sequence of finite-dimensional stages. For every quasinilpotent $a\in\mathcal A$, every $\eta>0$, and every finite-type projective complex scheme $X$, there are a stage, two matrices $A,B$ in it, and an integer $k>0$ such that
$$
 \max(\|A-a\|,\|B-a\|)<\eta,\qquad
 \operatorname{Gr}_k(A,B)\cong X.
$$
The Grassmannian uses one defining representation of each matrix summand. The two matrices are nilpotent and are similar in the stage by a determinant-one shear in each summand. Their difference has square zero, and every scalar combination is nilpotent. Thus these approximations apply, in particular, to any of the transitive quasinilpotent generators in the first round or in the companion AF result.

First use the projective-to-quiver construction and dimension encoding of the [first round](https://github.com/Dugongue/MathProofs/blob/77e4145d8ad332b3f99850e30595b7e0abf7b59b/InvariantSubspaceCrossovers/ProjectiveSchemeUniversality.md). On the direct sum $E$ of all its vertex copies, let $D$ be scalar on each copy with distinct nonzero scalars for different copies, and let $L$ have the quiver arrows as its off-diagonal blocks. The projectors from $D$ first split a common invariant subbundle into vertices. Its invariance under $L$ is exactly arrow compatibility. The prescribed total dimension uniquely fixes the dimension vector by the parity and radix argument of that construction. Consequently $\operatorname{Gr}_r(D,L)=X$ for the prescribed $r>0$, also over nonreduced bases. Set $n=\dim E$.

Approximate $a$ by a finite-stage nilpotent $a_0$. Indeed a sufficiently close approximation has spectrum in a small disk by upper semicontinuity, and removing the diagonal in Schur form of every summand gives a nilpotent within the disk radius. At a stage with a summand of size $d\ge5$, perturb that summand to a cyclic nilpotent by joining Jordan chains with small nonzero arrows. This still leaves the approximation arbitrarily accurate. In a much later stage one target summand contains $n$ orthogonal copies of that predecessor. This follows from the simple AF multiplicity argument of the first round. Require also that the remainder in that target, and each other target summand, have dimension strictly greater than $k=dr$ and at least five. This is possible by the same multiplicity growth.

On the chosen $n$ copies, the current approximation is $A=J_d\otimes I_E$ in a cyclic basis, with a possibly nonorthonormal basis on the $d$-factor. Apply sections 1–2 there. In finite dimension the new block $B$ is arbitrarily close to $A$ as $\epsilon\to0$, regardless of the cyclic basis conditioning. On the remainder of the chosen summand and on each other target summand, join the Jordan chains into a cyclic nilpotent, again by arbitrary small perturbations. Apply the same shear construction separately there with $E=\mathbb C$, $D=1$ and $L=0$. The resulting auxiliary pair generates its whole matrix algebra by the invariant-submodule classification and Burnside's theorem. Make all shear scalars small enough to meet the norm tolerance. The full pair is the direct sum of these constructions, so all the asserted polynomial identities hold.

It remains to check that the auxiliary blocks contribute nothing at rank $k$, even on nonreduced bases. Over a local base ring $R$ of a scheme-valued point, project a common invariant free rank-$k$ subbundle onto one auxiliary block of size $m>k$. Its image is generated by at most $k$ elements and is stable under all matrix units in that block. It is therefore $I^m$ for a finitely generated ideal $I\subset R$. If $I\ne0$, then $I/\mathfrak m I\ne0$ by Nakayama's lemma, and $I^m$ needs at least $m$ generators, a contradiction. Thus the projection vanishes over every local base. The functor at dimension $k$ is exactly that of the active block and (4) identifies it with $X$.

## Relation to the portfolio

- The cyclic shift and small wrap perturbations are motivated by Claude and Anthropic's [invariant-subspace construction](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf). Here the square-zero perturbation changes joint submodules while keeping all nonexceptional scalar slices similar.
- The uniform exact dimension and base-change conclusion use the [marked scheme recovery](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/SharpSubstitutionFour/Geometry.md) and extend the first round's local common-invariance result to similar nilpotents at every quasinilpotent center.
- Exact proof degree uses the literal equations of the [simultaneous similarity theorem](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/LeftToSolveProofCrossovers20261201/SimultaneousSimilarityDegree.md). The unmarked two-slice conclusion is in the setting of the portfolio's [strict pencil results](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseFifthRound/FixedRankRealKroneckerOrder.md).
- Simultaneous similarity of nilpotent pairs already has extensive wildness results. See, for example, [Sergeichuk and collaborators](https://arxiv.org/abs/1709.10334) for commuting nilpotent encodings. The constraints shown jointly here are the bounded layer count, exact invariant-submodule and transporter recovery, identical strict pencil orbit, arbitrarily small square-zero difference, and proof-degree preservation.

These are written proofs. The [Lean shear identity](NilpotentShear.lean) covers the noncommutative power and square-zero computation.

## 6. Linear proof degree inside one strict pencil orbit

Fix any positive characteristic $p$, take $g=p^a\ge2$, and put $r=2g-2$. Use $D=D'=I$, and take $L,L'$ to be diagonal with eigenvalues $0,1$ and multiplicities $(r+g,r)$ and $(r,r+g)$, respectively. The source dimension is $n=2r+g=5g-4$.

In the degree-two criterion of the cited exact similarity theorem, the intertwiners are arbitrary maps between the matching eigenvalue blocks. Requiring fixed endomorphisms on the two sides to intertwine with all those maps forces them to have zero off-diagonal entries and matching scalar diagonal blocks for each eigenvalue. This follows by testing each rectangular matrix unit separately. The trace difference is therefore a linear combination of $g$ and $-g$, which vanishes in characteristic $p$. For either eigenvalue, the minimum positive multiplicity is $r$ and the gap is $g$, so the same theorem gives exact refutation degree
$$
 \max(3,\min(r+2,2p^{v_p(g)}))=2g.
$$
The five-layer construction preserves this degree. Its nonisomorphic pair instances of size $25g-20$ thus require degree linear in size, although each matrix and every scalar combination is nilpotent and their two-slice pencils lie in the same special-linear strict orbit. The example uses every field of characteristic $p$, including the prime field.

## 7. Reduced simultaneous-similarity orbit closures in the fixed shift slice

The construction also recovers reduced orbit closures locally, up to an affine-space factor. Fix a dimension $n$ and work over an algebraically closed field. Use the forward shift $A$ on $E^d$. Its centralizer group is $G_A=\mathrm{GL}_n(F[z]/(z^d))$ in the Toeplitz coordinates. Write $U_A$ for its subgroup having constant block $I_n$. As a variety $U_A$ is an affine space of dimension $(d-1)n^2$. The constant-block subgroup is $\mathrm{GL}_n$.

Let $C_{D,L}$ be (1), and write $j=\iota_{d-1}$. In the affine space of difference matrices $Q$, first impose the linear condition
$$
 -A^{d-2}Qj=jD_Q
$$
for a matrix $D_Q$ on $E$. This determines $D_Q$ by taking the last layer. Work in the open part where $D_Q$ is invertible and put
$$
 I_Q=-Q A^{d-3}QjD_Q^{-2},\qquad
 T_Q\iota_i=A^i I_Q .
$$
Impose the closed equation $A^{d-1}I_Q=j$. It exactly makes $T_Q$ a Toeplitz matrix with constant block $I_n$, so $T_Q$ is invertible in $U_A$. Put $Q^\sharp=T_Q^{-1}QT_Q$ and define the regular functions
$$
 M_Q=D_Q^{-1}(Q^\sharp)_{0,d-3},\qquad
 L_Q=M_QD_Q-(Q^\sharp)_{2,d-1}.
$$
For $Q=C_{D,L}$ the computations in Section 2 give $D_Q=D$, $T_Q=T$, $M_Q=M$, $L_Q=L$. If $Q$ is conjugated by $X\in G_A$ with constant block $X_0$, equivariance follows directly from $Xj=jX_0$:
$$
 D_{XQX^{-1}}=X_0 D_Q X_0^{-1},\qquad
 T_{XQX^{-1}}=X T_Q\overline{X_0^{-1}}.
$$
Hence $M_Q,L_Q$ transform by conjugation with $X_0$. All these statements are identities of regular maps on the indicated matrix loci.

The map
$$
 (P,D,L)\longmapsto P C_{D,L}P^{-1},
 \qquad P\in U_A,\quad (D,L)\in\mathrm{GL}_n\times M_n
$$
is an isomorphism onto a closed subscheme of the open part of the linear locus just described. Indeed its inverse is the regular map
$$
 Q\longmapsto \bigl(T_Q T_{C_{D_Q,L_Q}}^{-1},\,D_Q,\,L_Q\bigr).
$$
The additional condition that substituting this map into the forward formula returns $Q$ is a closed equation on the locus where the formulas are defined. Both compositions are the identity over arbitrary commutative bases on that subscheme. This also proves the closedness assertion inside the whole indicated open part, since $A^{d-1}I_Q=j$ is itself a closed equation there.

The $G_A$-orbit of $C_{D,L}$ corresponds in this chart to $U_A$ times the ordinary simultaneous-similarity orbit of $(D,L)$. Its reduced closure, relative to the chart, is the product of $U_A$ with the reduced closure relative to $\mathrm{GL}_n\times M_n$. All points of the original orbit lie in the linear locus and in the open chart, so taking its closure in the whole fixed shift slice and then restricting to the chart gives this same result. In particular two encoded points in the fixed shift slice stand in the degeneration relation exactly when their source pairs do. The local reduced orbit-closure schemes at those points differ only by the explicit smooth affine-space factor. This gives a fixed-Jordan-shift analogue of the ranked [quiver orbit-closure embedding](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/FixedSliceClosureCrossovers/SignedQuivers.md), under the same narrow nilpotent-pencil constraints as above.

## 8. Independent proof degree and arithmetic precision within one pencil orbit

The exact precision theorem in [PencilsII.md](PencilsII.md) and (1)–(4) can be applied to the same pair. Over any discrete valuation ring of equal characteristic $p$, replace the $L,L'$ of Section 6 by $\pi^e L,\pi^e L'$ for any $e\ge0$ and use $\epsilon=1$. The two nilpotent-valued pairs are defined integrally. They are identical modulo $\pi^e$, and for $k=e+1$ an invertible simultaneous intertwiner would give an invertible intertwiner for the original $L,L'$ modulo $\pi$. With $D=D'=I$ this follows using Section 3 over the quotient ring, then dividing the equation by the common $\pi^e$ and reducing modulo $\pi$. The different multiplicities rule that out.

The exact Laurent pole of their literal similarity refutation is therefore $e$. Over the fraction field their minimum ordinary Polynomial Calculus degree remains $2g$, since multiplying a collection of linear equations by a nonzero field element does not change bounded-degree derivability. At every field specialization the two unmarked pencils have the same strict special-linear orbit, by Section 4. Thus arbitrary arithmetic precision and linear proof degree occur independently in this single-orbit class of similar nilpotent pairs.
