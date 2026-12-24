# A constant-rank system for all observation subspaces

Let $`Z`$ be a finite-dimensional space over an algebraically closed field $`k`$ of arbitrary characteristic. A system is a linear map $`T:Z\to\operatorname{Hom}(W,V)`$. Its observation on $`H\subseteq Z`$ is the restricted tensor, allowing arbitrary changes of bases of $`H,W,V`$. In particular no coefficient coordinates are marked. Write
```math
 B_H:W\longrightarrow H^*\otimes V,\qquad
 R_H=(\operatorname{im}B_H)^\perp\subseteq H\otimes V^* .
```
Call $`B_H`$ the stack. For $`r\in H\otimes P`$ its coefficient support is the smallest $`E\subseteq H`$ with $`r\in E\otimes P`$, equivalently the image of $`P^*\to H`$.

**Theorem 1.** Choose any finite set of distinct subspaces $`D\subseteq Z`$ of dimensions at least three. Attach to each a finite quiver representation space of fixed dimensions, with independent changes of bases at its vertices. There is one split affine-linear embedding of their product in systems with the following properties.

* Every nonzero combination is onto, with no exceptional directions. The stack on every plane is onto. In particular all two-dimensional observations are equivalent, even across different planes and parameters.
* For **every** $`H\subseteq Z`$ the visible factors are exactly those with $`D\subseteq H`$. Two observations on the same $`H`$ are equivalent exactly when the visible factors are individually isomorphic. A degeneration holds exactly when it holds on each visible factor.
* For any reference product point the inverse image of its observed orbit closure has defining ideal equal to the sum of the extended visible orbit ideals. The equality is before taking radicals, and survives arbitrary further substitution. For a finite union take the ideal of the union of the visible product closures before substituting.
* At corresponding points of these closures the local singularities agree up to smooth factors. In particular the local model is the **product** of the visible orbit closures up to such factors.
* Even observations on different subspaces of the same dimension are equivalent exactly when the lists of visible labels coincide and their data are individually isomorphic.

Orbit closures here are reduced. Smooth comparisons allow extra smooth factors on either side. The construction below gives the rank and recovery mechanism. [Frames](Frames.md) proves the assertions about arbitrary coefficient mixing and ideals, and [Local products](Products.md) proves the assertion on singularities.

## The local data

For each quiver make a pair of matrices $`X,Y`$ on $`S=k^s`$. Use a source and a sink per vertex with an identity tie. For each arrow $`e:u\to v`$ create a new source and sink of dimension $`\dim u`$. Tie both the old source of $`u`$ and this new source to the new sink by identities. Place the given map from the new source to the old sink of $`v`$. Put distinct scalars on the resulting spaces in $`X`$ and all ties and arrows in $`Y`$, with other entries zero. Choose the scalars distinct even across labels. This is a split affine embedding, also for loops and parallel arrows. Trivial vertices can be added to avoid empty factors.

The conjugacy class of $`X`$ is closed by its squarefree annihilating polynomial and upper rank bounds for its spectral idempotents whose ranks sum to $`s`$. Projected coordinate bases give local regular conjugating sections. The other matrix is now acted on by independent vertex changes. On the open of invertible ties, transport along the tie trees gives the original representation space times general linear factors. Thus pairs preserve isomorphisms, orbit ideals and local products. All these chart descriptions work on reduced closures near the model points by taking closures of the indicated orbit products.

Fix three linear forms $`\alpha_1,\alpha_2,\alpha_3`$ on $`Z`$ independent on every label, possible by finite intersection of nonempty open sets. For label $`D`$ of dimension $`d`$ take the initial system
```math
 A(z):S\to S^2,\qquad
 A(z)v=\big((\alpha_1(z)I+\alpha_3(z)X)v,\,
             (\alpha_2(z)I+\alpha_3(z)Y)v\big),\quad z\in D .
```
Extend the three forms to a basis of $`D^*`$. The first two maps are standard inclusions. Identifying their combined isomorphism with the identity leaves precisely simultaneous conjugation of the pair, with higher arrows zero. This is again a product chart.

Inside each $`D`$ choose $`d+1`$ projective frame points $`[c_j]`$ with all coordinates nonzero, outside every smaller label in $`D`$, and with $`\alpha_1(c_j)+\lambda\alpha_3(c_j)\ne0`$ for every diagonal scalar used anywhere. These finite open conditions are achievable. Enlarge $`A`$ by the direct sum of the marker systems
```math
 z\longmapsto (z\bmod k c_j)\otimes I_{b_j}:
 k^{b_j}\longrightarrow (D/k c_j)\otimes k^{b_j}
```
with distinct weights $`b_j>s`$ within a label. Write $`A_D:S_D\to D^*\otimes U_D`$ for the enlarged stack, so $`U_D`$ includes $`S^2`$ and all marker targets. Choose the weights so $`u_D=\dim U_D`$ are distinct among labels of equal dimension. No exponential spacing is necessary.

## The relations and their free extension

Form
```math
 P_D=(D^*\otimes U_D)/A_D(S_D),\qquad
 N_D:U_D\longrightarrow D\otimes P_D ,
```
where $`N_D(u)`$ is the map $`\xi\mapsto [\xi\otimes u]`$ on $`D^*`$. Every nonzero member of $`A_D(S_D)`$ has tensor rank at least two, since the first two component maps are injective with disjoint images on the core and each marker. It follows that every $`N_D(u)`$ for $`u\ne0`$ is injective as a map on $`D^*`$. Its coefficient support is exactly $`D`$. The contractions of the whole image span $`P_D`$ by the quotient definition.

Set $`P=\bigoplus_D P_D`$, $`V=P^*`$, and define the column space
```math
 W=\left(\bigoplus_D N_D(U_D)\right)^\perp\subset Z^*\otimes V.
```
The final tensor is evaluation on $`W`$. One may add a constant free summand $`Z^*\otimes V_0`$ with target $`V_0`$ to increase ranks if needed. The crucial step is to impose the relation only on $`D`$. Every column in $`D^\perp\otimes P_D^*`$ is freely available. Thus an omitted direction of that label does not cause a rank loss in an individual matrix.

For explicit fixed coordinates work one block at a time. Extend its basis of $`D^*`$ to lifts in $`Z^*`$ and a basis of $`D^\perp`$. The latter contributes free columns. Markers contribute constant summands. On the core identify $`D^*\otimes S^2`$ with $`d`$ slots. Eliminate the first half of slot one by subtracting $`A(v)`$ for its value $`v`$. In these quotient coordinates only the first quotient inclusion $`N_1:S^2\to P_{\rm core}`$ depends on $`X,Y`$, affinely. For the annihilator condition $`\sum N_i^*w_i=0`$ solve for the slot-two part of $`w_2`$ since $`N_2`$ is a coordinate inclusion. The coefficients of the slot-three part of $`w_1`$ in that solution display $`X^*,Y^*`$. This fixes a free domain basis with an affine left inverse for the parameters. All changes used in this description have polynomial inverses in the indicated free coordinates.

Restriction gives the identity below.
```math
 \boxed{\quad R_H=\bigoplus_{D\subseteq H} N_D(U_D).\quad}
```
Indeed the annihilator is the intersection with $`H\otimes P`$. Projection to each independent $`P_D`$ forces every surviving component to have support in $`H`$. In particular $`B_H`$ has rank $`(\dim H)\dim V-\sum_{D\subseteq H}u_D`$. All planes and lines therefore have onto stacks. More generally all stacks through dimension $`r`$ are onto if all labels have dimension greater than $`r`$. The kernel of the full stack is zero.

For an invisible label even the trivialization on a fixed $`H`$ can be made polynomial. Choose $`\xi\in H^\perp`$ nonzero on $`D`$. On the core the concatenation of $`A`$ and $`\xi|_D\otimes I`$ has a constant full-rank minor. If either first or second coefficient of $`\xi|_D`$ is nonzero use the first two slots, where the two column spaces have zero intersection. Otherwise use the first half of the first slot and one nonzero later slot. Complete by constant coordinate columns. It follows that evaluation of $`N_D`$ at $`\xi`$ has a polynomially split free complement. The same holds for the constant markers. In the annihilator equation this allows arbitrary lifts from $`H`$ to be corrected in direction $`\xi`$, with the remaining kernel variables free. Thus the hidden stack is polynomially equivalent to a fixed surjection.

## The two frame changes

For clarity, the presentation changes above preserve ideals, not just points. An injection $`L\to M^d`$ and a surjection $`M^d\to Q`$ with that kernel form an exact-sequence chart. Over the injection chart the remaining choice is a quotient frame, over the surjection chart it is a kernel frame. These are locally trivial general linear bundles by pivot minors. The inverse images of corresponding orbits coincide and so do their reduced closures on these opens, by the product descriptions. Dualizing and changing which index is a coefficient index respects all basis changes, with dual changes on the corresponding indices. Thus the initial stack and the subspace $`N_D(U_D)`$ have equivalent local orbit problems up to smooth factors. This is the elementary frame argument behind [reflection functors](https://klein.mit.edu/~etingof/reprbook.pdf).

For an observed stack of fixed rank, passing to the annihilator of its image likewise forgets only a surjection onto that image. These surjections form an open matrix bundle on a Grassmann chart. The rank is the same on all model points for a fixed observation, and on the reference orbit. Higher minors vanish on the closure, so one may work on this rank chart near any relevant model. These arguments allow both coefficient changes and fixed coefficients. They also show directly that visible isomorphisms lift. For two observations with the same labels, identify the two observation spaces by any map fixing their common span of visible labels pointwise, and use the same annihilator formula.
