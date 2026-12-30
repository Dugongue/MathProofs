# A limit on equivariant lists of commutative algebras

Over $K=\mathbf F_4$ there are promised balanced cubes with a binary presentation, even with all three ordinary pair adjoint algebras scalar, for which no polynomial-size equivariant list can supply the small field ranks used in [Reading the last determinant with a product of finite fields](FieldProducts.md). These examples nevertheless admit an ordinary determinant test. The distinction concerns how marks are selected.

## 1. A precise restriction on the rule

On the first mode $V$ allow a flag with a finite product of extension fields acting unitally on each layer. The mark specifies the embedded algebras, without naming their factors or choosing generators. Measure the largest dimension of a factor module over its own field. Ignore factors acting by zero. This model includes a commutative algebra with radical filtration and reduced action on the layers. Arbitrary further data can be dropped when applying the bound.

Assume the list of marks is carried to the corresponding list under special unitary changes of the input. We need only that the set of entries be invariant under the special unitary stabilizer. Thus each stabilizer element may permute the list arbitrarily.

**Theorem.** Let $t$ grow through odd multiples of three and put $r=(t-1)/2$. For all sufficiently large $t$ the following holds. There are positive examples of side $t^2$, and examples of side $19t^2+18$ with all ordinary pair adjoints scalar, for which either the list has at least $4^{r-1}-1$ distinct entries or each entry has a field rank at least $r$. The empty list supplies no mark. There is no bound on the number of fields, the degrees of the fields or the number of flag steps.

## 2. A small permutation action

Every action of $\mathrm{SL}_r(4)$ on fewer than $4^{r-1}-1$ letters is trivial. Consider the subgroup
$$
                 U=\{I+\sum_{j=2}^r x_j E_{1j}: x_j\in K\}.
$$
Its nontrivial complex characters form one orbit under $\operatorname{diag}(1,\mathrm{SL}_{r-1}(4))$. Indeed they are indexed by nonzero columns via the absolute trace pairing, and the special linear group is transitive on nonzero columns in dimension at least two. In the complex permutation module, commuting involutions from $U$ diagonalize simultaneously. One nontrivial character would force all of them and hence the stated lower bound on dimension. If $U$ is killed, its conjugates give all elementary matrices. These generate the group by elimination.

Consequently, if this group acts on a space of dimension less than $4^{r-1}-1$ and normalizes a product of fields in its endomorphism algebra, it centralizes that algebra. There are at most as many nonzero factors as dimensions, so each field is preserved. Its automorphism group is cyclic, whereas the special linear group is perfect by the elementary commutator formula $[I+aE_{ij},I+E_{jk}]=I+aE_{ik}$ for distinct indices.

## 3. The modules in the example

Use the binary matrix multiplication tensor
$$
               C_t=\sum_{a,b,c=1}^t e_{ab}\otimes e_{bc}\otimes e_{ca}.
$$
The row supports at every flattening are disjoint of odd size. It is balanced. All unitary automorphisms have all determinants one by [the matrix factor calculation](../BalancedCubeDeterminants/Networks.md), Section 4, applied with residual dimension one. In brief the two-slot algebra on each mode is a full $t$ by $t$ matrix algebra with multiplicity $t$. A normalizing change is a tensor product of two $t$ by $t$ maps, with determinant a $t$-th power. Thus the binary tensor satisfies the positive promise.

On the shared index $b$ act by $L$ and $L^{-\mathsf T}$ in the first two modes. These changes preserve the tensor and are unitary when $L$ is. Write $K^t$ as $r$ hyperbolic planes and one perpendicular unit line. In each orthonormal pair $e,f$ take $e+f,\omega e+\bar\omega f$ for $\omega\in K\setminus\mathbf F_2$. Each vector is isotropic and the cross pairing is one. On the two isotropic halves and last line use
$$
                       L=\operatorname{diag}(A,\bar A^{-\mathsf T},1),
                       \qquad A\in\mathrm{SL}_r(4).
$$
This embeds the group of Section 2 into the special unitary stabilizer. The first mode contains its natural $r$-dimensional module. This module remains simple over an algebraic closure since the elementary matrices span all off-diagonal matrix units after subtracting the identity and their products give the diagonal units.

The same module survives on applying [the scalar pair construction](../SquareZeroDeterminants/ScalarPairs.md), Sections 1–6, once. The original first mode remains an invariant direct summand under the lifted subgroup, using identity on the tags. That construction preserves the promise, makes every ordinary pair adjoint scalar and gives side $19t^2+18$.

## 4. The obstruction and its scope

For a shorter list every entry is fixed by this subgroup. For large $t$ both displayed dimensions are below $4^{r-1}-1$. Each layer algebra is therefore centralized by the subgroup. Extend scalars to the algebraic closure. Each field splits into one scalar factor per field embedding, with each summand having dimension equal to the original rank over that field. These summands are individually invariant. If every rank were less than $r$, no composition factor of the whole filtered space could have dimension $r$. This contradicts the natural simple module in Section 3 and proves the theorem.

The proof also applies to lists of orbits of marks under changes acting trivially on a common associated graded space, whenever the flag and its layer algebras are well defined on each orbit. It does not apply to arbitrary determinant-neutral changes on the graded pieces.

A comparison need not carry every auxiliary flag to the conjugate of that flag. In particular the existence theorem for one compatible field product does not imply an equivariant list. Pair-dependent choices, non-equivariant choices, and keeping the noncommutative factors available for determinant cancellation all escape this restriction. In the present examples one can use the two-slot algebra before the scalar pair construction and [quadratic recovery](QuadraticRecovery.md) to undo the added copies afterwards. Thus the example gives no lower bound on general decision reductions.
