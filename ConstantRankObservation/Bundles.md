# Uniform bundles with prescribed restriction isomorphisms

Let $`Z`$ have dimension $`n\ge3`$ and take the constant-rank rectangular system of [Theorem 1](Supports.md). On projective space of lines define $`E`$ and $`F`$ by
```math
 0\longrightarrow E\longrightarrow W\otimes\mathcal O
 \xrightarrow{T(z)} V\otimes\mathcal O(1)\longrightarrow0,\qquad F=E^* .
```
Surjectivity in every direction ensures these are vector bundles. Write $`w=\dim W`$, $`v=\dim V`$. For background on the reflection method see [Bissinger, Uniform Steiner bundles on projective space and reflection functors](https://arxiv.org/abs/2509.02014).

**Theorem 11.** Every line has splitting type
```math
 F|_{\mathbb P^1}\simeq \mathcal O(1)^v\oplus \mathcal O^{w-2v}.
```
For every fixed nonzero $`H\subseteq Z`$ the cohomology dimensions of $`F|_{\mathbb P(H)}`$ in every twist are independent of all representation parameters. Yet even up to projective changes of the base the isomorphism type of this restriction recovers exactly the visible representations with $`D\subseteq H`$. Every finite inclusion diagram of such observation subspaces can be used simultaneously. The rank ideals of the first cohomology presentation on the moving subspaces are the ideals in [Theorem 10](JumpIdeals.md).

### Proof

On a line the stack is onto, so the quotient consists of $`v`$ copies of the standard two-coordinate evaluation plus zero columns. Its kernel gives the asserted splitting. At a point only the rank matters. Suppose $`l=\dim H\ge3`$ and denote restrictions by a subscript $`H`$. The cohomology sequence of the displayed presentation gives
```math
 H^1(E_H(-1))=V,\qquad H^1(E_H)=R_H^* .
```
Indeed $`H^1`$ of a line bundle on $`\mathbb P(H)`$ vanishes. The second equality follows by taking the cokernel of the stack. In the relative family the same cokernel presents the first higher direct image at twist zero, by the line bundle sequence on the projective bundle. Thus its Fitting ideals are the indicated shifted minor ideals. Multiplication by a linear form $`\xi\in H^*`$ between these two groups is dual to contraction $`R_H\to P=V^*`$ by $`\xi`$.

All other first cohomology groups of twists of $`E_H`$ vanish. Below $`-1`$ this is immediate. For twist one consider the annihilator of the image of $`W\otimes H^*`$ in $`V\otimes\operatorname{Sym}^2 H^*`$. It is a symmetric array in $`H\otimes H\otimes P`$ each of whose columns belongs to $`R_H`$. Invariants are the dual of the symmetric quotient in every characteristic. Project to each visible target $`P_D`$. Symmetry forces support in $`D`$ in both coefficient positions. In a basis of $`D`$ the columns are $`(N_i u_j)_i`$, with $`N_i u_j=N_j u_i`$. For $`j\ge3`$, $`\operatorname{im}N_1\cap\operatorname{im}N_j=0`$ because the second inclusion of the initial stack is injective. For the pair $`(2,3)`$ use the first inclusion. Every $`N_i`$ is injective, so all $`u_j`$ vanish. This proves surjectivity in twist one. Multiplication by further linear forms proves it in all higher twists. The remaining dimensions follow from the exact sequence using line bundle cohomology, including surjectivity at the top degree. Duality proves the same constancy for $`F_H`$.

The two cohomology groups together with their multiplication already recover $`R_H\subset H\otimes P`$ up to independent frames. Alternatively, the dual sequence is the canonical evaluation presentation of $`F_H`$, since $`\mathcal O(-1)`$ has zero cohomology in degrees zero and one. An isomorphism, including after a projective change of base, identifies the spaces of sections and the evaluation kernels. After twisting the latter by one this is exactly the equivalence of observed tensors. The converse follows by taking the associated bundles. Theorem 1 gives the precise visibility rule.

### Two variants

In [Theorem 4](Maximal.md) the same evaluation construction gives a uniform bundle with line splitting
```math
 \mathcal O(1)^a\oplus\mathcal O(2)^a
 \quad\text{when }(w,v)=(5a,3a).
```
Indeed the good pencil of Lemma 5 is a direct sum of $`a`$ copies each of the shift inclusions of sizes $`1\to2`$ and $`2\to3`$. In the second block the kernel relation between the combined columns identifies one vector from each copy of the source, with independent projections. The remaining source vectors give the first blocks, so this is the stated open orbit. The dual of each shift pencil is onto in every direction with line kernel of degree minus the smaller size. Thus the splitting follows. On every subspace of dimension at least two the stack is injective, and the same evaluation argument yields the prescribed coordinate tests even up to projective base change. We do not assert the full cohomology table calculation of Theorem 11 for this different family.

In [Theorem 2](Grassmann.md) with $`d\ge3`$ the bundles have the first splitting type above. On the projective bundle of the universal $`d`$-plane the zeroth Fitting ideal of the first higher direct image of $`E_H`$ at twist zero is the ideal of the prescribed closed scheme, by the same cokernel argument. In particular every closed subscheme of $`\operatorname{Gr}(d,Z)`$ occurs by this construction while the splitting on every line of $`\mathbb P(Z)`$ is fixed.
