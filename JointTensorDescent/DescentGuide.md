# Joint determinant tests for tensor isomorphism

## Status of the two questions

Both unrestricted reductions remain open in this work. For explicit tensors over $\mathbf F_3$ write $P_i$ for three-tensor isomorphism requiring the first $i$ determinants to be one. Write $Q$ for a nonsingular symmetric space with a determinant-one requirement inside an arbitrary linked system of bounded-order tensors. All the data must be transported together. The [intermediate class guide](../IntermediateTensorClasses/ClassGuide.md) gives
$$
         \mathsf{TI}=P_0\ \le_m^p\ Q\ \le_m^p\ P_1\ \le_m^p\ P_2
                     \ \le_m^p\ P_3=\mathsf{TI}_{SL}.
$$
The new results give reverse reductions on the domains below. None gives the unrestricted reverse of either the first arrow or the whole chain. The broader special-linear question is [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

A **single instance** means a deterministic polynomial-time many-one reduction to ordinary three-tensor isomorphism over the same fixed field. **Two rounds** means polynomially many independent ordinary decisions followed by one ordinary decision constructed using their answers. In every row concerning several determinants the prescriptions apply to one simultaneous comparison. Separate feasibility of each prescription would be insufficient.

## Which hypotheses suffice?

| Available structure | Result | Where to find the proof |
|---|---|---|
| Any fixed source with tensors of order at most two over a fixed odd field | Polynomial-size arithmetic branching programs in the target entries for isomorphism and the full joint determinant profile, including degenerate and nonsymmetric forms | [Orthogonal descent, §§1–3](OrthogonalDescent.md) |
| Spanning projective lists on some roles, with the label and residual hypotheses below | Two rounds. A single instance given one integer about the source. All three determinants are covered when just one mode of a three-tensor has such a list | [Affine witnesses, §§5–6](AffineWitnesses.md) |
| Same lists and a successful sequence of restrictions to subdiagrams | A single instance without the integer, even for some indecomposables with exponentially many twists | [Affine witnesses, §7](AffineWitnesses.md) |
| Ternary lists as above, with polynomial twist orbits of individual summands under the word equations | A single instance for polynomially many products. Automatic for projective doubled modules, in particular semisimple image algebras | [Affine witnesses, §§1–4](AffineWitnesses.md) |
| Ternary lists with logarithmic codimension of actual signs in the space allowed by word equations | A single instance for a fixed number of products, without an orbit bound | [Orthogonal descent, §§4–6](OrthogonalDescent.md) |
| Two invariant input flags with logarithmic layer dimensions and polynomial candidate lists for their steps | A single instance for both input determinants. All three if the output has a free complement, or under the stabilizer hypothesis for its graded pieces | [Pointed comparisons, §§1–4](SignDescent.md) |
| One such tracked mode with hidden matrix spaces | A single instance for the tracked determinant under the commutant or short-product criteria | [Pointed comparisons, §§5–7](SignDescent.md) |
| Polynomially many measured roles with large classical projections or small dimensions | Two rounds in general on this domain. A single instance under the divisibility or multiplier hypotheses | [Classical lists](ClassicalLists.md) |
| Moving ternary blocks of logarithmic dimension with the stated orbit hypotheses | A single instance for joint signs, including both permutations and the internal orientations | [Orbit descent, §§1–7](OrbitDescent.md) |
| A sufficiently large natural alternating action on equal odd-dimensional blocks in one measured space, in the dimension range of Theorem 2 | Both signs occur on every nonempty comparison set, even without a supplied decomposition | [Orbit descent, §7](OrbitDescent.md) |

## How the source integer arises

Choose front roles with spanning labeled lists of lines. For some bounded tuple of source labels, every automorphism fixing that tuple must fix every label. The tuple may be unknown. The lists may be part of the problem or extracted while retaining all ordinary comparisons. In odd characteristic each tensor can have up to two indices outside the front roles. Over an arbitrary fixed finite field the same argument works for ordinary quiver coefficients, including the slices of a bilinear map with one front mode.

Let $H$ be the image of the label-fixing source automorphisms on the scalars of selected front basis vectors. The one number needed in the two-round construction is
$$
             a(H)=\sum_{p\mid(q-1)} v_p(|H|).
$$
This is the binary dimension over $\mathbf F_3$ and the ternary dimension over $\mathbf F_4$. The first round counts successful source comparisons on successive prime-power layers. With their total known, positive tests can certify which coordinates are **not** pivots. This makes it possible to specify one relative scalar vector and enough homogeneous vectors to generate all differences. The variable-target results then recover the joint determinant values of the remaining maps. Guessing a larger total can discard valid comparisons.

The restriction method first looks at smaller arrow systems on the source. Each has to admit the twist induced by every genuine comparison of the source with itself. Preserving their indecomposable multiplicities can drastically reduce the subsequent orbit sizes. In the example of [§7](AffineWitnesses.md) the full module is indecomposable, its orbit has size $(q-1)^{n-1}$, its stabilizer has size $(q-1)^n$, and two-arrow tests reduce the remaining orbit to one. No choice of a comparison of the two inputs is needed in this preprocessing.

## Applications to the two endpoints

**The orthogonal determinant.** The measured space of $Q$ can be an unrestricted residual space in the order-two theorem, including repetitions of that space. For instance a tensor with two indices in this space and several indices on projectively labeled roles is allowed. With no such index bound, the moving-block and classical projection results give independent ways to address the determinant. The mere presence of a symmetric form does not imply that the source automorphisms contain a large orthogonal subgroup.

**The special-linear constraints.** In the one-front-mode theorem the other two tensor dimensions can be arbitrary. In the two-flag theorem even the matching of individual steps can be unknown. Both results keep the relations among the three possible determinants. The hidden classical result allows arbitrary correlations between large roles, including even orthogonal dimensions over $\mathbf F_3$ and unitary dimensions divisible by three over $\mathbf F_4$, under its actual projection hypotheses.

**Using earlier reductions.** The [field and module constructions](../FieldModuleSelection/SelectionGuide.md) and [filtered comparisons](../IntermediateTensorClasses/FilteredClasses.md) can furnish subquotients, multiplicity spaces and frame factors. Apply a row above to the resulting ordinary system when it has that row's hypotheses. Keep the frame constants and any cancellations in the original products. A result giving the joint set of determinant values can change the comparison realizing a value. To preserve additional constraints, include them in the ordinary data before checking the hypotheses, or use a construction reading values on the actual comparison. The [three-character construction](../DeterminantCharacterReductions/ThreeCharacters.md) packs ordinary bounded-order systems into one tensor pair.

Arbitrary inputs still lack a construction of the required markings or a proof that one of these source conditions must hold. For a balanced cube with unitary constraints, treating the residual roles as independent quiver vertices can discard the forms. The quiver conclusion over $\mathbf F_4$ therefore does not settle the general last determinant on that cube. The examples limiting particular methods give no separation of unrestricted complexity classes.
