# Special-linear comparison on odd cubes

These are informal proofs about [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). They give a restricted equality with ordinary tensor isomorphism and an exact reformulation of the outstanding determinant condition. **Unrestricted equality remains open here.**

For a bilinear tensor write $A'(fv,gx)=hA(v,x)$. Over $\mathbb F_3$ on an odd cube, central scalars can correct two determinants independently. Thus on an ordinarily comparable pair the question is whether **some** comparison has
$$
 \chi=\det f\det g/\det h=+1.
$$
If both signs occur the answer is yes. A unique sign is especially important when all simultaneous stabilizers are central.

We use cubes of side $m(m-c)$ built by taking an output quotient of a bilinear map. In arbitrary input bases a recoverable factor $b_{A'}/b_A$ accounts for the frames. For odd $m$ over $\mathbb F_3$ the following two cases illustrate the difference.

| Construction | What remains after the frame correction |
| --- | --- |
| $c=0$, any nonsplit extension in the family | The sign is always positive. |
| $c=2$, with the indicated rectangle in the kernel | The sign equals the determinant on an intrinsic quotient $W$. |

* [The kernel formula](Kernel.md) recovers the spaces from unmarked coordinates, proves the exact determinant identity and gives a criterion for all three paired endomorphism algebras to be scalar.
* [One ordinary comparison](Comparison.md) extracts the quotient by quadratic equations. Logarithmic dimension, or an intrinsic filtration with logarithmic jumps, suffices. Already bounded dimension permits encoding arbitrary ordinary TI. This gives polynomial equivalence with ordinary TI on a restricted family for every fixed finite field.
* [Only central stabilizers](Scalars.md) proves that all but a proportion at most $q^{-\Omega(m^4)}$ of the extension parameters for $c=0$ have only central rational stabilizers. This concerns the indicated parameter space.
* [The remaining character](Characters.md) realizes every input determinant character on $W$ over each fixed finite field, preserving ordinary equivalence and the full set of possible character values. The dimension of $W$ can be below any fixed positive power of the side. All three paired endomorphism algebras are scalar. Even inside one geometric special-linear orbit in the null cone the rational sign can still matter.

The bounded-quotient embedding encodes ordinary comparison. Using it on an arbitrary SL instance can discard the input determinant condition. The character-preserving embedding keeps that condition, and its quotient generally exceeds the logarithmic bound. The missing step is to enforce this determinant on the **same** ordinary comparison for the unbounded quotient. An ordinary TI decision alone for the underlying pair does not provide a transporter.

Related arguments include [character normalization](../SLCharacterNormalization/Proof.md), [comparison with one flag](../DeterminantsAndTensorCancellation/OneFlag.md) and [proper label restrictions](../TensorVolumeReduction/Label.md). The proofs here use linear algebra, matrix-space methods and tensor-system reductions. No experimental evidence is needed.
