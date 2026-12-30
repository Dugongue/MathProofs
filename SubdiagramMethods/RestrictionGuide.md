# Subdiagram restrictions and triangular tensor comparison

## What has been resolved?

The scalar-subgroup problem left in [Joint determinant tests, §§5–7](../JointTensorDescent/AffineWitnesses.md) is resolved for the stated coefficient systems over fixed finite fields. The method also works when a triangular change of basis mixes the slices. The unrestricted reductions
$$
                   Q\le_m^p\mathsf{TI},\qquad
                   \mathsf{TI}_{SL}\le_m^p\mathsf{TI}
$$
remain open in this work. Here $Q$ requires determinant one on a nonsingular symmetric role over $\mathbf F_3$ with arbitrary linked tensor data. The special-linear problem requires all three determinants to be one on the same comparison. See the [intermediate problems](../IntermediateTensorClasses/ClassGuide.md) and [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

All complexity statements use explicit inputs and a fixed finite field. A determinant profile is the whole set of joint values attained by comparisons. Its computation includes recognizing when no comparison exists. A reduction to a single ordinary TI instance need not compute that set in polynomial time without an oracle.

| Input class | Guarantee | Proof |
|---|---|---|
| Ordinary quiver with arbitrary correlated scalar twists | Deterministic polynomial time for all compatible twists, including a representative and generators of the source subgroup with lifts | [Scalar comparison, §§1–4](GroupRestrictions.md) |
| Spanning labeled lines on front roles, with the residual assumptions below | Full label-fixing scalar subgroup in polynomial time. If a bounded tuple determines the label action, one ordinary TI instance for all determinant products | [Scalar comparison, §5](GroupRestrictions.md) |
| Triangular group on the copy coordinates and a common unrestricted map on the other factor | Deterministic polynomial time for simultaneous subspace comparison and its projected group, without a module restriction | [Triangular comparison](TriangularComparison.md) |
| A bilinear map with a transported complete flag on just one mode | All three determinant values jointly in deterministic polynomial time, without any bound on the other dimensions | [Triangular comparison, §6](TriangularComparison.md) and [parameter profiles, §5](OrthogonalRestrictions.md) |
| Odd-field tensors with triangular parameter roles and at most two other indices per tensor | Deterministic polynomial time for the joint determinant profile, including an arbitrary orthogonal residual role | [Triangular comparison, §6](TriangularComparison.md) and [orthogonal restrictions](OrthogonalRestrictions.md) |
| An unmarked bilinear map satisfying the one-sided algebra cost bound | Deterministic polynomial time for the full profile. The natural matrix degrees can be unbounded | [Natural factors](NaturalFactors.md) |
| Two logarithmic-width input flags whose output filtration becomes narrow after rank refinement | One ordinary TI instance for all three determinant conditions, including the intrinsic unmarked case | [Flag restrictions, §§1–2](FlagRestrictions.md) |
| Two logarithmic-width input flags with the local composition-factor condition | One instance given an orbit count, or with suitable subdiagram or local color data. Two rounds otherwise under this condition | [Flag restrictions, §§3–7](FlagRestrictions.md) |

For the labeled-line statement the residual system can be any ordinary quiver in any characteristic, or any system with at most two residual indices per tensor in odd characteristic. Count repetitions and dual indices. In particular the statement applies to a single labeled mode of a bilinear map. Over $\mathbf F_4$ it computes the ternary scalar subgroup without being told its dimension. This uses independent maps on the other two modes. The general unitary comparison of a [balanced cube](../SpecialUnitaryTensorDescent/OneCube.md) has additional constraints.

## Why the earlier orbit obstruction disappears

Keeping only selected whole arrows can leave a single indecomposable with exponentially many twists. The scalar proof works with the **graph** of an arrow or a more general subspace. At each step one restricts that subspace to an interval between invariant spaces. If the two ends are simple under the current group, imposing the next condition loses at most polynomial index in the scalar projection. If an end has become reducible, refine the flag. This computes the subgroup without enumerating the possible twists of a summand.

Triangular changes introduce a new difficulty. A group element can be trivial on both boundary sections and still translate one complement to another. After the linear kernel corrections, these translations reduce to scalar shifts of a tuple of matrices. For $a$ by $a$ matrices, at most $a^2$ shifts respect all the algebra relations. The proof uses interpolation on the shifts and the dimension of the generated algebra. The surviving possibilities are verified on the actual comparison.

The proof dependencies matter. [Orthogonal restrictions, §§2–3](OrthogonalRestrictions.md) gives the elementary group procedures and a way to transport all word relations. These steps are independent of the module-orbit test in its §4. [Triangular comparison](TriangularComparison.md) uses only those earlier steps and replaces §4. The isometry and determinant calculation of §5 then applies to the resulting exact parameter coset. Thus the earlier projective-module hypothesis is unnecessary for the triangular comparison result. The [example in §7](OrthogonalRestrictions.md) has no polynomial-size invariant spanning line list on any of its three modes or their duals.

## What a flag costs on an arbitrary input

A uniform consequence is a deterministic upper bound without a structural promise. Suppose one mode has transported partial flags with layer dimensions $d_1,\ldots,d_t$. Choose one complete refinement on the source and try every target refinement. The cost beyond a polynomial factor is
$$
               \prod_i \prod_{j=1}^{d_i}\frac{q^j-1}{q-1}.
$$
Indeed choose the first line in each layer and continue in its quotient. This also enumerates the choices within the stated bound times a polynomial factor. Each original comparison carries the chosen full refinement to one of these targets. Apply triangular comparison in each branch and take the union of the profiles. Unknown target flags can likewise be covered by a polynomial list of candidate **whole flags** if available.

For a three-tensor with smallest mode dimension $d$, the trivial partial flag gives the bound $q^{d(d-1)/2+O(d)}$ times a polynomial in the input length. For $Q$ choose any subset of parameter roles leaving at most two remaining indices in each tensor and multiply the analogous costs over those roles. The cost is polynomial at fixed field when the sum of $d_i(d_i-1)$ over the chosen layers is logarithmic in input length. This enumeration proves no unrestricted polynomial bound.

## What is still missing?

The proofs remove the scalar and triangular comparison steps once suitable roles have been selected. A general tensor need not supply invariant flags, small candidate sets, or a one-sided algebra with affordable multiplicities. For example, the one-sided algebra can consist of scalars alone, leaving a single multiplicity space as large as the input mode. A form on the measured space of $Q$ does not bound the number of other free indices in a tensor. These gaps prevent either unconditional conclusion. No separation of the unrestricted problems or priority claim is made.
