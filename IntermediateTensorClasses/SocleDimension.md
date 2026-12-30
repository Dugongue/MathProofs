# One determinant on commutative local algebras of fixed socle dimension

All reductions are deterministic polynomial-time many-one reductions over $k=\mathbf F_3$. Write $P_0$ for ordinary three-tensor isomorphism and $P_1$ for the same comparison with determinant one on the first mode. Dualizing an action preserves its determinant sign.

For a fixed integer $d\ge1$ let $T_d$ be the following problem on raw tensor pairs. Whenever both tensors are independently equivalent to multiplication of commutative associative unital local $k$-algebras of residue field $k$ and socle dimension $d$, require the first determinant to be one. Otherwise test ordinary comparison. Let $T_d[3]$ add $J^3\ne0$, $J^4=0$ to the condition activating the sign, where $J$ is the radical. The algebra and its coordinates need not be given.

**Theorem.** For every fixed $d\ge2$,
$$
                    T_d[3]\equiv_m^p T_d\equiv_m^p P_1 .
$$
In particular socle dimension two suffices for the full one-sign degree. The problem $T_1$ is equivalent to [an orthogonal sign](OrthogonalCarrier.md). These are identifications of degrees, without a separation claim between the identified problems.

## 1. Recognition, frames and the upper bounds

View an equal-sided raw tensor as a bilinear table $\mu:U\times V\to W$, writing $M(x)y=\mu(x,y)$. Require positive equal dimensions $n$ and injectivity of $M$. Compute by linear equations
$$
 E=\{(P,Q)\in\operatorname{End}(V)\times\operatorname{End}(W):QM(x)=M(x)P\ \text{for all }x\}.
$$
This is a unital algebra under composition. Require dimension $n$ and commutativity. Choose $3^a\ge n$. The power $z\mapsto z^{3^a}$ is linear over $k$. Require image $k1$ and take its kernel $J$. These conditions are necessary and sufficient for a commutative algebra of dimension $n$ to be local with residue $k$. Indeed the kernel is a nil ideal with field quotient, and conversely in such a local algebra $J^n=0$ and powers kill the radical. The nilpotence bound follows from strict descent of nonzero radical powers, or the finite-dimensional radical theorem. In the forward test the nil ideal is nilpotent since finitely many nilpotent elements generate it in a commutative algebra.

Require $\dim V/JV=\dim W/JW=1$. A vector spanning the quotient generates the module, by iteration of $V=Ev+JV$ until the radical power vanishes, and likewise for $W$. Equal dimensions give regular module frames. In these frames $M(x)$ is multiplication by its value at $1$, and these values identify $U$ with $E$ by injectivity. Conversely a multiplication table passes since its fixed-slice commutant is the regular algebra. Test the socle $\operatorname{Ann}(J)$ and any radical power conditions directly. This is the fixed-label adjoint recognition used in the earlier lower-interval catalogue, here specialized to the commutative local case.

An isotopy $p(x)q(y)=r(xy)$ of two unital tables has
$$
                   p=u\phi,\quad q=v\phi,\quad r=uv\phi
$$
for units $u=p(1),v=q(1)$ and an algebra isomorphism $\phi$. Indeed evaluating one slot at $1$ shows the two multiplication maps by $u,v$ are invertible, and cancelling gives the assertion. A unit of residue $a$ contributes determinant $a^n$ by the radical filtration. In even dimension only $\det\phi$ matters, while in odd dimension the first sign is freely adjustable. For computed frame matrices $S,S'$ in the first role the raw determinant is the model determinant times $\det S'/\det S$. Prescribed signs can be shifted by a fixed reflection.

Thus the active case reduces to $P_1$. On any ordinary branch retain the comparison with a trivial determinant character by [the three-character construction](../DeterminantCharacterReductions/ThreeCharacters.md). Conversely ordinary comparison reduces to each variant by taking a nonsquare format, for example adjoining zero coordinates to the first mode past the other two side lengths. For matching initial formats this preserves and reflects ordinary comparison by restriction to the intrinsic support and extension on complements. Format mismatches and zero-dimensional cases are settled directly.

## 2. The even-dimensional starting algebra

We include the lower-interval local-algebra construction to make the sign calculation explicit. Start from $P_1$. If the first dimension is odd, scalar gauges $(-I,-I,I)$ adjust the sign. If first support is deficient, reflect on a complementary line. In both cases use the ordinary branch. Mismatched supports preclude comparison.

Otherwise let the full first dimension be even $a>0$. In covariant notation pad the second and third modes to odd dimensions $b,c$, adding at least one unused axis to each and choosing $(b-1)c>a+2$. Padding preserves the first sign. Replace the image of the injective first flattening in the $bc$-space by its annihilator in the dual. For calibration extend the ordered image columns to a basis of determinant one and use the last $bc-a$ columns of its dual basis for the annihilator. Under maps on the padded modes of signs $d_2,d_3$, the sign on the whole product is $d_2^c d_3^b=d_2d_3$. Its restriction on the image has sign $d_1$, the first sign, by the flattening equation. Thus the new first sign is $d_1d_2d_3$ by duality on the quotient. Dualizing the two padded modes preserves their signs. Taking annihilators twice proves the converse on comparisons.

The resulting tensor is concise since the annihilator contains the two complete strips from the unused axes. View it as $\mu:U\times V\to W$ of dimensions $u=bc-a,v=b,w=c$, all odd, with $u>w+2$. The product of its three signs is the desired original sign. Let $\dim Z=2$ and put
$$
 C=k1\oplus X\oplus Y,\qquad X=U\oplus V\oplus Z,\qquad Y=W\oplus(U\otimes Z).
$$
The only nonzero radical products, up to symmetry, are $\mu$ on $U,V$ and the tensor product on $U,Z$. Then $J_C^2=Y$, $J_C^3=0$, and $\dim C$ is even.

In the product $\beta$ on $J_C/J_C^2=X$, the locus $\operatorname{rank}\beta(x,-)\le w+2$ is exactly $X_0=U\oplus V$. On this subspace the component in $U\otimes Z$ has rank at most two for fixed $x$, whereas a nonzero $Z$ component gives rank at least $u$ by varying $U$. Now $W=\beta(X_0,X_0)$, and the left kernel of $X_0\times(X/X_0)\to Y/W$ is $V$. Thus every isomorphism gives the old comparison on $X_0/V,V,W$, and the map on $Y/W$ is the tensor product of the maps on $X_0/V$ and $X/X_0$. Every old comparison extends by the identity on $Z$. With signs $d_U,d_V,d_W,d_Z$ the determinant of the algebra map is
$$
                  d_Ud_Vd_Z\cdot d_Wd_U^2d_Z^u=d_Ud_Vd_W.
$$
The rank locus here proves invariance. It need not be found by the reduction.

## 3. A square-zero ideal that identifies itself

For a commutative scalar-residue local algebra $A$, let $A^*$ be its linear dual, with $(af)(x)=f(ax)$. Form
$$
 R=A\ltimes M,\qquad (a,m)(b,n)=(ab,an+bm),\qquad
 M=(A^*)^h\oplus D^*
$$
where $h\ge2$ and the last summand is optional for a quotient $D=A/I$. This commutative local algebra has residue $k$. The dual module is faithful on its free-dual part. Thus the socle lies in $M$ and is the annihilator of $J_A$ there, of dimension $h$ or $h+1$ respectively. For $j\ge1$,
$$
                   J_R^j=J_A^j\oplus J_A^{j-1}M.
$$
In particular if $J_A^2\ne0$ and $J_A^3=0$, then $J_R^3\ne0$ and $J_R^4=0$.

**Lemma.** $M$ is the unique square-zero ideal of maximum dimension. If $B$ is a square-zero ideal with projection $B_0\subseteq A$ of dimension $l$, then $B\cap M$ is annihilated by $B_0$. In each $A^*$ the annihilator has dimension $\dim A-l$ since $B_0$ is an ideal. Hence
$$
                  \dim B\le \dim M-(h-1)l .
$$
Equality with $\dim M$ forces $B\subseteq M$ and then $B=M$. $\square$

Consequently every isomorphism between the constructed rings induces an isomorphism $\phi$ of the quotients $A$ and an invertible $\phi$-semilinear module map on $M$. In the case with $D^*$ it necessarily preserves $I$ at the two ends. Indeed
$$
                  \bigwedge_A^{h+1} M^*\simeq A/I
$$
as $A$-modules. The dual is $A^h\oplus A/I$, and each summand is cyclic. The exterior product of one generator from each summand generates the exterior module, killed by $I$, and the determinant after reducing modulo $I$ maps this generator to $1$. This recovers $I$ as an annihilator.

Assume $A$ and the optional $D$ have even dimension, with $0\ne I\subset J_A$ if present. Every $A$-linear automorphism of $M$ has determinant one. For free modules $A^h$ the radical filtration gives determinant $(\det_k \bar L)^{\dim A}$ for an invertible matrix $L$ with residue $\bar L$. In the case $A^h\oplus D$ every map from $D$ to $A^h$ lands in $J_A A^h$, since each component is killed by $I$.
The top quotient is therefore block triangular, with invertible free diagonal block modulo the radical. This block lifts to an invertible matrix over $A$. Block elimination by shears leaves it and an automorphism of the cyclic module $D$. The latter is multiplication by a unit of $D$ and has determinant one. Duality proves the assertion on $M$.

Relative to the explicit algebra and dual bases, every resulting determinant is thus
$$
                 (\det\phi)^{1-h}(\det\phi_D)^{-1},
$$
omitting the last factor if absent. In fact the inverse duals of $\phi$ and $\phi_D$ on the indicated summands are one possible module map, and the other choices differ by an automorphism just considered. Off-diagonal shears contribute nothing. Every $\phi$ preserving the indicated quotient extends by these inverse duals.

## 4. Every socle dimension at least two

For even $d$ take $A=C$, $h=d$, omitting $D^*$. The formula leaves exactly $\det\phi$ over $\mathbf F_3$.

For odd $d\ge3$ put $h=d-1$ and take
$$
 A=k1\oplus J_C\oplus kt\oplus kt^2,\qquad
 t^3=0,\quad tJ_C=0,\quad
 I=J_C\oplus kt^2,\quad D=A/I .
$$
Both $A$ and $D$ have even dimension. For an isomorphism preserving $I$, the map on $D$ sends $t$ to $a t'$ with $a\ne0$. The image of $t$ in $A'$ is $a t'+b(t')^2+x$ with $x\in J_{C'}$. It kills $I'$, as $t$ kills $I$. Consequently $xJ_{C'}=0$ and $t^2$ maps to $a^2(t')^2$. On $I/kt^2$ the induced map is an isomorphism of the nonunital radicals $J_C\to J_{C'}$, and adjoining the unit gives $\psi:C\to C'$. The invariant filtration now gives
$$
             \det\phi=a^3\det\psi,\qquad \det\phi_D=a.
$$
Since $h$ is even, their combined contribution is exactly $\det\psi$. Every $\psi$ extends by leaving $t$ unchanged.

In both cases $R$ has even dimension and the required radical powers. Unit factors in its raw multiplication tensor contribute one to the first determinant. The constructions preserve the desired sign in both directions with polynomial dimension for each fixed $d$. They yield the claimed reductions into both $T_d[3]$ and $T_d$. For the case sent to ordinary comparison in Section 2 one may either use the default branch or apply the construction to an ordinary comparison first equipped with a trivial sign. $\square$

The distinction between one and two socle dimensions has a direct explanation in this construction. A single regular dual contributes the inverse of the old determinant. Two copies restore the old sign and at the same time force the entire added module to be intrinsic. This does not prove that the orthogonal and unrestricted sign degrees differ.

## 5. Lengthening without changing the determinant

The same equivalence holds for **every** fixed $s\ge3$ in place of $3$, with $T_d[s]$ activated at $J^s\ne0$, $J^{s+1}=0$. The construction has size polynomial even in a unary length parameter. It suffices to replace $C$ in Section 4 by an even-dimensional algebra of last degree $t=s-1$ carrying the identical comparison sign. Indeed adjoining the two powers in the odd case does not change this last degree for $t\ge2$, and the faithful dual summands in Section 3 increase it by exactly one.

For $t=2$ keep $C$. For $t\ge3$ let $\Gamma$ be a simple graph on $m$ vertices to be chosen below. Adjoin to $J_C$ independent powers $x_i,\ldots,x_i^t$ at every vertex, and a basis element $x_i x_j$ per edge. All mixed products with $J_C$ vanish. Use truncated multiplication along each vertex, the indicated edge products, and zero for all other mixed products. Edge elements kill the entire radical. These are associative rules, for instance the added part is the positive ideal of a monomial quotient. Retain the old unit.

Write $J$ for the new radical. In the associated graded algebra the old tangent space is intrinsic as
$$
     \{v\in J/J^2:v(J/J^2)(J/J^2)=0\text{ in }J^3/J^4\}.
$$
Indeed products of three old tangent elements vanish, and $x_i^3$ detects the $i$th new coordinate. The span of old products in degree two is therefore intrinsic as well. The old graded multiplication of $C$ is recovered on these spaces. Every isomorphism induces an old comparison and every old comparison extends, since $C$ itself has the grading of Section 2.

On the quotient tangent the induced map is monomial. For distinct vertices the products $x_i x_j x_j$ are zero, so the coefficients of each target cube force disjoint supports for the images of the distinct axes. Invertibility gives a permutation $\pi$ and signs $\nu_i$. Modulo old products in degree two the surviving pair products force $\pi$ to preserve the graph. In degree $a$ the pure powers transform by $\nu_i^a$ and $\pi$, modulo the old spaces if needed. Each edge $ij$ transforms by $\nu_i\nu_j$ and the induced permutation $\pi_E$. Higher filtration terms do not affect determinants. The additional dimension and the additional determinant are therefore
$$
       mt+|E(\Gamma)|,\qquad
       \operatorname{sgn}(\pi)^t\operatorname{sgn}(\pi_E)
       \prod_i \nu_i^{\,t(t+1)/2+\deg(i)} .
$$

Here are fixed graphs making the dimension even and the determinant one in every case.

* For $t\equiv3\pmod4$ use a triangle. Edges are equivariantly identified with opposite vertices, so the two permutation signs cancel. The degree and the triangular number are both even, and $3t+3$ is even.
* For $t\equiv0\pmod4$ replace the ten edges of a complete graph on five vertices by internally disjoint paths of lengths $1,2,\ldots,9,11$. All degrees are two or four and there are $56$ edges. The original vertices are identified by their degree. The path lengths distinguish all unordered pairs of original vertices, hence fix each vertex and each intervening path pointwise.
* For $t\equiv1,2\pmod4$ take the complement of that subdivision with lengths $1,2,\ldots,10$ instead. The subdivision has $55$ edges and $50$ vertices. Its complement has odd degrees and $\binom{50}{2}-55$ edges, an even number. Its automorphism group is still trivial. The triangular number is odd, canceling each vertex exponent.

This supplies the replacement in all cases. In particular $T_d[s]\equiv_m^p P_1$ whenever $d\ge2$ and $s\ge3$. $\square$

For $s=1$ the active algebra is the unit plus a square-zero space and a reflection adjusts the sign. For $s=0$ only the field is possible. Both restrictions have degree $P_0$.

## 6. The remaining short case and all its attainable signs

For every fixed $d\ge1$,
$$
                 T_d[2]\equiv_m^p P_0 .
$$
More generally one may activate the sign at $J^3=0$, $J^2\ne0$ with $\dim J^2$ at most a fixed multiple of $\sqrt{\log(N+2)}$ for explicit input length $N$. There is no need to bound the rest of the socle. In fact the active branch is decidable in deterministic polynomial time. For applying this as a default-branch reduction to $P_0$, send the decided cases to fixed ordinary yes or no pairs. The nonsquare padding still gives the reverse arrow.

**Proof.** In recovered algebra frames let $X=J/J^2$, $Y=J^2$. The algebra is completely defined in a split basis by a symmetric bilinear product $\mu:X\times X\to Y$ with spanning image. Comparisons on these two roles extend by direct sum with the unit, and shears from $X$ to $Y$ do not affect their determinants. Compare dimensions before proceeding. For every possible invertible map on $Y$ there is a simultaneous isometry question for an ordered tuple of symmetric forms on $X$, obtained by taking the coordinates of the transported product. There are at most $3^{(\dim Y)^2}$ choices. This is polynomial in the indicated range and $\dim Y\le d$ in the fixed-socle problem. [Ivanyos and Qiao, Theorem 7(1)](https://arxiv.org/pdf/1708.03495#page=6) gives a witness or detects impossibility deterministically in polynomial time in fixed characteristic. Multiply its determinant by the chosen determinant on $Y$, accounting for endpoint bases and the isotopy rule of Section 1.

It remains to determine whether the sign of a witness on $X$ can be reversed at that same map on $Y$. This is exactly the occurrence of determinant $-1$ in the simultaneous isometry group of the source tuple. If the common radical is nonzero, reflect a line in it along a complement. Otherwise form the algebra $A$ of endomorphisms $a$ of $X$ having a common adjoint $a^*$ for the forms. The adjoint is unique by zero common radical, and symmetry gives an involution. The algebra with this operation is given by linear equations. Its elements satisfying $a^*a=1$ are precisely the desired group.

Write $I=\operatorname{rad}(A)$ and split
$$
           A/I=\prod_i M_{n_i}(K_i),\qquad [K_i:k]=e_i .
$$
The radical is invariant under the involution, which permutes factors. The quotient decomposition and identification of fixed involutions are deterministic polynomial-time operations here by [Ivanyos and Qiao, Theorem 18 and Proposition 21](https://arxiv.org/pdf/1708.03495#page=18). The unitary group of this quotient lifts onto the required comparisons in the following sense. Lift a quotient unitary to a unit $a$. Then $a^*a$ is a self-adjoint element of $1+I$ of odd order. A power $b$ of this element satisfies $b^2=(a^*a)^{-1}$. Thus $ab$ is unitary with the same image. All kernel elements are unipotent.

Let $m_i$ count the copies of the natural $K_i^{n_i}$ module on the successive layers of the filtration $I^j X$, over all $j\ge0$. These are read by taking dimensions of the central summands in each layer and dividing by $e_i n_i$. Indeed each module over a full matrix ring is a sum of its column modules, as seen by applying matrix units. Hence for an image $(g_i)$ the sign on $X$ is
$$
                 \prod_i N_{K_i/k}(\det_{K_i}g_i)^{m_i}.
$$
The identity follows by taking determinants on the layers, using the field norm for restriction of scalars. Inspect independent involution orbits of factors as follows.

* In an exchanged pair $i,j$, one component is arbitrary and the other its inverse under the induced anti-isomorphism. Their determinant norms are inverse. Indeed the anti-isomorphism is transpose followed by a field identification and an inner change of basis, by the matrix units. The norm is onto since the multiplicative group of a finite field is cyclic. A negative sign is possible precisely for $m_i+m_j$ odd.
* In a fixed factor with nontrivial field involution the determinant has norm one down to the fixed field, hence down to $k$. With trivial field involution the form is alternating or symmetric. Alternating isometries have determinant one by the Pfaffian identity. Symmetric isometries have determinant $\pm1$, with $-1$ attained by reflection in a nonisotropic vector. This contributes a negative sign precisely when $e_i m_i$ is odd.

This determines the whole sign image without generating the isometry group. Combine it with each witness as above. This proves the claimed short-case reduction. $\square$

Together, Sections 1–6 and [the one-dimensional socle result](OrthogonalCarrier.md) identify every fixed pair of parameters $(d,s)$ with one of $P_0,Q,P_1$. The identifications do not assume that those three degrees are distinct.

## 7. Every simultaneous sign condition on these raw tables

This section extends the conclusions to two and three constrained modes, and more generally to arbitrary fixed predicates on the three signs. Use bits over $\mathbf F_2$ in this section only. Fix any region $D\subseteq\mathbf F_2^3$. In an active branch require the three signs of one common transporter to lie in $D$. Outside that branch keep ordinary comparison as before. Use the activation rules $T_d$, $T_d[s]$ or $L7$.

**Theorem.** Write $\Delta=(1,1,1)$. If $D+\Delta=D$, the resulting problem has degree $P_0$. Otherwise it has exactly the degree proved for the first-sign version of that activation rule. In particular requiring all three determinants to be one gives the same degree as requiring just the first.

**Proof.** Include the known three-bit frame translation $c$ from the recovered tables. If $\epsilon$ denotes the determinant bit of a unital algebra comparison, the isotopy formula of Section 1 gives the complete attainable list
$$
     c+\epsilon\Delta+
     \begin{cases}
       \{0\},&N\ \text{even},\\
       \{(a,b,a+b):a,b\in\mathbf F_2\},&N\ \text{odd}
     \end{cases}
$$
for that comparison, where $N$ is the algebra dimension. In even dimension a translation-invariant $D$ therefore tests just $c\in D$. In odd dimension the displayed plane has the two parity cosets and $\Delta$ exchanges them, so a nonempty invariant $D$ always meets the list. Empty $D$ always rejects the active branch. Decided tests can use fixed yes and no instances, with ordinary comparison retained whenever existence is required.

For any $D$ the permitted values of $\epsilon$ are a known subset of the two bits. If exactly one is permitted, ask for that determinant of a **unital** comparison. For $d\ge2$ this uses $P_1$ by marking multiplication and the unit on the algebra role and incorporating the desired basis sign. For $s\le2$ the short-case arguments already decide the possible unital signs, with the field itself having only the identity. For $d=1,s=3$ the reflection or paired-layer argument in [Orthogonal carrier, §2](OrthogonalCarrier.md) applies without discarding odd dimensions.

For general $d=1$ use [Orthogonal carrier, §1](OrthogonalCarrier.md) in even dimension. In odd dimension impose that the regular module map $h$ in that construction preserve the residue functional, so that the multiplying unit has residue one. Every $\phi$ still extends by the given square root in $1+J$ and $\det h=\det\phi$. In fixed bases a similarity between the two nonsingular regular-module pairings has multiplier $\lambda$ satisfying
$$
                 \lambda^N=\det B'/\det B,
$$
because $\det(h)^2=1$. Odd $N$ makes $\lambda$ known. Rescale the target pairing by its inverse and impose the desired sign on the now isometric role $h$. This proves the upper bound $Q$ in the remaining cases.

For the lower bound, if the first-sign degree is $P_0$, use the ordinary default branch. Otherwise all hardness constructions above and in Orthogonal carrier produce active **even-dimensional** tables on the branches needing a sign. Choose $c$ with $c\in D$ and $c+\Delta\notin D$, possible by noninvariance. Rebase the three target tensor modes independently by fixed reflections according to $c$. Active status is preserved and the accepted unital sign is now precisely zero. Ordinary branches can still use nonsquare padding. This proves all reverse reductions. $\square$

In particular a single parity condition involving an even number of signs is removable here. An odd number of signs, or the conjunction that any specified nonempty collection of signs be positive, retains the full first-sign degree for that family. The assumption of isotopy to the stated algebras is essential to this argument.
