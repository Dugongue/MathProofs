# A degree-free obstruction to equivariant reductions of special-linear tensor isomorphism

Fix an infinite field $k$ of any characteristic. For two based three-tensors the special-linear question asks for one triple of determinant-one matrices over $k$ carrying the first tensor to the second. Ordinary comparison allows general linear maps. We use covariant coordinates.

## 1. Statement

Let $b\ge 2d$, $d\ge3$, $n=21b$ and $r=\lceil b/d\rceil$. An encoding takes two input tensors of shape $(n,n,n)$ to two lists of tensors to be compared by ordinary isomorphism. Each tensor in a list lies in a product of at most $d$ spaces or their duals. One base change per space acts throughout its list. All spaces are fixed in this format. Fixed auxiliary tensors may be included. Assume the encoding decides special-linear isomorphism on every input pair.

Fix the second input at the tensor $T$ of Section 2. Write $F(X)$ for both output lists together on input $(X,T)$. Assume the following.

1. On a Zariski open neighborhood of $T$ the entries of $F$ are rational functions regular there. In particular arbitrary polynomial formulas are allowed.
2. For every triple $g$ of determinant-one monomial matrices there are output base changes $h$ over $k$, one tuple on each list, with $F(gX)=hF(X)$ as rational maps. The choices may depend on $g$ and on the fixed second input. They must be independent of $X$ but need not multiply coherently.

**Theorem.** Some individual output space has dimension at least $\binom{n}{r}$. At fixed arity this excludes polynomial-size encoders in this model, without any degree bound.

The [bounded-degree finite-field obstruction](../TensorDeterminantLowerBounds/DegreeDimension.md) used the degree budget to control weight support. Here we use repeated unbalanced concise summands. Each untouched summand forces the three missing determinant weights to vanish simultaneously. We also split the weights of a group of lifts over the rationals. The theorem leaves unrestricted polynomial-time many-one reductions open.

## 2. A test tensor

Use $U=k^6$ with ordered basis and $W=(\Lambda^2 U)^*$. In three copies of $E=U\oplus W$ put
$$
 T_* = \sum_{i=1}^3 D_i + e_1\otimes e_2\otimes e_3 + e_4\otimes e_5\otimes e_6 .
$$
Here $D_i\in W_i\otimes U_j\otimes U_l$ in the corresponding slots represents the alternating inclusion $\Lambda^2 U\hookrightarrow U\otimes U$ in order $j<l$, with $e_a\wedge e_c\mapsto e_a\otimes e_c-e_c\otimes e_a$. Set $T=T_*^{\oplus b}$ with consecutive ordered blocks. Each nonzero coordinate of $T$ belongs to a single block and uses at most one $W$ index.

**Stabilizer claim.** The product of the three determinants of any automorphism of $T$ belongs to $\{1,-1\}$, even geometrically.

First work with one summand over the algebraic closure. In any mode the covectors vanishing on $U$ give slices of rank at most six. If the restriction to $U$ is nonzero the two off-diagonal rectangles have rank five each by contraction on the alternating inclusion. The opposite $W,W$ rectangle is zero, so the rank is at least ten. This proves conciseness since contracting only the $W$ coordinate is injective. Thus all automorphisms preserve each $U$. Write $a_i$ for the maps there and $c_i$ for their maps on the quotients $W$.

Preserving the one-$W$ parts forces $a_j\otimes a_l$ to preserve the alternating subspace. The two maps are proportional. Indeed after removing a common map this says $I\otimes A$ preserves that subspace. Applying to each $e_s\otimes e_t-e_t\otimes e_s$ forces the off-diagonal entries of $A$ to vanish by the zero diagonal rule and forces all diagonal entries equal. Write $a_i=\lambda_i a$. Then $c_i$ is the inverse dual of $(\lambda_j\lambda_l)\Lambda^2 a$.

Project the pure $U$ part to $\operatorname{Sym}^3 U$. The contributions from shears vanish. Hence $(\lambda_1\lambda_2\lambda_3)\operatorname{Sym}^3(a)$ fixes the cubic $x_1x_2x_3+x_4x_5x_6$. Absorb a cube root of the product into $a$ to arrange $\prod_i\lambda_i=1$. The gradient-zero locus of this cubic is the union of the nine coordinate planes obtained by selecting one axis per triple. The nonzero intersections of distinct planes recover the six axes. Hence $a$ is monomial and the two triple products of its nonzero entries are both one. In particular $\det a=\pm1$. The claim for one block follows from $\det(\Lambda^2 a)=(\det a)^5$ and cancellation of the $\lambda_i$ factors.

For the sum use the [centroid argument](../GraphProfilesAndTensorSums/Centroid.md). A centroid idempotent $P$ gives automorphisms $(I+tP_1,(I+tP_2)^{-1},I)$ and the corresponding permutations for $t\ne-1$, by splitting along that idempotent. In a single block the two moving $U$ maps in such a pair are scalar since the third is the identity. Vary the pair to see each $P_i|_U$ is scalar. If these restrictions are $\epsilon_i I$, transferring between the two $U$ slots on each one-$W$ component gives $\epsilon_j=\epsilon_l$ and the same scalar on the corresponding $W$ quotient. Thus $P$ has just one eigenvalue and is zero or identity. Consequently the $b$ displayed summands are exactly the primitive centroid summands. Automorphisms permute them and the determinant factors of the permutations are signs. This proves the claim.

## 3. Splitting the input diagonal weights

Let $D$ be the product of the three determinant-one diagonal tori. Clear denominators by the least common polynomial denominator $Q$ of the entries of $F$, chosen up to a unit. It is nonzero at $T$ by unique factorization and local regularity. An invertible constant change of output coordinates preserves that denominator up to a unit.
 Thus $Q(gX)$ is a scalar multiple of $Q(X)$ for the specified monomial group. In particular $Q$ is an eigenvector under $D$, and its character is invariant under arbitrary coordinate permutations in each mode, since permutation matrices can be corrected by diagonal signs. The only invariant character is trivial. Indeed in each mode the character lattice is $\mathbb Z^n/\mathbb Z\mathbf1$ and a permutation fixing a class cannot change a representative by a nonzero constant vector, by summing coordinates. Thus $Q$ is invariant under $D$. Write $P=QF$.

We give details for lifts in arbitrary characteristic. In the product of the input monomial group and the output general linear groups take the Zariski closure $G$ of the group of all pairs $(g,h)$ satisfying the rational identity. The closure of these rational points, with reduced structure, is a smooth linear algebraic group over $k$. Indeed the vanishing ideal after extension is obtained by extending the original ideal, by separating coefficients in a $k$-basis, so the closure is geometrically reduced. The identity after clearing denominators is closed. The projection is onto the input monomial group geometrically by density and closedness of images of algebraic group homomorphisms. The identity component maps onto $D$.

Choose a maximal torus $H$ of $G^\circ$ defined over $k$. It maps onto $D$. We use the existence theorem for maximal tori over the ground field, conjugacy over the algebraic closure and the surjective image theorem for maximal tori, as in [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2022.pdf). The geometric normalizer of $H$ in $G$ realizes all input coordinate permutations. Indeed correct any lift by an element of $G^\circ$ to carry its conjugate torus back to $H$. The correction projects to a diagonal. The action of the normalizer on $X^*(H)$ is finite, since it permutes the finite set of weights in a faithful representation, which span the rational character space.

The rational character spaces admit a retraction
$$
 p:X^*(H)\otimes\mathbb Q\longrightarrow X^*(D)\otimes\mathbb Q
$$
of pullback which commutes with both the normalizer and Galois actions. Average any linear retraction over their combined finite image. Indeed the Galois action through a splitting field normalizes the geometric normalizer action, and acts trivially on $X^*(D)$. This is averaging in rational vector spaces even in positive characteristic.

## 4. Small output spaces force unwanted rescalings

Suppose all output dimensions are less than $\binom nr$. On each output space consider each geometric $H$-weight $\chi$ and its projected weight $p(\chi)$, a triple of rational vectors modulo constant vectors. Its orbit under independent permutations has size at most the space dimension, by the normalizer action.

In each mode a most frequent value has multiplicity greater than $n-r$. Otherwise, if a multiplicity lies in $[r,n-r]$, its index set alone has at least $\binom nr$ possible positions. If all are smaller than $r$, group values until their total multiplicity first reaches $r$, still at most $2r-2\le n-r$, with the same conclusion. These counts work modulo constants because permutations preserve the sum of a representative. Subtracting the unique most frequent value in each mode gives a representative $v(\chi)$ supported on fewer than $r$ positions per mode. Its **total** support is also less than $r$. For support sizes $s_i$ the orbit size is at least $\prod_i\binom n{s_i}$. If the total reached $r$, decrease the sizes until they sum to $r$, then use the binomial product inequality. This would give at least $\binom nr$.

For an output coordinate in tensor product weight bases let $v$ be the signed sum of the representatives of its factors, using a minus sign on duals. Its total support is at most $d(r-1)<b$. Each monomial of the corresponding coordinate of $P$ has input count vectors
$$
 a_i=v_i+c_i\mathbf1,\qquad i=1,2,3 .
$$
Here $a_i$ counts occurrences of input indices in mode $i$. Indeed torus equivariance equates the pulled-back monomial character with the sum of the output characters, then apply $p$. The count vectors record exponents of coordinate functions evaluated at the transformed input.

If this monomial is nonzero at $T$, choose one whole block missed by the support of $v$ in all three modes. Every factor using that block uses it in all three indices. Counting the factors there shows $21c_1=21c_2=21c_3$. The common $c$ is a nonnegative integer. Each such factor uses at most one $W$ index, so $45c\le21c$. Hence $c=0$. The count vectors of every contributing monomial are therefore exactly $v$. The argument with zero weights also applies to $Q$.

Choose a common positive denominator $L$ for all the $v(\chi)$. For $t\in k^\times$ multiply the first coordinate of the first input mode by $t^L$, calling the result $T(t)$. On each output weight space act by $t$ to the power $L$ times the corresponding coordinate of $v(\chi)$. This is defined over $k$, since the projected weights are Galois invariant and the torus splits over a separable extension. Duals acquire the inverse multipliers. The count identity gives exactly $P(T(t))$ by this action on $P(T)$, and $Q(T(t))=Q(T)$. Thus the two output lists at $(T(t),T)$ are still ordinarily isomorphic wherever the formulas apply, since those at $(T,T)$ were isomorphic.

Infinitely many $t$ remain in the given open neighborhood and some have $t^L\notin\{1,-1\}$. For these the stabilizer claim precludes a special-linear comparison. This contradiction proves the theorem.

The rational hypothesis concerns the ambient tensor coordinates. Operations defined separately on lower-dimensional strata, including extraction of subspaces by rank decisions special to that stratum, can evade it. The proof imposes no lower bound on such reductions or on arbitrary decision algorithms.
