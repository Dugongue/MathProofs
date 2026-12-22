# Cubic rigidity in independent slots

Work over $\mathbb C$. There are affine-linear families of concise cubics in which the ordinary and symmetric border rank tests at one threshold cut out the same arbitrary affine scheme. Over this entire scheme the shortest spanning scheme is unique even with independent slots, compatibly with every base change. The construction allows smooth hypersurfaces over finite support.

The key modification of [Cubic secant sections, Theorems 1–2](../CubicSectionsAndQuadraticFlows/Sections.md) is to use groups of four added powers. This permits two projected letters to agree while the group still spans a three-space. First we isolate a more general rigidity statement, independent of smoothability.

## 1. Adjoining powers to a Frobenius tensor

Let $A$ be a commutative finite-dimensional unital algebra of length $r$ with a functional $\ell$ such that $\ell(xy)$ is a perfect pairing. Choose a surjection $U^*\to A$, $\alpha\mapsto\bar\alpha$, and $Z\in U^*$ mapping to the unit. Define $T\in U^{\otimes3}$ by

$$
 T(\alpha,\beta,\gamma)=\ell(\bar\alpha\bar\beta\bar\gamma).
$$

Choose a basis $e_h$ of $U$ satisfying $Z(e_h)=1$ for all $h$, with $1\le h\le n$. Embed $U$ into a space $V$ of dimension $4n$ with basis $p_{hi}$, $1\le i\le4$, by setting $e_h=\sum_i p_{hi}$. Put

$$
 G=T+\sum_{h,i} c_{hi}p_{hi}^{\otimes3},\qquad c_{hi}\ne0 .
$$

A finite spanning scheme in the product of three projective spaces means that the tensor as functional on trilinear sections factors through restriction to that scheme. Relatively, require this locally on the base. Length means finite locally free degree.

**Theorem 1.** The cubic is concise. Its minimum spanning length in the Segre and Veronese models is $4n+r$. It has a unique spanning scheme of this length in either model. It lies on the diagonal and consists of the $4n$ basis points together with $\operatorname{Spec}A$ embedded in the chart $Z=1$ by the given surjection. These conclusions on spanning schemes hold over arbitrary base schemes for locally free data of the indicated ranks with perfect pairing and invertible weights.

**Proof.** The diagonal construction spans by the formula for $T$. The squares $p_{hi}^{\otimes2}$ are independent modulo $U^{\otimes2}$ since a tensor on $U$ has constant entries on each pair of groups. Thus contraction in one slot is injective.

Fix a three-space $B$ with volume form, a nonzero $a\in B$, and a projection $\pi:V\to B$ with $b_{hi}=\pi p_{hi}$ nonzero, spanning $B$ within each group, and summing to $a$ there. Write $[b]$ for contraction of the volume form by $b$. It maps $B$ onto $b^\perp\subset B^*$ for $b\ne0$. Use the exterior flattening

$$
 u\otimes v\otimes w\longmapsto [\pi u]\otimes(vw^t).
$$

The projected core contributes $[a]\otimes M$ with $M(\beta,\gamma)=\ell(\bar\beta\bar\gamma)$ on $U^*$. Each added power contributes an alternating block with image $b_{hi}^\perp\otimes p_{hi}$. These planes are independent modulo $B^*\otimes U$ since a common covector within a group annihilating every $b_{hi}$ is zero. By congruence the flattening therefore splits into $4n$ invertible alternating pairs, $[a]\otimes M$, and zero padding. It has split rank $2(4n+r)$.

A length-$s$ spanning scheme bounds the rank by $2s$. Indeed locally over the base trivialize each of its three line bundles. This is possible after localization at a base point since the finite algebra over a local ring is semilocal. Write $u,v,w$ for the resulting vectors over the finite algebra. The flattening acts by restricting the last slot, applying $[\pi u]$, multiplying by $v$, then applying the spanning functional. To bound the rank even when $\pi u$ might vanish at a point, first choose a generic projection avoiding all its finitely many first-slot points, dropping the conditions on the groups if needed. The bound then extends to every projection by polynomiality over the field.

More precisely, the rank bound holds for the **augmented** matrix obtained by adjoining the entire map from $B$ tensored with the finite algebra to $B^*\otimes V$ given by $[\pi u]$ followed by multiplication by $v$ and application of the functional. For generic projections at a fixed base point, $\pi u$ is unimodular in the semilocal algebra and the alternating map factors through a free module of algebra rank two. Thus every size-$(2s+1)$ minor of the augmented matrix vanishes over this local base ring. Polynomiality in the unrestricted projection entries extends the identities to all constant projections even for nonreduced bases, by interpolation over $\mathbb C$. This proves the bound without any nonvanishing assumption for special projections.

At equality $s=4n+r$ the added columns belong to the split image for every projection satisfying the group conditions. Moreover the functional on the finite algebra induces a perfect multiplication pairing. Indeed otherwise on a geometric fibre the functional kills a nonzero ideal, and the smaller quotient scheme still spans. Thus the pairing is perfect by the determinant test. Applying an annihilator of the split image to the added columns, and varying the algebra input, therefore gives the corresponding equation inside the finite algebra itself.

Write $u_{hi},v_{hi}$ for coordinates in the $p$ basis. For fixed group $h$, scalars $d_i$ with $\sum_i d_i b_{hi}\in\mathbb C a$ define a row annihilating the split image. On the four covectors in this group it acts by evaluation against the four vectors $d_i b_{hi}$ and summation. Thus on the scheme

$$
 \left(\sum_i d_i v_{hi} b_{hi}\right)\wedge\pi u=0.
 \tag{1}
$$

The same holds in every ordered pair of slots. We claim that near any point having a slot outside $\mathbb P(U)$ these equations force an isolated reduced basis point in all slots, in the sense of containment in that constant section even relatively.

Work in a local ring there and take $v$ outside the core. Choose $h,i,j$ with $v_{hi}-v_{hj}$ a unit. Specialize $b_{hi}=b_{hj}=b$, taking $d_i=1,d_j=-1$ and other entries zero. Thus $\pi u$ is parallel to $b$. The relation holds for all choices satisfying just the sum and equality conditions by polynomiality, since the spanning and nonzero conditions form a dense open there. For fixed $b$ vary any two letters in another group oppositely. Their coefficients in $u$ must be equal. The same holds for the two remaining letters in group $h$. Consequently $u$ is constant per group apart from possible exceptions at $hi,hj$. Substitution shows that the sum of the group constants is zero, by taking $b$ independent of $a$.

In the residue field $u$ cannot belong to $U$. Otherwise (1) with slots exchanged and $d_i=1$ for all $i$ in a group where $u$ has nonzero common coefficient would force $\pi v$ parallel to $a$ for all projections. Opposite variations in the exceptional pair contradict this. The same reasoning applies to $w$.

For every pair of unequal residue coordinates of $v$ within group $h$, the exceptions of $u$ are confined to that pair. These constraints imply that all such pairs share a common index. Indeed if $v$ has two disjoint unequal pairs, $u$ is constant on each pair, and the zero-sum condition fixes the two constants to be equal since the other groups are constant. If there are no disjoint unequal pairs, a nonconstant list of four entries has exactly one exceptional entry. Call its index $k$. The constraints from pairs involving $k$ force $u$ constant outside $hk$ within each group, even over the local ring. A second nonconstant group of $v$ in the residue field would force $u$ into $U$, also impossible. Hence $u$ has a unit exception at $hk$. Exchanging slots gives the same pattern for $v$ and $w$, and all three sums of group constants are zero.

Write $u=u_0+\delta p_{hk}$ with $u_0\in U$, $Z(u_0)=0$ and $\delta$ a unit. Then $\pi u=\delta b_{hk}$. Apply (1) with all four coefficients one in each group successively. As $b_{hk}$ can be taken independent of $a$, the common part of $v$ in every group vanishes. The same follows in the other slots. This proves the claim.


At a point with all slots in $U$ in the residue field, first suppose some slot $u$ has nonzero residue under $Z$. Then the specialization $b_{hi}=b_{hj}=b$ with $b$ independent of $a$ forces $v_{hi}=v_{hj}$ since $\pi u$ has nonzero residue parallel to $a$. Thus $v,w$ lie in $U$ locally. Equation (1) with all coefficients one and a unit group of $v$ forces $\pi u$ parallel to $a$ for every projection, so $u$ lies in $U$ too.

If all three $Z$ residues vanish, let $I$ be the local ideal generated by all within-group coordinate differences in all slots, and $\mathfrak m$ the maximal ideal. In a unit group of $v$ the first factor of (1) with all coefficients one equals a unit times $a$ modulo $I$. Since $\pi u$ has entries in $\mathfrak m$, we get $a\wedge\pi u=0$ modulo $\mathfrak m I$. Opposite variations in any group force all within-group differences of $u$ into $\mathfrak m I$. Repeating in the other slots gives $I=\mathfrak m I$, hence $I=0$ by Nakayama.

The scheme thus splits between the disjoint basis sections and the core product. Every basis point must occur on each fibre, since the added cubes are independent modulo $U^{\otimes3}$. Each basis part is the full section by flatness and rank one. The weights of the basis parts are forced by the same independence. The remaining length-$r$ scheme spans $T$.

On this part contract any one slot with $Z$. The resulting rank-$r$ pairing factors through the rank-$r$ algebra of the scheme. Hence $Z$ is invertible on that slot, and restriction on both other slots is surjective with kernel exactly the kernel of $U^*\to A$. Trivialize each slot by $Z$. The three resulting isomorphisms from $A$ to the scheme algebra send the unit to the unit. They coincide by symmetry of the trilinear functional with one argument fixed at the unit and perfection of the pairing. Finally $\ell(xyz)=\ell((xy)z)$ recovers multiplication via that same perfect pairing, so the common isomorphism is multiplicative. This proves uniqueness and diagonal containment in every base. $\square$

## 2. Ordinary cubic equations at the first threshold

**Theorem 2.** Let $Q$ be a generic symmetric $m$ by $m$ matrix. There is a concise affine-linear cubic embedding with both border ranks equal to $4n+2+\operatorname{rank}Q$, $n=m+2$. On the open set of matrices of rank at least $j$, for every $0\le j<m$ the ideal of the ordinary Segre secant cone at threshold $4n+2+j$ pulls back to the full ideal of size-$(j+1)$ minors of $Q$. The same holds for the Veronese cone.

**Proof.** Use the core cubic of [Cubic secant sections, Theorem 1](../CubicSectionsAndQuadraticFlows/Sections.md), with coordinates $z,c,x_i$, unit covector dual to $z$, and basis $z,z+c,z+x_i$. Use the four-letter enlargement above. The core trilinear functional comes from the algebra with vector part $\mathbb C^m/\ker Q$, socle generator $s$, products given by $Q$ times $s$ and all products of $s$ with the radical zero. Its smoothability and the resulting upper bound follow from the explicit deformation there. The exterior flattening has rank twice the asserted value, giving the lower bound. Injection follows by reading the core entries after subtracting the fixed powers.

Its constant row and column reduction leaves an identity of size $2(4n+2)$ and two copies of $Q$, up to zeros. Thus the ordinary secant equations contain after pullback the products $I_j(Q)I_{j+1}(Q)$ by taking minors of size $2(4n+2+j)+1$, with $I_0=(1)$.

On the specified open set $I_j$ is the unit ideal. Conversely the size-$(j+1)$ minors define a reduced locus there. Indeed near rank $j$ use an invertible principal $j$ by $j$ block and set every entry of its symmetric Schur complement equal to zero. Such a block exists by selecting coordinate classes giving a basis modulo the radical. These equations eliminate the complementary block freely. The pointwise rank formula now gives the reverse inclusion for both secants. $\square$

## 3. Universal incidence in degree three

**Theorem 3.** Every finite-type complex affine scheme is simultaneously the ordinary and symmetric cubic border rank section at a threshold $R$ and the representing scheme of length-$R$ spanning schemes in both models over the same affine parameter space. At each parameter the unique shortest scheme is nonreduced, so both actual ranks exceed the common border rank. Smooth cubic hypersurfaces suffice on any specified finite support.

**Proof.** For a generating row of the ideal use the injective affine-linear pencil $L$ equivalent to that row plus $b$ identity pivots by [the Schur linearization](../CubicSectionsAndQuadraticFlows/Sections.md). Pad with zero columns if needed, using a zero row for the zero ideal. Set $Q$ equal to the symmetric off-diagonal block matrix with blocks $L,L^t$. Its rank is everywhere at least $2b$, and the minors of size $2b+1$ generate exactly the prescribed ideal. Apply Theorem 2 at $j=2b$ and $R=4n+2+2b$.

For a spanning family of degree $R$, the augmented rank bound in Theorem 1 forces these equations on every test base, using the same minors as in Theorem 2. On their zero scheme the matrix splits with constant rank $2b$ and vector quotient locally free compatibly with arbitrary base change. The socle algebra now gives the full incidence by Theorem 1. Its nonzero square-zero socle precludes a reduced shortest scheme at every parameter. Finally the added powers form a diagonal cubic in a basis, so the pencil with that smooth limiting member gives a nonempty open set of good weights at each specified parameter. Intersect finitely many such opens. $\square$

For the ordinary cubic equations the open rank assumption matters. This argument does not give all higher ideal powers along the deeper strata.
