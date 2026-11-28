# Linear slices of the minimum border partition-rank locus realize arithmetic and hard polytopes

The constraint that an alternating tensor have minimum geometric border partition rank can change the computational problem of an affine slice completely. This occurs within a single explicit chart, with linear equations carrying all the input and with a prescribed ordinary partition rank on every constrained point.

## Exact affine-linear universality

Let \(X\) be an affine scheme of finite presentation over \(\mathbb Z\). There is an even \(d\ge4\), a free module \(U\) of finite rank, and an affine-linear locus of normalized alternating \(d\)-tensors whose intersection with the reduced minimum border partition-rank variety is isomorphic to \(X\). The isomorphism uses integral formulas and commutes with change of coefficient ring. Every point over every field has geometric border partition rank \(d-1\) and ordinary partition rank exactly \(d\). A family over affine parameter space uses one fixed coefficient matrix for the linear equations. The parameters can enter only through right-hand sides.

Here an integral tensor's rank is read on its rational fibre. More generally the integral scheme used for the rank constraint is the image-closure model of divided exterior powers, with normalization by a specified Plücker coordinate. Its field fibres on this chart agree with the geometric minimum border-rank loci.

**Proof.** Present the coordinate ring by variables \(x_1,\ldots,x_N\) and equations of the following types: integral affine-linear equations and \(x_k=x_i x_j\). A polynomial-size arithmetic circuit gives this presentation whenever the original input is given by circuits. Introduce one auxiliary variable per gate and impose its equation, and impose equality to zero at the output. The gate variables are uniquely recovered from the original variables, so this procedure gives an isomorphism of schemes over the integers. Keep all parameters among the original variables and specialize them at the end. Write \(x_0=1\).

Choose \(d\) even with \(d\ge N+2\) and \(d\ge4\), and decompose \(U=A\oplus B\) with \(\dim A=d\) and \(\dim B=2(N+2)\). Fix an integral volume \(\nu\) on \(A\) and independent covectors \(a^*,b_0^*,\ldots,b_N^*\) in a basis of \(A^*\). Let \(\tau_i=a^*\wedge b_i^*\). In \(B\), fix disjoint basis pairs with simple wedges \(\eta_0,\ldots,\eta_N,\eta_*\). In the [Plücker chart of the minimum border-rank variety](AlternatingBorderRankGeometry.md), use graph coordinate zero and a matrix
\[
z=\sum_{i=0}^N\sum_{j\in\{0,\ldots,N,*\}} z_{ij}\,\tau_i\otimes\eta_j.
\]
Require \(z_{00}=1\) and \(z_{i*}=z_{i0}\) for every \(i\). Also impose \(z_{i0}=z_{0i}\) for \(1\le i\le N\). The rank-at-most-one equations of the chart now give
\[
z_{ij}=x_i x_j,qquad z_{i*}=x_i,qquad x_i=z_{i0}.
\]
These statements hold scheme-theoretically: with the unit pivot \(z_{00}=1\), its two-by-two minors eliminate each \(z_{ij}\) uniquely, and after elimination all the remaining minors vanish identically. A gate equation is the linear equality \(z_{0k}=z_{ij}\). Every affine-linear relation is imposed on the first column of \(z\).

All these are affine-linear equations in the tensor itself. In fact in the ambient normalized chart prescribe
\[
\alpha=\nu+ H_1(z),\qquad
H_1(z)=\sum_{i,j} z_{ij}(\iota_{\tau_i}\nu)\wedge\eta_j
\]
with \(z\) in the displayed coefficient subspace. The chart terms \(H_i\) for \(i\ge2\) vanish because the first factor is \(\tau=a^*\wedge(\sum_i x_i b_i^*)\), whose divided powers of order at least two are zero by the Pfaffian formula. Conversely the \((d-1,1)\) coefficient of \(\alpha\) recovers graph coordinate zero and \((d-2,2)\) recovers \(z\). The displayed slice therefore intersects the chart in precisely the prescribed rank-one equations.

For clarity the integral chart identities can be used over any ring. Define the image closure over \(\mathbb Z\) by the kernel of the homogeneous map from tensor coordinates to the principal Pfaffian coordinates of the generic alternating matrix. After localization and normalization at the specified Plücker coordinate, its coordinate ring is a subring of a localization of a polynomial ring over \(\mathbb Z\), hence torsion-free. The rank-one cone over \(\mathbb Z\) likewise has torsion-free coordinate ring by its balanced-monomial presentation. The polynomial chart and inverse formulas and all the factorization identities between these rings hold over \(\mathbb Q\) by the chart theorem, and so hold already over \(\mathbb Z\) by torsion-freeness. Base change now gives these isomorphisms for every coefficient ring. The independent chart calculation over each field identifies its fibre with the stated rank variety.

Over a field, \(\tau\) has rank two by its fixed pivot, while \(\eta=\eta_0+\eta_*+\sum_{j=1}^N x_j\eta_j\) has rank at least four from its two fixed pairs. Split \(A\) into the kernel of \(\tau\) and its normalized two-plane. The formula for \(\alpha\) is the volume of the kernel wedged with the sum of a rank-two bivector on that two-plane and \(\eta\) on \(B\), with the nonzero scalar fixed by \(\nu\). The exterior-divisor space has dimension \(d-2\) because the residual bivector has rank greater than two. The [exact alternating rank classification](AlternatingBorderRank.md) gives the two claimed ranks over every field. Finally replacing parameter variables by constants in the first column changes only the linear right-hand sides. \(\square\)

## A fixed linear system with undecidable integral rank-constrained feasibility

Take a fixed Davis–Putnam–Robinson–Matiyasevich polynomial for a complete computably enumerable language and apply the smooth integral transfer to its parameter family. Explicitly, for witness polynomials \(P_j(t,y)\), put
\[
Q(v)=(2v-1)(3v-1),\qquad
J=Q(v)^2\bigl(v^2+\sum_j P_j(t,y)^2\bigr),\qquad
(1+J)w=1.
\]
This affine scheme is the principal open \(D(1+J)\) of a relative affine space, so it is smooth over the integral parameter base and has nonempty geometrically integral rational fibres. Nonemptiness throughout follows by taking \(v=1/2\) or \(1/3\) in the residue field. At integral points a positive integer unit is one, so \(J=0\), which forces \(v=0\) and the original equations. There are sections over \(\mathbb Q\) and \(\widehat{\mathbb Z}\): use \(w=1,y=0\) and \(v=1/2\), except at the prime two, where one uses \(v=1/3\).

Apply the affine-linear universality theorem to this one family. Thus there is **one** dimension, tensor order, and matrix of linear constraints such that, as an integer right-hand side varies, integral feasibility with the two specified tensor ranks is complete computably enumerable. The actual rank-constrained slices are smooth with rational geometrically integral fibres and admit rational and every local integral witness. In particular even the rank-constrained real feasibility answers are always affirmative. Removing the rank condition leaves explicit linear constraints that admit the same rational witnesses. The decision boundary persists under a fixed linear template and under local-to-global probes.

## Compact slices with exponential linear extension complexity

Instead start with \(N\) variables and impose \(z_{ii}=z_{0i}\) for all \(1\le i\le N\). The rank-one equations imply \(x_i^2=x_i\), so the real feasible set of the rank-constrained slice consists of exactly \(2^N\) tensors, one per Boolean vector. Impose the box \(0\le z_{ij}\le1\) on the displayed coordinates. The box does not affect these feasible tensors and gives a compact ordinary linear relaxation in \(O(N^2)\) coordinates and constraints. The remaining alternating coordinates are fixed or zero, so the encoding uses a sparse affine subspace even when the full exterior space is much larger.

The convex hull of the constrained slice is affinely isomorphic to the correlation polytope
\[
\operatorname{COR}(N)=\operatorname{conv}\{xx^{\mathsf T}: x\in\{0,1\}^N\}.
\]
The isomorphism reads off the submatrix with indices \(1,\ldots,N\). All omitted entries are prescribed by its diagonal and the fixed pivot. Consequently every linear extended formulation of the exact hull has at least \((3/2)^N\) inequalities by Kaibel and Weltge. In particular an \(O(N^2)\)-size explicit outer LP and a fixed rank equation produce a family with exponential exact linear extension complexity. Linear optimization over these slices is NP-hard by the usual MAX-CUT objective: on an edge \(ij\) its contribution is \(z_{ii}+z_{jj}-2z_{ij}\), which is one exactly when the endpoints have distinct Boolean labels. [Kaibel and Weltge, exponential lower bound for the correlation polytope](https://arxiv.org/abs/1307.3543).

## Scope

The recent strongly polynomial LP result applies to the displayed ordinary LP relaxation, including exact certificates in the arithmetic model of the preprint. The new results concern the extra minimum border-rank constraint on the same linear data. They quantify two separate consequences, undecidable integral feasibility under a single unbounded linear template and exponential extension complexity for a bounded growing family. They leave the graph diameter of the relaxing polytope unspecified. Rank-one unit-pivot universality and universal integral fibres in determinantal slices have prior art. The additional construction here transfers that mechanism to a specified ordinary versus border partition-rank gap of alternating tensors, also with rational and profinite sections in the undecidable family. The proofs are informal and priority for the transfer remains provisional. [Tenenboim, exact rank-one matrix presentations](https://ssrn.com/abstract=7249658) · [Strongly polynomial linear programming](https://github.com/openai/math/blob/main/preprints/Strongly-polynomial-linear-programming-November-24-2026/paper.pdf).
