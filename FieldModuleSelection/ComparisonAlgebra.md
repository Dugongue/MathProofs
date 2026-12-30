# Selecting field modules from linear constraints on comparisons

Work over $K=\mathbf F_4$ with two systems of named spaces and bounded-order tensors. Keep the original comparison throughout. Measure a fixed number of products of determinants by vector weights $w_s$ modulo three on the roles $s$, including the case of three simultaneous special-linear conditions.

We give a sufficient condition determined by the two inputs. It needs no supplied algebra, centre matching, invertible comparison or stabilizer generators. Failure of the condition does not decide isomorphism.

## 1. Using both directions

Write $X=\bigoplus_s X_s$ and $Y=\bigoplus_s Y_s$ for the source and target sums. Take linear spaces $L\subseteq\bigoplus_s\operatorname{Hom}(X_s,Y_s)$ and $M\subseteq\bigoplus_s\operatorname{Hom}(Y_s,X_s)$ containing respectively $g$ and $g^{-1}$ for every comparison $g$, written as a block sum. Keep linear relations between different roles.

On $W=X\oplus Y$ generate the associative algebra $A$ by the projections $p,q$ onto $X,Y$, the lower off-diagonal copies of $L$ and the upper off-diagonal copies of $M$. Multiplication and linear span until stabilization take polynomial time. Each $W_s=X_s\oplus Y_s$ is an $A$-module. Adding separate role projections to the generators can destroy shared factors.

Write $J=\operatorname{rad}A$ and $A/J=\prod_i M_{n_i}(E_i)$. These data, including the maps to matrix coordinates, are deterministic polynomial-time data in fixed characteristic by Rónyai's decomposition result as given in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Only ordinary associative algebra decomposition is used.

In each factor the complementary projections must have equal ranks. Indeed the off-diagonal elements $u,v$ from any comparison and inverse satisfy
$$
                 vu=p,\qquad uv=q,\qquad u=qup,\qquad v=pvq.
$$
Reject on any mismatch. Otherwise use bases of the two images in each factor to put the projections in standard position, of rank $d_i=n_i/2$ each. The residue of $u$ has a lower-left block $T_i\in\mathrm{GL}_{d_i}(E_i)$. There is no unknown permutation of factors. The same element of a known algebra acts on both sides of every layer.

Let $m_{sai}$ be the number of copies of the natural $E_i^{2d_i}$ module in the $i$-part of $J^aW_s/J^{a+1}W_s$. Define
$$
             c_i=\sum_{s,a}m_{sai}w_s\pmod 3,\qquad
             b(A)=\max_{c_i\ne0}d_i
$$
with empty maximum zero.

**Theorem.** Given the two linear spaces, if $b(A)=O(\log(N+2))$ for input length $N$, simultaneous prescriptions reduce deterministically to one ordinary three-tensor comparison of polynomial size. There is no bound on the field degrees, number of factors, number of occurrences or ranks with $c_i=0$. The criterion can be tested for any fixed constant in the logarithmic bound.

**Proof.** The projected radical filtrations on $X_s$ and $Y_s$ correspond exactly under every comparison by the identities for $u,v$. In each layer choose a basis over $E_i$ of the first diagonal matrix unit image and propagate it by the first column of matrix units. Expand over $K$ in a common field basis and project by $p,q$. Lifts of matrix units to $A$ may be arbitrary since $J$ kills the layer. Lift and concatenate the projected bases into adapted frames $P_s,Q_s$ on the two ends. This requires no comparison.

In these coordinates the maps on the simple copies are precisely $T_i$. Hence
$$
 \det g_s=\frac{\det Q_s}{\det P_s}
       \prod_i N_{E_i/K}(\det_{E_i}T_i)^{\sum_a m_{sai}}.
$$
Triangular off-diagonal terms disappear.

Retain the flags by inclusions and their quotients by projections. In one occurrence of each active factor retain a single natural summand on both sides by its based inclusion. Mark its scalar multiplications by a basis of $E_i$ using the same field table on both ends. These requirements extend every comparison. Over $E_i$ take the exterior algebra on its $d_i$-space, of $K$-dimension $[E_i:K]2^{d_i}$. Wedge products force the top multiplier $\det_{E_i}T_i$. The norm construction of [Reading the last determinant with a product of finite fields](FieldProducts.md), Section 4, gives its norm on a $K$-line. Multiply lines according to $c_i$ and impose the desired scalars divided by the frame ratios. The original constraints ensure every accepted comparison is genuine. Pack by [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md) with trivial output characters. $\square$

If $b(A)=0$, all measured products are explicit constants on the comparison set. In the binary-presentation problem nonemptiness is promised, so the constants decide the query. In general one still tests ordinary comparison.

The construction selects commutative algebras on subquotients. The field on an active occurrence acts by the scalars of $E_i$ in the chosen coordinates. The copies are distinguishable even for equal degrees.

## 2. Getting the spaces from the input

One uniform family of choices for $L,M$ uses variables for all map matrices and their inverses, and the ordinary tensor, inverse and field equations. For unitary maps impose $g^{-1}=\bar g^{\,t}$ by squaring entries. A bounded-order tensor gives equations of bounded degree with inverse variables available. Fix a constant $k$ large enough for the equations used.

In the space of formal polynomials of degree at most $k$, put the equations and close their linear span under multiplication by individual variables whenever the polynomial being multiplied has degree less than $k$. At each step use the entire intersection with degree at most $k-1$. This is polynomial-size linear algebra at fixed $k$. Every resulting polynomial vanishes at every actual solution. A nonzero constant refutes existence. Take all affine-linear consequences in the span and project their common solution space onto the forward and backward variables separately. Take the linear hull of each projection. These are valid $L,M$ regardless of completeness of the degree bound.

One may first add polynomial-size auxiliary tensor data extending every desired comparison. Alternatively use the consequences only to compute $L,M$ and attach the resulting flags, field modules and norm tests to the original comparison. The latter admits a weaker coverage rule.

**Coverage rule.** The equations for selection may discard comparisons if at least one comparison for each required positive answer survives. In this case impose the resulting flags and all repeated-copy actions on the original comparison explicitly. On every layer fix each corresponding natural summand, require its field action by the named scalar arrows, and identify its map with the other occurrences of that factor using identity arrows in the model coordinates. Include inactive factors in these equalities. A retained witness extends. Any other comparison passing the attachments still satisfies the determinant formula. No polynomial consequence is treated as a tensor constraint merely because it was used in preprocessing.

In comparing $B$ to $\bar B$ with a unitary binary presentation one can add $\bar g g=I$ in all modes when selecting the spaces. For a unitary map this is equivalent to $g^t=g$. To see coverage of the whole first profile, let $U$ make $UB$ binary. The comparisons $\overline{Uh}^{-1}Uh$ as $h$ runs over the unitary stabilizer $H$ all satisfy the extra equation. Their first determinants run through $(\det U_1)^{-1}\{\det h_1:h\in H\}$, the full profile. Neither $U$ nor $H$ is an input.

## 3. Refinement cannot increase the active rank

Suppose $A_0\subseteq A_1$ are two such algebras on the same sums with the same projections, and a comparison and its inverse belong to both off-diagonal corners. Then
$$
                              b(A_0)\le b(A_1).
$$
Indeed pass to an algebraic closure of $K$. Each finite extension factor splits into one matrix factor for each field embedding. The corresponding simple multiplicity on each $W_s$ is unchanged for each embedding, by base change on the radical filtration. The extended radical is the radical since it is nilpotent and the resulting quotient is split semisimple.

Restrict a composition series for $A_1$ to $A_0$ and refine each simple factor. If $a_{ij}$ is the multiplicity of the small-algebra simple $i$ in the restriction of large-algebra simple $j$, its weighted count is $c_i^{(0)}=\sum_j a_{ij} c_j^{(1)}$. Thus every active $i$ comes from an active $j$. Applying $p$ is exact on vector spaces with the indicated idempotent, giving $d_i^{(0)}\le d_j^{(1)}$ whenever $a_{ij}>0$. This proves the claim. Increasing the fixed consequence degree cannot worsen this rank on a nonempty solution set.

The generated algebra is the smallest unital algebra containing the projections and forward and backward linear data. The inequality therefore gives optimality for this particular rank measure and those data. Other methods can still exploit relations among its large simple factors.

## 4. Combining independent equations

Allow polynomially many descriptions of the same determinant coordinates on a common enlarged comparison, including [matrix factors](MatrixFactors.md), filtrations, tensor products, duals and the construction above. Keep every small readable line and represent each unknown determinant by a separate formal coordinate in $\mathbf F_3$ after choosing a generator of $K^\times$. Identify unknown coordinates only when the comparison constraints prove they coincide. Use the frame constants in every equation.

For equations $A x+B z=c$ with $x$ readable and $z$ unknown, a requested value of $D x+E z$ is readable whenever $E$ vanishes on $\ker B$. Indeed solve $E=F B$ and use $(D-F A)x+F c$. This equality holds on each actual comparison. No arbitrary solution of the affine system is asserted to lift. The same argument modulo an independently realized joint correction subgroup is given in [Combining one hidden classical action with simultaneous determinant constraints](../TensorDeterminantDescent/JointCriterion.md).

For example, when a common unidentified linear map occurs three times on a radical filtration its three coefficients sum to zero for the single determinant. Two copies contribute its inverse. This recovers the length-three cancellation of [nilpotent markings](../SquareZeroDeterminants/ThreeStepOrientation.md) even if the repeated copies came from unrelated layers or roles and no nilpotent joining them was supplied.

The rank bound need not hold. If genuine automorphisms span the full matrix algebra on a single measured space with nonzero weight, and the space is the only role used for this construction, improving linear consequences valid on all comparisons cannot reduce its rank. Other descriptions and cancellations then matter.

## 5. A gap between preserving all comparisons and preserving all answers

Take the binary tensor $B$ of [Recovering a single field from the minors of a tensor](IntrinsicFields.md), with side $3m$, and the first role alone. Here $\bar B=B$. Even the exact linear spans of all forward and backward comparisons give $b(A)\ge m$. In contrast the exact spans restricted to $\bar g g=I$ give $b(A)=0$ and retain the first determinant profile.

To prove the lower bound use the subgroup generated by the simultaneous shift and the explicit diagonal stabilizer of Section 4 there. Over the algebraic closure write $P$ for the shift and $D$ for that diagonal first map. The operator $P^m$ commutes with $D$ and has three distinct eigenspaces of dimension $m$. On each, $D$ has $m$ distinct eigenvalues and $P$ cycles their lines transitively. Each is therefore simple for the generated algebra and they are pairwise inequivalent by their $P^m$ eigenvalues. Since the identity comparison occurs, adjoining both directions on $X\oplus Y$ simply takes two-by-two matrices over the span of this group. Each of the three simple types in the doubled representation occurs once, giving projected rank $m$ and nonzero weight. Apply Section 3.

For the upper bound every stabilizer acts in split coordinates by a diagonal times a translation. Coefficient conjugation in the original coordinates preserves its translation part since the shift is binary and conjugation preserves the split diagonal algebra. The condition $\bar g g=I$ forces twice the translation to be zero. The side is odd, hence the translation is zero. Section 4 of the same note shows that the remaining first maps are diagonal with period dividing $m$. Over the algebraic closure their doubled algebra is contained in the product of $m$ two-by-two matrix algebras, each acting three times. Every weight of this larger algebra vanishes. Section 3 gives the claimed zero also for the exact restricted spans.

The exact span need not be computed. When the intrinsic field $R$ has odd degree $n$, a comparison with $\bar g g=I$ induces on $R$ by $\kappa g$ the unique involution extending coefficient conjugation. It is the power $2^n$, since the field has order $2^{2n}$. Thus one may add the linear equations
$$
                   g_1 a=\overline{a^{2^n}}\,g_1
                      \quad(a\text{ in a }K\text{-basis of }R)
$$
and their inverse counterparts. The exponent on the right inside the bar is a power in the field algebra. On a rank-one field module, the allowed maps intertwine a specified field transport. With one invertible solution as a reference the forward and backward spaces lie inside the two opposite copies of that field. The projected ranks are therefore at most one. The zero bound above is for exact spans only.
