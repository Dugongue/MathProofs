# The determinant problem persists with only scalar pair adjoints

For $B\in V_1\otimes V_2\otimes V_3$, call $(x,y)$ a pair adjoint on modes $i,j$ if $x_iB=y_jB$, with subscripts indicating the acted-on mode. Scalar means $(aI,aI)$. No inner product is used in this definition.

**Theorem.** Over every fixed finite field, special-linear three-tensor isomorphism reduces deterministically in polynomial time, with one output pair, to its restriction to concise tensors having only scalar pair adjoints on **all three pairs**. The construction preserves the entire ordinary determinant profile. A single such pair can carry any three determinant products from a bounded-order system.

Over $\mathbf F_4$ the same restriction can be imposed on [the single-cube problem](../SpecialUnitaryTensorDescent/OneCube.md) without changing its equivalence to the reduction question there. For sufficiently large side length the construction takes a balanced cube of odd side $n$ divisible by three to a balanced cube of side $19n+18$ and preserves the entire unitary determinant profile for comparison to the conjugate.

## 1. A directed cycle of copies

Work over $K=\mathbf F_q$. Choose a concise tensor $P$ on three tag spaces $T_i$ of common dimension $t$ divisible by $q-1$, such that every linear automorphism of $P$ has all determinants one. We give such choices below. Let $B$ be concise with dimensions $n_i>t$. For each cyclic triple $(i,j,k)$ introduce in mode $j$ a copy space
$$
 C_j=(V_i\otimes T_k)^* .
$$
Use expanded modes $V_i\oplus C_i\oplus T_i$. Put
$$
             S(B)=B+P+\sum_{(i,j,k)\text{ cyclic}}D_i,
 \qquad D_i=\sum_{a=1}^{n_i}\sum_{b=1}^t e_a^{V_i}\otimes e_{ab}^{C_j}\otimes e_b^{T_k}
$$
with factors placed in the indicated modes. Thus $D_i$ represents the identity pairing between the copy and its two factors. The tag tensor is fixed across endpoints.

## 2. Recovering all comparisons

The covectors on mode $i$ giving contractions of rank at most $t$ are exactly $C_i^*$, extended by zero on the other two summands. Indeed a nonzero tag coordinate gives a submatrix on $V_j,C_k$ of rank $n_j$. With nonzero primary coordinate, the submatrix on rows $V_j,C_j$ and columns $V_k,T_k$ is block diagonal, with a nonzero slice of $B$ and a block of rank $t$. A pure copy covector gives an arbitrary matrix on $T_j,V_k$, with rank at most $t$, and the map onto that matrix space is bijective. These facts prove conciseness too.

Every comparison therefore transports $C_i^*$ contragrediently, and the two supports of its contraction space give $T_j$ and $V_k$ separately. Cycling recovers all primary and tag subspaces. A comparison on the original vectors may at first have shears from $C_i$ into $V_i$ or $T_i$. In fact each is zero. In the transformed $D_i$, a shear at $C_j$ contributes to one of the types $(V_i,V_j,T_k)$ or $(V_i,T_j,T_k)$. All six cyclically obtained types are distinct and absent from the target. Since the primary and tag maps are invertible and the copy flattening of $D_i$ has full rank, each shear vanishes.

The pure primary and pure tag components now require respectively an original comparison $g$ from $B$ to $B'$ and an automorphism $h$ of $P$. The copy component on $C_j$ is forced by $D_i$ to be $(g_i\otimes h_k)^{-\mathsf T}$. Conversely any such $g,h$ extend by these formulas, and the copy determinant equals
$$
                   (\det g_i)^{-t}(\det h_k)^{-n_i}=1.
$$
Thus the transporter is explicitly the product of the original transporter and the tag automorphism group, with each of the three determinant coordinates unchanged. For standard unitary comparisons over $\mathbf F_4$ the orthogonal sums also give exactly the unitary version of this assertion, since tensor products and inverse transposes preserve unitarity.

## 3. Ordinary pair adjoints are scalar

Take the pair $i,j$ with $i,j,k$ cyclic. Suppose $x_iS(B)=y_j S(B)$. Contracting against $C_k^*$ yields all simple tensors in $T_i\otimes V_j$, so $x$ on $T_i$ and $y$ on $V_j$ equal the same scalar, with no component outside those spaces. Subtract this scalar on the entire pair.

* Contract on $T_k$. On the left only the $D_i$ term can survive, since $x$ kills $T_i$. On the right the first factor is in $V_i+T_i$. Projecting onto $C_i$ proves that $xV_i$ has zero $C_i$ component, by the full primary support of $D_i$.
* Contract on $V_k$. The terms now come from $B$ and $D_k$. Project onto $(V_i\oplus T_i)\otimes V_j$. On the right the $B$ term vanishes since $y$ kills $V_j$, and the $D_k$ term has first factor $C_i$. On the left the $D_k$ term has second factor $T_j$. Thus $x$ kills $V_i$ by the previous step and conciseness of $B$.
* Return to the $T_k$ contractions. The left side vanishes. On the right the two terms have disjoint first factors $V_i$ and $T_i$, so $y$ kills $C_j$ by $D_i$ and $T_j$ by conciseness of $P$. Hence $y=0$, forcing $x=0$ by conciseness.

This proof uses neither Hermitian adjoints nor any condition on the original pair algebras. It is unchanged by field extension. In particular even the ordinary algebras contain no nonzero nilpotent operator.

## 4. The general finite-field consequence

Take $P$ to be the matrix multiplication tensor
$$
             M_m=\sum_{a,b,c=1}^m e_{ab}\otimes e_{bc}\otimes e_{ca},
 \qquad m=q-1,\quad t=m^2 .
$$
It is concise. Its algebra of movable operators on each pair is the full matrix algebra on the shared index, repeated on the other index. Indeed contract the remaining mode to fix both nonshared indices. Equality on the sum over the shared index forces transposed matrices on the two corresponding slices, independent of the nonshared indices. Conversely such matrices work. An automorphism normalizes each of the two matrix factors on every mode. Removing the inner action on one factor leaves its commutant, the other factor. Innerness follows by choosing a basis via the images of the first-column matrix units. Each mode map is therefore a tensor product of two $m$-dimensional maps. Its determinant is one because both contributions are $m$-th powers.

For arbitrary input systems use [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md) first, with the desired characters, including the three original determinants for the identity profile. Its output is concise. One can ensure the side lengths exceed $t$ by including extra named fixed lines of zero determinant weight before the construction. Each extra role enlarges the corner space $W$ of that construction, which sits inside the regular algebra present in each final mode. The extra lines have their unit vectors fixed so the profile is unchanged. Apply Sections 1–3. All dimensions are polynomial for fixed $q$.

Thus for ordinary three-tensor comparison as well as special-linear comparison the restriction to scalar pair adjoints has the full respective reduction degree over the fixed field. For the ordinary assertion take zero weights or simply test nonemptiness of the retained profile. The converse in each case uses the unrestricted problem directly.

## 5. A tag with zero Gram matrices

For the balanced application over $K=\mathbf F_4$ use $P=M_3\otimes E$ with factors grouped by mode, where
$$
                 E=\sum_{a+b+c=0\ \text{in }\mathbf F_2}
                         e_a\otimes e_b\otimes e_c .
$$
Here $t=18$. The two rows at every flattening of $E$ are independent, disjoint and of even weight. Thus $P$ is binary and concise with zero Gram matrices.

For completeness, its ordinary automorphism determinants are all one. In every pair of $E$ the remaining contractions are $I$ and the transposition matrix $R$. The algebra of movable operators is the commutant of $R$, namely the two-dimensional algebra $K[R]$ with square-zero radical $(I+R)$. For concise grouped products the pair algebras tensor. Indeed their single-slot images on the tensor are tensor products of the single-slot images for the factors, and the intersection of two product subspaces is the product of their intersections by adapted bases. Conciseness identifies each algebra with its acting operators via this intersection.

Thus the pair algebra on a tag mode is $M_3(K[R])$. Its radical acts with image of dimension nine, and on this image and the quotient its semisimple algebra is $M_3(K)$ acting with multiplicity three. Each automorphism preserves the radical image by normalization. On each layer a normalizer of the displayed matrix factor acts by a tensor product of two three-dimensional maps by the preceding commutant argument. Its determinant is one on each layer, as required.

For a balanced input of odd side $n>18$ divisible by three, $S(B)$ has side $19n+18$, odd and divisible by three. At each flattening the five summands have distinct support types on the two opposite modes, so cross terms vanish. The primary rows have Gram $I+tI=I$, copy rows have Gram $I$, and tag rows have Gram $nI+0=I$. Thus the output is balanced.

## 6. Descent and the residual question

The construction is defined over the binary field and hence commutes with coefficient conjugation. By Section 2 every unitary comparison of $B$ with $\bar B$ extends with the same determinants to one of $S(B)$ with its conjugate, and conversely the restriction of every such comparison is a comparison of the original cubes with the same determinants.

If $U$ gives a unitary binary presentation of $B$, extend $U$ with identity on the tags and the prescribed copy maps. The result takes $S(B)$ to $S(UB)$, a binary cube. If $U$ is special unitary so is the extension. Thus the ordinary binary promise lifts, and the last two comparison determinants remain one. If the output has a special comparison to its conjugate then so does $B$, which by the input promise has a special binary presentation. Its extension verifies the final promise at the output. This proves the claimed one-cube reduction for $n>18$. Bounded sides can be decided separately as a finite set. For a reduction requiring actual promised outputs on those sides, use one positive and one negative large example from Section 4 of [A common degeneration and a determinant test on balanced cubes](../BalancedCubeDeterminants/Networks.md), expanding each as above.

In particular, over the four-element field [the special-linear reduction question](https://arxiv.org/pdf/2306.03135#page=10) is equivalent to reducing the single remaining determinant to ordinary TI even when every ordinary pair adjoint is scalar. Use the single-cube equivalence linked at the start with this construction on each promised call. The reduction need not test the promises. It can be extended by a polynomial clock and arbitrary well-formed outputs off the promise.

The reduction explains a limitation of using only the radicals or matrix factors of the three pair algebras to find marks. On these outputs all three radicals vanish and every movable operator is scalar. Other information survives. For example, the rank loci of Section 2 still recover the original spaces and tensor. No lower bound against general use of that information follows.

## 7. Two obstructions survive the scalar restriction

First consider the positive and negative single-cube examples after the balanced embedding in Section 1 of [A common degeneration and a determinant test on balanced cubes](../BalancedCubeDeterminants/Networks.md). At the same input format they degenerate under the same special-linear cocharacter to a common point for the action on pairs consisting of the tensor and its conjugate regarded as a covector. Use examples with original sides greater than eighteen, increasing the number of unused fixed roles in the preliminary character construction if needed.

The degeneration persists on applying $S$. Extend each primary change $g_i$ by identity on the tags and by $(g_i\otimes I)^{-\mathsf T}$ on $C_j$. These maps remain special linear. They fix all new identity terms and the tag tensor, and the contragredient maps fix the dual background for the same reason. The extensions take the two primary pairs to their previous common limit while leaving this new background fixed. Thus even among promised cubes with only scalar ordinary pair adjoints there are opposite answers on which **all polynomial invariants of this algebraic action coincide**. This does not concern arbitrary functions invariant under just the finite unitary group.

Second, start with the binary positive family with bounded first projection in [Arbitrary square-zero marks and the cost of fixing a subspace](Arbitrary.md). The third projection is bounded as well. In Section 1 of that proof $R$ is proportional to $\bar L$ on the used indices, and all other factors and middle summands on the third mode have bounded dimensions. The expanded first mode uses both original projections since $C_1=(V_3\otimes T_2)^*$. Therefore the expanded binary cubes still have bounded first projection by Section 2 and the constant size of the tag automorphism group. Now change basis on the *entire expanded first mode* by arbitrary special unitary matrices. All these inputs are positive and the scalar pair property is invariant. The proofs of the [subspace](Subspaces.md), [arbitrary square-zero](Arbitrary.md) and [Hermitian](Counting.md) lower bounds use only the bounded first projection of the binary starting cube, the promises and the odd dimension divisible by three. Hence the same exponents apply with the expanded dimension on this infinite sequence. This gives obstructions to input-independent lists within the scalar restriction itself.
