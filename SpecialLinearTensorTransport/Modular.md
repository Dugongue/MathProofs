# A modular obstruction to invertible exterior and symmetric flattenings

Let $k$ have characteristic $p>0$, put $b=p+2$ for $p\ge3$ and $b=5$ for $p=2$, and let $H=A_b$ be the alternating group. Suppose that $H^r$ acts linearly on $A$ and each individual factor acts nontrivially. For $p>2$ suppose also that some $p$-cycle in each factor has a regular Jordan block of size $p$ on $A$. This latter hypothesis holds for permutation actions with every factor acting nontrivially. For $p=2$ it is automatic for a double transposition.

Take a tensor $T:Y\to A\otimes Z$ with $Z\ne0$. For either exterior powers or symmetric powers, written $B^i$, consider
$$
 L_T:B^{p-1} A\otimes Y\longrightarrow B^p A\otimes Z,\qquad
              x\otimes y\longmapsto x T(y)
$$
using the respective multiplication on $A$. Suppose $L_T$ is invertible. Suppose also that each element of $H^r$ acts on $A$ by a $g$ which can be lifted to a comparison
$$
                    T f=(g\otimes h)T.
$$
The choices on $Y,Z$ need not be unique, need not give a group action and may even exist only after extending scalars to the algebraic closure.

**Theorem.** Put $m=2$ for $p=2,3$ and $m=(p-1)/2$ otherwise. Then
$$
                     \dim Z\ \ge\ 2^{\,r(1-1/p)/m}.
$$

In particular in characteristic two, $r$ disjoint alternating groups on five letters force $\dim Z\ge2^{r/4}$ for both of the first square multiplication tests in [Orientation](Orientation.md). The result even allows arbitrary extra actions on additional coordinates of $A$. It rules out polynomial-size versions of the construction in [Invertible](Invertible.md) in characteristic two whenever the indicated symmetries of the input must still lift and act nontrivially on $A$. It does not rule out encoding a decision problem without those symmetries.

The alternating-group test here has a different mechanism from [Marginals](Marginals.md). The latter uses extra symmetries of small tensor systems to obstruct determinant gadgets. Here a single output coefficient forces freeness under a cyclic group at the characteristic. The choice of coefficient uses distinct indices even for symmetric powers, an important distinction in positive characteristic. For context see [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) on repeated indices and tensor operations, and [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) on the complexity problem. Neither an asymptotic circuit bound nor a lower bound on decision reductions is needed here.

## 1. From arbitrary lifts to projective actions

Work over the algebraic closure. Regard $T$ as the tuple of arrows $Y\to Z$ obtained from a basis of $A^*$. Split it as a direct sum of indecomposable tuples. This means simultaneous direct sums in $Y,Z$, without splitting $A$. Invertibility passes to every summand. In particular every nonzero summand has nonzero output, since both power spaces are nonzero by the block hypothesis.

We recall the short argument for uniqueness. The endomorphism algebra of an indecomposable tuple consists of pairs commuting with the arrows. Each element is invertible or nilpotent, by decomposing both spaces into eventual kernel and eventual image. The nonunits form an ideal $J$. Indeed a product with a nonunit is a nonunit by finite dimension, and if a sum of two nonunits were invertible, normalization would write $1$ as a sum of two nonunits, impossible since the complement of a nilpotent is invertible. The quotient is scalar since every endomorphism has an eigenvalue. The ideal is nilpotent, since if a nonzero power $I$ had $JI=I$, in a minimal generating list for $I$ one could express the last generator using coefficients in $J$ and then eliminate it.

Given a second decomposition, write the identity on one indecomposable summand of the first as a sum of composites through the summands of the second using inclusions and projections. Some composite is invertible, identifying the first summand with a direct summand of one of the second, hence with that entire summand. The projection to this second summand restricts to an isomorphism on the first, so one can substitute the first for it and pass to the quotient. Induction gives uniqueness up to isomorphism and order.

Changing coordinates on $A$ therefore permutes the occurring isomorphism classes under $H^r$. Fix a class, with stabilizer $D$ of index $d$. On a representative $T_0:Y_0\to A\otimes Z_0$ each member of $D$ lifts individually. All lifts normalize the above ideal by conjugation. Consequently we may pass to
$$
                \bar Y=Y_0/JY_0,\qquad \bar Z=Z_0/JZ_0.
$$
Here $JY_0$ is the sum of images of first components, and likewise for the second. The resulting tensor still has invertible multiplication map. Indeed $L_{T_0}$ intertwines the components of every element of $J$, so it carries $B^{p-1}A\otimes JY_0$ exactly onto $B^p A\otimes JZ_0$. Also $\bar Z\ne0$ by nilpotence.

Two lifts of the same group element now differ by the **same scalar** on $\bar Y,\bar Z$, since their ratio is a unit of the endomorphism algebra. Hence these spaces carry projective actions of $D$ with the same multiplier, and the induced multiplication map intertwines the actions. Finally,
$$
                         \dim Z\ge d\dim\bar Z,
$$
because every class in the orbit occurs and has the same output dimension.

## 2. Many entire factors stabilize a class

At least $r-\log_2 d$ individual factors are contained in $D$. To see this let $I$ be the coordinates where the projection of $D$ is proper and let $J_0$ denote the rest.
The projection onto $J_0$ is a product of diagonal copies of $H$ on disjoint clusters, allowing automorphisms in each coordinate. Indeed add one full coordinate at a time. The kernel of projection to the preceding ones maps to a normal subgroup of the new simple group, hence either supplies the full new factor or is trivial. In the second case the new map is a surjection from the preceding product, factoring through just one factor by normality and commutation.

The kernel in $D$ of projection onto $I$ surjects onto this cluster product. Otherwise its image is a proper normal subgroup and the quotient surjects onto $H$, since normal subgroups of the product are products of factors by taking commutators. This would give a surjection to $H$ from a subgroup of the product of the proper projections. That is impossible. Filter the subgroup by successive coordinate kernels. Each successive quotient has order less than $|H|$, and the images of the kernels under a surjection would have to fall from $H$ to the identity in one step by simplicity.

Thus singleton clusters give entire factors. If there are $c$ clusters, then
$$
 d\ge 2^{|I|}|H|^{|J_0|-c}.
$$
There are at most $2(|J_0|-c)$ coordinates in nonsingleton clusters. This proves the assertion since $|H|\ge4$.

## 3. Freeness from one coefficient

Fix one entire factor in $D$. Take $u$ a $p$-cycle for odd $p$ as in the hypothesis or a double transposition for $p=2$. The latter acts nontrivially by simplicity and thus has a regular block. Normalize its two lifts on $\bar Y,\bar Z$ by a common scalar to have $p$th power one, possible by Section 1. We now have honest actions of $C_p$ on all spaces involved.

Write $A=P\oplus Q$ for invariant summands with $P$ regular, and choose a cyclically permuted basis $a_1,\ldots,a_p$ of $P$. In $B^pA$ projection onto the monomial $a_1\cdots a_p$ is an equivariant split projection to the trivial module.
The exterior sign is trivial in the field. Only the $p$ monomials missing one of these labels in $B^{p-1}A$ can contribute to that coefficient of a product with one vector. Their span $W$ is a direct summand isomorphic to the regular module by cycling one basis monomial, with signs if needed. The complementary monomials form a stable subspace in both powers since $Q$ is invariant.

Consequently the projected multiplication is a split surjection
$$
                          W\otimes\bar Y\longrightarrow\bar Z .
$$
A section is obtained by inserting the indicated output monomial, applying the inverse multiplication and projecting to $W\otimes\bar Y$. The latter space is free over $k[C_p]$ since tensoring the regular representation with any module gives copies of the regular representation, by using the translates of a basis over the identity label. A direct summand is again free by uniqueness of Jordan block sizes. In particular for $z=\dim\bar Z$, **every** representative $U$ of the projective action of $u$ satisfies
$$
                  \operatorname{rank}(U-\lambda I)\ge (1-1/p)z
                         \qquad\text{for every scalar }\lambda.
                  \tag{1}
$$

## 4. Simultaneous weights

Express $u$ as a product of $m$ elements of odd prime order distinct from $p$, each inverted within the factor.

* For $p=2$ use two three-cycles, for example $(123)(124)=(13)(24)$ with right factor acting first.
* For $p=3$ use two five-cycles, as $(12345)(12543)=(132)$.
* For $p\ge5$ use $(123)(345)\cdots(p-2,\ p-1,\ p)$ after numbering along the cycle.

A three-cycle can be inverted by a transposition on its support together with a disjoint transposition. A five-cycle can be inverted by a double transposition. Relabeling the examples preserves all the assertions.

By (1), in each entire factor one of these elements $t_i$ has largest eigenspace of dimension at most $(1-\delta)z$ for $\delta=(1-1/p)/m$.
Indeed replace each representative by its most frequent eigenvalue times the identity. The rank of the difference of products is at most the sum of the individual ranks of differences by telescoping.

Representatives from distinct factors commute exactly. Their commutator is scalar and, for fixed representative of one factor, is a homomorphism in the other, hence trivial by perfectness. Normalize a representative $M_i$ of $t_i$ to have order dividing its odd prime order $e$. If inversion conjugates it to $\alpha M_i^{-1}$, then $\alpha^e=1$, so multiplying $M_i$ by a suitable $e$th root of unity ensures exact inversion. This does not change eigenspace sizes.

The $M_i$ are simultaneously diagonalizable. In a common eigenbasis the average number of coordinates with eigenvalue different from one is at least $\delta$ times the number of entire factors. Pick a weight attaining at least this average. Each such coordinate can be inverted independently by the indicated conjugation, changing the eigenvalue since the order is odd. All resulting weights occur and are distinct. Hence
$$
              z\ge 2^{\delta(r-\log_2 d)},\qquad
              \dim Z\ge dz\ge 2^{\delta r}.
$$
This proves the theorem.

For fixed $p$ the exponential dependence in this symmetry test is natural. Given any tensor with the required invertibility for the same $A$, one may take the direct sum on the two other spaces of all its $H^r$-translates, with repetitions. The new multiplication map is block diagonal and invertible. Each symmetry of $A$ from the group lifts by permuting the summands. This observation gives no efficient way to maintain determinant information.

