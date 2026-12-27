# Tensor powers, local roots and determinant constraints

Five proofs for review. The arithmetic results distinguish two questions. How many original classes merge under powering? Which classes in the new local fiber have any global root at all?

## Arithmetic

1. [Local fibers and arbitrary tensor roots at every power](third-algebra.md). For a family of multiplication tensors over any global field, the entire local fiber remains the norm obstruction group $W$ at every power. The map between classes is multiplication by the exponent $r$. The classes with arbitrary global roots are exactly $W\cap rQ$, where $Q$ is the ambient norm quotient. For $r$ divisible by the field degree, every nonzero class has roots at every completion and none globally.
2. [Unique factorization for integral trace products](third-integral.md). For one imaginary quadratic field of discriminant below $-4$, mixed products remember every factor up to permutation and conjugation, with explicit orientation exceptions. An integral obstruction persists at every power even when normalization erases it.
3. [Testing arbitrary tensor roots with one ordinary pair](third-roots.md). For the first family over number fields, recognize the ordinary orbit from raw tensors and reduce global root existence or prescribed determinants to a single ordinary three-tensor isomorphism test.

For any finite abelian group $B$ over any fixed global field one may take the extension from *Prescribing the full local-global obstruction in a multiplication orbit* in the earlier collection *Arithmetic obstructions and determinant constraints*. Then $W$ is isomorphic to $B$ and the extension has degree $|B|\exp(B)$. Consequently the first power merging all original local classes is exactly $\exp(B)$. In contrast, for every positive multiple of $|B|\exp(B)$ the target has $|B|-1$ distinct nonzero classes with local roots everywhere and no global root. For each fixed positive power, taking arbitrarily large groups of exponent prime to that power instead preserves every original class.

## Special-linear versus ordinary isomorphism

4. [From input-dependent transporters to uniform actions](third-geometry.md). Evaluation pairings turn composable input-dependent lifts into linear actions on sections. The note also determines the exact uniform degree and width tradeoff for ordered frames.
5. [Linear degree is necessary for composable lifts](third-linear.md). Low-rank evaluations and transvection orbits remove the dependence on the number of input columns. At polynomial width and fixed arity $r$, data degree $h$ and lift degree $t$ must satisfy $h+2rt\ge n-O(1)$ to distinguish a general linear twist over finite fields of more than two elements.

The last two notes use the earlier *Sharp finite-field width for enforcing determinant one by fixed tensors*. Their hypotheses include uniform degree bounds under composition. Arbitrary unrelated choices of transporters and general oracle reductions are outside these bounds. Unrestricted special-linear to ordinary tensor isomorphism remains open.
