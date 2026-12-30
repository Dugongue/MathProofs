# Intertwiners in every characteristic

Fix the root bijection. In characteristic two match each pair of slots so that its binary gadgets agree. In every other characteristic match so that its ternary gadgets agree. Thus every gadget needing a change of right side has prime $q$ invertible in the coefficient field $F$.

Use identity on the matched skeleton coordinates, on unchanged gadgets and on all variable fibers. On the remaining row fibers work first over an extension containing a primitive $q$th root $\zeta$. On the assignment hyperplane use the basis of functions

$$
a\longmapsto\zeta^{\lambda\cdot a}
$$

with one representative $\lambda$ of every class modulo the all-ones direction. Use the representative of support at most two whenever there is one. It is unique since the row has length seven. Choose the remaining representatives compatibly with multiplication by nonzero scalars, by choosing a lift of one vector on each projective line and taking its multiples. Use the same choices for both right sides.

The characters form a basis by orthogonality after translating the hyperplane to a vector space. Carry each basis function to the one with the same representative on the target. This is invertible and descends to $F$ since the cyclotomic Galois action permutes both bases compatibly. It preserves constants and coordinate sums, as all nonconstant basis functions sum to zero.

## Simultaneous matrix equations

For any of the indicated pair relations, view its matrix as acting on column functions. The [pair description](Pairs.md) gives the following checks.

* Inside a row the matrix is convolution by a function of differences on the sum-zero subspace. Its eigenvalue on each chosen character is independent of the right side.
* Between different rows the entries depend only on differences on the common coordinates $I$, with $|I|\le2$. Summation over an input fiber fixing its $I$-coordinates kills any character not represented on $I$. Otherwise the sparse representative is used, and each assignment of those coordinates has the same number $q^{6-|I|}$ of completions. Summing the difference kernel against the character gives the corresponding output character times a scalar independent of both right sides. Explicitly, for output coordinates $a_I$ substitute $b_I=a_I+u$ in the sum over input coordinates. The resulting factor in $a_I$ is exactly $\zeta^{\lambda_I\cdot a_I}$.
* The same argument covers row and variable pairs with at most one common coordinate. On a variable the chosen identity map already preserves all its characters. Between disjoint gadgets or against the skeleton the relevant blocks involving a gadget are constant, so only constants and coordinate sums matter.

These equations hold for all the matrices with the **same** map. Descent therefore gives the asserted intertwiner in every field, including when the opposite prime is zero in the field. No step takes characters for a gadget whose prime vanishes in the coefficient field.

## A factor forced into separating quotients

Now leave root colors common and take $F$ finite. Let $E$ be the simultaneous centralizer of the indicated matrices on the source coordinate space $V$. Identify the vector spaces of the $s$ blocks with one fixed model using the same slot and Fourier choices as above. After these identifications each matrix has one common diagonal block $D$, one common off-diagonal block $C$, and identical interactions with the hub. Indeed permutations of the block positions can be used in the game, and the changes of basis just proved align the within-block data. The root vectors correspond to the same coordinate of the model.

For any chosen two roots take a subset of $a$ blocks containing them, with $a=s$ or $s-1$ chosen invertible in $F$. On those blocks the sum-zero contrast space in the block index, tensored with the whole model space, is an invariant direct summand. The commuting projector is $I-\mathbf1\mathbf1^\top/a$ on those indices and zero outside. Each matrix acts there by identity on the contrast index times $D-C$. Thus $E$ contains a copy of $M_{a-1}(F)$ acting on this summand and zero elsewhere. Its identity is the indicated projector.

The difference of the chosen root vectors is fixed by the projector. In any $E$-module quotient of $V$ where the difference survives, the projector acts nontrivially. It acts nontrivially on some simple composition factor, since otherwise it would be nilpotent. This factor comes from a simple matrix algebra $M_d(K)$ of $E/\operatorname{rad}E$. The map of $M_{a-1}(F)$ into this algebra is nonzero, hence injective by simplicity. Its $a-1$ mutually orthogonal nonzero diagonal idempotents give $d\ge a-1\ge s-2$.

Thus any separating family of quotients encounters this lower bound. It defeats the bounded-size condition in [the vertex flag test](../ModularVertexFlags/README.md) and the polynomial product-of-orders condition in [the sparse quotient test](../SparseModuleTransport/README.md). This last conclusion concerns those numerical conditions, not every possible way of processing a large factor.
