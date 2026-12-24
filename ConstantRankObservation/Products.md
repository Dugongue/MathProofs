# Local geometry with overlapping and nested labels

We prove the smooth comparison in [Theorem 1](Supports.md). The point requiring care is that a visible factor may have nontrivial maps into a smaller one. Their dimensions must stay fixed for the local product argument.

### One marked factor

In the initial presentation straighten the independent marker source spaces and their independent target spans recovered in [Frames](Frames.md). These configurations are open in products of Grassmannians. On the diagonal each marker map is just an isomorphism from $`(D/k c_j)`$ tensored with its source onto its target, a free frame. For the fixed-coefficient problem the core quotient is the original unmarked system. The off-diagonal terms from the core source to a marker target come from splitting changes
```math
 (B,C)\longmapsto (T(z)B-C A(z))_{z\in D}
```
where $`T`$ is that marker. This map has zero kernel. Evaluation at $`c_j`$ alone need not kill $`C`$, but the first two arrows force its values on both summands to be $`T_1B,T_2B`$. If $`d>3`$, use the fourth arrow, zero on the core and injective on the marker, to force $`B=0`$. If $`d=3`$, the third equation together with $`\sum c_{ji}T_i=0`$ gives
```math
 B(c_{j1}I+c_{j3}X)=0
```
by independence of the first two marker directions. Thus $`B=C=0`$. The image forms a vector bundle on the full-rank chart. Every vector in the image occurs by a splitting change, independently for every marker. Hence the closure there is that bundle over the core closure and smooth configuration and frame factors. The two presentation changes preserve this comparison.

### Cross maps

Write $`R_D=N_D(U_D)`$. Consider the vector space of maps $`g:P_D\to P_E`$ with $`(1\otimes g)R_D\subset R_E`$ in the common coefficient space. If $`E`$ is not contained in $`D`$, the exact support property forces the image of every relation to vanish. The contractions span $`P_D`$, so $`g=0`$.

Let $`E\subsetneq D`$. A map $`g`$ as above induces $`f:U_D\to U_E`$. On generators it must send $`[\xi\otimes u]`$ to $`[\xi|_E\otimes f(u)]`$. It descends exactly when there is a map $`\psi:S_D\to S_E`$ satisfying
```math
 f A_D(z)=A_E(z)\psi\qquad(z\in E).
```
Here $`\psi`$ is unique because $`A_E`$ is injective as a stack. Conversely this condition defines $`g`$ on the quotient and proves the identification of map spaces.

Decompose by the core and marker summands. From core to core the first two arrows imply $`f=\operatorname{diag}(\psi,\psi)`$ and the third gives $`\psi X_D=X_E\psi`$, hence zero by the disjoint spectra. This uses the **same three forms** on all labels. From core to an $`E`$-marker the one-factor proof just given works on $`E`$ because the marker avoids the forbidden eigenvalue conditions of every core. From a $`D`$-marker of weight $`b`$ to the entire $`E`$ system, the map $`E\otimes k^b\to (D/k c_j)\otimes k^b`$ is injective since $`c_j\notin E`$. Thus $`\psi`$ is arbitrary and $`f`$ is prescribed on this image and free on a complement. The dimension is
```math
 b\dim S_E+b(\dim D-1-\dim E)\dim U_E .
```
All cross dimensions are independent of the input representation, including at the degeneration points.

### Removing one label at a time

Work first with fixed coefficients. For the next minimal label $`E`$ recover $`R_E`$ and its contraction span $`P_E`$ and straighten $`P_E`$ on a Grassmann chart. In a chosen splitting $`P=P_E\oplus P'`$ the remaining subspace $`R'`$ is the projection of $`R`$. All possible lifts with that kernel form graphs of maps
```math
 R'\longrightarrow (H\otimes P_E)/R_E .
```
On the orbit of a direct sum the graphs obtained are precisely the image of
```math
 \operatorname{Hom}(P',P_E)\longrightarrow
 \operatorname{Hom}(R',(H\otimes P_E)/R_E),\qquad
 B\longmapsto (1\otimes B)|_{R'}\bmod R_E .
```
Indeed a transformation preserving the recovered subspace is block triangular and its shear realizes every such graph. The kernel dimension on the remaining direct sums is the sum of the cross dimensions just calculated plus the number of free entries on unused target directions. It has the same value on all relevant model points and on the orbit.

The base of this graph description is the product of the separate orbits of $`R_E`$ and $`R'`$ with the smooth Grassmann chart. On the product of their reduced closures larger minors vanish by density. At the model points a minor of the orbit rank is nonzero, so the image is locally a vector bundle. Its total space is closed in the graph coordinates there, and the part over the product of the two orbits is dense. The same chart conditions for recovery of the kernel and contraction span are open at the model after the upper rank bounds, so one can shrink throughout. This proves a local product up to smooth factors. Iteration separates every factor. It requires no assumption that nested labels are disjoint in coefficient space.

### Restoring coefficient mixing

On the full orbit the recovered supports and all their projective frames form a single configuration orbit under $`\operatorname{GL}(H)`$. On the reduced closure near a model the recovery is regular by [Frames](Frames.md). Shrink to the open part of the configuration closure where the configuration remains in its orbit. Here we use the usual local closedness of algebraic group orbits, as in [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2022.pdf). The reduced configuration orbit is smooth since its smooth locus is nonempty over the perfect field and the action is transitive on geometric points.

Local regular lifts of configurations exist directly. Solve for a linear transformation taking each fixed frame line into the corresponding moving line. The rank of these linear constraints is constant on the configuration orbit by translation. Choose a local solution specializing to the identity at the base, using free coordinates on a minor chart. It is invertible after shrinking. The frame lines span their labels, so this lift also transports the supports. The remaining stabilizer acts by a scalar on every visible label and preserves the strict relation orbit, regardless of its behavior on unused coefficients. Undoing the lift identifies the actual orbit locally with the configuration chart times the strict orbit. On the strict closure in these charts the recovered configuration stays fixed by density. The two regular maps of mixing and undoing it therefore give inverse maps on the corresponding reduced closures. This adds only smooth factors. Returning to the stack by its free frame chart completes the proof.
