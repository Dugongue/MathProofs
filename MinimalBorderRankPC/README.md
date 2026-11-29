# Linear PC degree at minimal tensor border rank

The conjecture asks for an absolute constant $C$ such that any geometrically nonisomorphic pair of three-tensors of geometric border rank at most $r$ has an ordinary Polynomial Calculus (PC) refutation of degree at most $C(r+1)$. The equations are the cubic action equations and the six quadratic matrix inverse identities. Coefficients lie in the input field. This is a quantitative version of [Galesi–Grochow–Pitassi–She, Question 7.4](https://doi.org/10.4230/LIPIcs.CCC.2023.4).

**Theorem.** Over every field, the conjecture is equivalent to its restriction to pairs of multiplication tensors of smoothable commutative local algebras of dimension $N$, with radical $J$ satisfying $J^3=0$, both of geometric border rank exactly $N$. For inputs with matching flattening ranks, the reduction has $N\le 22r+9$. A degree-$D$ refutation for the constructed pair gives a degree-$\max(D,O(1))$ refutation on the original raw variables. Unequal flattening ranks already have degree $O(r+1)$ refutations.

The two constructed algebras even have the same radical Hilbert function. In the notation below it is $(1,2a+2b+m_1+m_2+s,c+2)$ for both. Their isomorphism information resides in the multiplication between the layers. Thus even among minimal-border-rank tensors, the hardest negative instances of this question can be taken in one explicit family. The universal linear upper bound remains open. [Linear upper bounds for additional classes](UpperBounds.md) gives positive cases of that bound. These are informal proofs. Priority of the combined results has not been established.

## 1. Original instance and support

Work over an algebraic closure $K$. Every flattening has rank at most $r$ by the minor equations. When ranks differ, use the forward or reverse action on a flattening and a nonzero minor of order one more than the smaller rank. Cauchy–Binet makes that minor of the factored smaller-rank flattening identically zero. Telescoping the determinant difference costs $O(r+1)$ degree. Reverse action follows by multiplying by the three named inverses. For equal ranks, choose constant bases on both sides adapted to their supports. Cancel the other two modes in a flattening equation and use a constant right inverse of the supported flattening to obtain the vanishing of the off-support block carrying the source support outside the target support. Reverse action gives the same inclusion for the inverse. The active blocks satisfy the cubic action and both inverse identities with constant-degree derivations. Conversely an isomorphism on supports extends over complements. We may therefore write the two concise inputs as bilinear maps $T,S:X\times Y\to Z$, with positive dimensions $a,b,c\le r$. The zero-support case is immediate.

Using a named inverse transpose for a covariant input mode gives the bilinear convention $S(Px,Qy)=H T(x,y)$ at constant degree, in both directions. A proof over $K$ uses coefficients in a finite extension. Taking all coordinate polynomials of its lines in a base-field basis containing $1$ descends it without changing degree. Constant linear substitutions also preserve degree.

## 2. A symmetric multiplication that remembers the ordered inputs

Let $m_1=2\min(a,b)+1$ and $m_2=m_1+1$. Take spaces $D_i$ of dimensions $m_i$, each with the standard diagonal nondegenerate symmetric form. Put
\[
V=X\oplus Y\oplus X^*\oplus Y^*\oplus D_1\oplus D_2,\qquad W=Z\oplus K^2.
\]
Define a symmetric bilinear map $\mu_T:V\times V\to W$. Its $Z$-component is $T(x,y')+T(x',y)$. Its first scalar form $F$ pairs $X$ with $X^*$ in both orders and has the given form on $D_1$. Its second scalar form $G$ does the same on $Y,Y^*,D_2$. All other products vanish. This definition uses symmetric bilinear forms directly in every characteristic.

Allow also a space $E$ of any prescribed dimension on which every bilinear product vanishes. Define a commutative local unital algebra on $K1\oplus(V\oplus E)\oplus W$ by this multiplication on its radical and by $WJ=0$. The image spans $W$ by conciseness and the two scalar forms. Thus $J^2=W$, and the bimap on $J/J^2$ with values in $J^2$ is intrinsic. An algebra isomorphism induces a congruence of these bimaps with an independent output change. Conversely, such a congruence extends to an algebra isomorphism using the displayed vector-space splittings.

Here is how to recover the original tensor from the space of scalar forms of this bimap, including after padding by $E$. Write $\mathcal H$ for the subspace of forms coming from $Z^*$. Every form in $\mathcal H$ has rank at most $2\min(a,b)$. A form $h+sF+tG$ with $s$ or $t$ nonzero has larger rank by restriction to the corresponding $D_i$. Hence $\mathcal H$ is exactly the locus of forms of rank at most $2\min(a,b)$. Its common radical is
\[
L=X^*\oplus Y^*\oplus D_1\oplus D_2\oplus E.
\]
Indeed, testing separately on $X$ and on $Y$ and using conciseness rules out any other common radical vector.

Restriction of $h+sF+tG$ to $L\times L$ has rank $m_1$, $m_2$, or $m_1+m_2$ according as only $s$, only $t$, or both are nonzero. Thus the two named lines in the quotient of the space of forms by $\mathcal H$ are intrinsically ordered. For a representative of the first line, the image of $L^\perp$ in $(V\oplus E)/L$ is exactly $Y$. Orthogonality to $X^*$ forces the $X$ component to vanish and every $Y$ vector qualifies. The second line recovers $X$. Choosing another representative changes neither result since $\mathcal H$ annihilates $L$. The evaluations of $\mathcal H$ on the recovered $X\times Y$ now recover $T$ up to independent base changes in $X,Y,Z$. This proves geometric recovery from an algebra isomorphism. In the other direction an input transporter $(P,Q,H)$ acts on $X,Y$ by $P,Q$, on their duals by inverse transposes, on $Z$ by $H$, and on all remaining coordinates by the identity.

Ordinary three-tensor equivalence of these two multiplication tables also implies algebra isomorphism. In bilinear convention an isotopy satisfies $R(xy)=P(x)Q(y)$. Put $u=P(1)$ and $v=Q(1)$. Multiplication by $u$ and by $v$ is invertible since $R,P,Q$ are. The map $x\mapsto (uv)^{-1}R(x)$ is a unital algebra isomorphism by substituting the identities obtained at $x=1$ and $y=1$. This reasoning needs only a field-valued transporter for geometric recovery.

## 3. Making the algebra smoothable at linear cost

**Padding lemma.** Suppose $\mu:V\times V\to W$ lies in the closure of sums of $s$ terms $\ell_i(v)\ell_i(v')w_i$. Then adjoining $s$ independent annihilating tangent directions to $K1\oplus V\oplus W$, with $WJ=0$, makes its multiplication a degeneration of the split algebra of the same dimension.

First suppose an actual decomposition is given. Let $B_0=K1\oplus(V\oplus W)$ have square-zero radical. Start with $B_0\times K^s$. Over a nonzero parameter $t$, use the diagonal unit and the following basis vectors, extended linearly in $v,w$, where $e_i$ denotes the $i$th coordinate vector of $K^s$:
\[
\widetilde v=(v,t^2(\ell_i(v))_i),\quad
\widetilde w=(w,0),\quad z_i=(-t^{-1}w_i,t^3 e_i).
\]
They form a basis, by first projecting onto the unit and $V$ coordinates and then onto the $K^s$ coordinates. In this basis the nonunit products are
\[
\widetilde v\widetilde v'=\sum_i\ell_i(v)\ell_i(v')(\widetilde w_i+t z_i),\quad
\widetilde v z_i=\ell_i(v)(t\widetilde w_i+t^2 z_i),\quad
z_i^2=t^2\widetilde w_i+t^3 z_i .
\]
All products involving $\widetilde W$ in the radical vanish, as do $z_i z_j$ for $i\ne j$. The structure constants are polynomial at zero. There the $z_i$ annihilate the radical and $\widetilde v\widetilde v'=\widetilde{\mu(v,v')}$. The starting algebra is smoothable: for a basis $u_j$ of the square-zero radical deform the products to $u_j^2=\tau u_j$, $u_j u_k=0$ for $j\ne k$. For $\tau\ne0$ its idempotents $u_j/\tau$ and $1-\sum_j u_j/\tau$ split the algebra. Taking the product with $K^s$ and then the displayed degeneration stays in the closed orbit closure of split multiplication under algebra basis changes.

For border decompositions, the map from $\mu$ to the padded structure constants is affine linear with the padding space fixed. The inverse image of that same orbit closure is closed and contains every actual decomposition of length at most $s$. This proves the lemma without choosing a border decomposition for the input.

A rank-one term $\alpha(x)\beta(y)w$ of $T$ contributes the symmetric bilinear tensor
\[
\big((\alpha+\beta)^{\otimes2}-\alpha^{\otimes2}-\beta^{\otimes2}\big)w .
\]
The identity includes characteristic two. The same three-square identity handles each coordinate hyperbolic pair in $F$ and $G$. The forms on $D_i$ use one square per coordinate. By continuity of the linear symmetrization map the lemma applies with
\[
s=3r+3a+3b+m_1+m_2.
\]
Use the same padding for both inputs. Their common side is $N=1+(2a+2b+m_1+m_2)+(c+2)+s\le22r+9$. Smoothability gives border rank at most $N$, since multiplication in $K^N$ has rank $N$. Unitality gives a flattening of rank $N$, proving equality. For the relation between smoothable algebras and minimal border rank, see [Bläser and Lysikov](https://doi.org/10.4230/LIPIcs.MFCS.2016.19).

## 4. Pulling a refutation back

Use the block map $M$ described in Section 2, with identity also on the padding, and the block inverse $M'$ obtained by exchanging named forward and inverse maps. Substitute $M'^{\mathsf T},M'^{\mathsf T},M$ for the three forward matrices of the multiplication tensor, and $M^{\mathsf T},M^{\mathsf T},M'$ for their named inverses. All substitutions are linear or constant. The inverse residuals reduce to input inverse residuals. In bilinear coordinates the identity $\mu_S(Mv,Mv')=M\mu_T(v,v')$ and its unital extension consist of the two copies of the input transport equation, the evaluation pairings with their duals, identities on the scalar and dummy blocks, and zero products. Each has a constant-degree PC derivation. Multiplying by the appropriate inverse entries gives the projected cubic equations in constant degree as well. Substituting into an entire refutation simulates each multiplication by a linear form by variable multiplications and addition. This gives the stated degree bound. In particular no PC proof of the rank-locus recognition or of smoothability is required in the pullback direction.

Any linear-degree upper bound on the indicated algebras therefore gives the full conjecture. The reverse implication follows from their border rank. A further consequence is a lower bound of $\Omega(N)$ already within this minimal-border-rank class in each fixed characteristic. Use equal-support input families of side and rank $O(m)$ and degree $\Omega(m)$: the [two-eigenpoint pencils](https://github.com/Dugongue/MathProofs/blob/main/TensorPCRankBounds/MatrixPencils.md) in fixed positive characteristic and the [bounded-degree graph multiplication tables](https://github.com/Dugongue/MathProofs/blob/main/TensorPCRankBounds/ThinAlgebras.md) in characteristic zero. The latter use the [Berkholz–Grohe graph lower bounds](https://arxiv.org/abs/1502.05912). The substitution preserves those lower bounds up to an absolute constant.

Grochow and Qiao established tensor-isomorphism completeness for classes of algebras including commutative unital algebras. The quantitative assertion here is the conjunction of geometric smoothability, exact minimal border rank, linear side blowup in the border-rank parameter, and a pullback on the original PC equations. [Grochow and Qiao](https://doi.org/10.1137/21M1441110)
