# Tensor isomorphism under classical groups

## Hyperbolic embeddings, transporters and orbit closures

### Abstract

An ordinary change of basis $g$ on a vector space $V$ extends to the symplectic change of basis $\operatorname{diag}(g,g^{-T})$ on $V\oplus V^*$. We show that placing a tensor in the first halves preserves and reflects isomorphism even when its flattenings have deficient rank. Consequently $\mathsf{TI}=\mathsf{TI}_{\mathrm{Sp}}$ over every field. We give an intrinsic criterion for this construction with additional forms, flags and operators in characteristic different from two.

For mixed tensors, the same basis must act on vector slots and contragrediently on covector slots. We prove that doubling preserves the minimum Laurent depth of a degeneration over the original field. Over semilocal rings it also recovers the action of every transporter on the occupied slots. We describe the transporter schemes and their point counts, and identify two distinct orders of infinitesimal lifting in characteristic two.

For pure tensors we determine the equations of the enlarged variety in characteristic zero and give a tangent-space formula in every characteristic. A single symplectic orbit closure per size inside the nullcone admits universal affine scheme sections and has set-theoretic defining degree $\exp(\Theta(r^2))$ in format $(2r)^3$. The same conclusions hold for one symplectic group acting simultaneously in all three slots of an ordered tensor in format $(6r)^3$. We also give a cubic polynomial recovery of transporter data and a quadratic lower bound on the number of continuity pieces needed for a reduction to compact actions.

### Contents

| Section | Main question | Answer |
|---|---|---|
| [1. Subspaces and the adjoint algebra](Structure.md) | When can every basis change be extended? | An exchange pair of matrix algebras in the semisimple quotient detects the method for dimensions at least three in characteristic different from two. |
| [2. Transporters and varying forms](Transport.md) | Which witnesses occur and how many are there? | A local product, explicit counting factors, a global counterexample and a two-step lifting test. |
| [3. Laurent depth](Depth.md) | Does padding make a degeneration cheaper? | Every vector of pole bounds is attainable on exactly the same pairs. |
| [4. Equations and singularities](Geometry.md) | What changes at a drop in support dimension? | An exact defect formula distinguishes symplectic and quadratic modes. |
| [5. Universal sections](Nullcone.md) | How complex can one orbit closure inside the nullcone be? | It realizes arbitrary affine circuit schemes and requires exponentially high degree. |
| [6. Algebraic certificates](Certificates.md) | Can ordinary witnesses be recovered by low-degree formulas? | Degree three suffices on matching support data, with a transfer of Polynomial Calculus degree. |
| [7. The definite boundary](Boundary.md) | Can continuity replace the missing hyperbolic planes? | Even on the nullcone a reduction to a Hausdorff orbit quotient requires at least $1+n(n+1)/2$ continuity pieces for $n\times n\times2$ pencils. |

### Three different comparisons

For exact isomorphism, the input is a pair $x,y$ and the question is whether $gx=y$ for some group element. For directional degeneration over an algebraically closed field, the question is whether $y\in\overline{Gx}$. For orbit-closure intersection, it is whether $\overline{Gx}\cap\overline{Gy}$ is nonempty. The distinction is essential. Every pair of padded pure tensors has intersecting closures because each contains zero. Nevertheless, padding reflects both exact isomorphism and directional degeneration.

The two halves of a hyperbolic space also have different roles. For a pure tensor, projection to the first half sends a padded orbit into the ordinary closure and gives a retraction. For a mixed tensor, the two projected blocks generally fail to be inverse transposes. Section 3 obtains two compatible integral maps by splitting the elementary divisors of a pairing. Section 2 instead corrects an invertible block over each residue field and lifts the corrections simultaneously.

### Scope and sources

The starting problems are [Questions 1.8 and 1.11 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/html/2306.03135v2#S1.SS5). The reduction of symplectic TI to ordinary TI is their prior result. For the upper reductions we use the fixed tensor-system theorem of [Futorny, Grochow and Sergeichuk](https://doi.org/10.1016/j.laa.2018.12.022). Section 4 uses classical invariant theory in the formulation of [Lehrer and Zhang](https://arxiv.org/abs/1207.5889). Section 5 transfers the stated results from [*Five slices, sharp defining degree, and universal affine schemes in tensor border rank*](https://hexagonmath.org/2612.05634v1).

The structural criterion concerns the subspace construction. In particular these results do not settle the unrestricted definite real orthogonal, complex unitary or special-linear equivalence questions.
