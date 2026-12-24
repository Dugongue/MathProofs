# Universal observation and realization

Take a linear space of matrices. An observer sees only the matrices in a subspace of coefficient directions. Which observers can tell two systems apart? How can the answer vary with parameters? Can one recover equations, maps and families of solutions when every rank measurement is already fixed?

## The main criterion

Work over an algebraically closed field $`k`$ of any characteristic. Let $`Z=k^n`$, $`n\ge3`$. For each dimension $`j`$, prescribe **any closed subscheme**
```math
 X_j\subseteq\mathbb A^b\times\operatorname{Gr}(j,Z).
```
Membership means that the observation at input $`x`$ on subspace $`H`$ passes. By [Theorem 22](Incidence.md), exactly two conditions characterize the closed diagrams realizable with the guarantees below.

* Every observation of dimension at most two passes.
* Passing on $`H`$ implies passing on every subspace of $`H`$, scheme-theoretically on the flag varieties.

One affine-linear family $`T(x)`$ and one fixed reference $`T_0`$ work on **all** subspaces simultaneously. Over any commutative $`k`$-algebra, for any moving summand $`H`$ of constant rank, passing means there exist invertible source and target changes identifying the two restrictions. Allowing an additional arbitrary change of basis of $`H`$ gives exactly the same answer. The family has an affine left inverse on its parameter space. The guarantees include equivalence by source and target changes alone, which explains the restriction rule.

For a system $`T:Z\to\operatorname{Hom}(W,V)`$ its stack on $`H`$ sends $`w`$ to the function $`h\mapsto T(h)w`$. We may take
```math
 \dim W : \dim V=5:3,\qquad
 \operatorname{rank}(\operatorname{stack}_H)=\min(\dim W,(\dim H)\dim V).
```
These ranks hold for every input and the reference. All nonzero directions are onto and all independent pencils share one open orbit. Thus all stack ranks are fixed in advance. The classification is by equivalence of the restricted systems. For a fixed field-valued $`H`$ pulling back the reduced full reference orbit closure recovers even the defining ideal of the prescribed fiber.

For example, in dimension four choose a hyperplane in the Plücker coordinates of three-spaces, with equation $`\ell`$. Prescribe unrestricted observations through dimension two, the equation $`t^2\ell(H)^3=0`$ on three-spaces, and $`t^2=0`$ on the full space. The flag condition holds. At a fixed three-space with $`\ell(H)\ne0`$, the input $`t=\epsilon`$ passes over $`k[\epsilon]/(\epsilon^2)`$ and fails over $`k[\epsilon]/(\epsilon^3)`$. At $`t=1`$ the observation detects the triple thickening of the chosen hyperplane. Neither distinction is visible from the field-point support alone.

The result also holds with the affine parameter space replaced by any affine scheme $`S`$ of finite type over $`k`$, using entries affine-linear in chosen generators. Embed $`S`$ in affine space and view the prescribed closed schemes at levels at least three as closed schemes in the larger products. Keep the three low levels unrestricted in the larger products. The flag conditions persist because both flag projections preserve the parameter. Restrict the resulting family to $`S`$.

## When no equations are given

[Theorems 23–25](Existential.md) start with arbitrary predicates on ring-valued observations. Keep the two conditions above, with flags tested over every algebra. Require stability under changes of algebra and arbitrary products, including the empty product. Then the following alternatives are exact.

| Desired realization | Additional condition |
|---|---|
| A closed passing diagram with no hidden coordinates | Passing after an injective algebra map implies passing before it |
| A finite tuple of hidden affine coordinates, chosen in the same algebra | Each passing point over a directed colimit descends to a passing point at some stage |

On $`k`$-points the existential version realizes precisely the constructible diagrams satisfying the two incidence conditions. The closed version classifies closed profiles. It makes no assertion that arbitrary orbit tests have closed passing loci.

## Proof and extensions

The proof of Theorem 22 uses [two rigid auxiliary systems](Auxiliary.md) and [an exact fully faithful embedding](Envelope.md) to carry a system into the fixed rank regime. A relation space spanned by powers of decomposable exterior vectors then tests all smaller subspaces at once. The layer at the observed dimension supplies exactly its own ideal. The other layers contribute only consequences of it.

The following results address different choices of what an observation has to retain.

* [Quivers and orbit ideals](Subspaces.md) give independent data on finitely many labelled subspaces. Every observation recovers precisely the labels it contains, including degenerations and the local product of singularities up to smooth factors.
* [Equation laws](Laws.md) and [hidden witnesses](Witnesses.md) treat finitary equational classes. They distinguish equations, existential equations, finite alternatives and natural choices of witnesses.
* [Separated coordinates](Coordinates.md) and [solution diagrams](Diagrams.md) characterize literal restriction by deleting inputs. The minimum numbers of input coordinates at all locations are attained together.
* [Cokernels](Cokernels.md) reconstruct a coherent diagram from its top two levels and give optimal dimensions over a field. [Coherent sheaves](Sheaves.md) realize every coherent sheaf after sufficiently large twist in any chosen dimension at least two. These results prescribe the stack cokernels themselves and allow their ranks to vary.
* [Local and global solutions](Gluing.md) give a dichotomy. A join tree gives extension by sections. On every cover lacking one, arbitrary affine finite type schemes occur as the extendable inputs even though every bag and overlap is an affine space and each overlap projection is a trivial affine bundle.
