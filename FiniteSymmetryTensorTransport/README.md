# Special-linear tensor isomorphism on balanced cubes with finite symmetry modulo scalars

**Status.** Informal proofs over each fixed finite field $k=\mathbb F_q$. They give an equivalent restricted target for [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135), and sufficient results for several classes. The unrestricted reduction from special-linear tensor isomorphism to ordinary tensor isomorphism remains open. No conjectural number theory is used.

## A single instance preserving all three determinants

For $A:X\times Y\to Z$ write $hA(x,y)=B(fx,gy)$. The determinant set consists of $(\det f,\det g,\det h)$ for one and the same comparison. Special-linear isomorphism asks whether this set contains $(1,1,1)$. With natural actions on all three tensor factors one inverts the first two coordinates.

[The finite-field construction](Finite.md) converts an arbitrary pair to a pair of concise balanced cubes in polynomial time. Their side is divisible by $q-1$. The original determinant set is preserved exactly. More generally the construction can output any specified three monomials in those determinants. The following additional statements hold simultaneously.

* Every geometric comparison is an original rational comparison times two free scalars in the new coordinates. The only infinitesimal self maps are the two scalar directions. Modulo the scalar torus the stabilizer is finite, reduced and constant.
* Every output cube can be driven to zero by a one-parameter subgroup with determinant one in each mode. Consequently all positive-degree homogeneous invariants for the geometric special-linear group vanish.

It follows that a polynomial-time many-one reduction to ordinary TI on **just these cubes** would give the unrestricted many-one reduction over the same field. The same statement holds separately for Turing reductions. The construction preserves finite symmetries of the input and does not make the transporter unique.

For the reverse direction from ordinary TI to special-linear TI one can pad each mode by a single unused coordinate. Extend a comparison by reciprocal determinants on the new lines. Conversely an isomorphism of the padded tensors induces one on the quotients by the contraction kernels. The original kernels have matching dimensions, and choosing splittings and matching those kernels gives an ordinary isomorphism of the original tensors.

## A second reduction and exact positive cases

[Exhausting small representations](Exhaustion.md) uses a bounded-degree space of polynomial consequences of the equations. Ordinary TI queries fix small actions and the source algebra is recomputed until no such action remains. The terminal algebra is independent of the order of the refinements. At that point its only simple module of logarithmically bounded dimension over $k$ is the trivial one, and the kernel of its action on constants equals its square. This statement concerns the computed algebra. A small abstract group of actual automorphisms need not be visible in that algebra.

| Additional structure | Consequence |
|---|---|
| A mode is covered by a polynomial list of translates of linear images of permutation groups with bounded nonabelian composition factors. | [A determinant line for arbitrary representations](Reduction.md) gives a single ordinary TI comparison for that mode. Joint covers give simultaneous tests. The same note gives a Turing reduction for unordered spanning families of intersecting spaces of logarithmic rank over possibly large extension fields with transported field structures. |
| Large simple constituents admit alternating or other specified pairings. | [Pairing formulas](Torus.md) recover determinant characters. A family over every odd finite field shows that these recover a sign missed by tensor-product and duality equations even with exact small-factor profiles. |
| An unordered system of projective matrix lines forms a Pauli frame. | [A tensor from a self-dual code](Rigid.md) reads the full determinant for binary frames using degree eight, and for odd-prime frames in characteristic two using bounded degree. In odd characteristic the odd-prime construction initially reads a square or fourth power. The note gives separate adaptive recovery and explicit one-query families. |
| Different constituents admit different methods. | [The combined criterion](Synthesis.md) imposes the required products on a common witness. It handles primary factors separately and recovers the full simultaneous determinant set whenever its stated tests cover the contributing factors. |

In particular, after the small representations have been exhausted, self-duality of all surviving natural simple constituents suffices in characteristic two. In odd characteristic it always gives the odd-primary part, with possible signs for orthogonal factors. The methods leave large non-self-dual constituents without an available pairing, cover or frame untreated. The class of cubes in the first reduction still permits arbitrary finite component groups arising from the original tensor. Determining the determinant image of their transporter cosets remains the central unresolved step.
