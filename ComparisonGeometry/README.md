# What can finitely many comparisons force?

Take three distinct points on a line at $0,1,\sqrt2$. A finite list of ties can specify this shape exactly, even when competitors may use arbitrarily many dimensions. There is a price. Some point used to certify the shape has to leave the line. Even $\sqrt[3]2$, which has no other real conjugate, needs a planar certificate for the collinear triple. Yet the planar shape $0,e_1,e_2,\sqrt[3]2\,e_1$ can be certified entirely within the plane.

The distinction comes from the real embeddings of a number field. It is one of several effects of changing which observations are available.

* [Algebraic shapes](Forcing.md) gives the exact field criterion, a construction attaining the minimum dimension and sharp tie counts for rational lines and simplices.
* [Spaces of drawings](Realization.md) realizes polynomial zero sets by planar ties of depth at most five. With no dimension bound it realizes rational semidefinite sections with controlled ranks.
* [Dimensions and gluing](Gluing.md) constructs gaps invisible to the strict order of all point distances, classifies dimensions for common-core amalgams, and finds the exact interval of each mixed comparison, including endpoint losses.
* [Fourier bases](Fourier.md) shows why full comparisons of projectors lose the unitary equivalence class, gives finite probes, and classifies equivalence of Fourier phase families without fixing either reference basis.

These are mathematical arguments in prose. No claim of priority is made.

## Conventions and the connection to the comparison laws

We use Max Kanat-Alexander, [Space From Reason Alone, v1](https://hexagonmath.org/2612.05419v1), especially the mathematical formalization in the second half, §§7–10, 13, 26–29 and 34–43. Section numbers below refer to that formalization. We use the representation theorem T1 to interpret the drawing results as statements about the six comparison laws. The proofs about drawings themselves can be read independently.

A drawing assigns distinct positions to the finite set of labels. A participant is a list of nonnegative dyadic shares summing to one and is drawn at their barycenter. Midpoint nesting produces every such list. Put its shares over a common denominator $2^h$, distribute the labels with those multiplicities among the leaves of a balanced binary tree, and collapse identical children. The depth is at most $h$.

A question compares the distances from a subject to two alternatives. The three lists must be distinct and their supports must admit distinct representatives. Marks of different lists may coincide. A record prescribes finitely many strict answers or ties. A complete drawing answers all permissible questions. Forcing always requires at least one realization. We quotient by translations, positive scaling and orthogonal isometries of the spans, including reflections.

**Testing inner products.** A change $a$ is a rational formal combination of labels with coefficients summing to zero. We also write $a$ for its displacement. On at least three labels one question reads the sign of $\langle a,b\rangle$ for any two formally nonzero changes. Clear denominators, and multiply one change by a positive integer if needed so $a+b$ and $a-b$ are formally nonzero. From a positive dyadic subject $P$ compare

$$
P+s(a+b),\qquad P+s(a-b)
$$

for a sufficiently small positive dyadic $s$. The squared distances differ by $4s^2\langle a,b\rangle$. All lists have full support and are formally distinct. One can instead use just the joint support padded to three labels. A formally zero input gives a constant test. In particular $r=0$ as a displacement is forced by comparing $r$ and $2r$ at a common small scale. This test works even if the positions at the two alternatives coincide.

**The space of shapes.** Put one label at zero, and normalize a fixed pair to distance one. A shape corresponds exactly to its positive semidefinite Gram matrix $G$ of the other positions. Its dimension is the rank. Indeed factoring $G$ supplies a drawing provided all pairwise squared distances are positive, and matching spanning vectors with equal Gram matrices gives an isometry. Each answer is a rational linear equality or strict inequality on $G$, since the squared length of a change is $a^T G a$ after dropping the origin coefficient. Thus normalized feasibility is convex. The kernel of a positive mixture of two such matrices is the intersection of their kernels, by nonnegativity of the two quadratic forms.

The full answers recover the shape. To compare the lengths of two label differences in a prescribed positive rational ratio, clear the ratio to two integer multiples and use these as the two displacements at a full subject. Equal formal displacements need no test. Density of rational thresholds fixes every normalized length, and polarization recovers $G$. Two labels already have only one shape. These facts give the particular forms of T3 used throughout.
