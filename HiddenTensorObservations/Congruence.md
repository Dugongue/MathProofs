# Symmetric, alternating and quadratic systems

**Theorem 4.** The two simultaneous observation theorems in [Observations](Observations.md) hold for square symmetric or alternating tuples up to simultaneous congruence and arbitrary coefficient mixing. They also hold for systems of quadratic forms in every characteristic. In the single fully observed case, corresponding orbit closure germs still agree up to smooth factors. For the symmetric and alternating matrices the equivalence and inverse ideal assertions also hold if arbitrary common left and right changes are allowed instead of congruence.

### Intrinsic rectangular part

Replace the rectangular tuple $`D(z):W_0\to V_0`$ including its markers by the bilinear matrices on $`V_0^*\oplus W_0`$
```math
 B(z)=\begin{pmatrix}0&D(z)\\ \epsilon D(z)^{\mathsf t}&0\end{pmatrix}\qquad(\epsilon=1,-1).
```
For quadratics take $`q_z(v,w)=v^{\mathsf t}D(z)w`$ and use its polar form for recovery. In characteristic two both choices of bilinear matrix are alternating. The original left and right transformations lift by block diagonal congruence. Proper coefficient restrictions that were equivalent remain equivalent. The generic ranks and marker sizes double, so the proof recovering the ordered markers applies to the matrices, or to polar forms in the quadratic case.

Fix the coefficients of an allowed observation after undoing mixing. Choose two fixed generic directions avoiding all markers and projecting to independent pairs in each active block. In each block the joint two-direction evaluation is onto by Theorem 1, since its original coefficient dimension is at least three. Thus the sum of the kernels of the two individual evaluations is the whole block source. Both evaluations are onto, so the sum of the radicals of the corresponding bilinear forms is exactly the direct sum $`W_c`$ of active sources. This includes any common kernel created by restriction. The common perpendicular to $`W_c`$ is $`W_c\oplus M`$, where $`M`$ is the space of doubled markers. Pairing $`W_c`$ with the quotient by this perpendicular recovers the original active rectangular system, up to independent frames. For ordinary left and right equivalence use the right kernels to recover $`W_c`$ and the span of its images in the left target to recover the rectangular system there.

These operations have constant ranks on the reference orbit and model points, so are regular in the successive rank charts on each reduced closure as before. The recovery gives inclusion of the source ideal in the inverse image ideal. Lifting by block diagonal operations gives the reverse by density. This works for finite unions and proves the simultaneous claims. The following stronger local assertion concerns one full block.

### Free coordinates after straightening the flag

Use $`W,V`$ of [Reflection](Reflection.md) and write the straightened space in order $`V^*,W,M`$. After choosing the flag of $`W`$ and its perpendicular, in regular Grassmannian charts the bilinear matrices have shape
```math
 \begin{pmatrix}
 Q&D&L\\
 \epsilon D^{\mathsf t}&0&0\\
 \epsilon L^{\mathsf t}&0&P
 \end{pmatrix}.
```
Here $`P`$ is a system on the marker quotient. For quadratics use the corresponding pure quadratics on $`V^*,M`$, the indicated cross terms and zero pure quadratic on $`W`$. The latter vanishes on the orbit and persists by closedness. On the orbit the diagonal data $`D,P`$ vary independently in their own orbits. The marker orbit is smooth as a reduced locally closed group orbit over the algebraically closed field. It is open in its closure. We prove that the remaining $`Q,L`$ range over their entire allowed spaces.

Adding a map $`M\to W`$ to the chosen lifts of $`M`$ changes each mixed column by an element of the column space $`W\subset Z^*\otimes V`$. Adding a map $`V^*\to M`$ to the opposite lifts changes it by any element of $`\ell\otimes V`$ on a marker of line $`\ell`$, since the marker form there is nonsingular, using the polar in the quadratic case. These spaces sum to the whole by the hyperplane argument in Theorem 1. Thus $`L`$ is free. Any accompanying change in $`Q`$ can be corrected next.

Adding a map $`C:V^*\to W`$ to the lifts of $`V^*`$ changes $`Q`$ by the symmetrization or alternation of the matrices $`b_i=D_i C`$, or by the quadratics $`v^{\mathsf t}b_i v`$. This leaves $`L`$ fixed. For unrestricted matrices $`b_i`$ each of these linear operations is onto its allowed space (alternating for both signs in characteristic two). To ensure columns come from $`W`$ one needs
```math
 \sum_i N_i^* b_i=0 .
```
On the kernel of the chosen operation the $`b_i`$ are independently symmetric or alternating matrices. The map on the left from this kernel onto $`\operatorname{Hom}(V^*,U^*)`$ is surjective. Indeed a dual obstruction, represented by a map $`F:V\to U`$, would make every $`N_iF`$ symmetric or alternating by the trace pairing of matrix entries. In either case
```math
 \operatorname{im}F^{\mathsf t}
 =\operatorname{im}(N_iF)^{\mathsf t}
 =\operatorname{im}(N_iF)\subseteq\operatorname{im}N_i .
```
The first equality uses injectivity of $`N_i`$. The images for indices one and three have zero intersection. Hence $`F=0`$, proving surjectivity and freedom of $`Q`$.

These arguments apply throughout the actual orbit in any adapted frames. Thus in the flag chart the orbit is the product of the flag parameters, the two diagonal orbits and affine spaces. On the rank-open neighborhood of a corresponding model the reduced closure is the same product with the rectangular orbit replaced by its closure, keeping the marker orbit open. The inverse flag coordinates are regular by the two-radical construction. The frame argument of Theorem 2 adds only a smooth factor for coefficient mixing. This proves the local assertion in all characteristics.
