# One determinant over the ternary field

These are informal proofs of sufficient conditions for polynomial-time many-one reductions. Throughout, $N$ is explicit input length, $G$ is ordinary three-tensor isomorphism over $\mathbb F_3$, $P_1$ additionally requires determinant one on the first axis, and $S$ requires determinant one on all three. We also use systems of named spaces and bounded-order tensor relations with the same maps at every occurrence. Pinning a vector means requiring its specified image. Every auxiliary comparison below is compiled to ordinary TI over the same field.

**Status.** The unrestricted $P_1\le_m G$ is open here. The results give single-instance reductions on four families, including ones where the available local comparisons need not arise from the same global map. No assumption on unique certificates is used. No computational evidence or formal verification is claimed.

| Proof | Sufficient structure | What can grow |
|---|---|---|
| [Transported lines and parity](Labels.md) | Odd projected action after bounded pins, or a large diagonal sign kernel with the stated permutation condition | Number of mutually coupled blocks and projected group order |
| [One-sided and hidden flags](Flags.md) | Unitriangular source action with polynomial image lists, or regular local 3-group actions with a known orbit statistic | Flag depth, orbit size and subquotient dimensions |
| [Two incident adjoint algebras](Corners.md) | Logarithmic corner multiplicities over their own fields on odd repetitions, with the stated assembly condition | Extension degrees, even repetitions and radical length |
| [Odd symmetric substitutions](Blowups.md) | A transported list of alternating tuples with a passing tuple, or a polynomial cover of images of one passing tuple | Matrix size, substitution size and corank of every scalar combination |

The labels note also proves closure of ordinary TI under linear feasibility over either $\mathbb F_2$ or $\mathbb F_3$ with variables enabled by positive ordinary instances. The flags note constructs an arithmetic determinant test inside such a linear system. The adjoint note gives a **joint** test on all three axes, including a directly recognizable case. The substitutions note gives a separate, unrestricted algebraic characterization of which alternating matrix spaces have invertible odd symmetric blow-ups. The list condition enters only in its application to TI.

## Why the single determinant suffices in general

For a pair of tensors let $D\subseteq\mathbb F_2^3$ be the bits of the three determinants of all ordinary comparisons. It is empty or an affine subspace, since comparisons form a coset when nonempty. A nonempty $x+H$ misses zero exactly if a linear functional annihilates $H$ and is one on $x$. Hence $0\in D$ exactly when each of the seven nonzero linear functionals separately attains zero on $D$. The empty case fails every test. The [weighted cube construction](../TensorDeterminantsOnCubes/Cycles.md) realizes each functional by one first determinant, using an even side to eliminate scalar noise. Ordinary TI combines conjunctions by independent named spaces. Conversely one can encode the first determinant as the first output and the other two as trivial, on an even cube. Thus
$$
 S\le_m G\quad\Longleftrightarrow\quad P_1\le_m G
$$
over this field, as in the [interval classification](../TensorOrientationIntervalRevisited/README.md).

For a restricted family one must still check the hypotheses on **all** the needed functional tests, or impose the conditions jointly as in the adjoint proof. Applying three separate coordinate decisions to unrelated witnesses is insufficient. For example $\{(1,0,0),(0,1,0)\}$ meets each coordinate hyperplane and misses zero.

## Relation to earlier work

* [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) asks about the unrestricted special-linear and general-linear classes. The present results concern the ternary field.
* The [ordinary disjunction](../OneSignTensorComparison/Disjunction.md) and [independent block assembly](../TensorSignPacking/VectorAssembly.md) give earlier uses of optional comparisons. The label proof handles coupled actions by testing ordered pairs and using an odd stabilizer. The flags proof uses positive tests as coefficients of a forced linear relation, building on [rank tests by spans](../GraphActivatedSpans/README.md).
* [Polynomial functions on flags](../PrimeCubeDeterminantTests/Flags.md) and [successive quotients](../PrimeCubeDeterminantTests/Layers.md) use information from ordered operator systems. The one-sided construction here does not require a target flag. For raw tensors the projective application explains how to remove the unavoidable central minus sign.
* [Tests for tuples of forms](../TensorDeterminantProfileMethods/FormTupleDeterminantTests.md) treat determinant profiles of form isometries. The new algebraic question in the substitutions note is existence of an invertible **odd symmetric** matrix substitution, including when the scalar Pfaffian vanishes identically.

The four sufficient conditions do not exhaust the possible stabilizers. In particular scalar pair adjoints alone do not yield small corners, and knowing that the transporter is unique up to central scalars supplies no polynomial lists of its possible point images.
